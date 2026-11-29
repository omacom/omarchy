#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const media = requireFromRoot('shell/plugins/services/media/MediaModel.js')

// Chromium keeps a paused tab's stream open; Tauon closes its stream on pause.
const chromium = { dbusName: 'org.mpris.MediaPlayer2.chromium.instance1', identity: 'Chromium', trackTitle: 'Video', canPlay: true }
const tauon = { dbusName: 'org.mpris.MediaPlayer2.tauon', identity: 'Tauon', trackTitle: 'Song', canPlay: true }
const proxy = { dbusName: 'org.mpris.MediaPlayer2.playerctld', identity: 'playerctld', trackTitle: 'Video', canPlay: true, isPlaying: true }
const withStreams = (...players) => (p) => players.includes(p)

assertEqual(media.idlePlayer([chromium, tauon], tauon, withStreams(chromium)), tauon, 'media keeps the chosen paused player over one holding a stream')
assertEqual(media.idlePlayer([chromium, tauon], null, withStreams(chromium)), chromium, 'media falls back to the stream holder when nothing is chosen')

const chromiumKey = media.playerKey(chromium)
const tauonKey = media.playerKey(tauon)
assert(media.startedOtherPlayer([{ ...chromium, isPlaying: true }, tauon], tauonKey, {}), 'media drops a preference once another player starts')
assert(!media.startedOtherPlayer([{ ...chromium, isPlaying: true }, tauon], tauonKey, { [chromiumKey]: 1 }), 'media keeps a preference chosen while another player was already playing')
assert(!media.startedOtherPlayer([chromium, { ...tauon, isPlaying: true }], tauonKey, {}), 'media keeps a preference when the preferred player starts')
assert(!media.startedOtherPlayer([chromium, tauon, proxy], tauonKey, {}), 'media keeps a preference when only the playerctld proxy starts')
JS
