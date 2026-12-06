// Display numbers go through the shell's I18n.formatNumber when QML passes
// it; Node tests leave it out and get plain English digits.
function formatter(fmt) {
  return typeof fmt === "function" ? fmt : function(v, d) { return d === undefined ? String(v) : Number(v).toFixed(d) }
}

function parseNetworkStatus(raw) {
  var parts = String(raw || "disconnected\t\t\t").replace(/\r?\n+$/, "").split("\t")
  return {
    kind: parts[0] || "disconnected",
    label: parts[1] || "",
    signalStrength: parts[2] ? parseInt(parts[2], 10) : -1,
    frequency: parts[3] || ""
  }
}

// NetworkManager turns dBm into its 0-100 strength with two formulas: scan
// results map -100..-40 dBm linearly onto 0..100, and the connected access
// point's station refresh uses dBm + 120 (floor 30 at -90 dBm). The same link
// reads 83 after a scan and 70 between scans at -50 dBm. The two only meet at
// -70 dBm, so every cut-off leaves a few dB where they disagree; these keep
// those bands to about 4 dB: full from -60 dBm (-64 for scan results), three
// from -70, two from -80 (-76), one down to about -90.
function wifiIconFor(strength) {
  var icons = ["󰤯", "󰤟", "󰤢", "󰤥", "󰤨"]
  var index = strength >= 60 ? 4 : strength >= 50 ? 3 : strength >= 40 ? 2 : strength >= 15 ? 1 : 0
  return icons[index]
}

// The connected network's own strength comes from the access points
// Quickshell grouped under its SSID. When it has none (an OWE transition-mode
// network between scans files the in-use access point under its hidden
// "_owetm_" twin), fall back to the strength NetworkManager reports for the
// access point in use.
function connectedSignalStrength(networkStrength, activeApSignal) {
  var strength = Math.round((networkStrength || 0) * 100)
  if (strength > 0) return strength
  return activeApSignal > 0 ? activeApSignal : strength
}

// Reads `nmcli -t -f IN-USE,SIGNAL device wifi list` output, where the in-use
// access point is the row marked "*".
function parseActiveApSignal(raw) {
  var lines = String(raw || "").split(/\r?\n/)
  for (var i = 0; i < lines.length; i++) {
    var match = /^\*:(\d+)$/.exec(lines[i].trim())
    if (match) return parseInt(match[1], 10)
  }
  return -1
}

// A known plain-HTTP endpoint lets the network redirect the browser to its
// login page. Never execute or automatically open an untrusted Location header.
var captivePortalUrl = "http://ping.omacom.io/nm-check.txt"

function connectivityState(kind, connectivity, states, checksEnabled, limitedSettled) {
  if (kind === "disconnected") return "none"
  // Ignore stale cached results when the operator has disabled probing.
  if (!checksEnabled) return "unknown"
  if (connectivity === states.Portal) return "portal"
  // NetworkManager reports Limited for every fresh link until its first probe
  // answers, so it is only an outage once it has held.
  if (connectivity === states.Limited) return limitedSettled ? "limited" : "unknown"
  if (connectivity === states.Full) return "full"
  if (connectivity === states.None) return "none"
  return "unknown"
}

// nf-md-link, the chain phones draw for a hotspot, from the same Material
// family as the row's lock.
var hotspotIcon = "󰌷"

// A captive or limited link keeps the alert glyph: signing in matters more
// than knowing the link is a phone.
function connectionIcon(kind, signalStrength, connectivity, hotspot) {
  var restricted = connectivity === "portal" || connectivity === "limited"
  if (kind === "wifi") return restricted ? "󰤩" : (hotspot ? hotspotIcon : wifiIconFor(signalStrength))
  if (kind === "ethernet") return restricted ? "󰈂" : "󰈀"
  return "󰤮"
}

function formatHeaderSpeed(mbps, fmt) {
  var f = formatter(fmt)
  var v = parseInt(mbps, 10)
  if (!v || v < 0) return ""
  if (v >= 1000) return f(v / 1000, v % 1000 === 0 ? 0 : 1) + "gbit"
  return f(v) + "mbit"
}

