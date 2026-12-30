// Pure parsing and presentation for the cellular widget. Everything here
// takes text the service read from mmcli, gdbus, nmcli or /proc, so the Node
// tests feed it real captures and nothing in it needs a modem.

// Signal quality (0-100) needed to light each of the four bars, and how far
// past a threshold the value has to move before the count changes. ModemManager
// reports SignalQuality several times a second under load; without the band a
// link hovering on a threshold would flicker between two counts.
var LEVEL_THRESHOLDS = [10, 30, 50, 70]
var LEVEL_HYSTERESIS = 5
var LEVEL_COUNT = LEVEL_THRESHOLDS.length

var MONITOR_PREFIX = "org.freedesktop.ModemManager1"

var TECH_RANK = [
  "5gnr", "lte", "lte-cat-m", "lte-nb-iot",
  "hspa-plus", "hspa", "hsupa", "hsdpa", "umts",
  "evdob", "evdoa", "evdo0", "edge", "gprs", "gsm", "gsm-compact", "1xrtt"
]

function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function formatter(fmt) {
  if (typeof fmt === "function") return fmt
  return function(value, decimals) {
    var scale = Math.pow(10, decimals || 0)
    return String(Math.round(Number(value) * scale) / scale)
  }
}

function cleanValue(v) {
  if (v === null || v === undefined) return ""
  var s = String(v).trim()
  return s === "--" || s === "unknown" ? "" : s
}

function parseFiniteNumber(v) {
  var s = cleanValue(v)
  if (s === "") return null
  var n = Number(s)
  return isFinite(n) ? n : null
}

function parsePositiveInt(v) {
  var n = parseInt(cleanValue(v), 10)
  return isFinite(n) && n > 0 ? n : 0
}

function dedupeStrings(items) {
  var seen = {}
  var out = []
  for (var i = 0; i < items.length; i++) {
    var v = cleanValue(items[i])
    if (v && !seen[v]) {
      seen[v] = true
      out.push(v)
    }
  }
  return out
}

// mmcli --output-keyvalue: `key : value`, keys padded to a column, `--` for
// an empty value. Repeated keys (a second bearer) keep the last value; use
// parseBearers for those.
function parseKeyValue(raw) {
  var result = {}
  var lines = String(raw || "").split(/\r?\n/)
  for (var i = 0; i < lines.length; i++) {
    var match = lines[i].match(/^([a-z0-9][a-z0-9.\-_\[\]]*)\s*:\s?(.*)$/i)
    if (!match) continue
    var value = match[2].trim()
    result[match[1]] = value === "--" ? "" : value
  }
  return result
}

function listValues(kv, key) {
  var values = []
  var count = parseInt(kv[key + ".length"] || "0", 10)
  for (var i = 1; i <= count; i++) {
    var value = kv[key + ".value[" + i + "]"]
    if (value) values.push(value)
  }
  return values
}

function parseBearers(raw) {
  var bearers = []
  var current = null
  var lines = String(raw || "").split(/\r?\n/)
  for (var i = 0; i < lines.length; i++) {
    var match = lines[i].match(/^(bearer\.[a-z0-9.\-_\[\]]*)\s*:\s?(.*)$/i)
    if (!match) continue
    var value = match[2].trim()
    if (value === "--") value = ""
    if (match[1] === "bearer.dbus-path" || !current) {
      current = {}
      bearers.push(current)
    }
    current[match[1]] = value
  }
  return bearers.map(function(b) {
    var ipv4Dns = listValues(b, "bearer.ipv4-config.dns")
    var ipv6Dns = listValues(b, "bearer.ipv6-config.dns")
    var mtu = cleanValue(b["bearer.ipv4-config.mtu"]) || cleanValue(b["bearer.ipv6-config.mtu"])
    return {
      path: b["bearer.dbus-path"] || "",
      connected: b["bearer.status.connected"] === "yes",
      iface: b["bearer.status.interface"] || "",
      apn: b["bearer.properties.apn"] || "",
      ipType: b["bearer.properties.ip-type"] || "",
      ipv4: b["bearer.ipv4-config.address"] || "",
      prefix: b["bearer.ipv4-config.prefix"] || "",
      gateway: b["bearer.ipv4-config.gateway"] || "",
      ipv6: b["bearer.ipv6-config.address"] || "",
      ipv6Prefix: b["bearer.ipv6-config.prefix"] || "",
      dns: dedupeStrings(ipv4Dns.concat(ipv6Dns)),
      mtu: mtu,
      downlinkSpeed: parsePositiveInt(b["bearer.stats.downlink-speed"]),
      uplinkSpeed: parsePositiveInt(b["bearer.stats.uplink-speed"]),
      duration: parsePositiveInt(b["bearer.stats.duration"]),
      startDate: parsePositiveInt(b["bearer.stats.start-date"])
    }
  })
}

