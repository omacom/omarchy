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

run_node_test <<'JS'
const nodes = requireFromRoot('shell/Commons/AudioNodesModel.js')

assertEqual(nodes.parseDefaultSinkName('{"default_sink_name": "bluez_output.AA_BB_CC_DD_EE_FF.1", "server_string": "PulseAudio (on PipeWire 1.6.12)"}'), 'bluez_output.AA_BB_CC_DD_EE_FF.1', 'the pactl default name parses from info output')
for (const text of ['', 'not json', '[]', 'null', '{"default_sink_name": 5}', '{"default_sink_name": null}', '{"server_string": "x"}'])
  assertEqual(nodes.parseDefaultSinkName(text), '', 'a missing or malformed default name parses empty: ' + JSON.stringify(text))

const builtIn = { name: 'alsa_output.pci-0000_00_1f.3.analog-stereo', isSink: true, audio: {} }
const earbuds = { name: 'bluez_output.AA_BB_CC_DD_EE_FF.1', isSink: true, audio: {} }
const dsp = { name: 'omarchy_speaker_tuning', isSink: true, audio: {} }
// Pipewire.nodes.values is an indexed QML list, not a JS array.
const devices = { 0: builtIn, 1: earbuds, 2: dsp, length: 3 }
const target = (name, list = devices) => nodes.pickVolumeTarget(nodes.defaultSinkFor(list, name))
assertEqual(target(earbuds.name), earbuds, 'a fresh pactl default selects the matching hardware sink')
assertEqual(nodes.defaultSinkFor(devices, dsp.name), dsp, 'the panel can resolve a DSP default')
assertEqual(target(dsp.name), null, 'a DSP default falls back to the script')
assertEqual(target('bluez_output.GONE.1'), null, 'a default whose node is gone falls back to the script')
assertEqual(target(''), null, 'an empty server response hands the press to the script')
assertEqual(target(builtIn.name, []), null, 'a default missing from the node list has no target')
for (const isPlaying of [true, false]) {
  const stream = { ...earbuds, isStream: true, isPlaying }
  assertEqual(target(earbuds.name, [stream, earbuds]), earbuds, 'a playing or paused stream cannot shadow the output')
}
JS

run_node_test <<'JS'
// The QML wiring of Commons/PulseAudio.qml (#24541): the strict target, the
// display sink and the read state machine are extracted from the file and
// driven with mocks, because that is where the original bug and the regression
// risk live — not in the pure helpers above.
const fs = require('fs')
const read = (file) => fs.readFileSync(path.join(root, file), 'utf8')
const pulse = read('shell/Commons/PulseAudio.qml')
const nodes = requireFromRoot('shell/Commons/AudioNodesModel.js')

const builtIn = { name: 'alsa_output.pci-0000_00_1f.3.analog-stereo', isSink: true, audio: {} }
const earbuds = { name: 'bluez_output.AA_BB_CC_DD_EE_FF.1', isSink: true, audio: {} }
const dsp = { name: 'omarchy_speaker_tuning', isSink: true, audio: {} }
// Pipewire.nodes.values is an indexed QML list, not a JS array.
const devices = { 0: builtIn, 1: earbuds, length: 2 }
const pipe = (cached) => ({ nodes: { values: devices }, defaultAudioSink: cached })

const sinkExpr = new Function('defaultSnapshot', 'Pipewire', 'defaultSinkName', 'Model',
  'return (' + pulse.match(/readonly property var defaultSink: ([\s\S]*?)\n  readonly property var defaultPort/)[1] + ')')
const resolveSink = (inFlight, stale, name, pipewire) => sinkExpr({ inFlight, stale }, pipewire, name, nodes)

