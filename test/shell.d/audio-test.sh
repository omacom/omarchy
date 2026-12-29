#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const audio = requireFromRoot('shell/plugins/panels/audio/Model.js')

assert(audio.isPlaybackStream({ isStream: true, isSink: true }), 'audio detects sink-backed playback streams')
assert(audio.isPlaybackStream({ isStream: true, type: 'Stream/Output/Audio' }), 'audio detects typed playback streams')
assert(!audio.isPlaybackStream({ isStream: false, isSink: true }), 'audio rejects non-stream playback nodes')
assert(audio.isAudioSource({ audio: {} }), 'audio detects nodes with audio as sources')
assert(audio.isAudioSource({ type: 'Audio/Source' }), 'audio detects typed source nodes')

// A destroyed PwNode stays truthy but reads back no id, which is the shape the
// third entry stands in for: it must not reach a Repeater row. The first carries
// an object like a live node's audio, so a row that is the node itself fails here.
assertDeepEqual(
  audio.rowSnapshot([{ id: 0, name: 'alsa_output', audio: { volume: 1 } }, { id: 42 }, {}, null]),
  [{ id: 0, name: 'alsa_output' }, { id: 42, name: '' }],
  'audio projects nodes to primitive rows and drops nodes without an id'
)
assertDeepEqual(audio.rowSnapshot(undefined), [], 'audio projects a missing list to no rows')
assert(audio.nodeRow({ id: 7, name: 'bluez_output' }).name === 'bluez_output', 'audio rows carry the node name that identifies them')

assertEqual(audio.outputVolumeName(0, false), 'Silenced', 'audio labels silent output')
assertEqual(audio.outputVolumeName(0.9, false), 'Party mode', 'audio labels loud output')
assertEqual(audio.outputVolumeName(0.5, true), 'Muted', 'audio labels muted output')
assertEqual(audio.outputVolumeName(0.5, true, undefined, true), 'Output muted', 'audio names a muted output beside a live microphone')

assertDeepEqual(audio.parseSinkAvailability('alsa_output\t1\nhdmi_output\t0\n'), { alsa_output: true, hdmi_output: false }, 'audio parses sink availability')
assertEqual(audio.friendlyDeviceLabel('Built-in Audio Speakers Output'), 'Speakers', 'audio cleans device labels')
assertEqual(
  audio.nodeLabel({ ready: true, properties: { 'node.nick': 'Built-in Audio Microphones Input' }, name: 'alsa_input' }),
  'Microphone',
  'audio chooses friendly node labels'
)

const headphones = { ready: true, name: 'bluez_output.airpods', properties: { 'device.product.name': 'AirPods Headphones' } }
assert(audio.isHeadphones(headphones), 'audio detects headphone devices')
assertEqual(audio.sinkGlyph(headphones), '󰋋', 'audio uses headphone sink glyph')
assert(audio.sourceGlyph({ ready: true, properties: { 'device.icon-name': 'camera-webcam' } }).length > 0, 'audio maps webcam source glyph')

assertEqual(audio.friendlyStreamLabel('spotify'), 'Spotify', 'audio normalizes known stream labels')

assertDeepEqual(
  audio.routeCommand(64, '101'),
  ['pw-metadata', '-n', 'default', '--', '64', 'target.object', '101'],
  'audio pins a stream to an output'
)
assertDeepEqual(
  audio.routeCommand(64, audio.DEFAULT_ROUTE),
  ['pw-metadata', '-n', 'default', '--', '64', 'target.object', '-1'],
  'audio hands a stream back to the default output'
)
const routeMetadata = [
  "update: id:120 key:'target.object' value:'sink.a' type:'(null)'",
  "update: id:121 key:'target.object' value:'-1' type:'(null)'",
  "update: id:122 key:'volume' value:'0.5' type:'(null)'"
].join('\n')
const routeTargets = audio.parseRouteTargets(routeMetadata)

assertDeepEqual(routeTargets, { '120': 'sink.a', '121': '-1' }, 'audio reads routing out of the default metadata object')
assertDeepEqual(audio.parseRouteTargets(''), {}, 'audio handles empty metadata')
assertEqual(audio.routeTargetOf({ id: 120 }, routeTargets), 'sink.a', 'audio reads a pinned stream')
assertEqual(audio.routeTargetOf({ id: 121 }, routeTargets), audio.DEFAULT_ROUTE, 'audio reads a cleared pin as following the default')
assertEqual(audio.routeTargetOf({ id: 999 }, routeTargets), audio.DEFAULT_ROUTE, 'audio reads an unlisted stream as following the default')
assert(audio.routeIsPinned({ id: 120 }, routeTargets), 'audio reports a pinned stream')
assert(!audio.routeIsPinned({ id: 999 }, routeTargets), 'audio reports an unpinned stream')

