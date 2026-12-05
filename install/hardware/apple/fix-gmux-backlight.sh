# Dual-GPU MacBookPro11,3: Hyprland DPMS blanks scanout but Apple gmux PWM
# stays on, leaving a glowing black panel on idle lock, lid close, and blank.
# The NVIDIA upstream bridge's VGA-forwarding bit also drops gmux PWM writes
# until BRIDGE_CONTROL is cleared. nouveau DRM init sets that bit after an
# early oneshot, so a boot timer retries once the GPU has modeset. Other
# dual-GPU gmux Macs need confirmation.

if omarchy-hw-match "MacBookPro11,3"; then
  echo "Detected MacBookPro11,3, applying gmux backlight PWM fix..."

  sudo mkdir -p /etc/systemd/system

  # PWM off/on goes through brightnessctl/logind (the active seat). An earlier
  # revision world-wrote these sysfs files; drop that so other accounts cannot
  # blank the panel.
  sudo rm -f /etc/udev/rules.d/99-omarchy-gmux-backlight.rules
  if [[ -e /sys/class/backlight/gmux_backlight/brightness ]]; then
    sudo chmod 644 /sys/class/backlight/gmux_backlight/brightness \
      /sys/class/backlight/gmux_backlight/bl_power 2>/dev/null || true
  fi

  sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-gmux-bridge.service" \
    /etc/systemd/system/omarchy-gmux-bridge.service
  sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-gmux-bridge.timer" \
    /etc/systemd/system/omarchy-gmux-bridge.timer

  sudo systemctl daemon-reload
  # Drop leftover RemainAfterExit=yes from the first revision so the timer can
  # start the unit again after nouveau modeset.
  sudo systemctl stop omarchy-gmux-bridge.service 2>/dev/null || true
  sudo systemctl enable omarchy-gmux-bridge.service
  sudo systemctl enable omarchy-gmux-bridge.timer
  sudo systemctl start omarchy-gmux-bridge.service 2>/dev/null || true
  sudo systemctl start omarchy-gmux-bridge.timer 2>/dev/null || true
fi
