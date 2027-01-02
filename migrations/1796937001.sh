echo "Install and select the Omarchy icon theme for existing users"

omarchy-pkg-drop papirus-icon-theme || true
"$OMARCHY_PATH/bin/omarchy-icons-seed-theme"
omarchy-theme-set-gnome
omarchy-theme-set-qt || true
