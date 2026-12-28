import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import "../menu/MenuModel.js" as MenuModel
import "WelcomeModel.js" as WelcomeModel

// What Welcome reads from the system: menu entries for layout, dictation and
// Tailscale, their guard answers, available themes and current theme,
// Superwhisper's active mode, and whether a default agent is already set.
// Nothing polls, and opening Welcome never mutates the machine.
Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property string home: Quickshell.env("HOME")

  property var defaultItems: []
  property var userItems: []
  property var catalog: ({})
  property var items: ({})
  property var order: []
  property var guards: ({ when: ({}), checked: ({}), disabled: ({}) })
  property var themes: []
  property string currentTheme: ""
  property string initialTheme: ""
  // Superwhisper processing ("cloud", "offline", "offline-missing", or "" if unknown).
  property string dictationMode: ""
  // The default agent as `omarchy default agent` writes it; empty until chosen.
  property string defaultAgent: ""
  // Whether the agents panel has an IPC handler ready to open. Sampled once as
  // the tour leaves Splash and frozen for the duration of that tour.
  property bool agentsPanel: false

  property bool defaultSettled: false
  property bool userSettled: false
  property bool catalogSettled: false
  property bool guardsSettled: false
  property bool guardsPending: false
  property bool themesSettled: false
  property bool themesPending: false
  property bool themeNameSettled: false
  property bool dictationModeSettled: false
  property bool dictationModePending: false
  property bool agentSettled: false

  readonly property bool ready: defaultSettled && userSettled && catalogSettled && guardsSettled
    && themesSettled && themeNameSettled && dictationModeSettled && agentSettled

  property bool frozen: false
  property bool frozenAgentsPanel: false
  readonly property bool agentsAvailable: (frozen ? frozenAgentsPanel : agentsPanel) && defaultAgent === ""

  readonly property var steps: WelcomeModel.tourSteps(
    items, order, guards, themes, dictationMode, Commons.I18n.t
  )

  function freezeAgents(panelThere) {
    agentsPanel = panelThere
    frozenAgentsPanel = panelThere
    frozen = true
  }

  property int generation: 0
  property string pendingThemeApply: ""
  readonly property bool applyingTheme: themeApplyProc.running || pendingThemeApply !== ""

  // Re-reads live system state if Welcome is summoned again while already open.
  // Bumping `generation` ensures an in-flight process from an earlier opening
  // cannot mark the new opening ready with stale answers.
  function reload() {
    generation++
    frozen = false
    defaultSettled = false
    userSettled = false
    guardsSettled = false
    themesSettled = false
    themeNameSettled = false
    dictationModeSettled = false
    agentSettled = false
    defaultAgent = ""
    dictationMode = ""
    initialTheme = ""
    defaultMenuFile.reload()
    userMenuFile.reload()
    agentFile.reload()
    themeNameFile.reload()
    if (themesProc.running) {
      themesPending = true
    } else {
      themesProc.gen = generation
      themesProc.running = true
    }
    if (dictationModeProc.running) {
      dictationModePending = true
    } else {
      dictationModeProc.gen = generation
      dictationModeProc.running = true
    }
  }

  // Serialized live theme switcher: at most one `omarchy-theme-set` runs at a
  // time; if the pick moves on while one is running, the latest pick runs on exit.
  // `setsid --fork --wait` always forks into a new session so unloading the
  // plugin kills only the waiter, never a mid-flight theme switch.
  function applyTheme(themeId) {
    if (!themeId || !/^[A-Za-z0-9][A-Za-z0-9._ -]*$/.test(themeId)) return
    if (themeApplyProc.running) {
      pendingThemeApply = themeId
      return
    }
    pendingThemeApply = ""
    themeApplyProc.appliedId = themeId
    themeApplyProc.command = ["setsid", "--fork", "--wait", "omarchy-theme-set", themeId]
    themeApplyProc.running = true
  }

  // Hands any theme queued behind an in-flight switch to a detached process
  // before the plugin unloads; omarchy-theme-set serializes via its own flock.
  function detachPendingTheme() {
    var next = pendingThemeApply
    pendingThemeApply = ""
    if (next !== "" && (!themeApplyProc.running || next !== themeApplyProc.appliedId)) {
      Quickshell.execDetached(["omarchy-theme-set", next])
    }
  }

  function rebuild(labelsOnly) {
    var merged = MenuModel.mergeMenuSources(MenuModel.applyTranslations(defaultItems, catalog), userItems, "")
    items = merged.items
    order = merged.itemOrder
    if (!labelsOnly && defaultSettled && userSettled) evaluateGuards()
  }

  // One bash batch answers only the guards the tour's menu rows need.
  function evaluateGuards() {
    if (guardProc.running) {
      guardsPending = true
      return
    }
    guardsPending = false

    guardProc.asked = WelcomeModel.guardEntries(items, order)
    var script = MenuModel.guardScript(guardProc.asked)
    if (!script) {
      guardsSettled = true
      return
    }
    guardProc.gen = root.generation
    guardProc.collected = ""
    guardProc.command = ["bash", "-lc", script]
    guardProc.running = true
  }

  Process {
    id: guardProc
    property int gen: 0
    property var asked: ({})
    property string collected: ""
    stdout: SplitParser {
      onRead: function(data) { guardProc.collected += data + "\n" }
    }
    onExited: function(exitCode, exitStatus) {
      var fresh = guardProc.gen === root.generation && root.defaultSettled && root.userSettled
      if (fresh) {
        var answers = WelcomeModel.parseGuards(guardProc.collected)
        if (exitCode !== 0 || exitStatus !== 0 || !WelcomeModel.answeredAll(guardProc.asked, answers)) answers.partial = true
        root.guards = answers
      }
      if (root.guardsPending) {
        Qt.callLater(function() { root.evaluateGuards() })
      } else if (fresh) {
        root.guardsSettled = true
      } else if (root.defaultSettled && root.userSettled) {
        Qt.callLater(function() { root.evaluateGuards() })
      }
    }
  }

  FileView {
    id: defaultMenuFile
    path: root.omarchyPath + "/default/omarchy/omarchy-menu.jsonc"
    printErrors: false
    onLoaded: {
      root.defaultItems = MenuModel.keepMenuRows(root.defaultItems, text(), true)
      root.defaultSettled = true
      root.rebuild(false)
    }
    onLoadFailed: {
      root.defaultSettled = true
      root.rebuild(false)
    }
  }

  FileView {
    id: userMenuFile
    path: root.home + "/.config/omarchy/extensions/omarchy-menu.jsonc"
    printErrors: false
    onLoaded: {
      root.userItems = MenuModel.keepMenuRows(root.userItems, text(), false)
      root.userSettled = true
      root.rebuild(false)
    }
    onLoadFailed: {
      root.userItems = []
      root.userSettled = true
      root.rebuild(false)
    }
  }

  FileView {
    path: root.omarchyPath + "/default/i18n/" + Commons.I18n.language + "/menu.json"
    printErrors: false
    onLoaded: {
      root.catalog = Commons.I18n.parseCatalog(text())
      root.rebuild(true)
      root.catalogSettled = true
    }
    onLoadFailed: {
      root.catalog = ({})
      root.rebuild(true)
      root.catalogSettled = true
    }
  }

  FileView {
    id: agentFile
    path: root.home + "/.config/omarchy/defaults/agent"
    printErrors: false
    onLoaded: {
      root.defaultAgent = text().split("\n")[0].trim()
      root.agentSettled = true
    }
    onLoadFailed: {
      root.defaultAgent = ""
      root.agentSettled = true
    }
  }

  FileView {
    id: themeNameFile
    path: root.home + "/.local/state/omarchy/current/theme.name"
    watchChanges: true
    printErrors: false
    onFileChanged: themeNameFile.reload()
    onLoaded: {
      var name = text().split("\n")[0].trim()
      root.currentTheme = name
      if (!root.themeNameSettled) root.initialTheme = name
      root.themeNameSettled = true
    }
    onLoadFailed: {
      root.currentTheme = ""
      if (!root.themeNameSettled) root.initialTheme = ""
      root.themeNameSettled = true
    }
  }

  Process {
    id: themesProc
    property int gen: 0
    command: ["bash", root.omarchyPath + "/shell/plugins/welcome/themes.sh"]
    running: true
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var fresh = themesProc.gen === root.generation
        if (fresh) root.themes = WelcomeModel.parseThemes(text)
        if (root.themesPending || !fresh) {
          root.themesPending = false
          Qt.callLater(function() {
            themesProc.gen = root.generation
            themesProc.running = true
          })
        } else {
          root.themesSettled = true
        }
      }
    }
  }

  Process {
    id: dictationModeProc
    property int gen: 0
    command: ["bash", "-c", "omarchy-cmd-present superwhisper && exec timeout -k 1 2 superwhisper models show 2>/dev/null"]
    running: true
    stdout: StdioCollector { id: dictationModeOutput; waitForEnd: true }
    onExited: function(exitCode, exitStatus) {
      if (root.dictationModePending || dictationModeProc.gen !== root.generation) {
        root.dictationModePending = false
        Qt.callLater(function() {
          dictationModeProc.gen = root.generation
          dictationModeProc.running = true
        })
      } else {
        root.dictationMode = exitCode === 0 && exitStatus === 0
          ? WelcomeModel.parseSuperwhisperMode(dictationModeOutput.text) : ""
        root.dictationModeSettled = true
      }
    }
  }

  Process {
    id: themeApplyProc
    property string appliedId: ""
    onExited: {
      if (root.pendingThemeApply !== "" && root.pendingThemeApply !== appliedId) {
        var next = root.pendingThemeApply
        root.pendingThemeApply = ""
        root.applyTheme(next)
      } else {
        root.pendingThemeApply = ""
      }
    }
  }
}