const routeSinks = [
  { ready: true, name: 'sink.a', nickname: 'Speakers', properties: { 'object.serial': 101 } },
  { ready: true, name: 'sink.b', nickname: 'HDMI', properties: { 'object.serial': 202 } }
]
assertDeepEqual(audio.routeOptions(routeSinks), [audio.DEFAULT_ROUTE, '101', '202'], 'audio offers the default output first')
assertEqual(audio.nextRouteTarget(audio.routeOptions(routeSinks), audio.DEFAULT_ROUTE), '101', 'audio cycles from the default to the first output')
assertEqual(audio.nextRouteTarget(audio.routeOptions(routeSinks), '202'), audio.DEFAULT_ROUTE, 'audio cycles from the last output back to the default')
assertEqual(audio.routeLabel({ id: 999 }, routeSinks, null, routeTargets), 'Follow default output', 'audio labels an unpinned stream')
assertEqual(audio.routeLabel({ id: 120 }, routeSinks, null, routeTargets), 'Speakers', 'audio labels a pinned stream by device')
assertEqual(audio.routeLabel({ id: 999 }, routeSinks, routeSinks[1], routeTargets), 'HDMI', 'audio prefers the linked output over the pin')
assertEqual(audio.routeLabel({ id: 120 }, routeSinks, null, { '120': '101' }), 'Speakers', 'audio resolves serial targets to device labels')
assertEqual(audio.routeLabel({ id: 120 }, routeSinks, null, { '120': '303' }), 'Output unavailable', 'audio labels a disconnected pinned output')

{
  const fs = require('fs')
  const vm = require('vm')
  const source = fs.readFileSync(path.join(root, 'shell/plugins/panels/audio/Panel.qml'), 'utf8')
  const call = { id: 120, ready: true, name: 'call', properties: { 'object.serial': 500 } }
  const panel = { audioSinks: routeSinks, nodes: [call], routeTargets: {}, pendingRoutes: {}, routeGeneration: 0 }
  let reads = 0
  const writer = { running: false, command: null }
  const context = { root: panel, Model: audio, routeWriteProc: writer, routeTargetsProc: { restart() { reads++ } } }
  for (const name of ['cycleStreamRoute', 'runNextRoute', 'acceptRouteSnapshot']) {
    const method = source.match(new RegExp('^  function ' + name + '\\([^]*?^  \x7d', 'm'))
    if (!method) fail('audio panel provides ' + name)
    panel[name] = vm.runInNewContext('(' + method[0] + ')', context)
  }
  panel.cycleStreamRoute(call)
  assertEqual(writer.command.at(-1), '101', 'first route write uses the sink serial')
  panel.cycleStreamRoute(call)
  assertEqual(writer.command.at(-1), '101', 'rapid clicks wait for the running writer')
  assertEqual(panel.pendingRoutes['120'].target, '202', 'rapid clicks advance from the optimistic target')
  assertEqual(reads, 0, 'metadata is not read before route writes complete')
  panel.acceptRouteSnapshot('', 0)
  assertEqual(panel.routeTargets['120'], '202', 'a stale metadata read cannot overwrite a newer click')
  writer.running = false
  panel.runNextRoute()
  assertEqual(writer.command.at(-1), '202', 'the queued route starts after the first writer finishes')
  writer.running = false
  panel.runNextRoute()
  assertEqual(reads, 1, 'metadata refresh follows the final write')
  panel.acceptRouteSnapshot("update: id:120 key:'target.object' value:'101'", 2)
  assertEqual(panel.routeTargets['120'], '101', 'external metadata changes update the current target')
  writer.running = true
  panel.cycleStreamRoute(call)
  panel.nodes = [{ id: 120, ready: true, name: 'other', properties: { 'object.serial': 501 } }]
  writer.running = false
  const lastWrite = writer.command
  panel.runNextRoute()
  assert(!writer.running && writer.command === lastWrite, 'a queued route is dropped once another stream reuses its id')
  assertEqual(reads, 2, 'metadata refresh follows a dropped route')
}
assert(audio.streamRepresentsMprisPlayer('Chromium', 'Chromium Browser'), 'audio matches related stream and MPRIS labels')

