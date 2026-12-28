.pragma library

function clamp(v, lo, hi) {
  return Math.max(lo, Math.min(hi, v))
}

// ---------------------------------------------------------- local models

function buildLocalModelLines(models, setups, network, list) {
  var recipes = {}
  for (var r = 0; r < list.length; r++) recipes[list[r].id] = list[r]
  var out = []
  var add = function(model, host) {
    var target = host ? host + "/" + model.recipe : model.recipe
    var recipe = host ? {} : (recipes[model.recipe] || {})
    out.push({
      providerId: "local",
      providerName: model.name || model.recipe,
      lineId: "local/" + target,
      iconId: model.vendor || "local",
      localModel: {
        target: target,
        host: host || "",
        decode_tok_s: model.decode_tok_s != null ? model.decode_tok_s : recipe.decode_tok_s,
        context: model.ctx != null ? model.ctx : recipe.context,
        memory_gib: recipe.memory_gib,
        ram_gib: recipe.ram_gib,
        best: recipe.best === true
      }
    })
  }
  for (var id in models)
    if (models[id].kind === "text") add(models[id], "")
  // A setup started from here, before status.json lists it.
  for (var s = 0; s < setups.length; s++)
    if (!models[setups[s].recipe] && setups[s].kind === "text") add(setups[s], "")
  for (var nid in network) {
    var shared = network[nid]
    if (shared.kind === "text" && shared.unit === "active" && shared.paired === true && String(shared.offline || "") === "") add(shared, shared.host)
  }
  return out
}

function sortLocalOffers(offers) {
  return offers.slice().sort(function(a, b) { return (b.best ? 1 : 0) - (a.best ? 1 : 0) })
}

function localSettingUp(model) {
  return !!model && (model.panelSetup === true || model.unit === "installing")
}

// A model on this machine that the memory free now can't start: one set up
// that the engine judged too big, or a recipe needing more than is free,
// which isn't set up then, as it couldn't run. What it needs and what's
// free, either -1 where unknown; null when it fits, or when it's already
// being set up or started from here.
function memoryShort(target, needsGib, model, settingUpLocal, freeGib) {
  if (target === settingUpLocal || localSettingUp(model)) return null
  var free = freeGib != null ? freeGib : -1
  var needs = needsGib != null ? Number(needsGib) : -1
  var stopped = !!model && (model.unit === "inactive" || model.unit === "failed")
  if (stopped ? model.fits !== false : (!!model || needs < 0 || free < 0 || needs <= free)) return null
  return { needs: needs, free: free }
}

function memoryShortText(shortfall, I18n) {
  if (shortfall.needs < 0 || shortfall.free < 0 || shortfall.needs <= shortfall.free) return I18n.t("localModels.notEnoughMemory")
  return I18n.t("agents.memoryShort").arg(I18n.formatNumber(shortfall.needs, 0))
    .arg(I18n.formatNumber(shortfall.free, shortfall.free < 10 ? 1 : 0))
}

function showLocalModelUnavailable(offerCount, recipes, models) {
  if (recipes === null || offerCount > 0 || Object.values(models).some(function(model) {
    return model.kind === "text" && model.fits === true && model.unit !== "removing"
  })) return false
  return recipes.every(function(recipe) { return recipe.kind !== "text" || recipe.available === false })
}

function offerRecommended(offer, localCount) {
  return !!offer && offer.host === "" && !offer.link && offer.best === true && localCount > 1
}

// A model removed from this machine is no longer added, so set up again
// it's offered on the add screen first. One still being set up, handing off
// to the background unit, or downloading isn't installed yet either, and stays.
function findRemovedLocalModels(added, models, setups, recipes, settingUp, handingOff) {
  var pending = handingOff || []
  return (added || []).filter(function(target) {
    return target.indexOf("/") < 0
      && target !== settingUp
      && pending.indexOf(target) < 0
      && !(models && models[target])
      && !(setups || []).some(function(row) { return row.recipe === target })
      && (recipes || []).some(function(recipe) { return String(recipe.id) === target && recipe.installed === false })
  })
}

// A start or stop runs steadily to 90% at the time the last one took, then
// keeps creeping toward 98%, so one that runs long reads as slow, not stuck.
function phaseProgress(elapsed, expected) {
  if (!(expected > 0)) return 0
  if (elapsed <= expected) return 0.9 * elapsed / expected
  return 0.9 + 0.08 * (1 - Math.exp(-(elapsed - expected) / expected))
}

