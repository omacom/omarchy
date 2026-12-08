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
  if (peer.via === "circle" && peer.circle_ip) return String(peer.circle_ip)
  if (peer.via === "tailscale") return String(peer.tailscale_ip || peer.tailscale_dns || peer.ssh_host || "")
  if (peer.via === "lan") return String(peer.lan_host || peer.ssh_host || "")
  return String(peer.ssh_host || "")
}

// Merge Circle status JSON and Syncthing status JSON into normalized UI peer rows.
function buildPeers(statusData, syncData) {
  var syncByName = {}
  if (syncData && syncData.peers instanceof Array) {
    for (var i = 0; i < syncData.peers.length; i++) {
      var sp = syncData.peers[i]
      if (sp && sp.name) syncByName[String(sp.name)] = sp
    }
  }

  var rawPeers = []
  if (statusData && statusData.peers instanceof Array) {
    rawPeers = statusData.peers
  } else if (statusData && statusData.peers && typeof statusData.peers === "object") {
    var keys = Object.keys(statusData.peers).sort()
    for (var k = 0; k < keys.length; k++) {
      var pObj = statusData.peers[keys[k]]
      if (pObj) {
        var copy = {}
        for (var prop in pObj) copy[prop] = pObj[prop]
        copy.name = keys[k]
        rawPeers.push(copy)
      }
    }
  }

  var out = []
  for (var j = 0; j < rawPeers.length; j++) {
    var p = rawPeers[j]
    if (!p || !p.name) continue
    if (p.kind === "guest") continue
    var name = String(p.name)
    var outbound = p.outbound instanceof Array ? p.outbound : []
    var hasSync = outbound.indexOf("sync") !== -1
    var syncInfo = syncByName[name] || null
    var state = String(p.state || "configured")
    var online = state === "online" || state === "reachable" || (syncInfo && syncInfo.connected === true)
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
      hasSync: hasSync,
      syncPaired: Boolean(syncInfo ? syncInfo.paired : (p.syncthing_id && String(p.syncthing_id) !== "")),
      syncConnected: Boolean(syncInfo && syncInfo.connected === true)
    })
  }
  out.sort(function(a, b) {
    if (a.online !== b.online) return a.online ? -1 : 1
    return a.name.localeCompare(b.name)
  })
  return out
}