const players = [
  { identity: 'Spotify', canPlay: true, isPlaying: true, dbusName: 'org.mpris.MediaPlayer2.spotify' },
  { identity: 'Chromium', canPlay: true, isPlaying: false, dbusName: 'org.mpris.MediaPlayer2.chromium' }
]
const streams = [
  { ready: true, properties: { 'application.name': 'Chromium' } },
  { ready: true, properties: { 'application.name': 'audio-src' } }
]

assertEqual(audio.matchingMprisStreamLabel('Chromium', players), 'Chromium', 'audio finds matching MPRIS labels')
assertEqual(audio.unmatchedMprisStreamLabel('audio-src', players, streams), 'Spotify', 'audio uses unmatched MPRIS player for generic streams')
assertEqual(audio.streamLabel(streams[1], players, streams), 'Spotify', 'audio labels generic streams from MPRIS')
assert(audio.streamRepresentsPlayer(streams[1], players[0], players, streams), 'audio links generic streams to active player')

// A virtual source is untyped in Quickshell (no audio); PulseAudio's source
// listing is what names it a source.
const availability = { virtual_mic: true, 'alsa_input.usb': false }
assert(audio.isUntypedSource({ name: 'virtual_mic', isSink: false, isStream: false }, availability), 'audio finds an untyped source PulseAudio lists')
assert(audio.isUntypedSource({ name: 'unplugged_virtual', isSink: false, isStream: false }, { unplugged_virtual: false }), 'an untyped source PulseAudio lists as unavailable is still a source')
assert(!audio.isUntypedSource({ name: 'v4l2_input.camera', isSink: false, isStream: false }, availability), 'audio skips an untyped node PulseAudio does not list')
assert(!audio.isUntypedSource({ name: 'virtual_mic', audio: {}, isSink: false, isStream: false }, availability), 'a typed source is not untyped')
assert(!audio.isUntypedSource({ name: 'virtual_mic', isSink: false, isStream: true }, availability), 'a stream is never an untyped source')
assert(!audio.isUntypedSource({ name: '', isSink: false, isStream: false }, { '': true }), 'a nameless node is never an untyped source')
assert(!audio.isUntypedSource({ name: 'virtual_mic', isSink: false, isStream: false }, {}), 'nothing is untyped before the listing')

// An unplugged jack input leaves the list unless it is the current one.
const mic = { name: 'alsa_input.mic' }
const headset = { name: 'alsa_input.headset' }
const jacks = { 'alsa_input.mic': true, 'alsa_input.headset': false }
assertDeepEqual(audio.availableDevices([mic, headset], jacks, mic), [mic], 'audio leaves out an unplugged headset microphone')
assertDeepEqual(audio.availableDevices([mic, headset], jacks, headset), [headset, mic], 'audio keeps the current device even when unplugged')

// Quickshell can lose its default node when a replacement uses the same name.
const speakerSink = { id: 10, name: 'alsa_output.speaker', isSink: true, isStream: false, audio: { volume: 0.55 } }
const dspSink = { id: 20, name: 'omarchy_speaker_tuning', isSink: true, isStream: false, audio: { volume: 1.0 } }
const streamNode = { id: 30, name: 'alsa_output.speaker', isSink: true, isStream: true, audio: { volume: 0.1 } }
assertEqual(audio.findSinkByName([streamNode, speakerSink], 'alsa_output.speaker'), speakerSink, 'findSinkByName skips streams and matches hardware sink')
assertEqual(audio.findSinkByName([speakerSink], ''), null, 'findSinkByName returns null for empty name')
assertEqual(audio.resolveVolumeSink(null, [speakerSink], 'alsa_output.speaker'), speakerSink, 'resolveVolumeSink falls back to volumeSinkName when defaultSink is null')
assertEqual(audio.resolveVolumeSink(speakerSink, [speakerSink], ''), speakerSink, 'resolveVolumeSink returns defaultSink when volumeSinkName is empty')
assertEqual(audio.resolveVolumeSink(dspSink, [dspSink, speakerSink], 'alsa_output.speaker'), speakerSink, 'resolveVolumeSink resolves downstream sink for DSP default')
assertEqual(audio.isActiveSink(null, speakerSink, 'alsa_output.speaker'), true, 'isActiveSink highlights the selected sink when the default node is null')
assertEqual(audio.isActiveSink(null, dspSink, dspSink.name), true, 'the DSP route stays highlighted when the default node is null')
assertEqual(audio.isActiveSink(null, speakerSink, dspSink.name), false, 'the DSP volume target stays unselected when the default node is null')
assertEqual(audio.isActiveSink(dspSink, speakerSink, 'alsa_output.speaker'), false, 'isActiveSink does not highlight downstream sink when DSP default is present')
assertEqual(audio.isActiveSink(dspSink, dspSink, 'alsa_output.speaker'), true, 'isActiveSink highlights active defaultSink by id')