function formatHeaderFreq(mhz, fmt) {
  var f = formatter(fmt)
  var v = parseFloat(mhz)
  if (!v) return ""

  if (v >= 2400 && v < 2500) return f(2.4) + "ghz"
  if (v >= 4900 && v < 5925) return f(5) + "ghz"
  if (v >= 5925 && v < 7125) return f(6) + "ghz"
  if (v >= 57000 && v < 71000) return f(60) + "ghz"

  var ghz = v / 1000
  return f(ghz, ghz % 1 === 0 ? 0 : 1) + "ghz"
}

// Wi-Fi band state belongs in the selector section, not beside the hero name.
// Ethernet has no equivalent selector, so keep its negotiated link speed here.
function headerDetail(info, fmt) {
  var value = info || {}
  if (value.type === "ethernet") return formatHeaderSpeed(value.speed || "", fmt)
  return ""
}

function bandLabel(band, tr, fmt) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (band === "auto") return t("network.bandAuto", "Auto")
  if (!band) return ""
  // The band stays the script's "2.4" everywhere else; only the label is
  // written in the language's digits.
  var number = Number(band)
  return (isFinite(number) ? formatter(fmt)(number) : band) + "ghz"
}

// Under Automatic the pills are hidden, so the header carries the live band
// instead -- "WI-FI BAND: 2.4GHZ". Once a band is pinned the pills are on
// screen and say it themselves, so the header drops back to a plain label.
function bandSectionTitle(selected, current, tr, fmt) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (selected !== "auto") return t("network.wifiBand", "WI-FI BAND")

  var label = bandLabel(current, tr, fmt)
  if (label === "") return t("network.wifiBand", "WI-FI BAND")

  return t("network.wifiBandCurrent", "WI-FI BAND: %1").replace("%1", label.toUpperCase())
}

function bandTooltip(band, tr, fmt) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (band === "auto") return t("network.bandAutoTooltip", "Let Wi-Fi pick the band")
  if (!band) return ""
  return t("network.stayOnBand", "Stay on %1").replace("%1", bandLabel(band, tr, fmt))
}

function parseBandStatus(raw) {
  var next = parseKeyValue(raw)
  var tokens = String(next.available || "").split(" ")
  var available = []

  for (var i = 0; i < tokens.length; i++) {
    if (tokens[i] !== "") available.push(tokens[i])
  }

  return {
    band: next.band || "",
    selected: next.selected || "auto",
    available: available
  }
}

function decodeIwSsid(value) {
  var raw = String(value || "")

  try {
    var encoded = ""

    for (var i = 0; i < raw.length; i++) {
      if (raw[i] === "\\" && raw[i + 1] === "x" && /^[0-9a-f]{2}$/i.test(raw.substring(i + 2, i + 4))) {
        var hex = raw.substring(i + 2, i + 4)
        var byte = parseInt(hex, 16)
        encoded += byte < 32 || byte === 127 ? encodeURIComponent(raw.substring(i, i + 4)) : "%" + hex
        i += 3
      } else {
        encoded += encodeURIComponent(raw[i])
      }
    }

    return decodeURIComponent(encoded)
  } catch (error) {
    return raw
  }
}

function parseKeyValue(raw) {
  var next = {}
  var lines = String(raw || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i]
    if (!line) continue
    var idx = line.indexOf("\t")
    if (idx === -1) continue
    var key = line.substring(0, idx)
    var value = line.substring(idx + 1)
    next[key] = key === "ssid" ? decodeIwSsid(value) : value.trim()
  }
  return next
}

// Quickshell's WifiNetwork carries no beacon elements, so hotspot detection
// reads the kernel's cached scan (`iw dev <iface> scan dump -u`). Without -u,
// iw drops the vendor elements this depends on.
//
// Two advertisements count:
// - Apple OUI 00:17:f2 type 0x06 is the Personal Hotspot element. Other
//   Apple types (AirPlay and so on) are ordinary Wi-Fi. Many Android phones,
//   Xiaomi included, send it too.
// - Microsoft OUI 00:50:f2 type 0x11 is the Network Cost element. Its first
//   byte is the cost level: Fixed (0x02) or Variable (0x04) is a portable
//   hotspot; Unknown (0x00) and Unrestricted (0x01) are not.
// Interworking "Chargeable Public" alone is not enough: carrier and venue
// networks send it too.
function vendorElementIsHotspot(oui, bytes) {
  var type = bytes[0]
  if (oui === "00:17:f2") return type === 0x06
  if (oui === "00:50:f2") return type === 0x11 && (bytes[1] === 0x02 || bytes[1] === 0x04)
  return false
}

