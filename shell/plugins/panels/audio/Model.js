function isPlaybackStream(node) {
  if (!node || !node.isStream) return false
  if (node.isSink === true) return true

  var mediaClass = String(node.type || "")
  return mediaClass.indexOf("Stream/Output/Audio") !== -1
    || mediaClass.indexOf("AudioOutStream") !== -1
    || mediaClass.indexOf("Output") !== -1
}

function isAudioSource(node) {
  if (!node) return false
  if (node.audio) return true

  var mediaClass = String(node.type || "")
  return mediaClass.indexOf("Audio/Source") !== -1
    || mediaClass.indexOf("AudioSource") !== -1
    || mediaClass.indexOf("Source") !== -1
}

// Project a node list to the primitive rows a Repeater model can hold. A row
// holding the PwNode itself is a QObject that Qt dereferences without a null
// check while it builds the delegate, and PipeWire deletes nodes outright, so a
// graph teardown segfaults the shell. Primitives cannot dangle, which is what
// closes that race -- not the check below, since the node usually dies after the
// snapshot is taken. That is also why filtering the list here never worked.
//
// The name rides along because PipeWire reuses object ids: without it a row
// could resolve to whatever inherited its id. PwNode.name is CONSTANT, so it
// identifies the node it was taken from for as long as that node lives.
function nodeRow(node) {
  if (!node) return null
  var id = node.id
  if (id === undefined || id === null) return null
  return { id: id, name: String(node.name || "") }
}

function rowSnapshot(list) {
  var values = list && list.length ? list : []
  var rows = []
  for (var i = 0; i < values.length; i++) {
    var row = nodeRow(values[i])
    if (row) rows.push(row)
  }
  return rows
}

// tr is an optional translate(key, english) from the QML side (I18n.t);
// without it the English text stands, which is what the Node tests assert.
function outputVolumeName(volume, muted, tr, inputUnmuted) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (muted && inputUnmuted) return t("audio.level.outputMuted", "Output muted")
  if (muted) return t("audio.level.muted", "Muted")
  var p = Math.round(volume * 100)
  if (p === 0) return t("audio.level.silenced", "Silenced")
  if (p >= 100) return t("audio.level.concertHall", "Concert hall")
  if (p >= 85) return t("audio.level.partyMode", "Party mode")
  if (p >= 70) return t("audio.level.crankedUp", "Cranked up")
  if (p >= 50) return t("audio.level.steadyGroove", "Steady groove")
  if (p >= 30) return t("audio.level.easyListening", "Easy listening")
  if (p >= 15) return t("audio.level.murmur", "Murmur")
  return t("audio.level.whisper", "Whisper")
}

function parseSinkAvailability(raw) {
  var next = {}
  var lines = String(raw || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (!line) continue
    var parts = line.split("\t")
    if (parts.length >= 2) next[parts[0]] = parts[1] !== "0"
  }
  return next
}

function friendlyDeviceLabel(text) {
  var label = String(text || "").trim()
  label = label.replace(/^sof-soundwire\s+/i, "")
  label = label.replace(/^built-?in audio\s+/i, "")
  label = label.replace(/\s+Output$/i, "")
  label = label.replace(/\s+Input$/i, "")
  label = label.replace(/\bMicrophones\b/g, "Microphone")
  return label
}

function nodeProps(node) {
  return node && node.ready && node.properties ? node.properties : {}
}

// tr as in outputVolumeName; only the fallback for a nameless device is UI copy.
function nodeLabel(node, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (!node) return t("audio.unknownDevice", "Unknown")
  var p = nodeProps(node)
  var nickname = friendlyDeviceLabel(node.nickname || node.nick || p["node.nick"] || p["device.profile.description"] || "")
  if (nickname) return nickname
  return friendlyDeviceLabel(node.description || p["node.description"] || node.name || t("audio.unknownDevice", "Unknown"))
}

function sinkLabel(node, port, tr) {
  var label = nodeLabel(node, tr)
  if (port && port.label && label.toLowerCase().indexOf(port.label.toLowerCase()) === -1) return label + " · " + port.label
  return label
}

function isHeadphones(node, port) {
  if (port && port.headphones !== undefined) return port.headphones
  if (!node) return false
  var p = nodeProps(node)
  var blob = String([
    node.name, node.description, node.nickname,
    p["device.icon-name"] || "",
    p["device.product.name"] || "",
    p["node.description"] || "",
    p["node.nick"] || ""
  ].join(" ")).toLowerCase()
  return blob.indexOf("headphone") !== -1
    || blob.indexOf("headset") !== -1
    || blob.indexOf("earbud") !== -1
    || blob.indexOf("earphone") !== -1
    || blob.indexOf("airpod") !== -1
}