assertEqual(resolveSink(true, false, earbuds.name, pipe(builtIn)), null, 'a read in flight hands the press to the script')
assertEqual(resolveSink(false, true, earbuds.name, pipe(builtIn)), null, 'a stale read hands the press to the script')
assertEqual(resolveSink(false, false, earbuds.name, pipe(builtIn)), earbuds, 'the fresh default resolves to its tracked node')
assertEqual(resolveSink(false, false, 'bluez_output.GONE.1', pipe(builtIn)), null, 'an untracked default has no target')
assertEqual(resolveSink(false, false, '', pipe(builtIn)), null, 'a failed read cannot restore a stale cached target')
assertEqual(resolveSink(false, false, '', { nodes: null, defaultAudioSink: builtIn }), null, 'a missing node list cannot restore a stale cached target')
assertEqual(resolveSink(false, false, earbuds.name, { nodes: null, defaultAudioSink: builtIn }), null, 'a missing node list yields no target')
assertEqual(nodes.defaultSinkFor(undefined, earbuds.name), null, 'defaultSinkFor tolerates a missing node list')
assertEqual(nodes.defaultSinkFor(undefined, ''), null, 'defaultSinkFor needs a confirmed node')

// The panel's display sink keeps the last resolved output across refresh
// windows and untracked defaults; the keys stay strict on defaultSink.
const displayExpr = new Function('defaultSink', 'resolvedSink', 'Pipewire',
  'return (' + pulse.match(/readonly property var displaySink: (.*)/)[1] + ')')
const remember = new Function('defaultSink', 'state',
  pulse.match(/onDefaultSinkChanged: (.*)/)[1].replace(/\bresolvedSink\b/g, 'state.resolvedSink'))
const displayState = { resolvedSink: null }
const displayPipe = { defaultAudioSink: builtIn }
remember(earbuds, displayState)
assertEqual(displayExpr(earbuds, displayState.resolvedSink, displayPipe), earbuds, 'the display sink shows the resolved output')
remember(null, displayState)
assertEqual(displayExpr(null, displayState.resolvedSink, displayPipe), earbuds, 'the display sink keeps the last output while a read is in flight')
remember(dsp, displayState)
assertEqual(displayExpr(dsp, displayState.resolvedSink, displayPipe), dsp, 'the display sink follows a new target')
remember(null, displayState)
assertEqual(displayExpr(null, displayState.resolvedSink, displayPipe), dsp, 'the display sink keeps the last output for an untracked default')
const coldState = { resolvedSink: null }
assertEqual(displayExpr(null, coldState.resolvedSink, displayPipe), builtIn, 'with nothing resolved the display sink falls back to the cached default')

// The read state machine: event triggers, coalescing and exit handling.
const events = { running: true }
let starts = 0
let defaultReads = 0
const snap = {
  stale: false, inFlight: false,
  get running() { return this.active },
  set running(value) { this.active = value; if (value) starts++ }
}
const deferred = []
const qt = { callLater: (callback) => deferred.push(callback) }
const refreshMock = { restarts: 0, stops: 0, restart() { this.restarts++ }, stop() { this.stops++ } }
const snapshotMock = { running: true }
const reconnectMock = { interval: 0, starts: 0, start() { this.starts++ } }
const host = {
  defaultSinkName: 'old',
  ports: null,
  subscribedAt: 0,
  quickExits: 0,
  sourceChanged() {},
  connected() {},
  refreshDefault() { defaultReads++; refreshDefaultFn(events, snap) }
}
const refreshDefaultFn = new Function('events', 'defaultSnapshot',
  pulse.match(/function refreshDefault\(\) \{([\s\S]*?)\n  \}/)[1])
const snapshotExited = new Function('exitCode', 'defaultSnapshot', 'root', 'events', 'Model', 'defaultSnapshotOutput', 'Qt',
  pulse.match(/id: defaultSnapshot[\s\S]*?onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1])
const readLine = new Function('line', 'root', 'refresh', 'defaultSink',
  pulse.match(/onRead: function\(line\) \{([\s\S]*?)\n      \}/)[1])
const started = new Function('root', 'refresh',
  pulse.match(/id: events[\s\S]*?onStarted: \{([\s\S]*?)\n    \}/)[1])
const eventsExited = new Function('root', 'refresh', 'snapshot', 'defaultSnapshot', 'reconnect',
  pulse.match(/id: events[\s\S]*?onExited: \{([\s\S]*?)\n    \}/)[1])