const nodes = requireFromRoot('shell/Commons/AudioNodesModel.js')

const airpodsPortFor = (vendor, product) => nodes.parseSinkPorts(JSON.stringify([{
  name: 'bluez_output.renamed', active_port: 'headphone-output', ports: [{ name: 'headphone-output', type: 'Headphones' }],
  properties: { 'device.vendor.id': vendor, 'device.product.id': product }
}]))['bluez_output.renamed']
const airpodsPort = airpodsPortFor('bluetooth:004c', '0x2027')
const airpodsMaxPort = airpodsPortFor('bluetooth:004c', '0x200a')
assertEqual(airpodsPortFor('usb:004c', '0x2027').airpods, null, 'only a Bluetooth product id identifies AirPods')
assertEqual(airpodsPortFor('bluetooth:004c', '0xffff').airpods, null, 'an unknown product is not AirPods')
assertEqual(audio.sourceGlyph({}, airpodsPort), '󱡏', 'the AirPods microphone uses the earbuds glyph')
assertEqual(audio.sourceGlyph({}, airpodsMaxPort), '󰋋', 'AirPods Max keep the headphone glyph')
assertEqual(audio.sinkGlyph({ name: 'bluez_output.renamed' }, airpodsPort), '󱡏', 'renamed AirPods use the earbuds glyph')

const analog = { name: 'alsa_output.analog-stereo', description: 'Analog Stereo' }
const analogPorts = [
  { name: 'analog-output-speaker', type: 'Speaker', description: 'Speakers' },
  { name: '[Out] Headphones', type: 'Headphones', description: 'Headphones' },
  { name: '[Out] Line', type: 'Line', description: 'Line Out' },
  { name: 'other-output', type: 'Unknown', description: 'Other output' }
]
const portsFor = (active_port) => nodes.parseSinkPorts(JSON.stringify([
  { name: analog.name, active_port, ports: analogPorts },
  { name: 'dsp', active_port: null, ports: [] }
]))
const speakerPorts = portsFor(analogPorts[0].name)
const headphonePorts = portsFor(analogPorts[1].name)
const osd = requireFromRoot('shell/plugins/osd/OsdModel.js')
const volumeOsd = (icon, message, port) => osd.stateForShow(icon, message, '50', '100', '', null, port).icon
assertEqual(volumeOsd('volume-medium', '', headphonePorts[analog.name]), '󰋋', 'the volume OSD identifies the active headphones')
assertEqual(volumeOsd('volume-medium', '', airpodsPort), '󱡏', 'the volume OSD identifies AirPods')
assertEqual(volumeOsd('volume-muted', '', headphonePorts[analog.name]), '', 'the volume OSD preserves the mute glyph')
assertEqual(volumeOsd('volume-high', 'Switched', headphonePorts[analog.name]), '', 'port information leaves named notifications alone')
assertEqual(audio.sinkGlyph(analog, speakerPorts[analog.name]), '󰓃', 'the selected speaker port uses the speaker glyph')
assertEqual(audio.sinkGlyph(analog, headphonePorts[analog.name]), '󰋋', 'switching the same sink to headphones changes its glyph')
assertEqual(audio.sinkLabel(analog, headphonePorts[analog.name]), 'Analog Stereo · Headphones', 'the output row names the selected port')
assertEqual(audio.sinkLabel(analog, speakerPorts[analog.name]), 'Analog Stereo · Speakers', 'switching back updates the output label')
assertEqual(audio.sinkLabel(analog, portsFor(analogPorts[2].name)[analog.name]), 'Analog Stereo · Line Out', 'the active line-out port gets its own label')
assertEqual(audio.sinkGlyph(analog, portsFor(analogPorts[2].name)[analog.name]), '󰓃', 'the line-out port keeps the speaker glyph')
assert(audio.isHeadphones(headphones, portsFor(analogPorts[3].name)[analog.name]), 'an unclassified port keeps node-based detection')
assertEqual(audio.sinkLabel(analog, portsFor(null)[analog.name]), 'Analog Stereo', 'a sink without an active port keeps its device label')
assertEqual(headphonePorts.dsp, undefined, 'a portless DSP sink has no port of its own')
assert(audio.isHeadphones(headphones), 'a separately named Bluetooth headset needs no port information')

