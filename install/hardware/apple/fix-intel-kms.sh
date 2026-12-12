# Intel MacBooks can leave the backlight/panel unprogrammed across LUKS until
# userspace modesetting runs, so load i915 in the initramfs (#13510).

"$OMARCHY_PATH/bin/omarchy-hw-apple-intel-only-graphics" || return 0

echo "Detected Apple Intel graphics; enabling early i915 KMS for the disk unlock handoff"

mkdir -p /etc/mkinitcpio.conf.d
cat > /etc/mkinitcpio.conf.d/apple-intel-kms.conf <<'DROPIN'
# Early KMS so the internal panel is programmed before the LUKS password UI
# and the post-decrypt handoff to the running system (#13510).
MODULES+=(i915)
DROPIN