function hexBytes(text) {
  var bytes = []
  var tokens = String(text || "").trim().split(/\s+/)
  for (var i = 0; i < tokens.length; i++) {
    if (/^[0-9a-f]{2}$/i.test(tokens[i])) bytes.push(parseInt(tokens[i], 16))
  }
  return bytes
}

function scanLineIsHotspot(line) {
  var vendor = line.match(/^\s*Vendor specific: OUI ([0-9a-f:]{8}), data:(.*)$/i)
  if (vendor) return vendorElementIsHotspot(vendor[1].toLowerCase(), hexBytes(vendor[2]))

  // iw names Microsoft's OUI itself and strips the type into the label.
  var ms = line.match(/^\s*MS\/WiFi 0x([0-9a-f]+), data:(.*)$/i)
  if (ms) return vendorElementIsHotspot("00:50:f2", [parseInt(ms[1], 16)].concat(hexBytes(ms[2])))

  return false
}

function parseIwScanDump(raw) {
  var entries = []
  var current = null
  var lines = String(raw || "").split("\n")

  for (var i = 0; i < lines.length; i++) {
    var line = lines[i]
    var bss = line.match(/^BSS ([0-9a-f:]{17})/i)
    if (bss) {
      current = { ssid: "", bssid: bss[1].toLowerCase(), hotspot: false, associated: /-- associated/.test(line) }
      entries.push(current)
      continue
    }
    if (!current) continue

    var ssid = line.match(/^\tSSID: (.*)$/)
    if (ssid) current.ssid = decodeIwSsid(ssid[1])
    else if (scanLineIsHotspot(line)) current.hotspot = true
  }

  return entries
}

// SSID is the only key a Quickshell row has, so one hotspot BSSID marks every
// row with that name.
function hotspotSsids(entries) {
  var ssids = {}
  var list = Array.isArray(entries) ? entries : []
  for (var i = 0; i < list.length; i++) {
    if (list[i].hotspot && list[i].ssid) ssids[list[i].ssid] = true
  }
  return ssids
}

// Own keys only, so a network named "constructor" or "toString" is not taken
// for a hotspot by way of Object.prototype.
function isHotspotSsid(ssids, name) {
  return !!ssids && !!name && Object.prototype.hasOwnProperty.call(ssids, name) && ssids[name] === true
}

// NetworkManager reports "yes (guessed)" when an Android phone sends
// ANDROID_METERED over DHCP, which covers hotspots whose beacon says nothing.
function isMetered(value) {
  return /^yes\b/.test(String(value || "").trim())
}

// The active link is a hotspot when NetworkManager calls it metered or the
// associated BSS advertised itself as one.
function activeLinkIsHotspot(metered, entries) {
  if (isMetered(metered)) return true
  var list = Array.isArray(entries) ? entries : []
  for (var i = 0; i < list.length; i++) {
    if (list[i].associated) return !!list[i].hotspot
  }
  return false
}

// Prints the interface's metering, its active profile and that profile's own
// metered setting as `key\tvalue` lines, then the cached scan for the
// interface in $1. `scan dump` reads what the last scan left behind; it never
// starts one.
var hotspotScanScript =
  "uuid=$(nmcli -g GENERAL.CON-UUID device show \"$1\" 2>/dev/null);" +
  " printf 'metered\\t%s\\n' \"$(nmcli -g GENERAL.METERED device show \"$1\" 2>/dev/null)\";" +
  " printf 'connection\\t%s\\n' \"$uuid\";" +
  " [ -n \"$uuid\" ] && printf 'limit\\t%s\\n' \"$(nmcli -g connection.metered connection show uuid \"$uuid\" 2>/dev/null)\";" +
  " iw dev \"$1\" scan dump -u 2>/dev/null"

function parseHotspotScan(raw) {
  var lines = String(raw || "").split("\n")
  var header = {}
  var i = 0
  for (; i < lines.length && !/^BSS /.test(lines[i]); i++) {
    var tab = lines[i].indexOf("\t")
    if (tab !== -1) header[lines[i].substring(0, tab)] = lines[i].substring(tab + 1).trim()
  }
  var entries = parseIwScanDump(lines.slice(i).join("\n"))
  var metered = header.metered || ""
  return {
    metered: metered,
    connection: header.connection || "",
    limit: header.limit || "",
    ssids: hotspotSsids(entries),
    active: activeLinkIsHotspot(metered, entries)
  }
}

