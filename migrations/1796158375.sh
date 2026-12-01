echo "Stop Superwhisper's shortcut bridge, which Hyprland no longer loads"

# A session started before this update still holds the bridge open, and its next config reload would wait on it forever.
pkill -f 'superwhisper.* shortcut-bridge' || true
