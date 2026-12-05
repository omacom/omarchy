// Pure logic of the printer panel: what Service.qml and Panel.qml decide from
// the status status.py prints. No Qt in here, so test/shell.d/printer-test.sh
// runs it under Node.

var MAX_LINE = 65536
// A queue name as an argument: never one a command would read as an option.
var NAME_RE = /^(?!-)[^\x00-\x20\x7f/#]{1,127}$/
var JOB_ID_RE = /^[0-9]{1,9}$/
var TEST_PAGE = "/usr/share/cups/data/default-testpage.pdf"

function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

function pluralizer(tn) {
  return typeof tn === "function" ? tn : function(key, count, forms) { return Number(count) === 1 ? forms.one : forms.other }
}

// Display numbers go through the shell's I18n.formatNumber when QML passes
// it; Node tests leave it out and get plain English digits.
function formatter(fmt) {
  return typeof fmt === "function" ? fmt : function(value) { return String(value) }
}

function fill(text, first, second) {
  var out = String(text).replace("%1", first)
  return second === undefined ? out : out.replace("%2", second)
}

function first(list, test) {
  for (var i = 0; i < list.length; i++) if (test(list[i])) return list[i]
  return null
}

function emptyStatus() {
  return { ok: false, error: "", "default": "", printers: [], jobs: [] }
}

// One line from status.py: the object it holds, or null. Lines are capped far
// below MAX_LINE, so a longer one is not ours.
function parseLine(line) {
  var text = String(line || "")
  if (text.length === 0 || text.length > MAX_LINE) return null
  try {
    var data = JSON.parse(text)
    return data && typeof data === "object" && !Array.isArray(data) ? data : null
  } catch (e) {
    return null
  }
}

// How many printers CUPS has set up, from the /etc/printcap it writes: one
// line each, under a comment that the file is generated.
function printcapQueues(text) {
  return String(text || "").split("\n").filter(function(line) {
    return line.trim() !== "" && line.charAt(0) !== "#"
  }).length
}

function statusFrom(data) {
  var status = emptyStatus()
  if (!data) return status
  status.ok = data.ok === true
  status.error = String(data.error || "")
  status["default"] = String(data["default"] || "")
  status.printers = Array.isArray(data.printers) ? data.printers : []
  status.jobs = Array.isArray(data.jobs) ? data.jobs : []
  return status
}

function boolSetting(value, fallback) {
  if (value === undefined || value === null || value === "") return fallback
  return value === true || value === "true"
}

// ---------- Printers ----------

function findPrinter(printers, name) {
  if (!name) return null
  return first(printers || [], function(p) { return p.name === name })
}

function jobsOf(jobs, printer) {
  if (!printer) return []
  return (jobs || []).filter(function(job) { return job.printer === printer.name })
}

function isLow(marker) {
  return !!marker && marker.level >= 0 && marker.level <= marker.low
}

// Something to act on: a problem the printer reports, or work waiting for a
// printer that is off. Low toner alone is not one.
function needsAttention(printer) {
  if (!printer) return false
  return (printer.problems || []).length > 0 || (printer.status === "offline" && printer.queued > 0)
}

// The printer whose details show. `picked` is the row chosen since the panel
// opened and wins; otherwise a printer that needs attention, is printing or
// has jobs comes before the one chosen last time (`saved`), the default
// printer and the first.
function openPrinter(printers, jobs, picked, saved, defaultName) {
  var list = printers || []
  if (!list.length) return null
  return findPrinter(list, picked)
    || first(list, needsAttention)
    || first(list, function(p) { return p.status === "printing" })
    || first(list, function(p) { return jobsOf(jobs, p).length > 0 })
    || findPrinter(list, saved)
    || findPrinter(list, defaultName)
    || list[0]
}

// Two queues can carry the same description; the queue name tells them apart.
function label(printer, printers) {
  if (!printer) return ""
  var info = String(printer.info || printer.name || "")
  var twin = (printers || []).some(function(other) { return other.name !== printer.name && other.info === printer.info })
  return twin ? info + " (" + printer.name + ")" : info
}

// The bar icon for all printers together: "off" when none can print because
// none is set up or all are off, "paused" when the rest are paused, lit when
// one needs attention.
function barState(printers) {
  var list = printers || []
  var attention = list.some(needsAttention)
  var offline = list.filter(function(p) { return p.status === "offline" }).length
  var paused = list.filter(function(p) { return p.status === "paused" }).length
  var icon = offline === list.length ? "off" : offline + paused === list.length ? "paused" : "printer"
  return {
    icon: icon,
    active: attention,
    dimmed: !attention && icon !== "printer"
  }
}

// What the badge on the bar icon says while anything is printing or waiting,
// so a closed panel still tells that a print is under way: the number of
// jobs, which has room for one digit, and nothing when there are none.
function barBadge(jobs, fmt) {
  var count = (jobs || []).length
  return count > 9 ? "+" : count > 0 ? formatter(fmt)(count) : ""
}

// ---------- Texts ----------

function statusText(status, tr) {
  var t = translator(tr)
  if (status === "printing") return t("printer.statusPrinting", "Printing")
  if (status === "sleeping") return t("printer.statusSleeping", "Sleeping")
  if (status === "paused") return t("printer.statusPaused", "Paused")
  if (status === "offline") return t("printer.statusOffline", "Offline")
  return t("printer.statusReady", "Ready")
}

function problemText(code, tr) {
  var t = translator(tr)
  if (code === "paperJam") return t("printer.problemPaperJam", "Paper jam")
  if (code === "outOfPaper") return t("printer.problemOutOfPaper", "Out of paper")
  if (code === "loadPaper") return t("printer.problemLoadPaper", "Load paper")
  if (code === "doorOpen") return t("printer.problemDoorOpen", "A door is open")
  if (code === "coverOpen") return t("printer.problemCoverOpen", "The cover is open")
  if (code === "trayMissing") return t("printer.problemTrayMissing", "Paper tray missing")
  if (code === "tonerEmpty") return t("printer.problemTonerEmpty", "Toner empty")
  if (code === "supplyEmpty") return t("printer.problemSupplyEmpty", "Ink or toner empty")
  if (code === "outputFull") return t("printer.problemOutputFull", "Output tray full")
  return t("printer.problemOther", "Needs attention")
}

// What the panel says instead of a printer: nothing until the first status
// has arrived.
function emptyText(status, tr) {
  var t = translator(tr)
  if (!status || !status.ok) return status && status.error !== "" ? t("printer.errorCups", "CUPS is not answering") : ""
  return t("printer.noPrinters", "No printers set up")
}

function jobsText(count, tn, fmt) {
  tn = pluralizer(tn)
  return fill(tn("printer.jobs", count, { one: "%1 job", other: "%1 jobs" }), formatter(fmt)(count))
}

// What a printer is doing, in a word or two: its first problem, else its
// status.
function headline(printer, tr) {
  if (!printer) return ""
  var problems = printer.problems || []
  return problems.length ? problemText(problems[0], tr) : statusText(printer.status, tr)
}

// The line under a printer's name: every problem, or its status with what
// CUPS has to add. CUPS often adds only the status again ("Printing."), in
// English, and that is left out.
function detail(printer, tr) {
  if (!printer) return ""
  var problems = printer.problems || []
  if (problems.length) return problems.map(function(code) { return problemText(code, tr) }).join(" · ")
  var status = statusText(printer.status, tr)
  var message = String(printer.message || "").trim()
  var plain = message.replace(/\.$/, "").toLowerCase()
  var said = ["", "idle", "ready", "printing", "paused", "sleeping", "offline", status.toLowerCase()]
  return said.indexOf(plain) >= 0 ? status : status + " · " + message
}

// The right half of a printer's row in the switcher. A ready default printer
// says "Default" on its own; otherwise status and job count lead.
function summary(printer, jobCount, isDefault, tr, tn, fmt) {
  var t = translator(tr)
  if (!printer) return ""
  if (isDefault && !needsAttention(printer) && jobCount === 0 && printer.status === "ready") {
    return t("printer.default", "Default")
  }
  var parts = [headline(printer, tr)]
  if (jobCount > 0) parts.push(jobsText(jobCount, tn, fmt))
  if (isDefault) parts.push(t("printer.default", "Default"))
  return parts.join(" · ")
}

function tooltip(printers, jobs, tr, tn, fmt) {
  var t = translator(tr)
  var plural = tn
  tn = pluralizer(tn)
  var list = printers || []
  if (!list.length) return t("printer.noPrinter", "No printer")
  var subject = first(list, needsAttention)
    || first(list, function(p) { return p.status === "printing" })
    || (list.length === 1 ? list[0] : null)
  var parts
  var count
  if (subject) {
    count = jobsOf(jobs, subject).length
    parts = [label(subject, list), subject.status === "paused" && !needsAttention(subject)
      ? t("printer.pausedHint", "Paused, press Resume to print") : headline(subject, tr)]
  } else {
    count = (jobs || []).length
    parts = [fill(tn("printer.printers", list.length, { one: "%1 printer", other: "%1 printers" }), formatter(fmt)(list.length))]
  }
  if (count > 0) parts.push(jobsText(count, plural, fmt))
  return parts.join(" · ")
}

// 1-based position of `open` in `printers`, or 0 when absent.
function printerPosition(printers, open) {
  var list = printers || []
  if (!open) return 0
  for (var i = 0; i < list.length; i++) if (list[i].name === open.name) return i + 1
  return 0
}

// The panel's header always names the shown printer so one printer and many
// share one calm layout.
function heroTitle(printers, open, tr) {
  var t = translator(tr)
  var list = printers || []
  var target = open || (list.length === 1 ? list[0] : null)
  return target ? label(target, list) : t("printer.title", "Printer")
}

// The line under it: why there is no printer, a prompt while the switcher is
// open, or the shown printer's state (plus default and position when there
// are several).
function heroMeta(status, open, switcherOpen, tr, tn, fmt) {
  var t = translator(tr)
  var number = formatter(fmt)
  var list = status ? status.printers || [] : []
  var target = open || (list.length === 1 ? list[0] : null)
  if (!list.length || !target) return emptyText(status, tr)
  if (switcherOpen && list.length > 1) return t("printer.pickPrinter", "Pick a printer")
  var parts = [detail(target, tr)]
  if (status["default"] && target.name === status["default"]) parts.push(t("printer.default", "Default"))
  if (list.length > 1) {
    var pos = printerPosition(list, target)
    if (pos > 0) parts.push(fill(t("printer.ofTotal", "%1 of %2"), number(pos), number(list.length)))
  }
  return parts.join(" · ")
}

// Section heading for the supply bars: Toner for lasers, Ink for inkjets,
// Supplies when mixed or neither.
function suppliesTitle(markers, tr) {
  var t = translator(tr)
  var list = markers || []
  var hasToner = list.some(function(m) { return m.kind === "toner" })
  var hasInk = list.some(function(m) { return m.kind === "ink" })
  if (hasToner && !hasInk) return t("printer.suppliesToner", "TONER")
  if (hasInk && !hasToner) return t("printer.suppliesInk", "INK")
  return t("printer.supplies", "SUPPLIES")
}

// The label beside a supply bar: its color, or what it is when it has none.
// One status.py could not place keeps the name the printer gave it.
function supplyName(marker, tr) {
  var t = translator(tr)
  if (!marker) return ""
  if (marker.key === "black") return t("printer.supplyBlack", "Black")
  if (marker.key === "cyan") return t("printer.supplyCyan", "Cyan")
  if (marker.key === "magenta") return t("printer.supplyMagenta", "Magenta")
  if (marker.key === "yellow") return t("printer.supplyYellow", "Yellow")
  if (marker.key === "tricolor") return t("printer.supplyTriColor", "Tri-color")
  if (marker.key === "gray") return t("printer.supplyGray", "Gray")
  if (marker.key === "drum") return t("printer.supplyDrum", "Drum")
  if (marker.key === "waste") return t("printer.supplyWaste", "Waste")
  if (marker.key === "fuser") return t("printer.supplyFuser", "Fuser")
  if (marker.key === "belt") return t("printer.supplyBelt", "Belt")
  return String(marker.name || "")
}

// Search query for a replacement supply: printer model plus supply name, or
// its color and kind when CUPS only gives a single-letter label.
function supplyQuery(printer, marker) {
  if (!printer || !marker) return ""
  var name = String(marker.name || "")
  var plain = /^[A-Za-z]{1,2}$/.test(name) || name === ""
  var keyWord = marker.key === "tricolor" ? "tri-color" : marker.key
  var what = plain ? [keyWord, marker.kind || "cartridge"].join(" ").trim() : name
  return [String(printer.model || printer.info || ""), what].join(" ").replace(/\s+/g, " ").trim()
}

function jobName(job, tr) {
  var t = translator(tr)
  if (!job || job.mine !== true) return t("printer.otherUserJob", "Another user's job")
  return String(job.name || "") || t("printer.untitled", "Untitled")
}

function jobStateText(job, tr, fmt) {
  var t = translator(tr)
  if (!job) return ""
  if (job.state === "printing") {
    return job.pages > 0 ? fill(t("printer.jobPrintingPage", "Printing · page %1"), formatter(fmt)(job.pages + 1))
      : t("printer.statusPrinting", "Printing")
  }
  if (job.state === "held") return t("printer.jobHeld", "Held")
  if (job.state === "stopped") return t("printer.jobStopped", "Stopped")
  return t("printer.jobWaiting", "Waiting")
}

// ---------- Actions ----------

function myJobIds(jobs) {
  return (jobs || []).filter(function(job) { return job.mine === true })
    .map(function(job) { return String(job.id) })
    .filter(function(id) { return JOB_ID_RE.test(id) })
}

function cancelCommand(ids) {
  var valid = (ids || []).map(String).filter(function(id) { return JOB_ID_RE.test(id) })
  return valid.length ? ["cancel"].concat(valid) : null
}

function canResume(printer) {
  return !!printer && printer.status === "paused" && printer.state === "stopped"
}

// Resuming a stopped printer requires CUPS administration privileges.
function resumeCommand(printer) {
  if (!canResume(printer) || !NAME_RE.test(String(printer.name))) return null
  return ["pkexec", "/usr/bin/cupsenable", printer.name]
}

// Makes the printer this user's default, which needs no password: the print
// dialogs take the user's own default before the system's.
function defaultCommand(printer) {
  if (!printer || !NAME_RE.test(String(printer.name))) return null
  return ["lpoptions", "-d", printer.name]
}

function canTestPage(printer) {
  return !!printer && printer.status !== "offline"
}

// The PDF itself, not CUPS's "testprint" banner: with cups-filters 2 the
// banner's bannertopdf step can fail while plain PDFs print fine.
function testPageCommand(printer, title) {
  if (!printer || !NAME_RE.test(String(printer.name))) return null
  return ["lp", "-d", printer.name, "-t", String(title || "Test page"), TEST_PAGE]
}

// ---------- Notifications ----------

// The toast for one event from status.py, or null. A document's title can be
// private and the text goes through a command line, so a job is named only
// when the user asked for it; otherwise the printer is.
function notification(event, showJobNames, tr, tn, fmt) {
  var t = translator(tr)
  var number = formatter(fmt)
  tn = pluralizer(tn)
  if (!event) return null
  var printer = String(event.printer || "") || t("printer.title", "Printer")
  var job = showJobNames && event.job ? String(event.job) : printer
  if (event.event === "printed") return { title: t("printer.notifyPrinted", "Printed"), body: job, urgent: false }
  if (event.event === "failed") return { title: t("printer.notifyFailed", "Printing failed"), body: job, urgent: true }
  if (event.event === "problem") return { title: problemText(event.code, tr), body: printer, urgent: true }
  if (event.event === "offline") {
    return {
      title: t("printer.notifyOffline", "Printer offline"),
      body: fill(tn("printer.notifyWaiting", event.count, { one: "%1: %2 job waiting", other: "%1: %2 jobs waiting" }), printer, number(event.count)),
      urgent: true
    }
  }
  if (event.event === "supplyLow") {
    return {
      title: fill(t("printer.notifySupplyLow", "%1 is low"), supplyName(event, tr)),
      body: fill(t("printer.notifySupplyLeft", "%1: %2% left"), printer, number(event.level)),
      urgent: false
    }
  }
  return null
}

// ---------- Keyboard cursor ----------

// Everything the cursor can stand on, in reading order: the header (printer
// switcher when there are several, plus settings), optional expanded switcher
// rows ("pick:<name>"), own jobs ("job:<id>"), and action buttons.
function focusItems(printers, open, jobs, defaultName, switcherOpen) {
  var list = printers || []
  var out = []
  if (list.length > 1) out.push("switcher")
  out.push("settings")
  if (list.length > 1 && switcherOpen) {
    for (var i = 0; i < list.length; i++) out.push("pick:" + list[i].name)
  }
  if (!open) return out
  var markers = open.markers || []
  for (var m = 0; m < markers.length; m++) out.push("supply:" + m)
  var mine = myJobIds(jobsOf(jobs, open))
  for (var j = 0; j < mine.length; j++) out.push("job:" + mine[j])
  if (mine.length > 1) out.push("cancelAll")
  if (canResume(open)) out.push("resume")
  if (list.length > 1 && open.name !== defaultName) out.push("default")
  if (canTestPage(open)) out.push("test")
  return out
}

// Pairs that stand side by side on a single row: Left/Right steps between
// them, and Up/Down treats the pair as one stop, landing on its left item.
function sameRow(a, b) {
  return (a === "switcher" && b === "settings")
    || (a === "settings" && b === "switcher")
    || (a === "default" && b === "test")
    || (a === "test" && b === "default")
}

function moveCursor(items, index, dx, dy) {
  var here = String(items[index] || "")
  if (dx !== 0) {
    var side = index + dx
    if (side >= 0 && side < items.length && sameRow(here, String(items[side] || ""))) return side
    return index
  }
  if (dy === 0) return index
  var target = index + dy
  while (target >= 0 && target < items.length && sameRow(here, String(items[target] || ""))) target += dy
  if (target < 0 || target >= items.length) return index
  if (target > 0 && sameRow(String(items[target - 1] || ""), String(items[target] || ""))) return target - 1
  return target
}

if (typeof module !== "undefined") {
  module.exports = {
    emptyStatus: emptyStatus,
    parseLine: parseLine,
    printcapQueues: printcapQueues,
    statusFrom: statusFrom,
    boolSetting: boolSetting,
    findPrinter: findPrinter,
    jobsOf: jobsOf,
    isLow: isLow,
    needsAttention: needsAttention,
    openPrinter: openPrinter,
    printerPosition: printerPosition,
    label: label,
    barState: barState,
    barBadge: barBadge,
    statusText: statusText,
    problemText: problemText,
    emptyText: emptyText,
    headline: headline,
    detail: detail,
    summary: summary,
    tooltip: tooltip,
    heroTitle: heroTitle,
    heroMeta: heroMeta,
    suppliesTitle: suppliesTitle,
    supplyName: supplyName,
    supplyQuery: supplyQuery,
    jobName: jobName,
    jobStateText: jobStateText,
    myJobIds: myJobIds,
    cancelCommand: cancelCommand,
    canResume: canResume,
    resumeCommand: resumeCommand,
    defaultCommand: defaultCommand,
    canTestPage: canTestPage,
    testPageCommand: testPageCommand,
    notification: notification,
    focusItems: focusItems,
    moveCursor: moveCursor
  }
}
