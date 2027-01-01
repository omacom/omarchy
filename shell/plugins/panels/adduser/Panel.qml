import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "AddUserModel.js" as Model

// Full-screen setup for adding a person to this computer: a concentric vault /
// tumbler instrument on a dark scrim with five fixed-height rows underneath.
// Summoned by `omarchy-user-add` when no terminal is attached, or previewed
// via `omarchy-shell omarchy.adduser demo [scenario]`.
//
// Registered with `authentication` capability so it lives in AuthServiceStore
// outside the host object tree; passwords never enter argv, env, IPC, or logs,
// and QML clears every password field immediately upon writing it to the
// broker's stdin pipe.
Item {
  id: root

  property var shell: null
  property var manifest: null

  // idle | gate | auth | name | role | pw | confirm | working | done | failed | blocked
  property string step: "idle"
  property bool opened: false
  property bool demo: false
  property string demoScenario: ""
  property bool encrypted: true
  property int peopleCount: 1
  property bool authed: false
  property string username: ""
  property bool admin: false
  property int authLength: 0
  property var pinDepths: []
  property int passwordLength: 0
  property int confirmLength: 0
  property bool matched: false
  property bool refused: false
  property bool busy: false
  property bool dismissing: false
  property bool completed: false
  property string errorText: ""
  property string workStep: ""
  property real progress: 0
  property string failCode: ""
  property real veil: 1

  readonly property color onScrim: "#ffffff"
  readonly property color onScrimDim: Qt.rgba(1, 1, 1, 0.62)
  readonly property color onScrimMuted: Qt.rgba(1, 1, 1, 0.42)
  readonly property color onScrimUrgent: "#ff6b6b"
  readonly property bool isWorking: step === "working"
  readonly property bool canDismiss: !busy && !isWorking

  Behavior on progress {
    enabled: window.visible
    NumberAnimation { duration: Style.duration(540); easing.type: Easing.OutCubic }
  }

  NumberAnimation {
    id: fadeOut
    target: root
    property: "veil"
    to: 0
    duration: Style.duration(240)
    easing.type: Easing.OutCubic
    onFinished: root.finishClose()
  }

  Timer {
    id: refuseClearTimer
    interval: 700
    onTriggered: root.refused = false
  }

  // Auto-play driver for `omarchy-shell omarchy.adduser demo auto`.
  property var autoQueue: []
  Timer {
    id: autoTimer
    interval: 120
    onTriggered: root.stepAuto()
  }

  function startAuto(scenario) {
    autoTimer.stop()
    autoQueue = []
    if (scenario !== "auto") return
    autoQueue = [
      { ms: 900, type: "text", value: "correcthorse" },
      { ms: 320, type: "submit" },
      { ms: 750, type: "text", value: "ada" },
      { ms: 550, type: "submit" },
      { ms: 800, type: "role", value: true },
      { ms: 700, type: "role", value: false },
      { ms: 700, type: "role", value: true },
      { ms: 550, type: "submit" },
      { ms: 500, type: "text", value: "battery-staple" },
      { ms: 550, type: "submit" },
      { ms: 500, type: "text", value: "battery-staple" },
      { ms: 300, type: "submit" }
    ]
    autoTimer.interval = 900
    autoTimer.restart()
  }

  function stepAuto() {
    if (!root.opened || autoQueue.length === 0) return
    if (root.busy) {
      autoTimer.interval = 80
      autoTimer.restart()
      return
    }
    var item = autoQueue[0]
    if (item.type === "text" && item.value.length > 0) {
      var ch = item.value.charAt(0)
      item.value = item.value.slice(1)
      if (item.value.length === 0) autoQueue.shift()
      inputField.text = inputField.text + ch
      handleTextEdited(inputField.text)
      autoTimer.interval = 65 + Math.floor(Math.random() * 65)
      autoTimer.restart()
      return
    }
    autoQueue.shift()
    if (item.type === "submit") submit()
    else if (item.type === "role") selectRole(item.value)
    if (autoQueue.length > 0) {
      autoTimer.interval = autoQueue[0].ms || 400
      autoTimer.restart()
    }
  }

  function cancelAuto() {
    autoTimer.stop()
    autoQueue = []
  }

  function openFlow(demoMode, scenario) {
    if (opened || proc.running) return false
    fadeOut.stop()
    refuseClearTimer.stop()
    cancelAuto()

    demo = !!demoMode
    demoScenario = scenario || ""
    encrypted = true
    peopleCount = 1
    authed = false
    username = ""
    admin = false
    authLength = 0
    pinDepths = []
    passwordLength = 0
    confirmLength = 0
    matched = false
    refused = false
    busy = false
    dismissing = false
    completed = false
    errorText = ""
    workStep = ""
    progress = 0
    failCode = ""
    veil = 1
    step = "idle"
    opened = true

    if (demo) {
      var brokerScenario = demoScenario === "auto" ? "encrypted" : demoScenario
      proc.command = ["omarchy-user-add", "panel", "--demo", brokerScenario]
    } else {
      proc.command = ["omarchy-user-add", "panel"]
    }
    proc.running = true
    return true
  }

  function dismiss() {
    if (!opened || !canDismiss || fadeOut.running) return
    dismissing = true
    cancelAuto()
    if (proc.running) {
      proc.write("\n")
      proc.running = false
    }
    if (Style.duration(1) > 0) {
      fadeOut.duration = Style.duration(120)
      fadeOut.restart()
    } else {
      finishClose()
    }
  }

  function finishClose() {
    var shouldOpenPeople = root.completed && !root.demo
    fadeOut.stop()
    refuseClearTimer.stop()
    cancelAuto()
    if (proc.running) proc.running = false
    vault.settle()
    inputField.text = ""
    opened = false
    step = "idle"
    busy = false
    dismissing = false
    completed = false
    veil = 1
    if (shouldOpenPeople) {
      // Open the People bar panel right after a new person is added.
      Util.execArgv(["omarchy-shell", "-q", "omarchy.people", "open"])
    }
  }

  function triggerRefuse(msg) {
    errorText = msg
    refused = true
    refuseClearTimer.restart()
  }

  function enterStep(nextStep) {
    step = nextStep
    errorText = ""
    vault.advanceToStep(nextStep)
    if (nextStep === "name") {
      inputField.text = username
    } else {
      inputField.text = ""
    }
    if (nextStep === "auth") authLength = 0
    else if (nextStep === "pw") { passwordLength = 0; pinDepths = []; confirmLength = 0 }
    else if (nextStep === "confirm") confirmLength = 0

    Qt.callLater(function() {
      if (!root.opened) return
      if (nextStep === "auth" || nextStep === "name" || nextStep === "pw" || nextStep === "confirm") {
        inputField.forceActiveFocus()
      } else {
        keyScope.forceActiveFocus()
      }
    })
  }

  function selectRole(isAdmin) {
    if (step !== "role" || busy || admin === isAdmin) return
    admin = isAdmin
    vault.bumpRoleRing(isAdmin)
  }

  function handleTextEdited(rawText) {
    errorText = ""
    if (step === "name") {
      var clean = Model.sanitizeUsername(rawText)
      if (clean !== rawText) inputField.text = clean
      username = clean
      vault.nudge()
    } else if (step === "auth") {
      authLength = rawText.length
      vault.nudge()
    } else if (step === "pw") {
      var nextLen = rawText.length
      var arr = pinDepths.slice()
      var hit = -1
      while (arr.length < nextLen) {
        arr.push(1 + Math.floor(Math.random() * 5))
        hit = (arr.length - 1) % 8
      }
      if (arr.length > nextLen) arr = arr.slice(0, nextLen)
      pinDepths = arr
      passwordLength = nextLen
      confirmLength = 0
      vault.nudge()
      if (hit >= 0) vault.pulsePin(hit)
    } else if (step === "confirm") {
      confirmLength = rawText.length
      vault.nudge()
    }
  }

  function submit() {
    if (!opened || busy) return
    var value = inputField.text.replace(/[\r\n]/g, "")
    switch (step) {
    case "gate":
      busy = true
      proc.write("confirm-disklock\n")
      vault.playUnseal(function() {
        root.busy = false
        if (root.opened && root.step === "gate") root.enterStep("auth")
      })
      break
    case "auth":
      if (value === "") return
      inputField.text = ""
      authLength = 0
      busy = true
      proc.write(value + "\n")
      break
    case "name":
      if (value === "") return
      busy = true
      proc.write("name " + value + "\n")
      break
    case "role":
      enterStep("pw")
      break
    case "pw":
      if (value === "") return
      if (value.length < 6) {
        inputField.text = ""
        passwordLength = 0
        pinDepths = []
        triggerRefuse(Commons.I18n.t("adduser.passwordShort"))
        return
      }
      inputField.text = ""
      busy = true
      proc.write("password " + value + "\n")
      break
    case "confirm":
      if (value === "") return
      inputField.text = ""
      busy = true
      proc.write("confirm " + value + "\n")
      break
    case "blocked":
    case "failed":
    case "done":
      dismiss()
      break
    }
  }

  function stepBack() {
    if (!opened || busy) return
    if (step === "role") enterStep("name")
    else if (step === "pw") enterStep("role")
    else if (step === "confirm") enterStep("pw")
  }

  function handleEvent(line) {
    var ev = Model.parseEvent(line)
    if (!ev || !opened) return

    switch (ev.kind) {
    case "unfinished":
      vault.reset(false)
      step = "blocked"
      Qt.callLater(function() { if (root.opened) { vault.transmitIn(); keyScope.forceActiveFocus() } })
      break
    case "disklock":
      peopleCount = Math.max(1, ev.value)
      vault.reset(true)
      step = "gate"
      Qt.callLater(function() { if (root.opened) { vault.transmitIn(); keyScope.forceActiveFocus() } })
      break
    case "ask":
      peopleCount = Math.max(1, ev.value)
      if (step === "idle") {
        vault.reset(false)
        enterStep("auth")
        Qt.callLater(function() {
          if (root.opened) {
            vault.transmitIn()
            if (root.demo && root.demoScenario === "auto") root.startAuto("auto")
          }
        })
      }
      break
    case "wrong":
      busy = false
      triggerRefuse(Commons.I18n.t("adduser.wrong"))
      inputField.forceActiveFocus()
      break
    case "hello":
      encrypted = ev.value === "encrypted"
      authed = true
      vault.playAuthSweep(function() {
        if (!root.opened || root.step !== "auth") return
        root.busy = false
        root.enterStep("name")
      })
      break
    case "name":
      busy = false
      if (ev.value === "ok") {
        enterStep("role")
      } else if (ev.value === "taken") {
        triggerRefuse(Commons.I18n.t("adduser.nameTaken").arg(username))
        inputField.selectAll()
        inputField.forceActiveFocus()
      } else if (ev.value === "home") {
        triggerRefuse(Commons.I18n.t("adduser.nameHome").arg(username))
        inputField.selectAll()
        inputField.forceActiveFocus()
      } else {
        triggerRefuse(Commons.I18n.t("adduser.nameInvalid"))
        inputField.forceActiveFocus()
      }
      break
    case "password":
      busy = false
      if (ev.value === "ok") {
        enterStep("confirm")
      } else {
        passwordLength = 0
        pinDepths = []
        if (ev.value === "short") triggerRefuse(Commons.I18n.t("adduser.passwordShort"))
        else if (ev.value === "opens-disk") triggerRefuse(Commons.I18n.t("adduser.passwordOpensDisk"))
        else triggerRefuse(Commons.I18n.t("adduser.passwordUsed"))
        inputField.forceActiveFocus()
      }
      break
    case "confirm":
      if (ev.value === "ok") {
        matched = true
        vault.playConverge(function() {
          if (!root.opened || root.step !== "confirm") return
          root.step = "working"
          root.workStep = "account"
          root.progress = 0.08
          root.busy = false
          vault.startWorking()
          proc.write("commit " + (root.admin ? "admin" : "standard") + "\n")
        })
      } else {
        busy = false
        confirmLength = 0
        vault.playMismatchReset()
        enterStep("pw")
        triggerRefuse(Commons.I18n.t("adduser.mismatch"))
      }
      break
    case "step":
      workStep = ev.value
      progress = Model.stepProgress(ev.value, encrypted)
      break
    case "done":
      completed = true
      progress = 1.0
      vault.playDone(function() {
        if (root.opened) root.step = "done"
      })
      step = "done"
      break
    case "fail":
      busy = false
      errorText = ""
      refused = false
      refuseClearTimer.stop()
      vault.stopWorking()
      failCode = ev.value
      step = "failed"
      Qt.callLater(function() { if (root.opened) keyScope.forceActiveFocus() })
      break
    }
  }

  readonly property string titleText: {
    var n = username || Commons.I18n.t("adduser.them")
    switch (step) {
    case "blocked": return Commons.I18n.t("adduser.unfinishedTitle")
    case "gate": return Commons.I18n.t("adduser.diskLockTitle")
    case "auth": return Commons.I18n.t("adduser.yoursTitle")
    case "name": return Commons.I18n.t("adduser.nameTitle")
    case "role": return Commons.I18n.t("adduser.roleTitle").arg(n)
    case "pw": return Commons.I18n.t("adduser.passwordTitle").arg(n)
    case "confirm": return Commons.I18n.t("adduser.againTitle")
    case "working": return Commons.I18n.t("adduser.workingTitle").arg(n)
    case "done": return Commons.I18n.t("adduser.doneTitle").arg(n)
    case "failed": return Commons.I18n.t("adduser.failTitle").arg(n)
    }
    return " "
  }

  readonly property string noteText: {
    if (errorText !== "") return errorText
    switch (step) {
    case "blocked": return Commons.I18n.t("adduser.unfinishedBody")
    case "gate": return Commons.I18n.t("adduser.diskLockBody")
    case "auth": return Commons.I18n.t("adduser.yoursBody")
    case "name": return Commons.I18n.t("adduser.nameBody")
    case "role": return admin ? Commons.I18n.t("adduser.roleAdminBody") : Commons.I18n.t("adduser.roleStandardBody")
    case "pw": return encrypted ? Commons.I18n.t("adduser.passwordBodyEncrypted") : Commons.I18n.t("adduser.passwordBody")
    case "confirm": return " "
    case "working": return encrypted ? Commons.I18n.t("adduser.workingEncrypted") : Commons.I18n.t("adduser.working")
    case "done": return Commons.I18n.t("adduser.doneBody")
    case "failed": return failBodyText
    }
    return " "
  }

  readonly property string failBodyText: {
    switch (failCode) {
    case "luks1": return Commons.I18n.t("adduser.failLuks1")
    case "single-slot": return Commons.I18n.t("adduser.failSingleSlot")
    case "no-room": return Commons.I18n.t("adduser.failNoRoom")
    case "too-many": return Commons.I18n.t("adduser.failTooMany")
    case "timeout": return Commons.I18n.t("adduser.failTimeout")
    case "disklock-off": return Commons.I18n.t("adduser.failDiskLock")
    case "disklock-on": return Commons.I18n.t("adduser.failDiskLockOn")
    case "disk-mismatch": return Commons.I18n.t("adduser.failDiskMismatch")
    case "disk-unknown": return Commons.I18n.t("adduser.failDiskUnknown")
    case "boot-check": return Commons.I18n.t("adduser.failBootCheck")
    case "not-admin": return Commons.I18n.t("adduser.failNotAdmin")
    case "auth-expired": return Commons.I18n.t("adduser.failAuthExpired")
    case "partial": return Commons.I18n.t("adduser.failPartial")
    }
    return Commons.I18n.t("adduser.failGeneric")
  }

  readonly property string workStepLabel: {
    switch (workStep) {
    case "account": return Commons.I18n.t("adduser.stepAccount")
    case "disklock": return Commons.I18n.t("adduser.stepDiskLock")
    case "key": return Commons.I18n.t("adduser.stepKey")
    case "login": return Commons.I18n.t("adduser.stepLogin")
    }
    return Commons.I18n.t("adduser.stepAccount")
  }

  readonly property int pipIndex: {
    var order = ["auth", "name", "role", "pw", "confirm"]
    var idx = order.indexOf(step)
    if (idx !== -1) return idx
    if (step === "working" || step === "done" || step === "failed") return 5
    return -1
  }

  readonly property bool isFieldStep: step === "auth" || step === "name" || step === "pw" || step === "confirm"

  Process {
    id: proc
    stdinEnabled: true
    stdout: SplitParser { onRead: function(line) { root.handleEvent(line) } }
    onExited: function(exitCode) {
      if (!root.opened || root.dismissing) return
      if (root.step === "done" || root.step === "failed" || root.step === "blocked") return
      if (root.step === "idle") {
        root.finishClose()
        return
      }
      var wasWorking = root.step === "working"
      root.busy = false
      root.errorText = ""
      root.refused = false
      refuseClearTimer.stop()
      vault.stopWorking()
      root.failCode = wasWorking ? "partial" : "error"
      root.step = "failed"
      Qt.callLater(function() { if (root.opened) keyScope.forceActiveFocus() })
    }
  }

  ShellIpc {
    target: "omarchy.adduser"

    function open(): string {
      return root.openFlow(false, "") ? "ok" : "busy"
    }

    function demo(scenario: string): string {
      var clean = Model.validDemoScenario(scenario)
      if (clean === "") return "invalid"
      return root.openFlow(true, clean) ? "ok" : "busy"
    }
  }

  PanelWindow {
    id: window

    Binding { target: window.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
    Binding { target: window.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

    visible: root.opened && root.step !== "idle"
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "omarchy-add-user"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    Rectangle {
      anchors.fill: parent
      color: Qt.rgba(0, 0, 0, 0.84)
      opacity: root.veil

      MouseArea {
        anchors.fill: parent
        onClicked: if (root.canDismiss) root.dismiss()
      }
    }

    FocusScope {
      id: keyScope
      anchors.fill: parent
      focus: true
      opacity: root.veil

      Keys.onPressed: function(event) {
        if (event.key === Qt.Key_Escape) {
          root.cancelAuto()
          if (root.canDismiss) root.dismiss()
          event.accepted = true
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
          root.cancelAuto()
          root.submit()
          event.accepted = true
        } else if (event.key === Qt.Key_Tab) {
          root.cancelAuto()
          if (event.modifiers & Qt.ShiftModifier) root.stepBack()
          else root.submit()
          event.accepted = true
        } else if (event.key === Qt.Key_Backtab) {
          root.cancelAuto()
          root.stepBack()
          event.accepted = true
        } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Right) {
          if (root.step === "role") {
            root.cancelAuto()
            var pickAdmin = event.key === Qt.Key_Right
            if (Commons.I18n.rightToLeft) pickAdmin = !pickAdmin
            root.selectRole(pickAdmin)
            event.accepted = true
          }
        }
      }

      Item {
        anchors.centerIn: parent
        width: Math.min(parent.width - Style.space(48), Style.space(560))
        height: contentCol.implicitHeight
        scale: Math.min(1, (parent.height - Style.space(48)) / Math.max(1, height))

        // Keep clicks inside the column from dismissing the scrim.
        MouseArea { anchors.fill: parent }

        Column {
          id: contentCol
          width: parent.width
          spacing: Style.space(24)

          Vault {
            id: vault
            anchors.horizontalCenter: parent.horizontalCenter
            width: Style.space(248)
            height: width
            step: root.step
            encrypted: root.encrypted
            peopleCount: root.peopleCount
            authed: root.authed
            username: root.username
            admin: root.admin
            authLength: root.authLength
            pinDepths: root.pinDepths
            passwordLength: root.passwordLength
            confirmLength: root.confirmLength
            matched: root.matched
            refused: root.refused
            progress: root.progress
            animated: window.visible
            onSignedOff: if (root.opened) {
              fadeOut.duration = Style.duration(240)
              fadeOut.restart()
            }
          }

          // Five fixed-height rows so nothing shifts vertically between steps.
          Column {
            width: parent.width
            spacing: Style.space(12)

            // Row 1: Heading
            Text {
              width: parent.width
              height: Style.space(30)
              verticalAlignment: Text.AlignVCenter
              horizontalAlignment: Text.AlignHCenter
              textFormat: Text.PlainText
              elide: Text.ElideRight
              text: root.titleText
              color: (root.step === "failed" || root.step === "blocked") ? root.onScrimUrgent : root.onScrim
              font.family: Style.font.family
              font.pixelSize: Style.font.heading
              font.bold: true
            }

            // Row 2: Fixed-height interactive slot
            Item {
              width: Math.min(parent.width, Style.space(380))
              height: Style.space(42)
              anchors.horizontalCenter: parent.horizontalCenter

              // Text / password input slot
              Row {
                anchors.fill: parent
                spacing: Style.space(10)
                visible: root.isFieldStep
                enabled: !root.busy
                opacity: enabled ? 1 : 0.5

                TextField {
                  id: inputField
                  width: parent.width - actionBtn.width - parent.spacing
                  height: parent.height
                  password: root.step === "auth" || root.step === "pw" || root.step === "confirm"
                  foreground: root.onScrim
                  placeholderText: {
                    if (root.step === "auth") return Commons.I18n.t("adduser.yoursPlaceholder")
                    if (root.step === "name") return Commons.I18n.t("adduser.namePlaceholder")
                    if (root.step === "pw") return Commons.I18n.t("adduser.passwordPlaceholder")
                    if (root.step === "confirm") return Commons.I18n.t("adduser.againPlaceholder")
                    return ""
                  }
                  onTextEdited: {
                    root.cancelAuto()
                    root.handleTextEdited(text)
                  }
                  onAccepted: {
                    root.cancelAuto()
                    root.submit()
                  }
                  Keys.onEscapePressed: function(event) {
                    root.cancelAuto()
                    if (root.canDismiss) root.dismiss()
                    event.accepted = true
                  }
                  Keys.onTabPressed: function(event) {
                    root.cancelAuto()
                    if (event.modifiers & Qt.ShiftModifier) root.stepBack()
                    else root.submit()
                    event.accepted = true
                  }
                  Keys.onBacktabPressed: function(event) {
                    root.cancelAuto()
                    root.stepBack()
                    event.accepted = true
                  }
                }

                Button {
                  id: actionBtn
                  height: parent.height
                  text: root.step === "confirm" ? Commons.I18n.t("adduser.addAction") : Commons.I18n.t("adduser.continueAction")
                  background: Commons.Color.accent
                  foreground: Commons.Color.background
                  horizontalPadding: Style.space(18)
                  onClicked: {
                    root.cancelAuto()
                    root.submit()
                  }
                }
              }

              // Disk Lock warning action
              Row {
                anchors.fill: parent
                spacing: Style.space(10)
                visible: root.step === "gate"
                enabled: !root.busy

                Button {
                  width: (parent.width - parent.spacing) / 2
                  height: parent.height
                  text: Commons.I18n.t("adduser.cancelAction")
                  foreground: root.onScrim
                  bordered: true
                  onClicked: root.dismiss()
                }
                Button {
                  width: (parent.width - parent.spacing) / 2
                  height: parent.height
                  text: Commons.I18n.t("adduser.diskLockAction")
                  background: Commons.Color.accent
                  foreground: Commons.Color.background
                  onClicked: root.submit()
                }
              }

              // Role picker (Standard / Administrator)
              Row {
                anchors.fill: parent
                spacing: Style.space(10)
                visible: root.step === "role"
                enabled: !root.busy

                Button {
                  width: (parent.width - parent.spacing) / 2
                  height: parent.height
                  text: Commons.I18n.t("adduser.roleStandard")
                  foreground: !root.admin ? Commons.Color.background : root.onScrim
                  background: !root.admin ? Commons.Color.accent : "transparent"
                  bordered: root.admin
                  onClicked: {
                    if (!root.admin) root.submit()
                    else root.selectRole(false)
                  }
                }
                Button {
                  width: (parent.width - parent.spacing) / 2
                  height: parent.height
                  text: Commons.I18n.t("adduser.roleAdmin")
                  foreground: root.admin ? Commons.Color.background : root.onScrim
                  background: root.admin ? Commons.Color.accent : "transparent"
                  bordered: !root.admin
                  onClicked: {
                    if (root.admin) root.submit()
                    else root.selectRole(true)
                  }
                }
              }

              // Working telemetry row
              Row {
                anchors.centerIn: parent
                spacing: Style.space(12)
                visible: root.step === "working"

                Text {
                  textFormat: Text.PlainText
                  text: root.workStepLabel
                  color: Qt.rgba(1, 1, 1, 0.85)
                  font.family: Style.font.family
                  font.pixelSize: Style.font.body
                }
                Text {
                  textFormat: Text.PlainText
                  text: Commons.I18n.t("adduser.progressPercent").arg(Commons.I18n.formatNumber(Math.round(root.progress * 100)))
                  color: Commons.Color.accent
                  font.family: Style.font.family
                  font.pixelSize: Style.font.body
                  font.bold: true
                }
              }

              // Close button on failed / blocked
              Button {
                anchors.centerIn: parent
                height: parent.height
                visible: root.step === "failed" || root.step === "blocked"
                text: Commons.I18n.t("adduser.closeAction")
                background: Commons.Color.accent
                foreground: Commons.Color.background
                horizontalPadding: Style.space(24)
                onClicked: root.dismiss()
              }
            }

            // Row 3: Fixed-height note / error line (2 lines reserved)
            Text {
              width: parent.width
              height: Style.space(42)
              horizontalAlignment: Text.AlignHCenter
              verticalAlignment: Text.AlignTop
              textFormat: Text.PlainText
              wrapMode: Text.Wrap
              text: root.noteText
              color: root.errorText !== "" ? root.onScrimUrgent : root.onScrimDim
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
            }

            // Row 4: Step progress pips
            Row {
              anchors.horizontalCenter: parent.horizontalCenter
              height: Style.space(6)
              spacing: Style.space(6)
              Repeater {
                model: 5
                Rectangle {
                  required property int index
                  width: Style.space(22)
                  height: Style.space(2)
                  radius: 1
                  anchors.verticalCenter: parent.verticalCenter
                  color: root.pipIndex > index ? Qt.rgba(1, 1, 1, 0.5)
                    : root.pipIndex === index ? Commons.Color.accent
                    : Qt.rgba(1, 1, 1, 0.15)
                  Behavior on color { enabled: window.visible; ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad } }
                }
              }
            }

            // Row 5: Quiet key hint
            Text {
              width: parent.width
              height: Style.space(20)
              horizontalAlignment: Text.AlignHCenter
              verticalAlignment: Text.AlignVCenter
              textFormat: Text.PlainText
              text: {
                if (root.step === "role") return Commons.I18n.t("adduser.keysRole")
                if (root.step === "pw" || root.step === "confirm") return Commons.I18n.t("adduser.keysBack")
                if (root.step === "working" || root.step === "done") return " "
                if (root.step === "failed" || root.step === "blocked") return Commons.I18n.t("adduser.keysClose")
                return Commons.I18n.t("adduser.keysNext")
              }
              color: root.onScrimMuted
              font.family: Style.font.family
              font.pixelSize: Style.font.caption
            }
          }
        }
      }
    }
  }
}
