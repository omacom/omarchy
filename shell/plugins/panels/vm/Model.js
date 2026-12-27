function defaultStatus() {
  return {
    ok: true,
    daemonRunning: false,
    vms: [],
    runningCount: 0,
    stoppedCount: 0,
    pool: { target: 0, ready: 0, warming: 0 },
    host: { memUsedBytes: 0, memTotalBytes: 0 },
    hasBaseImage: false,
    defaultBaseImage: ""
  }
}

function normalizeVM(raw) {
  if (!raw || typeof raw !== "object") return null
  if (raw.pool_standby === true) return null
  var name = String(raw.name || "").trim()
  if (name === "") return null
  var mode = String(raw.mode || (raw.tiny_mode === false ? "full" : "tiny")).toLowerCase()
  if (mode !== "full") mode = "tiny"
  var state = String(raw.state || "stopped").toLowerCase()
  return {
    name: name,
    mode: mode,
    state: state,
    running: state === "running",
    busyState: state === "starting" || state === "stopping",
    memRssBytes: Number(raw.mem_rss_bytes || 0),
    memoryMb: Number(raw.memory_mb || 0),
    cpuPercent: Number(raw.cpu_percent || 0),
    ephemeral: raw.ephemeral === true,
    sshPort: Number(raw.ssh_port || 0),
    tailscaleIp: String(raw.tailscale_ip || "")
  }
}

function stateRank(state) {
  if (state === "running") return 0
  if (state === "starting") return 1
  if (state === "stopping") return 2
  if (state === "paused") return 3
  if (state === "error") return 4
  return 5
}

function sortVMs(list) {
  var copy = Array.isArray(list) ? list.slice() : []
  copy.sort(function(a, b) {
    var ra = stateRank(a.state)
    var rb = stateRank(b.state)
    if (ra !== rb) return ra - rb
    return String(a.name || "").localeCompare(String(b.name || ""))
  })
  return copy
}

function normalizeVMs(rawList) {
  var out = []
  if (!Array.isArray(rawList)) return out
  for (var i = 0; i < rawList.length; i++) {
    var vm = normalizeVM(rawList[i])
    if (vm) out.push(vm)
  }
  return sortVMs(out)
}

function countStates(vms) {
  var running = 0
  var stopped = 0
  for (var i = 0; i < vms.length; i++) {
    if (vms[i].running) running++
    else stopped++
  }
  return { running: running, stopped: stopped }
}

function parsePanelStatus(raw) {
  var text = String(raw || "").trim()
  if (text === "") {
    var empty = defaultStatus()
    empty.ok = false
    return empty
  }
  try {
    var parsed = JSON.parse(text)
    if (Array.isArray(parsed)) {
      // Fallback format from `omamox ls --json` on older binaries.
      var fallbackVms = normalizeVMs(parsed)
      var fallbackCounts = countStates(fallbackVms)
      return {
        ok: true,
        daemonRunning: true,
        vms: fallbackVms,
        runningCount: fallbackCounts.running,
        stoppedCount: fallbackCounts.stopped,
        pool: { target: 0, ready: 0, warming: 0 },
        host: { memUsedBytes: 0, memTotalBytes: 0 },
        hasBaseImage: true,
        defaultBaseImage: ""
      }
    }
    if (!parsed || typeof parsed !== "object") {
      var bad = defaultStatus()
      bad.ok = false
      return bad
    }
    var daemonRunning = parsed.daemon_running === true
    var vms = daemonRunning ? normalizeVMs(parsed.vms) : []
    var counts = countStates(vms)
    var rawPool = parsed.pool && typeof parsed.pool === "object" ? parsed.pool : {}
    var rawHost = parsed.host && typeof parsed.host === "object" ? parsed.host : {}
    var defaultBase = String(parsed.default_base_image || "")
    var hasBase = parsed.has_base_image === true || defaultBase !== ""
    return {
      ok: true,
      daemonRunning: daemonRunning,
      vms: vms,
      runningCount: counts.running,
      stoppedCount: counts.stopped,
      pool: {
        target: Number(rawPool.target || 0),
        ready: Number(rawPool.ready || 0),
        warming: Number(rawPool.warming || 0)
      },
      host: {
        memUsedBytes: Number(rawHost.mem_used_bytes || 0),
        memTotalBytes: Number(rawHost.mem_total_bytes || 0)
      },
      hasBaseImage: hasBase,
      defaultBaseImage: defaultBase
    }
  } catch (e) {
    var failed = defaultStatus()
    failed.ok = false
    return failed
  }
}

