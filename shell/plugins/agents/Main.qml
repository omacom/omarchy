import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// The display side of agent usage. All extraction lives behind
// omarchy-agent-usage-update, which writes one JSON record per agent into
// the usage directory; this file only discovers those records, watches them
// for changes, and optionally merges snapshots synced from other machines.
Item {
  id: root
  visible: false

  property var settings: ({})

  readonly property string home: Quickshell.env("HOME") || ""
  readonly property string usageDir: (Quickshell.env("XDG_STATE_HOME") || home + "/.local/state") + "/omarchy/agents/usage"

  // ------------------------------------------------------------- discovery

  property var agentIds: []
  property var agents: []
  property int dataRevision: 0

  Process {
    id: listProcess
    running: false
    command: ["find", root.usageDir, "-maxdepth", "1", "-name", "*.json", "-printf", "%f\n"]

    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.applyAgentListing(text)
    }
  }

  function rescanAgents() {
    if (!listProcess.running) listProcess.running = true
  }

  function applyAgentListing(output) {
    var ids = []
    var lines = String(output || "").split("\n")
    for (var i = 0; i < lines.length; i++) {
      var name = lines[i].trim()
      if (name.slice(-5) === ".json") ids.push(name.slice(0, -5))
    }
    ids.sort()
    // Same list, same objects: reassigning the model would tear down every
    // FileView just to build identical ones.
    if (JSON.stringify(ids) !== JSON.stringify(agentIds)) agentIds = ids
  }

  Instantiator {
    id: agentInstantiator
    model: root.agentIds

    delegate: Agent {
      required property var modelData
      agentId: modelData
      path: root.usageDir + "/" + modelData + ".json"
      onRecordChanged: root.recordsChanged()
    }

    onObjectAdded: (index, object) => root.rebuildAgents()
    onObjectRemoved: (index, object) => root.rebuildAgents()
  }

  // Each record's FileView follows its file on its own; this catches the ones
  // whose watch was lost when an update replaced the file underneath them.
  function reloadRecords() {
    for (var i = 0; i < agents.length; i++)
      if (agents[i]) agents[i].reload()
  }

  function rebuildAgents() {
    var result = []
    for (var i = 0; i < agentInstantiator.count; i++) {
      var agent = agentInstantiator.objectAt(i)
      if (agent) result.push(agent)
    }
    agents = result
    recordsChanged()
  }

  function recordsChanged() {
    dataRevision++
    scheduleLimitsRetry()
    scheduleSync()
    checkLimitThresholds()
  }

  // Rolling-window threshold notifications (default 70%, 80%). Each entry
  // tracks the highest threshold already notified for a given window reset
  // cycle so we notify at 70% and 80%, do not re-notify at 90% (where the
  // red meter is already shown), and still notify if the first successful
  // refresh arrives after a threshold was crossed.
  property var notifiedThresholds: ({})

  function parseNotifyThresholds(raw) {
    if (raw === undefined) return [70, 80]
    if (raw === null || raw === false || raw === "") return []
    var parts = Array.isArray(raw) ? raw : String(raw).split(/[\s,]+/)
    var seen = {}
    var out = []
    for (var i = 0; i < parts.length; i++) {
      var token = String(parts[i] === undefined || parts[i] === null ? "" : parts[i]).trim()
      if (token === "") continue
      var n = Number(token)
      if (!isFinite(n) || n <= 0 || n > 100) continue
      var pct = Math.round(n)
      if (!seen[pct]) {
        seen[pct] = true
        out.push(pct)
      }
    }
    out.sort(function(a, b) { return a - b })
    return out
  }

  function isRollingWindow(entry) {
    if (!entry) return false
    var title = String(entry.title || "").trim()
    if (title !== "") return title === "Session" || /^.+ Session$/.test(title)
    var text = String(entry.label || "").toLowerCase()
    if (text.indexOf("week") >= 0 || text.indexOf("7-day") >= 0 || text.indexOf("seven") >= 0
        || text.indexOf("month") >= 0 || text.indexOf("30-day") >= 0) return false
    return text.indexOf("session") >= 0 || /\d+\s*-?\s*(h(?:our)?|m(?:in(?:ute)?s?)?)\b/.test(text)
  }

  function sameResetWindow(a, b) {
    if (a === b) return true
    if (!a || !b) return false
    var msA = new Date(a).getTime()
    var msB = new Date(b).getTime()
    return isFinite(msA) && isFinite(msB) && Math.abs(msA - msB) <= 120000
  }

  function formatResetTime(resetAt) {
    if (!resetAt) return ""
    var date = new Date(resetAt)
    if (!isFinite(date.getTime())) return ""
    return date.toLocaleString(Qt.locale(I18n.formatLocale), I18n.t("agents.resetTimeFormat"))
  }

  function evaluateThresholdNotifications(records, thresholds, state, nowMs) {
    var alerts = []
    if (!thresholds || thresholds.length === 0) return alerts
    for (var i = 0; i < records.length; i++) {
      var record = records[i]
      if (!record) continue
      var providerId = String(record.id || "")
      if (providerId === "") continue
      var providerName = String(record.name || providerId)
      var targets = []
      if (Array.isArray(record.accounts) && record.accounts.length > 0) {
        for (var a = 0; a < record.accounts.length; a++) {
          var acc = record.accounts[a]
          if (!acc || acc.stale === true) continue
          var accLabel = String(acc.label || "").trim()
          targets.push({
            id: String(acc.id || a),
            name: accLabel !== "" ? providerName + " (" + accLabel + ")" : providerName,
            limits: acc.limits || []
          })
        }
      } else if (record.limitsStale !== true) {
        targets.push({ id: "", name: providerName, limits: record.limits || [] })
      }
      for (var t = 0; t < targets.length; t++) {
        var target = targets[t]
        for (var l = 0; l < target.limits.length; l++) {
          var entry = target.limits[l]
          if (!isRollingWindow(entry)) continue
          var resetAt = String(entry.resetsAt || "")
          if (resetAt !== "") {
            var resetMs = new Date(resetAt).getTime()
            if (isFinite(resetMs) && resetMs <= nowMs) {
              delete state[providerId + ":" + target.id + ":" + String(entry.title || entry.label || l)]
              continue
            }
          }
          var pct = Math.round(Number(entry.percent) * 100)
          if (!isFinite(pct) || pct < 0) continue
          var key = providerId + ":" + target.id + ":" + String(entry.title || entry.label || l)
          var crossed = 0
          for (var k = 0; k < thresholds.length; k++) {
            if (pct >= thresholds[k]) crossed = thresholds[k]
          }
          if (crossed === 0) {
            delete state[key]
            continue
          }
          var prev = state[key]
          if (prev && sameResetWindow(prev.resetAt, resetAt) && prev.threshold >= crossed) continue
          state[key] = { resetAt: resetAt, threshold: crossed }
          var scopeMatch = String(entry.title || "").trim().match(/^(.+) Session$/)
          var alertName = scopeMatch ? target.name + " " + scopeMatch[1] : target.name
          alerts.push({
            providerId: providerId,
            name: alertName,
            percent: pct,
            threshold: crossed,
            resetAt: resetAt
          })
        }
      }
    }
    return alerts
  }

  function sendThresholdNotification(alert) {
    var title = I18n.t("agents.thresholdTitle").arg(alert.name).arg(I18n.formatNumber(alert.percent))
    var resetTime = formatResetTime(alert.resetAt)
    var body = resetTime !== "" ? I18n.t("agents.resetsAt").arg(resetTime) : ""
    Util.execArgv([
      "bash", "-c",
      'logo=$(omarchy-agent-logo "$1" 2>/dev/null || true); if [[ -n $logo ]]; then omarchy-notification-send --app-name "Omarchy Agents" -g 󰚩 --image "$logo" "$2" "$3"; else omarchy-notification-send --app-name "Omarchy Agents" -g 󰚩 "$2" "$3"; fi',
      "agent-threshold-notify", alert.providerId, title, body
    ])
  }

  function checkLimitThresholds() {
    var thresholds = parseNotifyThresholds(settings ? settings.notifyThresholds : undefined)
    if (thresholds.length === 0) return
    var records = []
    for (var i = 0; i < agents.length; i++) {
      var record = agents[i] ? agents[i].record : null
      if (record && providerEnabled(String(record.id || "")))
        records.push(record)
    }
    var alerts = evaluateThresholdNotifications(records, thresholds, notifiedThresholds, Date.now())
    for (var j = 0; j < alerts.length; j++)
      sendThresholdNotification(alerts[j])
  }

  // A collector that could not reach its limits endpoint at all — typically
  // the seconds after login before the network is up — writes retryAdvised
  // into its record. Honor it with one sooner try instead of waiting out the
  // full refresh interval; a run that reaches the endpoint clears the flag.
  // Only the advising agents rerun, so an outage at one provider does not
  // put every other collector on a 30-second treadmill.
  property var retryAgentIds: []

  Timer {
    id: limitsRetry
    interval: 30000
    repeat: false
    onTriggered: root.runUpdate("limits", root.retryAgentIds)
  }

  function scheduleLimitsRetry() {
    var advising = []
    for (var i = 0; i < agents.length; i++) {
      var record = agents[i] ? agents[i].record : null
      if (record && record.retryAdvised === true && providerEnabled(String(record.id || "")))
        advising.push(String(record.id))
    }
    retryAgentIds = advising
    if (advising.length > 0) limitsRetry.restart()
    else limitsRetry.stop()
  }

  Component.onCompleted: {
    rescanAgents()
    if (syncConfigured()) scheduleSync()
  }

  // -------------------------------------------------------------- refresh

  property int refreshIntervalSec: Math.max(30, Number(setting("refreshIntervalSec", 900)))
  property string pendingUpdateKind: ""

  // A fifteen-minute interval can't catch an account crossing its switch
  // threshold, so while any provider with several accounts has its active one
  // within 15 points of that threshold (80% at the default 95%), the limits
  // are checked every three minutes. Those runs
  // reuse the transcript scans; only the limits probes are new, and any more
  // often than this Anthropic starts refusing them.
  readonly property bool nearLimit: {
    var rev = dataRevision
    for (var i = 0; i < agents.length; i++) {
      var record = agents[i] ? agents[i].record : null
      if (!record || !Array.isArray(record.accounts) || record.accounts.length < 2) continue
      if (!providerEnabled(String(record.id || ""))) continue
      var limits = Array.isArray(record.limits) ? record.limits : []
      var threshold = Number(record.accountSwitch && record.accountSwitch.threshold || 95)
      var from = Math.min(0.8, (threshold - 15) / 100)
      for (var j = 0; j < limits.length; j++)
        if (Number(limits[j] && limits[j].percent) >= from) return true
    }
    return false
  }

  Timer {
    interval: root.nearLimit ? Math.min(180, root.refreshIntervalSec) * 1000 : root.refreshIntervalSec * 1000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: root.runUpdate(root.nearLimit ? "limits" : "normal")
  }

  Process {
    id: updateProcess
    running: false
    onExited: root.finishUpdate()

    stderr: StdioCollector {
      waitForEnd: true
      onStreamFinished: if (text.trim() !== "") console.warn("agents", text.trim())
    }
  }

  function finishUpdate() {
    rescanAgents()
    reloadRecords()
    // An update whose records only bumped updatedAt won't emit recordChanged;
    // still pull remote sync snapshots and re-arm any advised limits retry once
    // the reloaded files land, without bumping dataRevision.
    Qt.callLater(function() {
      scheduleLimitsRetry()
      scheduleSync()
    })
    if (pendingUpdateKind !== "") {
      var kind = pendingUpdateKind
      pendingUpdateKind = ""
      runUpdate(kind)
    }
  }

  function updateCommand(kind, agentIds) {
    var command = ["omarchy-agent-usage-update"]
    if (kind === "force") command.push("--force")
    if (kind === "limits") command.push("--limits-only")
    var providers = settings && settings.providers ? settings.providers : {}
    for (var id in providers) {
      if (providers[id] && providers[id].enabled === false) command.push("--except", id)
    }
    if (agentIds) {
      for (var i = 0; i < agentIds.length; i++) command.push(agentIds[i])
    }
    return command
  }

  function runUpdate(kind, agentIds) {
    if (updateProcess.running) {
      // Collapse queued requests to one full rerun; a forced refresh outranks
      // the cheaper kinds it might have been queued behind.
      if (kind === "force" || root.pendingUpdateKind === "") root.pendingUpdateKind = kind
      return
    }
    updateProcess.command = updateCommand(kind, agentIds)
    updateProcess.running = true
  }

  function refresh() { refreshAll(true) }
  function refreshAll(force) { runUpdate(force === true ? "force" : "normal") }

  // Opening the panel wants the numbers that go stale on the wire, not
  // another walk over every transcript on disk — the collectors reuse their
  // recent scans in this mode.
  function refreshLimits() { runUpdate("limits") }

  // ------------------------------------------------------------- providers

  // An agent earns a place in the bar and the panel by being switched on in
  // settings and having actually produced numbers — locally or on a synced
  // device. With nothing to show, the whole module collapses out of the bar
  // rather than sitting there dimmed.
  property var enabledProviders: {
    var rev = dataRevision
    var syncRev = syncRevision
    var result = []
    var localIds = {}
    for (var i = 0; i < agents.length; i++) {
      var record = agents[i] ? agents[i].record : null
      if (!record || !record.id) continue
      var id = String(record.id)
      localIds[id] = true
      if (!providerEnabled(id)) continue
      var display = displayProvider(record)
      if (providerHasData(display)) result.push(display)
    }
    // An agent that only ever ran on another machine has no local record, but
    // its synced numbers still deserve a tab. Rate limits stay blank — they
    // are per-account and never travel.
    var syncedProviders = syncConfigured() && aggregateData && aggregateData.providers ? aggregateData.providers : {}
    for (var syncedId in syncedProviders) {
      if (localIds[syncedId] || !providerEnabled(syncedId)) continue
      var stats = syncedProviders[syncedId] || {}
      var syncedDisplay = displayProvider({ id: syncedId, name: stats.providerName || syncedId })
      if (providerHasData(syncedDisplay)) result.push(syncedDisplay)
    }
    return orderedProviders(result)
  }

  // The panel gives a section only to an agent with a subscription to show:
  // limits, a balance, spend, a plan, or accounts. Local history alone still counts
  // toward the summary, but would leave an empty section.
  readonly property var subscribedProviders: enabledProviders.filter(providerHasSubscription)

  function providerHasSubscription(p) {
    return (p.limits && p.limits.length > 0) || (p.accounts && p.accounts.length > 0)
      || !!p.balance || !!p.spend || p.tierLabel !== ""
  }

  // ----------------------------------------------------------------- order
  //
  // The panel's agents in the order someone dragged them into, kept beside the
  // usage records. An agent the order doesn't name yet keeps its place after
  // the ones it does.
  readonly property string orderPath: (Quickshell.env("XDG_STATE_HOME") || home + "/.local/state") + "/omarchy/agents/order.json"
  property var providerOrder: []

  readonly property var panelProviders: orderedProviders(accountLines(subscribedProviders).concat(localModelLines.filter(localModelAdded)))

  // A line for each coding model set up here or running on a paired
  // machine, built by the panel from the local models service.
  property var localModelLines: []

  // Every coding model set up on this machine gets a line, whether it was set
  // up from the add screen or from the CLI. Paired machines' models are kept
  // here (by host/recipe) so unlinking one takes it off the panel while it
  // keeps running there; the default local target always keeps a line too.
  property var addedLocalModels: []

  function localModelAdded(line) {
    if (line.localModel.host === "") return true
    var target = line.localModel.target
    return addedLocalModels.indexOf(target) >= 0 || (defaultAgent === "local" && target === localDefaultTarget)
  }

  function addLocalModel(target) {
    if (addedLocalModels.indexOf(target) >= 0) return
    saveLocalModels(addedLocalModels.concat([target]))
  }

  // A model taken off the panel, or removed from this machine, is offered
  // on the add screen again.
  function removeLocalModels(targets) {
    var kept = addedLocalModels.filter(function(target) { return targets.indexOf(target) < 0 })
    if (kept.length !== addedLocalModels.length) saveLocalModels(kept)
  }

  function saveLocalModels(targets) {
    addedLocalModels = targets
    addedLocalModelsFile.setText(JSON.stringify(targets) + "\n")
  }

  // Set by the panel, which knows what is running.
  property string localDefaultTarget: ""

  FileView {
    id: addedLocalModelsFile
    path: (Quickshell.env("XDG_STATE_HOME") || root.home + "/.local/state") + "/omarchy/agents/local-models.json"
    watchChanges: true
    atomicWrites: true
    printErrors: false
    onLoaded: {
      var parsed = []
      try { parsed = JSON.parse(text()) } catch (e) { parsed = [] }
      root.addedLocalModels = Array.isArray(parsed) ? parsed.map(String) : []
    }
    onLoadFailed: root.addedLocalModels = []
    onFileChanged: reload()
  }

  // The local model a default of "local" opens, as `omarchy default agent
  // local <model>` pins it. Empty when none is: it opens the one started last.
  property string localPin: ""

  FileView {
    id: localPinFile
    path: root.home + "/.config/omarchy/defaults/local-model"
    watchChanges: true
    printErrors: false
    onLoaded: root.localPin = text().trim()
    onLoadFailed: root.localPin = ""
    onFileChanged: reload()
  }

  // The panel shows a line for each subscription account: an agent with
  // several is split into one per account, carrying that account's limits,
  // plan and sign-in, so each is ordered, dragged, starred and opened on its
  // own.
  function accountLines(list) {
    var out = []
    for (var i = 0; i < list.length; i++) {
      var p = list[i]
      var accounts = p.accounts || []
      if (accounts.length < 2) {
        out.push(p)
        continue
      }
      for (var j = 0; j < accounts.length; j++) {
        var a = accounts[j]
        out.push(Object.assign({}, p, {
          lineId: p.providerId + "/" + (a.email || a.id),
          account: a,
          accounts: [],
          accountName: String(a.email || ""),
          limits: a.limits || [],
          limitsStale: a.stale === true,
          limitsFetchedAt: Number(a.fetchedAt || 0),
          tierLabel: String(a.plan || ""),
          resetCredits: a.resetCredits || null,
          usageStatusText: String(a.usageStatusText || ""),
          authHelpText: String(a.authHelpText || "")
        }))
      }
    }
    return out
  }

  function lineId(p) {
    return p.lineId || p.providerId
  }

  // Where each line was put, and the ones never moved after them in the
  // order they arrive.
  function orderedProviders(list) {
    var order = providerOrder
    var rank = function(p) {
      var i = order.indexOf(lineId(p))
      if (i < 0) i = order.indexOf(p.providerId)
      return i < 0 ? order.length : i
    }
    var lines = list.map(function(p, at) { return { p: p, at: at } })
    lines.sort(function(a, b) { return rank(a.p) - rank(b.p) || a.at - b.at })
    return lines.map(function(line) { return line.p })
  }

  // Moves one agent to a position among the ones shown, and saves the result.
  function moveProvider(id, to) {
    var ids = panelProviders.map(lineId)
    var from = ids.indexOf(id)
    if (from < 0) return
    to = Math.max(0, Math.min(ids.length - 1, to))
    if (from === to) return
    ids.splice(to, 0, ids.splice(from, 1)[0])
    for (var i = 0; i < providerOrder.length; i++)
      if (ids.indexOf(providerOrder[i]) < 0) ids.push(providerOrder[i])
    providerOrder = ids
    orderFile.setText(JSON.stringify(ids) + "\n")
  }

  // The default agent, as `omarchy default agent` keeps it: a harness id, or
  // "local" for the local model. Empty until one is chosen.
  property string defaultAgent: ""

  // The default and the local model pin, read again after they're written.
  function reloadDefaults() {
    defaultAgentFile.reload()
    localPinFile.reload()
  }

  FileView {
    id: defaultAgentFile
    path: root.home + "/.config/omarchy/defaults/agent"
    watchChanges: true
    printErrors: false
    onLoaded: root.defaultAgent = text().trim()
    onLoadFailed: root.defaultAgent = ""
    onFileChanged: reload()
  }

  // Whether each agent account starts in its GUI or CLI. Remembered per
  // account (e.g. "claude/main", "claude/work", or "cursor") from its last
  // launch; defaults to "gui" on new setups and newly added accounts.
  readonly property string launchModesPath: (Quickshell.env("XDG_STATE_HOME") || home + "/.local/state") + "/omarchy/agents/launch-modes.json"
  property var launchModes: ({})

  function launchModeKey(provider) {
    if (!provider || !provider.providerId) return ""
    var id = String(provider.providerId)
    if (["claude", "codex", "agy", "grok"].indexOf(id) >= 0) {
      // A line carries its account only when there are several; an only
      // account is always "main", as omarchy-agent-account-state keys it.
      return id + "/" + String((provider.account && provider.account.id) || "main")
    }
    return id
  }

  function launchModeFor(provider) {
    var key = launchModeKey(provider)
    return key !== "" && launchModes[key] === "cli" ? "cli" : "gui"
  }

  function setLaunchMode(provider, mode) {
    var key = launchModeKey(provider)
    if (key === "") return
    var next = mode === "cli" ? "cli" : "gui"
    var updated = Object.assign({}, launchModes)
    updated[key] = next
    launchModes = updated
    launchModesFile.setText(JSON.stringify(updated, null, 2) + "\n")
  }

  FileView {
    id: launchModesFile
    path: root.launchModesPath
    watchChanges: true
    atomicWrites: true
    printErrors: false
    onLoaded: {
      var parsed = {}
      try { parsed = JSON.parse(text()) } catch (e) { parsed = {} }
      root.launchModes = parsed && typeof parsed === "object" && !Array.isArray(parsed) ? parsed : {}
    }
    onLoadFailed: root.launchModes = ({})
    onFileChanged: reload()
  }

  FileView {
    id: orderFile
    path: root.orderPath
    watchChanges: true
    atomicWrites: true
    printErrors: false
    onLoaded: {
      var parsed = []
      try { parsed = JSON.parse(text()) } catch (e) { parsed = [] }
      root.providerOrder = Array.isArray(parsed) ? parsed.map(String) : []
    }
    onFileChanged: reload()
  }

  function providerEnabled(id) {
    if (!settings || !settings.providers || !settings.providers[id]) return true
    return settings.providers[id].enabled !== false
  }

  // All-time keeps a quiet day from hiding an agent; today's counts admit a
  // machine whose only source is history.jsonl, which knows nothing older. A
  // signed-in agent with a plan shows before its first numbers arrive, so a
  // lapsed sign-in still has somewhere to say so.
  function providerHasData(p) {
    return numberValue(p.totalPrompts) > 0 || numberValue(p.totalSessions) > 0
      || numberValue(p.activeDays) > 0 || numberValue(p.todayPrompts) > 0
      || numberValue(p.todaySessions) > 0 || (p.limits && p.limits.length > 0)
      || (p.accounts && p.accounts.length > 0) || !!p.balance || !!p.spend
      || (p.ready === true && p.tierLabel !== "")
  }

  // A prepaid agent's credit ledger. Like rate limits, the balance is
  // per-account and never merged across devices.
  function balanceValue(raw) {
    if (!raw || typeof raw !== "object") return null
    var remaining = Number(raw.remaining)
    var funded = Number(raw.funded)
    if (!isFinite(remaining) || remaining < 0) return null
    return {
      remaining: remaining,
      funded: isFinite(funded) && funded > 0 ? funded : 0,
      spent: Math.max(0, Number(raw.spent) || 0),
      currency: String(raw.currency || "USD"),
      estimated: raw.estimated === true
    }
  }

  // A pay-as-you-go agent's spend over the last 30 days, or this month's
  // against the monthly cap when the account has one. Per-account, like
  // the balance.
  function spendValue(raw) {
    if (!raw || typeof raw !== "object") return null
    var amount = Number(raw.amount)
    var cap = Number(raw.cap)
    if (!isFinite(amount) || amount < 0) return null
    var days = Array.isArray(raw.days) ? raw.days.map(function(d) { return Math.max(0, Number(d) || 0) }) : []
    return {
      amount: amount,
      cap: isFinite(cap) && cap > 0 ? cap : 0,
      currency: String(raw.currency || "USD"),
      days: days,
      // The last day's date, and whether the days are UTC ones: Fireworks
      // counts in UTC, the estimates in local days.
      through: String(raw.through || ""),
      utc: raw.utc === true,
      // Counted from this machine's sessions, not rated by the provider.
      estimated: raw.estimated === true
    }
  }

  function displayProvider(record) {
    var stats = syncedStatsFor(String(record.id))
    var synced = !!stats
    var deviceCount = synced ? Number(stats.deviceCount || aggregateData.deviceCount || 0) : 0

    return {
      providerId: String(record.id),
      providerName: String(record.name || record.id),
      ready: record.ready === true || synced,
      usageStatusText: String(record.usageStatusText || ""),
      authHelpText: String(record.authHelpText || ""),

      // Rate limits and balances stay per-account and are never merged
      // across devices.
      limits: Array.isArray(record.limits) ? record.limits : [],
      limitsStale: record.limitsStale === true,
      limitsFetchedAt: numberValue(record.limitsFetchedAt),
      tierLabel: String(record.tierLabel || ""),
      accountName: String(record.accountName || ""),
      // Every subscription account's own limits, once there's more than one.
      accounts: Array.isArray(record.accounts) ? record.accounts : [],
      accountSwitch: record.accountSwitch || ({ threshold: 95 }),
      // Codex's free full resets of its rate limits, when it has any.
      resetCredits: record.resetCredits || null,
      balance: balanceValue(record.balance),
      spend: spendValue(record.spend),

      todayPrompts: synced ? numberValue(stats.todayPrompts) : numberValue(record.todayPrompts),
      todaySessions: synced ? numberValue(stats.todaySessions) : numberValue(record.todaySessions),
      todayTotalTokens: synced ? numberValue(stats.todayTotalTokens) : numberValue(record.todayTotalTokens),
      todayTokensByModel: synced ? (stats.todayTokensByModel || ({})) : (record.todayTokensByModel || ({})),
      recentDays: synced ? (stats.recentDays || []) : (record.recentDays || []),
      totalPrompts: synced ? numberValue(stats.totalPrompts) : numberValue(record.totalPrompts),
      totalSessions: synced ? numberValue(stats.totalSessions) : numberValue(record.totalSessions),
      activeDays: synced ? numberValue(stats.activeDays) : numberValue(record.activeDays),
      modelUsage: synced ? (stats.modelUsage || ({})) : (record.modelUsage || ({})),
      hasLocalStats: synced ? (stats.hasLocalStats !== false) : (record.hasLocalStats !== false),
      hasPromptStats: synced ? (stats.hasPromptStats !== false) : (record.hasPromptStats !== false),

      syncEnabled: synced,
      syncDeviceCount: deviceCount,
      syncUpdatedAt: aggregateData && aggregateData.updatedAt ? aggregateData.updatedAt : ""
    }
  }

  // An agent as last collected, whether or not it has anything to show.
  function providerRecord(id) {
    var agent = agents.find(function(a) { return a && a.record && String(a.record.id) === id })
    return agent ? displayProvider(agent.record) : null
  }

  function setting(name, fallback) {
    var value = settings ? settings[name] : undefined
    return value === undefined || value === null ? fallback : value
  }

  // ------------------------------------------------------------------ sync

  property var syncModeSetting: setting("syncMode", setting("syncEnabled", false))
  property bool syncEnabled: parseSyncEnabled(syncModeSetting)
  property string syncDir: String(setting("syncDir", ""))
  property string syncFileName: String(setting("syncFileName", ""))
  property string syncDeviceId: String(setting("syncDeviceId", ""))
  property string detectedHostname: ""
  readonly property string syncEffectiveDir: expandPath(syncDir)
  readonly property string syncEffectiveFileName: safeSnapshotFileName(syncFileName, syncDeviceId)
  readonly property string syncEffectiveDeviceId: safeDeviceId(syncDeviceId || syncEffectiveFileName.replace(/\.json$/i, ""))
  readonly property string syncSnapshotPath: syncConfigured() ? syncEffectiveDir + "/" + syncEffectiveFileName : home + "/.cache/omarchy/agents-disabled.json"
  property var aggregateData: ({})
  property int syncRevision: 0
  property bool syncRunning: false
  property bool syncRequestedWhileRunning: false
  property string syncStatusText: ""
  property double aggregateUpdatedAtMs: aggregateData && aggregateData.updatedAtMs ? Number(aggregateData.updatedAtMs) : 0

  onSyncEnabledChanged: syncSettingsChanged()
  onSyncDirChanged: syncSettingsChanged()
  onSyncFileNameChanged: if (syncConfigured()) scheduleSync()
  onSyncDeviceIdChanged: if (syncConfigured()) scheduleSync()

  Timer {
    id: syncDebounce
    interval: 1000
    repeat: false
    onTriggered: root.runSync()
  }

  Process {
    id: syncMkdirProcess
    running: false
    onRunningChanged: root.updateSyncRunning()
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        if (root.syncConfigured()) root.syncStatusText = I18n.t("agents.syncMkdirFailed")
        root.finishSyncRun()
        return
      }
      root.writeSyncSnapshot()
    }
  }

  Process {
    id: syncScanProcess
    running: false
    onRunningChanged: root.updateSyncRunning()
    onExited: function(exitCode) {
      if (exitCode !== 0 && root.syncConfigured()) root.syncStatusText = I18n.t("agents.syncScanFailed")
      root.finishSyncRun()
    }

    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.parseSyncScanOutput(text)
    }

    stderr: StdioCollector {
      waitForEnd: true
      onStreamFinished: if (text.trim() !== "") console.warn("agents/sync", text.trim())
    }
  }

  FileView {
    id: syncSnapshotFile
    path: root.syncSnapshotPath
    watchChanges: false
    atomicWrites: true
    printErrors: false
  }

  FileView {
    id: hostnameFile
    path: "/etc/hostname"
    watchChanges: false
    printErrors: false
    onLoaded: root.detectedHostname = String(text() || "").trim()
  }

  function parseSyncEnabled(value) {
    if (value === true) return true
    var text = String(value || "").trim().toLowerCase()
    return text === "on" || text === "enabled" || text === "true" || text === "yes" || text === "1"
  }

  function syncConfigured() {
    return root.syncEnabled === true && String(root.syncDir || "").trim() !== ""
  }

  function syncSettingsChanged() {
    if (syncConfigured()) {
      scheduleSync()
    } else {
      syncDebounce.stop()
      syncRequestedWhileRunning = false
      aggregateData = ({})
      syncStatusText = ""
      syncRevision++
    }
  }

  function updateSyncRunning() {
    root.syncRunning = syncMkdirProcess.running || syncScanProcess.running
  }

  function scheduleSync() {
    if (!syncConfigured()) return
    syncDebounce.restart()
  }

  function runSync() {
    if (!syncConfigured()) return
    if (root.syncRunning) {
      syncRequestedWhileRunning = true
      return
    }

    syncRequestedWhileRunning = false
    syncStatusText = ""
    syncMkdirProcess.command = ["mkdir", "-p", root.syncEffectiveDir]
    syncMkdirProcess.running = true
  }

  function writeSyncSnapshot() {
    if (!syncConfigured()) {
      finishSyncRun()
      return
    }
    syncSnapshotFile.setText(JSON.stringify(localSnapshot(), null, 2) + "\n")
    Qt.callLater(root.startSyncScan)
  }

  function startSyncScan() {
    if (!syncConfigured()) {
      finishSyncRun()
      return
    }
    var script = "dir=$0; [[ -d \"$dir\" ]] || exit 0; shopt -s nullglob; for f in \"$dir\"/*.json; do [[ -f \"$f\" ]] || continue; printf '===%s===\\n' \"$f\"; cat \"$f\"; printf '\\n=== EOM ===\\n'; done"
    syncScanProcess.command = ["bash", "-c", script, root.syncEffectiveDir]
    syncScanProcess.running = true
  }

  function finishSyncRun() {
    if (syncRequestedWhileRunning && syncConfigured()) {
      syncRequestedWhileRunning = false
      scheduleSync()
    }
  }

  function expandPath(path) {
    var value = String(path || "").trim()
    if (value === "") return ""
    if (value === "~") return home
    if (value.indexOf("~/") === 0) return home + value.substring(1)
    if (value.indexOf("$HOME/") === 0) return home + value.substring(5)
    if (value.charAt(0) !== "/") return home + "/" + value
    return value
  }

  function safeDeviceId(raw) {
    var value = String(raw || "").trim()
    if (value === "") value = Quickshell.env("HOSTNAME") || root.detectedHostname || Quickshell.env("HOST") || Quickshell.env("USER") || "device"
    value = value.replace(/[^A-Za-z0-9_.-]+/g, "-").replace(/^[._-]+|[._-]+$/g, "")
    if (value === "") value = "device"
    return value.length > 80 ? value.substring(0, 80) : value
  }

  function safeSnapshotFileName(rawFileName, rawDeviceId) {
    var value = String(rawFileName || "").trim()
    if (value === "") value = safeDeviceId(rawDeviceId) + ".json"
    value = value.split("/").pop().replace(/[^A-Za-z0-9_.-]+/g, "-").replace(/^[._-]+|[._-]+$/g, "")
    if (value === "") value = safeDeviceId(rawDeviceId) + ".json"
    if (!/\.json$/i.test(value)) value += ".json"
    return value.length > 100 ? value.substring(0, 95) + ".json" : value
  }

  function parseSyncScanOutput(output) {
    var lines = String(output || "").split("\n")
    var snapshots = []
    var currentPath = ""
    var currentJson = []

    function flush() {
      if (currentPath === "") return
      var raw = currentJson.join("\n").trim()
      try {
        var parsed = JSON.parse(raw)
        if (parsed && parsed.providers) snapshots.push(parsed)
      } catch (e) {
        console.warn("agents/sync", "Ignoring bad snapshot", currentPath, e)
      }
      currentPath = ""
      currentJson = []
    }

    for (var i = 0; i < lines.length; i++) {
      var line = lines[i]
      var start = line.match(/^===(.+)===$/)
      if (start && line !== "=== EOM ===") {
        flush()
        currentPath = start[1]
        currentJson = []
        continue
      }
      if (line === "=== EOM ===") {
        flush()
        continue
      }
      if (currentPath !== "") currentJson.push(line)
    }
    flush()

    aggregateData = aggregateSnapshots(snapshots)
    syncStatusText = ""
    syncRevision++
  }

  function cloneValue(value, fallback) {
    if (value === undefined || value === null) return fallback
    try {
      return JSON.parse(JSON.stringify(value))
    } catch (e) {
      return fallback
    }
  }

  function numberValue(value) {
    var n = Number(value || 0)
    return isFinite(n) ? Math.round(n) : 0
  }

  function dateString(date) {
    var y = date.getFullYear()
    var m = String(date.getMonth() + 1).padStart(2, "0")
    var d = String(date.getDate()).padStart(2, "0")
    return y + "-" + m + "-" + d
  }

  function recentDateStrings() {
    var result = []
    for (var offset = 6; offset >= 0; offset--) {
      var date = new Date()
      date.setDate(date.getDate() - offset)
      result.push(dateString(date))
    }
    return result
  }

  function emptyTokenBucket() {
    return { inputTokens: 0, outputTokens: 0, cacheReadInputTokens: 0, cacheCreationInputTokens: 0 }
  }

  // Device-scoped stats add up across machines; account-scoped stats
  // (Fireworks' billing API) are replicas of the same upstream truth on
  // every synced device, so the widest value wins — summing them would
  // double every token per machine.
  function combineNumber(additive, current, value) {
    return additive ? numberValue(current) + numberValue(value) : Math.max(numberValue(current), numberValue(value))
  }

  function combineObjectNumbers(additive, target, source) {
    if (!source) return
    for (var key in source) target[key] = combineNumber(additive, target[key], source[key])
  }

  function aggregateSnapshots(snapshots) {
    var dates = recentDateStrings()
    var devices = {}
    var providers = {}

    function providerAcc(id) {
      if (providers[id]) return providers[id]
      var recentByDay = {}
      for (var d = 0; d < dates.length; d++) recentByDay[dates[d]] = 0
      providers[id] = {
        providerId: id,
        providerName: "",
        ready: false,
        hasLocalStats: false,
        hasPromptStats: false,
        todayPrompts: 0,
        todaySessions: 0,
        todayTotalTokens: 0,
        todayTokensByModel: ({}),
        recentByDay: recentByDay,
        totalPrompts: 0,
        totalSessions: 0,
        activeDays: 0,
        activeDates: ({}),
        modelUsage: ({}),
        devices: ({})
      }
      return providers[id]
    }

    for (var i = 0; i < snapshots.length; i++) {
      var snapshot = snapshots[i]
      var device = safeDeviceId(snapshot.deviceId || "device")
      devices[device] = true
      var snapshotProviders = snapshot.providers || {}
      for (var providerId in snapshotProviders) {
        var stats = snapshotProviders[providerId] || {}
        var acc = providerAcc(String(providerId))
        acc.devices[device] = true
        if (stats.providerName && acc.providerName === "") acc.providerName = String(stats.providerName)
        acc.ready = acc.ready || stats.ready === true
        acc.hasLocalStats = acc.hasLocalStats || stats.hasLocalStats !== false
        // Snapshots from before the field existed only came from agents that
        // count prompts, so a missing value reads as true.
        acc.hasPromptStats = acc.hasPromptStats || stats.hasPromptStats !== false
        var additive = String(stats.scope || "device") !== "account"
        acc.todayPrompts = combineNumber(additive, acc.todayPrompts, stats.todayPrompts)
        acc.todaySessions = combineNumber(additive, acc.todaySessions, stats.todaySessions)
        acc.todayTotalTokens = combineNumber(additive, acc.todayTotalTokens, stats.todayTotalTokens)
        acc.totalPrompts = combineNumber(additive, acc.totalPrompts, stats.totalPrompts)
        acc.totalSessions = combineNumber(additive, acc.totalSessions, stats.totalSessions)
        // Active days overlap between machines, so union the dates rather than
        // summing counts. Snapshots written before activeDates existed only
        // carry a count; the widest one stands in for them.
        var activeDates = Array.isArray(stats.activeDates) ? stats.activeDates : []
        for (var ad = 0; ad < activeDates.length; ad++) acc.activeDates[String(activeDates[ad])] = true
        acc.activeDays = Math.max(acc.activeDays, numberValue(stats.activeDays))
        combineObjectNumbers(additive, acc.todayTokensByModel, stats.todayTokensByModel || {})

        var recent = Array.isArray(stats.recentDays) ? stats.recentDays : []
        for (var r = 0; r < recent.length; r++) {
          var day = recent[r] || {}
          var date = String(day.date || "")
          if (acc.recentByDay[date] !== undefined)
            acc.recentByDay[date] = combineNumber(additive, acc.recentByDay[date], day.messageCount)
        }

        var usage = stats.modelUsage || {}
        for (var modelId in usage) {
          var bucket = acc.modelUsage[modelId]
          if (!bucket) bucket = acc.modelUsage[modelId] = emptyTokenBucket()
          combineObjectNumbers(additive, bucket, usage[modelId] || {})
        }
      }
    }

    var outProviders = {}
    for (var id in providers) {
      var acc = providers[id]
      var recentDays = []
      for (var di = 0; di < dates.length; di++) recentDays.push({ date: dates[di], messageCount: acc.recentByDay[dates[di]] || 0 })
      var providerDevices = Object.keys(acc.devices).sort()
      outProviders[id] = {
        providerId: acc.providerId,
        providerName: acc.providerName,
        ready: acc.ready || providerDevices.length > 0,
        hasLocalStats: acc.hasLocalStats,
        hasPromptStats: acc.hasPromptStats,
        todayPrompts: acc.todayPrompts,
        todaySessions: acc.todaySessions,
        todayTotalTokens: acc.todayTotalTokens,
        todayTokensByModel: acc.todayTokensByModel,
        recentDays: recentDays,
        totalPrompts: acc.totalPrompts,
        totalSessions: acc.totalSessions,
        activeDays: Math.max(acc.activeDays, Object.keys(acc.activeDates).length),
        modelUsage: acc.modelUsage,
        deviceCount: providerDevices.length,
        devices: providerDevices
      }
    }

    return {
      schemaVersion: 1,
      updatedAt: new Date().toISOString(),
      updatedAtMs: Date.now(),
      deviceCount: Object.keys(devices).length,
      devices: Object.keys(devices).sort(),
      providers: outProviders
    }
  }

  // Snapshots keep the field names older Omarchy versions wrote, so a fleet
  // of machines on mixed versions still merges cleanly in both directions.
  function providerSnapshot(record) {
    return {
      providerId: String(record.id),
      providerName: String(record.name || record.id),
      ready: record.ready === true,
      hasLocalStats: record.hasLocalStats !== false,
      hasPromptStats: record.hasPromptStats !== false,
      scope: String(record.scope || "device"),
      todayPrompts: numberValue(record.todayPrompts),
      todaySessions: numberValue(record.todaySessions),
      todayTotalTokens: numberValue(record.todayTotalTokens),
      todayTokensByModel: cloneValue(record.todayTokensByModel, ({})),
      recentDays: cloneValue(record.recentDays, []),
      totalPrompts: numberValue(record.totalPrompts),
      totalSessions: numberValue(record.totalSessions),
      activeDays: numberValue(record.activeDays),
      activeDates: cloneValue(record.activeDates, []),
      modelUsage: cloneValue(record.modelUsage, ({}))
    }
  }

  function localSnapshot() {
    var providerMap = {}
    for (var i = 0; i < agents.length; i++) {
      var record = agents[i] ? agents[i].record : null
      if (!record || !record.id) continue
      if (!providerEnabled(String(record.id))) continue
      providerMap[String(record.id)] = providerSnapshot(record)
    }
    return {
      schemaVersion: 1,
      deviceId: syncEffectiveDeviceId,
      updatedAt: new Date().toISOString(),
      providers: providerMap
    }
  }

  function syncedStatsFor(providerId) {
    var rev = syncRevision
    if (!syncConfigured() || !aggregateData || !aggregateData.providers) return null
    return aggregateData.providers[providerId] || null
  }

  // ---------------------------------------------------------------- format

  function formatTokenCount(n) {
    if (n === undefined || n === null) return I18n.formatNumber(0)
    if (n >= 1e9) return I18n.formatNumber(n / 1e9, 1) + "B"
    if (n >= 1e6) return I18n.formatNumber(n / 1e6, 1) + "M"
    if (n >= 1e3) return I18n.formatNumber(n / 1e3, 1) + "K"
    return I18n.formatNumber(n)
  }

  function modelWordCase(word) {
    if (word === "gpt") return "GPT"
    if (word === "deepseek") return "DeepSeek"
    return word.charAt(0).toUpperCase() + word.slice(1)
  }

  // Model ids arrive hyphenated with the version split across segments
  // (`claude-opus-4-8`, `gpt-5.6-sol`). Rejoin the numeric run into one
  // version and title-case the words around it.
  function friendlyModelName(id) {
    if (!id) return I18n.t("agents.unknownModel")
    var name = String(id).replace(/^claude-/, "").replace(/-\d{8}$/, "")
    var parts = name.split("-")
    var words = []
    var version = []
    for (var i = 0; i < parts.length; i++) {
      var part = parts[i]
      if (part === "") continue
      if (/^\d/.test(part)) {
        version.push(part)
        continue
      }
      if (version.length > 0) {
        words.push(version.join("."))
        version = []
      }
      words.push(modelWordCase(part))
    }
    if (version.length > 0) words.push(version.join("."))
    return words.length > 0 ? words.join(" ") : I18n.t("agents.unknownModel")
  }
}
