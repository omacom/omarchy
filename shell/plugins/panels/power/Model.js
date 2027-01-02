function clampIndex(index, length) {
  if (length <= 0) return 0
  return Math.max(0, Math.min(length - 1, index))
}

function selectProfileIndex(index, delta, profiles) {
  var values = Array.isArray(profiles) ? profiles : []
  if (values.length === 0) return 0
  return clampIndex(index + delta, values.length)
}

function parseKeyValue(raw) {
  var next = {}
  var lines = String(raw || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var idx = lines[i].indexOf("\t")
    if (idx <= 0) continue
    next[lines[i].substring(0, idx)] = lines[i].substring(idx + 1).trim()
  }
  return next
}

function parseProfiles(raw, previousIndex) {
  var lines = String(raw || "").split("\n")
  var list = []
  var active = ""
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (!line) continue
    var parts = line.split("\t")
    list.push(parts[0])
    if (parts[1] === "1") active = parts[0]
  }
  return {
    profiles: list,
    activeProfile: active,
    profileIndex: clampIndex(previousIndex || 0, list.length)
  }
}

function profileIcon(name) {
  if (name === "power-saver") return "󰌪"
  if (name === "balanced") return "󰊚"
  if (name === "performance") return "󰓅"
  return "󰂄"
}

function batteryFraction(device) {
  return device && device.isPresent ? Math.max(0, Math.min(1, device.percentage)) : 0
}

// rateFresh is false while the charge rate still dates from before external
// power arrived. A battery that reports its rate every half minute reads
// "charging at 0 W" until then, which is not a threshold holding it.
function chargeThresholdActive(device, onBattery, states, rateFresh, limitState) {
  var d = device || {}
  var s = states || {}
  if (!(d && d.isPresent && !onBattery)) return false

  var fraction = batteryFraction(d)
  if (d.state === s.Discharging) return false
  if (d.state === s.PendingCharge) return true
  if (d.state === s.FullyCharged && fraction < 0.99) return true
  if (d.state !== s.Charging || fraction >= 0.99) return false
  if (rateFresh === false) return false
  if (limitState === "off" || limitState === "once") return false

  return Number(d.changeRate || 0) <= 0.2 || Number(d.timeToFull || 0) >= 8 * 60 * 60
}

// rateFresh and limitState feed the display device's own limit check. A
// caller that has settled the limit another way, as the panel does from the
// packs on a machine with several, passes it as threshold and that answer
// stands.
function batteryIcon(device, onBattery, states, rateFresh, limitState, threshold) {
  var d = device || {}
  if (!d.isPresent) return ""

  var chargingIcons = ["󰢜", "󰂆", "󰂇", "󰂈", "󰢝", "󰂉", "󰢞", "󰂊", "󰂋", "󰂅"]
  var defaultIcons = ["󰁺", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"]
  var index = Math.max(0, Math.min(9, Math.floor(d.percentage * 10)))
  if (threshold === undefined) threshold = chargeThresholdActive(d, onBattery, states, rateFresh, limitState)

  if (threshold) return defaultIcons[index]
  if (d.state === states.FullyCharged) return "󰂅"
  if (!onBattery) return chargingIcons[index]
  return defaultIcons[index]
}

function modeLabel(device, onBattery, states, tr, rateFresh, limitState, threshold) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var d = device || {}
  if (!d.isPresent) return ""

  var percentage = d.isPresent ? d.percentage : 0
  if (threshold === undefined) threshold = chargeThresholdActive(d, onBattery, states, rateFresh, limitState)
  if (threshold) return t("power.threshold", "Threshold")
  if (onBattery) return t("power.onBattery", "On battery")
  if (!onBattery && percentage >= 1) return t("power.fullyCharged", "Fully charged")
  return t("power.charging", "Charging")
}

// omarchy-battery-status --shell answers in plain digits with the unit
// attached ("13.1W", "75-80%"); the panel writes each number in the
// language's digits and decimal separator, keeping its decimals and unit.
function localizeReading(raw, fmt) {
  var f = typeof fmt === "function" ? fmt : function(v, d) { return d === undefined ? String(v) : Number(v).toFixed(d) }
  return String(raw === undefined || raw === null ? "" : raw).replace(/\d+(?:\.\d+)?/g, function(number) {
    var dot = number.indexOf(".")
    return f(Number(number), dot < 0 ? undefined : number.length - dot - 1)
  })
}

function profileLabel(name, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var value = String(name || "")
  if (value === "power-saver") return t("power.profilePowerSaver", "Power-saver")
  if (value === "balanced") return t("power.profileBalanced", "Balanced")
  if (value === "performance") return t("power.profilePerformance", "Performance")
  return value.charAt(0).toUpperCase() + value.slice(1)
}

function chargeLimitFraction(batteryInfo) {
  var info = batteryInfo || {}
  if (info.limit_mode === "firmware") return 0
  var n = parseFloat(info.limit_end || "")
  if (isNaN(n) || n <= 0 || n >= 100) return 0
  return n / 100
}

