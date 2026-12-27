# Recover UPower's line_power_ACAD state on Framework Laptop 13 when
# ACAD/online transiently bounces during USB-C plug/unplug.

dmi_dir=${OMARCHY_FRAMEWORK13_DMI_DIR:-/sys/class/dmi/id}
udev_rules_dir=${OMARCHY_FRAMEWORK13_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_FRAMEWORK13_RUN_UDEV_DIR:-/run/udev}
power_supply_dir=${OMARCHY_FRAMEWORK13_POWER_SUPPLY_DIR:-/sys/class/power_supply}
rule_src="$OMARCHY_PATH/default/udev/framework13-acad-refresh.rules"
rule_dst="$udev_rules_dir/99-omarchy-framework13-acad-refresh.rules"

if [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "Framework" ]] &&
  { omarchy-hw-match "Laptop 13" || omarchy-hw-match "13in Laptop"; }; then
  if [[ ! -f $rule_src ]]; then
    echo "Waiting for $rule_src before installing the Framework Laptop 13 ACAD udev rule"
    return 75
  fi

  if [[ ! -f $rule_dst ]] || ! cmp -s "$rule_src" "$rule_dst"; then
    sudo install -Dm644 "$rule_src" "$rule_dst"

    # Reload udev rules immediately on a live booted system, skipping install
    # chroots where /run/udev is bind-mounted from the live ISO.
    if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_FRAMEWORK13_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
      ! sudo systemd-detect-virt --chroot -q 2>/dev/null; then
      sudo udevadm control --reload >/dev/null 2>&1 || true
      if [[ -e $power_supply_dir/ACAD ]]; then
        sudo udevadm trigger --action=change --subsystem-match=power_supply --sysname-match=ACAD >/dev/null 2>&1 || true
      fi
    fi
  fi
fi
