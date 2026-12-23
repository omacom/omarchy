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
  // A hotspot is the machine serving clients, not joining a network, so the
  // signal bars say nothing; the access-point glyph does.
  if (kind === "hotspot") return "󰀃"
  // Cellular has no separate blocked glyph yet; the signal bars stand in
  // either way, and the hero meta carries the restriction state.
  if (kind === "wwan") return wwanIconFor(signalStrength)
  return "󰤮"
}

// Cellular signal bars, mirroring wifiIconFor's five steps. ModemManager
// reports percent signal quality on the same 0-100 scale as NM's Wi-Fi
// SIGNAL, so the bucketing carries over unchanged.
function wwanIconFor(strength) {
  var icons = ["󰣽", "󰣴", "󰣶", "󰣸", "󰣺"]
  var index = Math.max(0, Math.min(4, Math.ceil(strength / 20) - 1))
  return icons[index]
}

// ModemManager access-technology names -> the marketing labels people
// expect beside the carrier name.
function accessTechLabel(tech) {
  var value = String(tech || "").toLowerCase()
  if (value === "nr5g" || value === "5gnr" || value === "5g") return "5G"
  if (value === "lte" || value === "lte-a" || value === "4g") return "4G"
  if (value === "umts" || value === "hsdpa" || value === "hsupa" || value === "hspa" || value === "3g") return "3G"
  if (value === "gsm" || value === "edge" || value === "gprs" || value === "2g") return "2G"
  return ""
}

// Output of the wwan probe script (wwanStatusScript): one tab-separated
// `wwan` header line followed by one `profile` line per GSM connection
// profile. Empty input means no modem (or no mmcli) -- the panel then
// reports cellular as simply unavailable.
function parseWwanStatus(raw) {
  var status = {
    available: false,
    state: "",
    signal: -1,
    tech: "",
    operator: "",
    radio: "",
    netdev: "",
    netif: "",
    modems: [],
    profiles: []
  }
  var lines = String(raw || "").replace(/\r?\n+$/, "").split("\n")

  for (var i = 0; i < lines.length; i++) {
    var parts = lines[i].split("\t")
    if (parts[0] === "wwan" && parts.length >= 7) {
      status.available = true
      // NM names the broadband device by its control netdev (cdc-wdm0), but
      // the IP interface carrying the bearer can differ (wwan0); callers
      // relabel details by netif and act on the device by netdev.
      status.modems.push({
        state: parts[1] || "",
        signal: parts[2] !== "" ? parseInt(parts[2], 10) : -1,
        tech: parts[3] || "",
        operator: parts[4] === "--" ? "" : (parts[4] || ""),
        radio: parts[5] || "",
        netdev: parts[6] || "",
        netif: parts[7] || parts[6] || ""
      })
    } else if (parts[0] === "profile" && parts.length >= 4) {
      status.profiles.push({
        name: parts[1] || "",
        uuid: parts[2] || "",
        active: parts[3] === "yes",
        device: parts[4] || ""
      })
    }
  }

  status.profiles.sort(function(a, b) { return a.active === b.active ? 0 : (a.active ? -1 : 1) })

  // Mirror one modem into the top-level fields for single-modem callers: the
  // modem holding an active profile wins, then a connected modem, then the
  // first header. Profiles carry their own device for per-modem actions.
  var primary = null
  for (var m = 0; m < status.modems.length && !primary; m++) {
    var cand = status.modems[m]
    for (var p = 0; p < status.profiles.length; p++) {
      if (status.profiles[p].active && (status.profiles[p].device === cand.netdev || status.profiles[p].device === cand.netif)) {
        primary = cand
        break
      }
    }
  }
  if (!primary) {
    for (var c = 0; c < status.modems.length; c++) {
      if (status.modems[c].state === "connected") { primary = status.modems[c]; break }
    }
  }
  if (!primary && status.modems.length > 0) primary = status.modems[0]
  if (primary) {
    status.state = primary.state
    status.signal = primary.signal
    status.tech = primary.tech
    status.operator = primary.operator
    status.radio = primary.radio
    status.netdev = primary.netdev
    status.netif = primary.netif
  }
  return status
}

