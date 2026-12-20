// Pure helpers for merging kernel/GeoClue2 snapshots from `omarchy-privacy`
// with live PipeWire capture streams inside the shell service.

function normalizeUsers(list) {
  if (!Array.isArray(list)) return []
  var out = []
  for (var i = 0; i < list.length; i++) {
    var name = String(list[i] || "").trim()
    if (name !== "" && out.indexOf(name) === -1) out.push(name)
  }
  return out
}

function mergeUsers(primary, secondary) {
  var merged = normalizeUsers(primary)
  var extra = normalizeUsers(secondary)
  for (var i = 0; i < extra.length; i++) {
    if (merged.indexOf(extra[i]) === -1) merged.push(extra[i])
  }
  merged.sort()
  return merged
}

function parseSnapshot(raw) {
  var text = String(raw || "").trim()
  if (text === "") return null
  var parsed = null
  try {
    parsed = JSON.parse(text)
  } catch (e) {
    return null
  }
  if (!parsed || typeof parsed !== "object"
      || typeof parsed.camera !== "boolean"
      || typeof parsed.microphone !== "boolean"
      || typeof parsed.gps !== "boolean") {
    return null
  }
  return {
    camera: parsed.camera === true,
    microphone: parsed.microphone === true,
    gps: parsed.gps === true,
    cameraUsers: normalizeUsers(parsed.cameraUsers),
    micUsers: normalizeUsers(parsed.microphoneUsers),
    gpsUsers: normalizeUsers(parsed.gpsUsers),
    cameraBlocked: parsed.cameraBlocked === true,
    micBlocked: parsed.microphoneBlocked === true
  }
}

function classifyCaptureNode(node) {
  if (!node || !node.isStream || node.isSink !== false) return ""

  // Avoid reading node.properties before PwNode is bound (node.ready === true),
  // matching panels/audio/Panel.qml's stability guard.
  var mediaClass = ""
  if (node.ready === true && node.properties && node.properties["media.class"]) {
    mediaClass = String(node.properties["media.class"])
  }
  if (mediaClass.indexOf("Stream/Input/Video") === 0) return "camera"
  if (mediaClass.indexOf("Stream/Input/Audio") === 0) return "microphone"

  var typeStr = String(node.type || "")
  if (typeStr.indexOf("Stream/Input/Video") !== -1 || typeStr.indexOf("VideoInStream") !== -1) {
    return "camera"
  }
  if (node.audio || typeStr.indexOf("Stream/Input/Audio") !== -1 || typeStr.indexOf("AudioInStream") !== -1) {
    return "microphone"
  }
  return ""
}

function clientNameForNode(node) {
  if (!node) return ""
  if (node.ready === true && node.properties) {
    var props = node.properties
    var keys = [
      "pipewire.access.portal.app_id",
      "application.name",
      "application.process.binary",
      "node.name"
    ]
    for (var i = 0; i < keys.length; i++) {
      var val = String(props[keys[i]] || "").trim()
      if (val !== "") return val
    }
  }
  var fallback = String(node.nickname || node.description || node.name || "").trim()
  return fallback
}

function pipewireCaptureState(nodes, nodeNames, isShellLevelMeter, platformHides) {
  var cameraUsers = []
  var micUsers = []
  var list = Array.isArray(nodes) ? nodes : []
  var names = Array.isArray(nodeNames) ? nodeNames : []

  for (var i = 0; i < list.length; i++) {
    var node = list[i]
    var kind = classifyCaptureNode(node)
    if (!kind) continue

    if (kind === "microphone") {
      if (node.audio && node.audio.muted) continue
      if (typeof isShellLevelMeter === "function" && isShellLevelMeter(node.name)) continue
      if (typeof platformHides === "function" && platformHides(node.name, names)) continue
      var micClient = clientNameForNode(node)
      if (micClient !== "" && micUsers.indexOf(micClient) === -1) micUsers.push(micClient)
    } else if (kind === "camera") {
      var camClient = clientNameForNode(node)
      if (camClient !== "" && cameraUsers.indexOf(camClient) === -1) cameraUsers.push(camClient)
    }
  }

  cameraUsers.sort()
  micUsers.sort()
  return {
    cameraActive: cameraUsers.length > 0,
    micActive: micUsers.length > 0,
    cameraUsers: cameraUsers,
    micUsers: micUsers
  }
}

function combineState(monitorSnap, pwState) {
  var mon = monitorSnap || {
    camera: false,
    microphone: false,
    gps: false,
    cameraUsers: [],
    micUsers: [],
    gpsUsers: [],
    cameraBlocked: false,
    micBlocked: false
  }
  var pw = pwState || {
    cameraActive: false,
    micActive: false,
    cameraUsers: [],
    micUsers: []
  }

  var cameraUsers = mergeUsers(mon.cameraUsers, pw.cameraUsers)
  var micUsers = mergeUsers(mon.micUsers, pw.micUsers)
  var gpsUsers = normalizeUsers(mon.gpsUsers)
  return {
    cameraActive: mon.camera === true || pw.cameraActive === true,
    micActive: mon.microphone === true || pw.micActive === true,
    gpsActive: mon.gps === true,
    cameraBlocked: mon.cameraBlocked === true,
    micBlocked: mon.micBlocked === true,
    cameraUsers: cameraUsers,
    micUsers: micUsers,
    gpsUsers: gpsUsers
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizeUsers: normalizeUsers,
    mergeUsers: mergeUsers,
    parseSnapshot: parseSnapshot,
    classifyCaptureNode: classifyCaptureNode,
    clientNameForNode: clientNameForNode,
    pipewireCaptureState: pipewireCaptureState,
    combineState: combineState
  }
}
