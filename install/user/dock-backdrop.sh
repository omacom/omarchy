# The dock gets a blurred backdrop once its workspace has a window, and
# Hyprland only blurs behind the dock while the dock-glassy toggle is on. This
# runs before any Hyprland session exists, so place the flag directly rather
# than through omarchy-dock, which reloads Hyprland.
toggles_dir="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"
mkdir -p "$toggles_dir"
cp "$OMARCHY_PATH/default/hypr/toggles/dock-glassy.lua" "$toggles_dir/"