const resetState = () => {
  snap.inFlight = false
  snap.stale = false
  snap.running = false
  deferred.length = 0
  starts = 0
  defaultReads = 0
  host.defaultSinkName = 'old'
}

// A server event starts the read; balousen's VM showed that
// set-default-sink emits only that event.
resetState()
readLine("Event 'change' on server #1", host, refreshMock, builtIn)
assert(snap.inFlight && snap.running && !snap.stale, 'a server event starts a fresh default read')
assertEqual(starts, 1, 'the server event starts exactly one read')
assertEqual(refreshMock.restarts, 0, 'a server event does not restart the ports snapshot')

// An event during the read coalesces into one retry, and the retry does not
// depend on Process.running, which still reads true while it signals exit.
readLine("Event 'change' on server #1", host, refreshMock, builtIn)
assert(snap.stale && snap.inFlight, 'an event during the read marks it stale without a second spawn')
assertEqual(starts, 1, 'the coalesced event does not start a second read')
snapshotExited(0, snap, host, events, nodes, { text: '{"default_sink_name": "earbuds"}' }, qt)
assert(!snap.inFlight && deferred.length === 1, 'the stale read exits and schedules one retry')
assertEqual(host.defaultSinkName, 'old', 'a stale exit does not publish its name')
deferred.shift()()
assert(snap.inFlight && snap.running && !snap.stale, 'the retry starts a fresh read even when the process still reports running')
assertEqual(starts, 2, 'the coalesced event produced exactly one extra read')
snap.running = false
snapshotExited(0, snap, host, events, nodes, { text: '{"default_sink_name": "earbuds"}' }, qt)
assertEqual(host.defaultSinkName, 'earbuds', 'the fresh read publishes the server default')
assert(!snap.inFlight && !snap.stale, 'the read exits clean')

// A failed read clears the fresh name, so the keys use the script until the next successful read.
resetState()
snap.inFlight = true
snap.running = true
snapshotExited(1, snap, host, events, nodes, { text: 'not json' }, qt)
assertEqual(host.defaultSinkName, '', 'a failed read clears the fresh name')
assert(!snap.inFlight && deferred.length === 0, 'the failed read exits without a retry')

// A sink event retries only while no target is verified; a verified target
// keeps ordinary volume presses free of extra spawns.
resetState()
const readsBefore = defaultReads
const restartsBefore = refreshMock.restarts
readLine("Event 'change' on sink #42", host, refreshMock, null)
assert(snap.inFlight && defaultReads === readsBefore + 1, 'a sink event retries while no target is verified')
snap.inFlight = false
snap.running = false
readLine("Event 'change' on sink #42", host, refreshMock, builtIn)
assert(!snap.inFlight && defaultReads === readsBefore + 1, 'a sink event does not respawn while a target is verified')
assertEqual(refreshMock.restarts, restartsBefore + 2, 'the ports snapshot still folds sink events')
readLine("Event 'change' on card #7", host, refreshMock, null)
assert(snap.inFlight, 'a card event retries while no target is verified')
snap.inFlight = false
snap.running = false
const sourceCalls = []
host.sourceChanged = () => sourceCalls.push(1)
readLine("Event 'change' on source #3", host, refreshMock, null)
assert(!snap.inFlight && sourceCalls.length === 1, 'a source event signals only the source change')

// The subscription restart resets the read and reads again.
resetState()
snap.inFlight = true
snap.stale = true
snap.running = true
host.defaultSinkName = 'earbuds'
eventsExited(host, refreshMock, snapshotMock, snap, reconnectMock)
assert(!snap.running && !snap.stale && !snap.inFlight, 'the subscription exit resets the read state')
assertEqual(host.defaultSinkName, '', 'the subscription exit clears the fresh name')
assert(refreshMock.stops > 0 && reconnectMock.starts > 0, 'the subscription exit stops the ports read and schedules the reconnect')
started(host, refreshMock)
assert(snap.inFlight && snap.running, 'the subscription restart reads the default again')

