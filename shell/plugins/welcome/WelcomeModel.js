// What Welcome offers and what Ready runs. Choices that live in the menu
// (workspace layout, dictation, Tailscale) are read from omarchy-menu.jsonc
// and the user's extension so added rows, translations and guards stay in one
// place (docs/welcome.md). Plain JavaScript that Node can load, like MenuModel.js.

function translator(tr) {
  return typeof tr === "function" ? tr : function(key, english) { return english }
}

// Handles both JS Arrays and Qt 6 QVariantList values bridged through QML.
function isList(value) {
  return !!value && typeof value.length === "number" && typeof value !== "string"
}

function pushAll(target, source) {
  if (!isList(source)) return
  for (var i = 0; i < source.length; i++) target.push(source[i])
}

// The tour's steps, in order: Keys -> Layout -> Theme -> Dictation -> Tailscale.
// `value` reads what omarchy-welcome-apply takes for `flag` out of a menu row's
// action so the tour runs the same action in order.
var STEPS = [
  { id: "keys", kind: "info" },
  { id: "layout", kind: "choice", menu: "appearance.workspace-layout", flag: "--layout",
    value: /^omarchy-hyprland-workspace-layout-default (dwindle|scrolling|floating)$/,
    standard: "dwindle" },
  { id: "theme", kind: "theme" },
  { id: "dictation", kind: "choice", menu: "setup.default.dictation", flag: "--dictation",
    value: /^omarchy-default-dictation ([a-z0-9][a-z0-9-]*)$/ },
  { id: "tailscale", kind: "toggle", row: "install.service.tailscale", flag: "--tailscale",
    value: /^omarchy-launch-floating-terminal-with-presentation omarchy-install-service-tailscale$/ }
]

var HEX_COLOR = /^#[0-9a-fA-F]{6}$/

function stepTitle(id, entry, t) {
  if (id === "keys") return t("welcome.keysTitle", "Four shortcuts to start")
  if (id === "layout") return t("welcome.layoutTitle", "Workspace Layout")
  if (id === "theme") return t("welcome.themeTitle", "Theme")
  if (id === "dictation") return t("welcome.dictationTitle", "Dictation")
  return (entry && entry.label) || "Tailscale"
}

function stepDescription(id, t) {
  switch (id) {
  case "keys": return t("welcome.keysDescription", "Omarchy is driven from the keyboard. Arrow through these to see each one.")
  case "layout": return t("welcome.layoutDescription", "How windows arrange on new workspaces. Omarchy tiles by default; press Super + L to switch.")
  case "theme": return t("welcome.themeDescription", "Pick a look. It changes the whole desktop as you choose, and you can switch again any time from the Omarchy menu.")
  case "dictation": return t("welcome.dictationDescription", "After setup, hold Right Alt to dictate, or tap Alt + Space to start and stop.")
  case "tailscale": return t("welcome.tailscaleDescription", "Connect your devices on a private, encrypted network and send files between them. Remote terminal access requires separate SSH setup.")
  }
  return ""
}

function optionSubtitle(id, entry, t) {
  switch (id) {
  case "appearance.workspace-layout.dwindle": return t("welcome.layoutTilingDetail", "Windows split the screen, nothing overlaps")
  case "appearance.workspace-layout.floating": return t("welcome.layoutFloatingDetail", "Free windows with a dock")
  case "appearance.workspace-layout.scrolling": return t("welcome.layoutScrollingDetail", "Columns on an endless strip")
  case "setup.default.dictation.dictate": return t("welcome.dictationDictateDetail", "On-device \u{b7} 420 MB English")
  case "setup.default.dictation.superwhisper": return t("welcome.dictationSuperwhisperDetail", "Cloud or on-device")
  case "setup.default.dictation.voxtype": return t("welcome.dictationVoxtypeDetail", "On-device · 150 MB English")
  case "setup.default.dictation.hex": return t("welcome.dictationHexDetail", "On-device · Model download")
  case "install.service.tailscale": return t("welcome.tailscaleDetail", "You’ll need a Tailscale account. A sign-in link appears after installation.")
  }
  return (entry && entry.description) || ""
}

// Superwhisper's processing place belongs to the mode, not the backend.
function dictationPlace(id) {
  if (id === "setup.default.dictation.voxtype" || id === "setup.default.dictation.hex" || id === "setup.default.dictation.dictate") return "device"
  return ""
}

