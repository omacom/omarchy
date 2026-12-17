echo "Keep fcitx5's virtual keyboard persistent across input-method activations"

# Fcitx recreates its virtual keyboard every time the input method activates
# or deactivates. Hyprland promotes each fresh device to the seat keyboard,
# so moving between a terminal and a text field (the menu's search line,
# say) can strand letter keys until the grab is released (#23498). The
# shipped waylandim.conf keeps one virtual keyboard instead; an existing
# user-written waylandim.conf is left alone.
omarchy-input-method configure --defaults

# Fcitx reads PersistentVirtualKeyboard only at startup, so a running
# instance keeps recreating the device until it restarts. Outside a
# graphical session the unit starts at the next login and reads it then.
if systemctl --user is-active --quiet graphical-session.target; then
  if ! omarchy-restart-xcompose; then
    echo "Fcitx did not restart; the persistent virtual keyboard applies at the next login."
  fi
fi
