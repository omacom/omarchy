#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

osd_bin="$ROOT/bin/omarchy-osd"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"

cat >"$work/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$SHELL_CALL"
SH
chmod +x "$work/bin/omarchy-shell"

run_osd() {
  rm -f "$work/shell.call" "$work/stderr"
  set +e
  PATH="$work/bin:$PATH" SHELL_CALL="$work/shell.call" "$osd_bin" "$@" 2>"$work/stderr"
  osd_rc=$?
  set -e
}

# Valid values: negative clamps to 0, decimals truncate, leading zeros strip,
# and boosted (>100) / huge values pass through without arithmetic overflow.
expect_progress() {
  local raw="$1" expected="$2" payload actual has_progress_text
  run_osd -p "$raw" -d 3000
  ((osd_rc == 0)) || fail "omarchy-osd -p '$raw' exited $osd_rc" "$(cat "$work/stderr")"
  payload=$(sed -n 's/^-q osd show //p' "$work/shell.call")
  actual=$(jq -r '.value' <<<"$payload")
  [[ $actual == "$expected" ]] || fail "omarchy-osd -p '$raw' value" "expected: $expected"$'\n'"actual:   $actual"
  has_progress_text=$(jq -r 'has("progressText")' <<<"$payload")
  [[ $has_progress_text == "false" ]] || fail "omarchy-osd -p '$raw' omits dead progressText" "payload: $payload"
  pass "omarchy-osd -p '$raw' sends value '$expected' without progressText"
}

expect_progress "0" "0"
expect_progress "50" "50"
expect_progress "08" "8"
expect_progress "09" "9"
expect_progress "50.7" "50"
expect_progress "-1" "0"
expect_progress "-0.5" "0"
expect_progress "125" "125"
expect_progress "150" "150"
expect_progress "9223372036854775808" "9223372036854775808"

# Invalid progress values are rejected with no IPC call.
expect_invalid() {
  local raw="$1" err
  run_osd -p "$raw" -d 3000
  ((osd_rc == 1)) || fail "omarchy-osd -p '$raw' exits 1" "actual exit: $osd_rc"
  [[ ! -e "$work/shell.call" ]] || fail "omarchy-osd -p '$raw' skips omarchy-shell"
  err=$(cat "$work/stderr")
  [[ $err == "Invalid progress value: $raw" ]] || fail "omarchy-osd -p '$raw' stderr" "expected: Invalid progress value: $raw"$'\n'"actual:   $err"
  pass "omarchy-osd -p '$raw' rejected"
}

expect_invalid "abc"
expect_invalid ""
expect_invalid " 50"
expect_invalid "+50"
expect_invalid "1e2"

run_node_test <<'JS'
const OsdModel = requireFromRoot('shell/plugins/osd/OsdModel.js')

const neg = OsdModel.stateForShow('', '', '-1', '100', '3000')
assertEqual(neg.hasProgress, true, 'negative hasProgress')
assertEqual(neg.value, 0, 'negative bar value clamps to 0')
assertEqual(neg.message, '0%', 'negative label clamps to 0%')

const boosted = OsdModel.stateForShow('volume-high', '', '125', '100', '3000')
assertEqual(boosted.hasProgress, true, 'boosted hasProgress')
assertEqual(boosted.value, 100, 'boosted bar value clamps to maxValue')
assertEqual(boosted.message, '125%', 'boosted label keeps >100%')

const localized = OsdModel.stateForShow('brightness', '', '42', '100', '1500', v => `[${v}]`)
assertEqual(localized.value, 42, 'localized bar value')
assertEqual(localized.message, '[42]%', 'localized label uses fmt')

const scaled = OsdModel.stateForShow('brightness', '', '1', '2', '1200')
assertEqual(scaled.value, 1, 'scaled bar value')
assertEqual(scaled.message, '50%', 'scaled label derives percent from maxValue')

const msg = OsdModel.stateForShow('volume-high', 'Muted', '50', '100', '1200')
assertEqual(msg.hasProgress, false, 'explicit message disables progress')
assertEqual(msg.message, 'Muted', 'explicit message preserved')

const lockVol = OsdModel.stateForShow('volume-high', '', '65', '100', '1200')
assertDeepEqual(
  OsdModel.lockState(lockVol),
  {
    iconKey: 'volume-high',
    maxValue: 100,
    hasProgress: true,
    value: 65,
    message: '65%',
    icon: OsdModel.iconFor('volume-high', 65),
    duration: 1200
  },
  'volume progress OSD passes through on lock'
)

const boostedLock = OsdModel.stateForShow('volume-high', '', '125', '100', '1200')
assertEqual(OsdModel.lockState(boostedLock).value, 100, 'boosted volume bar stays clamped on lock')
assertEqual(OsdModel.lockState(boostedLock).message, '125%', 'boosted volume label keeps >100% on lock')

const spoofedProgress = Object.assign({}, OsdModel.stateForShow('brightness', '', '40', '100', '1200'), { message: 'Spoofed text' })
assertEqual(OsdModel.lockState(spoofedProgress).message, '40%', 'lock progress OSD recomputes percentage instead of trusting message text')

const kbd = OsdModel.stateForShow('keyboard', '', '80', '100', '9000')
assertEqual(OsdModel.lockState(kbd).duration, OsdModel.LOCK_MAX_DURATION_MS, 'lock OSD clamps excessive durations')

const mic = OsdModel.stateForShow('microphone-muted', 'Microphone muted', '', '100', '1200')
assertDeepEqual(
  OsdModel.lockState(mic),
  {
    iconKey: 'microphone-muted',
    maxValue: 100,
    hasProgress: false,
    value: 0,
    message: 'Microphone muted',
    icon: OsdModel.iconFor('microphone-muted', -1),
    duration: 1200
  },
  'microphone status OSD keeps its status message on lock'
)

const sinkSwitch = OsdModel.stateForShow('volume-high', 'AirPods Pro', '', '100', '1200')
assertEqual(OsdModel.lockState(sinkSwitch).message, '', 'audio output switch becomes icon-only on lock so device names do not leak')

const noAudioDevices = OsdModel.stateForShow('volume-muted', 'No audio devices found', '', '100', '1200')
assertDeepEqual(
  OsdModel.lockState(noAudioDevices),
  {
    iconKey: 'volume-muted',
    maxValue: 100,
    hasProgress: false,
    value: 0,
    message: '',
    icon: OsdModel.iconFor('volume-muted', -1),
    duration: 1200
  },
  'no-audio-devices output switch shows muted icon on lock'
)

const media = OsdModel.stateForShow('media-pause', 'Private Podcast Episode', '', '100', '1200')
assertEqual(OsdModel.lockState(media).message, '', 'media OSD becomes icon-only on lock so track titles do not leak')

const launch = OsdModel.stateForShow('󱓞', 'Launching Signal', '', '100', '13000')
assertEqual(OsdModel.lockState(launch), null, 'app launch OSD is suppressed on lock')

const arbitrary = OsdModel.stateForShow('custom-glyph', 'Session expired', '', '100', '1200')
assertEqual(OsdModel.lockState(arbitrary), null, 'unknown icon keys are suppressed on lock')

const sticky = OsdModel.stateForShow('volume-high', '', '50', '100', '0')
assertEqual(OsdModel.lockState(sticky), null, 'sticky (duration 0) OSDs are suppressed on lock')
JS
