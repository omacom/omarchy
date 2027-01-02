#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const media = requireFromRoot('shell/plugins/services/media/MediaModel.js')

const hasStream = (player, name, props = {}) =>
  media.playerHasPlaybackStream(player, [{ ready: true, properties: { 'application.name': name, ...props } }])
assert(hasStream({ identity: '音乐' }, '音乐'), 'media matches player names written in Chinese')
assert(hasStream({ identity: 'Радио 1' }, 'PipeWire ALSA [радио\u00a01]'), 'media treats nonbreaking spaces as word boundaries')
assert(!hasStream({ identity: 'Радио 1' }, 'Музыка 1'), 'media distinguishes player names that share only a number')
assert(!hasStream({ identity: 'mpv' }, 'mpvnet'), 'media ignores embedded fragments of other app names')
assert(hasStream({ desktopEntry: 'org.gnome.Showtime', identity: 'Videos' }, 'Videos'), 'media also checks the player identity')
assert(hasStream({ desktopEntry: 'org.example.Radio' }, 'Web Runtime', { 'application.id': 'org.example.Radio' }), 'media recognizes an application ID behind a runtime label')
assert(hasStream({ identity: 'Chromium' }, 'PipeWire ALSA [Chromium Browser]'), 'media still recognizes a wrapped browser name')

assert(hasStream({ identity: 'YouTube Music' }, 'YouTubeMusic'), 'media keeps compact app labels recognizable')

assert(hasStream({ identity: 'YouTube Music' }, 'org.example.YouTubeMusic'), 'media matches compact names in qualified IDs')
assert(!hasStream({ identity: 'mpv' }, 'org.example.mpvnet'), 'media ignores partial names in qualified IDs')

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

const boosted = media.volumeKeyStep('raise', 130.4, true)
assert(boosted.percent === 130.4 && !boosted.muted, 'volume up preserves the exact boosted level and unmutes')
assert(media.volumeKeyStep('raise', 98, false).percent === 100, 'volume up still stops at 100%')
assert(media.volumeKeyStep('lower', 130.4, false).percent === 125, 'volume down still steps down from a boosted level')
JS
