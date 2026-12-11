echo "Stop the burst of static when playback resumes through speaker tuning"

# The lookahead limiter keeps its last few milliseconds of audio while the
# filter node is paused and plays them when the next stream starts. Keep both
# filter nodes running until the speaker sink itself suspends.
fragment="${XDG_CONFIG_HOME:-$HOME/.config}/pipewire/omarchy-speaker-tuning.conf.d/90-tuning.conf"

if [[ ! -f $fragment || -L $fragment ]] || grep -q 'node.pause-on-idle' "$fragment"; then
  exit 0
fi

sed -i -E \
  -e 's|^([[:space:]]*)media\.class[[:space:]]*=[[:space:]]*Audio/Sink[[:space:]]*$|&\n\1node.pause-on-idle = false|' \
  -e 's|^([[:space:]]*)node\.passive[[:space:]]*=[[:space:]]*true[[:space:]]*$|&\n\1node.pause-on-idle = false|' \
  "$fragment"

if systemctl --user is-active --quiet omarchy-speaker-tuning.service 2>/dev/null; then
  systemctl --user restart omarchy-speaker-tuning.service
fi