for (const name of ['quickshell', 'quickshell-peak-monitor'])
  assert(nodes.isShellLevelMeter(name), 'audio knows the shell meter ' + name)
for (const name of ['Firefox', 'quickshell-other', '', undefined])
  assert(!nodes.isShellLevelMeter(name), 'audio counts ' + name + ' as a recording')

// Platform hints: none by default, whole-name patterns, and "replaced" only
// while its replacement exists.
const none = nodes.parsePlatformAudio('')
assertDeepEqual([none.hidden.length, none.replaced.length], [0, 0], 'audio has no platform hints without the file')
for (const text of ['not json', '[]', 'null', '{"hidden": "x"}', '{"replaced": [1, {"node": "a"}, {"node": "(", "by": "b"}]}']) {
  const parsed = nodes.parsePlatformAudio(text)
  assertEqual(parsed.hidden.length + parsed.replaced.length, 0, 'audio ignores platform hints ' + text)
}
const hints = nodes.parsePlatformAudio(JSON.stringify({
  hidden: ['dsp_capture\\.[a-z]+', 'raw_speakers', '(', 7],
  replaced: [{ node: 'dsp_mic\\.[0-9]+', by: 'stereo_mic' }]
}))
assertEqual(hints.hidden.length, 2, 'audio skips invalid hidden patterns')
const names = ['dsp_capture.mic', 'dsp_mic.1', 'stereo_mic', 'raw_speakers']
assert(nodes.platformHidesNode('dsp_capture.mic', hints, names), 'platform hints hide a matching node')
assert(nodes.platformHidesNode('raw_speakers', hints, []), 'platform hints hide a literal name')
assert(!nodes.platformHidesNode('raw_speakers.monitor', hints, []), 'platform patterns match whole names only')
assert(!nodes.platformHidesNode('xdsp_capture.mic', hints, []), 'platform patterns are anchored at the start')
assert(nodes.platformHidesNode('dsp_mic.1', hints, names), 'platform hints hide a replaced node while its replacement exists')
assert(!nodes.platformHidesNode('dsp_mic.1', hints, ['dsp_mic.1']), 'platform hints keep a replaced node without its replacement')
assert(!nodes.platformHidesNode('stereo_mic', hints, names), 'platform hints keep the replacement')
for (const name of ['Firefox', 'alsa_input.pci-0000_00_1f.3.analog-stereo', '', undefined])
  assert(!nodes.platformHidesNode(name, hints, names), 'platform hints keep ' + name)
assert(!nodes.platformHidesNode('dsp_capture.mic', none, names), 'no platform hints hide nothing')

// An untyped source's level is read from wpctl.
assertDeepEqual(nodes.parseWpctlVolume('Volume: 0.50\n'), { volume: 0.5, muted: false }, 'audio reads a wpctl volume')
assertDeepEqual(nodes.parseWpctlVolume('Volume: 1.00 [MUTED]'), { volume: 1, muted: true }, 'audio reads a muted wpctl volume')
for (const text of ['', 'Translate ID error: 404', 'Volume: loud', 'Volume: 0.50 [muted]'])
  assertEqual(nodes.parseWpctlVolume(text), null, 'audio rejects wpctl output ' + JSON.stringify(text))

const fs = require('fs')
const read = (file) => fs.readFileSync(path.join(root, file), 'utf8')
// Platform quirks arrive as hints; the audio code names no platform or hardware of its own.
const sources = ['shell/plugins/panels/audio/Panel.qml', 'shell/plugins/panels/audio/Model.js', 'shell/Commons/AudioNodes.qml',
  'shell/Commons/AudioNodesModel.js', 'shell/Commons/UntypedInput.qml', 'shell/plugins/bar/widgets/Microphone.qml',
  'bin/omarchy-audio-input-set-default', 'bin/omarchy-audio-sink-availability']
