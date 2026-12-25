echo "Rebuild the initramfs so the amdgpu HDMI HPD debounce applies at early boot"

# amdgpu reads the option at module load, which can happen in the initramfs.
# Record the machine-wide rebuild once even though migrations run per user.
rebuild_marker=/var/lib/omarchy/migrations/1790200214
[[ ! -e $rebuild_marker && -f /etc/modprobe.d/omarchy-amdgpu-hdmi-hpd.conf ]] || exit 0

backends=$(omarchy-boot-backend --managed)
[[ -n $backends && $backends != "none" ]] || exit 0

have_amd=0
for pci_device in /sys/bus/pci/devices/*; do
  [[ -r $pci_device/vendor && -r $pci_device/class ]] || continue
  [[ $(<"$pci_device/vendor") == "0x1002" ]] || continue
  [[ $(<"$pci_device/class") == "0x03"* ]] || continue
  have_amd=1
  break
done
(( have_amd )) || exit 0

sudo omarchy-boot-rebuild
omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
