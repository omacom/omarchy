#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const osd = requireFromRoot('shell/plugins/osd/OsdModel.js')

const vol = osd.stateForShow('volume-high', '', '65', '100', '1200')
assertDeepEqual(
  osd.lockState(vol),
  {
    iconKey: 'volume-high',
    maxValue: 100,
    hasProgress: true,
    value: 65,
    message: '65%',
    icon: osd.iconFor('volume-high', 65),
    duration: 1200
  },
  'volume progress OSD passes through on lock'
)

const boostedVol = osd.stateForShow('volume-high', '', '125', '100', '1200')
assertEqual(
  osd.lockState(boostedVol).value,
  100,
  'boosted volume bar stays clamped on lock'
)
assertEqual(
  osd.lockState(boostedVol).message,
  '125%',
  'boosted volume label keeps >100% on lock'
)

const customProgressText = Object.assign({}, osd.stateForShow('brightness', '', '40', '100', '1200'), { message: 'Spoofed text' })
assertEqual(
  osd.lockState(customProgressText).message,
  '40%',
  'lock progress OSD recomputes percentage instead of trusting message text'
)

const kbd = osd.stateForShow('keyboard', '', '80', '100', '9000')
assertEqual(
  osd.lockState(kbd).duration,
  osd.LOCK_MAX_DURATION_MS,
  'lock OSD clamps excessive durations'
)

const mic = osd.stateForShow('microphone-muted', 'Microphone muted', '', '100', '1200')
assertDeepEqual(
  osd.lockState(mic),
  {
    iconKey: 'microphone-muted',
    maxValue: 100,
    hasProgress: false,
    value: 0,
    message: 'Microphone muted',
    icon: osd.iconFor('microphone-muted', -1),
    duration: 1200
  },
  'microphone status OSD keeps its status message on lock'
)

const sinkSwitch = osd.stateForShow('volume-high', 'AirPods Pro', '', '100', '1200')
assertEqual(
  osd.lockState(sinkSwitch).message,
  '',
  'audio output switch becomes icon-only on lock so device names do not leak'
)

const noAudioDevices = osd.stateForShow('volume-muted', 'No audio devices found', '', '100', '1200')
assertDeepEqual(
  osd.lockState(noAudioDevices),
  {
    iconKey: 'volume-muted',
    maxValue: 100,
    hasProgress: false,
    value: 0,
    message: '',
    icon: osd.iconFor('volume-muted', -1),
    duration: 1200
  },
  'no-audio-devices output switch shows muted icon on lock'
)

const media = osd.stateForShow('media-pause', 'Private Podcast Episode', '', '100', '1200')
assertEqual(
  osd.lockState(media).message,
  '',
  'media OSD becomes icon-only on lock so track titles do not leak'
)

const launch = osd.stateForShow('󱓞', 'Launching Signal', '', '100', '13000')
assertEqual(osd.lockState(launch), null, 'app launch OSD is suppressed on lock')

const arbitrary = osd.stateForShow('custom-glyph', 'Session expired', '', '100', '1200')
assertEqual(osd.lockState(arbitrary), null, 'unknown icon keys are suppressed on lock')

const sticky = osd.stateForShow('volume-high', '', '50', '100', '0')
assertEqual(osd.lockState(sticky), null, 'sticky (duration 0) OSDs are suppressed on lock')
JS

# omarchy-audio-output-switch passes an explicit volume-muted icon when no
# audio outputs exist so the lock screen filter shows icon-only feedback.
no_dev_dir=$(mktemp -d)
trap 'rm -rf "$no_dev_dir"' EXIT
mkdir -p "$no_dev_dir/bin"
cat >"$no_dev_dir/bin/pactl" <<'SH'
#!/bin/bash
if [[ $* == *"-f json list sinks"* ]]; then
  echo '[]'
fi
SH
cat >"$no_dev_dir/bin/omarchy-osd" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OSD_CALL_FILE"
SH
cat >"$no_dev_dir/bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' "$1"
SH
cat >"$no_dev_dir/bin/omarchy-audio-tuning" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$no_dev_dir/bin/"*
rc=0
OSD_CALL_FILE="$no_dev_dir/osd.call" PATH="$no_dev_dir/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-audio-output-switch" 2>/dev/null || rc=$?
if (( rc != 1 )) || ! grep -Fq -- "-i volume-muted -m audio.noDevices" "$no_dev_dir/osd.call"; then
  fail "omarchy-audio-output-switch sends -i volume-muted and exits 1 when no outputs exist (rc=$rc)"
fi
rm -rf "$no_dev_dir"
trap - EXIT
pass "omarchy-audio-output-switch sends -i volume-muted and exits 1 when no outputs exist"

require_quickshell "lock OSD test"

run_qml_fixture lock-osd "OSD renders on the lock surface while locked, sanitizes payloads, and clears on lock transitions" Ui Commons
