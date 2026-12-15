# The Broadcom BCM4350 combo (14e4:43a3) in Intel Macs does not survive S3:
# brcmfmac can return with msgbuf timeouts on the first resume and fall off the
# PCIe bus (MMIO read failed: 0xffffffff, -ENODEV) on the next, while the
# Bluetooth half on the internal UART stops answering until hci_uart is
# reloaded.
#
# The hook detaches brcmfmac before suspend, rebinds it after resume (re-probing
# the PCI function once if the wireless interface does not reappear), and
# reloads hci_uart unless Bluetooth is soft-blocked.
#
# Gate on Apple + 14e4:43a3 so machines without this chip never get the hook.
if omarchy-hw-aarch64-apple; then
  return 0
fi

sys_vendor="$(cat /sys/class/dmi/id/sys_vendor 2>/dev/null || true)"

if [[ $sys_vendor == Apple* ]] && omarchy-hw-pci 14e4:43a3; then
  echo "Detected a Mac with Broadcom BCM4350; installing the suspend hook"
  install -Dm755 "$OMARCHY_PATH/default/systemd/system-sleep/brcmfmac-suspend" \
    /usr/lib/systemd/system-sleep/brcmfmac-suspend
fi
