echo "Recover AMD USB4 PCIe root ports left latched in DPC containment"

dpc_rule=/etc/udev/rules.d/90-omarchy-amd-usb4-dpc.rules

if [[ ! -r $dpc_rule ]]; then
  echo "Waiting for omarchy-settings to ship $dpc_rule"
  exit 75
fi

has_amd_usb4=0
shopt -s nullglob
for pci_dev in /sys/bus/pci/devices/*; do
  [[ -r $pci_dev/vendor && -r $pci_dev/class ]] || continue
  vendor=$(<"$pci_dev/vendor")
  class=$(<"$pci_dev/class")
  if [[ ${vendor,,} == "0x1022" && ${class,,} == "0x0c0340" ]]; then
    has_amd_usb4=1
    break
  fi
done
shopt -u nullglob

(( has_amd_usb4 )) || exit 0

if [[ -d /run/udev ]] && ! systemd-detect-virt --chroot -q 2>/dev/null; then
  sudo udevadm control --reload
fi

if [[ -x /usr/bin/omarchy-hw-usb4-dpc-recover ]]; then
  sudo /usr/bin/omarchy-hw-usb4-dpc-recover
elif [[ -x "$OMARCHY_PATH/bin/omarchy-hw-usb4-dpc-recover" ]]; then
  sudo "$OMARCHY_PATH/bin/omarchy-hw-usb4-dpc-recover"
fi