// Layout cards draw a pictogram. Local-only dictation backends share a chip.
function optionIcon(stepId, id, entry) {
  if (stepId === "layout") return { icon: "\u{f10ac}", iconFont: "" }
  if (dictationPlace(id) === "device") return { icon: "\u{f035b}", iconFont: "" }
  return { icon: (entry && entry.icon) || "", iconFont: (entry && entry.iconFont) || "" }
}

// ------------------------------------------------------------- menu & guards

function entryOf(items, id) {
  return items && items[id] ? items[id] : null
}

// Rows that only stand in for another while Alt is held.
function altStandIns(items, order) {
  var ids = {}
  var list = isList(order) ? order : []
  for (var i = 0; i < list.length; i++) {
    var entry = entryOf(items, list[i])
    var standIn = entry && entry.alt ? entryOf(items, entry.alt) : null
    if (standIn && standIn.kind === "action") ids[standIn.id] = true
  }
  return ids
}

function childrenOf(items, order, parentId, skip) {
  var out = []
  var list = isList(order) ? order : []
  var standIns = skip || altStandIns(items, order)
  for (var i = 0; i < list.length; i++) {
    var entry = entryOf(items, list[i])
    if (entry && entry.parent === parentId && !standIns[entry.id]) out.push(entry)
  }
  return out
}

function guardAnswer(guards, entry, key) {
  return !!entry[key] && !!(guards && guards[key] && guards[key][entry.id])
}

// Unanswered visibility or disabled guards on a partial batch treat the row as
// unavailable rather than guessing. An unanswered `checked` stays unknown.
function unanswered(guards, entry, key) {
  return !!entry[key] && !!(guards && guards.partial) && !(guards[key] && entry.id in guards[key])
}

function hidden(guards, entry) {
  if (entry.when && guards && guards.when && guards.when[entry.id] === false) return true
  return unanswered(guards, entry, "when") || unanswered(guards, entry, "disabled")
}

function reachable(items, guards, id) {
  var entry = entryOf(items, id)
  for (var depth = 0; entry && depth < 32; depth++) {
    if (hidden(guards, entry) || guardAnswer(guards, entry, "disabled")) return false
    entry = entryOf(items, entry.parent)
  }
  return true
}

function stageArgs(step, action) {
  if (!step || !step.value) return null
  var match = step.value.exec(String(action || ""))
  if (!match) return null
  return match.length > 1 ? [step.flag, match[1]] : [step.flag]
}

// The menu entries whose guards the tour actually reads: the direct rows of
// workspace layout and dictation, the Tailscale row, and each ancestor chain.
function guardEntries(items, order) {
  var out = {}
  var skip = altStandIns(items, order)

  function above(id) {
    var entry = entryOf(items, id)
    for (var depth = 0; entry && depth < 32; depth++) {
      out[entry.id] = entry
      entry = entryOf(items, entry.parent)
    }
  }

  for (var i = 0; i < STEPS.length; i++) {
    var step = STEPS[i]
    if (step.menu) {
      above(step.menu)
      var children = childrenOf(items, order, step.menu, skip)
      for (var j = 0; j < children.length; j++) out[children[j].id] = children[j]
    } else if (step.row) {
      above(step.row)
    }
  }
  return out
}

function answeredAll(entries, guards) {
  for (var id in entries) {
    var entry = entries[id]
    if (entry.when && !(guards.when && id in guards.when)) return false
    if (entry.disabled && !(guards.disabled && id in guards.disabled)) return false
  }
  return true
}

function parseGuards(raw) {
  var out = { when: {}, checked: {}, disabled: {} }
  var keys = { w: "when", c: "checked", d: "disabled" }
  var lines = String(raw || "").split("\n")

  for (var i = 0; i < lines.length; i++) {
    var match = /^(.+):([wcd]):([01])$/.exec(lines[i].trim())
    if (match) out[keys[match[2]]][match[1]] = match[3] === "1"
  }
  return out
}

// ------------------------------------------------------------- themes & modes

// Matches `omarchy-theme-list`: dashes become spaces and each word is capitalized.
function formatThemeName(id) {
  return String(id || "").replace(/(^|-)([a-z])/g, function(_, sep, ch) {
    return (sep ? " " : "") + ch.toUpperCase()
  }).replace(/-/g, " ")
}

