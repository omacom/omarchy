echo "Stop the burst of static when playback resumes through speaker tuning"

# The lookahead limiter keeps its last few milliseconds of audio while the
# filter node is paused and plays them when the next stream starts. Keep both
# filter nodes running until the speaker sink itself suspends.
fragment="${XDG_CONFIG_HOME:-$HOME/.config}/pipewire/omarchy-speaker-tuning.conf.d/90-tuning.conf"

# Preserve any explicit user setting and only edit a fragment with both expected anchors.
if [[ ! -f $fragment || -L $fragment ]] || grep -Eq '^[[:space:]]*node\.pause-on-idle[[:space:]]*=' "$fragment"; then
  exit 0
fi

capture='^([[:space:]]*)media\.class[[:space:]]*=[[:space:]]*Audio/Sink[[:space:]]*(#.*)?$'
playback='^([[:space:]]*)node\.passive[[:space:]]*=[[:space:]]*true[[:space:]]*(#.*)?$'
if ! grep -Eq "$capture" "$fragment" || ! grep -Eq "$playback" "$fragment"; then
  exit 0
fi

sed -i -E \
  -e "s|$capture|&\n\1node.pause-on-idle = false|" \
  -e "s|$playback|&\n\1node.pause-on-idle = false|" \
  "$fragment"

# A service restart failure should not hold up later migrations after the file was saved.
systemctl --user try-restart omarchy-speaker-tuning.service 2>/dev/null || true
