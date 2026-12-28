echo "Bring back the fonts of the theme in use"

# The shell now loads a theme's fonts from a copy that omarchy-theme-set keeps,
# which a theme applied before the update doesn't have.
if [[ -d $HOME/.local/state/omarchy/current/theme/fonts ]]; then
  omarchy-theme-refresh
fi
