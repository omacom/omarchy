#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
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

const service = fs.readFileSync(path.join(root, 'shell/plugins/services/media/Service.qml'), 'utf8')
const handleVolumeKey = service.match(/function handleVolumeKey\(action\) \{[\s\S]*?\n  \}/)[0]
const onVolumeSinkChanged = service.match(/^  onVolumeSinkChanged: (.+)$/m)?.[1]
const headset = { audio: { volume: 0.600006, muted: false } }
const osds = []
let now = 1000
const ctx = vm.createContext({
  volumeSink: headset,
  lastMuteToggle: 0,
  pendingVolumePercent: -1,
  lastVolumeStep: 0,
  Date: { now: () => now },
  MediaModel: media,
  I18n: { formatNumber: String },
  shell: { summon: (_, payload) => osds.push(JSON.parse(payload)) }
})
vm.runInContext(handleVolumeKey, ctx)
const press = (action, gap = 30) => {
  now += gap
  return ctx.handleVolumeKey(action)
}

for (let i = 0; i < 6; i++) press('lower')
headset.audio.volume = 0.550003
for (let i = 0; i < 4; i++) press('lower')
assertDeepEqual(osds.map(osd => Number(osd.value)), [55, 50, 45, 40, 35, 30, 25, 20, 15, 10],
  'every volume key steps once despite an older device reply mid-burst')
assertEqual(headset.audio.volume, 0.10, 'ten rapid volume-down keys leave the sink at 10%')

headset.audio.volume = 0.73
press('lower', 300)
assertEqual(headset.audio.volume, 0.68, 'a key after burst expiry steps from the external volume')

const speakers = { audio: { volume: 0.96, muted: false } }
ctx.volumeSink = speakers
if (onVolumeSinkChanged) vm.runInContext(onVolumeSinkChanged, ctx)
press('raise')
assertEqual(speakers.audio.volume, 1, 'switching sinks uses the new sink volume and still clamps the step')

speakers.audio.volume = 0.960003
press('mute-toggle')
assert(speakers.audio.muted && speakers.audio.volume === 0.960003, 'mute toggles without writing volume')
assertEqual(osds.at(-1).value, '100', 'mute shows the pending volume rather than a stale reply')
const osdCount = osds.length
press('mute-toggle')
assert(speakers.audio.muted && osds.length === osdCount, 'a bounced mute key changes neither mute nor the OSD')
press('lower')
assert(!speakers.audio.muted && speakers.audio.volume === 0.95, 'a volume key unmutes and continues the burst')
speakers.audio.volume = 0.64
press('mute-toggle', 250)
speakers.audio.volume = 0.63
press('lower', 50)
assert(!speakers.audio.muted && speakers.audio.volume === 0.58, 'mute does not extend the volume burst window')

speakers.audio.volume = 1.304
press('raise', 300)
press('raise')
assertEqual(speakers.audio.volume, 1.304, 'raising a boosted sink through a burst keeps its exact level')
speakers.audio.volume = 0.98
press('raise', 300)
speakers.audio.volume = 0.98
press('raise')
assertEqual(speakers.audio.volume, 1, 'a raise at the cap replaces an older device reply')

const boosted = media.volumeKeyStep('raise', 130.4, true)
assert(boosted.percent === 130.4 && !boosted.muted, 'volume up preserves the exact boosted level and unmutes')
assert(media.volumeKeyStep('raise', 98, false).percent === 100, 'volume up still stops at 100%')
assert(media.volumeKeyStep('lower', 130.4, false).percent === 125, 'volume down still steps down from a boosted level')
JS
