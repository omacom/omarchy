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

function translator(tr) {
  return tr || function(key, english) { return english }
}

function formatBytesCompact(bytes, fmt) {
  var f = fmt || String
  var n = Number(bytes || 0)
  if (!isFinite(n) || n <= 0) return f(0) + "B"
  var gib = 1024 * 1024 * 1024
  var mib = 1024 * 1024
  var kib = 1024
  if (n >= gib) {
    var g = n / gib
    return f(g >= 10 ? Math.round(g) : Math.round(g * 10) / 10) + "G"
  }
  if (n >= mib) {
    return f(Math.round(n / mib)) + "M"
  }
  if (n >= kib) {
    return f(Math.round(n / kib)) + "K"
  }
  return f(Math.round(n)) + "B"
}

function formatHostMemory(usedBytes, totalBytes, tr, fmt) {
  var total = Number(totalBytes || 0)
  if (!isFinite(total) || total <= 0) return ""
  var used = Number(usedBytes || 0)
  if (!isFinite(used) || used < 0) used = 0
  return translator(tr)("vm.memory", "RAM %1 / %2").replace("%1", formatBytesCompact(used, fmt)).replace("%2", formatBytesCompact(total, fmt))
}

function modeLabel(mode) {
  return String(mode || "").toLowerCase() === "full" ? "Full" : "Tiny"
}

function vmSubtitle(vm, tr, fmt) {
  var t = translator(tr)
  if (!vm) return ""
  var parts = [modeLabel(vm.mode)]
  if (vm.ephemeral) parts.push(t("vm.scratch", "Scratch"))
  if (vm.running) {
    if (vm.memRssBytes > 0) parts.push(formatBytesCompact(vm.memRssBytes, fmt))
    else if (vm.memoryMb > 0) parts.push((fmt || String)(vm.memoryMb) + "M")
    else parts.push(t("vm.running", "Running"))
  } else if (vm.state === "starting") {
    parts.push(t("vm.starting", "Starting…"))
  } else if (vm.state === "stopping") {
    parts.push(t("vm.stopping", "Stopping…"))
  } else if (vm.state === "paused") {
    parts.push(t("vm.paused", "Paused"))
  } else if (vm.state === "error") {
    parts.push(t("vm.error", "Error"))
  } else {
    parts.push(t("vm.stopped", "Stopped"))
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

function headerMeta(installed, checkedInstall, daemonRunning, runningCount, vmCount, host, tr, tn, fmt) {
  var t = translator(tr)
  var f = fmt || String
  if (!checkedInstall) return t("vm.checking", "Checking status…")
  if (!installed) return t("vm.install", "Install omamox to manage VMs")
  if (!daemonRunning) return t("vm.startService", "Start omamox.service to launch VMs")
  var parts = []
  if (runningCount > 0) {
    var running = tn ? tn("vm.runningCount", runningCount) : "%1 running"
    parts.push(running.replace("%1", f(runningCount)))
  } else if (vmCount > 0) {
    var instances = tn ? tn("vm.instanceCount", vmCount) : (vmCount === 1 ? "%1 instance" : "%1 instances")
    parts.push(instances.replace("%1", f(vmCount)))
  } else {
    parts.push(t("vm.ready", "Ready"))
  }
  var mem = host ? formatHostMemory(host.memUsedBytes, host.memTotalBytes, tr, fmt) : ""
  if (mem !== "") parts.push(mem)
  return parts.join(" · ")
}

function scratchHint(installed, daemonRunning, hasBaseImage, defaultSubtitle, tr) {
  var t = translator(tr)
  if (!installed) return t("vm.missing", "omamox not found in PATH")
  if (!daemonRunning) return t("vm.offline", "Daemon off — start omamox.service")
  if (!hasBaseImage) return t("vm.noImage", "No base image — seal or import one first")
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
