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

function batteryIcon(device, onBattery, states, rateFresh, limitState) {
  var d = device || {}
  if (!d.isPresent) return ""

  var chargingIcons = ["󰢜", "󰂆", "󰂇", "󰂈", "󰢝", "󰂉", "󰢞", "󰂊", "󰂋", "󰂅"]
  var defaultIcons = ["󰁺", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"]
  var index = Math.max(0, Math.min(9, Math.floor(d.percentage * 10)))
  var threshold = chargeThresholdActive(d, onBattery, states, rateFresh, limitState)

  if (threshold) return defaultIcons[index]
  if (d.state === states.FullyCharged) return "󰂅"
  if (!onBattery) return chargingIcons[index]
  return defaultIcons[index]
}

function modeLabel(device, onBattery, states, tr, rateFresh, limitState) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var d = device || {}
  if (!d.isPresent) return ""

  var percentage = d.isPresent ? d.percentage : 0
  if (chargeThresholdActive(d, onBattery, states, rateFresh, limitState)) return t("power.threshold", "Threshold")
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

function moveFocus(focusRow, profileIndex, dx, dy, hasLimit, hasTopUp, profileCount) {
  var rows = []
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

// How the charger's power is shared out. Battery status reports the charger's
// rating ("140W") and, where a sensor gives it, the power drawn from it now
// ("136.9W"), with the battery's state and rate. The battery's state, not the
// plug, gives the direction: a charger too weak for the load leaves the battery
// draining while plugged in. Charging, the rate flows into the battery and the
// rest of the draw is what the system takes; draining, the whole draw goes to
// the system and the battery covers the rest (drain). Fractions are of the
// rating. maxed: the charger gives all it has while the battery gets a small
// share of it or none. Null without a charger rating.
function chargerFlow(batteryInfo) {
  var info = batteryInfo || {}
  var limit = parseFloat(info.charger)
  if (!(limit > 0)) return null

  var rate = Math.max(0, parseFloat(info.rate) || 0)
  var charging = info.state === "charging"
  var draining = info.state === "discharging"
  var draw = parseFloat(info.charger_draw)
  var hasDraw = draw >= 0
  var battery = charging ? rate : 0
  if (hasDraw) battery = Math.min(battery, draw)
  var system = hasDraw ? Math.max(0, draw - battery) : -1

  function fraction(watts) { return Math.max(0, Math.min(1, watts / limit)) }

  return {
    limit: limit,
    draw: hasDraw ? draw : -1,
    battery: battery,
    drain: draining ? rate : 0,
    system: system,
    batteryFraction: fraction(battery),
    systemFraction: hasDraw ? fraction(system) : 0,
    maxed: hasDraw && (charging || draining) && draw >= limit * 0.93 && battery < limit * 0.3
  }
}

// A wattage in the shape battery status writes one, for localizeReading:
// whole watts from 10W up, one decimal below that.
function wattsReading(watts) {
  var value = Math.max(0, Number(watts) || 0)
  if (value >= 10) return Math.round(value) + "W"
  var rounded = String(Math.round(value * 10) / 10)
  return rounded + "W"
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
    chargerFlow: chargerFlow,
    wattsReading: wattsReading
  }
}
