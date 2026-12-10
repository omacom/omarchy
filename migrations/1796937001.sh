echo "Install and select the Omarchy icon theme for existing users"

if omarchy-pkg-missing papirus-icon-theme; then
  omarchy-pkg-add papirus-icon-theme
fi

"$OMARCHY_PATH/install/user/icons.sh"
omarchy-theme-set-gnome
omarchy-theme-set-qt
