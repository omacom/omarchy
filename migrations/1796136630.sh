echo "Blur behind the dock for its backdrop, which now comes with a workspace's first window"

# The dock's backdrop was off unless turned on. It now comes once the workspace
# has a window unless turned off, and Hyprland only blurs behind the dock while
# the dock-glassy toggle is on.
toggles_dir="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"

if [[ $(omarchy-dock backdrop) != "off" && ! -f $toggles_dir/dock-glassy.lua ]]; then
  mkdir -p "$toggles_dir"
  cp "$OMARCHY_PATH/default/hypr/toggles/dock-glassy.lua" "$toggles_dir/"
  OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-restart-hyprctl
fi
