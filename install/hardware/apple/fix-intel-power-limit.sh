# Pre-T2 Intel MacBooks boot with Apple UEFI RAPL limits unlocked at 100 W / 125 W
# even on 15 W / 28 W / 45 W CPUs, pushing thermald's 50% cooling floor to 50 W
# and leaving non-HWP CPUs (Haswell/Broadwell) uncapped under power-saver.
# Install udev, sleep, and thermald pre-start wiring for omarchy-hw-apple-intel-power-limit.

_omarchy_configure_apple_intel_power_limit() (
  local dmi_vendor_path=/sys/class/dmi/id/sys_vendor
  local cpuinfo_path=/proc/cpuinfo
  local power_supply_path=/sys/class/power_supply
  local pci_devices_path=/sys/bus/pci/devices
  local modules_load_dir=/etc/modules-load.d
  local udev_rules_dir=/etc/udev/rules.d
  local sleep_hook_dir=/usr/lib/systemd/system-sleep
  local thermald_dropin_dir=/etc/systemd/system/thermald.service.d

  if (( EUID != 0 )); then
    dmi_vendor_path=${OMARCHY_DMI_VENDOR_PATH:-$dmi_vendor_path}
    cpuinfo_path=${OMARCHY_CPUINFO_PATH:-$cpuinfo_path}
    power_supply_path=${OMARCHY_POWER_SUPPLY_PATH:-$power_supply_path}
    pci_devices_path=${OMARCHY_PCI_DEVICES_PATH:-$pci_devices_path}
    modules_load_dir=${OMARCHY_MODULES_LOAD_DIR:-$modules_load_dir}
    udev_rules_dir=${OMARCHY_UDEV_RULES_DIR:-$udev_rules_dir}
    sleep_hook_dir=${OMARCHY_SLEEP_HOOK_DIR:-$sleep_hook_dir}
    thermald_dropin_dir=${OMARCHY_THERMALD_DROPIN_DIR:-$thermald_dropin_dir}
  fi

  local sys_vendor

  if omarchy-hw-aarch64-apple; then
    return 0
  fi

  if ! OMARCHY_CPUINFO_PATH="$cpuinfo_path" omarchy-hw-intel; then
    return 0
  fi

  if ! OMARCHY_POWER_SUPPLY_PATH="$power_supply_path" omarchy-battery-present; then
    return 0
  fi

  if [[ ! -r $dmi_vendor_path ]]; then
    return 0
  fi
  sys_vendor=$(<"$dmi_vendor_path")
  if [[ $sys_vendor != Apple* ]]; then
    return 0
  fi

  # Exclude T2 Macs (handled separately).
  if OMARCHY_PCI_DEVICES_PATH="$pci_devices_path" omarchy-hw-pci 106b:1801 106b:1802; then
    return 0
  fi

  install -Dm644 /dev/stdin "$modules_load_dir/omarchy-apple-intel-rapl.conf" <<'EOF'
intel_rapl_msr
EOF

  install -Dm644 \
    "$OMARCHY_PATH/default/udev/99-omarchy-apple-intel-power-limit.rules" \
    "$udev_rules_dir/99-omarchy-apple-intel-power-limit.rules"

  install -Dm755 \
    "$OMARCHY_PATH/default/systemd/system-sleep/apple-intel-power-limit" \
    "$sleep_hook_dir/apple-intel-power-limit"

  install -Dm644 \
    "$OMARCHY_PATH/default/systemd/system/thermald.service.d/apple-intel-power-limit.conf" \
    "$thermald_dropin_dir/apple-intel-power-limit.conf"
)

_omarchy_configure_apple_intel_power_limit
unset -f _omarchy_configure_apple_intel_power_limit