function chargeLimitLabel(batteryInfo, tr, fmt) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var info = batteryInfo || {}
  if (info.limit_mode === "firmware" || !info.limit_end) return t("power.chargeLimit", "Charge limit")
  return t("power.chargeLimitTo", "Charge to only %1").replace("%1", localizeReading(info.limit_end + "%", fmt))
}

function formatSleepShort(batteryInfo, fmt) {
  var info = batteryInfo || {}
  if (!info.sleep_duration) return ""
  if (info.sleep_drain_w) return localizeReading(info.sleep_drain_w, fmt)
  if (info.sleep_drain_pct_hr) return localizeReading(info.sleep_drain_pct_hr, fmt)
  return info.sleep_duration
}

function formatSleepTooltip(batteryInfo, fmt) {
  var info = batteryInfo || {}
  if (!info.sleep_duration) return ""
  var parts = [info.sleep_duration]
  if (info.sleep_drain_pct) parts.push("−" + localizeReading(info.sleep_drain_pct, fmt))
  if (info.sleep_drain_pct_hr) parts.push(localizeReading(info.sleep_drain_pct_hr, fmt))
  if (info.sleep_drain_w) parts.push(localizeReading(info.sleep_drain_w, fmt))
  if (info.sleep_mode === "s2idle" && info.sleep_s0ix) parts.push("S0ix " + localizeReading(info.sleep_s0ix, fmt))
  if (info.sleep_cxsd) parts.push("CXSD " + localizeReading(info.sleep_cxsd, fmt))
  return parts.join(" · ")
}

function isLowS0ix(batteryInfo) {
  var info = batteryInfo || {}
  if (info.sleep_mode !== "s2idle" || !info.sleep_s0ix) return false
  var n = parseFloat(String(info.sleep_s0ix).replace("%", ""))
  return !isNaN(n) && n < 80
}

function formatStandbyRemaining(batteryInfo, tr, fmt) {
  var info = batteryInfo || {}
  var hours = parseFloat(info.sleep_standby_hours || "")
  if (isNaN(hours) || hours <= 0) return ""
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var f = typeof fmt === "function" ? fmt : function(v) { return String(v) }
  var rounded = Math.round(hours)
  if (rounded < 1) {
    var minutes = Math.max(1, Math.round(hours * 60))
    return t("power.durationMinutes", "%1m").replace("%1", f(minutes))
  }
  if (rounded < 24) return t("power.durationHours", "%1h").replace("%1", f(rounded))
  var days = Math.floor(rounded / 24)
  var remHours = rounded % 24
  if (remHours === 0) return t("power.durationDays", "%1d").replace("%1", f(days))
  return t("power.durationDaysHours", "%1d %2h").replace("%1", f(days)).replace("%2", f(remHours))
}

// Rows from the top of the panel down: one per pack on a machine with
// several ("battery0", "battery1", ...), the charge limit switches, then the
// profiles.
function moveFocus(focusRow, profileIndex, dx, dy, hasLimit, hasTopUp, profileCount, batteryCount) {
  var rows = []
  for (var i = 0; i < (batteryCount || 0); i++) rows.push("battery" + i)
  if (hasLimit) rows.push("limit")
  if (hasLimit && hasTopUp) rows.push("topup")
  rows.push("profile")

  var rowIdx = rows.indexOf(focusRow)
  if (rowIdx < 0) rowIdx = rows.length - 1
  var pIdx = clampIndex(profileIndex, profileCount)

  if (dy !== 0) {
    if (rows.length > 1) {
      rowIdx = clampIndex(rowIdx + (dy > 0 ? 1 : -1), rows.length)
      return { focusRow: rows[rowIdx], profileIndex: pIdx }
    }
    return { focusRow: "profile", profileIndex: clampIndex(pIdx + dy, profileCount) }
  }

  if (dx !== 0 && rows[rowIdx] === "profile") {
    pIdx = clampIndex(pIdx + dx, profileCount)
  }
  return { focusRow: rows[rowIdx], profileIndex: pIdx }
}

// The last 24 hours, oldest first, from the battery service's hourly
// tallies. An hour with no level of its own (asleep or off) sits on the line
// between its neighbours, marked unmeasured; `change` is the level against
// the hour before, and `used` adds up the drops the service counted.
function usageChart(hours, nowSeconds) {
  var tallies = hours || {}
  var current = nowSeconds - nowSeconds % 3600
  var columns = []
  for (var i = 23; i >= 0; i--) {
    var start = current - i * 3600
    var hour = tallies[start] || {}
    columns.push({
      start: start,
      level: typeof hour.level === "number" ? hour.level : -1,
      measured: typeof hour.level === "number",
      screen: Math.min(3600, hour.screen || 0),
      plugged: Math.min(3600, hour.plugged || 0),
      change: 0
    })
  }

  var before = -1
  for (var c = 0; c < columns.length; c++) {
    if (!columns[c].measured) continue
    if (before >= 0) {
      for (var gap = before + 1; gap < c; gap++)
        columns[gap].level = columns[before].level + (columns[c].level - columns[before].level) * (gap - before) / (c - before)
    }
    before = c
  }

  var screen = 0
  var used = 0
  for (var n = 0; n < columns.length; n++) {
    screen += columns[n].screen
    used += (tallies[columns[n].start] || {}).used || 0
    if (n > 0 && columns[n - 1].level >= 0 && columns[n].level >= 0)
      columns[n].change = columns[n].level - columns[n - 1].level
  }
  return { columns: columns, screen: screen, used: used }
}