function formatBytesCompact(bytes) {
  var n = Number(bytes || 0)
  if (!isFinite(n) || n <= 0) return "0B"
  var gib = 1024 * 1024 * 1024
  var mib = 1024 * 1024
  var kib = 1024
  if (n >= gib) {
    var g = n / gib
    return (g >= 10 ? Math.round(g) : Number(g.toFixed(1))) + "G"
  }
  if (n >= mib) {
    return Math.round(n / mib) + "M"
  }
  if (n >= kib) {
    return Math.round(n / kib) + "K"
  }
  return Math.round(n) + "B"
}

function formatHostMemory(usedBytes, totalBytes) {
  var total = Number(totalBytes || 0)
  if (!isFinite(total) || total <= 0) return ""
  var used = Number(usedBytes || 0)
  if (!isFinite(used) || used < 0) used = 0
  return "RAM " + formatBytesCompact(used) + " / " + formatBytesCompact(total)
}

function modeLabel(mode) {
  return String(mode || "").toLowerCase() === "full" ? "Full" : "Tiny"
}

function vmSubtitle(vm) {
  if (!vm) return ""
  var parts = [modeLabel(vm.mode)]
  if (vm.ephemeral) parts.push("Scratch")
  if (vm.running) {
    if (vm.memRssBytes > 0) parts.push(formatBytesCompact(vm.memRssBytes))
    else if (vm.memoryMb > 0) parts.push(vm.memoryMb + "M")
    else parts.push("Running")
  } else if (vm.state === "starting") {
    parts.push("Starting…")
  } else if (vm.state === "stopping") {
    parts.push("Stopping…")
  } else if (vm.state === "paused") {
    parts.push("Paused")
  } else if (vm.state === "error") {
    parts.push("Error")
  } else {
    parts.push("Stopped")
  }
  return parts.join(" · ")
}

function headerBadge(installed, daemonRunning, runningCount, pool) {
  if (!installed) return "Not installed"
  if (!daemonRunning) return "Daemon off"
  if (pool && pool.ready > 0) return pool.ready + " Warm"
  if (runningCount > 0) return "Running: " + runningCount
  if (pool && pool.warming > 0) return "Warming…"
  return "Idle"
}

function headerMeta(installed, checkedInstall, daemonRunning, runningCount, vmCount, host) {
  if (!checkedInstall) return "Checking status…"
  if (!installed) return "Install omamox to manage VMs"
  if (!daemonRunning) return "Start omamox.service to launch VMs"
  var parts = []
  if (runningCount > 0) parts.push(runningCount + " running")
  else if (vmCount > 0) parts.push(vmCount + (vmCount === 1 ? " instance" : " instances"))
  else parts.push("Ready")
  var mem = host ? formatHostMemory(host.memUsedBytes, host.memTotalBytes) : ""
  if (mem !== "") parts.push(mem)
  return parts.join(" · ")
}

function scratchHint(installed, daemonRunning, hasBaseImage, defaultSubtitle) {
  if (!installed) return "omamox not found in PATH"
  if (!daemonRunning) return "Daemon off — start omamox.service"
  if (!hasBaseImage) return "No base image — seal or import one first"
  return defaultSubtitle
}

function isDaemonOfflineError(text) {
  var value = String(text || "").toLowerCase()
  return value.indexOf("no such file") !== -1
    || value.indexOf("connection refused") !== -1
    || value.indexOf("daemon not running") !== -1
    || value.indexOf("omamox.sock") !== -1
    || value.indexOf("cannot connect") !== -1
}

if (typeof module !== "undefined") {
  module.exports = {
    defaultStatus: defaultStatus,
    normalizeVM: normalizeVM,
    sortVMs: sortVMs,
    parsePanelStatus: parsePanelStatus,
    formatBytesCompact: formatBytesCompact,
    formatHostMemory: formatHostMemory,
    modeLabel: modeLabel,
    vmSubtitle: vmSubtitle,
    headerBadge: headerBadge,
    headerMeta: headerMeta,
    scratchHint: scratchHint,
    isDaemonOfflineError: isDaemonOfflineError
  }
}