// Parses `themes.sh` output into `{ id, name, accent, background, foreground, dots[] }`.
// A minimal theme needs only a background and foreground.
function parseThemes(raw) {
  var out = []
  var indexById = {}
  var current = null

  function finish() {
    if (!current) return
    current.accent = current.accent || current.blue || current.foreground
    if (!HEX_COLOR.test(current.background) || !HEX_COLOR.test(current.foreground) || !HEX_COLOR.test(current.accent)) {
      current = null
      return
    }
    var dots = []
    var dotKeys = ["red", "yellow", "green", "blue", "magenta"]
    for (var d = 0; d < dotKeys.length; d++) {
      var col = current[dotKeys[d]]
      if (HEX_COLOR.test(col)) dots.push(col)
    }
    var item = {
      id: current.id,
      name: formatThemeName(current.id),
      accent: current.accent,
      background: current.background,
      foreground: current.foreground,
      dots: dots
    }
    if (current.id in indexById) out[indexById[current.id]] = item
    else {
      indexById[current.id] = out.length
      out.push(item)
    }
    current = null
  }

  var lines = String(raw || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i].trim()
    if (line.indexOf("===THEME===") === 0) {
      finish()
      var id = line.slice(11).trim()
      if (id !== "" && id.indexOf("/") === -1 && id.charAt(0) !== ".") {
        current = { id: id, accent: "", background: "", foreground: "" }
      }
      continue
    }
    if (!current) continue
    var match = /^(accent|background|foreground|red|yellow|green|blue|magenta)\s*=\s*"([^"]*)"/.exec(line)
    if (match) current[match[1]] = match[2].trim()
  }
  finish()
  return out
}

// Check the active variant's downloads before folding offline_lite into offline.
// An unreadable probe leaves processing unknown.
function parseSuperwhisperMode(raw) {
  var data
  try { data = JSON.parse(raw || "{}") } catch (e) { return "" }
  var mode = data && typeof data.processing === "string" ? data.processing : ""
  if (mode === "cloud") return "cloud"
  if ((mode !== "offline" && mode !== "offline_lite") || !Array.isArray(data.processingModes)) return ""
  var active = data.processingModes.filter(function(row) { return row && row.value === mode })
  if (active.length !== 1 || !Array.isArray(active[0].missing)) return ""
  var models = data.selectionModels
  if (models !== undefined && (!Array.isArray(models) || !models.length)) return ""
  return active[0].missing.length || (models && models.some(function(m) { return !m || m.ready !== true }))
    ? "offline-missing" : "offline"
}

// ------------------------------------------------------------- tour steps

function optionSubOptions(entryId, dictationMode, t) {
  if (entryId === "setup.default.dictation.superwhisper") {
    var needsDownload = dictationMode === "offline-missing"
    return [
      {
        id: "cloud",
        label: t("welcome.dictationModeCloud", "Cloud"),
        detail: t("welcome.dictationModeCloudDetail", "Nothing to download"),
        icon: "\u{f0c2}",
        place: "cloud",
        current: dictationMode === "cloud",
        args: ["--dictation-mode", "cloud"]
      },
      {
        id: "offline",
        label: t("welcome.dictationModeLocal", "On-device"),
        detail: needsDownload ? t("welcome.dictationModeLocalMissing", "Download needed")
          : t("welcome.dictationModeLocalDetail", "Private \u{b7} downloads a model"),
        icon: "\u{f035b}",
        place: "device",
        current: dictationMode === "offline",
        needsDownload: needsDownload,
        args: ["--dictation-mode", "offline"]
      }
    ]
  }
  return []
}

function choiceOption(entry, guards, step, dictationMode, t) {
  var args = stageArgs(step, entry.action)
  if (!args || entry.kind !== "action" || hidden(guards, entry) || guardAnswer(guards, entry, "disabled")) return null
  var current = guardAnswer(guards, entry, "checked")
  var glyph = optionIcon(step.id, entry.id, entry)
  var subs = optionSubOptions(entry.id, dictationMode, t)
  return {
    id: entry.id,
    label: entry.label,
    summaryLabel: entry.label,
    detail: optionSubtitle(entry.id, entry, t),
    icon: glyph.icon,
    iconFont: glyph.iconFont,
    pictogram: step.id === "layout" ? args[1] : "",
    place: dictationPlace(entry.id),
    standard: !!step.standard && args.length > 1 && args[1] === step.standard,
    current: current,
    subOptions: subs,
    args: args
  }
}

