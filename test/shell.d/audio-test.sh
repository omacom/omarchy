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

// Stream-to-workspace resolution, badge/tooltip formatting, and monitor-aware focus dispatch.
const ppids = audio.parseProcessParents('  6385 5776\n  5776 855\n  9002 9001\n  9001 7140\n  1 0\n  42 42\n')
assertDeepEqual(ppids, { 6385: 5776, 5776: 855, 9002: 9001, 9001: 7140 }, 'audio parses ps parent pid table')
const clientPids = audio.parsePipewireClientPids('\tid 84, type PipeWire:Interface:Client/3\n\t\tpipewire.sec.pid = "9002"\n')
assertDeepEqual(clientPids, { 84: 9002 }, 'audio parses PipeWire client pids')
assertEqual(audio.parseMprisPid('org.mpris.MediaPlayer2.chromium.instance5776'), 5776, 'audio extracts pid from MPRIS instance name')

const stream = (props, id = 1, name = 's') => ({ id, name, ready: true, properties: props })
const mpvA = stream({ 'application.name': 'mpv', 'application.process.id': '4001', 'media.name': 'clip-a.mp4' })
const mpvB = stream({ 'application.name': 'mpv', 'application.process.id': '4002', 'media.name': 'clip-b.mp4' })
const brave = stream({ 'application.name': 'Brave', 'application.process.id': '6385', 'media.name': 'Playback' })
const braveCorked = stream({ 'application.name': 'Brave', 'application.process.id': '6385', 'media.name': 'Playback', 'pulse.corked': 'true' })
const alsa = stream({ 'application.name': 'PipeWire ALSA [cliamp]', 'client.id': '84', 'media.name': 'ALSA Playback' })
const windows = [
  { pid: 4001, address: '0x111', title: 'clip-a.mp4 - mpv', workspaceId: 2, workspaceName: '2', monitorName: 'eDP-1' },
  { pid: 4002, address: '0x222', title: 'clip-b.mp4 - mpv', workspaceId: 14, workspaceName: '14', monitorName: 'DP-1' },
  { pid: 5776, address: '0x333', title: 'GitHub - Brave', workspaceId: 1, workspaceName: '1', monitorName: 'eDP-1' },
  { pid: 5776, address: '0x444', title: '(2) My Video - YouTube', workspaceId: 3, workspaceName: '3', monitorName: 'eDP-1' },
  { pid: 7140, address: '0x555', title: 'foot', workspaceId: -98, workspaceName: 'special:scratchpad', monitorName: 'eDP-1' }
]
const mpris = { 0: { dbusName: 'org.mpris.MediaPlayer2.chromium.instance5776', isPlaying: true, trackTitle: 'My Video' }, length: 1 }

assertEqual(audio.resolveStreamWorkspace(mpvA, [mpvA, mpvB], [], windows, ppids).workspaceId, 2, 'distinct instances resolve to separate workspaces')
assertEqual(audio.resolveStreamWorkspace(mpvB, [mpvA, mpvB], [], windows, ppids).workspaceId, 14, 'second instance resolves to its monitor workspace')
assertEqual(audio.resolveStreamWorkspace(alsa, [alsa], [], windows, ppids, clientPids).workspaceId, -98, 'ALSA streams resolve through client PID and ancestor walk')
assertEqual(audio.resolveStreamWorkspace(brave, [brave], mpris, windows, ppids).workspaceId, 3, 'MPRIS PID match disambiguates multi-window browser streams')
assertEqual(audio.resolveStreamWorkspace(brave, [brave, braveCorked], mpris, windows, ppids).workspaceId, 3, 'corked sibling does not block MPRIS match')
assertDeepEqual(audio.resolveStreamWorkspace(brave, [brave, brave], mpris, windows, ppids).candidates.map(c => c.workspaceId), [1, 3], 'active sibling browser streams fall back to candidate workspaces')
assertDeepEqual(audio.resolveStreamWorkspace(brave, [brave], [{ dbusName: 'org.mpris.MediaPlayer2.chromium.instance5776', isPlaying: false, trackTitle: 'My Video' }], windows, ppids).candidates.map(c => c.workspaceId), [1, 3], 'paused MPRIS player falls back to candidates')
assertDeepEqual(audio.resolveStreamWorkspace(brave, [brave], [{ dbusName: 'org.mpris.MediaPlayer2.chromium.instance9999', isPlaying: true, trackTitle: 'My Video' }], windows, ppids).candidates.map(c => c.workspaceId), [1, 3], 'different-PID MPRIS player falls back to candidates')
assertDeepEqual(audio.resolveStreamWorkspace(brave, [brave], [{ dbusName: 'org.mpris.MediaPlayer2.brave', isPlaying: true, trackTitle: 'My Video' }], windows, ppids).candidates.map(c => c.workspaceId), [1, 3], 'PID-less MPRIS player falls back to candidates')
assertEqual(audio.resolveStreamWorkspace(stream({ 'application.process.id': '5776', 'media.name': 'My Video' }), [], [], windows, ppids).workspaceId, 3, 'non-generic media.name disambiguates across workspaces')
assertDeepEqual(audio.resolveStreamWorkspace(brave, [brave], [], [{ pid: 5776, address: '0x1', title: 'A', workspaceId: 3, workspaceName: '3', monitorName: 'eDP-1' }, { pid: 5776, address: '0x2', title: 'B', workspaceId: 3, workspaceName: '3', monitorName: 'eDP-1' }], ppids), { workspaceId: 3, workspaceName: '3', monitorName: 'eDP-1', address: '', title: '' }, 'same-workspace multi-window process omits window address')
assertEqual(audio.resolveStreamWorkspace(stream({ 'application.process.id': '1234' }), [], [], windows, ppids), null, 'windowless daemon omits workspace')

