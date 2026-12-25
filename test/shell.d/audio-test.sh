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

const nodes = requireFromRoot('shell/Commons/AudioNodesModel.js')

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
  const resolve = new Function('sink', 'volumeSinkProc', 'state', body.replace(/\b(volumeSinkName|volumeSinkStale|volumeSinkGeneration|volumeSinkRequest)\b/g, 'state.$1'))
  const finished = new Function('root', 'text', panel.match(/onStreamFinished: \{\s*(if \(root\.volumeSinkRequest[^\n]*)/)[1])
  const proc = { running: false }
  const state = { volumeSinkName: '', volumeSinkStale: false, volumeSinkGeneration: 0, volumeSinkRequest: -1 }
  resolve({ name: 'alsa_output.pci-0000_00_1f.3.analog-stereo' }, proc, state)
  assert(!proc.running && state.volumeSinkName === 'alsa_output.pci-0000_00_1f.3.analog-stereo', 'a hardware output resolves to itself without the script')
  resolve({ name: 'bluez_output.AA_BB_CC_DD_EE_FF.1' }, proc, state)
  assert(!proc.running && state.volumeSinkName === 'bluez_output.AA_BB_CC_DD_EE_FF.1', 'a bluetooth output resolves to itself without the script')
  resolve({ name: 'omarchy_speaker_tuning' }, proc, state)
  assert(proc.running, 'a DSP output resolves through the script')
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
  finished(state, 'alsa_output.speakers\n')
  assertEqual(state.volumeSinkName, 'alsa_output.usb-headset', 'a script read that predates a switch to hardware cannot overwrite it')
}
JS

run_node_test <<'JS'
const nodes = requireFromRoot('shell/Commons/AudioNodesModel.js')

// The pactl default name (#24541): the server's current truth, read on every
// sink or card event, so a switch the shell never got an event for still moves
// the keys onto the new output.
assertEqual(nodes.parseDefaultSinkName('{"default_sink_name": "bluez_output.AA_BB_CC_DD_EE_FF.1", "server_string": "PulseAudio (on PipeWire 1.6.12)"}'), 'bluez_output.AA_BB_CC_DD_EE_FF.1', 'the pactl default name parses from info output')
for (const text of ['', 'not json', '[]', 'null', '{"default_sink_name": 5}', '{"default_sink_name": null}', '{"server_string": "x"}'])
  assertEqual(nodes.parseDefaultSinkName(text), '', 'a missing or malformed default name parses empty: ' + JSON.stringify(text))

const builtIn = { name: 'alsa_output.pci-0000_00_1f.3.analog-stereo', audio: {} }
const earbuds = { name: 'bluez_output.AA_BB_CC_DD_EE_FF.1', audio: {} }
const dsp = { name: 'omarchy_speaker_tuning', audio: {} }
const deviceList = [builtIn, earbuds, dsp]

// A stale cache must not keep the keys on the old output (#24541): the fresh
// pactl default wins over the cached sink.
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, freshDefaultName: earbuds.name, cachedSink: builtIn }), earbuds, 'a fresh pactl default beats a stale cached sink')
// A DSP or unknown default is not a volume target: the script resolves it.
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, freshDefaultName: dsp.name, cachedSink: builtIn }), null, 'a DSP default falls back to the script')
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, freshDefaultName: 'bluez_output.GONE.1', cachedSink: builtIn }), null, 'a default whose node is gone falls back to the script')
// With no fresh read, the cached hardware sink still works as before.
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, freshDefaultName: '', cachedSink: earbuds }), earbuds, 'without a fresh read the cached hardware sink is the target')
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, freshDefaultName: '', cachedSink: null }), null, 'without a fresh read and no cache there is no target')
assertEqual(nodes.pickVolumeTarget({ nodes: [], freshDefaultName: builtIn.name, cachedSink: builtIn }), null, 'a default missing from the node list has no target')
// The output actually playing comes first when Quickshell exposes a stream's
// sink; today it does not, so the leg stays dormant but must not misfire.
const playing = { isPlaying: true, sink: earbuds }
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, streams: [playing], freshDefaultName: builtIn.name, cachedSink: builtIn }), earbuds, 'the output actually playing wins')
const pausedStream = { isPlaying: false, sink: builtIn }
assertEqual(nodes.pickVolumeTarget({ nodes: deviceList, streams: [pausedStream], freshDefaultName: earbuds.name, cachedSink: builtIn }), earbuds, 'a paused stream does not pull the keys back')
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