// How long a start or stop took last time, or a guess where none has run.
function expectedLoadSeconds(model) {
  return Number(model && model.expected_load_seconds) || 60
}

function expectedStopSeconds(model) {
  return Number(model && model.expected_stop_seconds) || 10
}

// How far an update is, as one bar from the press until the model is
// updated: waiting its turn, its download (the engine's bytes, or time where
// an engine reports none), then, when it ran, the old one stopping and the
// new one loading. A model that was stopped is stopped again at the end.
function updateProgress(model, startedMs, nowMs) {
  var seconds = function(fromMs) { return Math.max(0, (nowMs - (fromMs || nowMs)) / 1000) }
  var share = function(elapsed, expected) { return phaseProgress(elapsed, expected) / 0.98 }
  if (model.updating === true && model.unit === "deactivating")
    return 0.7 + 0.05 * share(seconds(Number(model.since_ms)), expectedStopSeconds(model))
  if (model.updating === true && model.unit === "activating")
    return 0.75 + 0.23 * share(seconds(Number(model.since_ms)), expectedLoadSeconds(model))
  var progress = model.update_progress
  if (!progress) return 0.7 * share(seconds(startedMs), 120)
  if (progress.phase === "downloading" && Number(progress.total_bytes) > 0)
    return 0.05 + 0.65 * Math.min(1, Number(progress.done_bytes) / Number(progress.total_bytes))
  return 0.05 * share(seconds(startedMs), 10)
}

// A model's download speed beside its bar, in the decimal units downloads
// are counted in.
function downloadRate(rate, I18n) {
  return rate > 0 ? I18n.t("agents.downloadRate").arg(I18n.formatNumber(Math.round(rate / 1e6), 0)) : ""
}

// What a model on this machine is doing, as a meter: its title, how far
// along (by the download's bytes, or by time against what that took last
// time), and the download's speed. Failed, the title says why, and the
// logs say more when there are any. Null for a model running or at rest,
// but one just asked to start, `starting`, is already loading.
function localMeter(model, starting, nowMs, I18n) {
  if (!model) return null
  var install = model.install || {}
  var elapsed = Math.max(0, (nowMs - Number(model.since_ms || nowMs)) / 1000)
  var timed = function(title, expected) { return { title: title, value: phaseProgress(elapsed, expected), rate: "" } }
  if (model.unit === "removing") return timed(I18n.t("localModels.removingMeter"), Number(model.expected_remove_seconds) || 10)
  if ((model.unit === "installing" && install.phase === "failed") || (["active", "activating", "deactivating"].indexOf(model.unit) < 0 && String(model.error || "") !== ""))
    return { title: String(model.error || "") || I18n.t("localModels.setupFailed"), value: -1, rate: "", failed: true, logs: true }
  // Stopped, and too big for the memory free now.
  if ((model.unit === "inactive" || model.unit === "failed") && model.fits === false)
    return { title: String(model.fit_reason || "") || I18n.t("localModels.notEnoughMemory"), value: -1, rate: "", failed: true }
  if (model.unit === "installing" && install.phase === "dependencies") return timed(I18n.t("localModels.installingMeter"), 30)
  if (model.unit === "installing") {
    var total = Number(install.total_bytes) || 0
    return { title: "", value: total > 0 ? (Number(install.done_bytes) || 0) / total : 0,
             rate: downloadRate(Number(install.rate_bytes_s) || 0, I18n), downloading: true }
  }
  if (model.unit === "activating") return timed(I18n.t("localModels.loadingMeter"), expectedLoadSeconds(model))
  if (model.unit === "deactivating") return timed(I18n.t("localModels.stoppingMeter"), expectedStopSeconds(model))
  // Between the press and the engine saying it's loading.
  if (starting && model.unit !== "active") return { title: I18n.t("localModels.loadingMeter"), value: 0, rate: "" }
  return null
}

// What a model on this machine offers on its line. One the catalog has
// moved on from offers its update, running or stopped, but not while it
// loads, stops or is updated already. Sharing shows only while it runs:
// where Tailscale can serve it, or where it's shared already, so it can
// always be stopped. A stopped model stays shared and is served again when
// it starts.
function localActions(model, canShare) {
  if (!model || model.unit === "removing" || model.unit === "installing") return []
  var actions = []
  if (model.update && model.updating !== true && ["active", "inactive", "failed"].indexOf(model.unit) >= 0) actions.push("update")
  if (model.unit === "active" && (canShare || model.shared === true)) actions.push("share")
  if (model.unit !== "deactivating") actions.push("toggle")
  return actions
}

