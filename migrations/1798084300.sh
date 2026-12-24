echo "Refresh saved Glassy rules so they use cached blur"

toggles_dir="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/toggles/hypr"
for name in bar-glassy dock-glassy window-glassy; do
  if [[ -f $toggles_dir/$name.lua ]]; then
    cp "$OMARCHY_PATH/default/hypr/toggles/$name.lua" "$toggles_dir/$name.lua"
  fi
done
# A live upgrade from Omarchy 3 is still swapping the configuration.
if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-} != "1" ]]; then
  hyprctl reload >/dev/null 2>&1 || true
fi