// Compute online Linux Tailscale machines that are not yet in Circle.
function buildTailscaleCandidates(tsData, existingPeers) {
  if (!tsData || !tsData.Peer || typeof tsData.Peer !== "object") return []

  var existingNames = {}
  var existingAddrs = {}
  if (existingPeers instanceof Array) {
    for (var i = 0; i < existingPeers.length; i++) {
      var ep = existingPeers[i]
      if (!ep) continue
      if (ep.name) existingNames[String(ep.name).toLowerCase()] = true
      if (ep.address) existingAddrs[String(ep.address).toLowerCase()] = true
      if (ep.tailscaleIp) existingAddrs[String(ep.tailscaleIp).toLowerCase()] = true
      if (ep.tailscaleDns) {
        existingAddrs[cleanDnsName(ep.tailscaleDns).toLowerCase()] = true
        existingNames[shortDnsName(ep.tailscaleDns)] = true
      }
    }
  }

  var selfIp = tsData.Self ? firstIPv4(tsData.Self.TailscaleIPs) : ""
  var selfShort = tsData.Self ? shortDnsName(tsData.Self.DNSName) : ""

  var list = []
  var peerKeys = Object.keys(tsData.Peer)
  for (var j = 0; j < peerKeys.length; j++) {
    var node = tsData.Peer[peerKeys[j]]
    if (!node || node.Online !== true) continue
    if (String(node.OS || "").toLowerCase() !== "linux") continue

    var ip = firstIPv4(node.TailscaleIPs)
    var dns = cleanDnsName(node.DNSName)
    var shortName = shortDnsName(dns) || String(node.HostName || "").toLowerCase()
    if (!shortName || !ip) continue
    if (ip === selfIp || (selfShort && shortName === selfShort)) continue
    if (existingNames[shortName] || existingAddrs[ip.toLowerCase()] || (dns && existingAddrs[dns.toLowerCase()])) continue

    list.push({
      name: shortName,
      hostName: String(node.HostName || shortName),
      dnsName: dns,
      ip: ip,
      target: shortName
    })
  }

  list.sort(function(a, b) { return a.name.localeCompare(b.name) })
  return list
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

function peerMetaText(peer, syncEnabled, syncState, t) {
  if (!peer) return ""
  if (peer.state === "host_key_changed") return t("circle.hostKeyChanged")
  if (peer.state === "auth_failed") return t("circle.authFailed")
  if (!peer.online) {
    return peer.reach === "local" ? t("circle.lanOnly") : t("circle.offline")
  }

  if (peer.cores > 0) {
    var parts = [peer.cores + "c"]
    if (peer.reach === "local") parts.push(t("circle.lanTag"))
    if (syncEnabled && peer.hasSync) {
      if (peer.syncConnected) parts.push(syncState === "syncing" ? t("circle.syncing") : t("circle.synced"))
      else if (peer.syncPaired) parts.push(t("circle.connecting"))
      else parts.push(t("circle.syncOffShort"))
    } else if (!peer.hasSync) {
      parts.push(t("circle.excluded"))
    } else if (peer.reach !== "local" && peer.address !== "") {
      parts.push(peer.address)
    }
    return parts.join(" · ")
  }

  if (peer.reach === "local") {
    return peer.address !== "" ? (t("circle.lanTag") + " · " + peer.address) : t("circle.lanOnly")
  }
  if (peer.via === "tailscale" && peer.address !== "") return "tailscale · " + peer.address
  return peer.address !== "" ? peer.address : peer.via
}

function heroMetaText(peerCount, onlineCount, syncEnabled, syncRunning, syncState, syncError, t) {
  if (syncError) return t("circle.syncthingNotRunning")
  if (!syncEnabled) {
    if (peerCount === 0) return t("circle.fileSharingOff")
    return peerCount === 1
      ? t("circle.oneMachineSharingOff")
      : t("circle.machinesSharingOff").arg(peerCount)
  }
  if (!syncRunning) return t("circle.startingSync")
  var countLabel = peerCount === 1 ? t("circle.oneMachine") : t("circle.machinesCountShort").arg(peerCount)
  if (peerCount === 0) return t("circle.fileSharingOn")
  if (syncState === "syncing" || syncState === "scanning") return countLabel + " · " + t("circle.syncing")
  if (onlineCount < peerCount) {
    var offlineCount = peerCount - onlineCount
    return countLabel + " · " + (offlineCount === 1 ? t("circle.oneOffline") : t("circle.manyOffline").arg(offlineCount))
  }
  return countLabel + " · " + t("circle.synced")
}

function folderStatusText(syncRunning, syncState, needItems, localFiles, t) {
  if (!syncRunning) return t("circle.starting")
  if (syncState === "syncing" && needItems > 0) {
    return needItems === 1 ? t("circle.syncingOneFile") : t("circle.syncingFiles").arg(needItems)
  }
  if (syncState === "scanning") return t("circle.scanning")
  return t("circle.upToDate")
}

function actionsForPeer(plugins, peer) {
  if (!(plugins instanceof Array) || !peer) return []
  var outbound = peer.outbound instanceof Array ? peer.outbound : []
  var out = []
  for (var i = 0; i < plugins.length; i++) {
    var pl = plugins[i]
    if (!pl || pl.available === false) continue
    if (pl.onlineOnly !== false && !peer.online) continue
    if (pl.scope && String(pl.scope) !== "" && outbound.indexOf(String(pl.scope)) === -1) continue
    out.push(pl)
  }
  return out
}

function expandPluginCommand(command, peer, omarchyPath) {
  if (!(command instanceof Array) || command.length === 0 || !peer) return []
  var peerName = String(peer.name || "")
  var peerAddr = String(peer.address || "")
  var peerUser = String(peer.sshUser || "")
  var out = []
  for (var i = 0; i < command.length; i++) {
    var arg = String(command[i])
      .replace(/%peer%/g, peerName)
      .replace(/%address%/g, peerAddr)
      .replace(/%user%/g, peerUser)
    if (i === 0 && omarchyPath && /^omarchy-[a-z0-9-]+$/.test(arg)) {
      arg = String(omarchyPath) + "/bin/" + arg
    }
    out.push(arg)
  }
  return out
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
    buildTailscaleCandidates: buildTailscaleCandidates,
    filterDiscoveredCandidates: filterDiscoveredCandidates,
    peerMetaText: peerMetaText,
    heroMetaText: heroMetaText,
    folderStatusText: folderStatusText,
    actionsForPeer: actionsForPeer,
    expandPluginCommand: expandPluginCommand,
    conciseError: conciseError
  }
}
