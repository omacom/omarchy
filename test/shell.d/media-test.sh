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

// Bluetooth headsets resend Pause until playback stops: a repeat on a paused player is a silent no-op.
assert(media.actionAlreadyDone({ isPlaying: false, canPause: true }, 'pause'), 'media skips Pause on a paused player')
assert(!media.actionAlreadyDone({ isPlaying: true, canPause: true }, 'pause'), 'media still pauses a playing player')
assert(media.actionAlreadyDone({ isPlaying: true, canPlay: true }, 'play'), 'media skips Play on a playing player')
assert(!media.actionAlreadyDone({ isPlaying: false, canPlay: true }, 'playPause'), 'media leaves the toggle alone')
JS
