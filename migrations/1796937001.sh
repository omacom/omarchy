echo "Install and select the Omarchy icon theme for existing users"

omarchy-pkg-drop papirus-icon-theme || true
install -Dm644 "$OMARCHY_PATH/config/icons/Omarchy/index.theme" "${XDG_DATA_HOME:-$HOME/.local/share}/icons/Omarchy/index.theme"
omarchy-theme-set-gnome
omarchy-theme-set-qt || true
