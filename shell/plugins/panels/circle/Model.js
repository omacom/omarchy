function parseJsonSafe(raw) {
  if (!raw || typeof raw !== "string") return null
  var trimmed = raw.trim()
  if (trimmed === "") return null
  try {
    return JSON.parse(trimmed)
  } catch (e) {
    return null
  }
}

function cleanDnsName(dns) {
  return String(dns || "").trim().replace(/\.+$/, "")
}

function peerAddress(peer) {
  if (!peer) return ""
  if (peer.address) return String(peer.address)
  if (peer.via === "tailscale") return String(peer.tailscale_ip || peer.tailscale_dns || peer.ssh_host || "")
  if (peer.via === "lan") return String(peer.lan_host || peer.ssh_host || "")
  return String(peer.ssh_host || "")
}

// Merge Circle status JSON and generic plugin service states into normalized UI peer rows.
function buildPeers(statusData, serviceStates) {
  var servicePeerInfo = {}
  if (serviceStates && typeof serviceStates === "object") {
    var sIds = Object.keys(serviceStates)
    for (var s = 0; s < sIds.length; s++) {
      var st = serviceStates[sIds[s]]
      if (!st || !st.enabled || !(st.peers instanceof Array)) continue
      for (var k = 0; k < st.peers.length; k++) {
        var sp = st.peers[k]
        if (!sp || !sp.name) continue
        var nm = String(sp.name)
        if (!servicePeerInfo[nm]) {
          servicePeerInfo[nm] = { connected: sp.connected === true }
        } else if (sp.connected === true) {
          servicePeerInfo[nm].connected = true
        }
      }
    }
  }

  var rawPeers = []
  if (statusData && statusData.peers instanceof Array) {
    rawPeers = statusData.peers
  } else if (statusData && statusData.peers && typeof statusData.peers === "object") {
    var keys = Object.keys(statusData.peers).sort()
    for (var idx = 0; idx < keys.length; idx++) {
      var pObj = statusData.peers[keys[idx]]
      if (pObj) {
        var copy = {}
        for (var prop in pObj) copy[prop] = pObj[prop]
        copy.name = keys[idx]
        rawPeers.push(copy)
      }
    }
  }

  var out = []
  for (var j = 0; j < rawPeers.length; j++) {
    var p = rawPeers[j]
    if (!p || !p.name) continue
    var name = String(p.name)
    var svcInfo = servicePeerInfo[name] || null
    var state = String(p.state || "configured")
    var online = state === "online" || state === "reachable" || (svcInfo && svcInfo.connected === true)
    var via = String(p.via || "ssh")
    out.push({
      name: name,
      hostKey: String(p.host_key || ""),
      via: via,
      reach: via === "lan" ? "local" : "anywhere",
      address: peerAddress(p),
      lanHost: String(p.lan_host || ""),
      sshUser: String(p.ssh_user || ""),
      tailscaleDns: String(p.tailscale_dns || ""),
      tailscaleIp: String(p.tailscale_ip || ""),
      state: state,
      online: online
    })
  }
  out.sort(function(a, b) {
    if (a.online !== b.online) return a.online ? -1 : 1
    return a.name.localeCompare(b.name)
  })
  return out
}

// Filter pre-discovered candidates (Tailscale + Avahi .local) against existing Circle peers.
function filterDiscoveredCandidates(discovered, existingPeers) {
  if (!(discovered instanceof Array)) return []
  var existingAddrs = {}
  if (existingPeers instanceof Array) {
    for (var i = 0; i < existingPeers.length; i++) {
      var ep = existingPeers[i]
      if (!ep) continue
      if (ep.address) existingAddrs[String(ep.address).toLowerCase()] = true
      if (ep.lanHost) existingAddrs[String(ep.lanHost).toLowerCase()] = true
      if (ep.tailscaleIp) existingAddrs[String(ep.tailscaleIp).toLowerCase()] = true
      if (ep.tailscaleDns) existingAddrs[cleanDnsName(ep.tailscaleDns).toLowerCase()] = true
    }
  }
  var out = []
  for (var j = 0; j < discovered.length; j++) {
    var c = discovered[j]
    if (!c || !c.name || !c.target) continue
    var ip = String(c.ip || "").toLowerCase()
    var tgt = String(c.target).toLowerCase()
    // A port other than 22 is part of the target, but not of what a peer is known by.
    if ((ip && existingAddrs[ip]) || existingAddrs[tgt] || existingAddrs[String(c.hostName || "").toLowerCase()]) continue
    out.push({
      name: String(c.name),
      hostName: String(c.hostName || c.name),
      target: String(c.target),
      ip: String(c.ip || ""),
      subtitle: String(c.subtitle || c.ip || c.target),
      via: String(c.via || "ssh"),
      reach: String(c.reach || (c.via === "lan" ? "local" : "anywhere"))
    })
  }
  return out
}

