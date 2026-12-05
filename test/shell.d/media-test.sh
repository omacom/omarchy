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
JS