function buildStep(step, items, order, guards, themes, dictationMode, t, skip) {
  if (step.id === "keys") {
    return {
      id: "keys",
      kind: "info",
      title: stepTitle("keys", null, t),
      description: stepDescription("keys", t),
      scene: "keys",
      options: [
        {
          id: "keys.menu",
          shot: "menu",
          keys: ["Super", "Space"],
          label: t("welcome.keysMenu", "Omarchy menu"),
          detail: t("welcome.keysMenuDetail", "Apps, settings, and more")
        },
        {
          id: "keys.terminal",
          shot: "terminal",
          keys: ["Super", "Return"],
          label: t("welcome.keysTerminal", "Terminal"),
          detail: t("welcome.keysTerminalDetail", "Open a new terminal")
        },
        {
          id: "keys.close",
          shot: "close",
          keys: ["Super", "W"],
          label: t("welcome.keysClose", "Close window"),
          detail: t("welcome.keysCloseDetail", "Close the focused window")
        },
        {
          id: "keys.hotkeys",
          shot: "hotkeys",
          keys: ["Super", "K"],
          label: t("welcome.keysHotkeys", "All hotkeys"),
          detail: t("welcome.keysHotkeysDetail", "The full cheat sheet, on screen")
        }
      ]
    }
  }

  if (step.id === "theme") {
    if (!isList(themes) || themes.length < 2) return null
    return {
      id: "theme",
      kind: "theme",
      title: stepTitle("theme", null, t),
      description: stepDescription("theme", t),
      themes: themes
    }
  }

  if (step.kind === "choice" && step.menu) {
    var menuEntry = entryOf(items, step.menu)
    if (!menuEntry || !reachable(items, guards, step.menu)) return null
    var children = childrenOf(items, order, step.menu, skip)
    var options = []
    for (var i = 0; i < children.length; i++) {
      var opt = choiceOption(children[i], guards, step, dictationMode, t)
      if (opt) options.push(opt)
    }
    if (options.length === 0) return null
    return {
      id: step.id,
      kind: "choice",
      title: stepTitle(step.id, menuEntry, t),
      description: stepDescription(step.id, t),
      scene: step.id,
      icon: menuEntry.icon || "",
      iconFont: menuEntry.iconFont || "",
      options: options
    }
  }

  if (step.id === "tailscale" && step.row) {
    var row = entryOf(items, step.row)
    if (!row || row.kind !== "action" || !reachable(items, guards, step.row)) return null
    var args = stageArgs(step, row.action)
    if (!args) return null
    return {
      id: "tailscale",
      kind: "toggle",
      title: stepTitle("tailscale", row, t),
      description: stepDescription("tailscale", t),
      scene: "tailscale",
      icon: row.icon || "",
      iconFont: row.iconFont || "",
      option: {
        id: row.id,
        label: t("welcome.tailscaleAdd", "Set up Tailscale"),
        summaryLabel: t("welcome.tailscaleSummary", "Install and sign in"),
        detail: optionSubtitle(row.id, row, t),
        icon: row.icon || "",
        iconFont: row.iconFont || "",
        args: args
      }
    }
  }

  return null
}

// The welcome tour's steps, omitting any step with nothing to offer on this machine.
function tourSteps(items, order, guards, themes, dictationMode, tr) {
  var t = translator(tr)
  var skip = altStandIns(items, order)
  var out = []

  for (var i = 0; i < STEPS.length; i++) {
    var built = buildStep(STEPS[i], items, order, guards, themes, dictationMode || "", t, skip)
    if (built) out.push(built)
  }
  return out
}

function optionById(step, id) {
  if (!step || !isList(step.options)) return null
  for (var i = 0; i < step.options.length; i++) if (step.options[i].id === id) return step.options[i]
  return null
}

function currentOption(step) {
  if (!step || step.kind !== "choice") return null
  for (var i = 0; i < step.options.length; i++) if (step.options[i].current) return step.options[i]
  return null
}

// A step's effective pick:
// - Info step: staged option or options[0].
// - Choice step: staged option if still offered, null if explicitly kept
//   unstaged (""), else the machine's current option (or null if none matched).
// - Toggle step: step.option when staged[step.id] === true, else null (off).
function pick(step, staged) {
  if (!step) return null
  var value = staged ? staged[step.id] : undefined
  if (step.kind === "info") return (value ? optionById(step, value) : null) || (step.options && step.options[0]) || null
  if (step.kind === "toggle") return value === true ? step.option : null
  if (step.kind !== "choice") return null
  if (value === "") return null
  return (value === undefined ? null : optionById(step, value)) || currentOption(step)
}

