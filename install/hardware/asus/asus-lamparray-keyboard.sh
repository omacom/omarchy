# Allow unprivileged access to ASUS LampArray keyboards so the theme can set their color.

if omarchy-hw-asus-lamparray-keyboard; then
  sudo install -Dm644 "$OMARCHY_PATH/default/udev/asus-lamparray-keyboard.rules" /etc/udev/rules.d/61-asus-lamparray-keyboard.rules

  # The keyboard is already bound, so apply the rule to it now on a live system
  # (first boot of an image, omarchy-apply-hardware), skipping install chroots
  # where /run/udev belongs to the live ISO.
  if [[ -d /run/udev ]] && ! systemd-detect-virt --chroot -q 2>/dev/null; then
    sudo udevadm control --reload-rules 2>/dev/null || true
    sudo udevadm trigger --subsystem-match=hidraw 2>/dev/null || true
    sudo udevadm settle 2>/dev/null || true
  fi
fi
