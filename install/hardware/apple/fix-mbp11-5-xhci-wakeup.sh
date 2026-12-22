# Disable ACPI wakeup on the Intel 8-Series xHCI controller (XHC1, 8086:8c31)
# on the MacBookPro11,5 (Mid 2015 15" Retina).
#
# With XHC1 ACPI wakeup left enabled, closing the lid / entering S3 (deep)
# suspend can immediately wake the machine back up. Disabling wakeup on the
# xHCI PCI device lets S3 stay asleep while LID0 (lid open) and the power
# button continue to wake normally.

dmi_dir=${OMARCHY_MBP11_5_DMI_DIR:-/sys/class/dmi/id}
udev_rules_dir=${OMARCHY_MBP11_5_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_MBP11_5_RUN_UDEV_DIR:-/run/udev}
pci_devices_dir=${OMARCHY_MBP11_5_PCI_DEVICES_DIR:-/sys/bus/pci/devices}

if [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "Apple Inc." ]] &&
  [[ -r $dmi_dir/product_name && $(<"$dmi_dir/product_name") == "MacBookPro11,5" ]]; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-omarchy-apple-xhci-no-wakeup.rules" <<'RULES'
# Disable ACPI wakeup on the Intel 8-Series xHCI controller (XHC1) on
# MacBookPro11,5 so S3 (deep) suspend / lid close does not immediately
# wake back up. LID0 and the power button continue to wake normally.

# Positive DMI guard so machines without DMI or with another model skip this rule.
ATTR{[dmi/id]sys_vendor}=="Apple Inc.", ATTR{[dmi/id]product_name}=="MacBookPro11,5", GOTO="omarchy_mbp11_5_xhci_start"
GOTO="omarchy_mbp11_5_xhci_end"
LABEL="omarchy_mbp11_5_xhci_start"

ACTION=="add|bind|change", SUBSYSTEM=="pci", ATTR{vendor}=="0x8086", ATTR{device}=="0x8c31", \
  ATTR{power/wakeup}="disabled"

LABEL="omarchy_mbp11_5_xhci_end"
RULES

  # Apply the rule immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_MBP11_5_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    for pci_dev in "$pci_devices_dir"/*; do
      [[ -r $pci_dev/vendor && -r $pci_dev/device ]] || continue
      if [[ $(<"$pci_dev/vendor") == "0x8086" && $(<"$pci_dev/device") == "0x8c31" ]]; then
        udevadm trigger --action=change --sysname-match="$(basename "$pci_dev")" --subsystem-match=pci >/dev/null 2>&1 || true
      fi
    done
  fi
fi