// The pack a "battery<n>" focus row stands for, or -1 on any other row.
function batteryRowIndex(focusRow) {
  var match = /^battery([0-9]+)$/.exec(focusRow || "")
  return match ? Number(match[1]) : -1
}

// UPower exposes no health or kernel charge limit per pack, and only
// omarchy-battery-status decides whether a pack holds charge or sits at its
// limit, so it supplies them, keyed by device name because enumeration order
// is not stable.
function parsePackMetadata(info) {
  var packs = {}
  var kv = info || {}
  Object.keys(kv).forEach(function(key) {
    var match = /^pack\.([0-9]+)\.path$/.exec(key)
    if (!match) return
    var prefix = "pack." + match[1] + "."
    packs[kv[key]] = {
      health: kv[prefix + "health"] || "",
      thresholdStart: kv[prefix + "thresholdStart"] || "",
      thresholdEnd: kv[prefix + "thresholdEnd"] || "",
      holdsCharge: kv[prefix + "holdsCharge"] !== "false",
      atLimit: kv[prefix + "atLimit"] === "true"
    }
  })
  return packs
}

function deviceName(device) {
  return String(device.nativePath || "").split("/").pop()
}

// An empty bay lists a battery that is not present or has no capacity, which
// is not a pack. Keep in step with omarchy-battery-status.
function laptopDevices(devices) {
  return (devices || []).filter(function(device) {
    return device && device.ready && device.isPresent && device.isLaptopBattery && Number(device.energyCapacity) > 0
  }).sort(function(a, b) {
    return deviceName(a).localeCompare(deviceName(b))
  })
}

// What omarchy-battery-status reads to place a pack at its limit: the state,
// and whether charge is still flowing. Some firmware reports charging at a
// trickle once a pack reaches its limit, so the state alone never changes.
function packFlow(device) {
  return device.state + (Number(device.changeRate || 0) > 0.2 ? "+" : "")
}

// UPower's display device sums every pack, a dead one's capacity included, so
// it can read 49% while the pack in use is at 99%. omarchy-battery-status
// names the one pack still holding charge when the others are dead; otherwise
// the display device describes them together.
function headlineBattery(devices, display, name) {
  var named = laptopDevices(devices).filter(function(pack) { return deviceName(pack) === name })
  return named.length === 1 ? named[0] : display
}

function packSummary(device, onBattery, states, metadata, tr, fmt) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var f = typeof fmt === "function" ? fmt : String
  var m = metadata || {}
  var label = t("power.unknown", "Unknown")
  if (m.holdsCharge === false) label = t("power.notHoldingCharge", "Not holding charge")
  else if (m.atLimit) label = t("power.holding", "Holding")
  else if (device.state === states.Charging) label = t("power.charging", "Charging")
  else if (device.state === states.Discharging) label = t("power.discharging", "Discharging")
  else if (device.state === states.FullyCharged) label = t("power.fullyCharged", "Fully charged")
  else if (device.state === states.PendingCharge) label = onBattery ? t("power.idle", "Idle") : t("power.waitingToCharge", "Waiting to charge")
  else if (device.state === states.PendingDischarge) label = t("power.idle", "Idle")
  else if (device.state === states.Empty) label = t("power.empty", "Empty")
  return f(Math.round(batteryFraction(device) * 100)) + "% · " + label
}

function formatThreshold(metadata) {
  var start = metadata.thresholdStart
  var end = metadata.thresholdEnd
  return (start !== "" && start !== end ? start + "-" : "") + end + "%"
}

if (typeof module !== "undefined") {
  module.exports = {
    clampIndex: clampIndex,
    selectProfileIndex: selectProfileIndex,
    parseKeyValue: parseKeyValue,
    parseProfiles: parseProfiles,
    profileIcon: profileIcon,
    batteryFraction: batteryFraction,
    chargeThresholdActive: chargeThresholdActive,
    batteryIcon: batteryIcon,
    modeLabel: modeLabel,
    profileLabel: profileLabel,
    localizeReading: localizeReading,
    chargeLimitFraction: chargeLimitFraction,
    chargeLimitLabel: chargeLimitLabel,
    formatSleepShort: formatSleepShort,
    formatSleepTooltip: formatSleepTooltip,
    formatStandbyRemaining: formatStandbyRemaining,
    isLowS0ix: isLowS0ix,
    moveFocus: moveFocus,
    usageChart: usageChart,
    batteryRowIndex: batteryRowIndex,
    parsePackMetadata: parsePackMetadata,
    deviceName: deviceName,
    laptopDevices: laptopDevices,
    packFlow: packFlow,
    headlineBattery: headlineBattery,
    packSummary: packSummary,
    formatThreshold: formatThreshold
  }
}
