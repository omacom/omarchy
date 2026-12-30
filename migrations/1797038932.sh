echo "Install Capitaine cursors for existing Omarchy users"

omarchy-pkg-add capitaine-cursors || true

# GTK apps reading the GNOME preference keep the old theme until it is set, but do
# not replace a cursor the user chose themselves.
current=$(gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null || true)
case "$current" in
  "''" | "'Adwaita'" | "'capitaine-cursors'" | "'capitaine-cursors-light'") ;;
  *) current="" ;;
esac
if [[ -n $current ]]; then
  state_home="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy"
  if [[ -f "$state_home/current/theme/light.mode" ]]; then
    cursor_theme="capitaine-cursors"
  else
    # Fall back to colors.toml mode, since Omarchy 4 stores the active theme
    # under ~/.local/state and first-party light themes declare mode=light.
    colors_file="$state_home/current/theme/colors.toml"
    mode=""
    if [[ -r $colors_file ]]; then
      mode=$(sed -n 's/^mode[[:space:]]*=[[:space:]]*["''']\([^"''']*\)["'''].*/\1/p' "$colors_file" | head -n1)
    fi
    if [[ $mode == "light" ]]; then
      cursor_theme="capitaine-cursors"
    else
      cursor_theme="capitaine-cursors-light"
    fi
  fi
  gsettings set org.gnome.desktop.interface cursor-theme "$cursor_theme" 2>/dev/null || true
fi