function localStartBlocked(model) {
  return !!model && model.unit !== "active" && model.unit !== "activating" && model.fits === false
}

// What pressing update means: how much it downloads, once the engine has
// sized it, and that the model restarts.
function updateTip(model, I18n) {
  var bytes = Number(model && model.update && model.update.download_bytes) || 0
  if (bytes >= 1e8) return I18n.t("localModels.updateDownloadGb").arg(I18n.formatNumber(bytes / 1e9, 1))
  if (bytes > 0) return I18n.t("localModels.updateDownloadMb").arg(I18n.formatNumber(Math.max(1, Math.round(bytes / 1e6)), 0))
  return I18n.t("localModels.update")
}

function ownModelFacts(recipe, I18n) {
  var facts = []
  if (recipe.memory_gib != null) facts.push(I18n.t("localModels.memoryFact").arg(I18n.formatNumber(recipe.memory_gib, 0)))
  if (recipe.decode_tok_s != null) facts.push(I18n.t("localModels.speedFact").arg(I18n.formatNumber(Math.round(recipe.decode_tok_s), 0)))
  if (recipe.context != null) facts.push(I18n.t("localModels.contextFact").arg(I18n.formatNumber(Math.round(Number(recipe.context) / 1024), 0)))
  return facts.join(" · ")
}

// ---------------------------------------------------------------- limits

// Claude spells its windows out ("Session (5-hour)"), Codex abbreviates
// them ("5h window", "30m window"). Both have to land on the same record.
function windowIsLong(text) {
  return text.indexOf("week") >= 0 || text.indexOf("7-day") >= 0 || text.indexOf("seven") >= 0
    || text.indexOf("month") >= 0 || text.indexOf("30-day") >= 0
}

function windowSpanMs(label) {
  var text = String(label || "").toLowerCase()
  if (text.indexOf("month") >= 0 || text.indexOf("30-day") >= 0) return 30 * 24 * 3600 * 1000
  if (windowIsLong(text)) return 7 * 24 * 3600 * 1000
  var hours = text.match(/(\d+)\s*-?\s*h(?:our)?\b/)
  if (hours) return Number(hours[1]) * 3600 * 1000
  var minutes = text.match(/(\d+)\s*-?\s*m(?:in(?:ute)?s?)?\b/)
  if (minutes) return Number(minutes[1]) * 60 * 1000
  return 0
}

function windowTitle(label) {
  var text = String(label || "").toLowerCase()
  if (text.indexOf("month") >= 0) return "Monthly"
  if (windowIsLong(text)) return "Weekly"
  if (text.indexOf("session") >= 0 || windowSpanMs(label) > 0) return "Session"
  var plain = String(label || "").replace(/\s*\(.*\)\s*/, "").trim()
  return plain === "" ? "Limit" : plain
}

// A collector that already knows which window a limit belongs to says so,
// and that beats reading it back out of the label: a model-scoped limit is
// titled after its model, and a name like "Opus 5 (1M context)" would parse
// as a one-minute window.
function limitWindow(label, percent, resetAt, title, nowMs) {
  var reset = new Date(String(resetAt || "")).getTime()
  var expired = isFinite(reset) && reset <= nowMs
  return {
    title: String(title || "") !== "" ? String(title) : windowTitle(label),
    percent: expired ? 0 : Number(percent),
    resetAt: expired ? "" : String(resetAt || "")
  }
}

function limitWindows(p, nowMs) {
  if (!p) return []
  var out = []
  var list = p.limits || []
  for (var i = 0; i < list.length; i++) {
    var entry = list[i] || {}
    var percent = Number(entry.percent)
    if (percent >= 0) out.push(limitWindow(entry.label, percent, entry.resetsAt, entry.title, nowMs))
  }
  return out
}

// A model-scoped window ("Fable Weekly") is its own allowance, but it runs
// on the same clock as the window it's named for, so it's shown attached to
// that row rather than as a row of its own. One with nothing to attach to
// still gets its own row.
function scopedPart(title) {
  var match = String(title || "").match(/^(.+) (Session|Weekly|Monthly)$/)
  return match ? { model: match[1], window: match[2] } : null
}