// The consumers, exercised through the binding they actually evaluate: each
// expression is taken from the file and run with the two candidates told
// apart, so the old Pipewire.defaultAudioSink binding fails here instead of
// matching a comment.
const bindingOf = (file, name) => {
  const source = read(file)
  const match = source.match(new RegExp('readonly property var ' + name + ': (.*)'))
  if (!match) throw new Error('no ' + name + ' binding in ' + file)
  return new Function('PulseAudio', 'Pipewire', 'return (' + match[1] + ')')
}
const panelSink = bindingOf('shell/plugins/panels/audio/Panel.qml', 'sink')
assertEqual(
  panelSink({ defaultSink: null, displaySink: earbuds }, { defaultAudioSink: builtIn }),
  earbuds,
  'the panel shows the display sink, not the cached default'
)
const panel = read('shell/plugins/panels/audio/Panel.qml')
const canChange = new Function('hasOutput', 'PulseAudio', 'volumeSinkName', 'volumeSink', 'resolvingVolumeSink',
  'return (' + panel.match(/readonly property bool canChangeOutput: ([\s\S]*?)\n  readonly property bool hasInput/)[1] + ')')
const setVolume = new Function('v', 'volumeSink', 'outputVolume', 'canChangeOutput',
  panel.match(/function setOutputVolume\(v\) \{([\s\S]*?)\n  \}/)[1])
const toggleMute = new Function('volumeSink', 'canChangeOutput',
  panel.match(/function toggleOutputMute\(\) \{([\s\S]*?)\n  \}/)[1])
const heroSwitch = new Function('canChangeOutput', 'outputMuted', 'hasInput', 'inputMuted',
  'return (' + panel.match(/readonly property bool heroSwitchMutes: (.*)/)[1] + ')')
const hint = new Function('heroSwitchMutes', 'anyAudible', 'Commons',
  'return ' + panel.match(/readonly property string toggleHint: (.*)/)[1])
const toggleAll = new Function('volumeSink', 'canChangeOutput', 'heroSwitchMutes', 'anyAudible', 'inputViaWpctl', 'hasInput', 'source', 'hasOutput',
  panel.match(/function toggleAllMuted\(\) \{([\s\S]*?)\n  \}/)[1])
const changed = new Function('state', 'resolveVolumeSink',
  panel.match(/onSinkChanged: \{([\s\S]*?)\n  \}/)[1].replace(/\bvolumeSinkName\b/g, 'state.volumeSinkName'))
const shown = { name: earbuds.name, audio: { volume: 0.35, muted: false } }
const state = { volumeSinkName: shown.name }
const mic = { audio: { muted: false } }
const writable = (sink, pending = false) => canChange(true, { defaultSink: sink }, state.volumeSinkName, shown, pending)
assert(!writable(dsp, true), 'a DSP reroute protects the previous physical output until the lookup returns')
assert(writable(dsp), 'a DSP can control its resolved physical output')
assert(writable(shown, true), 'an unrelated graph change cannot stall a hardware output')
// A DSP that is its own resolved output -- a Mac's tuning sink, which the helper
// answers with the DSP sink itself -- has no other output to protect. Waiting out
// the lookup would switch a usable output off on every graph change (an app
// starting or stopping, not just a switch): the master switch would then offer
// "Unmute" and turn a muted microphone live instead of muting the speakers.
const dspState = { name: dsp.name, audio: { muted: false } }
const dspWritable = canChange(true, { defaultSink: dsp }, dsp.name, dspState, true)
assert(dspWritable, 'a DSP that is its own resolved output keeps working while the lookup runs')
const mutedMic = { audio: { muted: true } }
toggleAll(dspState, dspWritable, heroSwitch(dspWritable, dspState.audio.muted, true, mutedMic.audio.muted), true, false, true, mutedMic, true)
assert(dspState.audio.muted && mutedMic.audio.muted, 'the master switch mutes the DSP without opening the microphone')
toggleAll(shown, writable(null), true, true, false, true, mic, true)
assert(mic.audio.muted && !shown.audio.muted, 'the master switch can mute input without touching the previous output')
assertEqual(hint(heroSwitch(false, false, true, mic.audio.muted), true, { I18n: { t: key => key } }), 'audio.unmute',
  'the switch warns that pressing it will unmute the microphone')
