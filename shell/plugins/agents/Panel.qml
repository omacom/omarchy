import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../panels/elsewhen/Model.js" as Reorder
import "AgentsModel.js" as AgentsModel

Panel {
  id: root
  moduleName: "omarchy.agents"
  ipcTarget: "omarchy.agents"
  manageIpc: false
  readonly property string barGlyph: "󱚣"

  // Items inside the panel's lazily built content, null until it first
  // opens. Code inside the content reaches its own ids directly.
  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property Item hero: panel.loadedContent ? panel.loadedContent.hero : null
  readonly property Item column: panel.loadedContent ? panel.loadedContent.column : null
  readonly property Item providerSections: panel.loadedContent ? panel.loadedContent.providerSections : null

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.55)
  readonly property color surface: Commons.Color.popups.background
  readonly property color track: Style.selectedFillFor(foreground, Commons.Color.accent)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family

  // Every subscription on one page, limits first: the question this panel
  // answers is how much room is left, and where.
  readonly property var providers: dragProviders !== null ? dragProviders : usage.panelProviders

  property var deleteTarget: null
  function deleteSelected() {
    var i = providerIndexOfKey()
    if (i >= 0 && removable(providers[i])) deleteTarget = providers[i]
  }

  // What omarchy agent account remove takes to sign a line out: the
  // provider, and for an agent with accounts, the line's own or, where it has
  // only the one, the login this machine started with. Empty for a line with
  // no sign-in of its own.
  readonly property var signOutProviders: ["agy", "claude", "codex", "copilot", "cursor", "deepseek", "fireworks", "grok", "minimax", "muse", "opencode", "openrouter", "synthetic", "zai"]
  function signOutArgs(line) {
    if (!line || line.localModel || signOutProviders.indexOf(line.providerId) < 0) return []
    if (line.account) return [line.providerId, String(line.account.id)]
    return ["agy", "claude", "codex", "grok"].indexOf(line.providerId) >= 0 ? [line.providerId, "primary"] : [line.providerId]
  }

  function forgets(line) {
    return signOutArgs(line).length > 0
  }

  // A local model's line goes back to the add screen; the default's hands
  // the default on, since the default always has its line, and stays when
  // no other line could take it. A setup can't be stopped while it installs
  // what it runs in.
  function removable(line) {
    if (!line) return false
    if (line.localModel) {
      var model = localModelState(line.localModel)
      if (model && model.panelSetup && ["failed", "waiting"].indexOf(model.install.phase) < 0) return false
      return !opensByDefault(line) || !!defaultSuccessor(line)
    }
    return true
  }

  function opensByDefault(line) {
    return !!line && !!line.localModel && usage.defaultAgent === "local" && line.localModel.target === localDefaultTarget
  }

  // The highest line but this one that can be the default.
  function defaultSuccessor(line) {
    return usage.panelProviders.find(function(other) {
      return usage.lineId(other) !== usage.lineId(line) && defaultIdFor(other) !== ""
    }) || null
  }

  // Signs the line out through omarchy agent account remove, which hides
  // the agent once its last sign-in is gone; a line with no sign-in of its
  // own is only hidden. A model on this machine is removed from it,
  // download and all, and a paired machine's is unlinked, still running
  // there; the add screen offers either again.
  function confirmDelete() {
    var target = deleteTarget
    deleteTarget = null
    if (!target) return
    if (target.localModel) {
      // The default's line hands the default to the highest line left that
      // can take it, as if its star were pressed.
      if (opensByDefault(target)) {
        var next = defaultSuccessor(target)
        if (!next) return
        makeDefault(next, next.account || null)
      }
      var model = localModelState(target.localModel)
      // One on this machine keeps its line, removing, until it's gone, and
      // the listing written again then says it's no longer installed, which
      // takes it off the panel. A setup the service still owns has nothing
      // on disk: a failure is forgotten, and one waiting its turn dropped.
      if (model && !model.panelSetup) {
        Util.execArgv(["bash", "-c", 'omarchy-models remove "$1"; omarchy-models refresh --quiet', "remove", model.recipe])
        return
      }
      if (model && model.install.phase === "failed") localModelsService.dismissSetupFailure()
      else if (model) localModelsService.unqueueSetup(model.recipe)
      usage.removeLocalModels([target.localModel.target])
      return
    }
    var args = signOutArgs(target)
    // Copilot signs out only inside a session of its own, in a terminal.
    if (target.providerId === "copilot") {
      Util.execArgv(["omarchy-launch-floating-terminal-with-presentation", "omarchy-agent-account-remove --yes --agent copilot"])
      root.close()
      return
    }
    if (args.length > 0) {
      Util.execArgv(["bash", "-c", 'out=$(omarchy-agent-account-remove --yes --agent "${@:2}" </dev/null 2>&1) || omarchy-notification-send -u critical -g 󰚩 --image "$(omarchy-agent-logo "$2")" "$1" "$out"',
                     "remove-account", Commons.I18n.t("agents.removeFailed").arg(lineName(target))].concat(args))
      return
    }
    setProviderShown(target.providerId, false)
  }

  // Hides an agent from the panel, or shows a hidden one again, as signing in
  // to it does. The sign-in commands ask for this through showAgent, so the
  // change is made here, one at a time, on the settings as they are now.
  function setProviderShown(id, shown) {
    if (!bar || !bar.shell || id === "") return
    var current = settings && settings.providers && settings.providers[id]
    if (shown && (!current || current.enabled !== false)) return
    var next = JSON.parse(JSON.stringify(settings || {}))
    if (!next.providers) next.providers = {}
    next.providers[id] = Object.assign({}, next.providers[id] || {}, { enabled: shown })
    bar.shell.updateEntryInline(moduleName, next)
  }

  property bool cursorActive: false

  // Countdowns and "last updated" ages read this instead of Date.now() so the
  // panel keeps telling the truth while it sits open.
  property double nowMs: Date.now()


  // The keyboard walks everything on the page that does something, in
  // reading order, one row at a time: the hero's button, then each line's
  // buttons, its Sign-in required link, and the starter tiles; or, while
  // adding, the choices by provider id. Up and down change rows, left and
  // right move along one. Hovering moves the same cursor, so only one thing
  // is lit.
  readonly property var keyRows: {
    var rows = []
    var hero = []
    if (instructionsShown) hero.push({ kind: "instructions", index: 0 })
    if (addButtonShown) hero.push({ kind: "add", index: 0 })
    if (hero.length > 0) rows.push(hero)
    if (picking) {
      var blocks = [addGroup("subscription"), addGroup("provider")]
      // A block wraps at addColumns, and so do its rows.
      for (var b = 0; b < blocks.length; b++)
        for (var c = 0; c < blocks[b].length; c += addColumns)
          rows.push(blocks[b].slice(c, c + addColumns).map(function(choice) { return { kind: "choice", index: choice.providerId } }))
      for (var o = 0; o < ownModelOffers.length; o++) rows.push([{ kind: "ownModel", index: o }])
    } else if (addStage === "more") {
      var more = moreChoices
      for (var r = 0; r < more.length; r++) rows.push([{ kind: "choice", index: more[r].providerId }])
    } else if (addStage === "running") {
      if (pasteLinkShown) rows.push([{ kind: "pasteCode", index: 0 }])
      if (addUrl !== "" && !addCheckingCode) rows.push([{ kind: "reopenSignIn", index: 0 }])
    } else if (addStage === "") {
      for (var p = 0; p < providers.length; p++) {
        // Every line is a stop, so Ctrl+Up/Down can move it: its terminal
        // button when it has a harness of its own, else its mark. A removable
        // line offers its delete button first (when makes aren't open), one
        // that doesn't hold the star offers it, and a lapsed sign-in follows.
        var line = []
        if (removable(providers[p]) && makesOpenIndex !== p)
          line.push({ kind: "providerRemove", index: p })
        if (defaultIdFor(providers[p]) !== "" && !starred(providers[p], providers[p].account || null))
          line.push({ kind: "providerStar", index: p })
        var stop = lineStop(p)
        var actions = localLineActions(providers[p])
        for (var a = 0; a < actions.length; a++)
          if (localActionKinds[actions[a]] !== stop) line.push({ kind: localActionKinds[actions[a]], index: p })
        if (makesOpenIndex === p)
          for (var m = 0; m < starterPrompts.length; m++) line.push({ kind: "make:" + starterPrompts[m].kind, index: p })
        else if (launches(providers[p]))
          line.push({ kind: "makeToggle", index: p })
        if (stop === "providerDesktop") {
          if (launches(providers[p])) line.push({ kind: "providerLaunch", index: p })
        } else if (desktopFor(providers[p])) {
          line.push({ kind: "providerDesktop", index: p })
        }
        line.push({ kind: stop, index: p })
        rows.push(line)
        if (needsSignIn(providers[p])) rows.push([{ kind: "providerSignin", index: p }])
        if (localLogsShown(providers[p])) rows.push([{ kind: "localLogs", index: p }])
      }
      if (starterShown) {
        for (var j = 0; j < starterPrompts.length; j += starterColumns) {
          var tiles = []
          for (var k = j; k < Math.min(j + starterColumns, starterPrompts.length); k++) tiles.push({ kind: "starter", index: k })
          rows.push(tiles)
        }
      }
    }
    return rows
  }
  property int keyRow: 0
  property int keyColumn: 0
  // What the keys act on: the cursor, shown or, while the mouse leads,
  // following it unseen, so Enter and Delete still work on what it's over.
  readonly property var keyTarget: {
    if (!(cursorActive || pointerActive) || keyRow < 0 || keyRow >= keyRows.length) return null
    var row = keyRows[keyRow]
    return row[Math.min(keyColumn, row.length - 1)]
  }

  function hasKey(kind, index) {
    return cursorActive && !!keyTarget && keyTarget.kind === kind && keyTarget.index === (index || 0)
  }

  function pointAt(kind, index) {
    for (var r = 0; r < keyRows.length; r++) {
      for (var c = 0; c < keyRows[r].length; c++) {
        if (keyRows[r][c].kind === kind && keyRows[r][c].index === (index || 0)) {
          keyRow = r
          keyColumn = c
          cursorActive = true
          return
        }
      }
    }
  }

  // A line's last stop, where Up and Down land: its preferred launch button
  // (desktop app or terminal), or for a local model that isn't running yet,
  // its play button, else its mark.
  function lineStop(p) {
    if (prefersGui(providers[p])) return "providerDesktop"
    if (launches(providers[p])) return "providerLaunch"
    return localLineActions(providers[p]).indexOf("toggle") >= 0 ? "localToggle" : "provider"
  }

  // The first arrow only shows where the cursor is, as in the other panels.
  function moveKey(dx, dy) {
    pointerActive = false
    if (keyRows.length === 0) return
    if (!cursorActive) {
      keyRow = clamp(keyRow, 0, keyRows.length - 1)
      keyColumn = clamp(keyColumn, 0, keyRows[keyRow].length - 1)
      cursorActive = true
      return
    }
    if (dy !== 0) {
      keyRow = clamp(keyRow + dy, 0, keyRows.length - 1)
      // Arriving on an agent or account lands on its primary launch button, so
      // Down then Enter starts the next one; a line without one lands on its
      // rightmost stop.
      var row = keyRows[keyRow]
      var last = row[row.length - 1].kind
      keyColumn = ["providerLaunch", "providerDesktop", "localToggle", "provider"].indexOf(last) >= 0 ? row.length - 1 : Math.min(keyColumn, row.length - 1)
    } else if (dx !== 0) {
      // A row can go while the cursor is on it, like the starters when the
      // last agent stops.
      keyRow = clamp(keyRow, 0, keyRows.length - 1)
      keyColumn = clamp(Math.min(keyColumn, keyRows[keyRow].length - 1) + dx, 0, keyRows[keyRow].length - 1)
    }
  }

  // The agent the cursor is in, by its position on the page.
  function providerIndexOfKey() {
    return lineOf(keyTarget)
  }

  // The agent a cursor stop belongs to, or -1.
  function lineOf(target) {
    if (!target) return -1
    if (["provider", "providerSignin", "providerLaunch", "providerStar", "providerRemove", "makeToggle", "providerDesktop",
         "localUpdate", "localShare", "localToggle", "localLogs"].indexOf(target.kind) >= 0 || target.kind.indexOf("make:") === 0) return target.index
    return -1
  }

  // Ctrl+Up/Down carries the agent the cursor is in up or down the page, and
  // the cursor along with it.
  function reorderProvider(dy) {
    if (dragIndex >= 0) return
    var from = providerIndexOfKey()
    if (from < 0) return
    var to = clamp(from + dy, 0, providers.length - 1)
    if (to === from) return
    usage.moveProvider(usage.lineId(providers[from]), to)
    Qt.callLater(function() { pointAtProvider(to) })
  }

  // As in Elsewhen, keep the layout fixed until the lifted section settles.
  property var dragProviders: null
  property string dragProviderId: ""
  property int dragIndex: -1
  property int dragTarget: -1
  property real dragOffset: 0
  property real dragPressY: 0
  property var rowPitches: []
  property bool settling: false
  property bool renaming: false

  function beginProviderDrag(index, y) {
    if (dragIndex >= 0 || !providerSections) return
    var pitches = []
    for (var i = 0; i < providerSections.count; i++)
      pitches.push(providerSections.itemAt(i).height + column.spacing)
    rowPitches = pitches
    // Keep the same model object so grabbing does not rebuild the delegates.
    dragProviders = providers
    dragProviderId = usage.lineId(providers[index])
    dragPressY = y
    dragOffset = 0
    dragTarget = index
    dragIndex = index
  }

  function dragProviderOver(y) {
    if (dragIndex < 0 || settling) return
    dragOffset = y - dragPressY
    dragTarget = Reorder.dragTargetFor(dragIndex, dragOffset, rowPitches[dragIndex],
                                      dragTarget, providers.length, rowPitches)
  }

  function resetProviderDrag() {
    dropAnimation.stop()
    dragIndex = -1
    dragTarget = -1
    dragProviderId = ""
    dragOffset = 0
    settling = false
    dragProviders = null
  }

  function finishProviderDrag() {
    var id = dragProviderId
    var to = dragTarget
    var moved = dragIndex >= 0 && to !== dragIndex
    // Disable slot motion before replacing the model: it already matches the preview.
    dragIndex = -1
    if (moved) usage.moveProvider(id, to)
    resetProviderDrag()
    if (moved) Qt.callLater(function() { pointAtProvider(to) })
  }

  function settleProviderDrag(cancel) {
    if (dragIndex < 0) return
    dropAnimation.stop()
    settling = true
    if (cancel) dragTarget = dragIndex
    var offset = Reorder.dropOffset(dragIndex, dragTarget, rowPitches[dragIndex], rowPitches)
    if (Style.duration(150) === 0) {
      dragOffset = offset
      finishProviderDrag()
    } else {
      dropAnimation.to = offset
      dropAnimation.restart()
    }
  }

  function dropProvider() {
    if (!settling) settleProviderDrag(false)
  }

  NumberAnimation {
    id: dropAnimation
    target: root
    property: "dragOffset"
    duration: Style.duration(150)
    easing.type: Easing.Bezier
    easing.bezierCurve: Style.easeOut
    onFinished: root.finishProviderDrag()
  }

  // Keeps whatever the cursor lands on inside the scrolled view.
  function revealItem(item) {
    if (!item || !column || !panelFlick || !panelFlick.interactive) return
    var top = item.mapToItem(column, 0, 0).y
    var margin = Style.space(12)
    if (top - margin < panelFlick.contentY)
      panelFlick.contentY = Math.max(0, top - margin)
    else if (top + item.height + margin > panelFlick.contentY + panelFlick.height)
      panelFlick.contentY = Math.min(panelFlick.contentHeight - panelFlick.height, top + item.height + margin - panelFlick.height)
  }

  // The bar icon lights up when any account new sessions use is nearly out,
  // a prepaid balance is down to its last 10%, or monthly spend is near its cap.
  readonly property bool alarming: {
    for (var i = 0; i < providers.length; i++) {
      // An account not in use limits nothing until it's switched to.
      if (providers[i].account && providers[i].account.active !== true) continue
      var window = AgentsModel.bindingWindow(providers[i], nowMs)
      if (window && window.percent >= 0.9) return true
      if (AgentsModel.balanceAlarming(providers[i].balance)) return true
      if (AgentsModel.spendAlarming(providers[i].spend)) return true
    }
    return false
  }

  function clamp(v, lo, hi) { return AgentsModel.clamp(v, lo, hi) }
  function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }

  // A provider's accounts, when it has any. The list arrives as a sequence
  // rather than a JS array once it has passed through a model, so it's
  // judged by its length.

  function refreshNow() {
    usage.refreshAll(true)
  }

  // ------------------------------------------------------------ adding
  //
  // Adding a subscription happens right here: pick a provider, name it if
  // it's a second account, then sign in through the browser while the panel
  // follows omarchy-agent-account-add --events. The browser taking focus may
  // close the panel; the login carries on, and its result arrives as a
  // notification too.

  // Every agent the panel can sign in to, and so offer to sign in to again.
  // The add picker shows those with a group, in its blocks: the four
  // subscriptions, then the model providers whose key or plan runs in
  // OpenCode. Copilot, Cursor, and Muse are added with `omarchy agent account
  // add`. Muse and OpenCode print their sign-in page rather than opening it,
  // so the panel opens it for them. Copilot's limits are asked with gh's
  // sign-in, which its own login doesn't renew, so trouble there keeps its
  // help text instead of a Sign-in required link.
  readonly property var signInProviders: [
    { providerId: "claude", providerName: "Claude", group: "subscription" },
    { providerId: "codex", providerName: "Codex", group: "subscription" },
    { providerId: "grok", providerName: "Grok", group: "subscription" },
    { providerId: "agy", providerName: "Gemini", group: "subscription" },
    { providerId: "muse", providerName: "Muse", group: "subscription", printsPage: true },
    { providerId: "cursor", providerName: "Cursor", group: "subscription" },
    { providerId: "copilot", providerName: "Copilot", group: "subscription", limitsElsewhere: true },
    { providerId: "more-subscriptions", providerName: Commons.I18n.t("agents.more"), group: "subscription", more: "moreSubscriptions" },
    { providerId: "fireworks", providerName: "Fireworks", group: "provider" },
    { providerId: "opencode", providerName: "OpenCode", group: "provider", printsPage: true },
    { providerId: "openrouter", providerName: "OpenRouter", group: "provider" },
    { providerId: "more-providers", providerName: Commons.I18n.t("agents.more"), group: "provider", more: "moreProviders" },
    // Behind More: providers whose usage Omarchy reads, so their keys can be
    // checked before they're saved in OpenCode.
    // Monthly coding plans: OpenCode Go, on the same OpenCode sign-in as the
    // pay-as-you-go tile, and those that sign in with a key; then DeepSeek,
    // which charges per use.
    { providerId: "opencode-go", providerName: "OpenCode Go", group: "moreSubscriptions", iconId: "opencode", signsInAs: "opencode" },
    { providerId: "minimax", providerName: "MiniMax", group: "moreSubscriptions" },
    { providerId: "synthetic", providerName: "Synthetic", group: "moreSubscriptions" },
    { providerId: "zai", providerName: "Z.ai", group: "moreSubscriptions" },
    { providerId: "deepseek", providerName: "DeepSeek", group: "moreProviders" },
    { providerId: "kimi", providerName: "Kimi", group: "", terminalLogin: true, limitsElsewhere: true }
  ]
  readonly property int addColumns: 4
  // The More list's last row, which hands any other provider to OpenCode.
  readonly property string otherInOpenCode: "opencode-other"

  // China installs only offer providers reachable in mainland China in the
  // add picker; signInProviders keeps the full set so existing sign-ins and
  // re-authentication continue to work.
  property string region: "global"
  readonly property bool isChinaRegion: region === "cn"

  FileView {
    id: regionFile
    path: Quickshell.env("OMARCHY_REGION_FILE") || "/etc/omarchy/region"
    watchChanges: true
    printErrors: false
    onLoaded: root.region = String(text() || "").trim() || "global"
    onLoadFailed: root.region = "global"
    onFileChanged: reload()
  }

  readonly property var cnGroupIds: ({
    subscription: ["minimax", "zai", "kimi"],
    provider: ["deepseek"],
    moreSubscriptions: [],
    moreProviders: []
  })

  // The More list a More tile opened: its group's providers, and for pay as
  // you go, OpenCode's own sign-in for the rest.
  property string addMore: ""
  readonly property var moreChoices: addGroup(addMore).concat(addMore === "moreProviders"
    ? [{ providerId: otherInOpenCode, providerName: Commons.I18n.t("agents.moreInOpenCode"), opencode: true }] : [])

  function addGroup(group) {
    if (isChinaRegion) {
      var ids = cnGroupIds[group] || []
      var out = []
      for (var i = 0; i < ids.length; i++) {
        var match = signInProviders.find(function(p) { return p.providerId === ids[i] })
        if (match) out.push(match)
      }
      return out
    }
    return signInProviders.filter(function(p) { return p.group === group })
  }

  // ---------------------------------------------------------- local models
  //
  // The coding models that run on hardware you own: this machine's, which
  // their lines start, stop, share, update and remove, and those a paired
  // machine runs. The local models service follows omarchy-models and runs
  // the setups started from the add screen.
  readonly property var localModelsService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.local-models") : null
  readonly property var localModels: localModelsService && localModelsService.localModel ? localModelsService.localModel.models || {} : {}

  // A line for each coding model set up on this machine, in whatever state,
  // and for each one a paired machine that's online is running. Its target
  // is what opens it: the recipe, or host/recipe for a paired machine's. The
  // lines carry only what names a model, so the status omarchy-models
  // rewrites twice a second while one downloads or loads doesn't rebuild
  // them: a line reads its model's state through localModelState.
  readonly property string localModelLinesKey: JSON.stringify(AgentsModel.buildLocalModelLines(localModels,
    localModelsService ? localModelsService.setupRows() : [],
    localModelsService ? localModelsService.networkModels || {} : {},
    localModelsService ? localModelsService.localRecipes || [] : []))
  readonly property var localModelLines: JSON.parse(localModelLinesKey)

  // A line's model on this machine as it is now: as status.json has it, or,
  // before that lists it, the setup starting, waiting its turn, or failed.
  // Null for a paired machine's, which has a line only while it runs.
  function localModelState(local) {
    if (!local || local.host !== "" || !localModelsService) return null
    return localModels[local.target] || localModelsService.setupRows().find(function(row) { return row.recipe === local.target }) || null
  }

  function localRunning(local) {
    if (!local) return false
    if (local.host !== "") return true
    var model = localModelState(local)
    return !!model && model.unit === "active" && model.sub_state === "running"
  }

  // What the network and local blocks of the add screen offer: each coding
  // model without a line, a paired machine's first, then one shared on the
  // tailnet by a machine not paired yet, which choosing pairs with. This
  // machine's are those set up here and every recipe that fits and isn't,
  // recommended first, then another DGX Spark cabled to this one. Those
  // being set up or paired with, and the one being started from here, stay,
  // showing how that goes.
  readonly property var ownModelOffers: {
    var offers = []
    var lines = localModelLines.filter(function(line) {
      return !usage.localModelAdded(line) || line.localModel.target === settingUpLocal || localSettingUp(localModelState(line.localModel))
    })
    var offerLine = function(targetList, line) {
      var model = localModelState(line.localModel)
      if (model && model.unit === "removing") return
      targetList.push({ target: line.localModel.target, name: line.providerName, vendor: line.iconId,
                        host: line.localModel.host, facts: line.localModel,
                        best: line.localModel.host === "" && line.localModel.best === true,
                        shortfall: memoryShort(line.localModel.target, line.localModel.ram_gib != null ? line.localModel.ram_gib : line.localModel.memory_gib, model) })
    }
    lines.filter(function(line) { return line.localModel.host !== "" }).forEach(function(line) { offerLine(offers, line) })
    var network = localModelsService ? localModelsService.networkModels || {} : {}
    for (var nid in network) {
      var shared = network[nid]
      if (shared.paired === true || String(shared.offline || "") !== "" || shared.kind !== "text" || shared.unit !== "active") continue
      offers.push({ target: nid, name: shared.name || shared.recipe, vendor: shared.vendor || "local", host: shared.host,
                    facts: { decode_tok_s: shared.decode_tok_s, context: shared.ctx }, pair: shared })
    }
    var localOffers = []
    lines.filter(function(line) { return line.localModel.host === "" }).forEach(function(line) { offerLine(localOffers, line) })
    var recipes = (localModelsService ? localModelsService.localRecipes || [] : []).filter(function(recipe) {
      return recipe.kind === "text" && recipe.available === true
        && !localModelLines.some(function(line) { return line.localModel.target === String(recipe.id) })
    })
    for (var r = 0; r < recipes.length; r++)
      localOffers.push({ target: String(recipes[r].id), name: recipes[r].name || String(recipes[r].id), vendor: recipes[r].vendor || "local",
                         host: "", facts: recipes[r], recipe: recipes[r], best: recipes[r].best === true,
                         shortfall: memoryShort(String(recipes[r].id), recipes[r].ram_gib != null ? recipes[r].ram_gib : recipes[r].memory_gib, null) })
    offers = offers.concat(sortLocalOffers(localOffers))
    var link = localModelsService && localModelsService.localModel ? localModelsService.localModel.link : null
    if (link && link.state === "available")
      offers.push({ target: "", name: link.host ? Commons.I18n.t("localModels.linkOffer").arg(link.host) : Commons.I18n.t("localModels.linkOfferUnnamed"),
                    vendor: "nvidia", host: "", facts: {}, link: link })
    return offers
  }

  function sortLocalOffers(offers) { return AgentsModel.sortLocalOffers(offers) }
  function memoryShort(target, needsGib, model) {
    return AgentsModel.memoryShort(target, needsGib, model, settingUpLocal, localModelsService ? localModelsService.memoryFreeGib : -1)
  }
  function memoryShortText(shortfall) { return AgentsModel.memoryShortText(shortfall, Commons.I18n) }

  // The network block's share of the offers, which come first.
  readonly property int networkOfferCount: ownModelOffers.filter(function(offer) { return offer.host !== "" }).length
  // Local models offered for this machine, excluding a cabled-Spark link offer.
  readonly property int localModelOfferCount: ownModelOffers.filter(function(offer) { return offer.host === "" && !offer.link }).length
  readonly property bool localModelUnavailable: AgentsModel.showLocalModelUnavailable(localModelOfferCount,
    localModelsService ? localModelsService.localRecipes : null, localModels)

  function offerRecommended(offer, localCount) { return AgentsModel.offerRecommended(offer, localCount) }

  readonly property var removedLocalModels: {
    if (!localModelsService) return []
    return AgentsModel.findRemovedLocalModels(usage.addedLocalModels, localModels, localModelsService.setupRows(),
      localModelsService.localRecipes || [], settingUpLocal, localModelsService.handingOff || [])
  }
  onRemovedLocalModelsChanged: if (removedLocalModels.length > 0) Qt.callLater(function() {
    var dropped = removedLocalModels
    if (dropped.length > 0) usage.removeLocalModels(dropped)
  })

  // A model set up or started from the add screen keeps its row there,
  // showing how that goes, until it runs. Then it becomes the default if
  // nothing else was finished first, and the add screen steps back to the
  // panel, where it has its line.
  property string settingUpLocal: ""
  readonly property var localSetup: settingUpLocal === "" ? null : localModelState({ target: settingUpLocal, host: "" })

  // A tailnet model being paired with keeps its row too, its metadata line
  // saying how the pairing goes; once paired, it has its line in the panel and
  // becomes the default if nothing else was finished first.
  property string pairingLocal: ""
  onLocalModelLinesChanged: {
    if (pairingLocal === "" || !localModelLines.some(function(line) { return line.localModel.target === pairingLocal })) return
    if (usage.defaultAgent === "") selectLocalDefault(pairingLocal)
    pairingLocal = ""
    if (settingUpLocal === "" && addStage === "pick" && !addProcess.running) cancelAdd()
  }

  // How the pairing is going: under way, or why it failed.
  readonly property var pairingStatus: {
    if (pairingLocal === "" || !localModelsService) return null
    var host = pairingLocal.split("/")[0]
    if (localModelsService.pairingId === pairingLocal)
      return { text: Commons.I18n.t("localModels.networkPairing").arg(host), failed: false }
    var failure = localModelsService.pairFailures[pairingLocal]
    if (failure)
      return { text: failure.message || Commons.I18n.t("localModels.networkPairFailed").arg(host), failed: true }
    return null
  }

  function localSettingUp(model) { return AgentsModel.localSettingUp(model) }

  // An offer's setup, or its start from here, as its row shows it.
  function offerMeter(offer) {
    if (!offer || offer.host !== "" || offer.target === "") return null
    var model = localModelState(offer)
    var starting = offer.target === settingUpLocal
    return starting || localSettingUp(model) ? localMeter(model, starting) : null
  }
  onLocalSetupChanged: {
    if (!localSetup || localSetup.unit !== "active" || localSetup.sub_state !== "running") return
    var target = settingUpLocal
    Qt.callLater(function() {
      if (settingUpLocal !== target) return
      settingUpLocal = ""
      if (usage.defaultAgent === "") selectLocalDefault(target)
      if (pairingLocal === "" && addStage === "pick" && !addProcess.running) cancelAdd()
    })
  }

  function localMeter(model, starting) { return AgentsModel.localMeter(model, starting, nowMs, Commons.I18n) }

  // A line's meters move by the second, so the clock ticks while one shows.
  readonly property bool localBusy: settingUpLocal !== "" || localModelLines.some(function(line) {
    var model = localModelState(line.localModel)
    return !!model && (["installing", "activating", "deactivating", "removing"].indexOf(model.unit) >= 0 || model.updating === true)
  })
  Timer {
    interval: 250
    running: root.opened && root.localBusy
    repeat: true
    onTriggered: root.nowMs = Date.now()
  }

  readonly property var localActionKinds: ({ update: "localUpdate", share: "localShare", toggle: "localToggle" })

  // A line's own buttons, in the order they show: none but on a model on
  // this machine.
  function localLineActions(line) {
    if (!line || !line.localModel) return []
    return AgentsModel.localActions(localModelState(line.localModel), !!localModelsService && localModelsService.canShare)
  }

  // A failure with logs to read, which the line links to.
  function localLogsShown(line) {
    var meter = line && line.localModel ? localMeter(localModelState(line.localModel), false) : null
    return !!meter && meter.logs === true
  }

  // Starting, stopping, sharing and updating run in the background, and the
  // line follows what omarchy-models writes. The panel has no terminal: a
  // start that fails records its reason, which the line shows.
  function runLocalAction(local, action) {
    var model = localModelState(local)
    if (!model) return
    if (action === "toggle") {
      var running = model.unit === "active" || model.unit === "activating"
      // Greyed out means not startable by any route: click, Return or Enter.
      if (!running && AgentsModel.localStartBlocked(model)) return
      Util.execArgv(["omarchy-models", running ? "stop" : "start", model.recipe])
    } else if (action === "share") {
      Util.execArgv(["omarchy-models", "share", model.recipe].concat(model.shared ? ["--off"] : []))
    } else if (action === "update") {
      // Its bar starts at the press, before the engine has said a word, and
      // runs until the model is updated.
      for (var i = 0; providerSections && i < providerSections.count; i++) {
        var section = providerSections.itemAt(i)
        if (section && section.local && section.local.target === local.target) section.askUpdate()
      }
      Util.execArgv(["omarchy-models", "update", "--detach", model.recipe])
    }
  }

  // The logs of a model that failed. A setup that failed before its
  // download began has only what it printed, so the terminal shows that and
  // closes as failed. The engine forgets a model's failure once its logs
  // have printed it, keeping their status for the terminal's last line.
  function showLocalLogs(model) {
    var recipe = Util.shellQuote(String(model.recipe))
    var command = model.panelSetup ? "printf %s " + Util.shellQuote(String(model.output)) + "; false"
      : "omarchy-models logs " + recipe + "; logs=$?; omarchy-models dismiss " + recipe + " >/dev/null 2>&1; (exit $logs)"
    Util.execArgv(["omarchy-launch-floating-terminal-with-presentation", command])
    root.close()
  }

  function selectLocalDefault(target) {
    usage.defaultAgent = "local"
    usage.localPin = target
    selectDefault.command = ["omarchy-default-agent", "--select", "local", target]
    selectDefault.running = true
  }

  function ownModelFacts(recipe) { return AgentsModel.ownModelFacts(recipe, Commons.I18n) }

  // The local model the default opens: the pinned one, else the one started
  // last.
  readonly property string localDefaultTarget: {
    var local = localModelsService && localModelsService.localModel ? localModelsService.localModel : {}
    var pin = usage.localPin
    if (pin !== "" && (pin.indexOf("/") >= 0 || localModels[pin])) return pin
    return String(local.last || "")
  }

  // Choosing a model adds it. One already running steps straight back to the
  // panel, where it has its line; one set up here and stopped starts, and one
  // not set up is set up, its row following that until it runs. A cabled Spark
  // is set up in a terminal, which asks for the other machine's password once.
  function chooseOwnModel(index) {
    var offer = ownModelOffers[index]
    // One the memory free can't start is neither started nor set up.
    if (!offer || offer.shortfall) return
    if (offer.link) {
      root.close()
      Util.execArgv(["omarchy-launch-floating-terminal-with-presentation", "omarchy-models link setup"])
      return
    }
    // A tailnet model not paired yet is paired with in the background, its
    // row saying how that goes; once paired, it has its line in the panel.
    if (offer.pair) {
      if (localModelsService.pairingId !== "") return
      usage.addLocalModel(offer.target)
      pairingLocal = offer.target
      localModelsService.pair(offer.pair)
      return
    }
    // A setup or start underway from here goes on; one that failed, or
    // whose password prompt was dismissed, is tried again. One downloading
    // from a terminal is added and followed.
    var meter = offerMeter(offer)
    if (meter && !meter.failed && usage.addedLocalModels.indexOf(offer.target) >= 0) return
    var local = { target: offer.target, host: offer.host }
    var model = localModelState(local)
    usage.addLocalModel(offer.target)
    if (localRunning(local)) {
      // Ready now, so it's the first one finished when nothing else is.
      if (usage.defaultAgent === "") selectLocalDefault(offer.target)
      if (settingUpLocal === "" && pairingLocal === "") {
        if (addStage === "pick") cancelAdd()
        else root.focusKeys()
      }
      return
    }
    settingUpLocal = offer.target
    if (!model || model.panelSetup || (model.unit === "installing" && (model.install || {}).phase === "failed")) {
      var recipe = offer.recipe || (localModelsService.localRecipes || []).find(function(r) { return String(r.id) === offer.target })
      if (recipe) localModelsService.setUp(recipe)
    } else if ((model.unit === "inactive" || model.unit === "failed") && !AgentsModel.localStartBlocked(model)) {
      Util.execArgv(["omarchy-models", "start", model.recipe])
    }
  }

  property string addStage: ""
  property string addProvider: ""
  property var addChecks: ({})
  property string addStatus: ""
  property string addCode: ""
  property string addUrl: ""
  property bool addNeedsPaste: false
  // What to paste, when the sign-in says: Gemini's code, an API key.
  property string addPasteHint: ""
  // An API key is the whole sign-in, with no browser login to speak of.
  property bool addKeyEntry: false
  property bool addCheckingCode: false
  property string addResult: ""
  // Whether the browser has the sign-in. Before that its status shows, such as
  // that the CLI is installing, which has a notification to follow it in.
  property bool addSigningIn: false
  // Whether the panel comes back after an install. Claude, Codex, and Gemini
  // finish in the browser on their own; the others show a code to confirm or
  // take a key.
  property bool addReopens: false
  property bool addReauth: false
  // Signing in takes over the hero: the provider's mark and name, with what's
  // being set up below, from naming through sign-in or failure.
  readonly property bool setupShown: (addStage === "name" || addStage === "running" || addStage === "error") && addProviderEntry !== null
  readonly property var addProviderEntry: {
    for (var i = 0; i < signInProviders.length; i++)
      if (signInProviders[i].providerId === addProvider) return signInProviders[i]
    return null
  }
  // Claude only needs a code pasted back when its page shows one, so the
  // field waits behind a link until then.
  readonly property bool pasteLinkShown: addProvider === "claude" && addSigningIn && !addNeedsPaste && !addCheckingCode
  // Whether the sign-in in progress opened a private window, so reopening its
  // page does too.
  property bool addPrivate: false

  function addAccount() {
    if (addProcess.running) return
    addProvider = ""
    addReauth = false
    addStage = "pick"
    addChecks = ({})
    if (!checkProcess.running) checkProcess.running = true
    // A package upgrade may have brought new models to set up.
    if (localModelsService) localModelsService.refreshLocal()
  }

  function chooseAddProvider(id) {
    if (addProcess.running) return
    var tile = signInProviders.find(function(p) { return p.providerId === id })
    if (tile && tile.more) {
      addMore = tile.more
      addStage = "more"
      return
    }
    if (id === otherInOpenCode) {
      openOpenCodeLogin()
      return
    }
    if (tile && tile.terminalLogin) {
      openTerminalLogin(tile.providerId)
      return
    }
    if (tile && tile.signsInAs) id = tile.signsInAs
    var state = addChecks[id] || ""
    if (state === "") return
    addProvider = id
    var current = usage.providerRecord(id)
    // A lone account whose sign-in lapsed may have no section to renew it from.
    if (state === "additional" && needsSignIn(current) && current.accounts.length < 2) signInAgain(current, null)
    else if (state === "additional") addStage = "name"
    else startAdd("")
  }

  // What was picked from stays up until the command says what comes first, an
  // install or the sign-in, so nothing flashes by in between.
  function beginAdd(providerId, isPrivate, isReauth, command) {
    if (addProcess.running) return
    addProvider = providerId
    addPrivate = isPrivate
    addStatus = ""
    addCode = ""
    addUrl = ""
    // Claude's login usually finishes on its own once the browser hands back
    // to it. When its page shows a code instead, its prompt for it has no
    // newline to read it by, so the field stays a link away the whole time.
    addNeedsPaste = false
    addPasteHint = ""
    addKeyEntry = false
    addCheckingCode = false
    addSigningIn = false
    addReopens = false
    addReauth = isReauth
    addResult = ""
    addProcess.command = command
    addProcess.running = true
    root.focusKeys()
  }

  function startAdd(label) {
    beginAdd(addProvider, addProvider !== "agy" && (addChecks[addProvider] || "") === "additional", false,
      ["omarchy-agent-account-add", "--events", addProvider].concat(label !== "" ? [label] : []))
  }

  function cancelAdd() {
    // The More list steps back to the add screen it came from, unless
    // something picked there is already starting.
    if (addStage === "more" && !addProcess.running) {
      addStage = "pick"
      return
    }
    if (addProcess.running) addProcess.signal(15)
    addCheckingCode = false
    addProvider = ""
    addReauth = false
    addStage = ""
    root.focusKeys()
  }

  // Every other provider OpenCode signs in to, in its own picker.
  function openOpenCodeLogin() {
    root.close()
    Util.execArgv(["omarchy-launch-floating-terminal-with-presentation",
                   'omarchy-install-ai-cli opencode && opencode auth login && { [[ -n $(omarchy-default-agent) ]] || omarchy-default-agent --select opencode; }'])
  }

  function openTerminalLogin(id) {
    root.close()
    if (id === "kimi") {
      Util.execArgv(["omarchy-launch-floating-terminal-with-presentation",
                     'omarchy-install-ai-cli kimi && kimi login && { omarchy-shell omarchy.agents showAgent kimi true >/dev/null 2>&1 || true; } && { omarchy-agent-launcher kimi || true; } && { omarchy-agent-usage-update --force kimi || true; } && { [[ -n $(omarchy-default-agent) ]] || omarchy-default-agent --select kimi; }'])
    }
  }

  function submitPaste(code) {
    if (!addProcess.running || code.trim() === "") return
    addProcess.write(code.trim() + "\n")
    addNeedsPaste = false
    if (!addKeyEntry) addCheckingCode = true
    root.focusKeys()
  }

  // The add command's own lines are tagged; everything else is the CLI
  // talking, and only two things in it matter here: a code to confirm in the
  // browser (Grok, Muse, OpenCode), and an invitation to paste one back (Claude).
  function handleAddLine(line) {
    var text = String(line).replace(/\u001b\[[0-9;]*m/g, "")
    var tagged = text.match(/^@@omarchy (status|install|paste|key|done|error) (.*)$/)
    if (tagged) {
      if (tagged[1] === "paste" || tagged[1] === "key") {
        addPasteHint = tagged[2]
        addNeedsPaste = true
        addKeyEntry = tagged[1] === "key"
        addCheckingCode = false
      } else if (tagged[1] === "install") {
        addStatus = tagged[2]
        // Out of the way of the notification that follows it.
        addReopens = root.opened && ["agy", "claude", "codex"].indexOf(addProvider) < 0
        root.close()
      } else if (tagged[1] === "status") {
        addStatus = tagged[2]
        addSigningIn = true
        addStage = "running"
        if (addReopens) root.open()
        addReopens = false
      } else {
        addCheckingCode = false
        addResult = tagged[2]
        // A sign-in that finishes goes straight back to the page, where the
        // account shows once its limits arrive.
        addStage = tagged[1] === "done" ? "" : tagged[1]
        if (tagged[1] === "done") {
          setProviderShown(addProvider, true)
          addProvider = ""
          addReauth = false
          usage.refreshLimits()
          // Nothing to show yet means the sign-in is what counts as set up.
          if (usage.enabledProviders.length === 0 && !checkProcess.running) {
            addChecks = ({})
            checkProcess.running = true
          }
        }
        root.focusKeys()
      }
      return
    }
    // On a line of its own, or after OpenCode's "Enter code:".
    var code = text.match(/(?:^|code:)\s*([A-Z0-9]{4}-[A-Z0-9]{4})\s*$/)
    if (code) addCode = code[1]
    if (/paste code/i.test(text)) {
      addCheckingCode = false
      addNeedsPaste = true
    }
    var url = text.match(/(https:\/\/\S+)/)
    if (url && addUrl === "") {
      addUrl = url[1]
      if (addProviderEntry && addProviderEntry.printsPage) reopenSignIn()
    }
  }

  // The field takes the keys from here, so the cursor lets go of the links.
  function openPasteField() {
    addCheckingCode = false
    addNeedsPaste = true
    cursorActive = false
  }

  function reopenSignIn() {
    if (addUrl === "") return
    Util.execArgv(addPrivate ? ["omarchy-launch-browser", "--private", addUrl] : ["omarchy-launch-browser", addUrl])
  }

  // What has a studio of its own to make it in, opened by omarchy-studio.
  readonly property var starterPrompts: [
    { glyph: "󰏘", label: Commons.I18n.t("agents.theme"), kind: "theme" },
    { glyph: "󰊴", label: Commons.I18n.t("agents.game"), kind: "game" }
  ]
  // Two across, so a label in a long language still fits its tile.
  readonly property int starterColumns: 2

  // A local model that's running, and a coding model that's set up but
  // stopped, which takes a task too: opening the agent on it starts it first.
  readonly property bool localModelRunning: Object.keys(localModels).some(function(id) {
    return localModels[id] && localModels[id].kind === "text" && localModels[id].unit === "active" && localModels[id].sub_state === "running"
  })
  readonly property bool localModelStopped: Object.keys(localModels).some(function(id) {
    return localModels[id] && localModels[id].kind === "text" && localModels[id].unit === "inactive"
  })

  // The starters only show once something can take the task: a local model
  // that's running or stopped, or a signed-in subscription with a coding agent
  // of its own. A model still downloading or loading doesn't count yet.
  readonly property bool starterAgentReady: localModelRunning || localModelStopped || providers.some(function(p) {
    return harnessFor(p) !== "" && !signedOut(p)
  })
  readonly property bool starterShown: indexShown && starterAgentReady

  function startPrompt(kind) {
    root.close()
    Util.execArgv(["omarchy-studio", "--new", kind])
  }

  function renameAccount(p, account, label) {
    if (!p || !account) return
    Util.execArgv(["omarchy-agent-account-rename", p.providerId, String(account.id), label])
  }

  // A line's name: the agent's, and its account's when it's one of several.
  function lineName(line) {
    if (!line) return ""
    if (line.localModel) return line.localModel.host ? line.providerName + " " + line.localModel.host : line.providerName
    return line.account ? line.providerName + " " + String(line.account.label || line.account.id || "") : line.providerName
  }

  // The line whose sparkles were opened into its four make icons; folded
  // again when the line is left or the panel closes.
  property int makesOpenIndex: -1

  function openMakes(index) {
    makesOpenIndex = index
    Qt.callLater(function() { pointAt("make:" + starterPrompts[0].kind, index) })
  }

  // The desktop app a subscription has: the terminal button starts the coding
  // agent, this opens the app. Claude, Codex, Antigravity, and Grok (outside China) and
  // OpenCode (everywhere) are offered even before their package is installed and
  // install passwordlessly on first launch; the rest show once installed.
  readonly property var desktopApps: ({
    agy: { id: "antigravity", name: "Antigravity", installable: true },
    claude: { id: "com.anthropic.Claude", name: "Claude", installable: true },
    codex: { id: "chatgpt", name: "ChatGPT", installable: true },
    cursor: { id: "cursor" },
    grok: { id: "cursor", name: "Grok Build", installable: true },
    grokbot: { id: "grok-bot" },
    hermes: { id: "hermes-desktop" },
    opencode: { id: "ai.opencode.desktop", name: "OpenCode", installable: true, everywhere: true }
  })

  function desktopFor(provider) {
    var spec = provider && desktopApps[provider.providerId]
    if (!spec) return null
    var entry = DesktopEntries.applications.values.length ? DesktopEntries.byId(spec.id) : null
    if (entry) return { entry: entry, name: entry.name }
    if (spec.installable && (spec.everywhere || !isChinaRegion)) return { entry: null, name: spec.name, installable: true }
    return null
  }

  function prefersGui(provider) {
    return usage.launchModeFor(provider) === "gui" && !!desktopFor(provider)
  }

  // Focuses the account's desktop window when open, launches it for that
  // account, or installs it on first use. Claude and Codex leave the active
  // account alone; the others have one sign-in, so they switch to it.
  // Harness-backed apps delegate to omarchy-agent-desktop so multi-account
  // profiles, CODEX_HOME, and Antigravity keyring seating stay in one place.
  function launchDesktop(provider) {
    var app = desktopFor(provider)
    if (!app) return
    if (launches(provider)) usage.setLaunchMode(provider, "gui")
    root.close()
    var harness = harnessFor(provider)
    if (harness !== "") {
      var command = ["omarchy-agent-desktop", harness]
      if (provider.account && provider.account.id) command.push("--account", String(provider.account.id))
      Util.execArgv(command)
      return
    }
    if (!app.entry) return
    var entry = app.entry
    var id = entry.id.toLowerCase()
    var startupClass = entry.startupClass.toLowerCase()
    for (var win of ToplevelManager.toplevels.values) {
      var appId = win.appId.toLowerCase()
      if (!win.parent && appId && (appId === id || appId === startupClass)) {
        win.activate()
        return
      }
    }
    Util.execArgv(["omarchy-launch-app", "--", "gtk-launch", entry.id + ".desktop"])
  }

  // Starts a line's agent, or has it make `kind` when one is given, forwarding
  // the account when one is selected so omarchy-agent switches to it first.
  function runLine(line, kind) {
    if (!launches(line)) return
    if (!kind && desktopFor(line)) usage.setLaunchMode(line, "cli")
    var command = [kind ? "omarchy-studio" : "omarchy-agent"]
    if (line.localModel) command.push("--local-model", line.localModel.target)
    else if (opensInAgent(line)) command.push("--provider", line.providerId)
    else command.push("--agent", harnessFor(line))
    if (command[1] === "--agent" && line.account && !line.account.active && line.account.id)
      command.push("--account", String(line.account.id))
    if (kind) command.push("--new", kind)
    else command.push("--cli")
    Util.execArgv(command)
    root.close()
  }

  function useAccount(p, account) {
    if (!p || !account || account.active) return
    Util.execArgv(["omarchy-agent-account-use", p.providerId, String(account.id)])
  }

  function activateSelection() {
    var target = keyTarget
    if (!target) refreshNow()
    else if (target.kind === "add") addStage !== "" ? cancelAdd() : addAccount()
    else if (target.kind === "instructions") editInstructions()
    else if (target.kind === "choice") chooseAddProvider(target.index)
    else if (target.kind === "ownModel") chooseOwnModel(target.index)
    else if (target.kind === "pasteCode") openPasteField()
    else if (target.kind === "reopenSignIn") reopenSignIn()
    else if (target.kind === "providerLaunch") runLine(providers[target.index])
    else if (target.kind === "providerStar") makeDefault(providers[target.index], providers[target.index].account || null)
    else if (target.kind === "providerRemove") deleteSelected()
    else if (target.kind === "makeToggle") openMakes(target.index)
    else if (target.kind === "providerDesktop") launchDesktop(providers[target.index])
    else if (target.kind.indexOf("make:") === 0) runLine(providers[target.index], target.kind.slice(5))
    else if (target.kind === "starter") startPrompt(starterPrompts[target.index].kind)
    else if (target.kind === "providerSignin") signInAgain(providers[target.index], providers[target.index].account || null)
    else if (target.kind === "localUpdate") runLocalAction(providers[target.index].localModel, "update")
    else if (target.kind === "localShare") runLocalAction(providers[target.index].localModel, "share")
    else if (target.kind === "localToggle") runLocalAction(providers[target.index].localModel, "toggle")
    else if (target.kind === "localLogs") showLocalLogs(localModelState(providers[target.index].localModel))
  }

  // The cursor's place on a line: its terminal button, or its mark.
  function pointAtProvider(i) {
    pointAt(lineStop(i), i)
  }

  // Whichever moved last, the mouse or the keys, engages a line, never
  // both. Only the pointer really moving counts: the keys reflow the panel
  // under a parked one, which reads as hovering whatever lands beneath it.
  property bool pointerActive: false
  property point pointerSpot: Qt.point(-1, -1)
  function pointerMoved(spot) {
    if (spot.x === pointerSpot.x && spot.y === pointerSpot.y) return
    pointerSpot = spot
    if (pointerActive) return
    pointerActive = true
    cursorActive = false
  }

  // The keyboard's cursor follows the mouse unseen, so the next arrow
  // starts from there.
  function pointerOnLine(i) {
    if (!pointerActive) return
    var row = keyRows[keyRow]
    if (!row || lineOf(row[Math.min(keyColumn, row.length - 1)]) !== i) pointAtProvider(i)
    cursorActive = false
  }

  // A control under the mouse draws its own hover.
  function hoverAt(kind, index) {
    if (!pointerActive) return
    pointAt(kind, index)
    cursorActive = false
  }

  // Hands the keyboard back to the panel after an inline edit.
  function focusKeys() {
    if (panel.loadedContent) panel.loadedContent.forceActiveFocus()
  }

  // Only the agents `omarchy-agent-account-add` signs in get the link; any
  // other agent's sign-in trouble stays text, with its own help to follow.
  function supportsSignIn(p) {
    for (var i = 0; i < signInProviders.length; i++)
      if (p && signInProviders[i].providerId === p.providerId) return !signInProviders[i].limitsElsewhere
    return false
  }

  // A lapsed or missing sign-in is something you can fix from here; any other
  // trouble is only reported.
  function needsSignIn(item) {
    if (item && item.providerId && !supportsSignIn(item)) return false
    return signedOut(item)
  }

  // Whether its sign-in has lapsed, whether or not it can be fixed from here.
  function signedOut(item) {
    var status = String(item && item.usageStatusText || "")
    return status === "Sign-in expired" || status === "Waiting for auth"
  }

  // Whatever keeps the numbers from being current, said beside the last ones
  // known: they stay on show until a check succeeds again. A failed refresh
  // with numbers kept may leave the status empty and say why only in its help.
  function usageNote(item) {
    if (!item || needsSignIn(item)) return ""
    var status = String(item.usageStatusText || "")
    var stale = item.limitsStale === true || item.stale === true
    if (status === "" && !(stale && String(item.authHelpText || "") !== "")) return ""
    return helpDisplayText(item.authHelpText) || statusDisplayText(status)
  }

  // Sign an account that's already here in again, following along in the
  // add view just like adding one.
  function signInAgain(p, account) {
    if (!supportsSignIn(p) || addProcess.running) return
    beginAdd(p.providerId, p.providerId !== "agy" && !!account && account.primary !== true, true,
      ["omarchy-agent-account-add", "--events", "--reauth",
        account && account.primary !== true ? String(account.id) : ":primary", p.providerId])
  }

  function resetCreditsText(credits) {
    if (!credits || !(Number(credits.available) > 0)) return ""
    var count = Number(credits.available)
    var expires = new Date(String(credits.nextExpiresAt || "")).getTime()
    if (isFinite(expires) && expires > nowMs) {
      return Commons.I18n.tn("agents.freeResetsExpires", count)
        .arg(Commons.I18n.formatNumber(count)).arg(formatDuration(expires - nowMs))
    }
    return freeResetsText(count)
  }

  function freeResetsText(count) {
    return Commons.I18n.tn("agents.freeResets", count).arg(Commons.I18n.formatNumber(count))
  }

  function planLabel(p) {
    var tier = String(p && p.tierLabel || "")
    if (tier === "Prepaid") return Commons.I18n.t("agents.tierPrepaid")
    return tier === "" ? "" : tier.charAt(0).toUpperCase() + tier.slice(1)
  }

  function launchAgent() {
    if (root.bar) root.bar.run("omarchy-agent --pick")
    root.close()
  }

  // The coding agent made for each subscription, by usage provider id. A
  // provider with none of its own (Z.ai, DeepSeek…) gets no terminal button:
  // which harness to point at it is the user's choice.
  readonly property var harnesses: ({
    agy: "agy",
    claude: "claude",
    codex: "codex",
    copilot: "copilot",
    cursor: "cursor-agent",
    deepseek: "dsh",
    devin: "devin",
    grok: "grok",
    hermes: "hermes",
    kimi: "kimi",
    muse: "muse",
    opencode: "opencode",
    qwen: "qwen"
  })

  function harnessFor(provider) {
    return provider && harnesses[provider.providerId] ? harnesses[provider.providerId] : ""
  }

  // The providers whose key or plan the panel saves in OpenCode open there,
  // on the model they've used most.
  readonly property var keyProviders: ["fireworks", "openrouter", "deepseek", "minimax", "synthetic", "zai"]

  function opensInAgent(provider) {
    return !!provider && keyProviders.indexOf(provider.providerId) >= 0
  }

  // A local model opens once it's set up, starting first when it's stopped.
  function launches(provider) {
    // A local model opens an agent only while it runs; until then its line
    // has the play button alone.
    if (provider && provider.localModel) return localRunning(provider.localModel)
    return harnessFor(provider) !== "" || opensInAgent(provider)
  }

  // What choosing this agent as the default writes: its harness, OpenCode for
  // a provider that runs there, or "local" for models on hardware you own.
  // Empty for one that can't be the default.
  function defaultIdFor(provider) {
    if (!provider) return ""
    if (provider.providerId === "local") return "local"
    if (opensInAgent(provider)) return "opencode"
    return harnessFor(provider)
  }

  function isDefault(provider) {
    var id = defaultIdFor(provider)
    return id !== "" && usage.defaultAgent === id
  }

  // The star: the agent becomes the default without opening, and with several
  // accounts the one starred becomes the one sessions use.
  function makeDefault(provider, account) {
    var id = defaultIdFor(provider)
    if (id === "") return
    // A local model's star pins it as the one the default opens.
    if (provider.localModel) {
      if (starred(provider, null)) return
      selectLocalDefault(provider.localModel.target)
      return
    }
    if (account && !account.active) useAccount(provider, account)
    if (usage.defaultAgent === id) return
    usage.defaultAgent = id
    selectDefault.command = ["omarchy-default-agent", "--select", id]
    selectDefault.running = true
  }

  // Filled on the default agent, and with several accounts on the one in use.
  function starred(provider, account) {
    if (provider && provider.localModel) return isDefault(provider) && provider.localModel.target === localDefaultTarget
    return isDefault(provider) && (!account || account.active === true)
  }


  // ---------------------------------------------------------------- limits

  function displayWindows(p) { return AgentsModel.displayWindows(p, root.nowMs) }
  function resetMsFor(w) { return AgentsModel.resetMsFor(w, root.nowMs) }
  function formatDuration(ms) { return AgentsModel.formatDuration(ms, Commons.I18n) }
  function windowDisplayTitle(title) { return AgentsModel.windowDisplayTitle(title, Commons.I18n) }
  function scopedAllowanceText(scoped, title) { return AgentsModel.scopedAllowanceText(scoped, title, Commons.I18n) }
  function statusDisplayText(status) { return AgentsModel.statusDisplayText(status, Commons.I18n) }
  function helpDisplayText(text) { return AgentsModel.helpDisplayText(text, Commons.I18n) }

  // ---------------------------------------------------------------- balance & spend

  // A balance or spend row's amount is as wide as a limit row's time left
  // ("19h 40m"), so every line ends where the limit meters do.
  TextMetrics {
    id: valueColumnMetrics
    font.family: root.fontFamily
    font.pixelSize: Style.font.bodySmall
    text: "00h 00m"
  }
  // The share of a meter row its title takes: wide enough for the longest
  // window name ("Claude/GPT Weekly") without eliding it.
  readonly property real labelColumnRatio: 0.34
  readonly property real valueColumnWidth: Math.ceil(valueColumnMetrics.advanceWidth)

  // What one of the spend's days cost, for its bar's tooltip, with the tokens
  // it took when the record still has them (the last week's). The days end
  // on the collector's today, the last of the record's recent days.
  function spendDayText(s, recentDays, index) {
    if (!s || !(index >= 0 && index < s.days.length)) return ""
    // Tokens are counted in local days, so a record dated in UTC days has
    // none to pair with its bars.
    var recent = s.utc ? [] : (recentDays || [])
    var last = s.through !== "" ? s.through : recent.length > 0 ? String(recent[recent.length - 1].date) : ""
    var day = new Date(last !== "" ? last + "T12:00:00" : nowMs)
    if (isNaN(day.getTime())) day = new Date(nowMs)
    day.setDate(day.getDate() - (s.days.length - 1 - index))
    var date = Qt.formatDate(day, "yyyy-MM-dd")
    var label = day.toLocaleDateString(Qt.locale(Commons.I18n.formatLocale), "d MMM")
    var cost = AgentsModel.formatMoney(s.days[index], s.currency, Commons.I18n)
    if (s.estimated) cost = Commons.I18n.t("agents.spendEstimated").arg(cost)
    var tokens = 0
    for (var i = 0; i < recent.length; i++)
      if (recent[i].date === date) tokens = Number(recent[i].messageCount) || 0
    return tokens > 0
      ? Commons.I18n.tn("agents.spendDayTokens", tokens).arg(label).arg(cost).arg(usage.formatTokenCount(tokens))
      : Commons.I18n.t("agents.spendDay").arg(label).arg(cost)
  }

  // ---------------------------------------------------------------- summary
  //
  // The hero's line rotates through what the token counts add up to across
  // every agent, now that they no longer get charts of their own.

  readonly property var summaryPhrases: {
    var rev = usage.dataRevision
    var stats = AgentsModel.summarizeUsage(usage.enabledProviders, function(id) { return usage.friendlyModelName(id) })
    var phrases = []
    if (stats.week > 0) phrases.push(Commons.I18n.tn("agents.tokensThisWeek", stats.week).arg(usage.formatTokenCount(stats.week)))
    if (stats.today > 0) phrases.push(Commons.I18n.tn("agents.tokensToday", stats.today).arg(usage.formatTokenCount(stats.today)))
    if (stats.topModel !== "" && stats.topModelTokens > 0) phrases.push(Commons.I18n.t("agents.mostlyModel").arg(stats.topModel))
    if (stats.busiestDate !== "" && stats.busiestTokens > 0) phrases.push(Commons.I18n.t("agents.busiestDay").arg(dayName(stats.busiestDate)))
    if (stats.prompts > 0) phrases.push(Commons.I18n.tn("agents.promptsToday", stats.prompts).arg(Commons.I18n.formatNumber(stats.prompts)))
    if (stats.sessions > 0) phrases.push(Commons.I18n.tn("agents.sessionsToday", stats.sessions).arg(Commons.I18n.formatNumber(stats.sessions)))
    return phrases
  }
  property int phraseIndex: 0
  // Every record that lands rebuilds the phrases, and opening the panel
  // refreshes each agent in turn. Indexing the live list would swap the line
  // on each of those, so the hero holds what it shows until the next fade.
  property string shownPhrase: ""
  readonly property string heroPhrase: !indexShown
    ? addHeading
    : (shownPhrase !== "" ? shownPhrase : Commons.I18n.t("agents.letsMakeSomethingCool"))

  function showPhrase() {
    var n = summaryPhrases.length
    shownPhrase = n > 0 ? summaryPhrases[phraseIndex % n] : ""
  }

  onSummaryPhrasesChanged: if (shownPhrase === "" || summaryPhrases.length <= 1) showPhrase()

  // The held line was written in the language it was shown in; once a new
  // language's strings arrive and the phrases rebuild, show it again.
  Connections {
    target: Commons.I18n
    function onStringsChanged() { Qt.callLater(root.showPhrase) }
  }

  function dayName(date) {
    var parsed = new Date(String(date || "") + "T00:00:00")
    if (isNaN(parsed.getTime())) return String(date || "")
    return Qt.locale(Commons.I18n.formatLocale).dayName([7, 1, 2, 3, 4, 5, 6][parsed.getDay()])
  }

  // Only speaks up when the numbers cover more than this machine.
  function footerText() {
    if (usage.syncStatusText !== "") return usage.syncStatusText
    var providers = usage.enabledProviders
    for (var i = 0; i < providers.length; i++) {
      var count = Number(providers[i].syncDeviceCount || 0)
      if (providers[i].syncEnabled && count > 0)
        return Commons.I18n.tn("agents.merged", count).arg(Commons.I18n.formatNumber(count))
    }
    return ""
  }

  // Marks resolve by convention, so a new agent's data file needs nothing
  // from this panel: assets/<id>.svg if it ships one, the module's bar glyph
  // if it doesn't. Agents that ship a white mark carry an `assets/<id>-light.svg`
  // twin for light surfaces.
  function iconCandidatesForProvider(p, surfaceColor) {
    if (!p || p.more || p.opencode) return []
    var id = p.iconId || p.providerId
    var candidates = []
    if (Util.luminance(surfaceColor || Commons.Color.background) >= 0.5)
      candidates.push(Qt.resolvedUrl("assets/" + id + "-light.svg"))
    candidates.push(Qt.resolvedUrl("assets/" + id + ".svg"))
    return candidates
  }

  // Always in the bar: on a machine with no agent yet, the panel is where you
  // set one up.
  readonly property bool anySignedIn: {
    for (var id in addChecks)
      if (addChecks[id] !== "first") return true
    return false
  }
  // Local history counts as set up, so a machine with no subscription still
  // gets its summary rather than the picker.
  // So does any local or paired coding model on the index (running, stopped,
  // loading, stopping, failed, or removing), while a model still being set up
  // or started from the picker stays on the blank-slate picker.
  readonly property bool hasIndexLocalModel: localModelLines.some(function(line) {
    return usage.localModelAdded(line)
      && line.localModel.target !== settingUpLocal
      && !localSettingUp(localModelState(line.localModel))
  })
  readonly property bool blankSlate: usage.enabledProviders.length === 0 && !anySignedIn && !hasIndexLocalModel
  readonly property bool indexShown: addStage === "" && !blankSlate
  // Choosing a provider: asked for with the +, or simply what the panel is
  // while nothing is set up. It's derived rather than switched into, so
  // records that load a moment after the panel opens take its place.
  readonly property bool picking: addStage === "pick" || (blankSlate && addStage === "")
  // The + in the hero turns into the X that leaves adding. A first setup has
  // nothing to go back to until an agent is chosen.
  readonly property bool addButtonShown: !blankSlate || !picking
  // Beside the + on the main list: the instructions every agent follows.
  readonly property bool instructionsShown: addButtonShown && addStage === ""

  function editInstructions() {
    root.close()
    Util.execArgv(["omarchy-agent-instructions", "--edit"])
  }

  // Adding takes over the hero's line, and the cursor starts over.
  readonly property string addHeading: setupShown
    ? (addReauth ? Commons.I18n.t("agents.signingInAgain") : Commons.I18n.t("agents.settingUp"))
    : (blankSlate ? Commons.I18n.t("agents.firstBecomesDefault") : Commons.I18n.t("agents.addKinds"))
  onAddStageChanged: {
    phraseSwap.stop()
    if (hero) hero.metaOpacity = 1.0
    resetKeys()
  }

  // A first setup ends when the records land, which swaps the rows under the
  // cursor without any stage change. Free memory is read again each time the
  // add screen offers models.
  onPickingChanged: {
    resetKeys()
    if (picking && localModelsService) localModelsService.readFreeMemory()
  }

  // Picking an agent to add starts on the first one, ready for Enter. The
  // rows follow the same stage change, so the cursor waits a tick for them.
  function resetKeys() {
    cursorActive = false
    pointerActive = false
    keyRow = 0
    keyColumn = 0
    Qt.callLater(function() {
      if (!picking) return
      var first = addGroup("subscription")[0] || addGroup("provider")[0]
      if (first) pointAt("choice", first.providerId)
    })
  }
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  // The code field while it shows, set by the field itself since it lives
  // in the panel's content. A sign-in waiting on a code or key gives it the
  // keyboard whenever the panel opens, so opening it and pasting is all it
  // needs.
  property Item pasteFieldItem: null
  readonly property Item openFocusItem: addStage === "running" && addNeedsPaste && pasteFieldItem ? pasteFieldItem : panel.loadedContent
  onOpenedChanged: if (!opened) {
    openRefresh.stop()
    resetProviderDrag()
    makesOpenIndex = -1
  } else {
    deleteTarget = null
    if (addProcess.running && addProvider !== "") {
      addStage = "running"
    } else {
      addStage = ""
      addProvider = ""
      addReauth = false
    }
    resetKeys()
    if (usage.enabledProviders.length === 0 && !checkProcess.running) checkProcess.running = true
    nowMs = Date.now()
    if (panelFlick) panelFlick.contentY = 0
    usage.reloadDefaults()
    // Defer the external usage/network refresh past the open animation so
    // spawning omarchy-agent-usage-update doesn't compete with rendering it.
    openRefresh.restart()
    // Whether a stopped model fits is as the engine last judged it; memory
    // freed since lets it start, so it's judged again.
    if (Object.keys(localModels).some(function(id) { return localModels[id].fits === false }))
      Util.execArgv(["omarchy-models", "status", "--write"])
    Qt.callLater(function() { if (root.openFocusItem) root.openFocusItem.forceActiveFocus() })
  }

  Timer {
    id: openRefresh
    interval: Math.max(16, Style.duration(220))
    onTriggered: {
      if (!root.opened) return
      usage.refreshLimits()
      if (localModelsService) localModelsService.refreshNetwork()
    }
  }

  // The tailnet has no change signal, so while the panel is open the paired
  // machines' models are surveyed again every 2 seconds, as the local models
  // panel does; never while it's closed. A survey never overlaps the last.
  Timer {
    interval: 2000
    running: root.opened && !!root.localModelsService
    repeat: true
    onTriggered: root.localModelsService.refreshNetwork()
  }

  // Choosing a default from a star. The star fills at once, and once the
  // choice is saved the default is read back, so one the command refused
  // (an agent whose CLI isn't installed here) doesn't stay starred.
  Process {
    id: selectDefault
    onExited: {
      usage.reloadDefaults()
    }
  }

  Main {
    id: usage
    settings: root.settings
    localModelLines: root.localModelLines
    localDefaultTarget: root.localDefaultTarget
  }

  Process {
    id: checkProcess
    running: false
    command: ["omarchy-agent-account-add", "--check"]
    stdout: SplitParser {
      onRead: function(line) {
        var parts = String(line).trim().split(" ")
        if (parts.length !== 2) return
        var checks = Object.assign({}, root.addChecks)
        checks[parts[0]] = parts[1]
        root.addChecks = checks
      }
    }
  }

  Process {
    id: addProcess
    running: false
    stdinEnabled: true
    stdout: SplitParser { onRead: function(line) { root.handleAddLine(line) } }
    onExited: {
      if (root.addProvider !== "" && root.addStage !== "error") {
        root.addCheckingCode = false
        root.addResult = Commons.I18n.t("agents.signInUnfinished")
        root.addStage = "error"
        root.focusKeys()
      }
    }
  }

  // Cheap enough to keep running: it only re-evaluates text bindings, and a
  // stale "resets in 2h" on a panel that is open is worse than a timer.
  Timer {
    interval: 30000
    running: root.opened
    repeat: true
    onTriggered: root.nowMs = Date.now()
  }

  Timer {
    interval: 2800
    running: root.opened && root.summaryPhrases.length > 1 && root.indexShown
    repeat: true
    onTriggered: phraseSwap.restart()
  }

  SequentialAnimation {
    id: phraseSwap
    PropertyAnimation {
      target: hero; property: "metaOpacity"
      to: 0.0; duration: Style.duration(150); easing.type: Easing.OutCubic
    }
    ScriptAction {
      script: {
        root.phraseIndex = (root.phraseIndex + 1) % Math.max(1, root.summaryPhrases.length)
        root.showPhrase()
      }
    }
    PropertyAnimation {
      target: hero; property: "metaOpacity"
      to: 1.0; duration: Style.duration(200); easing.type: Easing.OutCubic
    }
  }

  ShellIpc {
    target: root.ipcTarget
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
    function refresh(): string { root.refreshNow(); return "ok" }
    // Shown as "true" or "false": omarchy-shell hands every argument over as
    // text, and a bool parameter takes the text "false" as true.
    function showAgent(id: string, shown: string): string { root.setProviderShown(id, shown === "true"); return "ok" }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.barGlyph
    active: root.alarming
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.RightButton) root.launchAgent()
      else if (buttonCode === Qt.MiddleButton) root.refreshNow()
      else root.toggle()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: root.openFocusItem
    contentWidth: panel.fittedContentWidth(Style.space(380))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight, Style.space(860))

    content: PanelKeyCatcher {
      id: keyCatcher
      HoverHandler { onPointChanged: if (hovered) root.pointerMoved(point.scenePosition) }
      property alias panelFlick: panelFlick
      property alias hero: hero
      property alias column: column
      property alias providerSections: providerSections
      ConfirmDialog {
        id: deleteConfirm
        anchors.fill: parent
        z: 20
        opened: root.deleteTarget !== null
        onOpenedChanged: {
          // Delete then Return removes, as in every other confirmation;
          // starting on Cancel made that Return quietly do nothing.
          selectedIndex = 1
          if (opened) forceActiveFocus()
          else root.focusKeys()
        }
        Keys.onPressed: function(event) {
          handleKey(event)
          event.accepted = true
        }
        // A paired machine's model is unlinked, and this machine's removed.
        readonly property bool unlinks: !!root.deleteTarget && !!root.deleteTarget.localModel && root.deleteTarget.localModel.host !== ""
        confirmText: unlinks ? Commons.I18n.t("agents.unlink")
          : !!root.deleteTarget && !!root.deleteTarget.localModel ? Commons.I18n.t("common.delete")
          : Commons.I18n.t("common.confirm")
        message: !root.deleteTarget ? ""
          : unlinks ? Commons.I18n.t("agents.unlinkModelConfirm").arg(root.deleteTarget.providerName)
          : root.opensByDefault(root.deleteTarget) ? Commons.I18n.t("agents.removeDefaultLocalModelConfirm").arg(root.deleteTarget.providerName)
          : root.deleteTarget.localModel ? Commons.I18n.t("agents.removeLocalModelConfirm").arg(root.deleteTarget.providerName)
          : root.forgets(root.deleteTarget) ? Commons.I18n.t("agents.forgetAccountConfirm").arg(root.lineName(root.deleteTarget))
          : Commons.I18n.t("agents.hideProviderConfirm").arg(root.deleteTarget.providerName)
        foreground: root.foreground
        background: root.surface
        fontFamily: root.fontFamily
        onCanceled: root.deleteTarget = null
        onConfirmed: root.confirmDelete()
      }
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      reorderable: root.indexShown && !root.renaming
      onReorderRequested: function(dy) { root.reorderProvider(dy) }

      onMoveRequested: function(dx, dy) {
        // Naming has its own field; there the arrows scroll. Signing in walks
        // its links, and a code field takes its own keys once it's open.
        if (root.addStage === "" || root.addStage === "running" || root.addStage === "more" || root.picking) root.moveKey(dx, dy)
        else if (dy !== 0)
          panelFlick.contentY = root.clamp(panelFlick.contentY + dy * Style.space(56), 0,
                                           Math.max(0, panelFlick.contentHeight - panelFlick.height))
      }
      onDeleteRequested: root.deleteSelected()
      // A text field keeps its own keys: Qt passes Return on after accepting
      // it, and here that would press the Cancel under the cursor too, or
      // steal letters like j/k/x from an account name.
      blocked: root.renaming || root.deleteTarget !== null || (!!addViewLoader.item && addViewLoader.item.inputFocused)
      onActivateRequested: root.activateSelection()
      onCloseRequested: {
        if (root.dragIndex >= 0) root.settleProviderDrag(true)
        else if (root.addStage !== "" || addProcess.running) root.cancelAdd()
        else root.close()
      }
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t === "r" || t === "R") root.refreshNow()
        else if (root.indexShown && t >= "1" && t <= "9" && Number(t) <= root.providers.length) { root.pointerActive = false; root.pointAtProvider(Number(t) - 1) }
      }

      Flickable {
        id: panelFlick
        // Reaches a little into the panel's padding on the left, with the
        // content shifted back, so the box around a lit agent mark isn't
        // clipped where it overhangs the content's edge.
        readonly property real overhang: Style.space(8)
        // Reaches into the padding on the right too, where the scroll bar
        // sits just inside the frame, so the content keeps its full width
        // whether the page scrolls or fits.
        readonly property real reach: panel.padding - Style.space(4)
        anchors.fill: parent
        anchors.leftMargin: -overhang
        anchors.rightMargin: -reach
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height
        ScrollBar.vertical: ScrollBar {
          id: panelScroll
          policy: ScrollBar.AsNeeded
        }

        Column {
          id: column
          // The overhang sits on the start side, which is the right when
          // mirrored; there the scroll bar takes the left instead.
          x: LayoutMirroring.enabled ? panelFlick.reach : panelFlick.overhang
          width: panelFlick.width - panelFlick.overhang - panelFlick.reach
          spacing: Style.space(16)

          // ---------- Hero: agents · rotating summary · add ----------
          PanelHero {
            id: hero
            width: parent.width
            title: root.setupShown ? root.addProviderEntry.providerName
              : root.picking || root.addStage === "more" ? (root.blankSlate ? Commons.I18n.t("agents.setUpTitle") : Commons.I18n.t("agents.addTitle"))
              : Commons.I18n.t("agents.title")
            meta: root.heroPhrase
            foreground: root.foreground
            fontFamily: root.fontFamily

            iconComponent: Component {
              Item {
                implicitWidth: root.setupShown ? setupMark.width : agentsGlyph.implicitWidth
                implicitHeight: root.setupShown ? setupMark.height : agentsGlyph.implicitHeight

                Text {
                  id: agentsGlyph
                  visible: !root.setupShown
                  textFormat: Text.PlainText
                  text: button.text
                  color: root.foreground
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.display
                }

                ProviderIcon {
                  id: setupMark
                  panel: root
                  visible: root.setupShown
                  provider: root.addProviderEntry
                  size: Style.font.display * 1.2
                }
              }
            }

            trailingControl: Component {
              Row {
                spacing: Style.space(6)
                visible: root.addButtonShown

                HeroButton {
                  id: instructionsButton
                  visible: root.instructionsShown
                  hasCursor: root.hasKey("instructions")
                  onHasCursorChanged: if (hasCursor) root.revealItem(instructionsButton)
                  fontFamily: root.fontFamily
                  onHovered: root.hoverAt("instructions")
                  glyph: "󰈙"
                  tooltip: Commons.I18n.t("agents.editInstructions")
                  onClicked: root.editInstructions()
                }

                HeroButton {
                  id: addButton
                  visible: root.addButtonShown
                  hasCursor: root.hasKey("add")
                  onHasCursorChanged: if (hasCursor) root.revealItem(addButton)
                  fontFamily: root.fontFamily
                  onHovered: root.hoverAt("add")
                  readonly property bool adding: root.addStage !== ""
                  glyph: adding ? "󰅖" : "󰐕"
                  tooltip: adding ? Commons.I18n.t("agents.backToLimits") : Commons.I18n.t("agents.addTitle")
                  onClicked: adding ? root.cancelAdd() : root.addAccount()
                }
              }
            }
          }

          Loader {
            id: addViewLoader
            active: !root.indexShown
            visible: active
            width: column.width
            sourceComponent: Component {
              AddView {
                panel: root
                visible: !root.indexShown
              }
            }
          }

          Repeater {
            id: providerSections
            model: root.indexShown ? root.providers : []

            ProviderSection {
              panel: root
              required property var modelData
              required property int index
              width: column.width
              provider: modelData
              providerIndex: index
            }
          }

          // ---------- Vibe Studios ----------
          PanelSeparator {
            visible: root.starterShown
            foreground: root.foreground
          }

          Column {
            visible: root.starterShown
            width: parent.width
            spacing: Style.space(12)

            PanelSectionHeader {
              text: Commons.I18n.t("agents.makeSomethingCool")
              foreground: root.foreground
              fontFamily: root.fontFamily
            }

            Grid {
              id: tileGrid
              width: parent.width
              columns: root.starterColumns
              spacing: Style.space(10)

              Repeater {
                model: root.starterPrompts

                StarterTile {
                  panel: root
                  required property var modelData
                  required property int index
                  hasCursor: root.hasKey("starter", index)
                  onHovered: root.hoverAt("starter", index)
                  width: (tileGrid.width - tileGrid.spacing * (tileGrid.columns - 1)) / tileGrid.columns
                  glyph: modelData.glyph
                  title: modelData.label
                  onClicked: root.startPrompt(modelData.kind)
                }
              }
            }
          }

          Text {
            textFormat: Text.PlainText
            visible: text !== ""
            width: parent.width
            topPadding: Style.space(2)
            text: root.footerText()
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
          }
        }
      }
    }
  }
}
