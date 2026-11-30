echo "Let the dock's Agent icon stop launching once the agents panel opens"

# The installed launcher is a copy, so it gets the line its shipped one has.
installed=$HOME/.local/share/applications/omarchy-agent.desktop
[[ -f $installed ]] || exit 0
grep -q '^X-Omarchy-Launch-Panel=' "$installed" && exit 0

# Staged beside the file a symlink points at and renamed over it, so a failed
# write leaves the launcher whole and the migration pending, and a link stays one.
target=$(readlink -f "$installed")
staged=$(mktemp "$target.XXXXXX")
trap 'rm -f "$staged"' EXIT
awk '!done && /^\[Desktop Entry\][[:space:]]*$/ { print; print "X-Omarchy-Launch-Panel=omarchy.agents"; done = 1; next } { print }' "$target" >"$staged"
chmod --reference="$target" "$staged"
mv -f "$staged" "$target"