// Parse an mmcli mode spec such as "allowed: 4g, 5g; preferred: 5g" or
// "allowed: any; preferred: none".
function parseModeSpec(raw) {
  var text = cleanValue(raw).toLowerCase()
  if (!text) return null
  var match = text.match(/allowed\s*:\s*([^;]+)(?:;\s*preferred\s*:\s*(.+))?/)
  if (!match) return null
  var allowed = match[1].split(/[,\s|]+/).map(function(x) { return x.trim() }).filter(function(x) { return x !== "" && x !== "none" })
  if (allowed.length === 0) return null
  var order = { "2g": 1, "3g": 2, "4g": 3, "5g": 4, "any": 5 }
  allowed = dedupeStrings(allowed).sort(function(a, b) {
    return (order[a] || 99) - (order[b] || 99)
  })
  var preferred = match[2] ? match[2].trim() : "none"
  if (!preferred || preferred === "--") preferred = "none"
  return { allowed: allowed, preferred: preferred }
}

function sameAllowed(a, b) {
  if (!a || !b || a.length !== b.length) return false
  for (var i = 0; i < a.length; i++) {
    if (a[i] !== b[i]) return false
  }
  return true
}

function modeSpecArgs(spec) {
  var allowedArg = spec.allowed.join("|")
  var args = ["--set-allowed-modes=" + allowedArg]
  if (spec.preferred && spec.preferred !== "none" && spec.allowed.length > 1) {
    args.push("--set-preferred-mode=" + spec.preferred)
  }
  return args
}

// Derive the selectable mode pills from the modem's supported-modes list:
// Auto (widest multi-generation mode), 5G+4G, 5G, 4G. Only presets the modem
// actually advertises in supported-modes are returned.
function modeOptions(supportedModes, tr) {
  var t = translator(tr)
  var specs = []
  var raw = Array.isArray(supportedModes) ? supportedModes : []
  for (var i = 0; i < raw.length; i++) {
    var spec = typeof raw[i] === "string" ? parseModeSpec(raw[i]) : raw[i]
    if (spec && spec.allowed && spec.allowed.length > 0) specs.push(spec)
  }
  if (specs.length === 0) return []

  function prefScore(pref, order) {
    if (!order || order.length === 0) return pref === "none" ? 1 : 0
    var idx = order.indexOf(pref)
    return idx === -1 ? -1 : (order.length - idx)
  }

  function pick(predicate, preferOrder) {
    var chosen = null
    for (var j = 0; j < specs.length; j++) {
      var s = specs[j]
      if (!predicate(s)) continue
      if (!chosen) {
        chosen = s
        continue
      }
      var sLen = s.allowed.length
      var cLen = chosen.allowed.length
      if (sLen !== cLen) {
        if (sLen > cLen) chosen = s
      } else if (prefScore(s.preferred, preferOrder) > prefScore(chosen.preferred, preferOrder)) {
        chosen = s
      }
    }
    return chosen
  }

  var options = []
  var autoSpec = pick(function(s) { return sameAllowed(s.allowed, ["any"]) })
  if (!autoSpec) {
    autoSpec = pick(function(s) {
      return s.allowed.length >= 3 && (s.allowed.indexOf("4g") !== -1 || s.allowed.indexOf("5g") !== -1)
    }, ["5g", "4g"])
  }
  if (!autoSpec) {
    // LTE+3G modems without 2G still get Auto alongside 4G.
    autoSpec = pick(function(s) {
      return sameAllowed(s.allowed, ["3g", "4g"])
    }, ["4g"])
  }
  if (autoSpec) {
    options.push({
      id: "auto",
      label: t("cellular.modeAuto", "Auto"),
      allowed: autoSpec.allowed,
      preferred: autoSpec.preferred,
      args: modeSpecArgs(autoSpec)
    })
  }

  var nrLteSpec = pick(function(s) { return sameAllowed(s.allowed, ["4g", "5g"]) }, ["5g", "4g"])
  if (nrLteSpec) {
    options.push({
      id: "5g4g",
      label: "5G+4G",
      allowed: nrLteSpec.allowed,
      preferred: nrLteSpec.preferred,
      args: modeSpecArgs(nrLteSpec)
    })
  }

  var nrOnlySpec = pick(function(s) { return sameAllowed(s.allowed, ["5g"]) })
  if (nrOnlySpec) {
    options.push({
      id: "5g",
      label: "5G",
      allowed: nrOnlySpec.allowed,
      preferred: "none",
      args: modeSpecArgs({ allowed: ["5g"], preferred: "none" })
    })
  }

  var lteOnlySpec = pick(function(s) { return sameAllowed(s.allowed, ["4g"]) })
  if (lteOnlySpec) {
    options.push({
      id: "4g",
      label: "4G",
      allowed: lteOnlySpec.allowed,
      preferred: "none",
      args: modeSpecArgs({ allowed: ["4g"], preferred: "none" })
    })
  }

  return options.length >= 2 ? options : []
}

