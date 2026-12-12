# A VM usually renders on the CPU, and low-memory generic aarch64 SBCs
# (<= 4 GiB RAM) typically pair with entry-level GPUs where animations and
# transparency cost every frame, so start them without animations and with
# opaque windows. omarchy-toggle-animations and Appearance > Windows > Window
# Opacity bring them back. This runs before any Hyprland session exists, so
# place the flags directly rather than through the commands, which reload
# Hyprland.
_mem_kb=$(awk '/^MemTotal:/ { print $2; exit }' "${OMARCHY_PROC_ROOT:-/proc}/meminfo" 2>/dev/null)
if omarchy-hw-vm || { [[ $(omarchy-hw-platform 2>/dev/null) == "aarch64" ]] && (( ${_mem_kb:-0} > 0 && ${_mem_kb:-0} <= 4194304 )); }; then
  echo "Detected a virtual machine or low-memory ARM device. Turning off animations and transparency."
  mkdir -p "$HOME/.local/state/omarchy/toggles/hypr"
  cp "$OMARCHY_PATH/default/hypr/toggles/no-animations.lua" "$HOME/.local/state/omarchy/toggles/hypr/"
  cp "$OMARCHY_PATH/default/hypr/toggles/window-opaque.lua" "$HOME/.local/state/omarchy/toggles/hypr/"
fi
unset _mem_kb