// The modem whose bearer/control interface is `iface`, or null. Used to
// relabel the routed interface even when a secondary modem carries it.
function wwanModemForInterface(wwan, iface) {
  var value = wwan || {}
  if (!iface) return null
  var mods = Array.isArray(value.modems) && value.modems.length > 0
    ? value.modems
    : (value.available ? [value] : [])
  for (var i = 0; i < mods.length; i++) {
    var m = mods[i]
    if (m.netif === iface || m.netdev === iface) return m
  }
  return null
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
// Ethernet has no equivalent selector, so keep its negotiated link speed here;
// cellular shows its access technology and signal instead.
function headerDetail(info, fmt) {
  var value = info || {}
  if (value.type === "ethernet") return formatHeaderSpeed(value.speed || "", fmt)
  if (value.type === "wwan") return wwanDetail(value)
  return ""
}

// "4G · 68%" beside the hero name -- the access technology is the cellular
// equivalent of the wired link speed that rides the header there. The fields
// are pinned onto `info` by the panel when the routed interface is the modem.
function wwanDetail(value) {
  var parts = []
  var tech = accessTechLabel(value.wwan_tech) || String(value.wwan_tech || "").toUpperCase()
  if (tech) parts.push(tech)
  if (value.wwan_signal !== undefined && value.wwan_signal >= 0) parts.push(value.wwan_signal + "%")
  return parts.join(" · ")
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

// One-shot cellular probe.
// mmcli carries per-modem truth (registration, signal quality, access
// technology, operator); nmcli carries the radio kill switch, control
// devices and GSM connection profiles. Emits one `wwan` header per modem device (matched to its mmcli object by
// primary port or port list) and one `profile` line per GSM connection with
// its NM device on column 5, so multi-modem actions never target another
// modem's device. LC_ALL=C pins nmcli's yes/no/enabled vocabulary to English.
// Columns before NAME (UUID,ACTIVE,TYPE,DEVICE) contain no colons, so NAME can
// be the trailing field and only unescapes `\:` without column-shift bugs.
var wwanStatusScript = [
  "export LC_ALL=C",
  "set -u",
  "radio=$(nmcli -t -f wwan radio 2>/dev/null || true)",
  "gsm_devs=$(nmcli -t -f DEVICE,TYPE device 2>/dev/null | awk -F: '$2 == \"gsm\" { print $1 }')",
  "mids=$(mmcli -L 2>/dev/null | sed -n 's#.*/Modem/\\([0-9][0-9]*\\).*#\\1#p' || true)",
  "covered=''",
  "for mid in $mids; do",
  "  m=$(mmcli -J -m \"$mid\" 2>/dev/null || true)",
  "  [ -n \"$m\" ] || continue",
  "  dev=\"\"",
  "  primary=$(printf '%s' \"$m\" | jq -r '.modem.generic[\"primary-port\"] // \"\"' 2>/dev/null || true)",
  "  for gd in $gsm_devs; do",
  "    if [ \"$gd\" = \"$primary\" ] || printf '%s' \"$m\" | jq -e --arg d \"$gd\" 'any(.modem.generic.ports[]?; startswith($d + \" \"))' >/dev/null 2>&1; then dev=\"$gd\"; break; fi",
  "  done",
  "  if [ -z \"$dev\" ]; then dev=\"$primary\"; fi",
  "  [ -n \"$dev\" ] || continue",
  "  netif=$(nmcli -g GENERAL.IP-IFACE device show \"$dev\" 2>/dev/null | head -n 1 || true)",
  "  [ -n \"$netif\" ] || netif=\"$dev\"",
  "  if vals=$(printf '%s' \"$m\" | jq -r '[(.modem.generic.state // \"\"), (.modem.generic[\"signal-quality\"].value // -1), (.modem.generic[\"access-technologies\"][0] // \"\"), ((.modem[\"3gpp\"][\"operator-name\"] // .modem[\"3gpp\"][\"operator-code\"]) // \"\")] | @tsv' 2>/dev/null) && [ -n \"$vals\" ]; then",
  "    printf 'wwan\\t%s\\t%s\\t%s\\t%s\\t%s\\t%s\\t%s\\n' \"$vals\" \"$radio\" \"$dev\" \"$netif\"",
  "  else",
  "    printf 'wwan\\t\\t\\t\\t\\t%s\\t%s\\t%s\\n' \"$radio\" \"$dev\" \"$netif\"",
  "  fi",
  "  covered=\"$covered $dev\"",
  "done",
  "for gd in $gsm_devs; do",
  "  case \" $covered \" in *\" $gd \"*) continue ;; esac",
  "  netif=$(nmcli -g GENERAL.IP-IFACE device show \"$gd\" 2>/dev/null | head -n 1 || true)",
  "  [ -n \"$netif\" ] || netif=\"$gd\"",
  "  printf 'wwan\\t\\t\\t\\t\\t%s\\t%s\\t%s\\n' \"$radio\" \"$gd\" \"$netif\"",
  "done",
  "nmcli -t -f UUID,ACTIVE,TYPE,DEVICE,NAME connection show 2>/dev/null | awk -F: '$3 == \"gsm\" {",
  "  uuid=$1; active=$2; dev=$4; name=$0",
  "  sub(/^[^:]*:[^:]*:[^:]*:[^:]*:/, \"\", name)",
  "  gsub(/\\\\:/, \":\", name)",
  "  printf \"profile\\t%s\\t%s\\t%s\\t%s\\n\", name, uuid, active, dev",
  "}'"
].join("\n")

// One-shot hotspot probe (omarchy-network-hotspot status): plain key/value
// lines naming the AP interface, whether that interface can host an AP, the
// live address/SSID/client count, and whether ufw forwards for it. The script
// prints nothing if nmcli is missing, which parses as simply unavailable.
function parseHotspotStatus(raw) {
  var values = parseKeyValue(raw)
  var clients = parseInt(values.clients, 10)
  return {
    available: values.iface !== undefined,
    active: values.state === "yes",
    iface: values.iface || "",
    address: values.address || "",
    ssid: values.ssid || "",
    // ap=no means the radio cannot host an AP at all, not that it is off.
    apCapable: values.ap === "yes",
    // ufw drops forwarded packets and inbound DHCP/DNS by default. A client
    // needs all three openings only while ufw is enabled; when ufw itself is
    // off (forward=off), none of its rules are blocking clients.
    firewallEnabled: values.forward !== "off",
    forward: values.forward === "yes",
    dhcp: values.dhcp === "yes",
    dns: values.dns === "yes",
    routeIface: values.uplink || "",
    clients: isNaN(clients) ? 0 : clients
  }
}

// True when a client would be stranded: the hotspot is up and ufw is enabled,
// but one of the firewall openings a client needs is missing. Names them in
// the order they are hit so the panel can say what to fix.
function hotspotBlocked(status) {
  var value = status || {}
  if (!value.active || value.firewallEnabled === false) return ""
  var missing = []
  if (!value.dhcp) missing.push("DHCP")
  if (!value.dns) missing.push("DNS")
  if (!value.forward) missing.push("forwarding")
  return missing.join(", ")
}

// Whether the hotspot's clients' traffic reaches the internet through the
// active cellular data bearer. Requires the cellular data connection to be
// connected AND the route to run over its bearer (or a tunnel over it), not
// merely a modem being present on the bus.
function hotspotUplinkIsCellular(status, wwan) {
  var w = wwan || {}
  if (!w.available || w.state !== "connected") return false
  var route = status && status.routeIface
  if (!route) return true
  if (route === w.netif || route === w.netdev) return true
  return /^(tun|tap|utun|tailscale|wg|singbox)/.test(route)
}

// What the hotspot is actually sharing: the active route's uplink, not modem
// presence. Hero meta abbreviates cellular to 4G/5G and wired to Ethernet.
function hotspotRouteIsDeadCellular(status, wwan) {
  var route = status && status.routeIface
  if (!route) return false
  var w = wwan || {}
  if (route === w.netif || route === w.netdev) return true
  return w.available && /^wwan/.test(route)
}

function hotspotEgress(status, wwan, cellularLabel, ethernetLabel) {
  var cl = cellularLabel || "Cellular"
  var el = ethernetLabel || "Ethernet"
  var st = status || {}
  if (hotspotUplinkIsCellular(st, wwan)) return accessTechLabel(wwan.tech) || wwan.operator || cl
  if (hotspotRouteIsDeadCellular(st, wwan)) return ""
  if (st.routeIface) return el
  return ""
}

// The body's Sharing row states the carrier (or wired uplink) in full.
function hotspotCarrier(status, wwan, cellularLabel, ethernetLabel) {
  var cl = cellularLabel || "Cellular"
  var el = ethernetLabel || "Ethernet"
  var st = status || {}
  if (hotspotUplinkIsCellular(st, wwan)) return wwan.operator || cl
  if (hotspotRouteIsDeadCellular(st, wwan)) return ""
  if (st.routeIface) return el
  return ""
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

if (typeof module !== "undefined") {
  module.exports = {
    parseNetworkStatus: parseNetworkStatus,
    connectedSignalStrength: connectedSignalStrength,
    parseActiveApSignal: parseActiveApSignal,
    connectivityState: connectivityState,
    captivePortalUrl: captivePortalUrl,
    wifiIconFor: wifiIconFor,
    connectionIcon: connectionIcon,
    formatHeaderSpeed: formatHeaderSpeed,
    formatHeaderFreq: formatHeaderFreq,
    headerDetail: headerDetail,
    bandLabel: bandLabel,
    bandSectionTitle: bandSectionTitle,
    bandTooltip: bandTooltip,
    parseBandStatus: parseBandStatus,
    decodeIwSsid: decodeIwSsid,
    wwanIconFor: wwanIconFor,
    accessTechLabel: accessTechLabel,
    parseWwanStatus: parseWwanStatus,
    wwanDetail: wwanDetail,
    wwanModemForInterface: wwanModemForInterface,
    wwanStatusScript: wwanStatusScript,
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
    hotspotEgress: hotspotEgress,
    hotspotCarrier: hotspotCarrier,
    hotspotBlocked: hotspotBlocked
  }
}
