echo "Rebuild encrypted boot images with Num Lock enabled"

[[ $(</proc/cmdline) == *"cryptdevice="* ]] || exit 0

marker=/var/lib/omarchy/migrations/numlock-initramfs
[[ ! -e $marker ]] || exit 0

# Only the busybox encrypted boot path uses this hook. Systemd and platform-
# owned initramfs paths retain their platform's keyboard handling.
if ! grep -q 'omarchy-numlock.*encrypt' /etc/mkinitcpio.conf.d/00-omarchy-hooks.conf 2>/dev/null; then
  exit 0
fi
if [[ ! -f /usr/lib/initcpio/hooks/omarchy-numlock || ! -f /usr/lib/initcpio/install/omarchy-numlock ]]; then
  echo "Waiting for the packaged Num Lock initramfs hook"
  exit 75
fi
if omarchy-hw-aarch64-apple; then
  exit 0
fi

if omarchy-cmd-missing omarchy-boot-rebuild; then
  echo "Waiting for the packaged boot rebuild command"
  exit 75
fi
sudo omarchy-boot-rebuild
sudo install -Dm644 /dev/null "$marker"
omarchy-state set reboot-required
