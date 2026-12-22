// The dock's state that does not need Quickshell: where it sits, which apps it
// shows, and which window a click brings forward.

var POSITIONS = ["top", "bottom", "left", "right"]

function normalizePosition(value) {
  var position = String(value || "").trim().toLowerCase()
  return POSITIONS.indexOf(position) >= 0 ? position : "bottom"
}

// When the dock is out: always, until the workspace has a window, only while
// the pointer is at its edge, or never. A config from before this setting said
// autohide instead, which hid it always.
var VISIBILITIES = ["always", "first-app", "hidden", "off"]

function normalizeVisibility(value, autohide) {
  var visibility = String(value || "").trim().toLowerCase()
  if (VISIBILITIES.indexOf(visibility) >= 0) return visibility
  return autohide === true ? "hidden" : "first-app"
}

// The screen edge a point is closest to, for the dock dragged by its apps
// button. The bar's edge is left out: the dock would sit on top of the bar.
function nearestEdge(x, y, width, height, excluded) {
  var distances = { left: x, right: width - x, top: y, bottom: height - y }
  var best = ""
  for (var i = 0; i < POSITIONS.length; i++) {
    var edge = POSITIONS[i]
    if (edge === excluded) continue
    if (!best || distances[edge] < distances[best]) best = edge
  }
  return best
}

function isVertical(position) {
  var normalized = normalizePosition(position)
  return normalized === "left" || normalized === "right"
}

// An id can itself end in .desktop, as OpenCode's ai.opencode.desktop does, so
// the suffix only comes off when that names an installed app. The pin of an app
// that is not installed stays as it was saved.
function normalizeId(value, isInstalled) {
  var id = String(value || "").trim()
  var bare = id.replace(/\.desktop$/, "")
  return bare !== id && isInstalled(bare) ? bare : id
}

function pinnedIds(dockConfig, defaultsConfig, isInstalled) {
  var source = dockConfig && Array.isArray(dockConfig.pinned) ? dockConfig.pinned
    : (defaultsConfig && Array.isArray(defaultsConfig.pinned) ? defaultsConfig.pinned : [])
  var ids = []
  for (var i = 0; i < source.length; i++) {
    var id = normalizeId(source[i], isInstalled)
    if (id && ids.indexOf(id) === -1) ids.push(id)
  }
  return ids
}

// Only app windows on regular workspaces belong in the dock. Helpers without a
// visible desktop entry, such as the agent window, and anything parked on a
// special workspace, such as the scratchpad, stay out of it. A minimized window
// always belongs, entry or not, since the dock is the only way back to it.
function isDockWindow(window) {
  if (!window || !window.key) return false
  if (window.minimized === true) return true
  return window.hasEntry === true && window.workspaceId >= 1
}

// Minimizing moves a window to this special workspace, and the dock brings it
// back.
var MINIMIZED_WORKSPACE = "special:minimized"

function isMinimizedWorkspace(name) {
  return String(name || "") === MINIMIZED_WORKSPACE
}

// A terminal app's window carries the app id its launcher gave the terminal,
// which no desktop entry names as its class. The entry that passes that app id
// claims it, and so does a terminal entry for the command Omarchy's TUI
// launcher named it after (org.omarchy.nvim for nvim). Entries are
// { id, execString, command, runInTerminal }.
function claimingEntryId(appId, entries) {
  var id = String(appId || "")
  if (!id) return ""
  var list = entries || []
  var flag = "--app-id=" + id
  for (var i = 0; i < list.length; i++) {
    var words = String(list[i].execString || "").split(/\s+/)
    if (words.indexOf(flag) >= 0) return list[i].id
  }
  if (id.indexOf("org.omarchy.") !== 0) return ""
  var command = id.slice("org.omarchy.".length)
  for (var j = 0; j < list.length; j++) {
    var program = String((list[j].command || [])[0] || "")
    if (list[j].runInTerminal && program.slice(program.lastIndexOf("/") + 1) === command) return list[j].id
  }
  return ""
}

