echo "Install udev rule to refresh ACAD state on Framework Laptop 13"

dmi_dir=${OMARCHY_FRAMEWORK13_DMI_DIR:-/sys/class/dmi/id}
if [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "Framework" ]] ||
  ! { omarchy-hw-match "Laptop 13" || omarchy-hw-match "13in Laptop"; }; then
  exit 0
fi

rule_src="$OMARCHY_PATH/default/udev/framework13-acad-refresh.rules"
if [[ ! -f $rule_src ]]; then
  echo "Waiting for $rule_src before installing the Framework Laptop 13 ACAD udev rule"
  exit 75
fi

udev_rules_dir=${OMARCHY_FRAMEWORK13_UDEV_RULES_DIR:-/etc/udev/rules.d}
rule_dst="$udev_rules_dir/99-omarchy-framework13-acad-refresh.rules"
if [[ -f $rule_dst ]] && cmp -s "$rule_src" "$rule_dst"; then
  exit 0
fi

sudo_env=(PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH")
if [[ -n ${OMARCHY_FRAMEWORK13_DMI_DIR:-} ]]; then
  sudo_env+=(OMARCHY_FRAMEWORK13_DMI_DIR="$OMARCHY_FRAMEWORK13_DMI_DIR")
fi
if [[ -n ${OMARCHY_FRAMEWORK13_UDEV_RULES_DIR:-} ]]; then
  sudo_env+=(OMARCHY_FRAMEWORK13_UDEV_RULES_DIR="$OMARCHY_FRAMEWORK13_UDEV_RULES_DIR")
fi
if [[ -n ${OMARCHY_FRAMEWORK13_RUN_UDEV_DIR:-} ]]; then
  sudo_env+=(OMARCHY_FRAMEWORK13_RUN_UDEV_DIR="$OMARCHY_FRAMEWORK13_RUN_UDEV_DIR")
fi

sudo env "${sudo_env[@]}" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/framework/fix-framework13-acad-uevent.sh"
'
