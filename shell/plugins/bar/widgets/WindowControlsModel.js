.pragma library

var DEFAULT_RIGHT_ORDER = ["minimize", "maximize", "close"]
var DEFAULT_LEFT_ORDER = ["close", "minimize", "maximize"]
var VALID_BUTTONS = { close: true, maximize: true, minimize: true }

function normalizeAddress(raw) {
  var value = String(raw || "").trim()
  if (!value) return ""
  var hex = value.replace(/^0x/i, "")
  return /^[0-9a-f]+$/i.test(hex) ? "0x" + hex : ""
}

function buttonOrder(fixedEdge, customOrder) {
  if (Array.isArray(customOrder) && customOrder.length > 0) {
    var out = []
    for (var i = 0; i < customOrder.length; i++) {
      var name = String(customOrder[i] || "").toLowerCase()
      if (VALID_BUTTONS[name] && out.indexOf(name) === -1) out.push(name)
    }
    if (out.length > 0) return out
  }
  return fixedEdge === "start" ? DEFAULT_LEFT_ORDER.slice() : DEFAULT_RIGHT_ORDER.slice()
}

function activeWindowForMonitor(toplevels, monitor, floatingOnly) {
  if (!toplevels || !toplevels.length) return null
  var onlyFloating = floatingOnly !== false

  for (var i = 0; i < toplevels.length; i++) {
    var item = toplevels[i]
    if (!item) continue
    var wayland = item.wayland
    if (!wayland || !wayland.activated) continue

    var itemMonitor = item.monitor || (item.workspace ? item.workspace.monitor : null)
    if (monitor) {
      if (!itemMonitor) continue
      if (itemMonitor !== monitor) {
        var mName = monitor.name || ""
        var iName = itemMonitor.name || ""
        if (!mName || !iName || mName !== iName) continue
      }
    }

    var ipc = item.lastIpcObject || {}
    var floating = ipc.floating === true
    if (onlyFloating && !floating) return null

    var address = normalizeAddress(item.address || ipc.address)
    if (!address) return null

    var fullscreen = Number(ipc.fullscreen || 0)
    return {
      address: address,
      title: String(wayland.title || wayland.appId || ""),
      floating: floating,
      maximized: fullscreen === 1,
      fullscreen: fullscreen === 2
    }
  }
  return null
}

function windowTarget(address) {
  var normalized = normalizeAddress(address)
  return normalized ? 'window = "address:' + normalized + '"' : ""
}

function closeDispatch(address) {
  var target = windowTarget(address)
  return target ? "hl.dsp.window.close({ " + target + " })" : ""
}

function maximizeDispatch(address) {
  var target = windowTarget(address)
  return target ? 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle", ' + target + " })" : ""
}

var titlebarsSuppressed = false

function titlebarsSyncDispatch(shouldHide, wasSuppressed) {
  if (shouldHide) {
    return "function() if hl.plugin and hl.plugin.hyprbars then " +
      "if _G._omarchy_wc_prev_hyprbars == nil then " +
      "_G._omarchy_wc_prev_hyprbars = hl.get_config('plugin.hyprbars.enabled') ~= false " +
      "end " +
      "hl.config({ plugin = { hyprbars = { enabled = false } } }) " +
      "end end"
  }
  if (!wasSuppressed) return ""
  return "function() if hl.plugin and hl.plugin.hyprbars and _G._omarchy_wc_prev_hyprbars ~= nil then " +
    "local prev = _G._omarchy_wc_prev_hyprbars " +
    "_G._omarchy_wc_prev_hyprbars = nil " +
    "hl.config({ plugin = { hyprbars = { enabled = prev } } }) " +
    "end end"
}

function widgetCanHideTitlebars(widget) {
  if (!widget) return false
  if (widget.canHideTitlebars !== undefined) return widget.canHideTitlebars === true
  if (widget.hideTitlebars !== true) return false
  if (widget.vertical === true) return false
  if (widget.bar && widget.bar.barHidden === true) return false
  return true
}

function anyWidgetHidesTitlebars(widgets, excluding) {
  if (!widgets || !widgets.length) return false
  for (var i = 0; i < widgets.length; i++) {
    var widget = widgets[i]
    if (!widget || widget === excluding) continue
    if (widgetCanHideTitlebars(widget)) return true
  }
  return false
}