// A web app's window is named after the address it opened at, and its launcher
// names only the window the app starts at. One opened further into the app,
// such as HEY's compose window from an email link or a Zoom meeting, is no
// entry's class, so the entry whose own window is on the same host claims it.
// Entries are { id, startupClass }.
function webAppEntryId(appId, entries) {
  var id = String(appId || "")
  var end = id.indexOf("__")
  if (id.indexOf("chrome-") !== 0 || end <= "chrome-".length) return ""
  var host = id.slice(0, end + 2)
  var list = entries || []
  for (var i = 0; i < list.length; i++) {
    if (String(list[i].startupClass || "").indexOf(host) === 0) return list[i].id
  }
  return ""
}

// Icon names to try for a dock slot in order, matching the titlebars plugin:
// the claiming entry's icon if it has one, else the window's app id, and for
// unclaimed Omarchy windows (org.omarchy.<name> or Omarchy) the suffix and
// then Omarchy's own icon.
function iconCandidates(entryIcon, key) {
  var icon = String(entryIcon || "").trim()
  if (icon) return [icon]
  var id = String(key || "").trim()
  if (!id) return []
  var names = [id]
  if (id.indexOf("org.omarchy.") === 0) {
    var suffix = id.slice("org.omarchy.".length)
    if (suffix && suffix !== "omarchy") names.push(suffix)
    names.push("omarchy")
  } else if (id.toLowerCase() === "omarchy" && id !== "omarchy") {
    names.push("omarchy")
  }
  return names
}

// The launcher's Terminal and Browser open the default terminal and browser,
// whose windows carry that app's own id. A pinned Terminal or Browser claims
// the windows of any app in its category, unless that app is pinned itself.
var STAND_INS = [
  { id: "omarchy-terminal", category: "TerminalEmulator" },
  { id: "omarchy-browser", category: "WebBrowser" }
]

function standInKey(key, categories, pinned) {
  var pins = pinned || []
  if (pins.indexOf(key) >= 0) return key
  for (var i = 0; i < STAND_INS.length; i++) {
    var standIn = STAND_INS[i]
    if (key !== standIn.id && pins.indexOf(standIn.id) >= 0 && (categories || []).indexOf(standIn.category) >= 0)
      return standIn.id
  }
  return key
}

// Pinned apps come first, in pin order, whether or not they run. Running apps
// that are not pinned follow in the order their first window appeared. Each
// window is { key, hasEntry, workspaceId, ... } where key is the desktop id of
// the entry that claims it.
function buildItems(pinned, windows) {
  var items = []
  var byKey = {}

  function itemFor(key, isPinned) {
    if (!byKey[key]) {
      byKey[key] = { key: key, pinned: isPinned, windows: [] }
      items.push(byKey[key])
    }
    return byKey[key]
  }

  for (var i = 0; i < (pinned || []).length; i++) {
    if (pinned[i]) itemFor(pinned[i], true)
  }

  for (var j = 0; j < (windows || []).length; j++) {
    var window = windows[j]
    if (isDockWindow(window)) itemFor(window.key, false).windows.push(window)
  }

  return items
}

// Puts the items in the dock's own order, which the dock keeps for the
// session: an app keeps its slot while it stays in the dock, and an app that
// joins goes at the end. Items the order does not know yet follow in the order
// buildItems gave them.
function orderItems(items, order) {
  var byKey = {}
  for (var i = 0; i < (items || []).length; i++) byKey[items[i].key] = items[i]
  var result = []
  var placed = {}
  for (var j = 0; j < (order || []).length; j++) {
    var key = order[j]
    if (byKey[key] && !placed[key]) {
      result.push(byKey[key])
      placed[key] = true
    }
  }
  for (var k = 0; k < (items || []).length; k++) {
    if (!placed[items[k].key]) result.push(items[k])
  }
  return result
}

// Whether the session order still shows the pins in the order they are saved
// in. Pins set from outside the dock, such as a reset to the defaults, can
// disagree with it.
function orderKeepsPins(order, pins) {
  var items = (pins || []).map(function(key) { return { key: key } })
  var shown = orderItems(items, order)
  for (var i = 0; i < shown.length; i++) {
    if (shown[i].key !== pins[i]) return false
  }
  return true
}

// The order with key moved to index, counted once key has left its old slot.
function orderWithKeyAt(order, key, index) {
  var keys = (order || []).filter(function(other) { return other !== key })
  keys.splice(Math.max(0, Math.min(keys.length, index)), 0, key)
  return keys
}

// A full slot, or a smaller one when that many don't fit the room.
function slotSize(full, room, slots) {
  return room > 0 ? Math.max(1, Math.min(full, Math.floor(room / slots))) : full
}