// A hotspot gets NetworkManager's metered flag, the switch other software
// already honors, but only while its profile has no setting of its own: an
// explicit yes or no is the user's and stays.
function shouldLimitHotspot(scan) {
  var value = scan || {}
  return !!value.active && !!value.connection && value.limit === "unknown"
}

// Writes connection.metered ($2) on profile $1 and reapplies it to interface
// $3, so the running link changes without reconnecting. With $4 set, a
// profile that already has its own setting is left alone. The reapply only
// happens while $3 still runs $1: otherwise the saved setting waits for the
// profile's next connection rather than touching another link.
var meteredScript =
  "if [ -n \"$4\" ] && [ \"$(nmcli -g connection.metered connection show uuid \"$1\")\" != unknown ]; then exit 0; fi;" +
  " nmcli connection modify uuid \"$1\" connection.metered \"$2\" || exit;" +
  " [ \"$(nmcli -g GENERAL.CON-UUID device show \"$3\" 2>/dev/null)\" = \"$1\" ] || exit 0;" +
  " nmcli device reapply \"$3\""

function throughputState(previous, next, now) {
  var prev = previous || {}
  var sample = next || {}
  var iface = sample.iface || ""
  var rx = parseFloat(sample.rx_bytes || "0")
  var tx = parseFloat(sample.tx_bytes || "0")
  var previousTime = Number(prev.prevSampleTime || 0)

  if (iface !== (prev.prevIface || "") || previousTime === 0) {
    return {
      prevIface: iface,
      prevRxBytes: rx,
      prevTxBytes: tx,
      prevSampleTime: now,
      downloadRate: 0,
      uploadRate: 0
    }
  }

  var downloadRate = Number(prev.downloadRate || 0)
  var uploadRate = Number(prev.uploadRate || 0)
  var dt = now - previousTime
  if (dt > 0) {
    downloadRate = Math.max(0, (rx - Number(prev.prevRxBytes || 0)) / dt)
    uploadRate = Math.max(0, (tx - Number(prev.prevTxBytes || 0)) / dt)
  }

  return {
    prevIface: iface,
    prevRxBytes: rx,
    prevTxBytes: tx,
    prevSampleTime: now,
    downloadRate: downloadRate,
    uploadRate: uploadRate
  }
}

function pingSampleValue(raw) {
  var value = parseFloat(raw)
  if (!isFinite(value) || value < 0) return null
  return value
}

function appendPingSample(samples, raw, limit) {
  var values = Array.isArray(samples) ? samples.slice() : []

  values.push(pingSampleValue(raw))
  while (values.length > limit) values.shift()

  return values
}

function averagePingLatency(samples, limit) {
  var values = Array.isArray(samples) ? samples : []
  var sampleLimit = Math.max(1, parseInt(limit, 10) || values.length || 1)
  var total = 0
  var count = 0

  for (var i = Math.max(0, values.length - sampleLimit); i < values.length; i++) {
    var value = values[i]
    if (typeof value !== "number" || !isFinite(value) || value < 0) continue
    total += value
    count++
  }

  return count > 0 ? total / count : -1
}

function pingPacketLossPercent(samples) {
  var values = Array.isArray(samples) ? samples : []
  if (values.length === 0) return 0

  var lost = 0
  for (var i = 0; i < values.length; i++) {
    if (values[i] === null) lost++
  }

  return Math.round((lost / values.length) * 100)
}

// Ping and loss only mean something once the internet is reachable. Behind a
// portal, on a limited link or offline every probe is lost by design, so the
// rows read "--" instead of a "Timeout" and "100%" that just restate that.
function internetPingReadable(samples, connectivity) {
  var values = Array.isArray(samples) ? samples : []
  if (connectivity === "portal" || connectivity === "limited" || connectivity === "none") return false
  return values.length > 0
}

function formatPacketLoss(percent, hasSamples, fmt) {
  var f = formatter(fmt)
  if (hasSamples === false) return "--"

  var value = parseInt(percent, 10)
  if (!value || value < 0) return f(0) + "%"
  return f(value) + "%"
}

