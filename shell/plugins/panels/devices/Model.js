.pragma library

function parseJson(text) {
  if (!text) return null
  var s = String(text).trim()
  if (s === "") return null
  try {
    return JSON.parse(s)
  } catch (e) {
    return null
  }
}

function deviceIcon(kind) {
  switch (String(kind || "")) {
    case "keyboard": return "󰌌"
    case "mouse": return "󰍽"
    case "headphones": return "󰋋"
    case "earbuds": return "󰥰"
    case "speaker": return "󰓃"
    case "gamepad": return "󰊗"
    case "phone": return "󰏲"
    default: return "󰂯"
  }
}

function batteryIcon(percent, status) {
  if (String(status || "") === "charging") return "󰂄"
  if (percent === null || percent === undefined) return ""
  var p = Number(percent)
  if (isNaN(p)) return ""
  if (p >= 95) return "󰁹"
  if (p >= 85) return "󰂂"
  if (p >= 75) return "󰂁"
  if (p >= 65) return "󰂀"
  if (p >= 55) return "󰁿"
  if (p >= 45) return "󰁾"
  if (p >= 35) return "󰁽"
  if (p >= 25) return "󰁼"
  if (p >= 15) return "󰁻"
  return "󰁺"
}

// Overview groups as id lists, so the Repeaters rebuild only when membership
// changes and never when a device's battery or controls merely update.
function groupDevices(devices) {
  var active = []
  var offline = []
  if (!devices || !devices.length) return { active: active, offline: offline }
  for (var i = 0; i < devices.length; i++) {
    var d = devices[i]
    if (!d) continue
    if (d.state === "connected" || d.state === "asleep") active.push(d.id)
    else offline.push(d.id)
  }
  return { active: active, offline: offline }
}

// Control rows are laid out from stubs ({id, type}); each row reads its live
// control by id, so a value update never rebuilds a row.
function sectionStructure(controls) {
  var sections = []
  var byName = {}
  if (!controls || !controls.length) return sections
  for (var i = 0; i < controls.length; i++) {
    var c = controls[i]
    if (!c) continue
    var name = String(c.section || "")
    if (!byName[name]) {
      byName[name] = { title: name, items: [] }
      sections.push(byName[name])
    }
    byName[name].items.push({ id: String(c.id), type: String(c.type || "info") })
  }
  return sections
}

function structureSignature(sections) {
  return JSON.stringify(sections || [])
}

function findControl(device, id) {
  if (!device || !device.controls || !id) return null
  for (var i = 0; i < device.controls.length; i++) {
    if (device.controls[i] && device.controls[i].id === id) return device.controls[i]
  }
  return null
}

// Control ids the keyboard cursor can land on, in display order.
function cursorControlIds(device) {
  var ids = []
  var sections = sectionStructure(device ? device.controls : [])
  for (var s = 0; s < sections.length; s++) {
    for (var i = 0; i < sections[s].items.length; i++) {
      var stub = sections[s].items[i]
      if (stub.type === "info") continue
      if (stub.type === "notice") {
        var c = findControl(device, stub.id)
        if (!c || !isCommandNotice(c)) continue
      }
      ids.push(stub.id)
    }
  }
  return ids
}

function isCommandNotice(ctrl) {
  var d = ctrl && ctrl.description ? String(ctrl.description) : ""
  return d.indexOf("sudo ") === 0 || d.indexOf("yay ") === 0
}

function optionValue(o) {
  return (o && typeof o === "object") ? o.value : o
}

function optionLabel(o) {
  return (o && typeof o === "object") ? String(o.label) : String(o)
}

function optionIndex(options, value) {
  if (!options) return -1
  for (var i = 0; i < options.length; i++) {
    if (String(optionValue(options[i])) === String(value)) return i
  }
  return -1
}

function findDeviceById(devices, id) {
  if (!devices || !id) return null
  for (var i = 0; i < devices.length; i++) {
    if (devices[i] && devices[i].id === id) return devices[i]
  }
  return null
}

function summaryText(summary, tr) {
  if (!summary) return tr("devices.noDevices")
  var conn = Number(summary.connected || 0)
  var paired = Number(summary.paired || 0)
  var parts = []
  parts.push(tr("devices.activeCount").replace("%1", conn))
  if (paired > conn) parts.push(tr("devices.totalCount").replace("%1", paired))
  if (summary.lowBatteryCount > 0) parts.push(tr("devices.lowCount").replace("%1", summary.lowBatteryCount))
  return parts.join(" · ")
}

function barTooltip(summary, devices, tr) {
  if (!devices || devices.length === 0) return tr("devices.title")
  var lines = []
  for (var i = 0; i < devices.length; i++) {
    var d = devices[i]
    if (!d || d.state === "offline") continue
    var label = d.shortName || d.name
    if (d.battery && d.battery.percent !== null && d.battery.percent !== undefined) {
      label += " · " + d.battery.percent + "%"
    } else if (d.state === "asleep") {
      label += " · " + tr("devices.asleep")
    }
    lines.push(label)
  }
  if (lines.length === 0) return tr("devices.title") + " · " + tr("devices.pairedCount").replace("%1", devices.length)
  return lines.join("\n")
}
