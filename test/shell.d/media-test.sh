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

// Chrome has one player for all its tabs: while Spotify stops mid-skip it reports a paused YouTube tab.
const otherTab = { trackTitle: 'Some video', trackArtist: 'Channel', isPlaying: false }
assert(!media.trackChanged(before, otherTab, true), 'media waits through another tab\'s paused media mid-skip')

// Quick skips in a row: after showing one track, the OSD follows the player to the one it lands on.
const next = { ...track, trackTitle: 'Next song', isPlaying: true }
const shown = { before: media.trackSignature(next), wasPlaying: true, shown: media.osdMessage(next, ''), attempts: 0 }
assert(media.skipOsdStep({ before, wasPlaying: true, attempts: 0 }, next) === 'show', 'media shows the track a skip lands on')
assert(media.skipOsdStep(shown, otherTab) === 'wait', 'media keeps a shown track through another tab mid-skip')
assert(media.skipOsdStep(shown, { ...next, trackArtUrl: 'file:///late.jpg' }) === 'wait', 'media does not show a track again when its art arrives')
assert(media.skipOsdStep(shown, { ...next, trackTitle: 'Last song' }) === 'show', 'media shows the track a later skip lands on')
assert(media.skipOsdStep({ ...shown, attempts: 10 }, next) === 'done', 'media stops following a settled player')
JS