function headphonesGlyph(port) {
  return port?.airpods?.earbuds ? "󱡏" : "󰋋"
}

function sinkGlyph(node, port) {
  if (!node) return "󰓃"
  if (isHeadphones(node, port)) return headphonesGlyph(port)
  var p = nodeProps(node)
  var blob = String([
    node.name, node.description, node.nickname,
    p["device.icon-name"] || "",
    p["device.product.name"] || ""
  ].join(" ")).toLowerCase()
  if (blob.indexOf("bluetooth") !== -1) return "󰂯"
  if (blob.indexOf("hdmi") !== -1 || blob.indexOf("display") !== -1) return "󰍹"
  return "󰓃"
}

// port is the output port of the same device, which knows AirPods.
function sourceGlyph(node, port) {
  if (!node) return "󰍬"
  var p = nodeProps(node)
  var blob = String([
    node.name, node.description, node.nickname,
    p["device.icon-name"] || ""
  ].join(" ")).toLowerCase()
  if (port?.airpods || blob.indexOf("headset") !== -1) return headphonesGlyph(port)
  if (blob.indexOf("bluetooth") !== -1) return "󰂯"
  if (blob.indexOf("webcam") !== -1 || blob.indexOf("camera") !== -1) return "󰄀"
  return "󰍬"
}

function friendlyStreamLabel(label) {
  label = String(label || "").trim()
  if (!label) return ""

  var known = {
    "spotify": "Spotify"
  }
  var normalized = label.toLowerCase()
  return known[normalized] || label
}

function streamLabelKey(label) {
  return String(label || "").trim().toLowerCase()
}

function streamLabelIsGeneric(label) {
  return streamLabelKey(label) === "audio-src"
}

function rawStreamLabel(node) {
  if (!node) return ""
  var p = nodeProps(node)
  return p["application.name"]
    || node.description
    || p["media.name"]
    || p["node.name"]
    || node.name
}

function mprisPlayerLabel(player) {
  if (!player) return ""
  return friendlyStreamLabel(player.identity || player.desktopEntry || "")
}

function mprisPlayerIsProxy(player) {
  var dbusName = String(player && player.dbusName || "").toLowerCase()
  var desktopEntry = String(player && player.desktopEntry || "").toLowerCase()
  return dbusName.indexOf("playerctld") !== -1 || desktopEntry === "playerctld"
}

function streamRepresentsMprisPlayer(streamLabel, playerLabel) {
  var streamKey = streamLabelKey(friendlyStreamLabel(streamLabel))
  var playerKey = streamLabelKey(playerLabel)
  if (!streamKey || !playerKey) return false
  return streamKey === playerKey
    || streamKey.indexOf(playerKey) !== -1
    || playerKey.indexOf(streamKey) !== -1
}

function mprisLabelsFor(players, predicate) {
  var values = Array.isArray(players) ? players : []
  var playingCandidates = []
  var candidates = []
  var playingProxyCandidates = []
  var proxyCandidates = []

  for (var i = 0; i < values.length; i++) {
    var player = values[i]
    if (!player) continue
    if (!player.isPlaying && !player.canPlay) continue

    var playerLabel = mprisPlayerLabel(player)
    if (!playerLabel || !predicate(playerLabel)) continue

    if (mprisPlayerIsProxy(player)) {
      if (player.isPlaying) playingProxyCandidates.push(playerLabel)
      proxyCandidates.push(playerLabel)
    } else {
      if (player.isPlaying) playingCandidates.push(playerLabel)
      candidates.push(playerLabel)
    }
  }

  if (playingCandidates.length === 1) return playingCandidates[0]
  if (playingCandidates.length === 0 && playingProxyCandidates.length === 1) return playingProxyCandidates[0]
  if (candidates.length === 1) return candidates[0]
  if (candidates.length === 0 && proxyCandidates.length === 1) return proxyCandidates[0]
  return ""
}

function matchingMprisStreamLabel(label, players) {
  if (streamLabelIsGeneric(label)) return ""
  return mprisLabelsFor(players, function(playerLabel) {
    return streamRepresentsMprisPlayer(label, playerLabel)
  })
}

