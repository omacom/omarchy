echo "Enable sleep and USB/PCIe wakeup tuning on the HP OmniBook 5 Laptop 14-he0xxx"

dmi_dir="${OMARCHY_HP_OMNIBOOK_5_DMI_DIR:-/sys/class/dmi/id}"

if ! omarchy-hw-aarch64-qualcomm ||
  ! omarchy-hw-match "OmniBook 5 Laptop 14-he0" ||
  [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "HP" ]] ||
  [[ ! -r $dmi_dir/board_name || $(<"$dmi_dir/board_name") != "8E33" ]]; then
  exit 0
fi

# Apply the USB/PCIe wakeup rules and deep-sleep config immediately. Both are
# safe on any kernel/DTB version and stop the ~8.5 s USB-A and ~13 s Wi-Fi
# closed-lid wake loops; open-lid deep sleep automatically stabilizes once
# linux-omarchy-dtbs >= 7.3-108 is installed and booted.
sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-5-sleep.sh"
'