function displayWindows(p, nowMs) {
  var windows = limitWindows(p, nowMs)
  var out = []
  var byTitle = {}
  for (var i = 0; i < windows.length; i++) {
    if (scopedPart(windows[i].title)) continue
    windows[i].scoped = []
    out.push(windows[i])
    byTitle[windows[i].title] = windows[i]
  }
  for (var j = 0; j < windows.length; j++) {
    var part = scopedPart(windows[j].title)
    if (!part) continue
    var base = byTitle[part.window]
    if (base) {
      base.scoped.push({ title: part.model, percent: windows[j].percent, resetAt: windows[j].resetAt })
    } else {
      windows[j].scoped = []
      out.push(windows[j])
    }
  }
  return out
}

// The window that decides how much room is left: the fullest of the rows,
// since that stops the next prompt. A model-scoped allowance only stops that
// model, so it rides its row without deciding.
function bindingWindow(p, nowMs) {
  var windows = displayWindows(p, nowMs)
  var best = null
  for (var i = 0; i < windows.length; i++) {
    if (!best || windows[i].percent > best.percent) best = windows[i]
  }
  return best
}

function resetMsFor(w, nowMs) {
  if (!w || w.resetAt === "") return -1
  var ms = new Date(w.resetAt).getTime()
  return isFinite(ms) ? ms - nowMs : -1
}

function formatDuration(ms, I18n) {
  if (!(ms > 0)) return I18n.t("agents.durationNow")
  var minutes = Math.floor(ms / 60000)
  var hours = Math.floor(minutes / 60)
  var days = Math.floor(hours / 24)
  if (days > 0) return I18n.t("agents.durationDaysHours").arg(I18n.formatNumber(days)).arg(I18n.formatNumber(hours % 24))
  if (hours > 0) return I18n.t("agents.durationHoursMinutes").arg(I18n.formatNumber(hours)).arg(I18n.formatNumber(minutes % 60))
  return I18n.t("agents.durationMinutes").arg(I18n.formatNumber(Math.max(1, minutes)))
}

// Window titles stay English in the records, where scopedPart() and the
// collectors match on them; only what reaches the screen is translated.
function windowDisplayTitle(title, I18n) {
  var value = String(title || "")
  if (value === "Session") return I18n.t("agents.windowSession")
  if (value === "Weekly") return I18n.t("agents.windowWeekly")
  if (value === "Monthly") return I18n.t("agents.windowMonthly")
  if (value === "Spend limit") return I18n.t("agents.windowSpendLimit")
  if (value === "Limit") return I18n.t("agents.windowLimit")
  var part = scopedPart(value)
  if (part && part.window === "Session") return I18n.t("agents.modelSession").arg(part.model)
  if (part && part.window === "Weekly") return I18n.t("agents.modelWeekly").arg(part.model)
  if (part && part.window === "Monthly") return I18n.t("agents.modelMonthly").arg(part.model)
  return value
}

function scopedAllowanceText(scoped, title, I18n) {
  var percent = I18n.formatNumber(Math.round(scoped.percent * 100))
  var value = String(title || "")
  if (value === "Session") return I18n.t("agents.scopedSession").arg(scoped.title).arg(percent)
  if (value === "Weekly") return I18n.t("agents.scopedWeekly").arg(scoped.title).arg(percent)
  if (value === "Monthly") return I18n.t("agents.scopedMonthly").arg(scoped.title).arg(percent)
  return I18n.t("agents.scopedOther").arg(scoped.title).arg(percent).arg(windowDisplayTitle(value, I18n))
}

// The collectors write a fixed English status; the ones that reach the
// screen are shown in the current language.
function statusDisplayText(status, I18n) {
  var value = String(status || "")
  if (value === "Balance unavailable") return I18n.t("agents.balanceUnavailable")
  if (value === "Out of credits") return I18n.t("agents.outOfCredits")
  var limits = value.match(/^(.+) limits unavailable$/)
  if (limits) return I18n.t("agents.providerLimitsUnavailable").arg(limits[1])
  var provider = value.match(/^(.+) unavailable$/)
  if (provider) return I18n.t("agents.providerUnavailable").arg(provider[1])
  if (value === "Sign-in expired") return I18n.t("agents.signInExpired")
  if (value === "Waiting for auth") return I18n.t("agents.waitingForAuth")
  if (value === "Limits paused") return I18n.t("agents.limitsPaused")
  return value
}

