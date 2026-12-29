echo "Enable native KMS boot and front camera relay on Samsung Galaxy Book4 Edge 14"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-14; then
  exit 0
fi

# Switch initramfs from blacklisting msm (choppy simpledrm Plymouth) to loading
# samsung_emuec and aux_hpd_bridge alongside the common Hamoa display modules.
# Write the /etc udev rule and mkinitcpio drop-in directly so we neither
# reinstall a removed board support package nor delete the legacy install hook.
initrd_done="/var/lib/omarchy/migrations/1798501624-initrd-done"
if [[ ! -e $initrd_done ]]; then
  sudo bash -euo pipefail <<'EOF'
mkdir -p /etc/udev/rules.d /etc/mkinitcpio.conf.d

tmp_rule=$(mktemp /etc/udev/rules.d/.61-samsung-galaxy-book4-edge-14-keyboard.rules.XXXXXX)
cat >"$tmp_rule" <<'RULE'
ACTION!="remove", SUBSYSTEM=="input", KERNEL=="input*|event*", ATTRS{name}=="hid-over-i2c 0CF2:9050 Keyboard", ENV{ID_INPUT_TABLET}="", ENV{ID_INPUT_TABLET_PAD}=""
RULE
chmod 0644 "$tmp_rule"
mv -f "$tmp_rule" /etc/udev/rules.d/61-samsung-galaxy-book4-edge-14-keyboard.rules

tmp_conf=$(mktemp /etc/mkinitcpio.conf.d/.samsung-galaxy-book4-edge-14.conf.XXXXXX)
cat >"$tmp_conf" <<'CONF'
MODULES+=(samsung_emuec? aux_hpd_bridge?)
FILES+=(/etc/udev/rules.d/61-samsung-galaxy-book4-edge-14-keyboard.rules)
CONF
chmod 0644 "$tmp_conf"
mv -f "$tmp_conf" /etc/mkinitcpio.conf.d/samsung-galaxy-book4-edge-14.conf
EOF
  sudo omarchy-boot-rebuild
  omarchy-state set reboot-required
  sudo install -Dm644 /dev/null "$initrd_done"
fi

# Respect a user who removed the board support package.
omarchy-pkg-present samsung-galaxy-book4-edge-14-support || exit 0

if ! omarchy-pkg-present qualcomm-camera-relay; then
  echo "Waiting for qualcomm-camera-relay (samsung-galaxy-book4-edge-14-support >= 1-2) before enabling the front camera"
  exit 75
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac15000/i2c-bus@0/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  # A custom kernel or unmanaged boot loader never boots linux-omarchy-dtbs's tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
  [[ -n $backends && $backends != "none" ]] || exit 0

  # A pinned tree survives every UKI rebuild. Secure Boot uses the signed
  # kernel's embedded trees instead of uki.conf.
  if ! grep -Fqx '# BEGIN OMARCHY QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
    [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null || exit 0
  fi

  echo "Waiting for the Samsung Galaxy Book4 Edge 14 front camera device-tree node after reboot"
  omarchy-state set reboot-required
  exit 75
fi

sudo modprobe v4l2loopback || true
sudo udevadm control --reload-rules || true
sudo udevadm trigger --subsystem-match=dma_heap || true

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
