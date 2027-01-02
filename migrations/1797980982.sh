echo "Disable spurious xHCI ACPI wakeup on MacBookPro11,5"

dmi_dir=${OMARCHY_MBP11_5_DMI_DIR:-/sys/class/dmi/id}

if [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "Apple Inc." ]] ||
  [[ ! -r $dmi_dir/product_name || $(<"$dmi_dir/product_name") != "MacBookPro11,5" ]]; then
  exit 0
fi

sudo bash -euo pipefail "$OMARCHY_PATH/install/hardware/apple/fix-mbp11-5-xhci-wakeup.sh"