// Only preselect a ready mode on the current backend. Switching backends
// keeps the saved preference (even if it needs downloads), then defaults to Cloud.
function pickSubOption(option, stagedSubId) {
  if (!option || !isList(option.subOptions) || option.subOptions.length === 0) return null
  if (stagedSubId) {
    for (var i = 0; i < option.subOptions.length; i++) {
      if (option.subOptions[i].id === stagedSubId) return option.subOptions[i]
    }
  }
  for (var j = 0; j < option.subOptions.length; j++) {
    var sub = option.subOptions[j]
    if (sub.current || (!option.current && sub.needsDownload)) return sub
  }
  return option.current ? null : option.subOptions[0]
}

// What Ready runs: one omarchy-welcome-apply call carrying a flag for each
// staged step whose pick (or sub-option) differs from what the machine has.
// Each summary row uses its step's own menu-entry icon so rows stay distinct.
function tourPlan(steps, staged, stagedSub) {
  var changes = []
  var argv = []
  var hasInstalls = false

  for (var i = 0; i < steps.length; i++) {
    var step = steps[i]
    var option = pick(step, staged)
    if (!option || !option.args) continue
    var sub = pickSubOption(option, stagedSub ? stagedSub[step.id] : "")
    if (option.current && (!sub || sub.current)) continue
    var label = option.summaryLabel || option.label
    if (sub) label = label + " \u{b7} " + sub.label
    changes.push({
      page: step.id,
      title: step.title,
      label: label,
      icon: step.icon || option.icon || "",
      iconFont: step.icon ? (step.iconFont || "") : (option.iconFont || "")
    })
    pushAll(argv, option.args)
    if (sub && sub.args) pushAll(argv, sub.args)
    if (step.id === "dictation" || step.id === "tailscale") hasInstalls = true
  }

  return {
    changes: changes,
    argv: argv.length > 0 ? ["omarchy-welcome-apply"].concat(argv) : [],
    hasInstalls: hasInstalls
  }
}

// Ready screen title, description, and buttons across all four combinations of
// staged changes x Agents panel availability.
function finale(plan, agentsAvailable, tr) {
  var t = translator(tr)
  var hasChanges = !!(plan && isList(plan.changes) && plan.changes.length > 0)
  var hasInstalls = !!(plan && plan.hasInstalls)
  var baseArgv = []
  if (hasChanges) pushAll(baseArgv, plan.argv)
  var installNote = hasInstalls ? " " + t("welcome.summaryInstallsNote", "Installs run in one terminal and may ask for your password.") : ""

  if (hasChanges && agentsAvailable) {
    return {
      title: t("welcome.summaryTitleChanges", "Ready to apply"),
      subtitle: t("welcome.summaryChangesAgents", "Apply your choices and finish, or continue to agent setup.") + installNote,
      primary: {
        label: t("welcome.applyAndAgent", "Apply & set up agent"),
        argv: baseArgv.concat(["--agent"])
      },
      secondary: {
        label: t("welcome.applyAndFinish", "Apply & finish"),
        argv: baseArgv
      }
    }
  }
  if (hasChanges) {
    return {
      title: t("welcome.summaryTitleChanges", "Ready to apply"),
      subtitle: t("welcome.summaryChangesOnly", "Your choices apply right away.") + installNote,
      primary: {
        label: t("welcome.applyAndFinish", "Apply & finish"),
        argv: baseArgv
      },
      secondary: null
    }
  }
  if (agentsAvailable) {
    return {
      title: t("welcome.summaryTitle", "You're all set"),
      subtitle: t("welcome.summaryNoChangesAgents", "Add an agent to help you with Omarchy, or dive straight in."),
      primary: {
        label: t("welcome.setUpAgent", "Set up your agent"),
        argv: ["omarchy-welcome-apply", "--agent"]
      },
      secondary: {
        label: t("welcome.startUsing", "Start using Omarchy"),
        argv: []
      }
    }
  }
  return {
    title: t("welcome.summaryTitle", "You're all set"),
    subtitle: t("welcome.summaryNone", "Reopen this any time from Setup \u{2192} Welcome."),
    primary: {
      label: t("welcome.startUsing", "Start using Omarchy"),
      argv: []
    },
    secondary: null
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    steps: STEPS,
    stepDescription: stepDescription,
    optionSubtitle: optionSubtitle,
    stageArgs: stageArgs,
    reachable: reachable,
    guardEntries: guardEntries,
    answeredAll: answeredAll,
    parseGuards: parseGuards,
    formatThemeName: formatThemeName,
    parseThemes: parseThemes,
    parseSuperwhisperMode: parseSuperwhisperMode,
    tourSteps: tourSteps,
    optionById: optionById,
    currentOption: currentOption,
    pick: pick,
    pickSubOption: pickSubOption,
    tourPlan: tourPlan,
    finale: finale
  }
}
