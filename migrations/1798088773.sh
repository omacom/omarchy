echo "Remove the second Sunshine start from Hyprland autostart"

autostart="$HOME/.config/hypr/autostart.lua"

[[ -f $autostart ]] || exit 0

# Keep the line where the systemd unit isn't enabled: it is the only start there.
if systemctl --user is-enabled --quiet app-dev.lizardbyte.app.Sunshine.service; then
  sed --follow-symlinks -i '\|^o\.launch_on_start("sunshine")$|d' "$autostart"
fi
