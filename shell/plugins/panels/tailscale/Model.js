function filterIPv4(ips) {
  var result = []
  if (!ips || typeof ips.length !== "number") return result
  for (var i = 0; i < ips.length; i++) {
    var ip = String(ips[i] || "")
    if (/^100\./.test(ip)) result.push(ip)
  }
  return result
}

function filterIPv6(ips) {
  var result = []
  if (!ips || typeof ips.length !== "number") return result
  for (var i = 0; i < ips.length; i++) {
    var ip = String(ips[i] || "")
    if (/^fd7a:115c:a1e0:/i.test(ip)) result.push(ip)
  }
  return result
}

function cleanDnsName(name) {
  var value = String(name || "")
  return value.charAt(value.length - 1) === "." ? value.slice(0, -1) : value
}

function shortDnsName(name) {
  var clean = cleanDnsName(name)
  if (clean === "") return ""
  return clean.split(".")[0] || clean
}

function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function displayHostName(hostName, dnsName, tr) {
  var host = String(hostName || "")
  if (host !== "" && host.toLowerCase() !== "localhost") return host
  return shortDnsName(dnsName) || host || translator(tr)("tailscale.unknown", "Unknown")
}

function isMullvadHost(name) {
  var value = String(name || "").toLowerCase()
  var suffix = ".mullvad.ts.net"
  return value.length > suffix.length && value.indexOf(suffix) === value.length - suffix.length
}

function isMullvadPeer(peer) {
  var hostName = String((peer && peer.HostName) || "")
  var dnsName = cleanDnsName((peer && peer.DNSName) || "")
  return isMullvadHost(dnsName) || isMullvadHost(hostName)
}

function osIcon(os) {
  var value = String(os || "").toLowerCase()
  if (value === "linux") return "󰍹"
  if (value === "macos" || value === "ios") return "󰀵"
  if (value === "windows") return "󰍲"
  if (value === "android") return "󰀲"
  if (value === "mullvad") return "󰖂"
  return "󰟀"
}

function accountLabel(account, tr) {
  var t = translator(tr)
  if (!account) return t("tailscale.unknownAccount", "Unknown account")
  var nickname = String(account.nickname || "")
  var accountName = String(account.account || "")
  // A nickname that just mirrors the login name adds nothing — prefer the
  // tailnet name so multiple profiles on one account stay distinguishable.
  if (nickname !== "" && nickname !== accountName) return nickname
  if (account.tailnet) return String(account.tailnet)
  if (accountName !== "") return accountName
  return String(account.id || t("tailscale.unknownAccount", "Unknown account"))
}

// In NeedsLogin without an AuthURL (e.g. a node removed from the tailnet or
// logged out), bare `tailscale up` refuses to run whenever any non-default
// setting like Omarchy's `--accept-routes` is saved on the profile. Ask
// tailscaled over its LocalAPI to start interactive login instead, which
// preserves all existing profile preferences.
function interactiveLoginCommand() {
  var script = [
    'sock="${TAILSCALE_SOCKET:-/run/tailscale/tailscaled.sock}"',
    '[[ -S $sock ]] || sock=/var/run/tailscale/tailscaled.sock',
    'api() {',
    '  local body code',
    '  body=$(curl -sS --max-time 5 --unix-socket "$sock" -w $\'\\n%{http_code}\' "$@") || return 1',
    '  code=${body##*$\'\\n\'}',
    '  body=${body%$\'\\n\'*}',
    '  if [[ $code == 2?? ]]; then',
    '    printf \'%s\' "$body"',
    '    return 0',
    '  fi',
    '  [[ -n $body ]] && printf \'%s\\n\' "$body" >&2 || printf \'tailscaled returned HTTP %s\\n\' "$code" >&2',
    '  return 1',
    '}',
    'api -X PATCH -H \'Content-Type: application/json\' -d \'{"WantRunning":true,"WantRunningSet":true,"LoggedOut":false,"LoggedOutSet":true}\' http://local-tailscaled.sock/localapi/v0/prefs >/dev/null || exit 1',
    'api -X POST http://local-tailscaled.sock/localapi/v0/login-interactive >/dev/null || exit 1',
    'end=$((SECONDS + 10))',
    'while (( SECONDS < end )); do',
    '  st=$(api http://local-tailscaled.sock/localapi/v0/status) || exit 1',
    '  { IFS= read -r state; IFS= read -r url; } < <(printf \'%s\' "$st" | jq -r \'.BackendState // "", .AuthURL // ""\')',
    '  if [[ $state == Running ]]; then exit 0; fi',
    '  if [[ $url == http://* || $url == https://* ]]; then printf \'%s\\n\' "$url"; exit 0; fi',
    '  sleep 0.2',
    'done',
    'exit 1'
  ].join("\n")
  return ["bash", "-c", script]
}

