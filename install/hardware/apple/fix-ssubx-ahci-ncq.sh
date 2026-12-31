# The Apple-slot Samsung S4LN058A01 (SSUBX) AHCI PCIe SSD (144d:a801, shipped
# in Mid 2015 MacBook Pros such as MacBookPro11,4) can hang under queued
# parallel writes (NCQ) for ~80s with Aborted Command and detach the drive
# (ata1.00: detaching). Limit only that controller's block device to
# queue_depth=1 via udev so unrelated SATA drives keep NCQ.

sys_vendor_file="${OMARCHY_DMI_SYS_VENDOR_FILE:-/sys/class/dmi/id/sys_vendor}"
udev_rules_dir="${OMARCHY_UDEV_RULES_DIR:-/etc/udev/rules.d}"
omarchy_path="${OMARCHY_PATH:-/usr/share/omarchy}"

if [[ -r $sys_vendor_file && $(<"$sys_vendor_file") == "Apple Inc." ]] && omarchy-hw-pci 144d:a801; then
  echo "Detected Apple Samsung SSUBX AHCI SSD (144d:a801); installing per-device noncq udev rule"
  install -Dm644 "$omarchy_path/default/udev/apple-ssubx-noncq.rules" \
    "$udev_rules_dir/60-omarchy-apple-ssubx-noncq.rules"

  if [[ $udev_rules_dir == "/etc/udev/rules.d" ]] && command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload-rules 2>/dev/null || true
    udevadm trigger --subsystem-match=block --action=change 2>/dev/null || true
  fi
fi