function activeModeId(options, currentMode) {
  var spec = typeof currentMode === "string" ? parseModeSpec(currentMode) : currentMode
  if (!spec || !Array.isArray(options) || options.length === 0) return ""
  for (var i = 0; i < options.length; i++) {
    if (sameAllowed(options[i].allowed, spec.allowed) && options[i].preferred === spec.preferred) {
      return options[i].id
    }
  }
  return ""
}

// Quectel modems commonly report unlock-required = "sim-pin2" even while SIM
// PIN1 is unlocked and the modem is registered or connected. PIN2/PUK2 only
// protect secondary SIM features (FDN/AoC) and must never trigger a locked
// indicator.
function isBlockingUnlock(lock) {
  var l = cleanValue(lock).toLowerCase()
  return l !== "" && l !== "none" && l !== "sim-pin2" && l !== "sim-puk2"
}

function primaryTech(techs) {
  if (!Array.isArray(techs) || techs.length === 0) return ""
  var lowered = techs.map(function(t) { return cleanValue(t).toLowerCase() }).filter(function(t) { return t !== "" })
  if (lowered.length === 0) return ""
  for (var i = 0; i < TECH_RANK.length; i++) {
    if (lowered.indexOf(TECH_RANK[i]) !== -1) return TECH_RANK[i]
  }
  return lowered[0]
}

// One refresh: `mmcli -m any -K` (or its error) and each bearer's
// `mmcli -b -K`. `installed` false means mmcli itself is missing.
function parseStatus(raw, installed) {
  var text = String(raw || "")
  var status = {
    installed: installed !== false,
    daemon: true,
    present: false,
    state: "",
    failedReason: "",
    unlockRequired: "",
    powerState: "",
    signal: -1,
    tech: "",
    techs: [],
    operatorName: "",
    operatorCode: "",
    registration: "",
    apn: "",
    primaryPort: "",
    model: "",
    path: "",
    objectPaths: [],
    supportedModes: [],
    currentMode: null,
    bearer: null
  }
  if (!status.installed) {
    status.daemon = false
    return status
  }
  if (/couldn't find the ModemManager process|ModemManager1 was not provided|org\.freedesktop\.DBus\.Error\.ServiceUnknown/.test(text)) {
    status.daemon = false
    return status
  }

  var kv = parseKeyValue(text)
  if (!kv["modem.dbus-path"]) return status

  status.present = true
  status.state = kv["modem.generic.state"] || "unknown"
  status.failedReason = kv["modem.generic.state-failed-reason"] || ""
  status.unlockRequired = kv["modem.generic.unlock-required"] || ""
  status.powerState = kv["modem.generic.power-state"] || ""
  var signal = parseInt(kv["modem.generic.signal-quality.value"] || "", 10)
  status.signal = isFinite(signal) ? Math.max(0, Math.min(100, signal)) : -1
  var techs = listValues(kv, "modem.generic.access-technologies")
    .map(function(t) { return cleanValue(t).toLowerCase() })
    .filter(function(t) { return t !== "" })
  status.techs = dedupeStrings(techs)
  status.tech = primaryTech(status.techs)
  status.operatorName = kv["modem.3gpp.operator-name"] || ""
  status.operatorCode = kv["modem.3gpp.operator-code"] || ""
  status.registration = kv["modem.3gpp.registration-state"] || ""
  status.primaryPort = kv["modem.generic.primary-port"] || ""
  status.model = kv["modem.generic.model"] || ""
  status.supportedModes = listValues(kv, "modem.generic.supported-modes")
    .map(parseModeSpec)
    .filter(function(s) { return !!s })
  status.currentMode = parseModeSpec(kv["modem.generic.current-modes"] || "")
  // The modem and the objects it owns, so monitor events from another modem
  // on the bus can be told apart from this one's.
  status.path = kv["modem.dbus-path"]
  status.objectPaths = [status.path, kv["modem.generic.sim"], kv["modem.3gpp.eps.initial-bearer.dbus-path"]]
    .concat(listValues(kv, "modem.generic.bearers"))
    .filter(function(path) { return !!path })

  var bearers = parseBearers(text)
  for (var i = 0; i < bearers.length && !status.bearer; i++) {
    if (bearers[i].connected) status.bearer = bearers[i]
  }
  if (!status.bearer && bearers.length > 0) status.bearer = bearers[0]
  // The data bearer carries the APN actually in use; the initial EPS bearer
  // is what the network attached with, the best answer before data is up.
  status.apn = status.bearer && status.bearer.connected && status.bearer.apn
    ? status.bearer.apn : (kv["modem.3gpp.eps.initial-bearer.settings.apn"] || "")
  return status
}

