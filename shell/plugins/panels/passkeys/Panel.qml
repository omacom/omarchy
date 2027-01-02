import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "PasskeysModel.js" as Model

// First-party authentication service for TPM-backed FIDO2 passkeys:
// 1. Streams read-only daemon status from /run/omarchy-passkeys/status.sock to
//    render the focus-free physical confirmation card (ConfirmCard).
// 2. Exposes `omarchy.passkeys` ShellIpc `open` and `refresh` for setup, PIN,
//    TPM lockout protection, and passkey management (via manage.sock + pkexec broker).
//
// Security:
// - Lives in AuthServiceStore (`capabilities: ["authentication"]`) outside host tree.
// - Zero plaintext PINs are stored in QML properties or retained across timers; all
//   secret TextFields clear immediately on submit, cancel, error, close, or focus loss.
// - Dynamic strings render strictly with `Text.PlainText` and control-char stripping.
Item {
  id: root
  visible: false

  property var shell: null
  property var manifest: null

  readonly property string statusSocketPath: "/run/omarchy-passkeys/status.sock"
  readonly property string manageSocketPath: "/run/omarchy-passkeys/manage.sock"
  readonly property string unitFilePath: "/etc/systemd/system/omarchy-passkeysd.service"
  readonly property string policyPath: "/usr/share/polkit-1/actions/org.omarchy.security-passkeys.policy"

  // Live daemon status from read-only status.sock
  property bool connected: false
  property bool wantStatusConnection: false
  readonly property var reconnectDelays: [1500, 2500, 4000, 6000]
  property string version: ""
  property bool pinSet: false
  property int pinRetries: 8
  property int minPinLength: 6
  property int keyboards: 0
  property string device: ""
  property string confirmSpec: "leftctrl+rightctrl"
  property var confirmKeys: ["Left Ctrl", "Right Ctrl"]
  property bool lockoutProtected: false
  property bool daCooldown: false
  property int daReserve: 2
  property int tpmLockoutCounter: 0
  property int tpmMaxAuthFail: 0
  property bool tpmInLockout: false

  // Active confirmation state
  property var prompt: null
  property double promptStarted: 0
  property string outcome: ""
  property var outcomePrompt: null

  // Management overlay state (auth -> home | pin | list | protect | keys | disable | reset)
  property bool panelOpen: false
  property string authPhase: "idle" // idle | auth | ready
  property string view: "home"
  property bool hasTpm: true
  property bool active: false
  property bool busy: false
  property string errorText: ""
  property string statusNotice: ""

  // Non-sensitive TPM lockout one-time flow state (cleared on leave/close)
  property string recoveryCode: ""
  property string confirmSuffix: ""
  property bool recoveryCopied: false

  // Passkey list state fetched via manage.sock
  property string managePhase: "locked" // locked | waiting | list
  property var accounts: []
  property string pendingDeleteId: ""
  property string pendingDeleteLabel: ""
  property var pendingManagePayload: null

  property int reconnectAttempts: 0
  readonly property color textPrimary: Commons.Color.polkit.text
  readonly property color textMuted: Qt.alpha(Commons.Color.polkit.text, 0.72)
  readonly property color textUrgent: Commons.Color.polkit.textError
  readonly property color cardAccent: Commons.Color.polkit.accent
  readonly property color insetFill: Qt.alpha(Commons.Color.polkit.text, 0.04)

  function clearSensitiveFields() {
    currentPinField.text = ""
    newPinField.text = ""
    confirmPinField.text = ""
    listPinField.text = ""
    deletePinField.text = ""
    protectSuffixField.text = ""
  }

  function clearRecoveryDisplay() {
    recoveryCode = ""
    confirmSuffix = ""
    recoveryCopied = false
    copyProc.secret = ""
  }

  function copyRecoveryCode() {
    if (recoveryCode === "" || copyProc.running) return
    copyProc.secret = recoveryCode
    copyProc.stdinEnabled = true
    copyProc.running = true
  }

  function clearManageList() {
    manageSock.connected = false
    pendingManagePayload = null
    pendingDeleteId = ""
    pendingDeleteLabel = ""
    accounts = []
    managePhase = "locked"
  }

  function resetMessages() {
    errorText = ""
    statusNotice = ""
  }

  function switchView(nextView) {
    clearSensitiveFields()
    resetMessages()
    if (view === "protect" && nextView !== "protect" && recoveryCode !== "") {
      sendBroker({ cmd: "tpm-protect-cancel" })
      clearRecoveryDisplay()
    }
    if (nextView !== "list") {
      clearManageList()
    }
    view = nextView
    focusViewField()
  }

  function focusViewField() {
    Qt.callLater(function() {
      if (!panelOpen || authPhase !== "ready") return
      if (view === "pin") {
        if (pinSet) currentPinField.forceActiveFocus()
        else newPinField.forceActiveFocus()
      } else if (view === "list" && managePhase === "locked") {
        listPinField.forceActiveFocus()
      } else if (view === "keys") {
        keysField.forceActiveFocus()
      } else if (view === "protect") {
        protectSuffixField.forceActiveFocus()
      }
    })
  }

  function connectStatusIfPresent() {
    wantStatusConnection = true
    reconnectAttempts = 0
    reconnectTimer.stop()
    if (!statusSock.connected) {
      statusSock.connected = true
    }
  }

  function disconnectStatus() {
    wantStatusConnection = false
    reconnectAttempts = 0
    reconnectTimer.stop()
    statusSock.connected = false
  }

  function scheduleReconnect() {
    if (!wantStatusConnection || statusSock.connected || reconnectTimer.running) return
    if (reconnectAttempts >= reconnectDelays.length) return
    reconnectTimer.interval = reconnectDelays[reconnectAttempts]
    reconnectAttempts += 1
    reconnectTimer.restart()
  }

  function handleStatusLine(line) {
    var msg = Model.parseJsonLine(line)
    if (!msg) return
    switch (msg.type) {
    case "hello":
    case "state":
      applyState(msg.state || {})
      if (msg.type === "hello") {
        if (msg.state && msg.state.prompt) startPrompt(msg.state.prompt)
        else prompt = null
      }
      break
    case "prompt":
      startPrompt(msg.prompt)
      break
    case "prompt-end":
      if (prompt && Number(msg.id) === Number(prompt.id)) {
        outcomePrompt = prompt
        outcome = String(msg.result || "")
        prompt = null
        outcomeTimer.interval = outcome === "confirmed" ? 1100 : 3800
        outcomeTimer.restart()
      }
      break
    }
  }

  function applyState(s) {
    if (!s || typeof s !== "object") return
    if (s.version !== undefined) version = Model.cleanText(s.version, 32)
    if (s.pinSet !== undefined) pinSet = s.pinSet === true
    if (s.pinRetries !== undefined) pinRetries = Number(s.pinRetries) || 0
    if (s.minPinLength !== undefined) minPinLength = Number(s.minPinLength) || 6
    if (s.keyboards !== undefined) keyboards = Number(s.keyboards) || 0
    if (s.device !== undefined) device = Model.cleanText(s.device, 32)
    if (s.confirmSpec !== undefined) confirmSpec = Model.cleanText(s.confirmSpec, 64)
    if (Array.isArray(s.confirmKeys)) confirmKeys = s.confirmKeys
    if (s.lockoutProtected !== undefined) lockoutProtected = s.lockoutProtected === true
    if (s.daCooldown !== undefined) daCooldown = s.daCooldown === true
    if (s.daReserve !== undefined) daReserve = Number(s.daReserve) || 0
    if (s.tpmLockoutCounter !== undefined) tpmLockoutCounter = Number(s.tpmLockoutCounter) || 0
    if (s.tpmMaxAuthFail !== undefined) tpmMaxAuthFail = Number(s.tpmMaxAuthFail) || 0
    if (s.tpmInLockout !== undefined) tpmInLockout = s.tpmInLockout === true
  }

  function applyAdminStatusPayload(payload) {
    if (!payload || typeof payload !== "object") return
    if (payload.hasTpm !== undefined) hasTpm = payload.hasTpm === true
    if (payload.active !== undefined) active = payload.active === true
    var st = payload.status
    if (!st || typeof st !== "object") return
    if (st.device !== undefined) device = Model.cleanText(st.device, 32)
    if (st.confirmSpec !== undefined) confirmSpec = Model.cleanText(st.confirmSpec, 64)
    if (Array.isArray(st.confirmKeys)) confirmKeys = st.confirmKeys
    if (Array.isArray(st.keyboards)) keyboards = st.keyboards.length
    var authObj = st.authenticator || {}
    if (authObj.pinSet !== undefined) pinSet = authObj.pinSet === true
    if (authObj.pinRetries !== undefined) pinRetries = Number(authObj.pinRetries) || 0
    if (authObj.minPinLength !== undefined) minPinLength = Number(authObj.minPinLength) || 6
    if (authObj.daCooldown !== undefined) daCooldown = authObj.daCooldown === true
    if (authObj.daReserve !== undefined) daReserve = Number(authObj.daReserve) || 0
    if (authObj.tpmLockoutCounter !== undefined) tpmLockoutCounter = Number(authObj.tpmLockoutCounter) || 0
    if (authObj.tpmMaxAuthFail !== undefined) tpmMaxAuthFail = Number(authObj.tpmMaxAuthFail) || 0
    if (authObj.tpmInLockout !== undefined) tpmInLockout = authObj.tpmInLockout === true
    if (st.tpm && st.tpm.lockoutAuthSet !== undefined) lockoutProtected = st.tpm.lockoutAuthSet === true
  }

  function startPrompt(p) {
    if (!p) return
    outcome = ""
    outcomeTimer.stop()
    prompt = p
    promptStarted = Date.now()
  }

  // ------------------------------------------------------------------ panel lifecycle
  function openPanel() {
    if (panelOpen) return
    clearSensitiveFields()
    clearRecoveryDisplay()
    clearManageList()
    resetMessages()
    view = "home"
    authPhase = "auth"
    busy = false
    panelOpen = true
    broker.running = true
  }

  function closePanel() {
    if (busy) return
    clearSensitiveFields()
    clearRecoveryDisplay()
    clearManageList()
    resetMessages()
    if (broker.running) {
      broker.write("{\"cmd\":\"quit\"}\n")
    }
    panelOpen = false
    authPhase = "idle"
    view = "home"
  }

  function sendBroker(payload) {
    if (!broker.running) return false
    broker.write(JSON.stringify(payload) + "\n")
    return true
  }

  function handleBrokerLine(line) {
    var ev = Model.parseJsonLine(line)
    if (!ev) return
    switch (ev.event) {
    case "ready":
    case "state":
      applyAdminStatusPayload(ev)
      if (authPhase === "auth") authPhase = "ready"
      if (active) connectStatusIfPresent()
      break
    case "done":
      busy = false
      if (!ev.ok) {
        errorText = Model.cleanText(ev.error || "Operation failed", 180)
        clearSensitiveFields()
        if (ev.cmd === "tpm-protect" && view === "protect") {
          clearRecoveryDisplay()
          view = "home"
        }
        return
      }
      resetMessages()
      clearSensitiveFields()
      if (ev.cmd === "set-pin" || ev.cmd === "change-pin") {
        statusNotice = ev.cmd === "set-pin" ? Commons.I18n.t("passkeys.pinSetStatus").arg(pinRetries) : Commons.I18n.t("passkeys.subtitleEnabled")
        view = "home"
      } else if (ev.cmd === "tpm-protect") {
        lockoutProtected = true
        clearRecoveryDisplay()
        view = "home"
      } else if (ev.cmd === "set-keys" || ev.cmd === "enable" || ev.cmd === "reset") {
        view = "home"
      } else if (ev.cmd === "disable") {
        disconnectStatus()
        clearManageList()
        view = "home"
      }
      break
    case "tpm-protect-confirm-needed":
      busy = false
      recoveryCode = Model.cleanText(ev.recoveryCode || "", 64)
      confirmSuffix = Model.cleanText(ev.confirmSuffix || "", 16)
      recoveryCopied = false
      focusViewField()
      break
    }
  }

  function submitEnable() {
    if (busy || !hasTpm) return
    resetMessages()
    busy = true
    sendBroker({ cmd: "enable" })
  }

  function submitDisable(wipe) {
    if (busy) return
    resetMessages()
    busy = true
    sendBroker({ cmd: "disable", wipe: wipe === true })
  }

  function submitPin() {
    if (busy) return
    var oldPin = currentPinField.text.replace(/[\r\n]/g, "")
    var newPin = newPinField.text.replace(/[\r\n]/g, "")
    var repPin = confirmPinField.text.replace(/[\r\n]/g, "")
    clearSensitiveFields()
    resetMessages()
    if (newPin.length < minPinLength) {
      errorText = Commons.I18n.t("passkeys.pinTooShort").arg(minPinLength)
      return
    }
    if (newPin !== repPin) {
      errorText = Commons.I18n.t("passkeys.pinMismatch")
      return
    }
    busy = true
    if (pinSet) {
      sendBroker({ cmd: "change-pin", pin: oldPin, newPin: newPin })
    } else {
      sendBroker({ cmd: "set-pin", pin: newPin })
    }
  }

  function beginTpmProtect() {
    if (busy) return
    clearSensitiveFields()
    clearRecoveryDisplay()
    resetMessages()
    view = "protect"
    busy = true
    sendBroker({ cmd: "tpm-protect-begin" })
  }

  function confirmTpmProtect() {
    if (busy || recoveryCode === "") return
    var suffix = protectSuffixField.text.replace(/[\r\n]/g, "").trim()
    protectSuffixField.text = ""
    resetMessages()
    busy = true
    sendBroker({ cmd: "tpm-protect-confirm", suffix: suffix })
  }

  function submitKeys() {
    if (busy) return
    resetMessages()
    var norm = Model.normalizeKeysSpec(keysField.text)
    if (!Model.validKeysSpec(norm)) {
      errorText = Commons.I18n.t("passkeys.keysInvalid")
      return
    }
    busy = true
    sendBroker({ cmd: "set-keys", combo: norm })
  }

  function submitReset() {
    if (busy) return
    resetMessages()
    busy = true
    sendBroker({ cmd: "reset" })
  }

  // ------------------------------------------------------------------ manage.sock (list/delete)
  function startManageList() {
    var pin = listPinField.text.replace(/[\r\n]/g, "")
    listPinField.text = ""
    if (!pin) return
    resetMessages()
    managePhase = "waiting"
    pendingManagePayload = { cmd: "list", pin: pin }
    manageSock.connected = false
    manageSock.connected = true
  }

  function startManageDelete(b64Id) {
    var pin = deletePinField.text.replace(/[\r\n]/g, "")
    deletePinField.text = ""
    if (!pin || !b64Id) return
    resetMessages()
    managePhase = "waiting"
    pendingManagePayload = { cmd: "delete", pin: pin, id: b64Id }
    manageSock.connected = false
    manageSock.connected = true
  }

  function handleManageLine(line) {
    manageSock.connected = false
    var r = Model.parseJsonLine(line)
    if (!r) {
      managePhase = "locked"
      errorText = Commons.I18n.t("passkeys.outcomeError")
      clearSensitiveFields()
      return
    }
    if (!r.ok) {
      errorText = Model.cleanText(r.error || "Failed", 160)
      clearSensitiveFields()
      managePhase = accounts.length > 0 && pendingDeleteId !== "" ? "list" : "locked"
      pendingDeleteId = ""
      pendingDeleteLabel = ""
      return
    }
    pendingDeleteId = ""
    pendingDeleteLabel = ""
    accounts = Array.isArray(r.data) ? r.data : []
    managePhase = "list"
  }

  // ------------------------------------------------------------------ plumbing (zero idle polling)
  FileView {
    id: unitWatch
    path: root.unitFilePath
    watchChanges: true
    printErrors: false
    onLoaded: root.connectStatusIfPresent()
    onLoadFailed: {
      if (!root.panelOpen) root.disconnectStatus()
    }
    onFileChanged: reload()
  }

  Socket {
    id: statusSock
    path: root.statusSocketPath
    connected: false
    parser: SplitParser {
      onRead: function(line) { root.handleStatusLine(line) }
    }
    onConnectionStateChanged: {
      root.connected = statusSock.connected
      if (statusSock.connected) {
        root.reconnectAttempts = 0
        reconnectTimer.stop()
      } else {
        root.prompt = null
        root.outcome = ""
        root.outcomePrompt = null
        root.scheduleReconnect()
      }
    }
    onError: root.scheduleReconnect()
  }

  // Bounded stepped reconnect (~14s total, spanning RestartSec=5) only while enabled.
  Timer {
    id: reconnectTimer
    interval: 1500
    repeat: false
    onTriggered: {
      if (root.wantStatusConnection && !statusSock.connected) {
        statusSock.connected = true
      }
    }
  }

  // Mark recovery code sensitive so clipboard history ignores it, and pass via stdin (no argv exposure).
  Process {
    id: copyProc
    property string secret: ""
    stdinEnabled: false
    command: ["bash", "-c", "exec wl-copy --sensitive >/dev/null 2>&1"]
    onStarted: {
      write(secret)
      secret = ""
      stdinEnabled = false
    }
    onExited: function(exitCode) {
      secret = ""
      if (exitCode === 0 && root.view === "protect" && root.recoveryCode !== "") {
        root.recoveryCopied = true
      }
    }
  }

  Timer {
    id: outcomeTimer
    interval: 1100
    repeat: false
    onTriggered: {
      root.outcome = ""
      root.outcomePrompt = null
    }
  }

  Socket {
    id: manageSock
    path: root.manageSocketPath
    connected: false
    parser: SplitParser {
      onRead: function(line) { root.handleManageLine(line) }
    }
    onConnectionStateChanged: {
      if (manageSock.connected && root.pendingManagePayload) {
        manageSock.write(JSON.stringify(root.pendingManagePayload) + "\n")
        manageSock.flush()
        root.pendingManagePayload = null
      }
    }
    onError: {
      if (root.managePhase === "waiting") {
        root.pendingManagePayload = null
        root.managePhase = "locked"
        root.clearSensitiveFields()
        root.errorText = Commons.I18n.t("passkeys.outcomeError")
      }
    }
  }

  Process {
    id: broker
    // Packaged polkit policy provides a clean prompt message; dev checkouts without
    // it installed fall back to omarchy.polkit expect on PATH.
    command: ["bash", "-c",
      'if [[ -f $1 && -x /usr/bin/omarchy-security-passkeys ]]; then exec pkexec /usr/bin/omarchy-security-passkeys panel; fi\n' +
      'omarchy-shell -q omarchy.polkit expect "omarchy-security-passkeys panel" "$2"\n' +
      'exec pkexec omarchy-security-passkeys panel',
      "_", root.policyPath, Commons.I18n.t("passkeys.authorize")]
    stdinEnabled: true
    stdout: SplitParser {
      onRead: function(line) { root.handleBrokerLine(line) }
    }
    stderr: StdioCollector { id: brokerErr; waitForEnd: true }
    onExited: function(exitCode) {
      root.busy = false
      root.clearSensitiveFields()
      if (exitCode === 0) {
        if (root.panelOpen) root.closePanel()
        return
      }
      if (root.authPhase === "auth") {
        root.panelOpen = false
        root.authPhase = "idle"
        if (exitCode === 127) {
          root.errorText = Commons.I18n.t("passkeys.failDenied")
        }
        return
      }
      var errLine = Model.cleanText(brokerErr.text.trim().split("\n").pop() || "", 180)
      if (errLine) root.errorText = errLine
    }
  }

  ShellIpc {
    target: "omarchy.passkeys"

    function open(): string {
      root.openPanel()
      return "ok"
    }

    function refresh(): void {
      statusSock.connected = false
      root.connectStatusIfPresent()
      if (root.panelOpen && broker.running) {
        root.sendBroker({ cmd: "state" })
      }
    }
  }

  ConfirmCard {
    prompt: root.prompt
    promptStarted: root.promptStarted
    outcome: root.outcome
    outcomePrompt: root.outcomePrompt
    confirmKeys: root.confirmKeys
    daCooldown: root.daCooldown
    tpmInLockout: root.tpmInLockout
    tpmLockoutCounter: root.tpmLockoutCounter
    tpmMaxAuthFail: root.tpmMaxAuthFail
    daReserve: root.daReserve
  }

  PanelWindow {
    id: window

    Binding { target: window.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
    Binding { target: window.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

    visible: root.panelOpen && root.authPhase !== "auth"
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "omarchy-passkeys"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    onVisibleChanged: {
      if (!visible) root.clearSensitiveFields()
    }

    Connections {
      target: Qt.application
      function onStateChanged() {
        if (Qt.application.state !== Qt.ApplicationActive && !root.busy) {
          root.clearSensitiveFields()
        }
      }
    }

    Rectangle {
      anchors.fill: parent
      color: Commons.Color.polkit.scrim

      MouseArea {
        anchors.fill: parent
        onClicked: root.closePanel()
      }
    }

    FocusScope {
      anchors.fill: parent
      focus: true
      Keys.onEscapePressed: {
        if (root.view !== "home" && !root.busy) root.switchView("home")
        else root.closePanel()
      }

      BorderSurface {
        id: panelCard
        anchors.centerIn: parent
        width: Math.min(parent.width - Style.space(48), Style.space(560))
        implicitHeight: panelContent.implicitHeight + Style.space(40)
        shadowSection: "polkit"
        color: Commons.Color.polkit.background
        borderSpec: Border.surfaceSpec("polkit", "border", Commons.Color.polkit.border, Math.max(1, Style.space(2)), "border-alpha")
        radius: Style.cornerRadius

        // Prevent clicks inside the card from dismissing on the scrim.
        MouseArea { anchors.fill: parent }

        Column {
          id: panelContent
          anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: Style.space(20)
          }
          spacing: Style.space(14)

          Row {
            width: parent.width
            spacing: Style.space(10)

            Text {
              text: ""
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.heading
              color: root.cardAccent
              anchors.verticalCenter: parent.verticalCenter
            }

            Column {
              width: parent.width - closeBtn.width - Style.space(36)
              spacing: Style.space(2)

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.title")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.heading
                font.bold: true
                color: root.textPrimary
                elide: Text.ElideRight
              }

              Text {
                width: parent.width
                text: root.active ? Commons.I18n.t("passkeys.subtitleEnabled") : Commons.I18n.t("passkeys.subtitleDisabled")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.textMuted
                elide: Text.ElideRight
              }
            }

            PanelActionButton {
              id: closeBtn
              iconText: "󰅖"
              enabled: !root.busy
              onClicked: {
                if (root.view !== "home") root.switchView("home")
                else root.closePanel()
              }
            }
          }

          Text {
            width: parent.width
            visible: root.errorText !== ""
            text: root.errorText
            textFormat: Text.PlainText
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
            color: root.textUrgent
            wrapMode: Text.Wrap
          }

          Text {
            width: parent.width
            visible: root.statusNotice !== ""
            text: root.statusNotice
            textFormat: Text.PlainText
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
            color: root.cardAccent
            wrapMode: Text.Wrap
          }

          // Home view
          Column {
            visible: root.view === "home"
            width: parent.width
            spacing: Style.space(12)

            Text {
              width: parent.width
              visible: !root.hasTpm
              text: Commons.I18n.t("passkeys.noTpm")
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              color: root.textUrgent
              wrapMode: Text.Wrap
            }

            Column {
              visible: root.hasTpm && !root.active
              width: parent.width
              spacing: Style.space(12)

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.enableDescription")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.body
                color: root.textPrimary
                wrapMode: Text.Wrap
              }

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.googleNote")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.textMuted
                wrapMode: Text.Wrap
              }

              Button {
                text: root.busy ? Commons.I18n.t("passkeys.working") : Commons.I18n.t("passkeys.enableButton")
                background: Commons.Color.accent
                foreground: Commons.Color.background
                enabled: !root.busy
                focusable: true
                onClicked: root.submitEnable()
              }
            }

            Column {
              visible: root.hasTpm && root.active
              width: parent.width
              spacing: Style.space(10)

              Text {
                width: parent.width
                visible: root.tpmInLockout || root.daCooldown
                text: root.tpmInLockout
                  ? Commons.I18n.t("passkeys.daLockoutBanner")
                  : Commons.I18n.t("passkeys.daCooldownBanner")
                      .arg(root.tpmLockoutCounter)
                      .arg(root.tpmMaxAuthFail)
                      .arg(root.daReserve)
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                font.bold: true
                color: root.textUrgent
                wrapMode: Text.Wrap
              }

              Text {
                width: parent.width
                text: root.pinSet
                  ? Commons.I18n.t("passkeys.pinSetStatus").arg(root.pinRetries)
                  : Commons.I18n.t("passkeys.pinUnsetStatus")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.body
                color: root.pinSet ? root.textPrimary : root.textUrgent
                wrapMode: Text.Wrap
              }

              Text {
                width: parent.width
                text: root.lockoutProtected
                  ? Commons.I18n.t("passkeys.protectProtected")
                  : Commons.I18n.t("passkeys.protectUnprotected")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.lockoutProtected ? root.textMuted : root.textUrgent
                wrapMode: Text.Wrap
              }

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.keysLabel").arg(root.confirmKeys.join(" + "))
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.textMuted
                wrapMode: Text.Wrap
              }

              Flow {
                width: parent.width
                spacing: Style.space(8)
                Button {
                  text: root.pinSet ? Commons.I18n.t("passkeys.pinChangeAction") : Commons.I18n.t("passkeys.pinSetAction")
                  background: Commons.Color.accent
                  foreground: Commons.Color.background
                  enabled: !root.busy
                  focusable: true
                  onClicked: root.switchView("pin")
                }
                Button {
                  text: Commons.I18n.t("passkeys.manageAction")
                  bordered: true
                  enabled: !root.busy && root.pinSet
                  focusable: true
                  onClicked: root.switchView("list")
                }
                Button {
                  text: Commons.I18n.t("passkeys.keysAction")
                  bordered: true
                  enabled: !root.busy
                  focusable: true
                  onClicked: {
                    keysField.text = root.confirmSpec
                    root.switchView("keys")
                  }
                }
              }

              Flow {
                width: parent.width
                spacing: Style.space(8)
                Button {
                  visible: !root.lockoutProtected
                  text: Commons.I18n.t("passkeys.protectAction")
                  bordered: true
                  enabled: !root.busy
                  focusable: true
                  onClicked: root.beginTpmProtect()
                }
                Button {
                  text: Commons.I18n.t("passkeys.resetAction")
                  bordered: true
                  enabled: !root.busy && root.pinSet
                  focusable: true
                  onClicked: root.switchView("reset")
                }
                Button {
                  text: Commons.I18n.t("passkeys.disableButton")
                  bordered: true
                  enabled: !root.busy
                  focusable: true
                  onClicked: root.switchView("disable")
                }
              }

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.googleNote") + "\n" + Commons.I18n.t("passkeys.recoveryNote")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.textMuted
                wrapMode: Text.Wrap
              }
            }
          }

          // PIN setup/change view
          Column {
            visible: root.view === "pin"
            width: parent.width
            spacing: Style.space(10)

            TextField {
              id: currentPinField
              width: parent.width
              visible: root.pinSet
              password: true
              placeholderText: Commons.I18n.t("passkeys.currentPinPlaceholder")
              onAccepted: newPinField.forceActiveFocus()
            }

            TextField {
              id: newPinField
              width: parent.width
              password: true
              placeholderText: Commons.I18n.t("passkeys.newPinPlaceholder")
              onAccepted: confirmPinField.forceActiveFocus()
            }

            TextField {
              id: confirmPinField
              width: parent.width
              password: true
              placeholderText: Commons.I18n.t("passkeys.repeatPinPlaceholder")
              onAccepted: root.submitPin()
            }

            Row {
              spacing: Style.space(8)
              Button {
                text: root.busy ? Commons.I18n.t("passkeys.working") : Commons.I18n.t("common.apply")
                background: Commons.Color.accent
                foreground: Commons.Color.background
                enabled: !root.busy
                onClicked: root.submitPin()
              }
              Button {
                text: Commons.I18n.t("common.back")
                bordered: true
                enabled: !root.busy
                onClicked: root.switchView("home")
              }
            }
          }

          // Passkeys list & delete view (via manage.sock)
          Column {
            visible: root.view === "list"
            width: parent.width
            spacing: Style.space(10)

            Column {
              visible: root.managePhase === "locked"
              width: parent.width
              spacing: Style.space(10)

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.manageEnterPin")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.body
                color: root.textPrimary
                wrapMode: Text.Wrap
              }

              Row {
                width: parent.width
                spacing: Style.space(8)

                TextField {
                  id: listPinField
                  width: parent.width - unlockBtn.width - parent.spacing
                  password: true
                  placeholderText: Commons.I18n.t("passkeys.managePinPlaceholder")
                  onAccepted: root.startManageList()
                }

                Button {
                  id: unlockBtn
                  text: Commons.I18n.t("passkeys.unlockAction")
                  background: Commons.Color.accent
                  foreground: Commons.Color.background
                  onClicked: root.startManageList()
                }
              }
            }

            Text {
              visible: root.managePhase === "waiting"
              width: parent.width
              text: Commons.I18n.t("passkeys.manageWaiting").arg(root.confirmKeys.join(" + "))
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              color: root.cardAccent
              wrapMode: Text.Wrap
            }

            Column {
              visible: root.managePhase === "list"
              width: parent.width
              spacing: Style.space(8)

              Text {
                visible: root.accounts.length === 0
                width: parent.width
                text: Commons.I18n.t("passkeys.manageEmpty")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.body
                color: root.textMuted
              }

              Flickable {
                visible: root.accounts.length > 0
                width: parent.width
                height: Math.min(accountListCol.implicitHeight, Style.space(260))
                contentWidth: width
                contentHeight: accountListCol.implicitHeight
                clip: true

                Column {
                  id: accountListCol
                  width: parent.width
                  spacing: Style.space(8)

                  Repeater {
                    model: root.accounts

                    BorderSurface {
                      required property var modelData
                      width: parent.width
                      implicitHeight: acctRow.implicitHeight + Style.space(14)
                      color: root.insetFill
                      borderSpec: Border.controlSpec("normal", root.textPrimary, root.cardAccent)
                      radius: Style.cornerRadius

                      Row {
                        id: acctRow
                        anchors {
                          left: parent.left
                          right: parent.right
                          verticalCenter: parent.verticalCenter
                          margins: Style.space(8)
                        }
                        spacing: Style.space(8)

                        Column {
                          width: parent.width - delBtn.width - parent.spacing
                          spacing: Style.space(2)

                          Text {
                            width: parent.width
                            text: Model.cleanText(modelData.rpId || "", 80)
                            textFormat: Text.PlainText
                            font.family: Style.font.family
                            font.pixelSize: Style.font.body
                            font.bold: true
                            color: root.textPrimary
                            elide: Text.ElideRight
                          }

                          Text {
                            width: parent.width
                            text: Model.cleanText((modelData.userName || modelData.displayName || "") + " · " + Model.shortHexId(modelData.id) + " · " + Model.formatDate(modelData.created), 120)
                            textFormat: Text.PlainText
                            font.family: Style.font.family
                            font.pixelSize: Style.font.bodySmall
                            color: root.textMuted
                            elide: Text.ElideRight
                          }
                        }

                        Button {
                          id: delBtn
                          text: Commons.I18n.t("passkeys.deleteButton")
                          bordered: true
                          onClicked: {
                            root.pendingDeleteId = String(modelData.id || "")
                            root.pendingDeleteLabel = Model.cleanText((modelData.rpId || "") + " (" + Model.shortHexId(modelData.id) + ")", 80)
                            deletePinField.text = ""
                            deletePinField.forceActiveFocus()
                          }
                        }
                      }
                    }
                  }
                }
              }

              Column {
                visible: root.pendingDeleteId !== ""
                width: parent.width
                spacing: Style.space(8)

                Text {
                  width: parent.width
                  text: Commons.I18n.t("passkeys.deleteConfirm").arg(root.pendingDeleteLabel)
                  textFormat: Text.PlainText
                  font.family: Style.font.family
                  font.pixelSize: Style.font.bodySmall
                  color: root.textUrgent
                  wrapMode: Text.Wrap
                }

                Row {
                  width: parent.width
                  spacing: Style.space(8)

                  TextField {
                    id: deletePinField
                    width: parent.width - delExecBtn.width - parent.spacing
                    password: true
                    placeholderText: Commons.I18n.t("passkeys.managePinPlaceholder")
                    onAccepted: root.startManageDelete(root.pendingDeleteId)
                  }

                  Button {
                    id: delExecBtn
                    text: Commons.I18n.t("common.delete")
                    background: Commons.Color.urgent
                    foreground: Commons.Color.background
                    onClicked: root.startManageDelete(root.pendingDeleteId)
                  }
                }
              }
            }

            Button {
              text: Commons.I18n.t("common.back")
              bordered: true
              onClicked: root.switchView("home")
            }
          }

          // TPM lockout protection view
          Column {
            visible: root.view === "protect"
            width: parent.width
            spacing: Style.space(10)

            Text {
              visible: root.recoveryCode === ""
              width: parent.width
              text: Commons.I18n.t("passkeys.protectLoading")
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              color: root.textPrimary
            }

            Column {
              visible: root.recoveryCode !== ""
              width: parent.width
              spacing: Style.space(10)

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.protectTitle")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.body
                font.bold: true
                color: root.textPrimary
              }

              Text {
                width: parent.width
                text: Commons.I18n.t("passkeys.protectNote")
                textFormat: Text.PlainText
                font.family: Style.font.family
                font.pixelSize: Style.font.bodySmall
                color: root.textMuted
                wrapMode: Text.Wrap
              }

              BorderSurface {
                width: parent.width
                implicitHeight: Math.max(codeText.implicitHeight, copyCodeBtn.implicitHeight) + Style.space(16)
                color: root.insetFill
                borderSpec: Border.controlSpec("focus", root.textPrimary, root.cardAccent)
                radius: Style.cornerRadius

                Row {
                  anchors {
                    left: parent.left
                    right: parent.right
                    verticalCenter: parent.verticalCenter
                    margins: Style.space(8)
                  }
                  spacing: Style.space(8)

                  Text {
                    id: codeText
                    width: parent.width - copyCodeBtn.width - parent.spacing
                    text: root.recoveryCode
                    textFormat: Text.PlainText
                    font.family: Style.font.family
                    font.pixelSize: Style.font.body
                    font.bold: true
                    color: root.cardAccent
                    wrapMode: Text.WrapAnywhere
                  }

                  Button {
                    id: copyCodeBtn
                    text: root.recoveryCopied ? Commons.I18n.t("passkeys.copied") : Commons.I18n.t("common.copy")
                    bordered: true
                    onClicked: root.copyRecoveryCode()
                  }
                }
              }

              TextField {
                id: protectSuffixField
                width: parent.width
                placeholderText: Commons.I18n.t("passkeys.protectSuffixPlaceholder")
                onAccepted: root.confirmTpmProtect()
              }

              Row {
                spacing: Style.space(8)
                Button {
                  text: root.busy ? Commons.I18n.t("passkeys.working") : Commons.I18n.t("passkeys.protectApplyAction")
                  background: Commons.Color.accent
                  foreground: Commons.Color.background
                  enabled: !root.busy && protectSuffixField.text.trim().length >= 6
                  onClicked: root.confirmTpmProtect()
                }
                Button {
                  text: Commons.I18n.t("common.cancel")
                  bordered: true
                  enabled: !root.busy
                  onClicked: root.switchView("home")
                }
              }
            }
          }

          // Confirm keys editor view
          Column {
            visible: root.view === "keys"
            width: parent.width
            spacing: Style.space(10)

            Text {
              width: parent.width
              text: Commons.I18n.t("passkeys.keysLabel").arg(root.confirmKeys.join(" + "))
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              color: root.textPrimary
              wrapMode: Text.Wrap
            }

            TextField {
              id: keysField
              width: parent.width
              placeholderText: Commons.I18n.t("passkeys.keysPlaceholder")
              onAccepted: root.submitKeys()
            }

            Row {
              spacing: Style.space(8)
              Button {
                text: root.busy ? Commons.I18n.t("passkeys.working") : Commons.I18n.t("common.apply")
                background: Commons.Color.accent
                foreground: Commons.Color.background
                enabled: !root.busy
                onClicked: root.submitKeys()
              }
              Button {
                text: Commons.I18n.t("common.back")
                bordered: true
                enabled: !root.busy
                onClicked: root.switchView("home")
              }
            }
          }

          // Disable view (explicit keep vs wipe)
          Column {
            visible: root.view === "disable"
            width: parent.width
            spacing: Style.space(10)

            Text {
              width: parent.width
              text: Commons.I18n.t("passkeys.disableTitle")
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              font.bold: true
              color: root.textPrimary
            }

            Text {
              width: parent.width
              text: Commons.I18n.t("passkeys.disableNote")
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              color: root.textMuted
              wrapMode: Text.Wrap
            }

            Row {
              spacing: Style.space(8)
              Button {
                text: root.busy ? Commons.I18n.t("passkeys.working") : Commons.I18n.t("passkeys.disableKeepButton")
                background: Commons.Color.accent
                foreground: Commons.Color.background
                enabled: !root.busy
                onClicked: root.submitDisable(false)
              }
              Button {
                text: Commons.I18n.t("passkeys.disableWipeButton")
                bordered: true
                enabled: !root.busy
                onClicked: root.submitDisable(true)
              }
              Button {
                text: Commons.I18n.t("common.cancel")
                bordered: true
                enabled: !root.busy
                onClicked: root.switchView("home")
              }
            }
          }

          // Reset confirmation view
          Column {
            visible: root.view === "reset"
            width: parent.width
            spacing: Style.space(10)

            Text {
              width: parent.width
              text: Commons.I18n.t("passkeys.resetTitle")
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              font.bold: true
              color: root.textUrgent
            }

            Text {
              width: parent.width
              text: Commons.I18n.t("passkeys.resetNote")
              textFormat: Text.PlainText
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              color: root.textMuted
              wrapMode: Text.Wrap
            }

            Row {
              spacing: Style.space(8)
              Button {
                text: root.busy ? Commons.I18n.t("passkeys.working") : Commons.I18n.t("passkeys.resetConfirmAction")
                background: Commons.Color.urgent
                foreground: Commons.Color.background
                enabled: !root.busy
                onClicked: root.submitReset()
              }
              Button {
                text: Commons.I18n.t("common.cancel")
                bordered: true
                enabled: !root.busy
                onClicked: root.switchView("home")
              }
            }
          }
        }
      }
    }
  }
}
