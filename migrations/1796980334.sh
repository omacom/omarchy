echo "Refresh the saved Glassy window rule after its opacity and foot changes"

toggles="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"
saved="$toggles/window-glassy.lua"
fresh="$OMARCHY_PATH/default/hypr/toggles/window-glassy.lua"

# Only a user who has Glassy on has the copy, and the package upgrade hook does
# not refresh it: it stays as it was when Glassy was last selected.
[[ -f $saved && -f $fresh ]] || exit 0

# Leave a rule the user has changed themselves alone. Only the copy still
# carrying the old whole-window fade is the generated one this replaces.
grep -q 'opacity = "0.75 0.75"' "$saved" || exit 0

cp "$fresh" "$saved"

# Apply it to the running session now; the next login picks it up otherwise.
omarchy-restart-hyprctl
