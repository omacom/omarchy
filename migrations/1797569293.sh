echo "Use dark fallback icons for Qt apps on dark themes"

qt_config="${XDG_CONFIG_HOME:-$HOME/.config}/qtengine/config.json"
[[ -f $qt_config && $(jq -r '.theme.iconTheme // "Adwaita"' "$qt_config") == "Adwaita" ]] || exit 0

icons_dir="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
write_dirs=(
  "$HOME/.local/state/omarchy"
  "$(dirname -- "$(realpath "$qt_config")")"
  "$icons_dir/omarchy-dark"
  "$icons_dir/breeze"
)
for icon_theme_dir in "$icons_dir/omarchy-dark" "$icons_dir/breeze"; do
  if [[ ! -L $icon_theme_dir && ! -L $icon_theme_dir/index.theme && ! -d $icon_theme_dir/16x16/actions ]]; then
    write_dirs+=("$icon_theme_dir/16x16")
  fi
done

# Leave read-only user-managed paths alone so later migrations can run.
for write_dir in "${write_dirs[@]}"; do
  while [[ ! -e $write_dir && ! -L $write_dir ]]; do
    write_dir=$(dirname -- "$write_dir")
  done
  if [[ ! -d $write_dir || ! -w $write_dir ]]; then
    echo "Skipping Qt icon theme sync because its user paths are read-only"
    exit 0
  fi
done

"$OMARCHY_PATH/bin/omarchy-theme-set-qt"