// Where a dragged icon lands: its own slot moved by however many slots the
// pointer has travelled, kept within the dock.
function dropIndex(fromIndex, offset, slotSize, count) {
  if (count <= 0 || !(slotSize > 0)) return fromIndex
  var target = fromIndex + Math.round(offset / slotSize)
  return Math.max(0, Math.min(count - 1, target))
}

// The pins to save for the dock's order: the pinned apps in that order, then
// pins the dock is not showing, because their app is not installed, as they
// were. pinned holds the pinned desktop ids as keys.
function pinsInOrder(order, pinned, allPinned) {
  var result = (order || []).filter(function(key) { return pinned[key] === true })
  for (var i = 0; i < (allPinned || []).length; i++) {
    if (result.indexOf(allPinned[i]) === -1 && (order || []).indexOf(allPinned[i]) === -1) result.push(allPinned[i])
  }
  return result
}

// The window a click on an app brings forward. Windows on the workspace in
// front of the user come first, then minimized ones, which come back to it,
// and only then those on other workspaces. Clicking again while one of them
// is focused moves on to the next in that order. Windows are
// { workspaceId, minimized, activated }.
function pickWindow(windows, workspaceId) {
  var list = windows || []
  if (list.length === 0) return -1

  function rank(window) {
    if (window.minimized) return 1
    return window.workspaceId === workspaceId ? 0 : 2
  }

  var order = list.map(function(window, index) { return index })
  order.sort(function(a, b) { return rank(list[a]) - rank(list[b]) || a - b })

  for (var i = 0; i < order.length; i++) {
    if (list[order[i]].activated) return order[(i + 1) % order.length]
  }
  return order[0]
}


// The window a click on the app brings forward, or -1 to launch it instead.
// The mode is the app's X-Omarchy-Dock-Click: "new" launches, since each
// window is wanted fresh, and "workspace" brings back a window only from the
// workspace in front of the user, since one elsewhere was opened for other
// work. Either way a minimized window comes back first, since the dock is
// the only way back to it. Any other mode picks among all the app's windows.
function pickClickWindow(mode, windows, workspaceId) {
  var list = windows || []
  if (mode !== "new" && mode !== "workspace") return pickWindow(list, workspaceId)

  var candidates = []
  for (var i = 0; i < list.length; i++) {
    if (list[i].minimized || (mode === "workspace" && list[i].workspaceId === workspaceId)) candidates.push(i)
  }
  var picked = pickWindow(candidates.map(function(index) { return list[index] }), workspaceId)
  return picked < 0 ? -1 : candidates[picked]
}

function formatPlaceholders(template, first, second) {
  return String(template || "").replace(/%[12]/g, function(token) {
    if (token === "%1") return first
    if (token === "%2" && second !== undefined) return second
    return token
  })
}

// Human-readable workspace label for a window in the dock hover picker.
// tr and formatNumber are optional callbacks from the QML side (I18n.t and
// I18n.formatNumber); without them English text and plain digits stand.
function workspaceLabel(workspaceId, workspaceName, tr, formatNumber) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var number = typeof formatNumber === "function" ? formatNumber : function(value) { return String(value) }
  var id = Number(workspaceId)
  var rawName = String(workspaceName || "").trim()

  if (isFinite(id) && id >= 1) {
    var idText = String(id)
    var named = rawName
    if (named === idText) {
      named = ""
    } else if (named.indexOf(idText + ":") === 0 || named.indexOf(idText + " ") === 0) {
      named = named.slice(idText.length + 1).trim()
    }
    if (named.length > 0)
      return formatPlaceholders(t("dock.workspaceNamed", "Workspace %1 · %2"), number(id), named)
    return formatPlaceholders(t("dock.workspace", "Workspace %1"), number(id))
  }

  return rawName
}

// Strips a redundant trailing app name suffix (e.g. " - Browser" or " | App")
// from a window title so rows do not repeat the header.
function cleanWindowTitle(title, appName) {
  var text = String(title || "").trim()
  if (!text) return ""
  var app = String(appName || "").trim()
  if (app) {
    var lowerText = text.toLowerCase()
    var lowerApp = app.toLowerCase()
    var separators = [" - ", " — ", " – ", " | "]
    for (var i = 0; i < separators.length; i++) {
      var suffix = separators[i] + lowerApp
      if (lowerText.length >= suffix.length && lowerText.slice(-suffix.length) === suffix) {
        text = text.slice(0, text.length - suffix.length).trim()
        lowerText = text.toLowerCase()
        break
      }
    }
    if (lowerText === lowerApp) return ""
  }
  return text
}

