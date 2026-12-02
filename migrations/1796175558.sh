echo "Make the dock glassy unless its backdrop was turned off"

# A shell.json that never chose a dock background now reads as glassy, so give
# Hyprland the blur behind the dock to match. A backdrop turned off stays clear.
[[ $(omarchy-dock background) == "glassy" ]] || exit 0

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
