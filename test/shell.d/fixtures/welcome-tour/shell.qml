import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import "plugins/menu/MenuModel.js" as MenuModel
import "plugins/welcome" as Welcome
import "plugins/welcome/WelcomeModel.js" as WelcomeModel

// Exercises the Welcome OOBE card with keys and pointer events off-screen:
// Splash gating of aboutToList, Keys info step, resting pointer suppression,
// Layout choice arrows/Space/Enter, debounced Theme switching (5 quick arrows
// -> 1 request), Escape discard guard with staged changes, Tailscale toggle
// idempotence, Ready finale handoff, and scroll stability under click.
ShellRoot {
  id: root

  readonly property string tiling: "appearance.workspace-layout.dwindle"
  readonly property var layoutStep: card.steps.filter(function(s) { return s.id === "layout" })[0] || null
  readonly property var nextLayout: layoutStep && layoutStep.options.length > 1 ? layoutStep.options[1] : null
  readonly property var thirdLayout: layoutStep && layoutStep.options.length > 2 ? layoutStep.options[2] : null
  readonly property var guards: ({
    when: ({}),
    checked: ({ "appearance.workspace-layout.dwindle": true, "setup.default.dictation.superwhisper": true }),
    disabled: ({})
  })
  readonly property var sampleThemes: [
    { id: "catppuccin", name: "Catppuccin", accent: "#89b4fa", background: "#1e1e2e", foreground: "#cdd6f4", dots: ["#f38ba8", "#f9e2af", "#a6e3a1", "#89b4fa", "#cba6f7"] },
    { id: "everforest", name: "Everforest", accent: "#a7c080", background: "#2d353b", foreground: "#d3c6aa", dots: ["#e67e80", "#dbbc7f", "#a7c080", "#7fbbb3", "#d699b6"] },
    { id: "gruvbox", name: "Gruvbox", accent: "#d79921", background: "#282828", foreground: "#ebdbb2", dots: ["#cc241d", "#d79921", "#98971a", "#458588", "#b16286"] },
    { id: "kanagawa", name: "Kanagawa", accent: "#7e9cd8", background: "#1f1f28", foreground: "#dcd7ba", dots: ["#c34043", "#dca561", "#76946a", "#7e9cd8", "#957fb8"] },
    { id: "nord", name: "Nord", accent: "#88c0d0", background: "#2e3440", foreground: "#eceff4", dots: ["#bf616a", "#ebcb8b", "#a3be8c", "#81a1c1", "#b48ead"] },
    { id: "tokyo-night", name: "Tokyo Night", accent: "#7aa2f7", background: "#1a1b26", foreground: "#c0caf5", dots: ["#f7768e", "#e0af68", "#9ece6a", "#7aa2f7", "#bb9af7"] }
  ]

  property var menu: ({ items: ({}), itemOrder: [] })
  property var failures: []
  property string finished: ""
  property int dismissCount: 0
  property point at
  property real was: 0
  property int listed: 0
  property bool agentsUp: false
  property var viewed: []
  property var steps: []
  property int step: 0
  readonly property int settle: 320

  function check(condition, message) {
    if (!condition) failures = failures.concat([String(message)])
  }

  function key(code, text) {
    card.handleKey({ key: code, text: text || "", modifiers: 0, isAutoRepeat: false })
  }

  function expectTheme(id) {
    var data = dataUnloadLoader.item
    for (var i = 0; i < 100 && (data.applyingTheme || data.pendingThemeApply); i++) pointer.wait(20)
    check(!data.applyingTheme && !data.pendingThemeApply && data.currentTheme === id && card.activeTheme === id,
      "expected " + id + ", applied " + data.currentTheme + ", highlighted " + card.activeTheme)
  }

  function cards(item, found) {
    found = found || []
    if (item.chosen !== undefined && item.modelData !== undefined) found.push(item)
    for (var i = 0; i < item.children.length; i++) cards(item.children[i], found)
    return found
  }

  function cardFor(id) {
    return cards(card).filter(function(option) { return option.modelData.id === id })[0]
  }

  function toggleItem(item) {
    item = item || card
    if (item.enabled !== undefined && item.toggled !== undefined && item.icon !== undefined && item.detail !== undefined) return item
    for (var i = 0; i < item.children.length; i++) {
      var found = toggleItem(item.children[i])
      if (found) return found
    }
    return null
  }

  function optionList(item) {
    item = item || card
    if (item.visible && item.contentY !== undefined && item.fade !== undefined && item.bleed !== undefined) return item
    for (var i = 0; i < item.children.length; i++) {
      var found = optionList(item.children[i])
      if (found) return found
    }
    return null
  }

  function middle(item) {
    return item.mapToItem(card.parent, item.width / 2, item.height / 2)
  }

  function ids(property) {
    return JSON.stringify(cards(card).filter(function(option) { return option[property] }).map(function(option) { return option.modelData.id }))
  }

  function agree(id, layout, when) {
    var plan = layout === "" ? "" : "omarchy-welcome-apply --layout " + layout
    var drawn = card.pickedOption ? card.pickedOption.id : null
    check(ids("chosen") === JSON.stringify([id]), when + ": chosen cards are " + ids("chosen") + ", not " + JSON.stringify(id))
    check(drawn === id, when + ": preview is " + JSON.stringify(drawn) + ", not " + JSON.stringify(id))
    check(card.plan.argv.join(" ") === plan, when + ": plan is '" + card.plan.argv.join(" ") + "', not '" + plan + "'")
  }

  function lit(expected, when) {
    check(ids("hovered") === JSON.stringify(expected), when + ": lit cards are " + ids("hovered"))
  }

  FloatingWindow {
    implicitWidth: 860
    implicitHeight: 680

    Welcome.WelcomeCard {
      id: card
      anchors.centerIn: parent
      steps: WelcomeModel.tourSteps(root.menu.items, WelcomeModel.directOrder(root.menu, MenuModel.altVariantIds), root.guards, root.sampleThemes, "cloud", null)
      currentTheme: dataUnloadLoader.item?.selectedTheme ?? ""
      initialTheme: dataUnloadLoader.item?.initialTheme ?? ""
      applyingTheme: dataUnloadLoader.item?.applyingTheme ?? false
      agentsAvailable: root.agentsUp
      ready: root.menu.itemOrder.length > 0
      onFinished: function(argv) { root.finished = argv.join(" ") }
      onDismissed: root.dismissCount++
      onThemeRequested: function(themeId, immediate) { dataUnloadLoader.item.applyTheme(themeId, immediate) }
      onFlushPendingTheme: dataUnloadLoader.item.flushPendingTheme()
      onStepViewed: function(stepId) { root.viewed = root.viewed.concat([stepId]) }
    }
  }

  TestCase {
    id: pointer
    name: "welcome-tour"
    when: false
  }

  Connections {
    target: card
    function onAboutToList() {
      root.listed++
      root.agentsUp = true
    }
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    preload: false
  }

  FileView {
    path: Quickshell.env("OMARCHY_PATH") + "/default/omarchy/omarchy-menu.jsonc"
    onLoaded: {
      var more = {}
      for (var i = 10; i < 42; i++) more["setup.default.dictation.more" + i] = { label: "More " + i, action: "omarchy-default-dictation more" + i }
      root.menu = MenuModel.mergeMenuSources(MenuModel.parseMenuJsonc(text()), MenuModel.parseMenuJsonc(JSON.stringify(more)), "")
      stepper.start()
    }
    onLoadFailed: {
      root.check(false, "the shipped menu could not be read")
      root.steps = []
      stepper.start()
    }
  }

  Component.onCompleted: {
    steps = [
      // Splash -> Keys info step -> Layout step.
      [function() {
        card.start()
        root.check(root.listed === 0, "Splash lists nothing yet: " + root.listed)
        root.key(Qt.Key_Return)
        root.check(root.listed === 1, "leaving Splash lists once: " + root.listed)
        root.check(card.step && card.step.id === "keys", "first step is keys")
        root.check(root.viewed.indexOf("keys") !== -1, "stepViewed fired for keys")
        root.key(Qt.Key_Right)
        root.check(card.pickedOption && card.pickedOption.id === "keys.terminal", "Right arrow previews next key shortcut")
        root.check(card.plan.argv.length === 0, "Keys step stages no changes")
        root.key(Qt.Key_Return)
        root.check(card.step && card.step.id === "layout", "Enter advances from keys to layout")
      }, root.settle],

      // Reopen tour and land on Layout with pointer resting where third layout card sits.
      [function() {
        root.at = root.middle(root.cardFor(root.thirdLayout.id))
        root.viewed = []
        card.start()
        card.scale = 0.97
        pointer.mouseMove(card.parent, root.at.x, root.at.y)
        root.key(Qt.Key_Return) // Splash -> Keys
        root.key(Qt.Key_Return) // Keys -> Layout
      }, root.settle],

      [function() {
        card.scale = 1
        pointer.mouseMove(card.parent, root.at.x, root.at.y)
        root.agree(root.tiling, "", "layout opens on current choice")
        root.lit([], "resting pointer lights nothing on open")

        pointer.mouseMove(card.parent, root.at.x + 8, root.at.y + 4)
        root.lit([root.thirdLayout.id], "moving pointer lights card")
        root.agree(root.tiling, "", "hovering picks nothing")

        root.key(Qt.Key_Right)
        root.agree(root.nextLayout.id, root.nextLayout.args[1], "Right arrow picks next layout")
        root.lit([], "arrow clears pointer hover")

        root.key(Qt.Key_Tab)
        root.key(Qt.Key_Left)
        root.check(card.focusZone === "back", "Left from Continue focuses Back")
        root.key(Qt.Key_H, "h")
        root.check(card.focusZone === "skip", "h from Back focuses Skip")
        root.key(Qt.Key_Right)
        root.key(Qt.Key_Up)
        root.check(card.focusZone === "control", "Up returns to the layout grid")
        root.agree(root.nextLayout.id, root.nextLayout.args[1], "footer navigation preserves the layout")

        // Escape guard: with a staged change, first Escape arms discard without closing;
        // any other key disarms it; two consecutive Escapes dismiss.
        root.dismissCount = 0
        root.key(Qt.Key_Escape)
        root.check(card.confirmDiscard && root.dismissCount === 0, "first Escape with staged changes arms confirmDiscard without closing")
        card.handleKey({ key: Qt.Key_Escape, text: "", modifiers: 0, isAutoRepeat: true })
        root.check(card.confirmDiscard && root.dismissCount === 0, "holding Escape cannot confirm discard")
        root.key(Qt.Key_Space)
        root.check(!card.confirmDiscard && card.step && card.step.id === "layout", "Space disarms confirmDiscard and stays on choice step")
        root.key(Qt.Key_Escape)
        root.check(card.confirmDiscard && root.dismissCount === 0, "first Escape arms again")
        root.key(Qt.Key_Escape)
        root.check(root.dismissCount === 1, "second Escape dismisses: " + root.dismissCount)

        // Continue with staged layout intact: advance to Theme and Backspace back.
        root.listed = 0
        root.key(Qt.Key_Return)
        root.check(card.step && card.step.id === "theme", "Enter advances to theme")
        root.key(Qt.Key_Backspace)
        root.agree(root.nextLayout.id, root.nextLayout.args[1], "Backspace returns with staged pick intact")
        root.check(root.listed === 0, "stepping does not re-list: " + root.listed)
      }, root.settle],

      // Click third layout, move to Theme, press Right 5 times rapidly -> 1 debounced theme request.
      [function() {
        pointer.mouseClick(card.parent, root.at.x, root.at.y)
        root.agree(root.thirdLayout.id, root.thirdLayout.args[1], "click picks third layout")

        root.key(Qt.Key_Return) // Layout -> Theme
        root.check(card.step && card.step.id === "theme", "on theme step")
        root.check(root.viewed.indexOf("theme") !== -1, "stepViewed fired for theme")
        card.selectTheme("catppuccin", true)
        root.check(!card.applyingTheme, "clicking the current theme leaves its wallpaper alone")
        card.selectTheme("gruvbox", true)
        root.key(Qt.Key_Tab)
        root.expectTheme("catppuccin")
        root.check(card.focusZone === "control", "a failed switch returns focus from the hidden reset link")
        for (var i = 0; i < 5; i++) root.key(Qt.Key_Right)
        root.check(card.activeTheme === "tokyo-night", "5 quick Right arrows land on 6th theme: " + card.activeTheme)
        root.check(!card.applyingTheme, "debounced theme has not fired synchronously")
      }, 520],

      [function() {
        root.expectTheme("tokyo-night")
        root.key(Qt.Key_Tab)
        root.key(Qt.Key_Left)
        root.check(card.focusZone === "keep" && !dataUnloadLoader.item.pendingThemeApply && card.activeTheme === "tokyo-night",
          "Left on Reset does not preview another theme")
        root.key(Qt.Key_Down)
        root.check(card.focusZone === "control", "Down from Reset returns to the theme grid")
        card.selectTheme("tokyo-night", true)
        root.check(!card.applyingTheme, "re-clicking a successful switch does nothing")

        // Gruvbox fails. Re-selecting it while running cancels the queued pick
        // without retrying it. A later failure must preserve a newer choice.
        card.selectTheme("gruvbox", true)
        card.selectTheme("everforest", true)
        card.selectTheme("gruvbox", true)
        root.expectTheme("tokyo-night")
        card.selectTheme("gruvbox", true)
        card.selectTheme("everforest", true)
        root.check(card.activeTheme === "everforest", "the latest queued pick is highlighted")
        root.expectTheme("everforest")

        // Theme -> Dictation -> Tailscale, test toggle Space/Left/Right/click.
        root.key(Qt.Key_Return) // Theme -> Dictation
        root.key(Qt.Key_Return) // Dictation -> Tailscale
        root.check(card.step && card.step.id === "tailscale", "on tailscale step: " + (card.step ? card.step.id : null))
        root.check(!card.toggleEnabled, "toggle step starts off")
        root.key(Qt.Key_Right)
        root.check(card.toggleEnabled, "Right turns toggle on")
        root.key(Qt.Key_Right)
        root.check(card.toggleEnabled, "Right again stays on (idempotent)")
        root.key(Qt.Key_Left)
        root.check(!card.toggleEnabled, "Left turns toggle off")
        root.key(Qt.Key_Space)
        root.check(card.toggleEnabled, "Space flips toggle on")
        root.key(Qt.Key_Tab)
        root.key(Qt.Key_Left)
        root.check(card.toggleEnabled && card.focusZone === "back", "footer arrows leave the toggle on")
        root.key(Qt.Key_Right)
        root.key(Qt.Key_Return)
        root.check(card.onSummary && card.focusZone === "primary", "Ready starts on its primary action")
        root.key(Qt.Key_Backtab)
        root.key(Qt.Key_Backtab)
        root.key(Qt.Key_Return)
        root.check(card.step && card.step.id === "layout", "reverse Tab reaches the first change for editing")
        card.goToStep(card.steps.length)
        root.key(Qt.Key_Up)
        root.key(Qt.Key_Up)
        root.key(Qt.Key_Tab)
        root.key(Qt.Key_Space)
        root.check(card.step && card.step.id === "tailscale", "Tab to the next change and Space edits that step")
      }, root.settle],

      [function() {
        var tog = root.toggleItem()
        root.check(!!tog, "toggle card exists")
        var spot = root.middle(tog)
        pointer.mouseClick(card.parent, spot.x, spot.y)
        root.check(!card.toggleEnabled, "clicking toggle card flips it off")

        // Only an explicit Ready action can apply choices and open Agents.
        root.key(Qt.Key_Tab)
        root.check(card.focusZone === "continue", "Tab moves focus to continue: " + card.focusZone)
        root.key(Qt.Key_Return)
        root.check(card.onSummary, "Enter on continue advances to Ready")
        root.check(root.viewed.indexOf("ready") !== -1, "stepViewed fired for ready")
      }, root.settle],

      [function() {
        var agent = pointer.findChild(card, "agentCard")
        pointer.mouseClick(agent, agent.width / 2, agent.height / 2)
        root.check(root.finished === "" && card.onSummary, "clicking the agent explanation applies nothing")
        root.key(Qt.Key_Return)
        root.check(root.finished === "omarchy-welcome-apply --layout " + root.thirdLayout.args[1] + " --agent",
          "Ready primary runs '" + root.finished + "'")

        // Jump to dictation (which has >30 extension options) to verify scroll stability under click.
        card.start()
        card.goToStep(card.steps.map(function(s) { return s.id }).indexOf("dictation"))
        root.check(card.step && card.step.id === "dictation", "dictation step open")
      }, root.settle],

      [function() {
        var options = root.optionList()
        var under = root.cards(card).filter(function(option) {
          var y = option.mapToItem(options, 0, option.height / 2).y
          return y > 0 && y < options.height
        }).pop()
        var spot = root.middle(under)
        root.check(options.contentHeight > options.height, "dictation list scrolls with extension rows")
        root.was = options.contentY
        pointer.mousePress(card.parent, spot.x, spot.y)
        root.key(Qt.Key_Down)
        pointer.mouseRelease(card.parent, spot.x, spot.y)
        root.check(root.ids("chosen") === JSON.stringify([under.modelData.id]), "click picks clicked card: " + root.ids("chosen"))
      }, root.settle],

      [function() {
        root.check(root.optionList().contentY === root.was, "clicked card stays put: " + root.was + " -> " + root.optionList().contentY)

        // Force the hint into the gap between the mirrored footer controls.
        card.LayoutMirroring.childrenInherit = true
        card.LayoutMirroring.enabled = true
        var hint = pointer.findChild(card, "footerHint")
        hint.text = hint.text.repeat(4)
      }, 1],

      [function() {
        var hint = pointer.findChild(card, "footerHint")
        var actions = pointer.findChild(card, "footerActions")
        root.check(hint.visible && hint.x >= actions.x + actions.width, "a long RTL hint clears the footer actions")

        // Start a slow live theme switch inside a Loader, queue a second theme,
        // hand off pending, and immediately unload WelcomeData (simulating closing Welcome).
        dataUnloadLoader.item.applyTheme("kanagawa")
      }, 140],

      [function() {
        dataUnloadLoader.item.applyTheme("nord")
        dataUnloadLoader.item.detachPendingTheme()
        dataUnloadLoader.active = false
      }, 1]
    ]
  }

  Loader {
    id: dataUnloadLoader
    sourceComponent: Component { Welcome.WelcomeData {} }
  }

  Timer {
    id: stepper
    interval: 10
    onTriggered: {
      if (root.step >= root.steps.length) {
        result.setText(JSON.stringify({ ok: root.failures.length === 0, failures: root.failures }))
        return
      }
      var current = root.steps[root.step++]
      try {
        current[0]()
      } catch (e) {
        root.check(false, "step " + root.step + " threw: " + e)
      }
      interval = current[1]
      restart()
    }
  }
}
