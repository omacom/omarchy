#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const media = requireFromRoot('shell/plugins/services/media/MediaModel.js')

const track = { trackTitle: 'Song', trackArtist: 'Artist', trackArtUrl: 'file:///cover.jpg', isPlaying: true }
const skip = { message: media.osdMessage(track, ''), wasPlaying: true }
assert(media.skipLanded(skip, { ...track, trackTitle: 'Next song' }), 'media shows the track a skip lands on')
assert(!media.skipLanded(skip, { ...track, trackArtUrl: 'file:///late.jpg' }), 'media does not treat a track as new when its art arrives')

// Chromium clears its metadata for a moment mid-skip: the skip OSD waits for the next title.
assert(!media.skipLanded(skip, { trackArtUrl: '', isPlaying: true }), 'media waits through blank metadata mid-skip')

// Chrome has one player for all its tabs: while Spotify stops mid-skip it reports a paused YouTube tab.
const otherTab = { trackTitle: 'Some video', trackArtist: 'Channel', isPlaying: false }
assert(!media.skipLanded(skip, otherTab), 'media waits through another tab\'s paused media mid-skip')
assert(media.skipLanded({ ...skip, wasPlaying: false }, otherTab), 'media shows a paused track when the skip was made paused')

const boosted = media.volumeKeyStep('raise', 130.4, true)
assert(boosted.percent === 130.4 && !boosted.muted, 'volume up preserves the exact boosted level and unmutes')
assert(media.volumeKeyStep('raise', 98, false).percent === 100, 'volume up still stops at 100%')
assert(media.volumeKeyStep('lower', 130.4, false).percent === 125, 'volume down still steps down from a boosted level')
JS

tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
export PATH="$tmp:$ROOT/bin:$PATH" OMARCHY_SYSTEM_BIN_DIR="" MEDIA_CALLS="$tmp/calls"
cat >"$tmp/omarchy-shell" <<'SH'
#!/bin/bash
echo "$*" >>"$MEDIA_CALLS"
printf '%s\n' "$MEDIA_REPLY"
exit "${MEDIA_EXIT:-0}"
SH
chmod +x "$tmp/omarchy-shell"

export MEDIA_REPLY='{"hasPlayer":true,"playing":true,"identity":"Chromium","title":"Track 1","artist":"Artist","canGoNext":false}'
output=$(omarchy media)
[[ $output == *Playing* && $output == *"Track 1"*Artist* && $output == *Chromium* ]] || fail "bare media shows the playing track and player" "$output"
[[ $(<"$MEDIA_CALLS") == "media status" ]] || fail "media defaults to the shell status"
omarchy media status --json | jq -e '.title == "Track 1" and .canGoNext == false' >/dev/null || fail "media keeps shell metadata"
output=$(MEDIA_REPLY='{"hasPlayer":true,"playing":false,"desktopEntry":"cliamp"}' omarchy-media status)
[[ $output == *cliamp* && $output != *Playing* ]] || fail "an idle player needs no track metadata" "$output"
pass "media reports the current player and track in text and JSON"

for action in play pause next previous; do
  : >"$MEDIA_CALLS"
  output=$(MEDIA_REPLY=ok omarchy media "$action" --json)
  [[ $(<"$MEDIA_CALLS") == "media $action" ]] || fail "media sends $action exactly once"
  jq -e --arg action "$action" '.ok == true and .action == $action' <<<"$output" >/dev/null || fail "media acknowledges $action"
done
pass "media dispatches playback actions through the shell"

output=$(MEDIA_REPLY='{"hasPlayer":false}' omarchy media status --json) || fail "empty playback is a successful status query"
jq -e '.hasPlayer == false' <<<"$output" >/dev/null || fail "empty playback preserves the shell status"
output=$(MEDIA_REPLY='{"hasPlayer":false}' omarchy media) || fail "empty playback succeeds in text mode"
[[ $output == "No media player found." ]] || fail "empty playback explains that no player exists" "$output"
status=0
output=$(MEDIA_EXIT=1 MEDIA_REPLY='' omarchy media status --json) || status=$?
(( status == 1 )) && jq -e '.ok == false and .error' <<<"$output" >/dev/null || fail "an unreachable shell fails the status query"
pass "media distinguishes an empty player list from an unreachable shell"
for reply in unhandled "" unexpected; do
  status=0
  output=$(MEDIA_REPLY="$reply" omarchy media next --json) || status=$?
  (( status == 1 )) && jq -e '.ok == false and .error' <<<"$output" >/dev/null || fail "only ok acknowledges next" "$output"
done
MEDIA_REPLY=ok MEDIA_EXIT=1 omarchy-media play 2>"$tmp/error" && fail "a failed call cannot acknowledge play"
MEDIA_REPLY='{}' omarchy-media status 2>"$tmp/error" && fail "missing player state is not valid status"
: >"$MEDIA_CALLS"
omarchy media play pause 2>"$tmp/error" && fail "media rejects extra actions"
[[ ! -s $MEDIA_CALLS ]] || fail "invalid arguments must not change playback"
pass "media rejects unhandled actions, failed calls and invalid arguments"