function pingLatencyState(previous, next, limit, averageLimit) {
  var prev = previous || {}
  var sample = next || {}
  var iface = sample.iface || ""
  var window = Math.max(1, parseInt(limit, 10) || 5)
  var averageWindow = Math.max(1, parseInt(averageLimit, 10) || window)
  var reset = iface === "" || iface !== (prev.pingIface || "")
  var routerSamples = reset ? [] : prev.routerPingSamples
  var internetSamples = reset ? [] : prev.internetPingSamples

  routerSamples = sample.router_ping_ms === undefined ? [] : appendPingSample(routerSamples, sample.router_ping_ms, window)
  internetSamples = sample.internet_ping_ms === undefined ? [] : appendPingSample(internetSamples, sample.internet_ping_ms, window)

  return {
    pingIface: iface,
    routerPingSamples: routerSamples,
    internetPingSamples: internetSamples,
    routerPingLatency: averagePingLatency(routerSamples, averageWindow),
    internetPingLatency: averagePingLatency(internetSamples, averageWindow),
    internetPingPacketLoss: pingPacketLossPercent(internetSamples)
  }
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

function formatRate(bytesPerSec, fmt) {
  return formatBytes(bytesPerSec, fmt) + "/s"
}

// `hasSamples` false means no probe has come back yet, which is different from
// a probe that timed out. The rows stay mounted through that gap and read "--"
// so the grid doesn't reflow a second after the panel opens.
function formatPingLatency(ms, hasSamples, tr, fmt) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var f = formatter(fmt)
  if (hasSamples === false) return "--"

  var value = parseFloat(ms)
  if (!isFinite(value) || value < 0) return t("network.timeout", "Timeout")
  return f(value, value > 0 && value < 10 ? 1 : 0) + " ms"
}

function wifiRow(network, hotspot) {
  if (!network) return null
  // Primitives only: rows become list-model data, so a WifiNetwork here puts a
  // live QObject wrapper in every delegate's var property. NetworkManager churn
  // (scans, AP removals) can destroy the object while a delegate is still
  // incubating, which segfaults quickshell in wrap_slowPath on the dangling
  // wrapper. Callers that need the object resolve it via networkForSsid().
  return {
    connected: !!network.connected,
    known: !!network.known,
    ssid: network.name || "",
    signal: Math.round((network.signalStrength || 0) * 100),
    security: network.security,
    hotspot: !!hotspot
  }
}

// Every listed network's state as one comparable value. A network can connect,
// drop, be saved or be forgotten without the list itself changing.
function wifiStateKey(networks) {
  var list = networks || []
  var keys = []
  for (var i = 0; i < list.length; i++) {
    var n = list[i]
    if (n) keys.push([n.name || "", !!n.connected, !!n.known, !!n.stateChanging, n.security].join("\u001f"))
  }
  return keys.sort().join("\u001e")
}

// `held` is the list on screen, passed while a passphrase is being typed: its
// rows keep their place and their last signal reading, so a scan doesn't
// reshuffle the list (or rebuild it over a signal wobble) under the prompt.
// New networks slot in by signal after them; connected and known still lead,
// so the section headers stay right.
function sortWifiRows(rows, held) {
  var nets = Array.isArray(rows) ? rows.slice() : []
  // No prototype, so an SSID like "hasOwnProperty" is just a key.
  var place = Object.create(null)
  var heldList = Array.isArray(held) ? held : []
  for (var i = 0; i < heldList.length; i++) {
    if (heldList[i]) place[heldList[i].ssid] = i
  }
  nets = nets.map(function(row) {
    if (!(row.ssid in place)) return row
    var copy = {}
    for (var key in row) copy[key] = row[key]
    copy.signal = heldList[place[row.ssid]].signal
    return copy
  })
  nets.sort(function(a, b) {
    if (a.connected !== b.connected) return a.connected ? -1 : 1
    if (a.known !== b.known) return a.known ? -1 : 1
    var aHeld = a.ssid in place
    var bHeld = b.ssid in place
    if (aHeld !== bHeld) return aHeld ? -1 : 1
    if (aHeld) return place[a.ssid] - place[b.ssid]
    return b.signal - a.signal
  })
  return nets
}

function wifiSectionTitle(wifiNetworks, index, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var networks = Array.isArray(wifiNetworks) ? wifiNetworks : []
  if (index < 0 || index >= networks.length) return ""

  var net = networks[index]
  if (!net) return ""

  if (net.known && index === 0) return t("network.knownNetworks", "KNOWN NETWORKS")
  if (!net.known && (index === 0 || (networks[index - 1] && networks[index - 1].known))) return t("network.otherNetworks", "OTHER NETWORKS")
  return ""
}

