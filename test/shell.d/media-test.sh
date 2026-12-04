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

// Behind a speaker tuning the volume keys step the speakers in the shell, not through the script.
const speakers = 'alsa_output.pci-0000_00_1f.3.analog-stereo'
assertEqual(media.volumeKeySinkName('omarchy_speaker_tuning', speakers, true), speakers, 'volume keys step the speakers behind a tuning')
assertEqual(media.volumeKeySinkName('omarchy_speaker_tuning', speakers, false), '', 'volume keys leave a tuning to the script until its resolve settles')
assertEqual(media.volumeKeySinkName('omarchy_speaker_tuning', 'omarchy_speaker_tuning', true), '', 'volume keys leave a tuning that did not resolve to the script')
JS