// Parse `mmcli -m <id> --signal-get -J` into live 5G NR / LTE / UMTS RF metrics.
function parseSignalJson(raw) {
  var parsed = null
  try {
    parsed = JSON.parse(String(raw || ""))
  } catch (e) {
    return null
  }
  var sig = parsed && parsed.modem && parsed.modem.signal
  if (!sig || typeof sig !== "object") return null

  function pickBand(obj, keys) {
    if (!obj || typeof obj !== "object") return null
    var out = {}
    var any = false
    for (var i = 0; i < keys.length; i++) {
      var val = parseFiniteNumber(obj[keys[i]])
      out[keys[i]] = val
      if (val !== null) any = true
    }
    return any ? out : null
  }

  var nr = pickBand(sig["5g"] || sig["5gnr"], ["rsrp", "rsrq", "snr"])
  var lte = pickBand(sig.lte, ["rsrp", "rsrq", "snr", "rssi"])
  var umts = pickBand(sig.umts, ["rscp", "ecio", "rssi"])
  if (!nr && !lte && !umts) return null
  return { nr: nr, lte: lte, umts: umts }
}

function formatMetricNumber(val, decimals, fmt) {
  var f = formatter(fmt)
  var rounded = Math.round(Number(val) * Math.pow(10, decimals)) / Math.pow(10, decimals)
  if (Math.abs(rounded - Math.round(rounded)) < 1e-6) return f(Math.round(rounded), 0)
  return f(rounded, decimals)
}

function formatRfMetrics(band, fmt) {
  if (!band || typeof band !== "object") return ""
  var parts = []
  if (band.rsrp !== null && band.rsrp !== undefined) {
    parts.push("RSRP " + formatMetricNumber(band.rsrp, 0, fmt) + " dBm")
  }
  if (band.rscp !== null && band.rscp !== undefined) {
    parts.push("RSCP " + formatMetricNumber(band.rscp, 0, fmt) + " dBm")
  }
  if (band.rsrq !== null && band.rsrq !== undefined) {
    parts.push("RSRQ " + formatMetricNumber(band.rsrq, 0, fmt) + " dB")
  }
  if (band.ecio !== null && band.ecio !== undefined) {
    parts.push("ECIO " + formatMetricNumber(band.ecio, 1, fmt) + " dB")
  }
  if (band.snr !== null && band.snr !== undefined) {
    parts.push("SNR " + formatMetricNumber(band.snr, 1, fmt) + " dB")
  }
  if (parts.length === 0 && band.rssi !== null && band.rssi !== undefined) {
    parts.push("RSSI " + formatMetricNumber(band.rssi, 0, fmt) + " dBm")
  }
  return parts.join(" · ")
}

// Parse `mmcli -m <id> --location-get -J` into 3GPP cell identity fields.
function parseLocationJson(raw) {
  var parsed = null
  try {
    parsed = JSON.parse(String(raw || ""))
  } catch (e) {
    return null
  }
  var loc = parsed && parsed.modem && parsed.modem.location && parsed.modem.location["3gpp"]
  if (!loc || typeof loc !== "object") return null
  var out = {
    operatorCode: cleanValue(loc["operator-code"]),
    mcc: cleanValue(loc.mcc),
    mnc: cleanValue(loc.mnc),
    tac: cleanValue(loc.tac),
    lac: cleanValue(loc.lac),
    cid: cleanValue(loc.cid)
  }
  if (!out.operatorCode && !out.mcc && !out.mnc && !out.tac && !out.lac && !out.cid) return null
  return out
}

function formatCellLocation(loc) {
  if (!loc || typeof loc !== "object") return ""
  var parts = []
  if (loc.tac) parts.push("TAC " + loc.tac)
  else if (loc.lac) parts.push("LAC " + loc.lac)
  if (loc.cid) parts.push("CID " + loc.cid)
  return parts.join(" · ")
}

function formatPlmn(status, loc) {
  if (status && status.operatorCode) return status.operatorCode
  if (loc && loc.operatorCode) return loc.operatorCode
  if (loc && loc.mcc && loc.mnc) return loc.mcc + loc.mnc
  return ""
}

// The interface holding the IPv4 default route with the lowest metric, from
// /proc/net/route. Cellular reads as secondary when something else owns it.
function primaryRouteInterface(raw) {
  var best = ""
  var bestMetric = Infinity
  var lines = String(raw || "").split(/\r?\n/)
  for (var i = 0; i < lines.length; i++) {
    var fields = lines[i].trim().split(/\s+/)
    if (fields.length < 8) continue
    if (fields[1] !== "00000000" || fields[7] !== "00000000") continue
    if (!/^[0-9A-Fa-f]{4}$/.test(fields[3]) || !(parseInt(fields[3], 16) & 1)) continue
    var metric = parseInt(fields[6], 10)
    if (!isFinite(metric)) continue
    if (metric < bestMetric) {
      best = fields[0]
      bestMetric = metric
    }
  }
  return best
}

