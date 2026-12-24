echo "Switch to the Kite mouse cursor"

# The cursor commands draw with python-cairo, which updates don't bring in. Look
# for the module, since another package, such as python-cairo-git, can supply it.
/usr/bin/python3 -Es -c "import cairo" 2>/dev/null || omarchy-pkg-add python-cairo

# A cursor picked in Omarchy stays.
cursor_choice="$HOME/.local/state/omarchy/current/cursors.name"
[[ ! -e $cursor_choice ]] || exit 0

# So does one set by hand, in the Hyprland config or with a GTK tool: it becomes
# the pick. Adwaita is what everyone had before, so it doesn't count as one.
gtk_cursor=$(gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null | tr -d "'") || true
for theme in "${XCURSOR_THEME:-}" "$gtk_cursor"; do
  if [[ -n $theme && $theme != "Adwaita" ]]; then
    omarchy-cursors set "$theme" 2>/dev/null || true
    [[ ! -e $cursor_choice ]] || exit 0
  fi
done

mkdir -p "${cursor_choice%/*}"
echo kite >"$cursor_choice"

# Every theme switch and login draws the pick again, so a theme that can't be
# drawn right now doesn't hold up the update.
omarchy-theme-set-cursors || true