// The usage collectors cache their help lines in English, so the fixed
// ones are translated here; commands stay verbatim as arguments, and raw
// error text from a provider passes through as it came.
function helpDisplayText(text, I18n) {
  var value = String(text || "")
  switch (value) {
  case "Run `claude auth login` to restore authoritative usage.":
    return I18n.t("agents.helpRunToRestoreUsage").arg("`claude auth login`")
  case "Run `codex login` to authenticate.":
    return I18n.t("agents.helpRunToAuthenticate").arg("`codex login`")
  case "Start Grok, or run `grok login`, to sign in.":
    return I18n.t("agents.helpStartOrRunToSignIn").arg("Grok").arg("`grok login`")
  case "Start Grok to see its limits; signing in again is not needed.":
    return I18n.t("agents.helpStartToSeeLimits").arg("Grok")
  case "Grok's saved sign-in expired. Start Grok to refresh it.":
    return I18n.t("agents.helpSignInExpired").arg("Grok")
  case "Set FIREWORKS_API_KEY, run `firectl set-api-key`, or sign in to Fireworks in pi or opencode.":
    return I18n.t("agents.helpFireworksSignIn").arg("FIREWORKS_API_KEY").arg("`firectl set-api-key`")
  case "codex not found in PATH":
    return I18n.t("agents.helpNotInPath").arg("codex")
  case "Fireworks usage scan failed":
    return I18n.t("agents.helpScanFailed").arg("Fireworks")
  }
  return value
}

// ---------------------------------------------------------------- balance & spend

// A prepaid account runs low the way a subscription window fills up: the
// last 10% of the funded credits lights the same alarm.
function balanceAlarming(b) {
  return !!b && b.funded > 0 && b.remaining / b.funded <= 0.1
}

function currencyPrefix(currency) {
  var code = String(currency || "USD").toUpperCase()
  if (code === "USD") return "$"
  if (code === "EUR") return "€"
  if (code === "GBP") return "£"
  return code + " "
}

function formatMoney(value, currency, I18n) {
  var amount = Number(value)
  if (!isFinite(amount)) amount = 0
  return currencyPrefix(currency) + I18n.formatNumber(amount, 2)
}

function spendAlarming(s) {
  return !!s && s.cap > 0 && s.amount / s.cap >= 0.9
}

function spendValueText(s, I18n) {
  if (!s) return ""
  var amount = formatMoney(s.amount, s.currency, I18n)
  // Added up from this machine's sessions, so only about what was billed.
  if (s.estimated) return I18n.t("agents.spendEstimated").arg(amount)
  return s.cap > 0 ? I18n.t("agents.spendOfCap").arg(amount).arg(formatMoney(s.cap, s.currency, I18n)) : amount
}

// ---------------------------------------------------------------- summary

function summarizeUsage(providers, friendlyModelName) {
  var week = 0
  var today = 0
  var prompts = 0
  var sessions = 0
  var byDay = {}
  var byModel = {}
  for (var i = 0; i < providers.length; i++) {
    var p = providers[i]
    var days = p.recentDays || []
    for (var d = 0; d < days.length; d++) {
      var tokens = Number(days[d].messageCount || 0)
      week += tokens
      byDay[days[d].date] = (byDay[days[d].date] || 0) + tokens
    }
    today += Number(p.todayTotalTokens || 0)
    if (p.hasPromptStats !== false) {
      prompts += Number(p.todayPrompts || 0)
      sessions += Number(p.todaySessions || 0)
    }
    var models = p.modelUsage || {}
    for (var id in models) {
      var bucket = models[id] || {}
      var total = Number(bucket.inputTokens || 0) + Number(bucket.outputTokens || 0)
        + Number(bucket.cacheReadInputTokens || 0) + Number(bucket.cacheCreationInputTokens || 0)
      var name = friendlyModelName(id)
      byModel[name] = (byModel[name] || 0) + total
    }
  }
  var topModel = ""
  for (var model in byModel) if (topModel === "" || byModel[model] > byModel[topModel]) topModel = model
  var busiest = ""
  for (var date in byDay) if (busiest === "" || byDay[date] > byDay[busiest]) busiest = date
  return {
    week: week,
    today: today,
    prompts: prompts,
    sessions: sessions,
    topModel: topModel,
    topModelTokens: topModel !== "" ? byModel[topModel] : 0,
    busiestDate: busiest,
    busiestTokens: busiest !== "" ? byDay[busiest] : 0
  }
}
