echo "Use dark fallback icons for Qt apps on dark themes"

qt_config="${XDG_CONFIG_HOME:-$HOME/.config}/qtengine/config.json"
if [[ -f $qt_config && $(jq -r '.theme.iconTheme // empty' "$qt_config") == "Adwaita" ]]; then
  "$OMARCHY_PATH/bin/omarchy-theme-set-qt"
fi
