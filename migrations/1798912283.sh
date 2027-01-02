echo "Let Ristretto use the user's chosen icon set"

# The current theme is a copy staged by omarchy-theme-set, so Ristretto keeps
# its staged Cutout icon override until it is refreshed.
theme=$(cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null || true)
if [[ $theme == "ristretto" && -f $HOME/.local/state/omarchy/current/theme/unpacked/icons ]]; then
  omarchy-theme-refresh
fi