for (const file of sources)
  assert(!/apple|asahi|macbook|j[0-9]{3}|omarchy-hw-|platform-sound/i.test(read(file)), file + ' names no platform')

const panel = read('shell/plugins/panels/audio/Panel.qml')
{
  const body = panel.match(/function outputIcon\(volume\) \{([\s\S]*?)\n  \}/)[1]
  const outputIcon = new Function('volume', 'outputVolume', 'outputMuted', 'volumeSink', 'Model', 'PulseAudio', body)
  const sink = { ...analog, audio: {} }
  const portSource = { portFor: (node) => headphonePorts[node.name] }
  assertEqual(outputIcon(undefined, 0, false, sink, audio, portSource), '', 'the bar shows the silent glyph for headphones at zero volume')
  assertEqual(outputIcon(0, 0.5, false, sink, audio, portSource), '', 'the volume preview shows the silent glyph at zero before the sink updates')
  assertEqual(outputIcon(undefined, 0.5, false, sink, audio, portSource), '󰋋', 'audible headphones keep the headphone glyph')
  assertEqual(outputIcon(undefined, 0.5, true, sink, audio, portSource), '', 'muted headphones keep the mute glyph')
}
{
  const body = panel.match(/function resolveVolumeSink\(\) \{([\s\S]*?)\n  \}/)[1]
  const resolve = new Function('Model', 'sink', 'volumeSinkProc', 'state', body.replace(/\b(selectedSinkName|volumeSinkName|volumeSinkStale|volumeSinkGeneration|volumeSinkRequest)\b/g, 'state.$1')).bind(null, audio)
  const finished = new Function('root', 'text', panel.match(/id: volumeSinkProc[\s\S]*?onStreamFinished: \{([\s\S]*?)\n      \}/)[1])
  const proc = { running: false }
  const state = { selectedSinkName: '', volumeSinkName: '', volumeSinkStale: false, volumeSinkGeneration: 0, volumeSinkRequest: -1 }
  const expression = panel.match(/readonly property var volumeSink: (.*)/)[1]
  const binding = new Function('Model', 'state', 'return ' + expression.replace(/\b(sink|nodes|volumeSinkName)\b/g, 'state.$1'))
  const graph = { 0: streamNode, 1: speakerSink, length: 2 }
  // Qt can fire onSinkChanged on the first read of sink, inside the binding.
  const firstLoad = {
    get sink() {
      resolve(speakerSink, proc, state)
      return speakerSink
    },
    get volumeSinkName() { throw new Error('hardware binding depends on its own resolver write') },
    nodes: graph
  }
  assert(binding(audio, firstLoad) === speakerSink && !proc.running, 'the first hardware binding resolves without a loop or script')
  assertEqual(state.volumeSinkName, speakerSink.name, 'a hardware replacement can recover by name')
  const bluetooth = { name: 'bluez_output.AA_BB_CC_DD_EE_FF.1' }
  const route = { sink: dspSink, nodes: graph, volumeSinkName: speakerSink.name }
  assertEqual(binding(audio, route), speakerSink, 'the DSP resolves past a same-named stream in an indexed node list')
  assertEqual(binding(audio, { ...route, sink: bluetooth }), bluetooth, 'switching to Bluetooth ignores the stale DSP target')
  assertEqual(binding(audio, { ...route, sink: null }), speakerSink, 'a missing default still recovers the named output')
  assertEqual(binding(audio, { ...route, nodes: [] }), dspSink, 'a vanished downstream output falls back to the DSP')
  resolve(bluetooth, proc, state)
  assert(!proc.running && state.volumeSinkName === bluetooth.name, 'a bluetooth output resolves to itself without the script')
  assertEqual(state.selectedSinkName, state.volumeSinkName, 'a direct output is both the selected sink and the volume target')
  resolve({ name: 'omarchy_speaker_tuning' }, proc, state)
  assert(proc.running, 'a DSP output resolves through the script')
  finished(state, 'omarchy_speaker_tuning\nalsa_output.speaker\n')
  assertEqual(state.selectedSinkName, 'omarchy_speaker_tuning', 'the resolver remembers the selected DSP route')
  assertEqual(state.volumeSinkName, 'alsa_output.speaker', 'the resolver remembers its volume target separately')
  resolve({ name: 'omarchy_speaker_tuning' }, proc, state)
  assert(state.volumeSinkStale, 'a change during a resolve is marked for a rerun')
  {
    // Quickshell still reports the process running while it signals exit.
    const exited = new Function('root', 'Qt', panel.match(/id: volumeSinkProc[\s\S]*?onExited: \{([\s\S]*?)\n    \}/)[1])
    const deferred = []
    const sink = { name: 'omarchy_speaker_tuning' }
    state.resolveVolumeSink = () => resolve(sink, proc, state)
    const requestBefore = state.volumeSinkRequest
    exited(state, { callLater: callback => deferred.push(callback) })
    proc.running = false
    assert(deferred.length === 1 && !state.volumeSinkStale, 'the rerun waits until the read has exited')
    deferred.shift()()
    assert(proc.running && state.volumeSinkRequest > requestBefore, 'a change during a resolve runs it again afterwards')
  }
  resolve({ name: 'alsa_output.usb-headset' }, proc, state)
  finished(state, 'omarchy_speaker_tuning\nalsa_output.speaker\n')
  assertEqual(state.selectedSinkName, 'alsa_output.usb-headset', 'an old script read cannot overwrite the selected sink')
  assertEqual(state.volumeSinkName, 'alsa_output.usb-headset', 'an old script read cannot overwrite the volume target')
}
JS

