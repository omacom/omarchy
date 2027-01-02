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

function connectivityState(kind, connectivity, states, checksEnabled, limitedSettled, portalIface) {
  if (kind === "disconnected") return "none"
  // Ignore stale cached results when the operator has disabled probing.
  if (!checksEnabled) return "unknown"
  if (connectivity === states.Portal) return "portal"
  // NetworkManager ranks Limited (3) above Portal (2), so on a multi-NIC host
  // with another Limited link global connectivity stays Limited even while one
  // link reports portal. Promote non-Full states when a link reports portal.
  if (connectivity !== states.Full && portalIface) return "portal"
  // NetworkManager reports Limited for every fresh link until its first probe
  // answers, so it is only an outage once it has held.
  if (connectivity === states.Limited) return limitedSettled ? "limited" : "unknown"
  if (connectivity === states.Full) return "full"
  if (connectivity === states.None) return "none"
  return "unknown"
}

function connectionIcon(kind, signalStrength, connectivity) {
  var restricted = connectivity === "portal" || connectivity === "limited"
  if (kind === "wifi") return restricted ? "󰤩" : wifiIconFor(signalStrength)
  if (kind === "ethernet") return restricted ? "󰈂" : "󰈀"
  return "󰤮"
}

// Link rates keep the panel's existing "mbit" / "gbit" form; throughput rates
// beside them use "KB/s" / "MB/s".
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

// The bar badge beside the icon has no room for a unit, so the prefix
// carries it: "720M", "1.2G". Values over 100 drop the decimal (the rate is a
// rounded PHY figure anyway); below it the decimal still says something, as
// with 5.5M. The spelled-out "Mb/s" form stays inside the panel.
// In bytes the badge says "150MB" / "1.5GB": a bare "150M" would read as bits.
function formatLinkSpeed(mbps, fmt, unit) {
  var f = formatter(fmt)
  var v = parseFloat(mbps)
  if (!v || v < 0) return ""
  if (unit === "bytes") {
    var mB = v / 8
    if (mB >= 1000) return f(Math.round(mB / 100) / 10) + "GB"
    return f(mB >= 100 ? Math.floor(mB) : Math.round(mB * 10) / 10) + "MB"
  }
  if (v >= 1000) {
    var g = v / 1000
    return f(g >= 100 ? Math.round(g) : Math.round(g * 10) / 10) + "G"
  }
  return f(v >= 100 ? Math.floor(v) : Math.round(v * 10) / 10) + "M"
}

// One reader for all three link-rate forms: `iw dev <iface> link` prints
// "tx bitrate: 720.5 MBit/s" (rx just above it); `omarchy-network-status
// --verbose` strips the label and emits a bare "1.2 GBit/s"; and a wired
// link's /sys/class/net/<iface>/speed file is a bare number in Mb/s. Unknown
// or unreadable output yields 0, which hides the label.
function parseLinkSpeedSample(raw) {
  var text = String(raw || "")
  var tx = /^[ \t]*tx bitrate:\s*([0-9.]+)\s*([GM])bit\/s/im.exec(text)
  if (tx) {
    var rx = /^[ \t]*rx bitrate:\s*([0-9.]+)\s*([GM])bit\/s/im.exec(text)
    return { mbps: bitrateMbps(tx), rxMbps: rx ? bitrateMbps(rx) : 0 }
  }
  var bare = /^\s*([0-9.]+)\s*([GM])bit\/s/i.exec(text)
  if (bare) return { mbps: bitrateMbps(bare), rxMbps: 0 }
  var wired = parseFloat(text)
  return { mbps: isNaN(wired) || wired <= 0 ? 0 : wired, rxMbps: 0 }
}

function bitrateMbps(match) {
  var value = parseFloat(match[1])
  if (!isFinite(value)) return 0
  return String(match[2]).toUpperCase() === "G" ? value * 1000 : value
}

