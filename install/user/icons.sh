# Seed the Omarchy icon theme once. It checks hicolor first, where Omarchy's
# selected app icon set links its rendered icons, then falls back to Papirus.
ICON_THEME="${XDG_DATA_HOME:-$HOME/.local/share}/icons/Omarchy/index.theme"
if [[ ! -e $ICON_THEME ]]; then
  install -Dm644 "$OMARCHY_PATH/config/icons/Omarchy/index.theme" "$ICON_THEME"
fi
