echo "Remove the second Sunshine start from Hyprland autostart"

autostart="$HOME/.config/hypr/autostart.lua"

[[ -f $autostart ]] && grep -Fxq 'o.launch_on_start("sunshine")' "$autostart" || exit 0

# Keep the line where the systemd unit isn't enabled: it is the only start there.
systemctl --user is-enabled --quiet app-dev.lizardbyte.app.Sunshine.service || exit 0

# sed needs a temporary file beside the resolved target. Leave managed files alone.
if target=$(realpath -e "$autostart") && [[ -w $target && -w $(dirname "$target") ]]; then
  sed --follow-symlinks -i '\|^o\.launch_on_start("sunshine")$|d' "$autostart"
fi
