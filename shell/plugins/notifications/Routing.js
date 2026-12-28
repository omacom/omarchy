// Pure window-routing and fullscreen-detection helpers for the notification
// service. No QML dependencies, so Node tests can load this module directly.

.pragma library

var browserClasses = /^(chrome|chromium|firefox|zen|brave|edge|vivaldi|helium)/

// Every Chrome window title ends "- Google Chrome"; left on, a google.com
// notification would match every Chrome window.
var browserSuffix =
  /\s*[-–—|]\s*(google chrome|chromium|mozilla firefox|firefox|zen browser|brave origin|brave|microsoft edge|vivaldi|helium)\s*$/

// Labels that name nobody: common subdomains and public suffixes.
var genericLabels = {
  www: 1, app: 1, web: 1, my: 1, m: 1,
  mail: 1, com: 1, org: 1, net: 1,
  io: 1, co: 1, dev: 1, ai: 1, so: 1,
  site: 1, uk: 1
}

// Whole words only: "slack" must not match "slackline".
function wordIn(text, word) {
  var at = text.indexOf(word)
  while (at >= 0) {
    var before = at === 0 ? "" : text.charAt(at - 1)
    var after = text.charAt(at + word.length)
    if (!/[a-z0-9]/.test(before) && !/[a-z0-9]/.test(after)) return true
    at = text.indexOf(word, at + 1)
  }
  return false
}

// Normalise Hyprland.toplevels.values into plain window records.
function openWindows(toplevelValues) {
  var list = toplevelValues || []
  var out = []
  for (var i = 0; i < list.length; i++) {
    var ipc = list[i].lastIpcObject
    var wmClass = String((ipc && ipc["class"]) || "")
    if (wmClass) {
      out.push({
        wmClass: wmClass,
        title: String((ipc && ipc.title) || ""),
        address: String((ipc && ipc.address) || ""),
        pid: Number((ipc && ipc.pid) || 0),
        // 0 is the window you are in, 1 the one before it.
        focusOrder: Number(ipc && ipc.focusHistoryID !== undefined
                           ? ipc.focusHistoryID : 9999)
      })
    }
  }
  return out
}

// What to look for in a title, most telling first: "app.slack.com" gives
// ["slack"], "news.ycombinator.com" gives ["news", "ycombinator"].
function brandsOf(host) {
  var labels = String(host || "").toLowerCase().split(".")
  var out = []
  for (var i = 0; i < labels.length; i++) {
    if (labels[i].length >= 4 && !genericLabels[labels[i]]) {
      out.push(labels[i])
      break
    }
  }
  var registered = labels.length >= 2 ? labels[labels.length - 2] : ""
  if (registered.length >= 4 && !genericLabels[registered] && out.indexOf(registered) < 0)
    out.push(registered)
  return out
}

// The sender process's own window: the one identity that is never a guess.
function windowForPid(windows, pid) {
  var want = Number(pid || 0)
  if (!want) return null
  var list = windows || []
  for (var i = 0; i < list.length; i++)
    if (list[i].pid === want) return list[i]
  return null
}

// Of several windows that all match, the one you were in most recently.
function mostRecent(candidates) {
  if (!candidates || !candidates.length) return null
  var best = candidates[0]
  for (var i = 1; i < candidates.length; i++)
    if (candidates[i].focusOrder < best.focusOrder) best = candidates[i]
  return best
}

