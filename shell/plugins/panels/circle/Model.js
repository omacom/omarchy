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

function shortDnsName(dns) {
  var clean = cleanDnsName(dns)
  if (clean === "") return ""
  return clean.split(".")[0].toLowerCase()
}

function firstIPv4(ips) {
  if (!(ips instanceof Array)) return ""
  for (var i = 0; i < ips.length; i++) {
    var ip = String(ips[i] || "").trim()
    if (/^\d+\.\d+\.\d+\.\d+$/.test(ip)) return ip
  }
  return ips.length > 0 ? String(ips[0] || "").trim() : ""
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
          servicePeerInfo[nm] = {
            connected: Boolean(sp.connected === true),
            status: String(sp.status || "")
          }
        } else if (sp.connected === true) {
          servicePeerInfo[nm].connected = true
          if (sp.status) servicePeerInfo[nm].status = String(sp.status)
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
    var outbound = p.outbound instanceof Array ? p.outbound : []
    var svcInfo = servicePeerInfo[name] || null
    var state = String(p.state || "configured")
    var online = state === "online" || state === "reachable" || (svcInfo && svcInfo.connected === true)
    var attention = state === "auth_failed" || state === "host_key_changed"
    var via = String(p.via || "ssh")
    var reach = String(p.reach || (via === "lan" ? "local" : "anywhere"))
    out.push({
      name: name,
      via: via,
      reach: reach,
      address: peerAddress(p),
      lanHost: String(p.lan_host || ""),
      sshUser: String(p.ssh_user || ""),
      tailscaleDns: String(p.tailscale_dns || ""),
      tailscaleIp: String(p.tailscale_ip || ""),
      cores: Number(p.cores || 0),
      ramGb: Number(p.ram_gb || 0),
      arch: String(p.arch || ""),
      gpu: String(p.gpu || ""),
      state: state,
      online: online,
      attention: attention,
      outbound: outbound,
      pluginStatus: svcInfo ? svcInfo.status : ""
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
  var existingNames = {}
  var existingAddrs = {}
  if (existingPeers instanceof Array) {
    for (var i = 0; i < existingPeers.length; i++) {
      var ep = existingPeers[i]
      if (!ep) continue
      if (ep.name) existingNames[String(ep.name).toLowerCase()] = true
      if (ep.address) existingAddrs[String(ep.address).toLowerCase()] = true
      if (ep.lanHost) existingAddrs[String(ep.lanHost).toLowerCase()] = true
      if (ep.tailscaleIp) existingAddrs[String(ep.tailscaleIp).toLowerCase()] = true
      if (ep.tailscaleDns) {
        existingAddrs[cleanDnsName(ep.tailscaleDns).toLowerCase()] = true
        existingNames[shortDnsName(ep.tailscaleDns)] = true
      }
    }
  }
  var out = []
  for (var j = 0; j < discovered.length; j++) {
    var c = discovered[j]
    if (!c || !c.name || !c.target) continue
    var nm = String(c.name).toLowerCase()
    var ip = String(c.ip || "").toLowerCase()
    var tgt = String(c.target).toLowerCase()
    if (existingNames[nm] || (ip && existingAddrs[ip]) || existingAddrs[tgt]) continue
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
    if (pl && pl.available !== false && pl.service) out.push(pl)
  }
  return out
}

function actionsForPeer(plugins, peer) {
  if (!(plugins instanceof Array) || !peer) return []
  var outbound = peer.outbound instanceof Array ? peer.outbound : []
  var out = []
  for (var i = 0; i < plugins.length; i++) {
    var pl = plugins[i]
    if (!pl || pl.available === false) continue
    if (!(pl.command instanceof Array) || pl.command.length === 0) continue
    if (pl.onlineOnly !== false && !peer.online && peer.state !== "configured") continue
    if (pl.scope && String(pl.scope) !== "" && outbound.indexOf(String(pl.scope)) === -1) continue
    out.push(pl)
  }
  return out
}

function peerTogglesForPeer(plugins, peer) {
  if (!(plugins instanceof Array) || !peer) return []
  var out = []
  for (var i = 0; i < plugins.length; i++) {
    var pl = plugins[i]
    if (!pl || pl.available === false || !pl.peerToggle || !pl.peerToggle.scope) continue
    out.push(pl)
  }
  return out
}

function peerHasScope(peer, scope) {
  if (!peer || !scope) return false
  var outbound = peer.outbound instanceof Array ? peer.outbound : []
  return outbound.indexOf(String(scope)) !== -1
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

function peerMetaText(peer, t) {
  if (!peer) return ""
  if (peer.state === "host_key_changed") return t("circle.hostKeyChanged")
  if (peer.state === "auth_failed") return t("circle.authFailed")
  if (peer.state === "offline") {
    return peer.reach === "local" ? t("circle.lanOnly") : t("circle.offline")
  }

  if (peer.cores > 0) {
    var parts = [peer.cores + "c"]
    if (peer.reach === "local") parts.push(t("circle.lanTag"))
    if (peer.pluginStatus) parts.push(peer.pluginStatus)
    else if (peer.reach !== "local" && peer.address !== "") parts.push(peer.address)
    return parts.join(" · ")
  }

  if (peer.pluginStatus) {
    return peer.reach === "local" ? t("circle.lanTag") + " · " + peer.pluginStatus : peer.pluginStatus
  }

  if (peer.reach === "local") {
    return peer.address !== "" ? (t("circle.lanTag") + " · " + peer.address) : t("circle.lanOnly")
  }
  if (peer.via === "tailscale" && peer.address !== "") return "tailscale · " + peer.address
  return peer.address !== "" ? peer.address : peer.via
}

function heroMetaText(peerCount, onlineCount, t, tn, formatNumber) {
  if (peerCount === 0) return t("circle.noMachinesMeta")
  var countLabel = tn("circle.machinesCount", peerCount).arg(formatNumber(peerCount))
  if (onlineCount === peerCount) return countLabel + " · " + t("circle.allOnline")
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
    shortDnsName: shortDnsName,
    firstIPv4: firstIPv4,
    peerAddress: peerAddress,
    buildPeers: buildPeers,
    filterDiscoveredCandidates: filterDiscoveredCandidates,
    servicePlugins: servicePlugins,
    actionsForPeer: actionsForPeer,
    peerTogglesForPeer: peerTogglesForPeer,
    peerHasScope: peerHasScope,
    expandPluginCommand: expandPluginCommand,
    peerMetaText: peerMetaText,
    heroMetaText: heroMetaText,
    conciseError: conciseError
  }
}