// OWE (Enhanced Open) encrypts traffic without authenticating the user, so it
// has no credentials to collect. The panel's lock is a credentials-required
// affordance, so OWE should neither show it nor open its attached prompt.
function requiresCredentials(security, openSecurity, oweSecurity) {
  // Only explicit passwordless types bypass the prompt. Unknown security
  // stays credentialed as the conservative fallback.
  return security !== openSecurity && security !== oweSecurity
}

function canForgetNetwork(network) {
  return !!(network && network.known && !network.connected)
}

function networkFailureReason(reason, needsCredentials, reasons, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var r = reasons || {}
  if (needsCredentials && reason === r.NoSecrets) return t("network.passphraseRequired", "Passphrase required")
  if (needsCredentials && reason === r.WifiAuthTimeout) return t("network.wrongPassword", "Wrong password")
  if (reason === r.WifiNetworkLost) return t("network.networkLost", "Network lost")
  if (reason === r.WifiClientDisconnected) return t("network.disconnected", "Disconnected")
  if (reason === r.WifiClientFailed) return t("network.connectionFailed", "Connection failed")
  return t("network.failedToConnect", "Failed to connect")
}

// Whether a failed connect should reopen the passphrase prompt. NoSecrets
// means credentials are missing only for a network that actually uses them.
// An auth timeout on such a network means the saved passphrase is wrong (the
// same profile a first failed attempt leaves behind as "known"), so the user
// needs a chance to re-enter it -- connectWithPsk overwrites the stored PSK on
// submit.
function shouldRepromptPassphrase(reason, needsCredentials, reasons) {
  var r = reasons || {}
  if (!needsCredentials) return false
  return reason === r.NoSecrets || reason === r.WifiAuthTimeout
}

// --- Hotspot (AP-mode internet sharing) helpers ---

// Parses `omarchy-hotspot status` output: "key\tvalue" lines. Values that may
// contain tabs (ssid) are preserved; clients arrives as a JSON array string.
function parseHotspotStatus(raw) {
  var next = {}
  var lines = String(raw || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i]
    if (!line) continue
    var idx = line.indexOf("\t")
    if (idx === -1) continue
    next[line.substring(0, idx)] = line.substring(idx + 1)
  }
  return next
}

// AP bands the adapter reports, e.g. ["2.4"] or ["2.4", "5"]. Derived from
// `iw phy` band presence, which over-approximates AP support, so this is a
// best-effort hint; a card that cannot actually serve a reported band just
// surfaces the real NetworkManager reason when the AP fails.
function hotspotBands(status) {
  var raw = (status && status.ap_bands) || ""
  var bands = String(raw).split(",").map(function(b) { return b.trim() })
  return bands.filter(function(b) { return b !== "" })
}

// The band the panel should select: the profile's current band when the card
// still supports it, else the first supported band (2.4 preferred).
function hotspotDefaultBand(status) {
  var bands = hotspotBands(status)
  if (bands.length === 0) return ""
  var current = (status && status.band) || ""
  if (current !== "" && bands.indexOf(current) !== -1) return current
  if (bands.indexOf("2.4") !== -1) return "2.4"
  return bands[0]
}

function hotspotClients(status) {
  var value = (status && status.clients) || "[]"
  try {
    var parsed = JSON.parse(value)
    return Array.isArray(parsed) ? parsed : []
  } catch (e) {
    return []
  }
}

// formatNumber writes the signal in the language's digits (I18n.formatNumber).
function hotspotClientLabel(client, formatNumber) {
  var c = client || {}
  var mac = String(c.mac || "").toUpperCase()
  var signal = parseInt(c.signal, 10)
  var format = typeof formatNumber === "function" ? formatNumber : String
  if (!mac) return ""
  if (isFinite(signal)) return mac + " \u00b7 " + format(signal) + " dBm"
  return mac
}

// One row per connected client for the panel's list, keyed by MAC.
function hotspotClientRows(clients, formatNumber) {
  var rows = []
  var list = Array.isArray(clients) ? clients : []
  for (var i = 0; i < list.length; i++) {
    var mac = String((list[i] && list[i].mac) || "").toLowerCase()
    if (mac) rows.push({ mac: mac, label: hotspotClientLabel(list[i], formatNumber) })
  }
  return rows
}

