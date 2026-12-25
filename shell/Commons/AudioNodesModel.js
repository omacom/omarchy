// Audio node rules the bar and the audio panel share. Plain functions, so the
// tests load this file in Node.

// The level meter the shell runs itself: Quickshell's peak monitor stream,
// named after the shell or after its stream depending on the PipeWire version.
// It is not an app using the input.
function isShellLevelMeter(name) {
  var value = String(name || "")
  return value === "quickshell" || value === "quickshell-peak-monitor"
}

function wholeNamePattern(pattern) {
  if (typeof pattern !== "string" || pattern === "") return null
  try {
    return new RegExp("^(?:" + pattern + ")$")
  } catch (e) {
    return null
  }
}

// A platform's audio hints, which its own package ships in the platform root
// (/usr/share/omarchy-platform/audio.json, read by AudioNodes.qml; Omarchy
// ships none): nodes of its audio processing that are neither devices nor apps.
//
//   { "hidden": ["<pattern>", ...],
//     "replaced": [{ "node": "<pattern>", "by": "<pattern>" }, ...] }
//
// A pattern is a regular expression matched against a whole node.name. A
// hidden node is never listed as an output, an input or an app stream, and
// never counts as a recording; a replaced node is hidden while a node matching
// "by" exists. Missing or malformed text means no hints, and an invalid pattern
// or entry is skipped.
function parsePlatformAudio(text) {
  var hints = { hidden: [], replaced: [] }
  var data = null
  try {
    data = JSON.parse(String(text || ""))
  } catch (e) {
    return hints
  }
  if (!data || typeof data !== "object" || Array.isArray(data)) return hints

  var hidden = Array.isArray(data.hidden) ? data.hidden : []
  for (var i = 0; i < hidden.length; i++) {
    var pattern = wholeNamePattern(hidden[i])
    if (pattern) hints.hidden.push(pattern)
  }

  var replaced = Array.isArray(data.replaced) ? data.replaced : []
  for (var j = 0; j < replaced.length; j++) {
    var entry = replaced[j]
    if (!entry || typeof entry !== "object") continue
    var node = wholeNamePattern(entry.node)
    var by = wholeNamePattern(entry.by)
    if (node && by) hints.replaced.push({ node: node, by: by })
  }
  return hints
}

// Whether the platform's hints hide a node, given the names of every node now
// in the graph (for "replaced").
function platformHidesNode(name, hints, nodeNames) {
  var value = String(name || "")
  if (value === "" || !hints) return false
  var hidden = hints.hidden || []
  for (var i = 0; i < hidden.length; i++)
    if (hidden[i].test(value)) return true

  var replaced = hints.replaced || []
  var names = Array.isArray(nodeNames) ? nodeNames : []
  for (var j = 0; j < replaced.length; j++) {
    if (!replaced[j].node.test(value)) continue
    for (var k = 0; k < names.length; k++) {
      var other = String(names[k] || "")
      if (other !== value && replaced[j].by.test(other)) return true
    }
  }
  return false
}

// `wpctl get-volume <id>` prints "Volume: 0.50", with " [MUTED]" when muted, on
// the same cubic scale as PwNodeAudio.volume.
function parseWpctlVolume(text) {
  var match = /^Volume:\s+([0-9]+(?:\.[0-9]+)?)(\s+\[MUTED\])?$/.exec(String(text || "").trim())
  if (!match) return null
  return { volume: parseFloat(match[1]), muted: !!match[2] }
}

function parseSinkPorts(text) {
  var ports = Object.create(null)
  var sinks
  try {
    sinks = JSON.parse(text)
  } catch (e) {
    return ports
  }
  if (!Array.isArray(sinks)) return ports

  for (var sink of sinks) {
    if (!sink || typeof sink.name !== "string" || !sink.active_port || !Array.isArray(sink.ports)) continue
    var port = sink.ports.find(function(candidate) { return candidate && candidate.name === sink.active_port })
    if (!port) continue
    var type = String(port.type || "").toLowerCase()
    var name = String(port.name || "").toLowerCase()
    var headphones = /headphone|headset/.test(type + " " + name)
    var speaker = /speaker|line[- ]?out/.test(type + " " + name) || type === "line"
    ports[sink.name] = {
      headphones: (headphones || speaker) ? headphones : undefined,
      label: sink.ports.length > 1 ? String(port.description || "") : ""
    }
  }
  return ports
}

// The default sink name from `pactl --format=json info`. The shell's cached
// Pipewire.defaultAudioSink can lag behind a switch that never reached it as
// an event (#24541); the pactl default is the server's current truth.
function parseDefaultSinkName(text) {
  var data = null
  try {
    data = JSON.parse(String(text || ""))
  } catch (e) {
    return ""
  }
  if (!data || typeof data !== "object" || Array.isArray(data)) return ""
  var name = data.default_sink_name
  return typeof name === "string" ? name : ""
}

// The sink the volume keys should control (#24541), resolved at call time:
//
// 1. the sink of a stream that is actually playing, when Quickshell exposes
//    one for it (a stream's sink is not exposed today, so this stays dormant);
// 2. the pactl default from the subscribe stream's fresh read — a non-hardware
//    default (a DSP filter-chain, say) yields null so the caller falls back to
//    omarchy-audio-output-volume, which resolves it through to the physical;
// 3. with no fresh read, the cached hardware sink the shell already holds.
//
// Only a physical ALSA or Bluetooth sink is a volume target; anything else
// yields null so the caller falls back to the script.
function pickVolumeTarget(options) {
  var o = options || {}
  var nodes = Array.isArray(o.nodes) ? o.nodes : []

  function hardwareOf(node) {
    if (!node || !node.audio) return null
    var name = String(node.name || "")
    if (name.indexOf("alsa_output.") === 0 || name.indexOf("bluez_output.") === 0) return node
    return null
  }

  function nodeNamed(name) {
    var value = String(name || "")
    if (value === "") return null
    for (var i = 0; i < nodes.length; i++) {
      var n = nodes[i]
      if (n && String(n.name) === value) return n
    }
    return null
  }

  var streams = Array.isArray(o.streams) ? o.streams : []
  for (var i = 0; i < streams.length; i++) {
    var stream = streams[i]
    var playingSink = stream && stream.isPlaying ? hardwareOf(stream.sink) : null
    if (playingSink) return playingSink
  }

  var freshName = String(o.freshDefaultName || "")
  if (freshName !== "") return hardwareOf(nodeNamed(freshName))

  return hardwareOf(o.cachedSink)
}

if (typeof module !== "undefined") {
  module.exports = {
    isShellLevelMeter: isShellLevelMeter,
    parsePlatformAudio: parsePlatformAudio,
    platformHidesNode: platformHidesNode,
    parseWpctlVolume: parseWpctlVolume,
    parseSinkPorts: parseSinkPorts,
    parseDefaultSinkName: parseDefaultSinkName,
    pickVolumeTarget: pickVolumeTarget
  }
}
