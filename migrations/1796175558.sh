echo "Stand the dock on its blurred backdrop unless it was turned off"

# A shell.json that never chose a backdrop now reads as on, so give Hyprland the
# blur behind the dock to match. An explicit off is left alone.
[[ $(omarchy-dock backdrop) == "on" ]] || exit 0

toggles="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"
[[ ! -f $toggles/dock-glassy.lua ]] || exit 0

mkdir -p "$toggles"
cp "$OMARCHY_PATH/default/hypr/toggles/dock-glassy.lua" "$toggles/"

# The Quattro upgrade runs this against a still-running Omarchy 3 session whose
# config is mid-swap, and an update may have replaced the Hyprland binary; the
# reboot or next reload picks the flag up in both cases.
if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} != "1" ]]; then
  OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-restart-hyprctl
fi
