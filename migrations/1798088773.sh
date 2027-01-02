echo "Remove the second Sunshine start from Hyprland autostart"

# Keep the line where the systemd unit isn't enabled: it is the only start there.
if [[ -f $HOME/.config/hypr/autostart.lua ]] && systemctl --user is-enabled --quiet app-dev.lizardbyte.app.Sunshine.service; then
  omarchy-sunshine-cleanup-autostart
fi
