# Microsoft Surface Laptop SE (Intel Celeron N4120, Gemini Lake Refresh)
# thermal configuration.
#
# The Surface Laptop SE firmware hard-powers-off when the CPU package reaches
# ~86-88 C and exposes no usable ACPI thermal trip points, leaving thermald
# inactive until 100 C (from coretemp's 105 C critical temperature). Under
# sustained combined CPU+GPU load, the laptop shuts down in under 5 minutes
# without a lower passive trip point.
#
# In addition, thermald.service can start before intel_rapl_msr finishes
# creating /sys/class/powercap/intel-rapl:0 on cold boot ("NO RAPL sysfs
# present"), leaving thermald without its RAPL cooling device. Loading
# intel_rapl_msr via modules-load.d and ordering thermald.service after
# systemd-modules-load.service with a short sysfs wait ensures RAPL throttling
# is always available, holding sustained CPU+GPU load around 75 C while keeping
# full 2.6 GHz interactive bursts.

dmi_dir=${OMARCHY_SURFACE_LAPTOP_SE_DMI_DIR:-/sys/class/dmi/id}
thermald_dir=${OMARCHY_SURFACE_LAPTOP_SE_THERMALD_DIR:-/etc/thermald}
modules_load_dir=${OMARCHY_SURFACE_LAPTOP_SE_MODULES_LOAD_DIR:-/etc/modules-load.d}
systemd_dir=${OMARCHY_SURFACE_LAPTOP_SE_SYSTEMD_DIR:-/etc/systemd/system}
run_systemd_dir=${OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR:-/run/systemd/system}

if omarchy-hw-x86 &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "Microsoft Corporation" ]] &&
  [[ -r $dmi_dir/product_name && $(<"$dmi_dir/product_name") == "Surface Laptop SE" ]]; then
  install -dm755 "$modules_load_dir" "$systemd_dir/thermald.service.d" "$thermald_dir"

  cat >"$modules_load_dir/surface-laptop-se-rapl.conf" <<'CONF'
# Load intel_rapl_msr early so thermald sees intel-rapl:0 at boot.
intel_rapl_msr
CONF
  chmod 0644 "$modules_load_dir/surface-laptop-se-rapl.conf"

  # Named 20- so it sorts after Omarchy's 10-omarchy.conf drop-in.
  cat >"$systemd_dir/thermald.service.d/20-surface-laptop-se-rapl.conf" <<'CONF'
[Unit]
After=systemd-modules-load.service

[Service]
ExecStartPre=/bin/sh -c 'for _ in 1 2 3 4 5 6 7 8 9 10; do [ -d /sys/class/powercap/intel-rapl:0 ] && exit 0; sleep 0.2; done; exit 0'
CONF
  chmod 0644 "$systemd_dir/thermald.service.d/20-surface-laptop-se-rapl.conf"

  # Preserve any existing user-authored thermal-conf.xml (including symlinks).
  if [[ ! -e $thermald_dir/thermal-conf.xml && ! -L $thermald_dir/thermal-conf.xml ]]; then
    cat >"$thermald_dir/thermal-conf.xml" <<'XML'
<?xml version="1.0"?>
<!--
  Surface Laptop SE: firmware cuts power around 86-88 C and exposes no usable
  ACPI trip points, so thermald would otherwise wait until 100 C (from
  coretemp's 105 C critical temperature). Throttle passively at 75 C instead.

  SensorType is intentionally omitted (matching thermal-conf.xml(5) Example 1):
  in thermald's thd_engine_default.cpp, an empty sensor type triggers
  zone->update_trip_temp() on the built-in cpu zone while keeping its default
  RAPL/pstate/cpufreq cooling devices attached.
-->
<ThermalConfiguration>
  <Platform>
    <Name>Surface Laptop SE passive limit</Name>
    <ProductName>Surface Laptop SE</ProductName>
    <Preference>QUIET</Preference>
    <ThermalZones>
      <ThermalZone>
        <Type>cpu</Type>
        <TripPoints>
          <TripPoint>
            <Temperature>75000</Temperature>
            <type>passive</type>
          </TripPoint>
        </TripPoints>
      </ThermalZone>
    </ThermalZones>
  </Platform>
</ThermalConfiguration>
XML
    chmod 0644 "$thermald_dir/thermal-conf.xml"
  fi

  # Apply immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots and tests.
  if [[ ($systemd_dir == "/etc/systemd/system" || -n ${OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR:-}) && -d $run_systemd_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null; then
    modprobe intel_rapl_msr 2>/dev/null || true
    systemctl daemon-reload >/dev/null 2>&1 || true
    if systemctl is-active --quiet thermald.service 2>/dev/null; then
      systemctl restart thermald.service >/dev/null 2>&1 || true
    elif [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]] &&
      systemctl is-enabled --quiet thermald.service 2>/dev/null; then
      systemctl start --no-block thermald.service >/dev/null 2>&1 || true
    fi
  fi
fi
