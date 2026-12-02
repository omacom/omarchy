echo "Stop Superwhisper's shortcut bridge, which Hyprland no longer loads"

# Reloading with the old settings would start another bridge.
if grep -Fq 'default.hypr.dictation-backend' "$OMARCHY_PATH/default/hypr/omarchy.lua"; then
  echo "Waiting for the omarchy-settings package that removes the dictation integration"
  exit 75
fi

# A session started before this update still holds the bridge open, and its next config reload would wait on it forever.
# The bridge blocks SIGTERM. Reloading right away drops the old config's pipe to the dead bridge.
if pkill -KILL -U "$UID" -f '^([^ ]*/)?superwhisper shortcut-bridge$'; then
  OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-restart-hyprctl >/dev/null 2>&1 || true
fi
