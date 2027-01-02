echo "Use dark fallback icons for Qt apps on dark themes"

qt_config="${XDG_CONFIG_HOME:-$HOME/.config}/qtengine/config.json"
[[ -f $qt_config && $(jq -r '.theme.iconTheme // "Adwaita"' "$qt_config") == "Adwaita" ]] || exit 0

# A read-only state or config directory cannot take the lock or the replacement file.
for write_dir in "$HOME/.local/state/omarchy" "$(dirname -- "$(realpath "$qt_config")")"; do
  while [[ ! -e $write_dir && ! -L $write_dir ]]; do
    write_dir=$(dirname -- "$write_dir")
  done
  if [[ ! -d $write_dir || ! -w $write_dir ]]; then
    echo "Skipping Qt icon theme sync because its user paths are read-only"
    exit 0
  fi
done

"$OMARCHY_PATH/bin/omarchy-theme-set-qt"
