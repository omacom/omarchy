// Pure state/model helpers for the Omarchy System Update UI.

var STAGES = [
  { id: "prepare", labelKey: "update.stagePrepare" },
  { id: "packages", labelKey: "update.stagePackages" },
  { id: "migrate", labelKey: "update.stageMigrate" },
  { id: "apps", labelKey: "update.stageApps" },
  { id: "verify", labelKey: "update.stageVerify" }
]

var ANSI_OSC = /\x1b\][^\x07\x1b]*(?:\x07|\x1b\\)/g
var ANSI_CSI = /\x1b\[[0-9;?]*[ -/]*[@-~]/g
var ANSI_CHARSET = /\x1b[()#][A-Za-z0-9]/g
var ANSI_SINGLE = /\x1b[@-Z\\-_]/g
var CTRL_STRIP = /[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]/g

function stripAnsi(raw) {
  return String(raw || "")
    .replace(ANSI_OSC, "")
    .replace(ANSI_CSI, "")
    .replace(ANSI_CHARSET, "")
    .replace(ANSI_SINGLE, "")
    .replace(CTRL_STRIP, "")
}

var MAX_TRANSCRIPT_PARSE_CHARS = 65536

function parseTranscriptLines(raw, maxLines) {
  var limit = maxLines > 0 ? maxLines : 800
  var source = String(raw || "")
  if (source.length > MAX_TRANSCRIPT_PARSE_CHARS) {
    source = source.slice(source.length - MAX_TRANSCRIPT_PARSE_CHARS)
    var firstNl = source.indexOf("\n")
    if (firstNl !== -1) source = source.slice(firstNl + 1)
  }
  var cleaned = stripAnsi(source)
  var rawLines = cleaned.split("\n")
  var out = []
  for (var i = 0; i < rawLines.length; i++) {
    var line = rawLines[i]
    if (line.indexOf("\r") !== -1) {
      var segs = line.split("\r")
      var picked = ""
      for (var j = segs.length - 1; j >= 0; j--) {
        if (segs[j].length > 0) {
          picked = segs[j]
          break
        }
      }
      line = picked
    }
    line = line.replace(/\s+$/, "")
    out.push({
      text: line,
      kind: classifyLine(line)
    })
  }
  while (out.length > 0 && out[out.length - 1].text === "") out.pop()
  if (out.length > limit) out = out.slice(out.length - limit)
  return out
}

function classifyLine(line) {
  var s = String(line || "").trim()
  if (!s) return "normal"
  if (/^(error:|fatal:|!|==> ERROR:|Error:)/i.test(s) || /\bfailed\b/i.test(s) && /^error/i.test(s)) return "error"
  if (/^(warning:|warn:|==> WARNING:)/i.test(s) || /conflict|could not be updated|without a snapshot/i.test(s)) return "warning"
  if (/^(:: |==> )/.test(s)) return "heading"
  if (/^\(\s*\d+\s*\/\s*\d+\s*\)/.test(s)) return "step"
  return "normal"
}

function formatDuration(seconds, tr, formatNumber) {
  var t = typeof tr === "function" ? tr : function(_k, fallback) { return fallback }
  var fmt = typeof formatNumber === "function" ? formatNumber : function(n) { return String(n) }
  var s = Math.max(0, Math.floor(Number(seconds) || 0))
  if (s < 60) return t("update.durationSeconds", "%1s").replace("%1", fmt(s))
  var m = Math.floor(s / 60)
  var rem = s % 60
  if (m < 60) {
    return rem > 0
      ? t("update.durationMinutesSeconds", "%1m %2s").replace("%1", fmt(m)).replace("%2", fmt(rem))
      : t("update.durationMinutes", "%1m").replace("%1", fmt(m))
  }
  var h = Math.floor(m / 60)
  var rm = m % 60
  return t("update.durationHoursMinutes", "%1h %2m").replace("%1", fmt(h)).replace("%2", fmt(rm))
}

function formatAgo(ms, tr, formatNumber) {
  var t = typeof tr === "function" ? tr : function(_k, fallback) { return fallback }
  var fmt = typeof formatNumber === "function" ? formatNumber : function(n) { return String(n) }
  var diff = Math.max(0, Math.floor((Date.now() - Number(ms || 0)) / 1000))
  if (diff < 60) return ""
  if (diff < 3600) return t("update.durationMinutes", "%1m").replace("%1", fmt(Math.floor(diff / 60)))
  if (diff < 86400) return t("update.durationHours", "%1h").replace("%1", fmt(Math.floor(diff / 3600)))
  return t("update.durationDays", "%1d").replace("%1", fmt(Math.floor(diff / 86400)))
}

function formatGiB(bytes, formatNumber) {
  var n = Number(bytes)
  if (!isFinite(n) || n < 0) return ""
  var gib = n / (1024 * 1024 * 1024)
  if (typeof formatNumber === "function") return formatNumber(gib, 1)
  return gib.toFixed(1)
}

function stageGlyph(status, spinFrame, reduceMotion) {
  if (status === "done") return "\u2713"
  if (status === "warning") return "!"
  if (status === "failed") return "\u2717"
  if (status === "running") {
    if (reduceMotion) return "\u25cf"
    var frames = ["\u280b", "\u2819", "\u2839", "\u2838", "\u283c", "\u2834", "\u2826", "\u2827", "\u2807", "\u280f"]
    return frames[Math.abs(Number(spinFrame) || 0) % frames.length]
  }
  return "\u00b7"
}

function hasItems(list) {
  return Array.isArray(list) && list.length > 0
}

function isRunActive(run) {
  return !!run && (run.status === "running" || run.status === "needs_input")
}

// Decided only once the run is over: initramfsWarning can turn true mid-run.
function isUnsafeToReboot(run) {
  return !!run && !isRunActive(run) && (run.bootUnverified === true || run.initramfsWarning === true)
}

// What a run's state shows as, or "" without a run.
function runMode(run) {
  if (!run || !run.status) return ""
  if (isRunActive(run)) {
    if (run.externalCli === true) return "external"
    return run.status === "needs_input" ? "attention" : "running"
  }
  if (isUnsafeToReboot(run)) return "unsafe"
  if (run.status === "failed") return "failed"
  if (run.status !== "complete") return ""
  if (hasItems(run.rebootReasons)) return "reboot"
  return hasItems(run.warnings) ? "warnings" : "done"
}

function hasUpdates(inspect) {
  return !!inspect && (inspect.omarchyAvailable === true || inspect.packageCount > 0 || inspect.devCommits > 0)
}

// "checking" only while an inspect is in flight. The fast inspect never looks
// for packages, so on its own it cannot say the system is up to date.
function derivePendingMode(inspect, inspecting) {
  if (hasUpdates(inspect)) return "ready"
  if (inspecting) return "checking"
  if (!inspect || inspect.fast === true || inspect.checkError === true) return "check_error"
  return "uptodate"
}

// inputs: { runState, inspect, inspecting }
function deriveScreenMode(inputs) {
  var mode = runMode(inputs.runState)
  if (mode !== "") return mode
  if (inputs.inspect && inputs.inspect.diskOk === false) return "blocked"
  return derivePendingMode(inputs.inspect, inputs.inspecting)
}

// Every other end state asks something of the user and stays until acted on.
function shouldAcknowledgeOnClose(mode) {
  return mode === "done"
}

// The controller republishes at least every 5s, so a longer silence means it died.
function isRunStale(runState, nowSec) {
  return isRunActive(runState) && runState.externalCli !== true
    && nowSec - (Number(runState.updatedAt) || 0) > 20
}

// The fast inspect must not drop the package list of a full one, but its disk
// reading is the newer of the two.
function mergeFastInspect(current, fast) {
  if (!current || current.fast === true) return fast
  var merged = {}
  for (var k in current) merged[k] = current[k]
  merged.diskFreeBytes = fast.diskFreeBytes
  merged.diskOk = fast.diskOk
  return merged
}

function deriveBarStatus(updateAvailable, runState) {
  var mode = runMode(runState)
  if (mode === "external") return "running"
  if (mode === "unsafe") return "failed"
  if (mode !== "" && mode !== "done") return mode
  return updateAvailable ? "available" : "none"
}

function stageLabel(stageId, t) {
  if (stageId === "prepare") return t("update.stagePrepare")
  if (stageId === "packages") return t("update.stagePackages")
  if (stageId === "migrate") return t("update.stageMigrate")
  if (stageId === "apps") return t("update.stageApps")
  if (stageId === "verify") return t("update.stageVerify")
  return t("update.stagePackages")
}

function warningMeta(code, t) {
  if (code === "mise") return { label: t("update.warnMise"), cmd: "omarchy update mise" }
  if (code === "aur") return { label: t("update.warnAur"), cmd: "omarchy update aur pkgs" }
  if (code === "snapshot") return { label: t("update.warnSnapshot"), cmd: "" }
  if (code === "initramfs") return { label: t("update.warnInitramfs"), cmd: "" }
  if (code === "boot_unverified") return { label: t("update.warnBootUnverified"), cmd: "" }
  if (code === "migrations") return { label: t("update.warnMigrations"), cmd: "" }
  return { label: t("update.barWarnings"), cmd: "" }
}

function rebootReasonLabel(reason, t) {
  if (reason === "kernel") return t("update.rebootReasonKernel")
  if (reason === "hyprland") return t("update.rebootReasonHyprland")
  return t("update.rebootReasonMarker")
}

function formatPackageRow(pkg, nameWidth, oldWidth) {
  var name = String(pkg && pkg.name || "")
  var oldV = String(pkg && pkg.old || "")
  var newV = String(pkg && pkg.new || "")
  var padName = name + repeatSpaces(Math.max(2, nameWidth - name.length + 2))
  var padOld = oldV + repeatSpaces(Math.max(0, oldWidth - oldV.length))
  return padName + padOld + "  \u2192  " + newV
}

function repeatSpaces(count) {
  var out = ""
  for (var i = 0; i < count; i++) out += " "
  return out
}

function computePackageColumnWidths(packages) {
  var maxName = 14
  var maxOld = 8
  if (!Array.isArray(packages)) return { name: maxName, old: maxOld }
  for (var i = 0; i < packages.length; i++) {
    var nLen = String(packages[i].name || "").length
    var oLen = String(packages[i].old || "").length
    if (nLen > maxName) maxName = Math.min(28, nLen)
    if (oLen > maxOld) maxOld = Math.min(18, oLen)
  }
  return { name: maxName, old: maxOld }
}

function buildDemoScenario(name, nowSec) {
  var now = Number(nowSec) || Math.floor(Date.now() / 1000)
  var samplePackages = [
    { name: "omarchy-dev", old: "4.6.1-1", new: "4.6.2-1" },
    { name: "linux", old: "6.17.1.arch1-1", new: "6.17.2.arch1-1" },
    { name: "hyprland", old: "0.49.0-1", new: "0.49.1-1" },
    { name: "quickshell-git", old: "0.2.0-4", new: "0.2.1-1" },
    { name: "mesa", old: "1:25.1.1-1", new: "1:25.1.2-1" },
    { name: "systemd", old: "257.4-1", new: "257.5-1" },
    { name: "pipewire", old: "1.4.1-1", new: "1.4.2-1" },
    { name: "ghostty", old: "1.1.2-1", new: "1.1.3-1" }
  ]
  var sampleTranscript = [
    "==> Pruning pacman cache (keeping 2 versions)...",
    "==> Creating Snapper snapshot (dev b0009de)...",
    "Snapshot #184 created on root (/).",
    "==> Update Omarchy dev checkout",
    "Fast-forwarding origin/quattro (3 commits: b0009de..f41a2c8)",
    "==> Update signing keys",
    "Keys are correct",
    "==> Update system packages",
    ":: Synchronizing package databases...",
    " omarchy is up to date",
    " core                  118.4 KiB  1240 KiB/s 00:00 [################] 100%",
    " extra                   7.8 MiB  18.2 MiB/s 00:00 [################] 100%",
    ":: Starting full system upgrade...",
    "resolving dependencies...",
    "Packages (18) hyprland-0.49.1-1  linux-6.17.2.arch1-1  omarchy-dev-4.6.2-1",
    "              quickshell-git-0.2.1-1  systemd-257.5-1  mesa-1:25.1.2-1",
    ":: Processing package changes...",
    "( 1/18) upgrading systemd",
    "( 2/18) upgrading mesa",
    "( 3/18) upgrading quickshell-git",
    "( 4/18) upgrading hyprland",
    "(12/18) upgrading linux",
    ":: Running post-transaction hooks...",
    "(1/4) Updating linux initcpios...",
    "==> Image generation successful"
  ]

  var inspect = {
    channel: "dev",
    version: "dev (b0009de)",
    targetVersion: "origin/quattro",
    devCommits: name === "uptodate" ? 0 : 3,
    devUpstream: "origin/quattro",
    omarchyAvailable: name !== "uptodate",
    packageCount: name === "uptodate" ? 0 : samplePackages.length,
    packages: name === "uptodate" ? [] : samplePackages,
    aurInstalled: 2,
    diskFreeBytes: name === "lowdisk" ? 6.4 * 1024 * 1024 * 1024 : 38.6 * 1024 * 1024 * 1024,
    diskRequiredBytes: 10 * 1024 * 1024 * 1024,
    diskOk: name !== "lowdisk",
    snapperStatus: "ready",
    checkedAt: now
  }

  if (name === "ready" || name === "uptodate" || name === "lowdisk" || name === "offline") {
    return {
      inspect: inspect,
      runState: null,
      transcriptLines: parseTranscriptLines(sampleTranscript.slice(0, 8).join("\n"), 400),
      view: "progress"
    }
  }

  var stages = {
    prepare: { status: "done", durationSec: 8, startedAt: now - 47, finishedAt: now - 39 },
    packages: { status: "running", durationSec: 39, startedAt: now - 39, finishedAt: 0 },
    migrate: { status: "pending", durationSec: 0, startedAt: 0, finishedAt: 0 },
    apps: { status: "pending", durationSec: 0, startedAt: 0, finishedAt: 0 },
    verify: { status: "pending", durationSec: 0, startedAt: 0, finishedAt: 0 }
  }

  var runState = null
  var view = "progress"
  if (name === "running" || name === "console") {
    runState = {
      runId: "demo-running",
      status: "running",
      phase: "packages",
      stages: stages,
      counter: { current: 12, total: 18, action: "upgrading", pkg: "linux" },
      ticker: "(12/18) upgrading linux",
      warnings: [],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "none",
      attached: false,
      externalCli: false,
      canAttach: true,
      startedAt: now - 47,
      finishedAt: 0
    }
    if (name === "console") view = "console"
  } else if (name === "attention" || name === "conflict") {
    sampleTranscript.push("looking for conflicting packages...")
    sampleTranscript.push("error: unresolvable package conflicts detected")
    sampleTranscript.push(":: hyprutils-git and hyprutils are in conflict. Remove hyprutils? [y/N]")
    runState = {
      runId: "demo-attention",
      status: "needs_input",
      phase: "packages",
      stages: stages,
      counter: null,
      ticker: ":: hyprutils-git and hyprutils are in conflict. Remove hyprutils? [y/N]",
      warnings: [],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "conflict",
      prompt: {
        id: "demo-p-conflict",
        kind: "confirm",
        source: "conflict",
        question: "hyprutils-git and hyprutils are in conflict. Remove hyprutils?",
        context: [
          "looking for conflicting packages...",
          "A package conflict stopped this upgrade. Running it again so you can answer:"
        ],
        defaultValue: "n",
        options: [
          { key: "y", label: "Yes", value: "y", isDefault: false, destructive: true },
          { key: "n", label: "No", value: "n", isDefault: true, destructive: false }
        ]
      },
      attached: false,
      externalCli: false,
      canAttach: true,
      startedAt: now - 35,
      finishedAt: 0
    }
  } else if (name === "provider") {
    sampleTranscript.push(":: There are 3 providers available for jack:")
    sampleTranscript.push(":: Repository extra")
    sampleTranscript.push("   1) jack2  2) pipewire-jack  3) jack2-dbus")
    sampleTranscript.push("Enter a number (default=1):")
    runState = {
      runId: "demo-provider",
      status: "needs_input",
      phase: "packages",
      stages: stages,
      counter: null,
      ticker: "Enter a number (default=1):",
      warnings: [],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "prompt",
      prompt: {
        id: "demo-p-provider",
        kind: "choice",
        source: "pacman",
        question: "There are 3 providers available for jack:",
        context: [],
        defaultValue: "1",
        options: [
          { key: "1", label: "jack2", repo: "extra", value: "1", isDefault: true, destructive: false },
          { key: "2", label: "pipewire-jack", repo: "extra", value: "2", isDefault: false, destructive: false },
          { key: "3", label: "jack2-dbus", repo: "extra", value: "3", isDefault: false, destructive: false }
        ]
      },
      attached: false,
      externalCli: false,
      canAttach: true,
      startedAt: now - 31,
      finishedAt: 0
    }
  } else if (name === "migration-prompt") {
    runState = {
      runId: "demo-migration-prompt",
      status: "needs_input",
      phase: "migrate",
      stages: {
        prepare: { status: "done", durationSec: 8 },
        packages: { status: "done", durationSec: 42 },
        migrate: { status: "running", durationSec: 5, startedAt: now - 5 },
        apps: { status: "pending", durationSec: 0 },
        verify: { status: "pending", durationSec: 0 }
      },
      counter: null,
      ticker: "Close the browser windows to repair the Copy URL shortcut, then continue",
      warnings: [],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "prompt",
      prompt: {
        id: "demo-p-migration",
        kind: "gum_confirm",
        source: "migration",
        question: "Close the browser windows to repair the Copy URL shortcut, then continue",
        context: ["Running migration (1786643346)"],
        defaultValue: "",
        options: [
          { key: "y", label: "Yes", value: "y", isDefault: false, destructive: false },
          { key: "n", label: "No", value: "n", isDefault: false, destructive: false }
        ]
      },
      attached: false,
      externalCli: false,
      canAttach: true,
      startedAt: now - 55,
      finishedAt: 0
    }
  } else if (name === "external") {
    runState = {
      runId: "demo-external",
      status: "running",
      phase: "",
      stages: {
        prepare: { status: "pending", durationSec: 0 },
        packages: { status: "pending", durationSec: 0 },
        migrate: { status: "pending", durationSec: 0 },
        apps: { status: "pending", durationSec: 0 },
        verify: { status: "pending", durationSec: 0 }
      },
      counter: null,
      ticker: "",
      warnings: [],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "none",
      prompt: null,
      attached: true,
      externalCli: true,
      canAttach: false,
      startedAt: now - 47,
      finishedAt: 0
    }
  } else if (name === "reboot") {
    runState = {
      runId: "demo-reboot",
      status: "complete",
      phase: "verify",
      stages: {
        prepare: { status: "done", durationSec: 8 },
        packages: { status: "done", durationSec: 44 },
        migrate: { status: "done", durationSec: 8 },
        apps: { status: "done", durationSec: 18 },
        verify: { status: "done", durationSec: 6 }
      },
      counter: null,
      ticker: "Boot verification passed",
      warnings: [],
      rebootReasons: ["kernel", "hyprland"],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "none",
      attached: false,
      externalCli: false,
      canAttach: true,
      startedAt: now - 84,
      finishedAt: now
    }
  } else if (name === "warnings" || name === "migrations-deferred") {
    var deferred = name === "migrations-deferred"
    runState = {
      runId: "demo-" + name,
      status: "complete",
      phase: "verify",
      stages: {
        prepare: { status: "done", durationSec: 7 },
        packages: { status: "done", durationSec: 38 },
        migrate: { status: deferred ? "warning" : "done", durationSec: 6 },
        apps: { status: deferred ? "done" : "warning", durationSec: 16 },
        verify: { status: "done", durationSec: 4 }
      },
      counter: null,
      ticker: "Completed with warnings",
      warnings: deferred ? ["migrations"] : ["mise", "aur"],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "none",
      attached: false,
      externalCli: false,
      canAttach: true,
      startedAt: now - 71,
      finishedAt: now
    }
  } else if (name === "failed") {
    sampleTranscript.push("error: failed retrieving file 'linux-6.17.2.arch1-1-x86_64.pkg.tar.zst' from mirror.omarchy.org : Connection timed out")
    sampleTranscript.push("warning: failed to retrieve some files")
    sampleTranscript.push("error: failed to commit transaction (download library error)")
    sampleTranscript.push("Errors occurred, no packages were upgraded.")
    runState = {
      runId: "demo-failed",
      status: "failed",
      phase: "packages",
      failedStage: "packages",
      stages: {
        prepare: { status: "done", durationSec: 8 },
        packages: { status: "failed", durationSec: 16 },
        migrate: { status: "pending", durationSec: 0 },
        apps: { status: "pending", durationSec: 0 },
        verify: { status: "pending", durationSec: 0 }
      },
      counter: null,
      ticker: "error: failed to commit transaction (download library error)",
      warnings: [],
      rebootReasons: [],
      initramfsWarning: false,
      bootUnverified: false,
      attention: "none",
      attached: false,
      externalCli: false,
      canAttach: true,
      tailLines: sampleTranscript.slice(-6),
      startedAt: now - 24,
      finishedAt: now
    }
  } else if (name === "boot-unverified") {
    sampleTranscript.push("Error: Initramfs generation may have failed. Review logs before restart.")
    sampleTranscript.push("The update is not finished: its boot files did not pass verification.")
    runState = {
      runId: "demo-boot-unverified",
      status: "failed",
      phase: "verify",
      failedStage: "verify",
      stages: {
        prepare: { status: "done", durationSec: 7 },
        packages: { status: "warning", durationSec: 35 },
        migrate: { status: "done", durationSec: 8 },
        apps: { status: "done", durationSec: 8 },
        verify: { status: "failed", durationSec: 4 }
      },
      counter: null,
      ticker: "Boot files did not pass verification",
      warnings: ["initramfs"],
      rebootReasons: ["kernel"],
      initramfsWarning: true,
      bootUnverified: true,
      attention: "none",
      attached: false,
      externalCli: false,
      canAttach: true,
      tailLines: sampleTranscript.slice(-5),
      startedAt: now - 62,
      finishedAt: now
    }
  }

  return {
    inspect: inspect,
    runState: runState,
    transcriptLines: parseTranscriptLines(sampleTranscript.join("\n"), 400),
    view: view
  }
}

// i18n: ignore (synthetic demo transition state)
function applyDemoPromptReply(runState, transcriptLines, replyVal) {
  var val = String(replyVal !== undefined ? replyVal : "")
  var nextLines = Array.isArray(transcriptLines) ? transcriptLines.slice() : []
  if (val !== "") nextLines.push({ text: "> " + val, kind: "step" })
  nextLines.push({ text: ":: Continuing update...", kind: "heading" })
  var nextRun = {}
  if (runState && typeof runState === "object") {
    for (var k in runState) nextRun[k] = runState[k]
  }
  nextRun.status = "running"
  nextRun.attention = "none"
  nextRun.prompt = null
  nextRun.ticker = val !== "" ? ("Answered (" + val + ") — continuing update...") : "Continuing update..."
  return { runState: nextRun, transcriptLines: nextLines }
}

if (typeof module !== "undefined") {
  module.exports = {
    STAGES: STAGES,
    stripAnsi: stripAnsi,
    parseTranscriptLines: parseTranscriptLines,
    classifyLine: classifyLine,
    formatDuration: formatDuration,
    formatAgo: formatAgo,
    formatGiB: formatGiB,
    stageGlyph: stageGlyph,
    isRunActive: isRunActive,
    isUnsafeToReboot: isUnsafeToReboot,
    hasUpdates: hasUpdates,
    derivePendingMode: derivePendingMode,
    deriveScreenMode: deriveScreenMode,
    shouldAcknowledgeOnClose: shouldAcknowledgeOnClose,
    isRunStale: isRunStale,
    mergeFastInspect: mergeFastInspect,
    deriveBarStatus: deriveBarStatus,
    stageLabel: stageLabel,
    warningMeta: warningMeta,
    rebootReasonLabel: rebootReasonLabel,
    formatPackageRow: formatPackageRow,
    computePackageColumnWidths: computePackageColumnWidths,
    buildDemoScenario: buildDemoScenario,
    applyDemoPromptReply: applyDemoPromptReply
  }
}
