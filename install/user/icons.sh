# Install Omarchy's icon index and seed built-in icons without replacing
# additional icons the user may have added to this theme.
icon_theme_dir="${XDG_DATA_HOME:-$HOME/.local/share}/icons/Omarchy"
icon_theme_index="$icon_theme_dir/index.theme"

install -Dm644 "$OMARCHY_PATH/config/icons/Omarchy/index.theme" "$icon_theme_index"

for source_icon in "$OMARCHY_PATH"/config/icons/Omarchy/scalable/*/*; do
  [[ -f $source_icon ]] || continue
  relative_path=${source_icon#"$OMARCHY_PATH"/config/icons/Omarchy/}
  target_icon="$icon_theme_dir/$relative_path"
  if [[ ! -e $target_icon ]]; then
    install -Dm644 "$source_icon" "$target_icon"
  fi
done

if [[ -f $icon_theme_index ]]; then
  gtk-update-icon-cache -f -t "$icon_theme_dir" >/dev/null 2>&1 || true
fi
