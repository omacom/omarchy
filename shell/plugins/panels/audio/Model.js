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

function sinkGlyph(node, port) {
  if (!node) return "󰓃"
  if (isHeadphones(node, port)) return "󰋋"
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

var GENERIC_MEDIA_NAMES = {
  "": 1, "playback": 1, "audiostream": 1, "audio-src": 1, "audio stream": 1,
  "alsa playback": 1, "output": 1, "stream": 1, "simple directmedia layer": 1
}

function asList(value) {
  return value && typeof value.length === "number" && value.length > 0 ? value : []
}

function parseProcessParents(raw) {
  var map = {}, lines = String(raw || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var m = /^\s*(\d+)\s+(\d+)\s*$/.exec(lines[i])
    if (m && +m[1] > 0 && +m[2] > 0 && +m[1] !== +m[2]) map[+m[1]] = +m[2]
  }
  return map
}

// ALSA-over-PipeWire streams (such as cliamp) omit application.process.id on
// the stream node and expose pipewire.sec.pid on the owning client object.
function parsePipewireClientPids(raw) {
  var map = {}, lines = String(raw || "").split("\n"), cid = 0
  for (var i = 0; i < lines.length; i++) {
    var h = /^\s*id\s+(\d+),/.exec(lines[i])
    if (h) { cid = +h[1] || 0; continue }
    var m = cid && /^\s*(?:pipewire\.sec\.pid|application\.process\.id)\s*=\s*"?(\d+)"?/.exec(lines[i])
    if (m && +m[1] > 0 && !map[cid]) map[cid] = +m[1]
  }
  return map
}

function streamClientId(node) {
  return Math.max(0, parseInt(nodeProps(node)["client.id"], 10) || 0)
}

function streamInstanceKey(node) {
  if (!node) return ""
  var p = nodeProps(node)
  return (node.id !== undefined ? node.id : "") + ":" + (p["object.serial"] !== undefined ? p["object.serial"] : "") + ":" + (node.name || "")
}

function streamPid(node, clientPids) {
  var p = nodeProps(node)
  var pid = parseInt(p["application.process.id"] !== undefined ? p["application.process.id"] : p["pipewire.sec.pid"], 10)
  if (pid > 0) return pid
  var cid = streamClientId(node)
  return cid > 0 && clientPids ? Math.max(0, parseInt(clientPids[cid], 10) || 0) : 0
}

function parseMprisPid(dbusName) {
  var m = /\.instance(\d+)$/.exec(String(dbusName || ""))
  return m ? Math.max(0, parseInt(m[1], 10) || 0) : 0
}

function isStreamCorked(node) {
  var v = nodeProps(node)["pulse.corked"]
  return v === true || String(v || "").toLowerCase() === "true"
}

// Walk ancestor PIDs so browser utility processes and terminal apps resolve to
// their owning Hyprland window PID.
function ownerPidForStream(node, windowsByPid, ppidMap, clientPids) {
  var pid = streamPid(node, clientPids), parents = ppidMap || {}, seen = {}
  for (var depth = 0; depth < 32 && pid > 0 && !seen[pid]; depth++) {
    seen[pid] = true
    if (windowsByPid[pid]) return pid
    pid = parseInt(parents[pid], 10) || 0
  }
  return 0
}

function uniqueWorkspaces(matches) {
  var list = asList(matches), seen = {}, out = []
  for (var i = 0; i < list.length; i++) {
    var w = list[i], id = parseInt(w && w.workspaceId, 10)
    if (!id || seen[id]) continue
    seen[id] = true
    out.push({ workspaceId: id, workspaceName: String(w.workspaceName || ""), monitorName: String(w.monitorName || "") })
  }
  out.sort(function(a, b) {
    return a.monitorName !== b.monitorName ? (a.monitorName < b.monitorName ? -1 : 1) : a.workspaceId - b.workspaceId
  })
  return out
}

function singleTarget(matches) {
  var ws = uniqueWorkspaces(matches)
  if (ws.length !== 1) return null
  var only = matches.length === 1 ? matches[0] : null
  return {
    workspaceId: ws[0].workspaceId, workspaceName: ws[0].workspaceName, monitorName: ws[0].monitorName,
    address: only ? String(only.address || "") : "", title: only ? String(only.title || "") : ""
  }
}

function matchWindowsByTitle(candidates, needle) {
  var q = String(needle || "").trim().toLowerCase(), found = []
  if (q.length < 3) return found
  for (var i = 0; i < candidates.length; i++)
    if (String(candidates[i] && candidates[i].title || "").toLowerCase().indexOf(q) !== -1) found.push(candidates[i])
  return found
}

// Only trust actively playing MPRIS players carrying the owning PID (.instance<PID>).
function mprisTrackTitleForPid(ownerPid, players) {
  var list = asList(players), expected = ""
  for (var i = 0; i < list.length; i++) {
    var p = list[i], title = String(p && p.trackTitle || "").trim()
    if (!p || mprisPlayerIsProxy(p) || !p.isPlaying || title.length < 3 || parseMprisPid(p.dbusName) !== ownerPid) continue
    if (!expected) expected = title
    else if (title.toLowerCase() !== expected.toLowerCase()) return ""
  }
  return expected
}

// Resolve a playback stream to a single Hyprland workspace (and window address
// when unique), or to sorted candidate workspaces when a single process spans
// multiple workspaces ambiguously.
function resolveStreamWorkspace(node, streams, players, windows, ppidMap, clientPids) {
  if (!node) return null
  var byPid = {}, winList = asList(windows)
  for (var i = 0; i < winList.length; i++) {
    var pid = parseInt(winList[i] && winList[i].pid, 10)
    if (pid > 0) (byPid[pid] = byPid[pid] || []).push(winList[i])
  }
  var ownerPid = ownerPidForStream(node, byPid, ppidMap, clientPids)
  if (!ownerPid) return null

  var candidates = byPid[ownerPid]
  var direct = singleTarget(candidates)
  if (direct) return direct

  var mediaName = String(nodeProps(node)["media.name"] || "").trim()
  if (!GENERIC_MEDIA_NAMES[mediaName.toLowerCase()]) {
    var byMedia = singleTarget(matchWindowsByTitle(candidates, mediaName))
    if (byMedia) return byMedia
  }

  // Only match MPRIS when this stream is uncorked and no sibling uncorked stream shares ownerPid.
  if (!isStreamCorked(node)) {
    var allStreams = asList(streams), active = 0
    for (var j = 0; j < allStreams.length; j++)
      if (!isStreamCorked(allStreams[j]) && ownerPidForStream(allStreams[j], byPid, ppidMap, clientPids) === ownerPid) active++
    if (active <= 1) {
      var track = mprisTrackTitleForPid(ownerPid, players)
      var byMpris = track ? singleTarget(matchWindowsByTitle(candidates, track)) : null
      if (byMpris) return byMpris
    }
  }

  var workspaces = uniqueWorkspaces(candidates)
  return workspaces.length ? { workspaceId: 0, workspaceName: "", monitorName: "", address: "", title: "", candidates: workspaces } : null
}

function workspaceSlot(id, slots) {
  var n = parseInt(id, 10), s = parseInt(slots, 10) || 10
  return n > 0 ? ((n - 1) % s) + 1 : 0
}
function specialWorkspaceName(name) {
  var m = /^special:([A-Za-z0-9_.-]+)$/.exec(String(name || "").trim())
  return m ? m[1] : ""
}
function luaQuote(text) {
  return String(text || "").replace(/[\x00-\x1f\x7f]/g, "").replace(/\\/g, "\\\\").replace(/"/g, '\\"')
}
function isNumericWorkspace(id, name) {
  var n = String(name || "").trim()
  return parseInt(id, 10) > 0 && (!n || /^\d+$/.test(n))
}
function workspaceShortName(id, name, slots) {
  var n = String(name || "").trim()
  if (n.indexOf("special:") === 0) return n.replace(/^special:/, "") || "special"
  return n && !/^\d+$/.test(n) ? n : (parseInt(id, 10) > 0 ? String(workspaceSlot(id, slots)) : "")
}

function formatCandidates(candidates, multi, slots, verbose) {
  var counts = {}, order = [], groups = {}, parts = [], i
  for (i = 0; i < candidates.length; i++) {
    var c = candidates[i]
    if (isNumericWorkspace(c.workspaceId, c.workspaceName)) {
      var k = (multi ? String(c.monitorName || "") : "") + ":" + workspaceSlot(c.workspaceId, slots)
      counts[k] = (counts[k] || 0) + 1
    }
  }
  for (i = 0; i < candidates.length; i++) {
    var item = candidates[i], id = parseInt(item.workspaceId, 10)
    var label = workspaceShortName(id, item.workspaceName, slots)
    if (!label) continue
    if (isNumericWorkspace(id, item.workspaceName)) {
      var slot = workspaceSlot(id, slots)
      var collides = (counts[(multi ? String(item.monitorName || "") : "") + ":" + slot] || 0) > 1
      if (verbose && (collides || (!multi && id !== slot))) label += " (#" + id + ")"
      else if (!verbose && collides) label = String(id)
    }
    var mon = multi ? String(item.monitorName || "") : ""
    if (!groups[mon]) { groups[mon] = []; order.push(mon) }
    if (groups[mon].indexOf(label) < 0) groups[mon].push(label)
  }
  for (i = 0; i < order.length; i++)
    parts.push(order[i] ? order[i] + " · " + groups[order[i]].join(", ") : groups[order[i]].join(", "))
  return parts.join(", ")
}

function formatStreamWorkspace(target, monitorCount, slots) {
  if (!target) return ""
  var multi = (monitorCount || 0) > 1
  if (target.workspaceId) {
    var ws = workspaceShortName(target.workspaceId, target.workspaceName, slots)
    return multi && target.monitorName ? target.monitorName + " · " + ws : ws
  }
  return asList(target.candidates).length ? formatCandidates(target.candidates, multi, slots, false) : ""
}

function formatStreamWorkspaceTooltip(target, monitorCount, slots, truncated) {
  if (!target) return ""
  var multi = (monitorCount || 0) > 1
  if (target.workspaceId) {
    var id = parseInt(target.workspaceId, 10), title = String(target.title || "").trim()
    var visiting = !multi && isNumericWorkspace(id, target.workspaceName) && id !== workspaceSlot(id, slots)
    if (title) return visiting ? title + " · #" + id : title
    return visiting ? workspaceShortName(id, target.workspaceName, slots) + " (#" + id + ")" : (truncated ? formatStreamWorkspace(target, monitorCount, slots) : "")
  }
  return asList(target.candidates).length ? formatCandidates(target.candidates, multi, slots, true) : ""
}

function focusMonitors(state) {
  var list = asList(state && state.monitors)
  if (list.length) return list
  return [{
    name: String(state && state.focusedMonitorName || ""),
    activeWorkspaceId: parseInt(state && state.activeWorkspaceId, 10) || 0,
    specialWorkspaceName: String(state && state.activeSpecialName || "")
  }]
}

function findMonitor(monitors, pred) {
  for (var i = 0; i < monitors.length; i++) if (monitors[i] && pred(monitors[i])) return monitors[i]
  return null
}

function singleFocusCommands(target, state) {
  if (!target) return []
  var focusedMon = String(state && state.focusedMonitorName || ""), monitors = focusMonitors(state)
  var address = String(target.address || ""), id = parseInt(target.workspaceId, 10) || 0
  var name = String(target.workspaceName || "").trim(), targetMon = String(target.monitorName || "")
  var targetSpecial = specialWorkspaceName(name)
  var focusMon = function(mon) { return mon && focusedMon && mon !== focusedMon ? ['hl.dsp.focus({ monitor = "' + luaQuote(mon) + '" })'] : [] }

  if (targetSpecial) {
    var openOn = findMonitor(monitors, function(m) { return String(m.specialWorkspaceName || "").trim() === "special:" + targetSpecial })
    if (openOn && (!targetMon || openOn.name === targetMon))
      return /^0x[0-9a-f]+$/i.test(address) ? ['hl.dsp.focus({ window = "address:' + address + '" })'] : focusMon(openOn.name)
    return focusMon(targetMon).concat(['hl.dsp.workspace.toggle_special("' + targetSpecial + '")'])
  }
  if (/^0x[0-9a-f]+$/i.test(address)) return ['hl.dsp.focus({ window = "address:' + address + '" })']

  var effectiveMon = targetMon || focusedMon
  var monState = findMonitor(monitors, function(m) { return String(m.name || "") === effectiveMon })
  var monSpecial = specialWorkspaceName(monState && monState.specialWorkspaceName)
  var monActiveId = monState ? (parseInt(monState.activeWorkspaceId, 10) || 0) : 0
  var out = monSpecial ? focusMon(effectiveMon).concat(['hl.dsp.workspace.toggle_special("' + monSpecial + '")']) : []
  if (!monSpecial || id !== monActiveId) {
    if (id > 0) out.push('hl.dsp.focus({ workspace = "' + id + '" })')
    else if (id < 0 && name && name.indexOf("special:") !== 0) out.push('hl.dsp.focus({ workspace = "name:' + luaQuote(name) + '" })')
  }
  return out
}

function streamFocusCommands(target, focusState) {
  if (!target) return []
  var state = focusState || {}, candidates = asList(target.candidates)
  if (!target.workspaceId && candidates.length) {
    var focusedMon = String(state.focusedMonitorName || ""), monitors = focusMonitors(state)
    var cur = findMonitor(monitors, function(m) { return String(m.name || "") === focusedMon }) || monitors[0]
    var activeId = parseInt(cur && cur.activeWorkspaceId, 10) || 0
    var activeSpecial = String(cur && cur.specialWorkspaceName || "").trim(), idx = -1
    for (var i = 0; i < candidates.length; i++) {
      var c = candidates[i]
      if (activeSpecial ? String(c.workspaceName || "").trim() === activeSpecial && (!focusedMon || !c.monitorName || c.monitorName === focusedMon) : parseInt(c.workspaceId, 10) === activeId) {
        idx = i; break
      }
    }
    return singleFocusCommands(candidates[(idx + 1) % candidates.length], state)
  }
  return singleFocusCommands(target, state)
}

if (typeof module !== "undefined") {
  module.exports = {
    isPlaybackStream: isPlaybackStream,
    isAudioSource: isAudioSource,
    nodeRow: nodeRow,
    rowSnapshot: rowSnapshot,
    outputVolumeName: outputVolumeName,
    parseSinkAvailability: parseSinkAvailability,
    friendlyDeviceLabel: friendlyDeviceLabel,
    nodeProps: nodeProps,
    nodeLabel: nodeLabel,
    sinkLabel: sinkLabel,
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
    streamRepresentsPlayer: streamRepresentsPlayer,
    isUntypedSource: isUntypedSource,
    availableDevices: availableDevices,
    parseProcessParents: parseProcessParents,
    parsePipewireClientPids: parsePipewireClientPids,
    streamClientId: streamClientId,
    streamInstanceKey: streamInstanceKey,
    streamPid: streamPid,
    parseMprisPid: parseMprisPid,
    isStreamCorked: isStreamCorked,
    resolveStreamWorkspace: resolveStreamWorkspace,
    workspaceSlot: workspaceSlot,
    formatStreamWorkspace: formatStreamWorkspace,
    formatStreamWorkspaceTooltip: formatStreamWorkspaceTooltip,
    streamFocusCommands: streamFocusCommands
  }
}
