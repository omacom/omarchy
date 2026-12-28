echo "Restage a theme that turns shadows off so floating windows lose theirs"

# The current theme is a copy staged by omarchy-theme-set, so one staged before
# this only tells floating workspaces to stay flat once it is refreshed. The
# pattern stays inside the shadow table, whose offset is a table of its own.
staged="$HOME/.local/state/omarchy/current/theme"
if [[ -f $staged/theme.toml ]] &&
  grep -Eqs '\["shadow"\] = \{([^{}]|\{[^{}]*\})*\["enabled"\] = false' "$staged/hyprland.lua" &&
  ! grep -q '^o\.floating_shadows' "$staged/hyprland.lua"; then
  # A theme since renamed or removed can't be restaged, and must not hold back updates.
  omarchy-theme-refresh || echo "Could not refresh the current theme. Set it again to apply this."
fi
