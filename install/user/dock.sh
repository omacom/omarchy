# The dock stands on a blurred backdrop by default, and Hyprland blurs behind it
# only while the dock-glassy flag is placed. This runs before any Hyprland
# session exists, so place the flag directly rather than through omarchy-dock.
if [[ $(omarchy-dock backdrop) == "on" ]]; then
  toggles="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"
  mkdir -p "$toggles"
  cp "$OMARCHY_PATH/default/hypr/toggles/dock-glassy.lua" "$toggles/"
fi
