echo "Stop USB wakeups during deep sleep on the HP OmniBook 5 Laptop 16-bf0"

dmi_dir=${OMARCHY_HP_OMNIBOOK_5_DMI_DIR:-/sys/class/dmi/id}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "OmniBook 5 Laptop 16-bf0" &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "HP" ]] &&
  [[ -r $dmi_dir/board_name && $(<"$dmi_dir/board_name") == "8E33" ]] &&
  [[ ! -s /etc/udev/rules.d/90-hp-omnibook-5-power.rules ]]; then
  sudo bash -euo pipefail -c 'source "$1"' bash "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-5-sleep.sh"
fi
