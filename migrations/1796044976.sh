echo "Let the dock's Agent icon stop launching once the agents panel opens"

# The installed launcher is a copy, so it gets the line its shipped one has.
# Written through, so a launcher that is a symlink stays one.
installed=$HOME/.local/share/applications/omarchy-agent.desktop
[[ -f $installed ]] || exit 0
grep -q '^X-Omarchy-Launch-Panel=' "$installed" && exit 0

awk '!done && /^\[Desktop Entry\][[:space:]]*$/ { print; print "X-Omarchy-Launch-Panel=omarchy.agents"; done = 1; next } { print }' "$installed" >"$installed.omarchy-migrate" &&
  cat "$installed.omarchy-migrate" >"$installed"
rm -f "$installed.omarchy-migrate"
