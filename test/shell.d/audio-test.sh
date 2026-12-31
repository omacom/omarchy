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
{
  const ACTIVE = 4
  const PAUSED = 3
  const UNLINKED = -1
  const headsetMic = { id: 41, name: 'alsa_input.usb-headset.mono-fallback' }
  const webcamMic = { id: 42, name: 'alsa_input.usb-webcam.mono' }
  const firefox = { id: 100, name: 'Firefox' }
  const meter = { id: 101, name: 'quickshell' }
  const meterAlt = { id: 102, name: 'quickshell-peak-monitor' }
  const platformDsp = { id: 103, name: 'dsp_capture.mic' }
  const ignore = (node) => nodes.isShellLevelMeter(node.name) || nodes.platformHidesNode(node.name, hints, names)

  const idleLinks = [
    { source: headsetMic, target: meter, state: ACTIVE },
    { source: headsetMic, target: meterAlt, state: ACTIVE },
    { source: headsetMic, target: platformDsp, state: ACTIVE },
    { source: webcamMic, target: firefox, state: ACTIVE },
    { source: firefox, target: headsetMic, state: ACTIVE },
    { source: headsetMic, target: headsetMic, state: ACTIVE }
  ]
  assertDeepEqual(
    audio.inputCaptureLinks(headsetMic, idleLinks, ignore),
    [],
    'inputCaptureLinks ignores shell meters, platform DSP, other sources, playback into duplex nodes, and self links'
  )
  assertEqual(audio.hasActiveLink([], ACTIVE), false, 'an idle microphone has no active capture link')

  const pausedLink = { source: headsetMic, target: firefox, state: PAUSED }
  const unlinkedLink = { source: headsetMic, target: firefox, state: UNLINKED }
  const activeLink = { source: headsetMic, target: firefox, state: ACTIVE }
  assertEqual(audio.hasActiveLink(audio.inputCaptureLinks(headsetMic, [pausedLink, unlinkedLink], ignore), ACTIVE), false, 'paused or unlinked capture links do not wake the input meter')
  assertDeepEqual(
    audio.inputCaptureLinks(headsetMic, [activeLink, { source: headsetMic, target: meter, state: ACTIVE }], ignore),
    [activeLink],
    'inputCaptureLinks keeps the recording client link while excluding the meter link'
  )
  assertEqual(audio.hasActiveLink([pausedLink, activeLink], ACTIVE), true, 'an active recording client enables the input meter')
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

if command -v pipewire >/dev/null 2>&1 && command -v pw-link >/dev/null 2>&1; then
  pw_tmp=$(mktemp -d)
  pw_pid=""
  audio_meter_cleanup() {
    [[ -n $pw_pid ]] && kill "$pw_pid" 2>/dev/null || true
    [[ -n $pw_pid ]] && wait "$pw_pid" 2>/dev/null || true
    rm -rf "$pw_tmp"
    qml_fixture_cleanup
  }
  trap audio_meter_cleanup EXIT

  mkdir -p "$pw_tmp/home" "$pw_tmp/rt" "$pw_tmp/cfg/pipewire/pipewire.conf.d"
  cat >"$pw_tmp/cfg/pipewire/pipewire.conf.d/99-test-mic.conf" <<'PWCONF'
context.objects = [
  { factory = metadata args = { metadata.name = default } }
  { factory = adapter
    args = {
      factory.name     = support.null-audio-sink
      node.name        = "test_mic"
      node.description = "Test Mic"
      media.class      = Audio/Source
      audio.position   = [ MONO ]
      adapter.auto-port-config = { mode = dsp, monitor = true, position = preserve }
    }
  }
  { factory = adapter
    args = {
      factory.name     = support.null-audio-sink
      node.name        = "fake_app"
      media.class      = Stream/Input/Audio
      audio.position   = [ MONO ]
      adapter.auto-port-config = { mode = dsp, monitor = false, position = preserve }
    }
  }
  { factory = adapter
    args = {
      factory.name     = support.null-audio-sink
      node.name        = "quickshell-peak-monitor"
      media.class      = Stream/Input/Audio
      audio.position   = [ MONO ]
      adapter.auto-port-config = { mode = dsp, monitor = false, position = preserve }
    }
  }
]
PWCONF
  HOME="$pw_tmp/home" XDG_CONFIG_HOME="$pw_tmp/cfg" XDG_STATE_HOME="$pw_tmp/home/.local/state" \
    XDG_CACHE_HOME="$pw_tmp/home/.cache" PIPEWIRE_RUNTIME_DIR="$pw_tmp/rt" \
    pipewire >"$pw_tmp/pw.log" 2>&1 &
  pw_pid=$!
  for _ in {1..50}; do
    PIPEWIRE_RUNTIME_DIR="$pw_tmp/rt" pw-link -o 2>/dev/null | grep -qx 'test_mic:monitor_MONO' && break
    sleep 0.1
  done
  PIPEWIRE_RUNTIME_DIR="$pw_tmp/rt" pw-metadata 0 default.audio.source '{"name":"test_mic"}' Spa:String:JSON
  PIPEWIRE_RUNTIME_DIR="$pw_tmp/rt" run_qml_fixture audio-input-meter \
    "input peak monitor skips idle mic, tracks active recordings, and ignores its own link" \
    Commons Ui plugins
  kill "$pw_pid" 2>/dev/null || true
  wait "$pw_pid" 2>/dev/null || true
  pw_pid=""
else
  skip "pipewire/pw-link not installed; skipping live input meter test"
fi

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
