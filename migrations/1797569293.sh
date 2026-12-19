echo "Use dark fallback icons for Qt apps on dark themes"

qt_config="${XDG_CONFIG_HOME:-$HOME/.config}/qtengine/config.json"
[[ -f $qt_config && $(jq -r '.theme.iconTheme // "Adwaita"' "$qt_config") == "Adwaita" ]] || exit 0

icons_parent="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
while [[ ! -e $icons_parent && ! -L $icons_parent ]]; do
  icons_parent=$(dirname -- "$icons_parent")
done

# Leave read-only user-managed paths alone so later migrations can run.
if [[ ! -d $icons_parent || ! -w $icons_parent || ! -w $(dirname -- "$(realpath "$qt_config")") ]]; then
  echo "Skipping Qt icon theme sync because its user paths are read-only"
  exit 0
fi

"$OMARCHY_PATH/bin/omarchy-theme-set-qt"
