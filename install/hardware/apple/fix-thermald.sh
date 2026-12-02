# Intel MacBooks do not expose Intel DPTF ACPI tables, so thermald (enabled by
# install/hardware/intel/thermald.sh) starts without a thermal-conf.xml and
# leaves x86_pkg_temp passive trip points uninitialized (-274000). Provide a
# conservative x86_pkg_temp -> rapl_controller fallback when no config exists
# yet, preserving any administrator-provided thermal-conf.xml.

_omarchy_configure_apple_intel_thermald() (
  local dmi_vendor_path=/sys/class/dmi/id/sys_vendor
  local cpuinfo_path=/proc/cpuinfo
  local acpi_devices_path=/sys/bus/acpi/devices
  local power_supply_path=/sys/class/power_supply
  local thermald_dir=/etc/thermald
  if (( EUID != 0 )); then
    dmi_vendor_path=${OMARCHY_DMI_VENDOR_PATH:-$dmi_vendor_path}
    cpuinfo_path=${OMARCHY_CPUINFO_PATH:-$cpuinfo_path}
    acpi_devices_path=${OMARCHY_ACPI_DEVICES_PATH:-$acpi_devices_path}
    power_supply_path=${OMARCHY_POWER_SUPPLY_PATH:-$power_supply_path}
    thermald_dir=${OMARCHY_THERMALD_CONF_DIR:-$thermald_dir}
  fi

  local thermald_conf="$thermald_dir/thermal-conf.xml"
  local sys_vendor cpu_model
  local -a dptf_devices=()

  if omarchy-hw-aarch64-apple; then
    return 0
  fi

  if ! omarchy-hw-intel || ! OMARCHY_POWER_SUPPLY_PATH="$power_supply_path" omarchy-battery-present; then
    return 0
  fi

  if [[ ! -r $dmi_vendor_path ]]; then
    return 0
  fi
  sys_vendor=$(<"$dmi_vendor_path")
  if [[ $sys_vendor != Apple* ]]; then
    return 0
  fi

  # Match install/hardware/intel/thermald.sh (Sandy Bridge and newer, model >= 42).
  cpu_model=$(grep -m1 "^model[[:space:]]*:" "$cpuinfo_path" 2>/dev/null | cut -d: -f2 | tr -d ' ' || true)
  cpu_model=${cpu_model:-0}
  if [[ ! $cpu_model =~ ^[0-9]+$ ]] || (( cpu_model < 42 )); then
    return 0
  fi

  # Skip if the platform already exposes Intel DPTF ACPI tables.
  shopt -s nullglob
  dptf_devices=("$acpi_devices_path"/INT3400* "$acpi_devices_path"/INTC104*)
  shopt -u nullglob
  if (( ${#dptf_devices[@]} > 0 )); then
    return 0
  fi

  # Never overwrite an existing user or administrator thermald configuration.
  if [[ -e $thermald_conf || -L $thermald_conf ]]; then
    return 0
  fi

  local pending_conf
  mkdir -p "$thermald_dir"
  pending_conf=$(mktemp "$thermald_dir/.thermal-conf.XXXXXX")
  trap 'rm -f -- "$pending_conf"' EXIT
  cat >"$pending_conf" <<'EOF'
<?xml version="1.0"?>
<ThermalConfiguration>
  <Platform>
    <Name>Intel Mac</Name>
    <ProductName>*</ProductName>
    <Preference>QUIET</Preference>
    <ThermalZones>
      <ThermalZone>
        <Type>x86_pkg_temp</Type>
        <TripPoints>
          <TripPoint>
            <SensorType>x86_pkg_temp</SensorType>
            <Temperature>85000</Temperature>
            <type>passive</type>
            <ControlType>SEQUENTIAL</ControlType>
            <CoolingDevice>
              <type>rapl_controller</type>
              <influence>100</influence>
              <SamplingPeriod>2</SamplingPeriod>
            </CoolingDevice>
          </TripPoint>
        </TripPoints>
      </ThermalZone>
    </ThermalZones>
  </Platform>
</ThermalConfiguration>
EOF
  chmod 644 "$pending_conf"
  if ! ln -T "$pending_conf" "$thermald_conf"; then
    [[ -e $thermald_conf || -L $thermald_conf ]] || return 1
  fi
)

_omarchy_configure_apple_intel_thermald
unset -f _omarchy_configure_apple_intel_thermald