function rawLevel(quality) {
  var q = Number(quality)
  if (!isFinite(q) || q < 0) return 0
  var level = 0
  while (level < LEVEL_COUNT && q >= LEVEL_THRESHOLDS[level]) level++
  return level
}

// Bars lit for a quality, given the bars lit now. A negative previous level
// means there is none yet, so the raw level stands.
function signalLevel(quality, previous) {
  var q = Number(quality)
  if (!isFinite(q) || q < 0) return 0
  var prev = Number(previous)
  if (!isFinite(prev) || prev < 0 || prev > LEVEL_COUNT) return rawLevel(q)
  var level = prev
  while (level < LEVEL_COUNT && q >= LEVEL_THRESHOLDS[level] + LEVEL_HYSTERESIS) level++
  while (level > 0 && q < LEVEL_THRESHOLDS[level - 1] - LEVEL_HYSTERESIS) level--
  return level
}

// A gdbus monitor line, sorted into what the service does with it. The
// stream carries SignalQuality several times a second and bearer Stats on a
// timer; those two are answered in place or dropped, so only real changes
// (state, registration, bearers, a modem coming or going) cost an mmcli read.
//
// The monitor follows every modem on the bus, but the widget shows the one
// `mmcli -m any` picked, `status`. A line from an object another modem owns
// (its modem, SIM, or bearer path) is dropped, so a second modem's signal or
// state never lands on this one. Lines from the manager itself, such as a
// modem coming or going, still pass, since they can change which modem is
// picked; so does everything while no modem is picked yet.
function classifyMonitorLine(line, status) {
  var text = String(line || "")
  var owner = text.match(/^The name (\S+) (is owned by|does not have an owner)/)
  if (owner) return owner[1] === MONITOR_PREFIX ? { kind: "owner", present: owner[2] === "is owned by" } : { kind: "ignore" }
  if (/^Monitoring signals /.test(text) || text.trim() === "") return { kind: "ignore" }

  var object = text.match(/^(\/[A-Za-z0-9_\/]*): /)
  var owned = status && status.present ? status.objectPaths : []
  if (object && object[1].indexOf("/org/freedesktop/ModemManager1/") === 0 && owned.length > 0 && owned.indexOf(object[1]) === -1) {
    return { kind: "ignore" }
  }

  var changed = text.match(/: org\.freedesktop\.DBus\.Properties\.PropertiesChanged \('([^']+)', \{(.*)\}, @as \[\]\)\s*$/)
  if (changed) {
    var iface = changed[1]
    var props = changed[2]
    var quality = props.match(/^'SignalQuality': <\(uint32 (\d+), (true|false)\)>$/)
    if (iface === MONITOR_PREFIX + ".Modem" && quality) return { kind: "signal", quality: parseInt(quality[1], 10) }
    if (iface === MONITOR_PREFIX + ".Bearer" && /^'Stats': <\{[^{}]*\}>$/.test(props)) return { kind: "ignore" }
    // Extended signal metrics (RSRP/RSRQ/SNR) are enabled on demand while a
    // panel is open; the service only reads them when a panel is open.
    if (iface === MONITOR_PREFIX + ".Modem.Signal") return { kind: "rf" }
  }
  return { kind: "refresh" }
}

function techLabel(tech) {
  if (Array.isArray(tech)) {
    var set = dedupeStrings(tech.map(function(x) { return cleanValue(x).toLowerCase() }))
    if (set.length === 0) return ""
    var has5g = set.indexOf("5gnr") !== -1
    var hasLte = set.indexOf("lte") !== -1
    if (has5g && hasLte) return "5G NSA"
    if (has5g) return "5G SA"
    return techLabel(primaryTech(set))
  }
  var t = String(tech || "").toLowerCase()
  var labels = {
    "5gnr": "5G",
    "lte": "LTE",
    "lte-cat-m": "LTE-M",
    "lte-nb-iot": "NB-IoT",
    "hspa-plus": "HSPA+",
    "hspa": "HSPA",
    "hsupa": "HSUPA",
    "hsdpa": "HSDPA",
    "umts": "3G",
    "edge": "EDGE",
    "gprs": "GPRS",
    "gsm": "GSM",
    "gsm-compact": "GSM",
    "evdo0": "EV-DO",
    "evdoa": "EV-DO",
    "evdob": "EV-DO",
    "1xrtt": "1xRTT"
  }
  if (labels[t]) return labels[t]
  return t === "" || t === "unknown" ? "" : t.toUpperCase()
}

function isRoaming(status) {
  return !!status && status.registration.indexOf("roaming") === 0
}

