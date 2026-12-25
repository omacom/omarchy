# Power, display, and touchpad fixes for the HP EliteBook 840 14 inch G10 (board 8B41).

dmi_dir=${OMARCHY_HP_ELITEBOOK_840_G10_DMI_DIR:-/sys/class/dmi/id}
systemd_dir=${OMARCHY_HP_ELITEBOOK_840_G10_SYSTEMD_DIR:-/etc/systemd/system}
system_sleep_dir=${OMARCHY_HP_ELITEBOOK_840_G10_SYSTEM_SLEEP_DIR:-/usr/lib/systemd/system-sleep}
udev_rules_dir=${OMARCHY_HP_ELITEBOOK_840_G10_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_HP_ELITEBOOK_840_G10_RUN_UDEV_DIR:-/run/udev}
pci_devices_dir=${OMARCHY_HP_ELITEBOOK_840_G10_PCI_DEVICES_DIR:-/sys/bus/pci/devices}
platform_devices_dir=${OMARCHY_HP_ELITEBOOK_840_G10_PLATFORM_DEVICES_DIR:-/sys/bus/platform/devices}
apply_bin=${OMARCHY_HP_ELITEBOOK_840_G10_APPLY_BIN:-"$OMARCHY_PATH/bin/omarchy-apply-hp-elitebook-840-g10-power"}

if omarchy-hw-x86 &&
  omarchy-hw-match "EliteBook 840 14 inch G10" &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "HP" ]] &&
  [[ -r $dmi_dir/board_name && $(<"$dmi_dir/board_name") == "8B41" ]]; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-hp-elitebook-840-g10-power.service" \
    "$systemd_dir/omarchy-hp-elitebook-840-g10-power.service"

  install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/hp-elitebook-840-g10-power" \
    "$system_sleep_dir/hp-elitebook-840-g10-power"

  systemctl enable omarchy-hp-elitebook-840-g10-power.service

  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-hp-elitebook-840-g10-power.rules" <<'RULES'
# Power and touchpad management for the HP EliteBook 840 14 inch G10 (board 8B41).

ATTR{[dmi/id]sys_vendor}=="HP", ATTR{[dmi/id]board_name}=="8B41", \
  GOTO="hp_elitebook_840_g10_power_start"
GOTO="hp_elitebook_840_g10_power_end"
LABEL="hp_elitebook_840_g10_power_start"

# Prevent runtime autosuspend on the Intel Serial IO I2C controller hosting the
# ELAN07AC touchpad, which otherwise causes wake pauses and pointer jumps.
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0000:00:15.0", ATTR{vendor}=="0x8086", ATTR{device}=="0x51e8", ATTR{power/control}="on"
ACTION=="add|bind|change", SUBSYSTEM=="platform", KERNEL=="i2c_designware.0", DRIVER=="i2c_designware", ATTR{power/control}="on"

# Enable PCI runtime PM on unused Intel chipset endpoints.
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0000:00:08.0", ATTR{vendor}=="0x8086", ATTR{device}=="0xa74f", ATTR{power/control}="auto"
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0000:00:0a.0", ATTR{vendor}=="0x8086", ATTR{device}=="0xa77d", ATTR{power/control}="auto"
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0000:00:12.0", ATTR{vendor}=="0x8086", ATTR{device}=="0x51fc", ATTR{power/control}="auto"
ACTION=="add|bind|change", SUBSYSTEM=="pci", KERNEL=="0000:00:16.3", ATTR{vendor}=="0x8086", ATTR{device}=="0x51e3", ATTR{power/control}="auto"

# Re-apply AC/battery power tuning on power supply transitions.
ACTION=="change", SUBSYSTEM=="power_supply", ATTR{type}=="Mains|USB*", \
  TEST=="/usr/bin/omarchy-apply-hp-elitebook-840-g10-power", \
  RUN+="/usr/bin/systemd-run --no-block --collect /usr/bin/omarchy-apply-hp-elitebook-840-g10-power auto"

LABEL="hp_elitebook_840_g10_power_end"
RULES

  # Use PSR1 instead of PSR2 selective fetch to avoid eDP cursor/frame stutters
  # while keeping PSR1 idle power savings and letting i915 enable FBC.
  omarchy-boot-cmdline set hp-elitebook-840-g10-display i915.enable_psr=1

  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_HP_ELITEBOOK_840_G10_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null; then
    if command -v udevadm >/dev/null 2>&1; then
      udevadm control --reload >/dev/null 2>&1 || true
      for pci_dev in 0000:00:08.0 0000:00:0a.0 0000:00:12.0 0000:00:15.0 0000:00:16.3; do
        if [[ -d $pci_devices_dir/$pci_dev ]]; then
          udevadm trigger --action=change --sysname-match="$pci_dev" --subsystem-match=pci >/dev/null 2>&1 || true
        fi
      done
      if [[ -d $platform_devices_dir/i2c_designware.0 ]]; then
        udevadm trigger --action=change --sysname-match="i2c_designware.0" --subsystem-match=platform >/dev/null 2>&1 || true
      fi
    fi

    if [[ -x $apply_bin ]]; then
      "$apply_bin" auto >/dev/null 2>&1 || true
    fi
  fi
fi
