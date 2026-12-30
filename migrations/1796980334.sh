echo "Refresh the saved Glassy window rule and foot's background alpha"

toggles="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"
saved="$toggles/window-glassy.lua"

# Only a user who has Glassy on has the saved rule to refresh.
[[ -f $saved ]] || exit 0

old='o.window(".*", { opacity = "0.75 0.75" })'
new='o.window(".*", { opacity = "0.85 0.85" })'
foot_new='o.window("foot", { opacity = "1.0 override 1.0 override" })'
reload=false

# Change only the generated fade line: a user may have put rules of their own
# around it, and replacing the whole file would throw those away. The package
# upgrade hook does not refresh this copy, so without this it keeps the old fade.
tmp=$(mktemp "$saved.XXXXXX") || exit 1
if awk -v old="$old" -v new="$new" -v foot_new="$foot_new" '$0 == old { print new; print foot_new; changed = 1; next } { print } END { exit changed ? 0 : 1 }' "$saved" >"$tmp"; then
  mv "$tmp" "$saved"
  reload=true
else
  rm -f "$tmp"
fi

# Give the current theme foot's see-through background now, rather than at the
# next theme switch, and pass it on to running terminals. Pass the theme dir so
# set-glass skips the user's GTK stylesheet: a read-only gtk.css or dotfiles
# symlink must not fail this migration and hold back every later one.
# currentStateDir in cmd/omarchy-theme ignores XDG_STATE_HOME, so match it here.
theme_dir="$HOME/.local/state/omarchy/current/theme"
omarchy-theme-set-glass "$theme_dir" || true
omarchy-theme-set-foot || true

if [[ $reload == true ]]; then
  OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-restart-hyprctl
fi

exit 0