assertEqual(audio.formatStreamWorkspace({ workspaceId: 14, workspaceName: '14', monitorName: 'DP-1' }, 2), 'DP-1 · 4', 'multi-monitor badge shows monitor and local slot')
assertEqual(audio.formatStreamWorkspace({ workspaceId: -98, workspaceName: 'special:scratchpad', monitorName: 'eDP-1' }, 1), 'scratchpad', 'special workspace strips prefix')
assertEqual(audio.formatStreamWorkspace({ candidates: [{ workspaceId: 2, workspaceName: '2', monitorName: 'eDP-1' }, { workspaceId: 3, workspaceName: '3', monitorName: 'eDP-1' }, { workspaceId: 14, workspaceName: '14', monitorName: 'DP-1' }] }, 2), 'eDP-1 · 2, 3, DP-1 · 4', 'multi-monitor candidates group by monitor')
const colliding = { candidates: [{ workspaceId: 4, workspaceName: '4', monitorName: 'eDP-1' }, { workspaceId: 14, workspaceName: '14', monitorName: 'eDP-1' }] }
assertEqual(audio.formatStreamWorkspace(colliding, 1), '4, 14', 'colliding local and visiting slots show raw ids')
assertEqual(audio.formatStreamWorkspaceTooltip(colliding, 1, 10, false), '4 (#4), 4 (#14)', 'tooltip distinguishes colliding slots')
assertEqual(audio.formatStreamWorkspaceTooltip({ workspaceId: 14, workspaceName: '14', monitorName: 'eDP-1', title: '' }, 1, 10, false), '4 (#14)', 'tooltip shows raw id for single visiting workspace')

const dualMon = (dpSpecial = '') => ({ focusedMonitorName: 'eDP-1', activeWorkspaceId: 1, activeSpecialName: '', monitors: [{ name: 'eDP-1', activeWorkspaceId: 1, specialWorkspaceName: '' }, { name: 'DP-1', activeWorkspaceId: 11, specialWorkspaceName: dpSpecial }] })
assertDeepEqual(audio.streamFocusCommands({ workspaceId: 3, workspaceName: '3', address: '0x444' }), ['hl.dsp.focus({ window = "address:0x444" })'], 'focuses exact window when known')
assertDeepEqual(audio.streamFocusCommands({ workspaceId: -1337, workspaceName: 'music', address: '' }), ['hl.dsp.focus({ workspace = "name:music" })'], 'focuses negative-id named workspaces')
assertDeepEqual(audio.streamFocusCommands({ workspaceId: -98, workspaceName: 'special:scratchpad', monitorName: 'DP-1', address: '0x555' }, dualMon()), ['hl.dsp.focus({ monitor = "DP-1" })', 'hl.dsp.workspace.toggle_special("scratchpad")'], 'opening a scratchpad on another monitor focuses that monitor first')
assertDeepEqual(audio.streamFocusCommands({ workspaceId: -98, workspaceName: 'special:scratchpad', monitorName: 'DP-1', address: '0x555' }, dualMon('special:scratchpad')), ['hl.dsp.focus({ window = "address:0x555" })'], 'clicking an open scratchpad on another monitor focuses it instead of toggling')
const cycle = { candidates: [{ workspaceId: 2, workspaceName: '2', monitorName: 'eDP-1' }, { workspaceId: 4, workspaceName: '4', monitorName: 'eDP-1' }, { workspaceId: -98, workspaceName: 'special:scratchpad', monitorName: 'eDP-1' }] }
assertDeepEqual(audio.streamFocusCommands(cycle, { focusedMonitorName: 'eDP-1', activeWorkspaceId: 4, activeSpecialName: '' }), ['hl.dsp.workspace.toggle_special("scratchpad")'], 'cycling onto special workspace opens it')
assertDeepEqual(audio.streamFocusCommands(cycle, { focusedMonitorName: 'eDP-1', activeWorkspaceId: 4, activeSpecialName: 'special:scratchpad' }), ['hl.dsp.workspace.toggle_special("scratchpad")', 'hl.dsp.focus({ workspace = "2" })'], 'cycling off special workspace closes it and switches')
assertDeepEqual(audio.streamFocusCommands({ candidates: cycle.candidates.slice(1) }, { focusedMonitorName: 'eDP-1', activeWorkspaceId: 4, activeSpecialName: 'special:scratchpad' }), ['hl.dsp.workspace.toggle_special("scratchpad")'], 'cycling back to underlying workspace only closes special overlay')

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
const volumeOsd = (icon, message, port) => osd.stateForShow(icon, message, '50', '100', '', '', null, port).icon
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

