# The dock gets a blurred backdrop once its workspace has a window, and
# Hyprland only blurs behind the dock while the dock-glassy toggle is on. This
# runs before any Hyprland session exists, so place the flag directly rather
# than through omarchy-dock, which reloads Hyprland.
mkdir -p "$HOME/.local/state/omarchy/toggles/hypr"
cp "$OMARCHY_PATH/default/hypr/toggles/dock-glassy.lua" "$HOME/.local/state/omarchy/toggles/hypr/"
