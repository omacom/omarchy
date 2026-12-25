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

// AirPods by Bluetooth product id, which holds when they are renamed.
var airpodsModels = {
  "0x2002": { earbuds: true },                  // AirPods
  "0x200f": { earbuds: true },                  // AirPods 2
  "0x2013": { earbuds: true },                  // AirPods 3
  "0x2019": { earbuds: true },                  // AirPods 4
  "0x201b": { earbuds: true, adaptive: true },  // AirPods 4 with noise cancelling
  "0x200e": { earbuds: true },                  // AirPods Pro
  "0x2014": { earbuds: true, adaptive: true },  // AirPods Pro 2
  "0x2024": { earbuds: true, adaptive: true },  // AirPods Pro 2, USB-C
  "0x2027": { earbuds: true, adaptive: true },  // AirPods Pro 3
  "0x200a": {},                                 // AirPods Max
  "0x201f": {}                                  // AirPods Max, USB-C
}

// The AirPods model a sink's properties describe, or null for anything else.
function airpodsModel(props) {
  if (!props || props["device.vendor.id"] !== "bluetooth:004c") return null
  return airpodsModels[props["device.product.id"]] || null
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
      airpods: airpodsModel(sink.properties),
      label: sink.ports.length > 1 ? String(port.description || "") : ""
    }
  }
  return ports
}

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

// A live server default can disagree with a still-valid cached node. A missing
// match must not send a volume change back to the previous output.
function defaultSinkFor(nodes, name, cachedSink) {
  if (!name) return cachedSink
  var list = nodes || []
  for (var i = 0; i < list.length; i++) {
    var node = list[i]
    if (node && node.isSink && !node.isStream && node.name === name) return node
  }
  return null
}

// The script resolves DSP sinks through to their physical output. Keep these
// prefixes in step with bin/omarchy-audio-output-sink, which reports an
// alsa_output.* or bluez_output.* sink as its own physical output and resolves
// anything else through the stream it feeds.
function pickVolumeTarget(sink) {
  if (!sink || !sink.audio) return null
  var name = String(sink.name)
  return name.indexOf("alsa_output.") === 0 || name.indexOf("bluez_output.") === 0 ? sink : null
}

if (typeof module !== "undefined") {
  module.exports = {
    isShellLevelMeter: isShellLevelMeter,
    parsePlatformAudio: parsePlatformAudio,
    platformHidesNode: platformHidesNode,
    parseWpctlVolume: parseWpctlVolume,
    parseSinkPorts: parseSinkPorts,
    parseDefaultSinkName: parseDefaultSinkName,
    defaultSinkFor: defaultSinkFor,
    pickVolumeTarget: pickVolumeTarget
  }
}
