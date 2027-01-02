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

if [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "Apple Inc." ]] &&
  [[ -r $dmi_dir/product_name && $(<"$dmi_dir/product_name") == "MacBookPro11,5" ]]; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-omarchy-apple-xhci-no-wakeup.rules" <<'RULES'
# Disable ACPI wakeup on the Intel 8-Series xHCI controller (XHC1) on
# MacBookPro11,5 so S3 (deep) suspend / lid close does not immediately
# wake back up. LID0 and the power button continue to wake normally.

ACTION=="add|bind|change", SUBSYSTEM=="pci", \
  ATTR{[dmi/id]sys_vendor}=="Apple Inc.", ATTR{[dmi/id]product_name}=="MacBookPro11,5", \
  ATTR{vendor}=="0x8086", ATTR{device}=="0x8c31", ATTR{power/wakeup}="disabled"
RULES

  # Apply the rule immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_MBP11_5_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q; then
    udevadm control --reload >/dev/null 2>&1 || true
    udevadm trigger --action=change --subsystem-match=pci \
      --attr-match=vendor=0x8086 --attr-match=device=0x8c31 >/dev/null 2>&1 || true
  fi
fi
