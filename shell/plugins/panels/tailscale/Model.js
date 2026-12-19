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
//
// A login server signs in to a control server of your own, like Headscale,
// instead of Tailscale's.
function addAccountPlan(userName, loginServer) {
  var user = String(userName || "")
  if (!/^[A-Za-z0-9_][A-Za-z0-9_.-]*$/.test(user)) return null
  var server = normalizeLoginServer(loginServer)
  if (server === null) return null
  var command = ["pkexec", "tailscale", "login", "--operator=" + user, "--accept-routes", "--timeout=5m"]
  if (server !== "") command.push("--login-server=" + server)
  return { command: command }
}

// Bridging a tailnet that no account here uses yet, on Tailscale or on a
// control server of your own.
function addBridgePlan(loginServer) {
  var server = normalizeLoginServer(loginServer)
  if (server === null) return null
  var command = ["omarchy-tailscale-bridge", "add"]
  if (server !== "") command.push("--login-server=" + server)
  return { command: command }
}

// A typed control server: "" for Tailscale's own, the URL with its scheme in
// lower case and no trailing slash, or null when it isn't an http(s) URL with a
// host. A bare host name means https. Quotes and backslashes are refused: the
// bridge saves the URL in the env file systemd reads.
function normalizeLoginServer(value) {
  var server = String(value || "").trim().replace(/\/+$/, "")
  if (server === "") return ""
  var scheme = /^([a-z][a-z0-9+.-]*):\/\//i.exec(server)
  if (scheme) server = scheme[1].toLowerCase() + server.slice(scheme[1].length)
  else server = "https://" + server
  if (!/^https?:\/\/[^\s/?#\\"']+(\/[^\s?#\\"']*)?$/.test(server)) return null
  return server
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
    addBridgePlan: addBridgePlan,
    normalizeLoginServer: normalizeLoginServer,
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
    bridgePeers: bridgePeers
  }
}