// What the widget shows for a status: `kind` names the state, `visual` is
// how the bar draws it (hidden, normal, dimmed, or alarm in the urgent
// color), and `level` the bars lit. `primaryIface` comes from
// primaryRouteInterface; an empty one never dims a working link.
function presentation(status, level, primaryIface, tr, fmt) {
  var t = translator(tr)
  var f = formatter(fmt)
  var s = status || parseStatus("", false)
  var result = {
    kind: "unavailable",
    visual: "hidden",
    level: 0,
    crossed: false,
    badge: "",
    roaming: false,
    connected: false,
    canToggle: false,
    transition: "",
    title: t("cellular.title", "Cellular"),
    tech: "",
    statusText: "",
    tooltip: ""
  }
  if (!s.installed || !s.daemon) return result

  var lines = []
  if (!s.present) {
    result.kind = "no-modem"
    result.visual = "dimmed"
    result.crossed = true
    result.statusText = t("cellular.noModem", "No modem")
    result.tooltip = result.statusText
    return result
  }

  var state = s.state
  var reason = s.failedReason
  var lit = Math.max(0, Math.min(LEVEL_COUNT, Number(level) || 0))
  result.tech = techLabel(s.techs && s.techs.length > 0 ? s.techs : s.tech)
  if (s.operatorName) result.title = s.operatorName

  var unlockLower = cleanValue(s.unlockRequired).toLowerCase()
  var lockedAlarm = state === "locked" && (unlockLower === "" || unlockLower === "none" || isBlockingUnlock(unlockLower))

  if (state === "failed") {
    result.visual = "alarm"
    result.crossed = true
    if (reason === "sim-missing") {
      result.kind = "sim-missing"
      result.statusText = t("cellular.simMissing", "No SIM card")
    } else {
      result.kind = "failed"
      result.statusText = reason && reason !== "unknown"
        ? t("cellular.modemFailedReason", "Modem failed: %1").replace("%1", reason)
        : t("cellular.modemFailed", "Modem failed")
    }
  } else if (lockedAlarm) {
    result.visual = "alarm"
    result.badge = "!"
    if (unlockLower === "sim-puk") {
      result.kind = "puk-locked"
      result.statusText = t("cellular.simPukRequired", "SIM PUK required")
    } else if (unlockLower === "sim-pin") {
      result.kind = "pin-locked"
      result.statusText = t("cellular.simPinRequired", "SIM PIN required")
    } else {
      result.kind = "sim-locked"
      result.statusText = t("cellular.simLocked", "SIM locked")
    }
  } else if (state === "disabled" || state === "disabling") {
    result.kind = "disabled"
    result.visual = "dimmed"
    result.crossed = true
    result.statusText = t("cellular.modemOff", "Modem off")
  } else if (state === "registered" || state === "connecting" || state === "disconnecting" || state === "connected") {
    result.roaming = isRoaming(s)
    result.level = lit
    result.canToggle = state === "registered" || state === "connected"
    result.transition = state === "connecting" || state === "disconnecting" ? state : ""
    if (state === "connected") {
      result.kind = "connected"
      result.connected = true
      var iface = s.bearer ? s.bearer.iface : ""
      var secondary = primaryIface !== "" && primaryIface !== undefined && iface !== "" && primaryIface !== iface
      result.visual = secondary ? "dimmed" : "normal"
      result.statusText = t("cellular.connected", "Connected")
      if (secondary) lines.push(t("cellular.notPrimary", "Not the primary connection"))
    } else {
      result.kind = "registered"
      result.visual = "dimmed"
      result.statusText = state === "connecting" ? t("cellular.connecting", "Connecting…")
        : (state === "disconnecting" ? t("cellular.disconnecting", "Disconnecting…") : t("cellular.registeredNoData", "Registered, no data"))
    }
    if (result.roaming) result.badge = t("cellular.roamingBadge", "R")
  } else {
    result.kind = "searching"
    result.visual = "dimmed"
    if (s.registration === "denied") result.statusText = t("cellular.registrationDenied", "Registration denied")
    else if (state === "searching" || s.registration === "searching") result.statusText = t("cellular.searching", "Searching for network")
    else result.statusText = t("cellular.noService", "No service")
  }

  var head = result.tech !== "" && (result.kind === "connected" || result.kind === "registered")
    ? result.title + " · " + result.tech : result.title
  var detail = result.statusText
  if (result.kind === "connected" || result.kind === "registered") {
    if (s.signal >= 0) detail += " · " + t("cellular.signalPercent", "%1% signal").replace("%1", f(s.signal))
    if (result.roaming) detail += " · " + t("cellular.roaming", "Roaming")
  }
  result.tooltip = [head, detail].concat(lines).join("\n")
  return result
}

function registrationLabel(registration, tr) {
  var t = translator(tr)
  var r = String(registration || "")
  if (r === "home" || r === "home-sms-only" || r === "home-csfb-not-preferred") return t("cellular.registrationHome", "Home network")
  if (r.indexOf("roaming") === 0) return t("cellular.roaming", "Roaming")
  if (r === "searching") return t("cellular.registrationSearching", "Searching")
  if (r === "denied") return t("cellular.registrationDenied", "Registration denied")
  if (r === "idle") return t("cellular.registrationIdle", "Not registered")
  if (r === "emergency-only") return t("cellular.registrationEmergency", "Emergency calls only")
  return "--"
}