// Every window showing the source, by the most telling match there is.
function windowsForSource(windows, source) {
  var name = String(source || "").toLowerCase()
  if (!name) return []
  var list = windows || []
  var i
  var found = []

  if (name.indexOf(".") > 0) {
    for (i = 0; i < list.length; i++)
      if (list[i].wmClass.toLowerCase().indexOf(name) >= 0) found.push(list[i])
    if (found.length) return found

    // A browser tab, then. Browsers only: "slack" in an editor's title is a filename.
    var brands = brandsOf(name)
    for (var b = 0; b < brands.length; b++) {
      found = []
      for (i = 0; i < list.length; i++) {
        if (!browserClasses.test(list[i].wmClass.toLowerCase())) continue
        var title = list[i].title.toLowerCase().replace(browserSuffix, "")
        if (wordIn(title, brands[b])) found.push(list[i])
      }
      if (found.length) return found
    }
    return []
  }

  // Not a host (an app name, say "Signal"): match whole web-app host
  // labels and native classes, never shorter than four characters.
  var slug = name.replace(/[^a-z0-9]+/g, "")
  if (slug.length < 4) return []
  // Several words also match a class ending in them: "Telegram Desktop" is
  // org.telegram.desktop, "Brave Browser" brave-browser.
  var words = name.split(/[^a-z0-9]+/).filter(function(w) { return w })
  var tail = words.length > 1 ? "." + words.join(".") : ""
  found = []
  for (i = 0; i < list.length; i++) {
    var lower = list[i].wmClass.toLowerCase()
    if (lower === slug) { found.push(list[i]); continue }
    var dotted = "." + lower.replace(/[^a-z0-9]+/g, ".")
    if (tail && dotted.slice(-tail.length) === tail) { found.push(list[i]); continue }
    if (lower.indexOf("chrome-") !== 0) continue
    var labels = lower.substring(7).split("__")[0].split(".")
    for (var l = 0; l < labels.length; l++)
      if (labels[l] === slug) { found.push(list[i]); break }
  }
  return found
}

function windowForSource(windows, source) {
  return mostRecent(windowsForSource(windows, source))
}

// Match an urgent window address back to the sender that just answered an action.
function urgentTarget(windows, raiseFor, address) {
  if (!raiseFor) return null
  var list = windows || []
  var want = "0x" + address
  var pid = raiseFor.pid
  var own = pid ? list.filter(function(w) { return w.pid === pid }) : []
  if (!own.length) {
    own = windowsForSource(list, raiseFor.source).concat(windowsForSource(list, raiseFor.app))
    if (raiseFor.desktopEntry)
      own = own.concat(list.filter(function(w) { return w.wmClass === raiseFor.desktopEntry }))
  }
  for (var i = 0; i < own.length; i++) {
    if (own[i].address === want) return own[i]
  }
  return null
}

// By address, because a class is not an identity.
function focusCommand(win) {
  if (!win) return ""
  var addr = String(win.address || "")
  if (!/^0x[0-9a-f]+$/i.test(addr)) return ""
  return 'hl.dsp.focus({window = hl.get_window("address:' + addr + '")})'
}

// True when a real fullscreen window (mode bit 2, not maximized) is visible on
// the named display, respecting an active special workspace covering it.
function fullscreenOn(screens, toplevelValues, monitorFor, name) {
  if (!name) return false
  var screenList = screens || []
  var screen = null
  for (var s = 0; s < screenList.length; s++)
    if (String(screenList[s].name) === name) screen = screenList[s]
  var monitor = screen && monitorFor ? monitorFor(screen) : null
  if (!monitor) return false
  // A special workspace covers the active workspace beneath it, so check
  // only the visible workspace's windows (mirroring BarModel.fullscreenOn).
  var special = monitor.lastIpcObject ? monitor.lastIpcObject.specialWorkspace : null
  var specialName = special && special.name ? String(special.name) : ""
  if (specialName) {
    var all = toplevelValues || []
    for (var t = 0; t < all.length; t++) {
      var toplevel = all[t]
      if (!toplevel || !toplevel.workspace || toplevel.workspace.name !== specialName) continue
      var topIpc = toplevel.lastIpcObject || {}
      if ((Number(topIpc.fullscreen) & 2) !== 0) return true
    }
    return false
  }
  var workspace = monitor.activeWorkspace
  if (!workspace || !workspace.hasFullscreen) return false
  var windows = workspace.toplevels ? workspace.toplevels.values : []
  for (var i = 0; i < windows.length; i++) {
    var ipc = windows[i].lastIpcObject || {}
    // A workspace also reports maximized windows as fullscreen. Only a real
    // fullscreen (mode bit 2) can be scanned out.
    if ((Number(ipc.fullscreen) & 2) !== 0) return true
  }
  return false
}