function isWindowFocused(window) {
  if (!window) return false
  if (window.focused === true || window.activated === true) return true
  return !!(window.toplevel && window.toplevel.activated === true)
}

function windowTitleOf(window) {
  if (!window) return ""
  if (typeof window.title === "string") return window.title
  if (window.toplevel && typeof window.toplevel.title === "string") return window.toplevel.title
  return ""
}

// Summarizes an app's open windows for the dock hover window picker, ordered
// with the focused window on the active workspace first, then other windows
// here, then minimized windows, then other workspaces ascending by id.
function hoverSummary(appName, windows, activeWorkspaceId, options) {
  var opts = options && typeof options === "object" ? options : {}
  var maxRows = typeof opts.maxRows === "number" && isFinite(opts.maxRows) && opts.maxRows >= 0
    ? Math.floor(opts.maxRows) : 6
  var t = typeof opts.tr === "function" ? opts.tr : function(key, english) { return english }
  var formatNumber = opts.formatNumber
  var name = String(appName || "").trim()
  var list = Array.isArray(windows) ? windows : []

  function rank(window) {
    if (window.minimized === true) return 2
    if (window.workspaceId === activeWorkspaceId) return isWindowFocused(window) ? 0 : 1
    return 3
  }

  var indexed = list.map(function(window, index) {
    return { window: window || {}, index: index }
  })
  indexed.sort(function(a, b) {
    var order = rank(a.window) - rank(b.window)
    if (order !== 0) return order
    var wsA = typeof a.window.workspaceId === "number" && isFinite(a.window.workspaceId)
      ? a.window.workspaceId : Number.MAX_SAFE_INTEGER
    var wsB = typeof b.window.workspaceId === "number" && isFinite(b.window.workspaceId)
      ? b.window.workspaceId : Number.MAX_SAFE_INTEGER
    if (wsA !== wsB) return wsA - wsB
    return a.index - b.index
  })

  var visibleCount = Math.min(indexed.length, maxRows)
  var rows = []
  for (var i = 0; i < visibleCount; i++) {
    var w = indexed[i].window
    var minimized = w.minimized === true
    var here = !minimized && w.workspaceId === activeWorkspaceId
    var focused = !minimized && isWindowFocused(w)
    var wsId = typeof w.workspaceId === "number" && isFinite(w.workspaceId) ? w.workspaceId : -1
    var wsName = String(w.workspaceName || "")
    rows.push({
      address: String(w.address || ""),
      workspaceId: wsId,
      workspaceName: wsName,
      workspace: minimized
        ? t("dock.minimized", "Minimized")
        : workspaceLabel(wsId, wsName, t, formatNumber),
      title: cleanWindowTitle(windowTitleOf(w), name),
      here: here,
      minimized: minimized,
      focused: focused
    })
  }

  return {
    name: name,
    total: indexed.length,
    rows: rows,
    overflow: Math.max(0, indexed.length - rows.length)
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizePosition: normalizePosition,
    normalizeVisibility: normalizeVisibility,
    isVertical: isVertical,
    nearestEdge: nearestEdge,
    normalizeId: normalizeId,
    pinnedIds: pinnedIds,
    isDockWindow: isDockWindow,
    isMinimizedWorkspace: isMinimizedWorkspace,
    claimingEntryId: claimingEntryId,
    webAppEntryId: webAppEntryId,
    iconCandidates: iconCandidates,
    standInKey: standInKey,
    buildItems: buildItems,
    orderItems: orderItems,
    orderKeepsPins: orderKeepsPins,
    orderWithKeyAt: orderWithKeyAt,
    slotSize: slotSize,
    dropIndex: dropIndex,
    pinsInOrder: pinsInOrder,
    pickWindow: pickWindow,
    pickClickWindow: pickClickWindow,
    workspaceLabel: workspaceLabel,
    cleanWindowTitle: cleanWindowTitle,
    hoverSummary: hoverSummary
  }
}