function formatAddress(bearer) {
  if (!bearer || !bearer.ipv4) return ""
  return bearer.prefix ? bearer.ipv4 + "/" + bearer.prefix : bearer.ipv4
}

function formatIpv6Address(bearer) {
  if (!bearer || !bearer.ipv6) return ""
  return bearer.ipv6Prefix ? bearer.ipv6 + "/" + bearer.ipv6Prefix : bearer.ipv6
}

function formatBytes(bytes, fmt) {
  var f = formatter(fmt)
  var n = Number(bytes)
  if (!isFinite(n) || n < 0) n = 0
  if (n < 1024) return f(Math.round(n)) + " B"
  if (n < 1024 * 1024) return f(n / 1024, 1) + " KB"
  if (n < 1024 * 1024 * 1024) return f(n / (1024 * 1024), 1) + " MB"
  return f(n / (1024 * 1024 * 1024), 2) + " GB"
}

function formatBitrate(bps, fmt) {
  var f = formatter(fmt)
  var n = Number(bps)
  if (!isFinite(n) || n <= 0) return ""
  if (n < 1000) return f(Math.round(n)) + " bps"
  if (n < 1000 * 1000) return f(n / 1000, 0) + " Kbps"
  if (n < 1000 * 1000 * 1000) return formatMetricNumber(n / (1000 * 1000), 1, f) + " Mbps"
  return formatMetricNumber(n / (1000 * 1000 * 1000), 2, f) + " Gbps"
}

function formatLinkCapacity(bearer, fmt) {
  if (!bearer) return ""
  var dl = formatBitrate(bearer.downlinkSpeed, fmt)
  var ul = formatBitrate(bearer.uplinkSpeed, fmt)
  var parts = []
  if (dl) parts.push("↓ " + dl)
  if (ul) parts.push("↑ " + ul)
  return parts.join(" · ")
}

function formatDurationSeconds(seconds, tr, fmt) {
  var t = translator(tr)
  var f = formatter(fmt)
  var sec = Number(seconds)
  if (!isFinite(sec) || sec <= 0) return ""
  var minutes = Math.max(0, Math.floor(sec / 60))
  if (minutes < 60) return t("cellular.durationMinutes", "%1m").replace("%1", f(minutes))
  return t("cellular.durationHours", "%1h %2m").replace("%1", f(Math.floor(minutes / 60))).replace("%2", f(minutes % 60))
}

// How long the bearer has been up, from its start date (epoch seconds),
// falling back to ModemManager's bearer.stats.duration when start-date is absent.
function formatUptime(startDate, nowSeconds, tr, fmt, durationSeconds) {
  var start = Number(startDate)
  var now = Number(nowSeconds)
  if (isFinite(start) && start > 0 && isFinite(now)) {
    var elapsed = Math.max(0, Math.floor((now - start) / 60))
    var t = translator(tr)
    var f = formatter(fmt)
    if (elapsed < 60) return t("cellular.durationMinutes", "%1m").replace("%1", f(elapsed))
    return t("cellular.durationHours", "%1h %2m").replace("%1", f(Math.floor(elapsed / 60))).replace("%2", f(elapsed % 60))
  }
  return formatDurationSeconds(durationSeconds, tr, fmt)
}

// The action failure as nmcli or mmcli gave it (read in the C locale, so it is
// English). The service stores this, and actionErrorText makes the sentence
// at display time, so a language switch re-renders it.
function actionError(stderr, exitCode) {
  if (exitCode === 0) return ""
  var message = String(stderr || "").replace(/^Error:\s*/i, "").replace(/\s+/g, " ").trim()
  return message || String(exitCode)
}

function actionErrorText(reason, tr, kind) {
  if (!reason) return ""
  var t = translator(tr)
  if (kind === "mode") {
    return t("cellular.modeFailed", "Couldn't change network mode: %1").replace("%1", function() { return reason })
  }
  return t("cellular.actionFailed", "Couldn't change mobile data: %1").replace("%1", function() { return reason })
}

