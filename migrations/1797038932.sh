echo "Install Capitaine cursors for existing Omarchy users"

omarchy-pkg-add capitaine-cursors

# GTK apps reading the GNOME preference keep the old theme until it is set, but do
# not replace a cursor the user chose themselves.
current=$(gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null || true)
case "$current" in
  "''" | "'Adwaita'" | "'capitaine-cursors'" | "'capitaine-cursors-light'") ;;
  *) current="" ;;
esac
if [[ -n $current ]]; then
  if [[ -f "$HOME/.config/omarchy/current/theme/light.mode" ]]; then
    cursor_theme="capitaine-cursors"
  else
    cursor_theme="capitaine-cursors-light"
  fi
  gsettings set org.gnome.desktop.interface cursor-theme "$cursor_theme" 2>/dev/null || true
fi