require_quickshell "live audio port test"
qml_fixture_scratch
mkfifo "$QML_FIXTURE_TMP/home/events"
printf '%s\n' speaker >"$QML_FIXTURE_TMP/home/port"
cat >"$QML_FIXTURE_TMP/bin/pactl" <<'PACTLSCRIPT'
#!/bin/bash
case "$*" in
  subscribe)
    exec 3<>"$HOME/events"
    exec cat <&3
    ;;
  "--format=json list sinks")
    jq -cn --arg port "$(<"$HOME/port")" '[
      {name:"analog", active_port:$port, ports:[
        {name:"speaker", type:"Speaker", description:"Speakers"},
        {name:"headphones", type:"Headphones", description:"Headphones"}
      ]}
    ]'
    ;;
  "test-switch "*)
    printf '%s\n' "$2" >"$HOME/port"
    printf "Event 'change' on sink #42\n" >"$HOME/events"
    ;;
esac
PACTLSCRIPT
chmod +x "$QML_FIXTURE_TMP/bin/pactl"
run_qml_fixture audio-ports "sink events refresh the active port on the same audio output" Commons

# Stands in for the AirPods on one end of a socket pair and drives the helper on the other.
output=$(timeout 60 python3 - "$ROOT/bin/omarchy-audio-airpods" <<'PY'
import importlib.machinery, importlib.util, json, os, socket, sys, threading

loader = importlib.machinery.SourceFileLoader("airpods", sys.argv[1])
sys.dont_write_bytecode = True
airpods = importlib.util.module_from_spec(importlib.util.spec_from_loader("airpods", loader))
loader.exec_module(airpods)

battery = airpods.BATTERY + bytes([3, 4, 1, 77, 2, 1, 2, 1, 72, 2, 1, 8, 1, 0, 4, 1])
assert airpods.parse(battery) == {"battery": {"left": 77, "right": 72}}, "battery"

ours, theirs = socket.socketpair(socket.AF_UNIX, socket.SOCK_SEQPACKET)
stdin, commands = os.pipe()
sys.stdin = os.fdopen(stdin)
lines, stdout = os.pipe()
lines, results = os.fdopen(lines), sys.stdout
sys.stdout = os.fdopen(stdout, "w")
threading.Thread(target=airpods.follow, args=(ours,), daemon=True).start()

# Each step waits for the line it causes, so a slow machine cannot reorder them.
modes = []
def shown():
    modes.append(json.loads(lines.readline())["mode"])

def report(mode):
    theirs.send(airpods.LISTENING_MODE + bytes([airpods.MODES[mode], 0, 0, 0]))

def choose(mode, settle_seconds):
    airpods.SETTLE_SECONDS = settle_seconds
    os.write(commands, f"{mode}\n".encode())
    assert theirs.recv(64)[7] == airpods.MODES[mode], "the mode is sent"
    shown()

report("anc")
shown()
choose("transparency", 60)
report("adaptive")
theirs.send(battery)  # always shown, so its line tells whether the late report got through
shown()
choose("anc", 0)
shown()
print(" ".join(modes), file=results)
PY
)