// Panel-scoped RF telemetry session command. Runs `mmcli --signal-setup=3`,
// prints "ready" once enabled, sleeps on stdin with zero polling while open,
// and runs `mmcli --signal-setup=0` (with bounded transient-failure retry) on
// close/EOF or TERM/INT/HUP. When a private 0700 $XDG_RUNTIME_DIR is available,
// coordinates per-modem ownership via flock so a departing service's cleanup
// never disables RF reporting after a replacement session has claimed it.
function rfSessionCommand(path) {
  var modemKey = String(path || "").replace(/[^A-Za-z0-9._-]/g, "_")
  var script = 'enabled=0; stop=0; lockbase=""; '
    + 'umask 077; '
    + 'if [ -n "${XDG_RUNTIME_DIR:-}" ] && [ -d "$XDG_RUNTIME_DIR" ] && [ -O "$XDG_RUNTIME_DIR" ] && [ ! -L "$XDG_RUNTIME_DIR" ] && [ "$(stat -c %a "$XDG_RUNTIME_DIR" 2>/dev/null)" = "700" ]; then '
    + 'd="$XDG_RUNTIME_DIR/omarchy-cellular-rf"; mkdir -m 0700 -p "$d" 2>/dev/null || true; '
    + 'if [ -d "$d" ] && [ -O "$d" ] && [ ! -L "$d" ] && [ "$(stat -c %a "$d" 2>/dev/null)" = "700" ]; then lockbase="$d/$2"; fi; '
    + 'fi; '
    + 'disable_once() { '
    + 'local err rc; '
    + 'if [ -n "$lockbase" ]; then '
    + '( exec 9>"$lockbase.lock" && flock 9 || exit 1; '
    + 'owner=$(cat "$lockbase.owner" 2>/dev/null || true); '
    + 'if [ -n "$owner" ] && [ "$owner" != "$$" ]; then exit 0; fi; '
    + 'err=$(mmcli -m "$1" --signal-setup=0 2>&1); rc=$?; '
    + 'if [ "$rc" -eq 0 ] || printf "%s" "$err" | grep -qiE "couldn.t find modem|UnknownObject|ObjectDoesNotExist"; then rm -f "$lockbase.owner"; exit 0; fi; '
    + 'exit "$rc" ); return $?; '
    + 'else '
    + 'err=$(mmcli -m "$1" --signal-setup=0 2>&1); rc=$?; '
    + '[ "$rc" -eq 0 ] || printf "%s" "$err" | grep -qiE "couldn.t find modem|UnknownObject|ObjectDoesNotExist"; return $?; '
    + 'fi; }; '
    + 'cleanup() { '
    + 'trap "" TERM INT HUP; '
    + 'if [ "$enabled" -ne 1 ]; then return 0; fi; '
    + 'enabled=0; '
    + 'for attempt in 1 2 3; do '
    + 'if disable_once "$1"; then return 0; fi; '
    + '[ "$attempt" -lt 3 ] && sleep "${RF_RETRY_SLEEP:-0.5}"; '
    + 'done; return 1; }; '
    + 'trap \'stop=1\' TERM INT HUP; '
    + 'if [ -n "$lockbase" ]; then '
    + '( exec 9>"$lockbase.lock" && flock 9 || exit 1; '
    + 'mmcli -m "$1" --signal-setup=3 || exit $?; '
    + 'printf "%s\\n" "$$" > "$lockbase.owner" ) || exit $?; '
    + 'else mmcli -m "$1" --signal-setup=3 || exit $?; fi; '
    + 'enabled=1; '
    + 'trap \'cleanup "$1"; exit $?\' TERM INT HUP; '
    + 'if [ "$stop" -eq 1 ]; then cleanup "$1"; exit $?; fi; '
    + 'printf "ready\\n"; '
    + 'read -r _ || true; '
    + 'cleanup "$1"'
  return ["bash", "-c", script, "_", String(path || ""), modemKey]
}

// /sys/class/net/<iface>/statistics/{rx,tx}_bytes: the interface's totals
// since it appeared, which carry across reconnects, not one session's.
function parseCounter(raw) {
  var n = parseInt(String(raw || "").trim(), 10)
  return isFinite(n) && n >= 0 ? n : -1
}

if (typeof module !== "undefined") {
  module.exports = {
    LEVEL_COUNT: LEVEL_COUNT,
    parseKeyValue: parseKeyValue,
    parseBearers: parseBearers,
    parseModeSpec: parseModeSpec,
    modeOptions: modeOptions,
    activeModeId: activeModeId,
    isBlockingUnlock: isBlockingUnlock,
    parseStatus: parseStatus,
    parseSignalJson: parseSignalJson,
    formatRfMetrics: formatRfMetrics,
    parseLocationJson: parseLocationJson,
    formatCellLocation: formatCellLocation,
    formatPlmn: formatPlmn,
    primaryRouteInterface: primaryRouteInterface,
    signalLevel: signalLevel,
    classifyMonitorLine: classifyMonitorLine,
    techLabel: techLabel,
    isRoaming: isRoaming,
    presentation: presentation,
    registrationLabel: registrationLabel,
    formatAddress: formatAddress,
    formatIpv6Address: formatIpv6Address,
    formatBytes: formatBytes,
    formatBitrate: formatBitrate,
    formatLinkCapacity: formatLinkCapacity,
    formatDurationSeconds: formatDurationSeconds,
    formatUptime: formatUptime,
    actionError: actionError,
    actionErrorText: actionErrorText,
    parseCounter: parseCounter,
    rfSessionCommand: rfSessionCommand
  }
}