// Wi-Fi band state belongs in the selector section, not beside the hero name.
// The negotiated rate is a different fact, so it rides on the name for both
// kinds: Ethernet has no band selector at all, and a single-band AP gives Wi-Fi
// no selector either.
function headerDetail(info, fmt, unit) {
  var value = info || {}
  if (value.type === "ethernet") return formatSpeedMbps(value.speed || "", fmt, unit)
  // The verbose sample spells the rate as "720.5 MBit/s"; the bar's parser
  // reads that bare form too, so both paths share one conversion.
  if (value.type === "wifi") return formatSpeedMbps(parseLinkSpeedSample(value.bitrate).mbps, fmt, unit)
  return ""
}

// The panel's speed unit, "bits" (Mb/s, the network convention) or "bytes"
// (MB/s, what a download dialog shows). Anything else reads as bits.
function normalizeSpeedUnit(unit) {
  return unit === "bytes" ? "bytes" : "bits"
}

// A link rate given in Mb/s, written in the chosen unit. Bits keep the
// existing "720 Mb/s" / "1.2 Gb/s" form; bytes divide by 8: "90 MB/s".
function formatSpeedMbps(mbps, fmt, unit) {
  if (normalizeSpeedUnit(unit) === "bits") return formatHeaderSpeed(mbps, fmt)
  var f = formatter(fmt)
  var v = parseFloat(mbps)
  if (!v || v < 0) return ""
  var rounded = v / 8
  rounded = rounded >= 100 ? Math.round(rounded) : Math.round(rounded * 10) / 10
  if (rounded >= 1000) return f(rounded / 1000, 1) + " GB/s"
  if (rounded < 10) return f(rounded, 1) + " MB/s"
  return f(rounded) + " MB/s"
}

// A measured throughput given in bytes/s. Bytes keep the 1024-based "KB/s"
// the panel always showed; bits are decimal, as network rates are: "1.2 Mb/s".
function formatRateIn(bytesPerSec, fmt, unit) {
  if (normalizeSpeedUnit(unit) === "bytes") return formatRate(bytesPerSec, fmt)
  var f = formatter(fmt)
  var b = Number(bytesPerSec) * 8
  if (!isFinite(b) || b < 0) b = 0
  if (b < 1000) return f(Math.round(b)) + " b/s"
  if (b < 1000 * 1000) return f(b / 1000, 1) + " Kb/s"
  if (b < 1000 * 1000 * 1000) return f(b / (1000 * 1000), 1) + " Mb/s"
  return f(b / (1000 * 1000 * 1000), 2) + " Gb/s"
}

// The same fact, sized for the hero name: the unit stays spelled out, so the
// name is the part that elides when room runs out.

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

