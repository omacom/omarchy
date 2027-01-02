# Prevent spurious closed-lid s2idle wakeups on the HP OmniBook Ultra Laptop
# 16-bk0xxx (board 8E6A, NVIDIA N1x).
#
# The internal Synaptics I2C touchpad (i2c-SYNA3581:00) and internal I2C
# keyboard (i2c-MKB0001:00) default to wakeup=enabled, allowing chassis flex in
# a bag to wake the laptop while the lid is closed. Disabling wakeup on those
# two I2C devices leaves the ACPI lid switch (PNP0C0D:00) wakeup enabled.

dmi_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_16_DMI_DIR:-/sys/class/dmi/id}
udev_rules_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_16_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_16_RUN_UDEV_DIR:-/run/udev}
i2c_devices_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_16_I2C_DEVICES_DIR:-/sys/bus/i2c/devices}

if omarchy-hw-aarch64-n1x &&
  omarchy-hw-match "OmniBook Ultra Laptop 16-bk0" &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "HP" ]] &&
  [[ -r $dmi_dir/board_name && $(<"$dmi_dir/board_name") == "8E6A" ]]; then
  mkdir -p "$udev_rules_dir"
  (
    udev_rules="$udev_rules_dir/90-hp-omnibook-ultra-16-sleep.rules"
    tmp_rules=$(mktemp "$udev_rules.XXXXXX")
    trap 'rm -f -- "$tmp_rules"' EXIT
    cat >"$tmp_rules" <<'RULES'
# Prevent closed-lid s2idle wakeups from the internal I2C touchpad and keyboard
# on the HP OmniBook Ultra Laptop 16-bk0xxx (board 8E6A, NVIDIA N1x).
# Lid-open wakeup (PNP0C0D:00) remains enabled.

ATTR{[dmi/id]sys_vendor}=="HP", ATTR{[dmi/id]board_name}=="8E6A", GOTO="hp_omnibook_ultra_16_sleep_start"
GOTO="hp_omnibook_ultra_16_sleep_end"
LABEL="hp_omnibook_ultra_16_sleep_start"

ACTION=="add|bind|change", SUBSYSTEM=="i2c", KERNEL=="i2c-SYNA3581:00", TEST=="power/wakeup", ATTR{power/wakeup}="disabled"
ACTION=="add|bind|change", SUBSYSTEM=="i2c", KERNEL=="i2c-MKB0001:00", TEST=="power/wakeup", ATTR{power/wakeup}="disabled"

LABEL="hp_omnibook_ultra_16_sleep_end"
RULES
    chmod 0644 "$tmp_rules"
    mv -fT -- "$tmp_rules" "$udev_rules"
  )

  # Reload and trigger on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_HP_OMNIBOOK_ULTRA_16_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    for i2c_dev in i2c-SYNA3581:00 i2c-MKB0001:00; do
      if [[ -d $i2c_devices_dir/$i2c_dev ]]; then
        udevadm trigger --action=change --sysname-match="$i2c_dev" --subsystem-match=i2c >/dev/null 2>&1 || true
      fi
    done
  fi
fi
