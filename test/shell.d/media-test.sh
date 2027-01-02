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

// Only a repeat on the same output can be a bouncing mute key.
const press = { sink: 'alsa_output.speakers', at: 1000 }
assert(!media.muteBounced(press, 'bluez_output.headset', 1100), 'mute follows the newly selected output')
assert(media.muteBounced(press, press.sink, 1249), 'mute ignores a bounce on the same output')
assert(!media.muteBounced(press, press.sink, 1250), 'mute accepts a new press after 250 ms')
assert(!media.muteBounced(press, press.sink, 990), 'a clock correction does not block mute')

const boosted = media.volumeKeyStep('raise', 130.4, true)
assert(boosted.percent === 130.4 && !boosted.muted, 'volume up preserves the exact boosted level and unmutes')
assert(media.volumeKeyStep('raise', 98, false).percent === 100, 'volume up still stops at 100%')
assert(media.volumeKeyStep('lower', 130.4, false).percent === 125, 'volume down still steps down from a boosted level')
JS
