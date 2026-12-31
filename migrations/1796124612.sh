echo "Draw icon-set icons for local models and desktop AI apps"

# Earlier runs of omarchy-models-launchers wrote regular fallback SVGs straight
# into the user's hicolor icon directory, which kept omarchy-theme-set-icons
# from linking the active icon set's themed icons over them. Clear only the
# dark tiles omarchy-models-launchers generated, leaving any user-drawn SVG.
icons_dir="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/scalable/apps"
shopt -s nullglob
for icon in "$icons_dir"/omarchy-models-*.svg; do
  [[ -f $icon && ! -L $icon ]] || continue
  if grep -q '<rect x="32" y="32" width="448" height="448" rx="104" fill="#16161e"' "$icon"; then
    rm -f "$icon"
  fi
done

# Render the new local-model and desktop AI app icons right away, then refresh
# any existing local-model launchers so they pick up X-Omarchy-Titlebar-Icon
# and seed fallback tiles for the Original icon set.
omarchy-theme-set-icons || true
launchers=("${XDG_DATA_HOME:-$HOME/.local/share}/applications"/omarchy-models-*.desktop)
if (( ${#launchers[@]} > 0 )); then
  omarchy-models-launchers || true
fi