// The same state one press later: the output is still shown as audible but cannot
// be written, so only the microphone is left to flip. Counting the unwritable
// output as audible would keep writing mute and strand the microphone muted.
toggleAll(shown, writable(null), heroSwitch(false, false, true, mic.audio.muted), true, false, true, mic, true)
assert(!mic.audio.muted && !shown.audio.muted, 'the master switch unmutes input while the output cannot be written')
// A writable output still gets a vote in both directions.
assert(heroSwitch(true, false, true, true), 'an audible writable output asks the master switch to mute')
assert(!heroSwitch(true, true, true, true), 'a silent writable output and muted input ask it to unmute')
assert(!heroSwitch(false, false, true, true), 'an output the panel cannot write does not ask it to mute')
assert(heroSwitch(false, false, true, false), 'an unmuted input still asks it to mute')
changed(state, () => {})
assert(!writable(dsp), 'a switch to a DSP output invalidates the old physical target until the helper answers')
state.volumeSinkName = shown.name
for (const defaultSink of [null, shown]) {
  setVolume(0.3, shown, shown.audio.volume, writable(defaultSink))
  toggleMute(shown, writable(defaultSink))
  assertEqual(shown.audio.volume, defaultSink ? 0.3 : 0.35, 'only a resolved output accepts volume changes')
  assertEqual(shown.audio.muted, !!defaultSink, 'only a resolved output accepts mute changes')
}
const keySink = bindingOf('shell/plugins/services/media/Service.qml', 'defaultSink')
assertEqual(
  keySink({ defaultSink: earbuds, displaySink: dsp }, { defaultAudioSink: builtIn }),
  earbuds,
  'the volume keys read the strict target, not the display sink or the cache'
)

// defaultPort feeds the presentation consumers (the audio panel's AirPods row,
// the OSD). A server event that changes only the default source restarts the
// default read, which makes the strict target null for that window; a port
// taken from it would tear the AirPods section down on a microphone change.
const portOf = new Function('portFor', 'defaultSink', 'displaySink',
  'return (' + pulse.match(/readonly property var defaultPort: (.*)/)[1] + ')')
const airpodsPort = { headphones: true, airpods: { earbuds: true, adaptive: true } }
const sinkPorts = { [earbuds.name]: airpodsPort }
const portFor = (node) => node ? sinkPorts[node.name] : undefined
assertEqual(
  portOf(portFor, null, earbuds),
  airpodsPort,
  'the default port follows the displayed sink while a read is in flight'
)
assertEqual(
  portOf(portFor, builtIn, earbuds),
  airpodsPort,
  'the default port ignores a strict target the panel does not display'
)
assertEqual(portOf(portFor, null, null), undefined, 'with no displayed sink there is no default port')
JS

require_quickshell "live audio port test"
qml_fixture_scratch
mkfifo "$QML_FIXTURE_TMP/home/events"
printf '%s\n' speaker >"$QML_FIXTURE_TMP/home/port"
printf '%s\n' analog >"$QML_FIXTURE_TMP/home/default"
cat >"$QML_FIXTURE_TMP/bin/pactl" <<'PACTLSCRIPT'
#!/bin/bash
case "$*" in
  subscribe)
    exec 3<>"$HOME/events"
    exec cat <&3
    ;;
  "--format=json info")
    jq -cn --arg name "$(<"$HOME/default")" '{default_sink_name:$name}'
    ;;
  test-default)
    echo earbuds >"$HOME/default"
    printf "Event 'change' on server #4294967295\n" >"$HOME/events"
    ;;
  test-default-sink)
    echo sinkswitch >"$HOME/default"
    printf "Event 'change' on sink #43\n" >"$HOME/events"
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
run_qml_fixture audio-ports "sink events refresh the port, server events refresh the default, and a sink event retries while no target is verified" Commons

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
