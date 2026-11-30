echo "Let the dock's Agent icon stop launching once the agents panel opens"

entry=~/.local/share/applications/omarchy-agent.desktop
[[ -f $entry ]] || exit 0
grep -q '^X-Omarchy-Launch-Panel=' "$entry" && exit 0
sed -i '/^\[Desktop Entry\]$/a X-Omarchy-Launch-Panel=omarchy.agents' "$entry"
