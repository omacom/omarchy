#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const osd = requireFromRoot('shell/plugins/osd/OsdModel.js')

const vol = osd.stateForShow('volume-high', '', '65', '100', '', '1200')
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

const customProgressText = osd.stateForShow('brightness', '', '40', '100', 'Spoofed text', '1200')
assertEqual(
  osd.lockState(customProgressText).message,
  '40%',
  'lock progress OSD recomputes percentage instead of trusting progressText'
)

const kbd = osd.stateForShow('keyboard', '', '80', '100', '', '9000')
assertEqual(
  osd.lockState(kbd).duration,
  osd.LOCK_MAX_DURATION_MS,
  'lock OSD clamps excessive durations'
)

const mic = osd.stateForShow('microphone-muted', 'Microphone muted', '', '100', '', '1200')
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

const sinkSwitch = osd.stateForShow('volume-high', 'AirPods Pro', '', '100', '', '1200')
assertEqual(
  osd.lockState(sinkSwitch).message,
  '',
  'audio output switch becomes icon-only on lock so device names do not leak'
)

const media = osd.stateForShow('media-pause', 'Private Podcast Episode', '', '100', '', '1200')
assertEqual(
  osd.lockState(media).message,
  '',
  'media OSD becomes icon-only on lock so track titles do not leak'
)

const launch = osd.stateForShow('󱓞', 'Launching Signal', '', '100', '', '13000')
assertEqual(osd.lockState(launch), null, 'app launch OSD is suppressed on lock')

const arbitrary = osd.stateForShow('custom-glyph', 'Session expired', '', '100', '', '1200')
assertEqual(osd.lockState(arbitrary), null, 'unknown icon keys are suppressed on lock')

const sticky = osd.stateForShow('volume-high', '', '50', '100', '', '0')
assertEqual(osd.lockState(sticky), null, 'sticky (duration 0) OSDs are suppressed on lock')
JS

require_quickshell "lock OSD test"

run_qml_fixture lock-osd "OSD renders on the lock surface while locked, sanitizes payloads, and clears on lock transitions" Ui Commons
