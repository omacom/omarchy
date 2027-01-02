echo "Disable spurious I2C touchpad/keyboard s2idle wakeups on HP OmniBook Ultra 16"

dmi_dir="${OMARCHY_HP_OMNIBOOK_ULTRA_16_DMI_DIR:-/sys/class/dmi/id}"

if ! omarchy-hw-aarch64-n1x ||
  ! omarchy-hw-match "OmniBook Ultra Laptop 16-bk0" ||
  [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "HP" ]] ||
  [[ ! -r $dmi_dir/board_name || $(<"$dmi_dir/board_name") != "8E6A" ]]; then
  exit 0
fi

if [[ -f /etc/udev/rules.d/90-hp-omnibook-ultra-16-sleep.rules ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-ultra-16-sleep.sh"
'