function servicePlugins(plugins) {
  if (!(plugins instanceof Array)) return []
  var out = []
  for (var i = 0; i < plugins.length; i++) {
    var pl = plugins[i]
    if (pl && pl.service) out.push(pl)
  }
  return out
}

function actionsForPeer(plugins, peer) {
  if (!(plugins instanceof Array) || !peer) return []
  var out = []
  for (var i = 0; i < plugins.length; i++) {
    var pl = plugins[i]
    if (!pl) continue
    if (!(pl.command instanceof Array) || pl.command.length === 0) continue
    if (pl.onlineOnly !== false && !canOpen(peer)) continue
    out.push(pl)
  }
  return out
}

function expandPluginCommand(command, peer) {
  if (!(command instanceof Array) || command.length === 0) return []
  var peerName = peer ? String(peer.name || "") : ""
  var peerAddr = peer ? String(peer.address || "") : ""
  var peerUser = peer ? String(peer.sshUser || "") : ""
  var out = []
  for (var i = 0; i < command.length; i++) {
    var arg = String(command[i])
      .replace(/%peer%/g, peerName)
      .replace(/%address%/g, peerAddr)
      .replace(/%user%/g, peerUser)
    out.push(arg)
  }
  return out
}

// Whether there's any point in opening something on it. A plain SSH machine says
// nothing about being there until it's asked.
function canOpen(peer) {
  return !!peer && (peer.online || peer.state === "configured")
}

function peerProblem(peer, t) {
  if (!peer || peer.online) return ""
  if (peer.reach === "local") return t("circle.lanOnly")
  return peer.state === "offline" ? t("circle.offline") : ""
}

// A line from omarchy-circle-usage: "<CPU %> <available KB>".
function parseUsage(line) {
  var match = /^(\d+) (\d+)$/.exec(line)
  return match ? { cpu: Number(match[1]), memoryLeft: Number(match[2]) / 1024 / 1024 } : null
}

function usageText(usage, separator, t, formatNumber) {
  if (!usage) return ""
  return t("circle.cpu").arg(formatNumber(usage.cpu)) + separator
    + t("circle.memoryLeft").arg(formatNumber(usage.memoryLeft, usage.memoryLeft < 10 ? 1 : 0))
}

function peerMenuOptions(peer) {
  if (!peer) return []
  var options = []
  var values = [peer.name, peer.tailscaleDns, peer.tailscaleIp, peer.lanHost, peer.address]
  for (var i = 0; i < values.length; i++) {
    if (values[i] && values.indexOf(values[i]) === i) options.push({ kind: "copy", label: values[i] })
  }
  options.push({ kind: "remove", label: "" })
  return options
}

function heroMetaText(peers, t, tn, formatNumber) {
  var peerCount = peers.length
  var onlineCount = peers.filter(function(peer) { return peer.online }).length
  if (peerCount === 0) return t("circle.noMachinesMeta")
  var countLabel = tn("circle.machinesCount", peerCount).arg(formatNumber(peerCount))
  if (onlineCount === peerCount) return countLabel + " · " + t("circle.allOnline")
  if (onlineCount === 0 && peers.some(canOpen)) return countLabel
  if (onlineCount === 0) return countLabel + " · " + t("circle.noneOnline")
  return countLabel + " · " + t("circle.someOnline").arg(formatNumber(onlineCount))
}

function conciseError(raw, fallback) {
  var text = String(raw || "").trim()
  if (text === "") return fallback
  var lines = text.split(/\r?\n/)
  for (var i = lines.length - 1; i >= 0; i--) {
    var line = lines[i].trim()
    if (line === "") continue
    line = line.replace(/^omarchy-circle-[a-z-]+:\s*/i, "")
    if (line.length > 96) line = line.slice(0, 95) + "…"
    return line
  }
  return fallback
}

if (typeof module !== "undefined" && module.exports) {
  module.exports = {
    parseJsonSafe: parseJsonSafe,
    cleanDnsName: cleanDnsName,
    peerAddress: peerAddress,
    buildPeers: buildPeers,
    filterDiscoveredCandidates: filterDiscoveredCandidates,
    servicePlugins: servicePlugins,
    actionsForPeer: actionsForPeer,
    expandPluginCommand: expandPluginCommand,
    canOpen: canOpen,
    peerProblem: peerProblem,
    parseUsage: parseUsage,
    usageText: usageText,
    peerMenuOptions: peerMenuOptions,
    heroMetaText: heroMetaText,
    conciseError: conciseError
  }
}
