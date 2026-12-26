echo "Remove the second Sunshine start from Hyprland autostart"

autostart="$HOME/.config/hypr/autostart.lua"

[[ -f $autostart ]] || exit 0

# Keep the line where the systemd unit isn't enabled: it is the only start there.
if systemctl --user is-enabled --quiet app-dev.lizardbyte.app.Sunshine.service; then
  target=$(readlink -f "$autostart" 2>/dev/null || printf '%s\n' "$autostart")
  target_dir=$(dirname "$target")
  # sed --follow-symlinks -i needs a writable directory beside the resolved
  # file. A Home Manager link into /nix/store must not block later migrations.
  if [[ -w $target && -w $target_dir ]]; then
    sed --follow-symlinks -i '\|^o\.launch_on_start("sunshine")$|d' "$autostart"
  fi
fi
