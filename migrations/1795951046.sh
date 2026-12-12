echo "Add Active Agents bar panel and live-activity hooks for installed coding agents"

plugin_manifest="$OMARCHY_PATH/shell/plugins/panels/active-agents/manifest.json"
if [[ ! -r $plugin_manifest ]]; then
  echo "Waiting for omarchy to ship the Active Agents panel"
  exit 75
fi

"$OMARCHY_PATH/bin/omarchy-agent-integrate-state" --installed

omarchy-shell -q shell rescanPlugins 2>/dev/null || true

config_file="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/shell.json"
if [[ -s $config_file ]] && jq -e '(.disabledPlugins // []) | index("omarchy.active-agents")' "$config_file" >/dev/null 2>&1; then
  echo "Active Agents panel is disabled in shell.json; skipping bar placement"
  exit 0
fi

omarchy-bar put omarchy.active-agents --after omarchy.indicators