function wifiRow(network) {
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
    security: network.security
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

// The signal of every listed network as one comparable value: a reading can
// change without the list or any state doing so. `barsOnly` leaves out changes
// too small to show.
function wifiSignalKey(networks, barsOnly) {
  var list = networks || []
  var keys = []
  for (var i = 0; i < list.length; i++) {
    var signal = list[i] ? Math.round((list[i].signalStrength || 0) * 100) : 0
    keys.push(barsOnly ? wifiIconFor(signal) : signal)
  }
  return keys.join(" ")
}

// `held` is the list on screen, passed once its order should stop following
// the signal: its rows keep their place, so a scan doesn't reshuffle the list
// under the pointer or a passphrase prompt. New networks slot in by signal
// after them; connected and known still lead, so the section headers stay right.
// When `pinnedSsid` is set, the rows up to and including it keep their exact
// slots and section membership while refreshing signal live, and every other
// network stays below it until the prompt closes.
function sortWifiRows(rows, held, pinnedSsid) {
  var nets = Array.isArray(rows) ? rows.slice() : []
  var heldList = Array.isArray(held) ? held : []
  // No prototype, so an SSID like "hasOwnProperty" is just a key.
  var place = Object.create(null)
  for (var i = 0; i < heldList.length; i++) {
    if (heldList[i]) place[heldList[i].ssid] = i
  }
  var prefix = []
  if (pinnedSsid && pinnedSsid in place) {
    prefix = heldList.slice(0, place[pinnedSsid] + 1)
    nets = nets.filter(function(row) {
      var index = place[row.ssid]
      if (index === undefined || index >= prefix.length) return true

      // Keep the slot and heading, but let clicks and status labels use the live row.
      var prev = prefix[index]
      prefix[index] = Object.assign({}, row, { sectionKnown: prev.sectionKnown ?? prev.known })
      return false
    })
  }
  nets.sort(function(a, b) {
    if (a.connected !== b.connected) return a.connected ? -1 : 1
    if (a.known !== b.known) return a.known ? -1 : 1
    var aHeld = a.ssid in place
    var bHeld = b.ssid in place
    if (aHeld !== bHeld) return aHeld ? -1 : 1
    if (aHeld) return place[a.ssid] - place[b.ssid]
    return b.signal - a.signal
  })
  return prefix.concat(nets)
}

function wifiSectionTitle(wifiNetworks, index, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  var networks = Array.isArray(wifiNetworks) ? wifiNetworks : []
  if (index < 0 || index >= networks.length) return ""

  var net = networks[index]
  if (!net) return ""

  function inKnownSection(row) { return row.sectionKnown ?? row.known }
  if (inKnownSection(net) && index === 0) return t("network.knownNetworks", "KNOWN NETWORKS")
  if (!inKnownSection(net)) {
    for (var i = 0; i < index; i++) {
      if (networks[i] && !inKnownSection(networks[i])) return ""
    }
    return t("network.otherNetworks", "OTHER NETWORKS")
  }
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

function wifiCredentialValidationError(stderr, tr) {
  var t = typeof tr === "function" ? tr : function(key, english) { return english }
  switch (stderr) {
    case "omarchy-network-wifi: passphrase cannot be empty":
      return t("network.passphraseRequired", "Passphrase required")
    case "omarchy-network-wifi: passphrase cannot contain newlines":
      return t("network.passwordLineBreaks", "Password cannot contain line breaks")
    case "omarchy-network-wifi: Wi-Fi passphrase must be 8-63 characters (or 64 hex characters)":
      return t("network.passphraseLength", "Use 8–63 characters or 64 hex digits")
    default:
      return ""
  }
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
// An auth timeout means the saved passphrase is wrong, and on personal
// WPA3/SAE a wrong passphrase can fail before association and reach
// NetworkManager as WifiNetworkLost ("ssid-not-found"), so reprompt there too
// -- omarchy-network-wifi overwrites the stored PSK on submit. Enterprise
// profiles are excluded from WifiNetworkLost so out-of-range failures do not
// prompt to create a new PEAP profile.
function shouldRepromptPassphrase(reason, needsCredentials, reasons, isEnterprise) {
  var r = reasons || {}
  if (!needsCredentials) return false
  if (reason === r.NoSecrets || reason === r.WifiAuthTimeout) return true
  return !isEnterprise && reason === r.WifiNetworkLost
}

// NetworkManager failures also fail rollcall, even with a working driver.
function parseWifiRollcallMissing(raw) {
  try {
    var report = JSON.parse(raw)
    return Array.isArray(report.checks) && report.checks.some(function(check) {
      return check && check.id === "wifi" && check.result === "fail" && check.reason === "no-interface"
    })
  } catch (e) {
    return false
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    parseNetworkStatus: parseNetworkStatus,
    wifiIconFor: wifiIconFor,
    connectionIcon: connectionIcon,
    connectedSignalStrength: connectedSignalStrength,
    parseActiveApSignal: parseActiveApSignal,
    connectivityState: connectivityState,
    captivePortalUrl: captivePortalUrl,
    formatHeaderSpeed: formatHeaderSpeed,
    formatHeaderFreq: formatHeaderFreq,
    formatLinkSpeed: formatLinkSpeed,
    normalizeSpeedUnit: normalizeSpeedUnit,
    formatSpeedMbps: formatSpeedMbps,
    formatRateIn: formatRateIn,
    parseLinkSpeedSample: parseLinkSpeedSample,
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
    wifiSignalKey: wifiSignalKey,
    sortWifiRows: sortWifiRows,
    wifiSectionTitle: wifiSectionTitle,
    requiresCredentials: requiresCredentials,
    canForgetNetwork: canForgetNetwork,
    wifiCredentialValidationError: wifiCredentialValidationError,
    networkFailureReason: networkFailureReason,
    shouldRepromptPassphrase: shouldRepromptPassphrase,
    parseWifiRollcallMissing: parseWifiRollcallMissing
  }
}
