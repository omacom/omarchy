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

// System sounds: the route-settings entry WirePlumber applies to every new
// notification stream, read from pw-metadata (linear gain) onto the cubic
// slider scale, and written back the same way.
{
  const found = 'Found "route-settings" metadata 46\n'
  const entry = (value) => found + "update: id:0 key:'" + audio.systemSoundsKey + "' value:'" + value + "' type:'Spa:String:JSON'\n"
  const quiet = audio.parseSystemSounds(entry('{"volume":0.125,"mute":true,"channels":["FL","FR"],"volumes":[0.125,0.125]}'))
  assert(Math.abs(quiet.volume - 0.5) < 1e-9 && quiet.muted, 'audio reads system sounds on the cubic slider scale')
  assertDeepEqual(audio.parseSystemSounds(found), { volume: 1, muted: false, channels: ['FL', 'FR'] }, 'system sounds never set play at full level')
  assertEqual(audio.parseSystemSounds(''), null, 'no route-settings metadata leaves system sounds unknown')
  assertEqual(audio.parseSystemSounds(entry('{"volume":')), null, 'a broken system sounds entry is not read as a level')
  assertDeepEqual(JSON.parse(audio.systemSoundsValue(0.5, false, ['MONO'])), { volume: 0.125, mute: false, channels: ['MONO'], volumes: [0.125] },
    'audio writes system sounds back as linear gain on every channel')
}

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
{
  // A system sounds change made while a write runs waits for it; Quickshell
  // still reports the writer running while it signals exit.
  const body = panel.match(/function flushSystemSounds\(\) \{([\s\S]*?)\n  \}/)[1]
  const flush = new Function('state', body.replace(/\b(pendingSystemSounds|systemSoundsReader|systemSoundsWriter|systemSoundsPreviewDue|systemSoundsMuted|Model|Quickshell)\b/g, 'state.$1'))
  const exited = new Function('root', 'Qt', panel.match(/id: systemSoundsWriter\s+onExited: ([^\n]+)/)[1])
  const played = []
  const state = {
    pendingSystemSounds: '{"volume":0.5}', systemSoundsReader: { running: false }, systemSoundsWriter: { running: true },
    systemSoundsPreviewDue: true, systemSoundsMuted: false, Model: audio, Quickshell: { execDetached: args => played.push(args) }
  }
  state.flushSystemSounds = () => flush(state)
  const deferred = []
  exited(state, { callLater: callback => deferred.push(callback) })
  state.systemSoundsWriter.running = false
  assert(deferred.length === 1, 'the queued system sounds write waits until the running one has exited')
  deferred.shift()()
  assert(state.systemSoundsWriter.running && state.systemSoundsWriter.command[5] === '{"volume":0.5}' && state.pendingSystemSounds === null,
    'a system sounds change made during a write is saved afterwards')
  assertEqual(played.length, 0, 'the sample waits until the new level is saved')
  state.systemSoundsWriter.running = false
  flush(state)
  assert(played.length === 1 && played[0][0] === 'pw-play' && played[0].includes('Notification') && !state.systemSoundsPreviewDue,
    'a settled system sounds change plays one sample as a system sound once saved')
  flush(state)
  assertEqual(played.length, 1, 'the sample plays once per settled change')
  state.systemSoundsPreviewDue = true
  state.systemSoundsMuted = true
  flush(state)
  assertEqual(played.length, 1, 'muted system sounds play no sample')

  // A level change made while an earlier sample waits on a slow write drops
  // that sample, so only the restarted timer plays one.
  const setBody = panel.match(/function setSystemSoundsVolume\(v\) \{([\s\S]*?)\n  \}/)[1]
  const setVolume = new Function('state', 'v', setBody.replace(/\b(systemSoundsKnown|systemSoundsVolume|systemSoundsPreviewDue|queueSystemSounds|systemSoundsPreviewTimer)\b/g, 'state.$1'))
  const settling = { systemSoundsKnown: true, systemSoundsPreviewDue: true, queueSystemSounds: () => {}, systemSoundsPreviewTimer: { restart: () => {} } }
  setVolume(settling, 0.3)
  assert(!settling.systemSoundsPreviewDue, 'a new system sounds level drops a sample still waiting for the previous one')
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