function loginPlan(needsLogin, authUrl) {
  var url = String(authUrl || "").trim()
  if (needsLogin === true && /^https?:\/\//.test(url)) {
    return { authUrl: url, command: [] }
  }
  if (needsLogin === true) {
    return { authUrl: "", command: interactiveLoginCommand() }
  }
  return { authUrl: "", command: ["tailscale", "up"] }
}

// `tailscale login` switches tailscaled to a new empty profile whose
// OperatorUser is blank, so running it unprivileged strands the daemon with
// access denied before login starts. Running via pkexec with --operator
// creates the profile already authorized for this user, and --timeout keeps
// an abandoned browser tab from leaving a root process waiting forever.
function addAccountPlan(userName) {
  var user = String(userName || "")
  if (!/^[A-Za-z0-9_][A-Za-z0-9_.-]*$/.test(user)) return null
  return {
    command: ["pkexec", "tailscale", "login", "--operator=" + user, "--accept-routes", "--timeout=5m"]
  }
}

// Connections shown in the panel: every profile in `tailscale switch --list`,
// followed by any standalone bridges whose tailnet is not already a profile.
function connectionRows(accounts, bridges) {
  var rows = []
  var seen = {}
  var list = Array.isArray(accounts) ? accounts : []
  for (var i = 0; i < list.length; i++) {
    var account = list[i]
    if (!account) continue
    rows.push(account)
    var tailnet = String(account.tailnet || "")
    if (tailnet !== "") seen[tailnet] = true
  }
  var bridgeList = Array.isArray(bridges) ? bridges : []
  for (var j = 0; j < bridgeList.length; j++) {
    var bridge = bridgeList[j]
    var bridgeTailnet = bridge ? String(bridge.tailnet || "") : ""
    if (bridgeTailnet === "" || seen[bridgeTailnet]) continue
    seen[bridgeTailnet] = true
    rows.push({
      id: "bridge:" + bridgeTailnet,
      nickname: "",
      tailnet: bridgeTailnet,
      account: "",
      selected: false,
      bridgeOnly: true
    })
  }
  return rows
}

