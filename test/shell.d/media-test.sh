#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const media = requireFromRoot('shell/plugins/services/media/MediaModel.js')

// Chromium clears its metadata for a moment mid-skip: the skip OSD waits for the next title.
const track = { trackTitle: 'Song', trackArtist: 'Artist', trackArtUrl: 'file:///cover.jpg' }
const before = media.trackSignature(track)
assert(media.trackChanged(before, { ...track, trackTitle: 'Next song' }), 'media detects the next track arriving')
assert(!media.trackChanged(before, { trackArtUrl: '' }), 'media waits through blank metadata mid-skip')
assert(!media.trackChanged(before, { ...track }), 'media does not treat an unchanged track as arrived')

// Bluetooth headsets resend Pause until playback stops: a repeat on a paused player is a silent no-op.
assert(media.actionAlreadyDone({ isPlaying: false, canPause: true }, 'pause'), 'media skips Pause on a paused player')
assert(!media.actionAlreadyDone({ isPlaying: true, canPause: true }, 'pause'), 'media still pauses a playing player')
assert(media.actionAlreadyDone({ isPlaying: true, canPlay: true }, 'play'), 'media skips Play on a playing player')
assert(!media.actionAlreadyDone({ isPlaying: false, canPlay: true }, 'playPause'), 'media leaves the toggle alone')
JS
