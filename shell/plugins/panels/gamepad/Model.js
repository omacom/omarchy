function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function normalizeBattery(value) {
  if (value === null || value === undefined || value === "") return null
  var num = Number(value)
  if (!isFinite(num)) return null
  return Math.max(0, Math.min(100, Math.round(num)))
}

function parseDaemonState(raw, tr) {
  var t = translator(tr)
  var text = String(raw || "").trim()
  if (!text) return []
  var parsed
  try {
    parsed = JSON.parse(text)
  } catch (e) {
    return []
  }
  if (!parsed || !Array.isArray(parsed.controllers)) return []

  var result = []
  for (var i = 0; i < parsed.controllers.length; i++) {
    var item = parsed.controllers[i]
    if (!item || typeof item !== "object") continue
    var name = String(item.name || "").trim()
    if (!name) name = t("gamepad.defaultName", "Controller")
    var transport = String(item.transport || "other").toLowerCase()
    if (transport !== "usb" && transport !== "bluetooth") transport = "other"
    result.push({
      id: String(item.id || ("ctrl-" + i)),
      name: name,
      transport: transport,
      battery: normalizeBattery(item.battery),
      batteryStatus: String(item.batteryStatus || "")
    })
  }
  return result
}

function upowerGamingControllers(devices, gamingInputType, chargingState, tr) {
  var t = translator(tr)
  if (!devices || !devices.length) return []
  var result = []
  for (var i = 0; i < devices.length; i++) {
    var d = devices[i]
    if (!d || d.type !== gamingInputType || !d.isPresent) continue
    var pct = d.percentage
    // UPower reports percentage in 0..1 in Quickshell; tolerate 0..100 too.
    var battery = null
    if (pct !== null && pct !== undefined && isFinite(Number(pct))) {
      var n = Number(pct)
      battery = normalizeBattery(n <= 1 ? n * 100 : n)
    }
    var name = String(d.model || d.nativePath || "").trim()
    if (!name) name = t("gamepad.defaultName", "Controller")
    var charging = d.state === chargingState
    result.push({
      id: "upower:" + String(d.nativePath || i),
      name: name,
      transport: "other",
      battery: battery,
      batteryStatus: charging ? "Charging" : "Discharging"
    })
  }
  return result
}

function mergeControllers(daemonList, upowerList) {
  var merged = []
  var daemonCounts = {}
  var daemonByName = {}
  var upowerCounts = {}
  var daemon = Array.isArray(daemonList) ? daemonList : []
  var upower = Array.isArray(upowerList) ? upowerList : []

  for (var i = 0; i < daemon.length; i++) {
    var c = daemon[i]
    var copy = {
      id: c.id,
      name: c.name,
      transport: c.transport,
      battery: c.battery,
      batteryStatus: c.batteryStatus
    }
    var dKey = copy.name.toLowerCase()
    merged.push(copy)
    daemonCounts[dKey] = (daemonCounts[dKey] || 0) + 1
    daemonByName[dKey] = copy
  }

  for (var k = 0; k < upower.length; k++) {
    var uKey = String(upower[k].name || "").toLowerCase()
    upowerCounts[uKey] = (upowerCounts[uKey] || 0) + 1
  }

  for (var j = 0; j < upower.length; j++) {
    var u = upower[j]
    var key = String(u.name || "").toLowerCase()
    if (daemon.length === 0) {
      // Fall back to UPower GamingInput devices when omarchy-gamepadd is not running.
      merged.push({
        id: u.id,
        name: u.name,
        transport: u.transport,
        battery: u.battery,
        batteryStatus: u.batteryStatus
      })
    } else if (daemonCounts[key] === 1 && upowerCounts[key] === 1) {
      // Only merge UPower battery by name when the name is unambiguous on both
      // sides so two identical-model controllers never swap battery readings.
      var existing = daemonByName[key]
      if (existing && existing.battery === null && u.battery !== null) {
        existing.battery = u.battery
        existing.batteryStatus = u.batteryStatus
      }
    }
  }
  return merged
}

function hasLowBattery(controllers, threshold) {
  var limit = threshold === undefined ? 15 : threshold
  var list = Array.isArray(controllers) ? controllers : []
  for (var i = 0; i < list.length; i++) {
    var c = list[i]
    if (!c || c.battery === null || c.battery === undefined) continue
    if (String(c.batteryStatus || "").toLowerCase() === "charging") continue
    if (c.battery <= limit) return true
  }
  return false
}

if (typeof module !== "undefined") {
  module.exports = {
    normalizeBattery: normalizeBattery,
    parseDaemonState: parseDaemonState,
    upowerGamingControllers: upowerGamingControllers,
    mergeControllers: mergeControllers,
    hasLowBattery: hasLowBattery
  }
}
