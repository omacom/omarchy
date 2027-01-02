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

const boosted = media.volumeKeyStep('raise', 130.4, true)
assert(boosted.percent === 130.4 && !boosted.muted, 'volume up preserves the exact boosted level and unmutes')
assert(media.volumeKeyStep('raise', 98, false).percent === 100, 'volume up still stops at 100%')
assert(media.volumeKeyStep('lower', 130.4, false).percent === 125, 'volume down still steps down from a boosted level')

const service = require('fs').readFileSync(root + '/shell/plugins/services/media/Service.qml', 'utf8')
const methods = ['switchSource', 'playPlayer', 'pausePlayer'].map(name =>
  service.match(new RegExp('function ' + name + '\\([^]*?\\n  }'))[0]).join('\n')
const cycle = new Function('activePlayer', 'sourceCyclePlayers', 'media', 'delta', `
  const { playerKey, canHandleAction } = media
  let preferredPlayerKey = playerKey(activePlayer), pendingTrackOsd = null
  ${methods}
  return [switchSource(delta, true, false), preferredPlayerKey]
`)
const calls = []
const first = { identity: 'A', canPlay: true, play() { calls.push('play A') } }
const second = { identity: 'B', canPlay: true, play() { calls.push('play B') } }
const outside = { identity: 'Idle' }
const live = { identity: 'Live', isPlaying: true }
assertDeepEqual(cycle(outside, [first, second], media, 1), [true, 'A'], 'next enters the cycle at the first playable source')
assertDeepEqual(cycle(outside, [first, second], media, -1), [true, 'B'], 'previous enters at the last source')
assertDeepEqual(cycle(first, [first], media, 1), [false, 'A'], 'a lone source cannot switch to itself')
assertDeepEqual(cycle(live, [live, second], media, 1), [false, 'Live'], 'an unpausable player keeps the selection')
assertDeepEqual(calls, [], 'an unpausable player does not start overlapping playback')
cycle({ ...live, canPause: true, pause() { calls.push('pause Live') } }, [live, second], media, 1)
assertDeepEqual(calls, ['play B', 'pause Live'], 'a playable destination takes over before the old player pauses')
calls.length = 0
cycle({ ...live, canTogglePlaying: true, togglePlaying() { calls.push('toggle Live') } }, [live, second], media, 1)
assertDeepEqual(calls, ['play B', 'toggle Live'], 'a toggle-only player can hand off playback')
JS
