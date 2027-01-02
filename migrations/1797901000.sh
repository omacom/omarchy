echo "Enable Intel ISH sensor hub firmware on HP EliteBook X Flip G2i"

dmi_dir=${OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR:-/sys/class/dmi/id}
firmware_dir=${OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR:-/usr/lib/firmware}

if ! omarchy-hw-pci 8086:e445 ||
  [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "HP" ]] ||
  [[ ! -r $dmi_dir/board_name || $(<"$dmi_dir/board_name") != "8E86" ]] ||
  [[ ! -r $dmi_dir/product_family || $(<"$dmi_dir/product_family") != "103C_5336AN HP EliteBook x360" ]]; then
  exit 0
fi

if [[ -e $firmware_dir/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst || -e $firmware_dir/intel/ish/ish_ptl_12128606_efa8b87a.bin ||
  -e $firmware_dir/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst || -e $firmware_dir/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/hp/fix-hp-elitebook-x-flip-g2i-ish.sh"
'