// Client PID lookup stays bounded on missing IDs, invalidates recycled IDs, and keeps shared IDs warm.
{
  const fns = panel.match(/function reconcileStreamClientIds\(\)[\s\S]*?function refreshProcessParents\(revalidate\) \{[\s\S]*?\n  \}/)[0]
  const clientFinished = panel.match(/id: clientPidsProc[\s\S]*?onStreamFinished: \{([\s\S]*?)\n      \}/)[1]
  const clientExited = panel.match(/id: clientPidsProc[\s\S]*?onExited: ([^\n]+)/)[1]
  let clientRuns = 0, psRuns = 0
  const mkProc = (inc) => ({ _r: false, get running() { return this._r }, set running(v) { this._r = v; if (v) inc() } })
  const clientProc = mkProc(() => clientRuns++), psProc = mkProc(() => psRuns++), deferred = []
  const state = {
    opened: true, audioStreams: [{ id: 70, name: 'cliamp', ready: true, properties: { 'client.id': '99', 'object.serial': '1' } }],
    streamWindows: [], clientPids: {}, clientPidsStale: false, attemptedClientIds: {}, streamClientKeys: {},
    clientLookupGeneration: 0, clientLookupRequest: -1, clientLookupIds: [], processParents: {}, processParentsStale: false, attemptedPids: {}
  }
  new Function('Model', 'state', 'clientPidsProc', 'processParentsProc', 'Qt', `with (state) { ${fns}
    state.reconcileStreamClientIds = reconcileStreamClientIds; state.refreshClientPidsOnly = refreshClientPidsOnly
    state.refreshProcessParentsOnly = refreshProcessParentsOnly; state.refreshProcessParents = refreshProcessParents
    state.clientFinished = function(text) { var root = state; ${clientFinished} }
    state.clientExited = function() { var root = state; ${clientExited} }
  }`)(audio, state, clientProc, psProc, { callLater: cb => deferred.push(cb) })

  state.refreshProcessParents(true)
  state.clientFinished('\tid 32, type PipeWire:Interface:Client/3\n\t\tpipewire.sec.pid = "882"\n')
  state.clientExited(); clientProc._r = false
  assert(clientRuns === 1 && psRuns === 0 && deferred.length === 0, 'missing client id runs pw-cli once without looping or running ps')

  state.audioStreams = [{ id: 73, name: 'cliamp', ready: true, properties: { 'client.id': '84', 'object.serial': '2' } }]
  state.refreshProcessParents(false); state.clientFinished('\tid 84, type PipeWire:Interface:Client/3\n\t\tpipewire.sec.pid = "4001"\n')
  state.clientExited(); clientProc._r = false
  assertEqual(state.clientPids[84], 4001, 'initial stream caches client pid')

  state.audioStreams = [{ id: 91, name: 'cliamp', ready: true, properties: { 'client.id': '84', 'object.serial': '3' } }]
  state.reconcileStreamClientIds()
  assertEqual(state.clientPids[84], undefined, 'recycled client id invalidates cached pid immediately')
  state.refreshProcessParents(false); state.clientFinished('\tid 84, type PipeWire:Interface:Client/3\n\t\tpipewire.sec.pid = "4002"\n')
  state.clientExited(); clientProc._r = false
  assertEqual(state.clientPids[84], 4002, 'recycled client id resolves to replacement pid')

  state.audioStreams = [state.audioStreams[0], { id: 92, name: 'cliamp', ready: true, properties: { 'client.id': '84', 'object.serial': '4' } }]
  state.refreshProcessParents(false); state.refreshProcessParents(false)
  assert(state.clientPids[84] === 4002 && clientRuns === 3, 'two stable streams sharing a client id keep cached pid without extra lookups')

  // Discarding a stale lookup clears its attempted IDs so surviving streams retry cleanly.
  state.audioStreams = [{ id: 95, name: 'cliamp', ready: true, properties: { 'client.id': '85', 'object.serial': '5' } }]
  state.refreshProcessParents(false)
  state.audioStreams = [state.audioStreams[0], { id: 96, name: 'cliamp', ready: true, properties: { 'client.id': '86', 'object.serial': '6' } }]
  state.reconcileStreamClientIds()
  state.audioStreams = [state.audioStreams[0]]
  state.reconcileStreamClientIds()
  state.clientFinished('\tid 85, type PipeWire:Interface:Client/3\n\t\tpipewire.sec.pid = "4005"\n')
  state.clientExited(); clientProc._r = false
  assertEqual(deferred.length, 1, 'stale lookup schedules retry after exit')
  deferred.shift()()
  assertEqual(clientRuns, 5, 'surviving stream retries after its in-flight lookup was discarded')
  state.clientFinished('\tid 85, type PipeWire:Interface:Client/3\n\t\tpipewire.sec.pid = "4005"\n')
  state.clientExited(); clientProc._r = false
  assertEqual(state.clientPids[85], 4005, 'retry resolves the surviving stream pid')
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
