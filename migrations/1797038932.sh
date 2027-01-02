echo "Install Capitaine cursors for existing Omarchy users"

omarchy-pkg-add capitaine-cursors || true

# GTK apps reading the GNOME preference keep the old theme until it is set, but do
# not replace a cursor the user chose themselves.
current=$(gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null || true)
# A recorded choice is authoritative, including an explicit Adwaita pick. Only
# replace the schema default when the user has not chosen a cursor.
cursor_choice="$HOME/.local/state/omarchy/current/cursors.name"
if [[ -f $cursor_choice ]]; then
  current=""
fi
case "$current" in
  "''" | "'Adwaita'" | "'capitaine-cursors'" | "'capitaine-cursors-light'") ;;
  *) current="" ;;
esac
if [[ -n $current ]]; then
  state_home="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy"
  colors_file="$state_home/current/theme/colors.toml"
  # Resolve light/dark the same way default/hypr/envs.lua does so GTK and
  # Hyprland pick the same Capitaine variant: an explicit mode/theme_type, then
  # a legacy light.mode marker, then the background luminance. Keys are tried in
  # priority order, matching how envs.lua reads them.
  mode=""
  if [[ -r $colors_file ]]; then
    for key in mode theme_type; do
      mode=$(sed -n "s/^${key}[[:space:]]*=[[:space:]]*[\"']\([^\"']*\)[\"'].*/\1/p" "$colors_file" | head -n1)
      if [[ -n $mode ]]; then
        break
      fi
    done
  fi
  if [[ $mode != "light" && $mode != "dark" ]]; then
    if [[ -f $state_home/current/theme/light.mode ]]; then
      mode="light"
    else
      background=""
      if [[ -r $colors_file ]]; then
        for key in background bg color0; do
          background=$(sed -n "s/^${key}[[:space:]]*=[[:space:]]*[\"']\(\#[0-9A-Fa-f]\{6\}\)[\"'].*/\1/p" "$colors_file" | head -n1)
          if [[ -n $background ]]; then
            break
          fi
        done
      fi
      mode="dark"
      if [[ $background =~ ^#([0-9A-Fa-f]{2})([0-9A-Fa-f]{2})([0-9A-Fa-f]{2})$ ]]; then
        if (( 16#${BASH_REMATCH[1]} + 16#${BASH_REMATCH[2]} + 16#${BASH_REMATCH[3]} > 382 )); then
          mode="light"
        fi
      fi
    fi
  fi
  if [[ $mode == "light" ]]; then
    cursor_theme="capitaine-cursors"
  else
    cursor_theme="capitaine-cursors-light"
  fi
  gsettings set org.gnome.desktop.interface cursor-theme "$cursor_theme" 2>/dev/null || true
fi
