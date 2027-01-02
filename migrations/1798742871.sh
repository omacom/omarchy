echo "Disable NCQ on Apple Samsung SSUBX AHCI SSDs (144d:a801) via per-device udev rule"

done_marker="/var/lib/omarchy/migrations/1798742871-done"
sys_vendor_file="/sys/class/dmi/id/sys_vendor"

if [[ -e $done_marker ]] || [[ ! -r $sys_vendor_file || $(<"$sys_vendor_file") != "Apple Inc." ]] || ! omarchy-hw-pci 144d:a801; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/apple/fix-ssubx-ahci-ncq.sh"

sudo install -Dm644 /dev/null "$done_marker"
