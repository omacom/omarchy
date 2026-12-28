echo "Restage a theme that turns shadows off so floating windows lose theirs"

# The current theme is a copy staged by omarchy-theme-set, so one staged before
# this only tells floating workspaces to stay flat once it is refreshed.
staged="$HOME/.local/state/omarchy/current/theme"
if [[ -f $staged/theme.toml ]] &&
  grep -qs '\["shadow"\].*\["enabled"\] = false' "$staged/hyprland.lua" &&
  ! grep -q '^o\.floating_shadows' "$staged/hyprland.lua"; then
  omarchy-theme-refresh
fi