function unmatchedMprisStreamLabel(label, players, streams) {
  if (!streamLabelIsGeneric(label)) return ""

  return mprisLabelsFor(players, function(playerLabel) {
    var values = Array.isArray(streams) ? streams : []
    for (var i = 0; i < values.length; i++) {
      var stream = values[i]
      var streamLabel = rawStreamLabel(stream)
      if (!streamLabelIsGeneric(streamLabel) && streamRepresentsMprisPlayer(streamLabel, playerLabel))
        return false
    }
    return true
  })
}

// Matching passes no tr, so a nameless stream compares as English everywhere.
function streamLabel(node, players, streams, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (!node) return t("audio.stream", "Stream")
  var label = rawStreamLabel(node)
  return friendlyStreamLabel(matchingMprisStreamLabel(label, players)
    || unmatchedMprisStreamLabel(label, players, streams)
    || label) || t("audio.stream", "Stream")
}

function streamRepresentsPlayer(node, player, players, streams) {
  if (!node || !player) return false
  var playerLabel = mprisPlayerLabel(player)
  if (!playerLabel) return false

  var label = rawStreamLabel(node)
  if (!streamLabelIsGeneric(label)) return streamRepresentsMprisPlayer(label, playerLabel)
  return streamRepresentsMprisPlayer(streamLabel(node, players, streams), playerLabel)
}

// Quickshell types only exact media classes, so a virtual source (an
// Audio/Source/Virtual, such as EasyEffects' or a platform's microphone
// mapping) is a node with no PwNode.audio. PulseAudio lists it as a source, so
// the source availability listing names it; a non-stream node it names is one.
function isUntypedSource(node, sourceAvailability) {
  if (!node || node.audio || node.isStream || node.isSink) return false
  var name = String(node.name || "")
  return name !== "" && !!sourceAvailability && Object.prototype.hasOwnProperty.call(sourceAvailability, name)
}

// A device whose ports are all unplugged, like a headset microphone with nothing
// in the jack, stays out of the list. The current device always stays, first.
function availableDevices(candidates, availability, current) {
  var list = []
  for (var i = 0; i < candidates.length; i++) {
    var name = candidates[i] && candidates[i].name
    if (!name || availability[String(name)] !== false) list.push(candidates[i])
  }
  if (current && list.indexOf(current) < 0) list.unshift(current)
  return list
}

function hardwareSink(sink) {
  var name = sink ? String(sink.name) : ""
  return name.indexOf("alsa_output.") === 0 || name.indexOf("bluez_output.") === 0 ? sink : null
}

function findSinkByName(nodes, name) {
  var target = String(name || "")
  if (target === "" || !nodes || !nodes.length) return null
  for (var i = 0; i < nodes.length; i++) {
    var n = nodes[i]
    if (n && n.isSink && !n.isStream && String(n.name || "") === target && n.audio)
      return n
  }
  return null
}

function resolveVolumeSink(defaultSink, nodes, volumeSinkName) {
  var target = String(volumeSinkName || "")
  if (target === "") return defaultSink || null
  if (defaultSink && String(defaultSink.name || "") === target) return defaultSink
  return findSinkByName(nodes, target) || defaultSink || null
}

function isActiveSink(activeSink, node, selectedSinkName) {
  if (!node) return false
  if (activeSink) return activeSink.id === node.id
  var target = String(selectedSinkName || "")
  return target !== "" && String(node.name || "") === target
}

// Per application output routing.
//
// The mixer sets each stream's volume and mute but leaves it on whatever the
// default output happens to be. Routing writes a pipewire metadata key against
// the stream's node id, which moves the running stream and is remembered by
// wireplumber for the next stream that application opens. Clearing it writes
// -1, which hands the stream back to the default output.
var DEFAULT_ROUTE = "__default__"

// pw-metadata writes target.object into the separate "default" metadata
// object rather than back into the node's own properties, so the current
// routing has to be read from there. Lines look like:
//   update: id:120 key:'target.object' value:'101' ...
function parseRouteTargets(raw) {
  var targets = {}
  var pattern = /id:(\d+)\s+key:'target\.object'\s+value:'([^']*)'/g
  var match
  while ((match = pattern.exec(String(raw || ""))) !== null) {
    targets[match[1]] = match[2]
  }
  return targets
}

function routeTargetOf(node, targets) {
  if (!node) return DEFAULT_ROUTE
  var target = targets ? targets[String(node.id)] : undefined
  if (target === undefined || target === null || target === "" || String(target) === "-1") return DEFAULT_ROUTE
  return String(target)
}

// After "--", so the -1 that clears a route is not read as an option.
function routeCommand(nodeId, sinkSerial) {
  var value = !sinkSerial || sinkSerial === DEFAULT_ROUTE ? "-1" : String(sinkSerial)
  return ["pw-metadata", "-n", "default", "--", String(nodeId), "target.object", value]
}