[[ $output == "anc transparency transparency anc adaptive" ]] || fail "AirPods helper follows modes and battery" "$output"
pass "a mode shows at once, late reports are held back, and a refusal corrects it"

(
require_command jq
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch/bin"
cat >"$scratch/bin/timeout" <<'STUB'
#!/bin/bash
shift
"$@"
STUB
cat >"$scratch/bin/wpctl" <<'STUB'
#!/bin/bash
printf 'wpctl %s\n' "$*" >>"$AUDIO_SWITCH_LOG"
STUB
cat >"$scratch/bin/pactl" <<'STUB'
#!/bin/bash
if [[ $* == "-f json list sink-inputs" ]]; then
  cat "$AUDIO_INPUTS"
elif [[ $* == "list sink-inputs" ]]; then
  cat "${AUDIO_INPUTS%.json}.txt"
else
  printf 'pactl %s\n' "$*" >>"$AUDIO_SWITCH_LOG"
fi
STUB
cat >"$scratch/bin/pw-metadata" <<'STUB'
#!/bin/bash
[[ ${AUDIO_METADATA_FAIL:-0} == "0" ]] || exit 1
cat "$AUDIO_METADATA"
STUB
chmod +x "$scratch/bin/"*
cat >"$scratch/inputs.json" <<'JSON'
[
  {"index":11,"properties":{"application.name":"Call","object.id":"120"}},
  {"index":12,"properties":{"application.name":"Music","object.id":"121"}},
  {"index":13,"properties":{"application.name":"Browser","object.id":"122"}},
  {"index":14,"properties":{"application.name":"EasyEffects","object.id":"123"}},
  {"index":15,"properties":{"object.id":"124"}},
  {"index":16,"properties":{"application.name":"Unknown node"}}
]
JSON
cat >"$scratch/inputs.txt" <<'INPUTS'
Sink Input #11
  application.name = "Call"
  object.id = "120"
Sink Input #12
  application.name = "Music"
  object.id = "121"
Sink Input #13
  application.name = "Browser"
  object.id = "122"
Sink Input #14
  application.name = "EasyEffects"
  object.id = "123"
Sink Input #15
  object.id = "124"
Sink Input #16
  application.name = "Unknown node"
INPUTS
cat >"$scratch/metadata" <<'META'
update: id:120 key:'target.object' value:'101' type:'(null)'
update: id:121 key:'target.object' value:'-1' type:'(null)'
update: id:122 key:'volume' value:'0.5' type:'(null)'
META
export AUDIO_SWITCH_LOG="$scratch/switch.log" AUDIO_INPUTS="$scratch/inputs.json" AUDIO_METADATA="$scratch/metadata"
PATH="$scratch/bin:$PATH" bash "$ROOT/bin/omarchy-audio-output-set-default" 42 sink.new
expected=$(printf 'wpctl set-default 42\npactl set-default-sink sink.new\npactl move-sink-input 12 sink.new\npactl move-sink-input 13 sink.new')
[[ $(<"$AUDIO_SWITCH_LOG") == "$expected" ]] || fail "changing the default preserves pins and DSP streams while moving followers" "$(<"$AUDIO_SWITCH_LOG")"
pass "changing the default preserves pins and DSP streams while moving followers"

printf "update: id:120 key:'target.object' value:'-1' type:'(null)'\n" >"$AUDIO_METADATA"
: >"$AUDIO_SWITCH_LOG"
PATH="$scratch/bin:$PATH" bash "$ROOT/bin/omarchy-audio-output-set-default" 42 sink.new
grep -Fx 'pactl move-sink-input 11 sink.new' "$AUDIO_SWITCH_LOG" >/dev/null || fail "clearing a pin makes its stream follow the next default"
pass "clearing a pin makes its stream follow the next default"

: >"$AUDIO_SWITCH_LOG"
AUDIO_METADATA_FAIL=1 PATH="$scratch/bin:$PATH" bash "$ROOT/bin/omarchy-audio-output-set-default" 42 sink.new
! grep -q 'move-sink-input' "$AUDIO_SWITCH_LOG" || fail "unreadable pin metadata does not force streams onto the default"
pass "unreadable pin metadata does not force streams onto the default"
)
