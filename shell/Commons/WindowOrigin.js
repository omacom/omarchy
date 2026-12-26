function normalizeAddress(raw) {
  var address = String(raw || "").trim()
  if (!address) return ""
  if (address.indexOf("0x") !== 0 && address.indexOf("0X") !== 0) address = "0x" + address
  return /^0x[0-9a-f]+$/i.test(address) ? address.toLowerCase() : ""
}

// Parse Hyprland activespecial ("WORKSPACE,MONITOR") and activespecialv2
// ("ID,WORKSPACE,MONITOR") event payloads into { monitor, workspace }.
function parseSpecialEvent(eventName, eventData) {
  var name = String(eventName || "")
  var data = String(eventData || "")
  if (name === "activespecial") {
    var comma = data.lastIndexOf(",")
    if (comma < 0) return null
    return { workspace: data.slice(0, comma), monitor: data.slice(comma + 1) }
  }
  if (name === "activespecialv2") {
    var first = data.indexOf(",")
    var last = data.lastIndexOf(",")
    if (first < 0 || last <= first) return null
    return { workspace: data.slice(first + 1, last), monitor: data.slice(last + 1) }
  }
  return null
}

// Return the normalized Hyprland window address only when activeToplevel is
// actually live on the focused workspace or the focused monitor's active
// special workspace. Returns "" on empty workspaces or stale cross-workspace
// toplevels so overlays never pull focus to another workspace.
function originAddress(activeToplevel, focusedWorkspace, focusedMonitor, activeSpecialByMonitor, hasLiveActiveWindow) {
  if (hasLiveActiveWindow === false) return ""
  if (!activeToplevel || !activeToplevel.workspace) return ""
  if (activeToplevel.activated === false) return ""

  var ws = activeToplevel.workspace
  var onFocusedWorkspace = !!(focusedWorkspace && (
    (ws.id !== undefined && focusedWorkspace.id !== undefined && ws.id === focusedWorkspace.id)
    || ws === focusedWorkspace
  ))

  var monitorName = focusedMonitor && focusedMonitor.name ? String(focusedMonitor.name) : ""
  var specialName = ""
  if (activeSpecialByMonitor && monitorName && Object.prototype.hasOwnProperty.call(activeSpecialByMonitor, monitorName)) {
    specialName = String(activeSpecialByMonitor[monitorName] || "")
  } else if (focusedMonitor && focusedMonitor.lastIpcObject && focusedMonitor.lastIpcObject.specialWorkspace) {
    specialName = String(focusedMonitor.lastIpcObject.specialWorkspace.name || "")
  }

  var wsName = ws.name ? String(ws.name) : ""
  var onSpecialWorkspace = !!(specialName && wsName && wsName === specialName)

  if (!onFocusedWorkspace && !onSpecialWorkspace) return ""
  return normalizeAddress(activeToplevel.address)
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizeAddress: normalizeAddress,
    parseSpecialEvent: parseSpecialEvent,
    originAddress: originAddress
  }
}