function shellQuote(value) {
  var text = String(value || "")
  if (/^[A-Za-z0-9_@.,:+-]+$/.test(text)) return text
  return "'" + text.replace(/'/g, "'\\''") + "'"
}

// `tailscale set --nickname` only reaches the profile that is currently
// selected, so renaming any other connection has to switch to it, rename,
// and switch back to the profile that was active before. The switch back
// always runs, and the first failure — switch, rename, or the switch back
// itself — is what the command reports, so a successful restoration never
// masks a failed rename.
function renamePlan(accountId, selectedId, nickname) {
  var id = String(accountId || "").trim()
  var name = String(nickname || "").trim()
  if (id === "" || name === "") return null
  var target = String(selectedId || "").trim()
  if (id === target) {
    return { command: ["bash", "-c", "tailscale set --nickname=" + shellQuote(name)] }
  }
  if (target === "") return null
  var script = "r=0; s=0; tailscale switch " + shellQuote(id) + " || r=$?; "
    + "if (( r == 0 )); then tailscale set --nickname=" + shellQuote(name) + " || r=$?; fi; "
    + "tailscale switch " + shellQuote(target) + " || s=$?; (( r == 0 )) && r=$s; exit $r"
  return { command: ["bash", "-c", script] }
}

// Taildrop is a tailnet feature the admin can turn off, so the button for it
// only makes sense when this profile actually carries the capability.
function hasFileSharing(self) {
  var capability = "https://tailscale.com/cap/file-sharing"
  var capMap = (self && self.CapMap) || null
  if (capMap && capMap[capability] !== undefined) return true
  var capabilities = (self && self.Capabilities) || []
  for (var i = 0; i < capabilities.length; i++) {
    if (String(capabilities[i]) === capability) return true
  }
  return false
}

// Tailscale grades every peer itself — offline, wrong owner, an OS without
// Taildrop, no peer API — so take its word when the status carries one, and
// fall back to same-owner for daemons too old to say.
function isTaildropTarget(peer, selfUserId) {
  var target = peer && peer.TaildropTarget
  if (typeof target === "number" && target !== 0) return target === 1
  var owner = String((peer && peer.UserID) || "")
  return owner !== "" && owner === String(selfUserId || "")
}

function peerFromStatus(id, peer, tr) {
  return {
    id: id,
    HostName: displayHostName(peer.HostName, peer.DNSName, tr),
    UserID: String(peer.UserID || ""),
    TaildropTarget: typeof peer.TaildropTarget === "number" ? peer.TaildropTarget : 0,
    DNSName: cleanDnsName(peer.DNSName),
    DisplayName: displayHostName(peer.HostName, peer.DNSName, tr),
    TailscaleIPs: filterIPv4(peer.TailscaleIPs || []),
    TailscaleIPv6: filterIPv6(peer.TailscaleIPs || []),
    Online: peer.Online === true,
    OS: String(peer.OS || ""),
    Tags: peer.Tags || [],
    ExitNodeOption: peer.ExitNodeOption === true,
    ExitNode: peer.ExitNode === true,
    Mullvad: isMullvadPeer(peer)
  }
}

// The machines bridges reach, as machine rows named the way ssh reaches them:
// their MagicDNS name with the bridge's suffix in place of the tailnet's.
// Their Tailscale IPs only answer through the bridge, so rows carry none.
// TaildropTarget is the bridge's own answer to whether it can send them files.
function bridgePeers(bridges) {
  var peers = []
  for (var i = 0; i < (bridges || []).length; i++) {
    var bridge = bridges[i] || {}
    var machines = bridge.machines || []
    for (var j = 0; j < machines.length; j++) {
      var name = shortDnsName(machines[j].DNSName)
      if (name === "") continue
      var peer = peerFromStatus("bridge:" + bridge.suffix + ":" + String(machines[j].id || name), machines[j])
      peer.HostName = name
      peer.DisplayName = name
      peer.DNSName = name + "." + bridge.suffix
      peer.TailnetName = cleanDnsName(machines[j].DNSName)
      peer.WebName = String(machines[j].WebName || "")
      peer.Online = true
      peer.Bridge = String(bridge.tailnet || "")
      peers.push(peer)
    }
  }
  peers.sort(function(a, b) {
    return a.Bridge === b.Bridge ? a.HostName.localeCompare(b.HostName) : a.Bridge.localeCompare(b.Bridge)
  })
  return peers
}

function sliceTableColumn(line, start, end) {
  var text = String(line || "")
  if (start < 0 || start >= text.length) return ""
  if (end < 0) return text.substring(start).trim()
  return text.substring(start, Math.min(end, text.length)).trim()
}

function parseExitNodeList(raw) {
  var lines = String(raw || "").split(/\r?\n/)
  var header = ""
  var headerIndex = -1
  for (var i = 0; i < lines.length; i++) {
    if (/^\s*IP\s+HOSTNAME\s+COUNTRY\s+CITY\s+STATUS\s*$/.test(lines[i])) {
      header = lines[i]
      headerIndex = i
      break
    }
  }
  if (headerIndex === -1) return []

  var ipStart = header.indexOf("IP")
  var hostStart = header.indexOf("HOSTNAME")
  var countryStart = header.indexOf("COUNTRY")
  var cityStart = header.indexOf("CITY")
  var statusStart = header.indexOf("STATUS")
  var byHost = {}

  for (var j = headerIndex + 1; j < lines.length; j++) {
    var line = lines[j]
    if (/^\s*$/.test(line) || /^\s*#/.test(line)) continue

    var ip = sliceTableColumn(line, ipStart, hostStart)
    var host = sliceTableColumn(line, hostStart, countryStart)
    var country = sliceTableColumn(line, countryStart, cityStart)
    var city = sliceTableColumn(line, cityStart, statusStart)
    var status = sliceTableColumn(line, statusStart, -1)
    if (!isMullvadHost(host)) continue

    byHost[host] = {
      id: "mullvad:" + host,
      HostName: host,
      DNSName: host,
      DisplayName: (city && city !== "Any" ? city + ", " : "") + country,
      TailscaleIPs: ip ? [ip] : [],
      TailscaleIPv6: [],
      Online: true,
      OS: "mullvad",
      Tags: [],
      ExitNodeOption: true,
      ExitNode: status !== "" && status !== "-",
      Mullvad: true,
      Country: country,
      City: city,
      Status: status
    }
  }

  var result = []
  for (var hostName in byHost) result.push(byHost[hostName])
  result.sort(function(a, b) {
    var countryCompare = String(a.Country).localeCompare(String(b.Country))
    if (countryCompare !== 0) return countryCompare
    return String(a.DisplayName).localeCompare(String(b.DisplayName))
  })
  return result
}

function mullvadRegionOptions(nodes) {
  var byRegion = {}
  var values = Array.isArray(nodes) ? nodes : []
  for (var i = 0; i < values.length; i++) {
    var node = values[i] || {}
    if (node.Mullvad !== true) continue
    var country = String(node.Country || "").trim()
    var city = String(node.City || "").trim()
    if (country === "") continue
    if (city === "" || city === "Any") continue

    var key = country + "\n" + city
    if (byRegion[key]) continue

    var option = {}
    for (var propertyName in node) option[propertyName] = node[propertyName]
    option.id = "mullvad-region:" + key
    option.DisplayName = city + ", " + country
    option.Country = country
    option.City = city
    option.MullvadRegion = true
    byRegion[key] = option
  }

  var result = []
  for (var name in byRegion) result.push(byRegion[name])
  result.sort(function(a, b) {
    var countryCompare = String(a.Country).localeCompare(String(b.Country))
    if (countryCompare !== 0) return countryCompare
    return String(a.City).localeCompare(String(b.City))
  })
  return result
}

function mullvadCountryOptions(nodes) {
  return mullvadRegionOptions(nodes)
}

// The status poll runs every 30 seconds, so querying tailscaled over its
// LocalAPI Unix socket avoids spawning the Go CLI on every tick. The request
// stays an ordinary HTTP/1.1 request and the socket closes as soon as the
// framed body is complete.
function statusLocalApiPath(fullPeers) {
  return fullPeers ? "/localapi/v0/status" : "/localapi/v0/status?peers=false"
}

function statusLocalApiRequest(fullPeers) {
  return "GET " + statusLocalApiPath(fullPeers) + " HTTP/1.1\r\nHost: local-tailscaled.sock\r\n\r\n"
}

var LOCAL_API_MAX_HEADER_BYTES = 65536
var LOCAL_API_MAX_BODY_BYTES = 32 * 1024 * 1024

// HTTP framing counts UTF-8 bytes while JavaScript strings count UTF-16 code
// units. Consume characters only until maxBytes is reached or the input ends,
// stopping immediately so a partially arrived body never rescans its tail.
// ASCII is one byte, BMP characters are two or three, and a surrogate pair is
// four. A character that would cross maxBytes is reported as a split boundary.
function consumeUtf8Bytes(text, start, maxBytes) {
  var bytes = 0
  var i = start
  var length = text.length
  while (i < length && bytes < maxBytes) {
    var code = text.charCodeAt(i)
    var size = 1
    var units = 1
    if (code < 0x80) {
      size = 1
    } else if (code < 0x800) {
      size = 2
    } else if (code >= 0xD800 && code <= 0xDBFF) {
      if (i + 1 < length) {
        var low = text.charCodeAt(i + 1)
        if (low >= 0xDC00 && low <= 0xDFFF) {
          size = 4
          units = 2
        } else {
          size = 3
        }
      } else {
        size = 3
      }
    } else {
      size = 3
    }
    if (bytes + size > maxBytes) return { next: i, bytes: bytes, split: true }
    bytes += size
    i += units
  }
  return { next: i, bytes: bytes, split: false }
}

function utf8ByteLength(text, start) {
  var bytes = 0
  var i = start
  var length = text.length
  while (i < length) {
    var code = text.charCodeAt(i)
    if (code < 0x80) {
      bytes += 1
      i += 1
    } else if (code < 0x800) {
      bytes += 2
      i += 1
    } else if (code >= 0xD800 && code <= 0xDBFF) {
      if (i + 1 < length) {
        var low = text.charCodeAt(i + 1)
        if (low >= 0xDC00 && low <= 0xDFFF) {
          bytes += 4
          i += 2
          continue
        }
      }
      bytes += 3
      i += 1
    } else {
      bytes += 3
      i += 1
    }
  }
  return bytes
}

// Incremental HTTP/1.1 response parser for tailscaled's LocalAPI. Each feed()
// consumes only the newly arrived text, so a status response split over many
// socket reads costs O(total bytes) instead of reparsing the whole buffer on
// every read. Body bytes are collected as slices in outParts and joined once.
function createLocalApiHttpParser() {
  var state = "headers"
  var final = null
  var headerParts = []
  var headerChars = 0
  var headerBytes = 0
  var headerTail = ""
  var pendingHigh = ""
  var remaining = 0
  var chunkRemaining = 0
  var totalChunkBytes = 0
  var outParts = []
  var lineBuf = ""
  var lineCR = false
  var crlfState = 0
  var trailerBytes = 0
  var totalInput = 0

  function fail() {
    state = "error"
    final = { state: "error" }
    return final
  }

  function complete() {
    state = "done"
    final = { state: "ok", body: outParts.join("") }
    return final
  }

  function parseHeaders(headerText) {
    var lines = headerText.split("\r\n")
    for (var lineIndex = 0; lineIndex < lines.length; lineIndex++) {
      var rawLine = lines[lineIndex]
      if (rawLine.indexOf("\n") !== -1 || rawLine.indexOf("\r") !== -1) return false
    }
    if (!/^HTTP\/1\.[01]\s+200(?:\s|$)/.test(lines[0] || "")) return false

    var tePresent = false
    var teValues = []
    var clPresent = false
    var clValue = -1
    for (var i = 1; i < lines.length; i++) {
      var line = lines[i]
      if (line === "") continue
      var colon = line.indexOf(":")
      if (colon <= 0) return false
      var name = line.slice(0, colon).trim().toLowerCase()
      var value = line.slice(colon + 1).trim()
      if (name === "transfer-encoding") {
        tePresent = true
        teValues.push(value)
      } else if (name === "content-length") {
        if (clPresent) return false
        clPresent = true
        if (value.indexOf(",") !== -1) return false
        if (!/^\d+$/.test(value)) return false
        var parsed = parseInt(value, 10)
        if (!isFinite(parsed) || parsed < 0) return false
        clValue = parsed
      }
    }

    if (tePresent) {
      if (clPresent) return false
      var codings = []
      for (var j = 0; j < teValues.length; j++) {
        var tokens = teValues[j].split(",")
        for (var k = 0; k < tokens.length; k++) {
          var coding = tokens[k].trim().toLowerCase()
          if (coding === "") return false
          codings.push(coding)
        }
      }
      if (codings.length !== 1 || codings[0] !== "chunked") return false
      state = "chunk-size"
      return true
    }

    if (!clPresent) return false
    if (clValue > LOCAL_API_MAX_BODY_BYTES) return false
    remaining = clValue
    state = "content-length"
    return true
  }

  function readLine(text, start) {
    if (lineCR) {
      if (start >= text.length) return { ok: false, incomplete: true }
      if (text.charAt(start) !== "\n") return { ok: false, incomplete: false }
      var completed = lineBuf
      lineBuf = ""
      lineCR = false
      return { ok: true, line: completed, next: start + 1 }
    }
    var lineEnd = text.indexOf("\r\n", start)
    if (lineEnd !== -1) {
      var lineLength = lineEnd - start
      if (lineBuf.length + lineLength > 4096) return { ok: false, incomplete: false }
      var segment = text.slice(start, lineEnd)
      if (segment.indexOf("\n") !== -1 || segment.indexOf("\r") !== -1) return { ok: false, incomplete: false }
      var line = lineBuf + segment
      lineBuf = ""
      return { ok: true, line: line, next: lineEnd + 2 }
    }
    var available = text.length - start
    var pendingCR = available > 0 && text.charCodeAt(text.length - 1) === 13
    var contentLength = available - (pendingCR ? 1 : 0)
    if (lineBuf.length + contentLength > 4096) return { ok: false, incomplete: false }
    var content = text.slice(start, start + contentLength)
    if (content.indexOf("\n") !== -1 || content.indexOf("\r") !== -1) return { ok: false, incomplete: false }
    lineBuf += content
    lineCR = pendingCR
    return { ok: false, incomplete: true }
  }

  function feed(chunk) {
    if (final !== null) return final
    var text = chunk === undefined || chunk === null ? "" : String(chunk)
    if (pendingHigh !== "") {
      text = pendingHigh + text
      pendingHigh = ""
    }
    if (text.length > 0) {
      var lastCode = text.charCodeAt(text.length - 1)
      if (lastCode >= 0xD800 && lastCode <= 0xDBFF) {
        pendingHigh = text.charAt(text.length - 1)
        text = text.slice(0, text.length - 1)
      }
    }
    if (text.indexOf("\uFFFD") !== -1) return fail()
    totalInput += text.length
    if (totalInput > LOCAL_API_MAX_HEADER_BYTES + LOCAL_API_MAX_BODY_BYTES) return fail()

    var pos = 0
    while (true) {
      if (state === "headers") {
        if (text.length === 0) return { state: "incomplete" }
        var scan = headerTail.length > 0 ? headerTail + text : text
        var delimiter = scan.indexOf("\r\n\r\n")
        if (delimiter === -1) {
          headerBytes += utf8ByteLength(text, 0)
          var tail = headerTail + text
          var nextHeaderTail = tail.length > 3 ? tail.slice(tail.length - 3) : tail
          var pendingDelimiterBytes = 0
          if (nextHeaderTail.length >= 3 && nextHeaderTail.slice(nextHeaderTail.length - 3) === "\r\n\r") pendingDelimiterBytes = 3
          else if (nextHeaderTail.length >= 2 && nextHeaderTail.slice(nextHeaderTail.length - 2) === "\r\n") pendingDelimiterBytes = 2
          else if (nextHeaderTail.length >= 1 && nextHeaderTail.charAt(nextHeaderTail.length - 1) === "\r") pendingDelimiterBytes = 1
          if (headerBytes - pendingDelimiterBytes > LOCAL_API_MAX_HEADER_BYTES) return fail()
          headerParts.push(text)
          headerChars += text.length
          headerTail = nextHeaderTail
          return { state: "incomplete" }
        }

        var offset = (headerChars - headerTail.length) + delimiter
        var headerText
        if (offset <= headerChars) {
          headerText = headerParts.join("").slice(0, offset)
        } else {
          headerText = headerParts.join("") + text.slice(0, offset - headerChars)
        }
        if (utf8ByteLength(headerText, 0) > LOCAL_API_MAX_HEADER_BYTES) return fail()
        headerParts = []
        headerChars = 0
        headerBytes = 0
        headerTail = ""
        if (!parseHeaders(headerText)) return fail()

        var bodyText = scan.slice(delimiter + 4)
        pos = text.length - bodyText.length
        if (state === "content-length" && remaining === 0) return complete()
      } else if (state === "content-length") {
        if (remaining === 0) return complete()
        if (pos >= text.length) return { state: "incomplete" }
        var consumed = consumeUtf8Bytes(text, pos, remaining)
        if (consumed.split) return fail()
        if (consumed.next > pos) outParts.push(text.slice(pos, consumed.next))
        remaining -= consumed.bytes
        pos = consumed.next
        if (remaining === 0) return complete()
        return { state: "incomplete" }
      } else if (state === "chunk-size") {
        var sizeLineResult = readLine(text, pos)
        if (!sizeLineResult.ok) {
          if (sizeLineResult.incomplete) return { state: "incomplete" }
          return fail()
        }
        pos = sizeLineResult.next
        var semi = sizeLineResult.line.indexOf(";")
        var hex = (semi === -1 ? sizeLineResult.line : sizeLineResult.line.slice(0, semi)).trim()
        if (!/^[0-9a-fA-F]+$/.test(hex)) return fail()
        var size = parseInt(hex, 16)
        if (!isFinite(size) || size < 0) return fail()
        if (size === 0) {
          trailerBytes = 0
          state = "trailers"
        } else {
          totalChunkBytes += size
          if (totalChunkBytes > LOCAL_API_MAX_BODY_BYTES) return fail()
          chunkRemaining = size
          crlfState = 0
          state = "chunk-data"
        }
      } else if (state === "chunk-data") {
        if (chunkRemaining === 0) {
          crlfState = 0
          state = "chunk-crlf"
          continue
        }
        if (pos >= text.length) return { state: "incomplete" }
        var chunkConsumed = consumeUtf8Bytes(text, pos, chunkRemaining)
        if (chunkConsumed.split) return fail()
        if (chunkConsumed.next > pos) outParts.push(text.slice(pos, chunkConsumed.next))
        pos = chunkConsumed.next
        chunkRemaining -= chunkConsumed.bytes
        if (chunkRemaining > 0) return { state: "incomplete" }
        crlfState = 0
        state = "chunk-crlf"
        continue
      } else if (state === "chunk-crlf") {
        if (pos >= text.length) return { state: "incomplete" }
        if (crlfState === 0) {
          if (text.charAt(pos) !== "\r") return fail()
          crlfState = 1
          pos += 1
        } else {
          if (text.charAt(pos) !== "\n") return fail()
          crlfState = 0
          pos += 1
          lineBuf = ""
          lineCR = false
          state = "chunk-size"
        }
      } else if (state === "trailers") {
        var trailerResult = readLine(text, pos)
        if (!trailerResult.ok) {
          if (trailerResult.incomplete) return { state: "incomplete" }
          return fail()
        }
        pos = trailerResult.next
        if (trailerResult.line === "") return complete()
        var trailerColon = trailerResult.line.indexOf(":")
        if (trailerColon <= 0) return fail()
        var trailerName = trailerResult.line.slice(0, trailerColon)
        if (!/^[!#$%&'*+\-.^_`|~0-9A-Za-z]+$/.test(trailerName)) return fail()
        trailerBytes += utf8ByteLength(trailerResult.line, 0) + 2
        if (trailerBytes > LOCAL_API_MAX_HEADER_BYTES) return fail()
      } else {
        return final || fail()
      }
    }
  }

  return { feed: feed }
}

function parseLocalApiHttpResponse(raw) {
  var parser = createLocalApiHttpParser()
  return parser.feed(String(raw || ""))
}

// message is the IPC status() text, so it stays English.
function parseStatus(raw, tr) {
  var text = String(raw || "").trim()
  if (text === "") return { ok: true, unavailable: true, message: "Disconnected" }

  try {
    var data = JSON.parse(text)
    var backendState = String(data.BackendState || "Unknown")
    var self = data.Self || {}
    var selfIps = filterIPv4(self.TailscaleIPs || data.TailscaleIPs || [])
    var peers = []
    var exitNodes = []
    var rawPeers = data.Peer || {}

    for (var id in rawPeers) {
      var peer = rawPeers[id] || {}
      var normalized = peerFromStatus(id, peer, tr)
      if (normalized.Mullvad) continue
      if (normalized.Online) {
        peers.push(normalized)
        if (normalized.ExitNodeOption) exitNodes.push(normalized)
      }
    }

    peers.sort(function(a, b) {
      return String(a.HostName).localeCompare(String(b.HostName))
    })
    exitNodes.sort(function(a, b) {
      return String(a.HostName).localeCompare(String(b.HostName))
    })

    return {
      ok: true,
      unavailable: false,
      backendState: backendState,
      running: backendState === "Running",
      needsLogin: backendState === "NeedsLogin",
      authUrl: String(data.AuthURL || ""),
      selfName: displayHostName(self.HostName, self.DNSName, tr),
      selfDnsName: cleanDnsName(self.DNSName),
      selfIp: selfIps.length > 0 ? selfIps[0] : "",
      selfUserId: String(self.UserID || ""),
      fileSharing: hasFileSharing(self),
      peers: peers,
      exitNodes: exitNodes
    }
  } catch (e) {
    return { ok: false, unavailable: true, message: "Status error", error: "Failed to parse tailscale status" }
  }
}

function parseAccounts(raw, tr) {
  var text = String(raw || "").trim()
  if (text === "") return { accounts: [], selectedAccountId: "", selectedAccountLabel: "" }

  try {
    var parsed = JSON.parse(text)
    var next = []
    var selected = null
    if (parsed && typeof parsed.length === "number") {
      for (var i = 0; i < parsed.length; i++) {
        var rawAccount = parsed[i] || {}
        var account = {
          id: String(rawAccount.id || rawAccount.ID || ""),
          nickname: String(rawAccount.nickname || rawAccount.Nickname || rawAccount.name || rawAccount.Name || ""),
          tailnet: String(rawAccount.tailnet || rawAccount.Tailnet || ""),
          account: String(rawAccount.account || rawAccount.Account || rawAccount.loginName || rawAccount.LoginName || rawAccount.user || rawAccount.User || ""),
          selected: rawAccount.selected === true || rawAccount.Selected === true
        }
        next.push(account)
        if (account.selected === true) selected = account
      }
    }
    return {
      accounts: next,
      selectedAccountId: selected ? String(selected.id || "") : "",
      selectedAccountLabel: selected ? accountLabel(selected, tr) : ""
    }
  } catch (e) {
    return { accounts: [], selectedAccountId: "", selectedAccountLabel: "" }
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    filterIPv4: filterIPv4,
    filterIPv6: filterIPv6,
    cleanDnsName: cleanDnsName,
    shortDnsName: shortDnsName,
    displayHostName: displayHostName,
    osIcon: osIcon,
    accountLabel: accountLabel,
    loginPlan: loginPlan,
    addAccountPlan: addAccountPlan,
    connectionRows: connectionRows,
    renamePlan: renamePlan,
    hasFileSharing: hasFileSharing,
    isTaildropTarget: isTaildropTarget,
    isMullvadPeer: isMullvadPeer,
    peerFromStatus: peerFromStatus,
    parseExitNodeList: parseExitNodeList,
    mullvadRegionOptions: mullvadRegionOptions,
    mullvadCountryOptions: mullvadCountryOptions,
    parseStatus: parseStatus,
    parseAccounts: parseAccounts,
    bridgePeers: bridgePeers,
    statusLocalApiPath: statusLocalApiPath,
    statusLocalApiRequest: statusLocalApiRequest,
    createLocalApiHttpParser: createLocalApiHttpParser,
    parseLocalApiHttpResponse: parseLocalApiHttpResponse
  }
}
