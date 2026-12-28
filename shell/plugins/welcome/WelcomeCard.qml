import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "WelcomeModel.js" as WelcomeModel
import "scenes"

// The centered single-column Welcome OOBE card. Walks newcomers through Keys,
// Workspace Layout, live Theme switching, Dictation, Tailscale, and Ready with
// an Agents handoff. Theme applies live as you pick; everything else stages
// cleanly until confirmed on Ready.
BorderSurface {
  id: root

  property var steps: []
  property string currentTheme: ""
  property string initialTheme: ""
  property bool agentsAvailable: false
  property bool ready: false

  // -1 is Splash, 0..steps.length-1 are the tour steps, steps.length is Ready.
  property int stepIndex: -1
  // Staged choices by step id: option id (or "" for keep-current) on choice/info
  // steps, boolean true/false on toggle steps.
  property var staged: ({})
  // Staged sub-options by step id (e.g. Superwhisper "cloud" vs "offline").
  property var stagedSub: ({})
  // Selected theme id on the Theme step (empty until the user picks one).
  property string pickedTheme: ""
  // Pending debounced theme id waiting to be applied.
  property string queuedTheme: ""
  // True while omarchy-theme-set is actively applying a live theme switch.
  property bool applyingTheme: false
  // Armed on first Esc / Skip when staged changes exist; second press discards.
  property bool confirmDiscard: false
  // Keyboard focus zone within the current screen.
  // Steps: "control", "sub", "keep", "continue", "skip", "back"
  // Ready: "primary", "secondary", "back", "change:<step id>"
  property string focusZone: "control"
  // Pointer hover lights cards only after the pointer physically moves.
  property bool pointerAwake: false
  // Get started pressed before WelcomeData finished settling.
  property bool pendingStart: false
  // Suppresses keyboard-follow scrolling while a click is being handled.
  property bool pointing: false
  // Subtle entrance settle on step switches (180ms easeOut; instant under reduced motion).
  property real stepEnter: 1

  NumberAnimation {
    id: stepEnterAnim
    target: root
    property: "stepEnter"
    from: 0
    to: 1
    duration: Style.duration(180)
    easing.type: Easing.Bezier
    easing.bezierCurve: Style.easeOut
  }

  // Coalesces rapid keyboard arrow presses on the Theme step into one switch.
  // Mouse clicks bypass this timer and apply immediately.
  Timer {
    id: themeDebounce
    interval: 350
    onTriggered: root.flushPendingTheme()
  }

  signal dismissed()
  // Emitted once as the tour leaves Splash so Welcome can freeze IPC availability.
  signal aboutToList()
  // Emitted whenever a step or "ready" is presented on screen.
  signal stepViewed(string stepId)
  // Emitted when a debounced theme pick should be applied live.
  signal themeRequested(string themeId)
  // Emitted when a Ready action is confirmed: argv to execute (empty = close only).
  signal finished(var argv)

  readonly property bool onSplash: stepIndex < 0
  readonly property bool onSummary: stepIndex >= 0 && stepIndex >= steps.length
  readonly property var step: onSplash || onSummary ? null : (steps[stepIndex] || null)
  readonly property bool isInfo: !!step && step.kind === "info"
  readonly property bool isChoice: !!step && step.kind === "choice"
  readonly property bool isTheme: !!step && step.kind === "theme"
  readonly property bool isToggle: !!step && step.kind === "toggle"
  readonly property bool usesGrid: isInfo || isChoice
  readonly property var options: usesGrid ? step.options : []
  readonly property var themes: isTheme ? step.themes : []
  readonly property var pickedOption: WelcomeModel.pick(step, staged)
  readonly property var subOptions: pickedOption && pickedOption.subOptions ? pickedOption.subOptions : []
  readonly property var pickedSubOption: WelcomeModel.pickSubOption(pickedOption, step ? stagedSub[step.id] : "")
  readonly property bool showSubOptions: isChoice && subOptions.length > 0
  readonly property bool hasStepSubOptions: isChoice && options.some(function(opt) { return !!opt.subOptions && opt.subOptions.length > 0 })
  readonly property bool toggleEnabled: isToggle && !!pickedOption
  readonly property var plan: WelcomeModel.tourPlan(steps, staged, stagedSub)
  readonly property var changeZones: plan.changes.map(function(change) { return "change:" + change.page })
  readonly property int focusedChangeIndex: changeZones.indexOf(focusZone)
  readonly property var finale: WelcomeModel.finale(plan, agentsAvailable, Commons.I18n.t)
  readonly property bool compactChoices: isChoice && options.length > 3
  readonly property int columns: isInfo ? 2
    : !isChoice ? 1
    : options.length <= 3 ? Math.max(1, options.length)
    : 2
  readonly property int themeColumns: 6
  readonly property string activeTheme: pickedTheme !== "" ? pickedTheme
    : currentTheme !== "" ? currentTheme
    : (themes.length > 0 ? themes[0].id : "")
  readonly property string initialThemeName: {
    if (initialTheme === "") return ""
    for (var i = 0; i < themes.length; i++) if (themes[i].id === initialTheme) return themes[i].name
    return WelcomeModel.formatThemeName(initialTheme)
  }
  readonly property bool showKeepCurrent: isChoice && !!pickedOption && (!WelcomeModel.currentOption(step)
    || (!!pickedOption.current && !!pickedSubOption && !WelcomeModel.pickSubOption(pickedOption, "")))
  readonly property bool showResetTheme: isTheme && initialTheme !== "" && activeTheme !== "" && activeTheme !== initialTheme
  readonly property bool showTopAction: showKeepCurrent || showResetTheme

  readonly property color foreground: Commons.Color.menu.text
  readonly property color accent: Commons.Color.accent
  readonly property color dim: Util.alpha(foreground, 0.86)
  readonly property string fontFamily: Style.font.menuFamily

  width: Style.space(760)
  height: Style.space(592)
  radius: Style.cornerRadius
  color: Commons.Color.menu.background
  borderSpec: Border.surfaceSpec("menu", "border", Commons.Color.menu.border, Math.max(1, Style.space(2)))
  padding: Style.space(24)

  // ------------------------------------------------------------- navigation

  function start() {
    themeDebounce.stop()
    staged = ({})
    stagedSub = ({})
    pickedTheme = ""
    queuedTheme = ""
    confirmDiscard = false
    stepIndex = -1
    focusZone = "control"
    pointerAwake = false
    pendingStart = false
    splash.cursor = 0
    entered()
  }

  function entered() {
    if (onSplash) splash.play()
  }

  function begin() {
    if (ready) goToStep(0)
    else pendingStart = true
  }

  function flushPendingTheme() {
    themeDebounce.stop()
    if (queuedTheme !== "") {
      var id = queuedTheme
      queuedTheme = ""
      themeRequested(id)
    }
  }

  function goToStep(index) {
    if (!ready) return
    if (isTheme) flushPendingTheme()
    if (onSplash) aboutToList()
    confirmDiscard = false
    var next = Math.max(0, Math.min(steps.length, index))
    stepIndex = next
    pointerAwake = false
    optionScroll.reset()
    themeGrid.reset()
    focusZone = next >= steps.length ? "primary" : "control"
    if (Style.reduceMotion) {
      stepEnterAnim.stop()
      stepEnter = 1
    } else {
      stepEnterAnim.restart()
    }
    stepViewed(next >= steps.length ? "ready" : steps[next].id)
  }

  function goToStepById(stepId) {
    for (var i = 0; i < steps.length; i++) {
      if (steps[i].id === stepId) {
        goToStep(i)
        return
      }
    }
  }

  onReadyChanged: {
    if (!ready) return
    if (pendingStart && onSplash) goToStep(0)
    pendingStart = false
  }

  function requestDismiss() {
    if (onSplash || plan.changes.length === 0) {
      confirmDiscard = false
      flushPendingTheme()
      dismissed()
      return
    }
    if (confirmDiscard) {
      confirmDiscard = false
      flushPendingTheme()
      dismissed()
      return
    }
    confirmDiscard = true
  }

  function setStaged(stepId, value) {
    confirmDiscard = false
    var next = ({})
    for (var key in staged) next[key] = staged[key]
    next[stepId] = value
    staged = next
  }

  function setStagedSub(stepId, value) {
    confirmDiscard = false
    var next = ({})
    for (var key in stagedSub) next[key] = stagedSub[key]
    next[stepId] = value
    stagedSub = next
  }

  function pickChoice(option) {
    if (!ready || !usesGrid || !option) return
    setStaged(step.id, option.id)
    focusZone = "control"
  }

  function pickSubOption(sub) {
    if (!ready || !showSubOptions || !sub) return
    setStagedSub(step.id, sub.id)
    focusZone = "sub"
  }

  function moveSubOption(delta, wrap) {
    if (!showSubOptions || subOptions.length === 0) return
    confirmDiscard = false
    pointerAwake = false
    focusZone = "sub"
    if (!pickedSubOption) {
      pickSubOption(subOptions[wrap || delta < 0 ? 0 : subOptions.length - 1])
      return
    }
    var currentIndex = subOptions.indexOf(pickedSubOption)
    var nextIndex = wrap
      ? (currentIndex + delta + subOptions.length) % subOptions.length
      : Math.max(0, Math.min(subOptions.length - 1, currentIndex + delta))
    if (nextIndex !== currentIndex || !stagedSub[step.id]) setStagedSub(step.id, subOptions[nextIndex].id)
  }

  function keepCurrentChoice() {
    if (!ready || !isChoice) return
    var current = WelcomeModel.currentOption(step)
    setStagedSub(step.id, "")
    setStaged(step.id, current ? current.id : "")
    focusZone = "control"
  }

  function selectTheme(themeId, immediate) {
    if (!ready || !isTheme || !themeId) return
    confirmDiscard = false
    pickedTheme = themeId
    focusZone = "control"
    queuedTheme = themeId
    if (immediate) flushPendingTheme()
    else themeDebounce.restart()
  }

  function resetTheme() {
    if (!ready || !isTheme || initialTheme === "") return
    selectTheme(initialTheme, true)
  }

  function moveTheme(dx, dy) {
    if (!isTheme || themes.length === 0) return
    confirmDiscard = false
    pointerAwake = false
    focusZone = "control"
    var currentIndex = 0
    for (var i = 0; i < themes.length; i++) {
      if (themes[i].id === activeTheme) { currentIndex = i; break }
    }
    var nextIndex = currentIndex
    if (dx !== 0) {
      var rowStart = Math.floor(currentIndex / themeColumns) * themeColumns
      var rowEnd = Math.min(themes.length - 1, rowStart + themeColumns - 1)
      nextIndex = Math.max(rowStart, Math.min(rowEnd, currentIndex + dx))
    } else if (dy !== 0) {
      var target = currentIndex + dy * themeColumns
      if (target >= 0 && target < themes.length) nextIndex = target
      else if (dy > 0 && Math.floor(currentIndex / themeColumns) < Math.floor((themes.length - 1) / themeColumns)) nextIndex = themes.length - 1
    }
    if (nextIndex !== currentIndex) selectTheme(themes[nextIndex].id, false)
  }

  function setToggle(value) {
    if (!ready || !isToggle) return
    setStaged(step.id, !!value)
    focusZone = "control"
  }

  function flipToggle() {
    setToggle(!toggleEnabled)
  }

  function moveChoice(dx, dy) {
    if (!usesGrid || options.length === 0) return
    confirmDiscard = false
    pointerAwake = false
    focusZone = "control"
    var currentIndex = -1
    if (pickedOption) {
      for (var i = 0; i < options.length; i++) {
        if (options[i].id === pickedOption.id) { currentIndex = i; break }
      }
    }
    if (currentIndex < 0) {
      setStaged(step.id, options[0].id)
      return
    }
    var nextIndex = currentIndex
    if (dx !== 0) {
      var rowStart = Math.floor(currentIndex / columns) * columns
      var rowEnd = Math.min(options.length - 1, rowStart + columns - 1)
      nextIndex = Math.max(rowStart, Math.min(rowEnd, currentIndex + dx))
    } else if (dy !== 0) {
      var target = currentIndex + dy * columns
      if (target >= 0 && target < options.length) nextIndex = target
      else if (dy > 0 && Math.floor(currentIndex / columns) < Math.floor((options.length - 1) / columns)) nextIndex = options.length - 1
      else if (dy > 0 && showSubOptions) { focusZone = "sub"; return }
    }
    if (nextIndex !== currentIndex) setStaged(step.id, options[nextIndex].id)
  }

  function stepFocusOrder() {
    if (onSummary) {
      var order = ["primary"]
      if (finale.secondary) order.push("secondary")
      if (steps.length > 0) order.push("back")
      return order.concat(changeZones)
    }
    var zones = ["control"]
    if (showSubOptions) zones.push("sub")
    if (showTopAction) zones.push("keep")
    zones.push("continue")
    zones.push("skip")
    if (stepIndex > 0) zones.push("back")
    return zones
  }

  function cycleFocus(delta) {
    confirmDiscard = false
    pointerAwake = false
    var zones = stepFocusOrder()
    var idx = zones.indexOf(focusZone)
    if (idx < 0) idx = 0
    focusZone = zones[(idx + delta + zones.length) % zones.length]
  }

  // Arrow keys follow the visible buttons, independently of Tab order.
  function moveFooterFocus(delta) {
    var order = []
    if (onSummary) {
      if (steps.length > 0) order.push("back")
      if (finale.secondary) order.push("secondary")
      order.push("primary")
    } else {
      order.push("skip")
      if (stepIndex > 0) order.push("back")
      order.push("continue")
    }
    var idx = order.indexOf(focusZone)
    if (idx >= 0 && order[idx + delta]) focusZone = order[idx + delta]
  }

  function moveChangeFocus(delta) {
    // The footer sits one position below the last summary row.
    var index = focusedChangeIndex < 0 ? changeZones.length : focusedChangeIndex
    var next = index + delta
    if (next === changeZones.length) focusZone = "primary"
    else if (changeZones[next]) focusZone = changeZones[next]
  }

  function activateFocusedButton() {
    if (focusZone === "skip") requestDismiss()
    else if (focusZone === "back") goToStep(stepIndex - 1)
    else if (focusZone === "keep") {
      if (isTheme) resetTheme()
      else keepCurrentChoice()
    }
    else if (focusZone === "continue") goToStep(stepIndex + 1)
    else if (focusZone === "primary") confirmFinale(finale.primary)
    else if (focusZone === "secondary" && finale.secondary) confirmFinale(finale.secondary)
    else if (focusedChangeIndex >= 0) summaryPane.editStep(plan.changes[focusedChangeIndex].page)
  }

  function confirmFinale(action) {
    if (!ready || !action) return
    confirmDiscard = false
    flushPendingTheme()
    finished(action.argv || [])
  }

  // Tracks actual pointer motion in window coordinates so a card arriving
  // under a resting pointer never lights up until the user moves it.
  PointerMoveGate {
    id: wakeGate
    referenceItem: root.Window.contentItem
  }

  HoverHandler {
    onPointChanged: if (wakeGate.moved(root, point.position)) root.pointerAwake = true
  }

  // ------------------------------------------------------------- keyboard

  function handleKey(event) {
    var key = Util.readingKey(event, true)
    var isReturn = event.key === Qt.Key_Return || event.key === Qt.Key_Enter
    var isSpace = event.key === Qt.Key_Space
    var isTab = event.key === Qt.Key_Tab
    var isBacktab = event.key === Qt.Key_Backtab || (isTab && (event.modifiers & Qt.ShiftModifier))
    var isBack = event.key === Qt.Key_Backspace || event.key === Qt.Key_PageUp
    var isPageNext = event.key === Qt.Key_PageDown
    var left = key === Qt.Key_Left
    var right = key === Qt.Key_Right
    var up = event.key === Qt.Key_Up || event.text === "k"
    var down = event.key === Qt.Key_Down || event.text === "j"

    if (event.key === Qt.Key_Escape) {
      if (!event.isAutoRepeat) requestDismiss()
      return true
    }
    if (event.isAutoRepeat && (isReturn || isSpace || isTab || isBacktab || isBack || isPageNext)) return true

    // Any other key clears the Escape discard prompt unless confirming Skip.
    if (confirmDiscard && !(focusZone === "skip" && (isReturn || isSpace))) confirmDiscard = false

    if (onSplash) {
      if (isReturn || isSpace) splash.activate()
      else if (isTab || isBacktab) splash.cursor = (splash.cursor + 1) % 2
      else if (right && splash.cursor === 0) splash.cursor = 1
      else if (left && splash.cursor === 1) splash.cursor = 0
      else return false
      return true
    }

    if (!ready) return true

    if (isTab || isBacktab) {
      cycleFocus(isBacktab ? -1 : 1)
      return true
    }
    if (isBack) {
      if (stepIndex > 0) goToStep(stepIndex - 1)
      return true
    }
    if (isPageNext && !onSummary) {
      goToStep(stepIndex + 1)
      return true
    }

    if (focusZone === "sub") {
      if (isReturn) { goToStep(stepIndex + 1); return true }
      if (isSpace) { moveSubOption(1, true); return true }
      if (left) { moveSubOption(-1, false); return true }
      if (right) { moveSubOption(1, false); return true }
      if (up) { focusZone = "control"; return true }
      return false
    }

    if (focusZone !== "control") {
      if (isReturn || isSpace) {
        activateFocusedButton()
        return true
      }
      if (left || right || up || down) {
        pointerAwake = false
        if (left || right) moveFooterFocus(left ? -1 : 1)
        else if (onSummary) moveChangeFocus(up ? -1 : 1)
        else if (up || focusZone === "keep") focusZone = "control"
        return true
      }
      return false
    }

    // Focus is on the step's primary control.
    if (isReturn) {
      goToStep(stepIndex + 1)
      return true
    }
    if (isToggle) {
      if (isSpace) { flipToggle(); return true }
      if (left) { pointerAwake = false; setToggle(false); return true }
      if (right) { pointerAwake = false; setToggle(true); return true }
      return false
    }
    if (isTheme) {
      if (isSpace) return true
      if (left) { moveTheme(-1, 0); return true }
      if (right) { moveTheme(1, 0); return true }
      if (up) { moveTheme(0, -1); return true }
      if (down) { moveTheme(0, 1); return true }
      return false
    }
    if (usesGrid) {
      if (isSpace) return true
      if (left) { moveChoice(-1, 0); return true }
      if (right) { moveChoice(1, 0); return true }
      if (up) { moveChoice(0, -1); return true }
      if (down) { moveChoice(0, 1); return true }
    }
    return false
  }

  // Swallow clicks inside the card so they do not bubble to the scrim.
  MouseArea { anchors.fill: parent; onClicked: {} }

  Item {
    id: content
    anchors.fill: parent
    anchors.topMargin: root.contentTopInset
    anchors.rightMargin: root.contentRightInset
    anchors.bottomMargin: root.contentBottomInset
    anchors.leftMargin: root.contentLeftInset

    Splash {
      id: splash
      anchors.fill: parent
      visible: root.onSplash
      foreground: root.foreground
      accent: root.accent
      surface: root.color
      onStarted: root.begin()
      onSkipped: root.requestDismiss()
    }

    // ----------------------------------------------------------- top bar

    Item {
      id: topBar
      visible: !root.onSplash
      anchors.top: parent.top
      anchors.left: parent.left
      anchors.right: parent.right
      height: Style.space(24)

      BrandMark {
        width: Style.space(22)
        height: width
        foreground: root.foreground
        accent: root.accent
        surface: root.color
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
      }

      // Clickable step pills: elongated for the active screen, accent-tinted
      // for steps with a staged change, softly lit once visited.
      Row {
        id: progressPills
        anchors.centerIn: parent
        spacing: Style.space(2)

        Repeater {
          model: root.steps.length + 1

          Item {
            id: pillSlot
            required property int index
            readonly property bool isCurrent: root.onSummary ? index === root.steps.length : index === root.stepIndex
            readonly property bool visited: root.onSummary ? index < root.steps.length : index < root.stepIndex
            readonly property var stepObj: index < root.steps.length ? root.steps[index] : null
            readonly property bool changed: !!stepObj && root.plan.changes.some(function(change) { return change.page === stepObj.id })
            readonly property bool hovered: root.pointerAwake && pillMouse.containsMouse

            width: pill.width + Style.space(6)
            height: topBar.height

            Accessible.role: Accessible.Button
            Accessible.name: stepObj ? stepObj.title : Commons.I18n.t("welcome.readyPill")
            Accessible.onPressAction: root.goToStep(index)

            Rectangle {
              id: pill
              anchors.centerIn: parent
              width: pillSlot.isCurrent ? Style.space(22) : Style.space(7)
              height: Style.space(7)
              radius: Style.cornerRadius > 0 ? height / 2 : 0
              color: pillSlot.isCurrent ? root.foreground
                : pillSlot.changed ? root.accent
                : pillSlot.hovered ? Util.alpha(root.foreground, 0.72)
                : pillSlot.visited ? Util.alpha(root.foreground, 0.42)
                : Util.alpha(root.foreground, 0.2)

              Behavior on width {
                NumberAnimation {
                  duration: Style.duration(220)
                  easing.type: Easing.Bezier
                  easing.bezierCurve: Style.easeOut
                }
              }
              Behavior on color { ColorAnimation { duration: Style.duration(160) } }
            }

            MouseArea {
              id: pillMouse
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: root.goToStep(pillSlot.index)
            }
          }
        }
      }
    }

    // ----------------------------------------------------------- tour step

    Item {
      id: pane
      visible: !root.onSplash && !root.onSummary && !!root.step
      enabled: root.ready
      opacity: root.ready ? root.stepEnter : 0
      transform: Translate { y: (1 - root.stepEnter) * Style.space(6) }
      anchors.top: topBar.bottom
      anchors.topMargin: Style.space(18)
      anchors.bottom: footer.top
      anchors.bottomMargin: Style.space(18)
      anchors.left: parent.left
      anchors.right: parent.right

      readonly property real subBarHeight: Style.space(40)
      readonly property real subSlot: root.hasStepSubOptions ? (Style.space(10) + subBarHeight) : 0
      readonly property real controlsHeight: root.isToggle ? toggleCard.implicitHeight
        : root.usesGrid ? (choiceGrid.height + subSlot)
        : 0
      readonly property real reserved: words.height + Style.space(14) + Style.space(16) + controlsHeight

      // Step title and description sit at the top so every tour screen and
      // Ready share the same top-down hierarchy: what -> preview -> choice.
      Column {
        id: words
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: Style.space(4)

        Item {
          width: parent.width
          height: Math.max(stepTitle.implicitHeight, topActionLink.implicitHeight)

          Text {
            id: stepTitle
            textFormat: Text.PlainText
            text: root.step ? root.step.title : ""
            color: root.foreground
            font.family: root.fontFamily
            font.pixelSize: Style.font.heading
            font.bold: true
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.WordWrap
            anchors.left: parent.left
            anchors.right: topActionLink.visible ? topActionLink.left : parent.right
            anchors.rightMargin: topActionLink.visible ? Style.space(12) : 0
            anchors.verticalCenter: parent.verticalCenter
          }

          // Anchored on the heading baseline so showing or hiding it never
          // shifts the scene height or grids below.
          WelcomeButton {
            id: topActionLink
            visible: root.showTopAction
            text: root.showResetTheme
              ? Commons.I18n.t("welcome.themeReset").arg(root.initialThemeName)
              : Commons.I18n.t("welcome.keepCurrent")
            quiet: true
            hasCursor: root.focusZone === "keep"
            foreground: root.foreground
            accent: root.accent
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.showResetTheme ? root.resetTheme() : root.keepCurrentChoice()
          }
        }

        Text {
          textFormat: Text.PlainText
          visible: text !== ""
          text: root.step ? root.step.description : ""
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          lineHeight: 1.35
          horizontalAlignment: Text.AlignLeft
          wrapMode: Text.WordWrap
          width: parent.width
        }
      }

      // Hero illustration (omitted on Theme where the swatch grid is the hero).
      Loader {
        id: scene
        visible: !root.isTheme && !!root.step
        anchors.top: words.bottom
        anchors.topMargin: Style.space(14)
        anchors.left: parent.left
        anchors.right: parent.right
        height: visible ? Util.clamp(pane.height - pane.reserved, Style.space(120), Style.space(290)) : 0
        sourceComponent: !root.step || root.isTheme ? null
          : root.step.scene === "keys" ? keysScene
          : root.step.scene === "layout" ? layoutScene
          : root.step.scene === "dictation" ? dictationScene
          : tailscaleScene
      }

      Component {
        id: keysScene
        KeysScene {
          foreground: root.foreground
          accent: root.accent
          shot: root.pickedOption ? (root.pickedOption.shot || "menu") : "menu"
          keys: root.pickedOption && root.pickedOption.keys ? root.pickedOption.keys : ["Super", "Space"]
        }
      }
      Component {
        id: layoutScene
        LayoutScene {
          foreground: root.foreground
          accent: root.accent
          mode: root.pickedOption && root.pickedOption.args && root.pickedOption.args.length > 1 ? root.pickedOption.args[1] : ""
        }
      }
      Component {
        id: dictationScene
        DictationScene {
          foreground: root.foreground
          accent: root.accent
          place: root.pickedSubOption ? root.pickedSubOption.place : (root.pickedOption ? root.pickedOption.place : "")
          listening: !!root.pickedOption && (!root.showSubOptions || !!root.pickedSubOption)
        }
      }
      Component {
        id: tailscaleScene
        TailscaleScene {
          foreground: root.foreground
          accent: root.accent
          connected: root.toggleEnabled
        }
      }

      // Live Theme swatch grid (6 columns, 4 rows of 24 fit without scrolling;
      // user themes beyond 24 scroll smoothly with edge fades).
      ThemeGrid {
        id: themeGrid
        visible: root.isTheme
        anchors.top: words.bottom
        anchors.topMargin: Style.space(16)
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        themes: root.themes
        columns: root.themeColumns
        activeTheme: root.activeTheme
        applying: root.applyingTheme
        pointerAwake: root.pointerAwake
        pointing: root.pointing
        foreground: root.foreground
        accent: root.accent
        fadeColor: root.color
        fontFamily: root.fontFamily
        onPicked: function(themeId, immediate) {
          root.pointing = true
          root.selectTheme(themeId, immediate)
          root.pointing = false
        }
      }

      // Cards grid (Keys 2x2 info cards, Workspace Layout, Dictation)
      WelcomeScroll {
        id: optionScroll
        visible: root.usesGrid
        anchors.top: scene.bottom
        anchors.topMargin: Style.space(16)
        anchors.left: parent.left
        anchors.right: parent.right
        height: Math.min(choiceGrid.height, Math.max(Style.space(60), pane.height - y - pane.subSlot))
        bodyHeight: choiceGrid.height
        pointing: root.pointing
        fadeColor: root.color

        Grid {
          id: choiceGrid
          width: optionScroll.innerWidth
          columns: root.columns
          spacing: Style.space(10)

          Repeater {
            model: root.options

            WelcomeOption {
              id: choiceCard

              required property int index
              required property var modelData
              readonly property bool selected: !!root.pickedOption && root.pickedOption.id === modelData.id

              width: (choiceGrid.width - (choiceGrid.columns - 1) * choiceGrid.spacing) / choiceGrid.columns
              label: modelData.label
              detail: modelData.detail || ""
              icon: selected && root.pickedSubOption && root.pickedSubOption.icon ? root.pickedSubOption.icon : (modelData.icon || "")
              iconFont: selected && root.pickedSubOption && root.pickedSubOption.icon ? "" : (modelData.iconFont || "")
              pictogram: modelData.pictogram || ""
              keys: modelData.keys || []
              info: root.isInfo
              compact: root.compactChoices
              lights: root.pointerAwake
              chosen: selected
              focused: root.focusZone === "control"
              focusedAnchor: !root.pickedOption && index === 0 && root.focusZone === "control"
              standard: !!modelData.standard
              current: !!modelData.current
              foreground: root.foreground
              accent: root.accent
              onClicked: {
                root.pointing = true
                root.pickChoice(modelData)
                root.pointing = false
              }
              onChosenChanged: {
                if (chosen) {
                  optionScroll.kept = choiceCard
                  optionScroll.follow()
                } else if (optionScroll.kept === choiceCard) {
                  optionScroll.kept = null
                }
              }
              onYChanged: if (chosen) optionScroll.follow()
            }
          }
        }
      }

      // Segmented sub-option bar (Superwhisper Cloud vs On-device). Its vertical
      // slot is reserved across every choice on the step so switching causes zero jump.
      Item {
        id: subBar
        property var cachedSubOptions: []
        readonly property var shownSubOptions: root.subOptions.length > 0 ? root.subOptions : cachedSubOptions

        Connections {
          target: root
          function onSubOptionsChanged() {
            if (root.subOptions.length > 0) subBar.cachedSubOptions = root.subOptions
          }
          function onStepChanged() {
            subBar.cachedSubOptions = root.subOptions
          }
        }

        visible: root.hasStepSubOptions
        enabled: root.showSubOptions
        opacity: root.showSubOptions ? 1 : 0
        anchors.top: optionScroll.bottom
        anchors.topMargin: Style.space(6)
        anchors.left: parent.left
        anchors.right: parent.right
        height: pane.subBarHeight

        transform: Translate {
          y: root.showSubOptions ? 0 : Style.space(4)
          Behavior on y {
            NumberAnimation {
              duration: Style.duration(150)
              easing.type: Easing.Bezier
              easing.bezierCurve: Style.easeOut
            }
          }
        }

        Behavior on opacity {
          NumberAnimation {
            duration: Style.duration(150)
            easing.type: Easing.Bezier
            easing.bezierCurve: Style.easeOut
          }
        }

        Text {
          id: subLabel
          textFormat: Text.PlainText
          text: Commons.I18n.t("welcome.dictationModeLabel")
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
        }

        Row {
          id: subRow
          anchors.left: subLabel.right
          anchors.leftMargin: Style.space(14)
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          height: parent.height
          spacing: Style.space(8)

          Repeater {
            model: subBar.shownSubOptions

            BorderSurface {
              id: subPill
              required property var modelData
              required property int index
              readonly property bool picked: !!root.pickedSubOption && root.pickedSubOption.id === modelData.id
              readonly property bool hasCursor: root.focusZone === "sub" && (picked || (!root.pickedSubOption && index === 0))
              readonly property bool hovered: root.pointerAwake && segHover.hovered

              width: (subRow.width - Math.max(0, subBar.shownSubOptions.length - 1) * subRow.spacing) / Math.max(1, subBar.shownSubOptions.length)
              height: subRow.height
              radius: Style.cornerRadius
              color: picked ? Style.selectedFillFor(root.foreground, root.accent)
                : hovered ? Style.hoverFillFor(root.foreground, root.accent)
                : Style.normalFillFor(root.foreground, root.accent)
              borderSpec: Border.flat(
                hasCursor ? root.accent : picked ? Util.alpha(root.accent, 0.72)
                  : hovered ? Util.alpha(root.foreground, 0.34)
                  : Util.alpha(root.foreground, 0.16),
                hasCursor ? Math.max(1.5, Style.space(1.5)) : Style.spacing.hairline
              )

              Behavior on color { ColorAnimation { duration: Style.duration(130) } }

              Accessible.role: Accessible.RadioButton
              Accessible.name: modelData.label + (modelData.detail ? " " + modelData.detail : "")
              Accessible.checked: picked
              Accessible.focused: hasCursor
              Accessible.onPressAction: root.pickSubOption(modelData)

              HoverHandler {
                id: segHover
                cursorShape: Qt.PointingHandCursor
              }

              TapHandler {
                onTapped: root.pickSubOption(modelData)
              }

              Row {
                id: subContent
                readonly property real maxWidth: Math.max(0, subPill.width - Style.space(12))
                readonly property real fixedWidth: (subIcon.visible ? subIcon.implicitWidth + spacing : 0)
                  + subTitle.implicitWidth
                  + (subCheck.visible ? subCheck.implicitWidth + spacing : 0)
                  + (modelData.detail ? spacing : 0)
                anchors.centerIn: parent
                spacing: Style.space(6)

                Text {
                  id: subIcon
                  textFormat: Text.PlainText
                  text: modelData.icon || ""
                  visible: text !== ""
                  color: subPill.picked ? root.accent : Util.alpha(root.foreground, 0.62)
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.icon
                  anchors.verticalCenter: parent.verticalCenter
                  Behavior on color { ColorAnimation { duration: Style.duration(130) } }
                }

                Text {
                  id: subTitle
                  textFormat: Text.PlainText
                  text: modelData.label
                  color: subPill.picked ? root.foreground : Util.alpha(root.foreground, 0.84)
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodySmall
                  font.bold: subPill.picked
                  anchors.verticalCenter: parent.verticalCenter
                  Behavior on color { ColorAnimation { duration: Style.duration(130) } }
                }

                Text {
                  id: subDetail
                  textFormat: Text.PlainText
                  visible: !!modelData.detail && maxDetailWidth > Style.space(24)
                  readonly property real maxDetailWidth: Math.max(0, subContent.maxWidth - subContent.fixedWidth)
                  text: "\u{b7} " + (modelData.detail || "")
                  color: root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodySmall
                  elide: Text.ElideRight
                  width: Math.min(implicitWidth, maxDetailWidth)
                  anchors.verticalCenter: parent.verticalCenter
                  Behavior on color { ColorAnimation { duration: Style.duration(130) } }
                }

                Text {
                  id: subCheck
                  textFormat: Text.PlainText
                  visible: subPill.picked
                  text: "\u{f00c}"
                  color: root.accent
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.caption
                  anchors.verticalCenter: parent.verticalCenter
                }
              }
            }
          }
        }
      }

      // Single opt-in feature toggle card (Tailscale)
      WelcomeToggleCard {
        id: toggleCard
        visible: root.isToggle
        anchors.top: scene.bottom
        anchors.topMargin: Style.space(16)
        anchors.left: parent.left
        anchors.right: parent.right
        label: root.isToggle ? root.step.option.label : ""
        detail: root.isToggle ? root.step.option.detail : ""
        icon: root.isToggle ? root.step.option.icon : ""
        iconFont: root.isToggle ? root.step.option.iconFont : ""
        checked: root.toggleEnabled
        focused: root.focusZone === "control"
        lights: root.pointerAwake
        foreground: root.foreground
        accent: root.accent
        onToggled: root.flipToggle()
      }
    }

    // ----------------------------------------------------------- Ready screen

    ReadyPane {
      id: summaryPane
      visible: root.onSummary
      opacity: root.stepEnter
      transform: Translate { y: (1 - root.stepEnter) * Style.space(6) }
      anchors.top: topBar.bottom
      anchors.topMargin: Style.space(18)
      anchors.bottom: footer.top
      anchors.bottomMargin: Style.space(18)
      anchors.left: parent.left
      anchors.right: parent.right
      plan: root.plan
      focusedChangeIndex: root.focusedChangeIndex
      finale: root.finale
      agentsAvailable: root.agentsAvailable
      pointerAwake: root.pointerAwake
      foreground: root.foreground
      accent: root.accent
      dim: root.dim
      surface: root.color
      fontFamily: root.fontFamily
      onEditStep: function(stepId) { root.goToStepById(stepId) }
    }

    // ----------------------------------------------------------- footer

    Item {
      id: footer
      visible: !root.onSplash
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      height: Style.space(34)

      // Tour steps show Skip / Discard on left; Ready puts Back on left so
      // Ready has no third exit beside secondary + primary on the right.
      WelcomeButton {
        id: leave
        visible: !root.onSummary
        text: root.confirmDiscard ? Commons.I18n.t("welcome.discardClose") : Commons.I18n.t("welcome.skipTour")
        quiet: true
        hasCursor: root.focusZone === "skip"
        foreground: root.confirmDiscard ? root.accent : root.foreground
        accent: root.accent
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        onClicked: root.requestDismiss()
      }

      WelcomeButton {
        id: readyBack
        visible: root.onSummary && root.steps.length > 0
        text: Commons.I18n.t("welcome.back")
        hasCursor: root.focusZone === "back"
        foreground: root.foreground
        accent: root.accent
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        onClicked: root.goToStep(root.stepIndex - 1)
      }

      TextMetrics {
        id: hintMetrics
        font: hint.font
        text: hint.text
      }

      Text {
        id: hint
        readonly property real leftWidth: root.onSummary ? (readyBack.visible ? readyBack.width : 0) : leave.width
        readonly property real symmetricRoom: Math.max(0, footer.width - 2 * (Math.max(leftWidth, buttons.width) + Style.space(12)))
        readonly property real gapRoom: Math.max(0, footer.width - leftWidth - buttons.width - Style.space(24))
        readonly property bool centered: !root.onSummary && symmetricRoom >= Math.ceil(hintMetrics.advanceWidth)
        readonly property real room: centered ? symmetricRoom : gapRoom

        textFormat: Text.PlainText
        text: root.confirmDiscard ? Commons.I18n.t("welcome.discardHint")
          : root.onSummary ? ""
          : root.isInfo ? Commons.I18n.t("welcome.keysHint")
          : root.isTheme ? Commons.I18n.t("welcome.themeHint")
          : root.isToggle ? Commons.I18n.t("welcome.toggleHint")
          : root.showSubOptions ? Commons.I18n.t("welcome.dictationHint")
          : Commons.I18n.t("welcome.tourHint")
        color: root.confirmDiscard ? root.accent : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.bodySmall
        elide: Text.ElideRight
        width: Math.min(Math.ceil(hintMetrics.advanceWidth), room)
        visible: text !== "" && room > Style.space(80)
        x: centered ? Math.round((footer.width - width) / 2)
          : Math.round(leftWidth + Style.space(12) + Math.max(0, (gapRoom - width) / 2))
        anchors.verticalCenter: parent.verticalCenter
      }

      Row {
        id: buttons
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(10)

        WelcomeButton {
          visible: !root.onSummary && root.stepIndex > 0
          text: Commons.I18n.t("welcome.back")
          hasCursor: root.focusZone === "back"
          foreground: root.foreground
          accent: root.accent
          onClicked: root.goToStep(root.stepIndex - 1)
        }

        WelcomeButton {
          visible: root.onSummary && !!root.finale.secondary
          text: root.finale.secondary ? root.finale.secondary.label : ""
          hasCursor: root.focusZone === "secondary"
          foreground: root.foreground
          accent: root.accent
          onClicked: root.confirmFinale(root.finale.secondary)
        }

        WelcomeButton {
          text: root.onSummary ? root.finale.primary.label : Commons.I18n.t("welcome.continue")
          primary: true
          hasCursor: root.onSummary ? root.focusZone === "primary" : root.focusZone === "continue"
          foreground: root.foreground
          accent: root.accent
          onClicked: root.onSummary ? root.confirmFinale(root.finale.primary) : root.goToStep(root.stepIndex + 1)
        }
      }
    }
  }
}
