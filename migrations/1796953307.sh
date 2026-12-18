echo "Install Omarchy icons for folders and common file types"

icon_theme_dir="${XDG_DATA_HOME:-$HOME/.local/share}/icons/Omarchy"
install -Dm644 "$OMARCHY_PATH/config/icons/Omarchy/index.theme" "$icon_theme_dir/index.theme"

while IFS= read -r -d '' source_icon; do
  relative_path=${source_icon#"$OMARCHY_PATH"/config/icons/Omarchy/}
  target_icon="$icon_theme_dir/$relative_path"
  if [[ ! -e $target_icon ]]; then
    install -Dm644 "$source_icon" "$target_icon"
  fi
done < <(find "$OMARCHY_PATH/config/icons/Omarchy/scalable" -type f -print0)

gtk-update-icon-cache -f -t "$icon_theme_dir" >/dev/null 2>&1 || true