// PipeWire hands a gone node's id to the next node but never reuses an
// object.serial, so a queued route keeps the serial of the stream it was chosen
// for and runs only while that stream still holds the id.
function queuedRoute(node, target) {
  var serial = nodeProps(node)["object.serial"]
  return { target: target, serial: serial === undefined || serial === null ? "" : String(serial) }
}

function queuedRouteIsCurrent(nodes, id, route) {
  if (!route || route.serial === "") return false
  var list = nodes || []
  for (var i = 0; i < list.length; i++) {
    var node = list[i]
    if (node && String(node.id) === String(id)) return String(nodeProps(node)["object.serial"]) === route.serial
  }
  return false
}

function routeOptions(sinks) {
  var options = [DEFAULT_ROUTE]
  var list = sinks || []
  for (var i = 0; i < list.length; i++) {
    var serial = nodeProps(list[i])["object.serial"]
    if (serial !== undefined && serial !== null) options.push(String(serial))
  }
  return options
}

function nextRouteTarget(options, current) {
  var list = options || []
  for (var i = 0; i < list.length; i++) {
    if (list[i] === current) return list[(i + 1) % list.length]
  }
  return list.length > 0 ? list[0] : DEFAULT_ROUTE
}

function sinkNamed(sinks, name) {
  var list = sinks || []
  for (var i = 0; i < list.length; i++) {
    if (list[i] && (String(list[i].name) === String(name)
      || String(nodeProps(list[i])["object.serial"]) === String(name))) return list[i]
  }
  return null
}

// Prefer where the stream is linked, and fall back to the pinned preference,
// because a link group is not always resolved for a stream that just started.
// tr as in outputVolumeName.
function routeLabel(node, sinks, linkedSink, targets, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (linkedSink) return nodeLabel(linkedSink, tr)
  var target = routeTargetOf(node, targets)
  if (target === DEFAULT_ROUTE) return t("audio.route.followDefault", "Follow default output")
  var sink = sinkNamed(sinks, target)
  return sink ? nodeLabel(sink, tr) : t("audio.route.outputUnavailable", "Output unavailable")
}

function routeIsPinned(node, targets) {
  return routeTargetOf(node, targets) !== DEFAULT_ROUTE
}

if (typeof module !== "undefined") {
  module.exports = {
    isPlaybackStream: isPlaybackStream,
    isAudioSource: isAudioSource,
    nodeRow: nodeRow,
    rowSnapshot: rowSnapshot,
    outputVolumeName: outputVolumeName,
    parseSinkAvailability: parseSinkAvailability,
    DEFAULT_ROUTE: DEFAULT_ROUTE,
    parseRouteTargets: parseRouteTargets,
    routeTargetOf: routeTargetOf,
    routeCommand: routeCommand,
    queuedRoute: queuedRoute,
    queuedRouteIsCurrent: queuedRouteIsCurrent,
    routeOptions: routeOptions,
    nextRouteTarget: nextRouteTarget,
    sinkNamed: sinkNamed,
    routeLabel: routeLabel,
    routeIsPinned: routeIsPinned,
    friendlyDeviceLabel: friendlyDeviceLabel,
    nodeProps: nodeProps,
    nodeLabel: nodeLabel,
    sinkLabel: sinkLabel,
    isHeadphones: isHeadphones,
    headphonesGlyph: headphonesGlyph,
    sinkGlyph: sinkGlyph,
    sourceGlyph: sourceGlyph,
    friendlyStreamLabel: friendlyStreamLabel,
    streamLabelKey: streamLabelKey,
    streamLabelIsGeneric: streamLabelIsGeneric,
    rawStreamLabel: rawStreamLabel,
    mprisPlayerLabel: mprisPlayerLabel,
    mprisPlayerIsProxy: mprisPlayerIsProxy,
    streamRepresentsMprisPlayer: streamRepresentsMprisPlayer,
    mprisLabelsFor: mprisLabelsFor,
    matchingMprisStreamLabel: matchingMprisStreamLabel,
    unmatchedMprisStreamLabel: unmatchedMprisStreamLabel,
    streamLabel: streamLabel,
    streamRepresentsPlayer: streamRepresentsPlayer,
    isUntypedSource: isUntypedSource,
    availableDevices: availableDevices,
    hardwareSink: hardwareSink,
    findSinkByName: findSinkByName,
    resolveVolumeSink: resolveVolumeSink,
    isActiveSink: isActiveSink
  }
}
