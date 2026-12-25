echo "Switch to the Kite mouse cursor"

# The cursor commands draw with python-cairo, which updates don't bring in. Look
# for the module, since another package, such as python-cairo-git, can supply it.
/usr/bin/python3 -Es -c "import cairo" 2>/dev/null || omarchy-pkg-add python-cairo

# A cursor picked in Omarchy stays.
cursor_choice="$HOME/.local/state/omarchy/current/cursors.name"
[[ ! -e $cursor_choice ]] || exit 0

gtk_cursor=$(gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null | tr -d "'") || true
themes=("${XCURSOR_THEME:-}" "${HYPRCURSOR_THEME:-}" "$gtk_cursor")

# GTK apps under XWayland can take their cursor from settings.ini alone.
for settings in "${XDG_CONFIG_HOME:-$HOME/.config}"/gtk-{4,3}.0/settings.ini; do
  [[ -f $settings ]] || continue
  gtk_cursor=$(/usr/bin/python3 -Es - "$settings" 2>/dev/null <<'PYTHON'
import sys
from gi.repository import GLib

settings = GLib.KeyFile()
settings.load_from_file(sys.argv[1], GLib.KeyFileFlags.NONE)
print(settings.get_string("Settings", "gtk-cursor-theme-name"))
PYTHON
  ) || continue
  themes+=("$gtk_cursor")
done

# Adwaita was the default. A pick can be saved even if a running client fails to update.
for theme in "${themes[@]}"; do
  if [[ -n $theme && ${theme,,} != "adwaita" ]]; then
    omarchy-cursors set "$theme" 2>/dev/null || true
    [[ ! -e $cursor_choice ]] || exit 0
  fi
done

mkdir -p "${cursor_choice%/*}"
echo kite >"$cursor_choice"

# Every theme switch and login draws the pick again, so a theme that can't be
# drawn right now doesn't hold up the update.
omarchy-theme-set-cursors || true
