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
function outputVolumeName(volume, muted, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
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

// Font Awesome 6 moved the 2-wave speaker to U+EFCF (fa-volume), leaving U+F026
// with 0 waves, U+F027 with 1, and U+F028 with 3. Split 1..100% across 1, 2,
// and 3 waves (1-33, 34-66, 67-100) using the same rounded percentage the
// panel and OSD display.
function speakerVolumeGlyph(volume) {
  var p = Math.round((Number(volume) || 0) * 100)
  if (p >= 67) return ""
  if (p >= 34) return ""
  if (p >= 1) return ""
  return ""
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

function isHeadphones(node) {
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

function sinkGlyph(node) {
  if (!node) return "󰓃"
  if (isHeadphones(node)) return "󰋋"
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

function sourceGlyph(node) {
  if (!node) return "󰍬"
  var p = nodeProps(node)
  var blob = String([
    node.name, node.description, node.nickname,
    p["device.icon-name"] || ""
  ].join(" ")).toLowerCase()
  if (blob.indexOf("headset") !== -1) return "󰋋"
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

// Browser tabs share one application name. their title in media.name tells them apart.
var genericMediaNames = {
  "playback": true,
  "playback stream": true,
  "audio stream": true,
  "audiostream": true,
  "audio-src": true,
  "output": true,
  "alsa playback": true
}

function streamDetail(node, label) {
  if (!node) return ""
  var p = nodeProps(node)
  var detail = String(p["media.title"] || p["media.name"] || "").trim()
  var key = streamLabelKey(detail)
  if (!key || Object.prototype.hasOwnProperty.call(genericMediaNames, key)) return ""
  if (key === streamLabelKey(label) || key === streamLabelKey(rawStreamLabel(node))) return ""
  return detail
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

// System sounds -- notifications, alerts, the low-battery warning -- are short
// streams with media.role Notification (PulseAudio's "event"), each gone before
// a per-app slider could reach it. WirePlumber gives every new one the level it
// keeps under this route-settings key, which is what pavucontrol's "System
// Sounds" slider writes too.
var systemSoundsKey = "restore.stream.Output/Audio.media.role:Notification"

// The freedesktop sound theme's volume-change event, the sample desktops play
// to let a new volume be heard. Without the theme pw-play just finds no file.
var systemSoundsSample = "/usr/share/sounds/freedesktop/stereo/audio-volume-change.oga"

// Read `pw-metadata -n route-settings 0 <key>`. The metadata stores linear gain;
// the panel works on the cubic scale Quickshell and wpctl use for every other
// slider. A missing entry means nothing was ever set, so sounds play at full
// level; no "Found" line means there is no route-settings metadata to set.
function parseSystemSounds(text) {
  var lines = String(text || "").split("\n")
  var found = false
  var prefix = "key:'" + systemSoundsKey + "' value:'"
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i]
    if (line.indexOf('Found "route-settings" metadata') === 0) found = true
    var start = line.indexOf(prefix)
    if (start < 0) continue
    var end = line.lastIndexOf("' type:")
    if (end < start) return null
    var value
    try {
      value = JSON.parse(line.substring(start + prefix.length, end))
    } catch (e) {
      return null
    }
    if (!value || typeof value !== "object") return null
    var linear = Number(value.volume)
    if (Array.isArray(value.volumes) && value.volumes.length > 0) {
      var sum = 0
      for (var j = 0; j < value.volumes.length; j++) sum += Number(value.volumes[j])
      linear = sum / value.volumes.length
    }
    if (!isFinite(linear) || linear < 0) linear = 1
    var channels = Array.isArray(value.channels) && value.channels.length > 0 ? value.channels.map(String) : ["FL", "FR"]
    return { volume: Math.cbrt(linear), muted: value.mute === true, channels: channels }
  }
  return found ? { volume: 1, muted: false, channels: ["FL", "FR"] } : null
}

// The value to write back: every channel at the same linear gain, so a balance
// left over from another tool cannot keep one side louder.
function systemSoundsValue(volume, muted, channels) {
  var level = Math.max(0, Math.min(1, Number(volume) || 0))
  var linear = Math.round(level * level * level * 1000000) / 1000000
  var names = channels && channels.length > 0 ? channels : ["FL", "FR"]
  return JSON.stringify({
    volume: linear,
    mute: !!muted,
    channels: names,
    volumes: names.map(function() { return linear })
  })
}

if (typeof module !== "undefined") {
  module.exports = {
    isPlaybackStream: isPlaybackStream,
    isAudioSource: isAudioSource,
    nodeRow: nodeRow,
    rowSnapshot: rowSnapshot,
    outputVolumeName: outputVolumeName,
    speakerVolumeGlyph: speakerVolumeGlyph,
    parseSinkAvailability: parseSinkAvailability,
    friendlyDeviceLabel: friendlyDeviceLabel,
    nodeProps: nodeProps,
    nodeLabel: nodeLabel,
    isHeadphones: isHeadphones,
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
    streamDetail: streamDetail,
    streamRepresentsPlayer: streamRepresentsPlayer,
    isUntypedSource: isUntypedSource,
    availableDevices: availableDevices,
    systemSoundsKey: systemSoundsKey,
    systemSoundsSample: systemSoundsSample,
    parseSystemSounds: parseSystemSounds,
    systemSoundsValue: systemSoundsValue
  }
}