// Brings a ListModel-like `model` (count, get, insert, remove, move,
// setProperty) in line with `rows`, matched on `key`. A row that stays keeps
// its delegate, and whatever is animating in it, instead of being rebuilt
// each time a status poll hands over a fresh array.
function syncKeyedRows(model, rows, key) {
  var wanted = []
  var seen = {}
  var list = Array.isArray(rows) ? rows : []
  for (var i = 0; i < list.length; i++) {
    var id = list[i] ? list[i][key] : undefined
    if (id === undefined || id === null || id === "" || seen.hasOwnProperty(id)) continue
    seen[id] = true
    wanted.push(list[i])
  }
  for (var j = model.count - 1; j >= 0; j--) {
    if (!seen.hasOwnProperty(model.get(j)[key])) model.remove(j)
  }
  for (var n = 0; n < wanted.length; n++) {
    var at = -1
    for (var m = n; m < model.count; m++) {
      if (model.get(m)[key] === wanted[n][key]) { at = m; break }
    }
    if (at < 0) {
      model.insert(n, wanted[n])
      continue
    }
    if (at !== n) model.move(at, n, 1)
    var current = model.get(n)
    for (var prop in wanted[n]) {
      if (current[prop] !== wanted[n][prop]) model.setProperty(n, prop, wanted[n][prop])
    }
  }
}

function hotspotCredentialsError(ssid, password, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  if (String(ssid || "").trim() === "") return t("network.hotspotNameRequired", "Enter a hotspot name")
  var length = String(password || "").length
  if (length < 8) return t("network.hotspotPasswordTooShort", "Password needs 8+ characters")
  if (length > 63) return t("network.hotspotPasswordTooLong", "Password can't exceed 63 characters")
  return ""
}

if (typeof module !== "undefined") {
  module.exports = {
    parseNetworkStatus: parseNetworkStatus,
    wifiIconFor: wifiIconFor,
    connectionIcon: connectionIcon,
    connectedSignalStrength: connectedSignalStrength,
    parseActiveApSignal: parseActiveApSignal,
    hotspotIcon: hotspotIcon,
    parseIwScanDump: parseIwScanDump,
    hotspotSsids: hotspotSsids,
    isHotspotSsid: isHotspotSsid,
    isMetered: isMetered,
    activeLinkIsHotspot: activeLinkIsHotspot,
    hotspotScanScript: hotspotScanScript,
    parseHotspotScan: parseHotspotScan,
    shouldLimitHotspot: shouldLimitHotspot,
    meteredScript: meteredScript,
    connectivityState: connectivityState,
    captivePortalUrl: captivePortalUrl,
    formatHeaderSpeed: formatHeaderSpeed,
    formatHeaderFreq: formatHeaderFreq,
    headerDetail: headerDetail,
    bandLabel: bandLabel,
    bandSectionTitle: bandSectionTitle,
    bandTooltip: bandTooltip,
    parseBandStatus: parseBandStatus,
    decodeIwSsid: decodeIwSsid,
    parseKeyValue: parseKeyValue,
    throughputState: throughputState,
    pingLatencyState: pingLatencyState,
    pingPacketLossPercent: pingPacketLossPercent,
    internetPingReadable: internetPingReadable,
    formatPacketLoss: formatPacketLoss,
    formatBytes: formatBytes,
    formatRate: formatRate,
    formatPingLatency: formatPingLatency,
    wifiRow: wifiRow,
    wifiStateKey: wifiStateKey,
    sortWifiRows: sortWifiRows,
    wifiSectionTitle: wifiSectionTitle,
    requiresCredentials: requiresCredentials,
    canForgetNetwork: canForgetNetwork,
    networkFailureReason: networkFailureReason,
    shouldRepromptPassphrase: shouldRepromptPassphrase,
    parseHotspotStatus: parseHotspotStatus,
    hotspotBands: hotspotBands,
    hotspotDefaultBand: hotspotDefaultBand,
    hotspotClients: hotspotClients,
    hotspotClientLabel: hotspotClientLabel,
    hotspotClientRows: hotspotClientRows,
    syncKeyedRows: syncKeyedRows,
    hotspotCredentialsError: hotspotCredentialsError
  }
}
