# Seed the Omarchy icon theme once. Its selected app icons override standard
# hicolor icons, and hicolor supplies standard file types and generic icons.
ICON_THEME="${XDG_DATA_HOME:-$HOME/.local/share}/icons/Omarchy/index.theme"
if [[ ! -e $ICON_THEME ]]; then
  install -Dm644 "$OMARCHY_PATH/config/icons/Omarchy/index.theme" "$ICON_THEME"
fi
