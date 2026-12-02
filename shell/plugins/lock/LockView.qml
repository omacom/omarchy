import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Item {
  id: root

  property string backgroundPath: ""
  property string videoPosterPath: ""
  property int backgroundVersion: 0
  property string backgroundVersionPrefix: "v"
  property size wallpaperDecodeSize: Qt.size(0, 0)
  property bool fingerprintConfigured: false
  property bool fingerprintUnavailable: false
  property bool authenticatingPassword: false
  property string failureMessage: ""
  property int failedAttempts: 0
  property bool inputEnabled: true
  property bool loadBackground: true
  property string passwordText: ""
  property bool syncingPasswordText: false
  property bool viewReady: false
  // Suspend is offered only where the menu offers it; the service checks.
  property bool suspendAvailable: false
  // The power action under way, shown in the field until it has happened.
  property string powerAction: ""
  // The power button clicked once, waiting for its confirming second click.
  // The service holds it, so every monitor's view arms and disarms together.
  property string armedPowerAction: ""
  // While the display is dark a click only lights it, and so does one in the
  // moment after it lit: the jitter of a double-click wakes it on the first
  // press, and the second must not confirm anything.
  property bool displayBlanked: false
  property double litAtMs: 0
  readonly property int wakeGraceMs: 500
  property double armedAtMs: 0
  readonly property int armDwellMs: 400

  readonly property bool powerBusy: powerAction.length > 0
  readonly property string placeholderText: powerAction === "shutdown" ? Commons.I18n.t("lock.shuttingDown")
    : powerAction === "reboot" ? Commons.I18n.t("lock.rebooting")
    : powerAction === "suspend" ? Commons.I18n.t("lock.suspending")
    : Commons.I18n.t("lock.enterPassword")
  readonly property int fieldWidth: 381
  readonly property int fieldHeight: 67
  readonly property int outlineThickness: 3
  readonly property int fieldFontSize: Math.round(Style.font.heading * 1.125)
  readonly property int passwordDotFontSize: Math.round(Style.font.heading * 1.33)
  readonly property int passwordDotLetterSpacing: Math.round(Style.font.heading * 0.19)
  // Space to keep clear on each side of the field for the fingerprint icon
  // (icon width plus a gap) so the centered dots never run under it.
  readonly property real fingerprintReserve: fingerprintConfigured ? Math.round(fingerprintIcon.implicitWidth + 12) : 0
  // Shrink the dots to fit once the password outgrows the field, so every
  // keystroke stays visible — otherwise long passwords clip with no feedback.
  readonly property real passwordDotScale: dotMetrics.advanceWidth > 0
    ? Math.min(1, (passwordInput.width - 4) / dotMetrics.advanceWidth)
    : 1
  readonly property bool showPasswordCursor: inputEnabled && !authenticatingPassword && !powerBusy && failureMessage.length === 0
  readonly property bool errorState: failureMessage.length > 0
  readonly property var activeBorderSpec: Border.surfaceSpec("lock", "border-active", Commons.Color.lock.borderActive, root.outlineThickness, "border-alpha")
  readonly property var inputBorderSpec: errorState
    ? Border.surfaceSpec("lock", "border-error", Commons.Color.lock.borderError, root.outlineThickness, "border-alpha")
    : activeBorderSpec
  readonly property int powerMargin: 24

  // A video wallpaper shows its still poster: nothing plays behind the lock.
  readonly property bool video: Util.isVideoPath(root.backgroundPath)

  signal submitPassword(string password)
  signal passwordTextEdited(string password)
  signal clearFailureRequested()
  signal wakeRequested()
  signal armPowerRequested(string action)
  signal powerRequested(string action)

  function forcePasswordFocus() {
    passwordInput.forceActiveFocus()
  }

  function clearPassword() {
    passwordTextEdited("")
  }

  // Waking a DPMS-blanked display can stall the compositor for seconds while
  // the monitor modesets, so the wake key's release arrives late and client-side
  // key repeat floods the field with that character. A held key has no business
  // typing a password; only holding Backspace/Delete to clear stays useful.
  function dropsAutoRepeat(key) {
    return key !== Qt.Key_Backspace && key !== Qt.Key_Delete
  }

  // A stray click must not take the machine down, and the keyboard is the
  // password's: the first click arms a button, which asks for its
  // confirmation, and only a second click on the same button after a brief
  // dwell acts (so a habitual double-click cannot confirm at once). Clicking or
  // typing anywhere else disarms it. A click on a dark display, or in the
  // moment after it lit, only wakes.
  function requestPower(action) {
    if (!inputEnabled || powerBusy || authenticatingPassword) return
    wakeRequested()
    if (displayBlanked || Date.now() - litAtMs < wakeGraceMs) return
    if (armedPowerAction === action) {
      if (Date.now() - armedAtMs < armDwellMs) return
      powerRequested(action)
    } else {
      armPowerRequested(action)
    }
  }

  function disarmPower() {
    if (armedPowerAction.length > 0) armPowerRequested("")
  }

  function syncPasswordText() {
    if (passwordInput.text === passwordText) return
    syncingPasswordText = true
    passwordInput.text = passwordText
    syncingPasswordText = false
  }

  // The field loses focus while a password is checked (it is disabled then),
  // and forcing focus onto it would not stick until the check ends.
  function restorePasswordFocus() {
    if (inputEnabled && passwordInput.enabled && !passwordInput.activeFocus) forcePasswordFocus()
  }

  onPasswordTextChanged: syncPasswordText()
  // Shake on a wrong password, not on initial construction or reset to 0.
  onFailedAttemptsChanged: {
    if (!viewReady) return
    if (failedAttempts > 0 && !Style.reduceMotion) {
      shakeAnimation.restart()
    } else {
      shakeAnimation.stop()
      shakeTransform.x = 0
    }
  }
  onDisplayBlankedChanged: {
    if (!displayBlanked) litAtMs = Date.now()
  }
  onArmedPowerActionChanged: {
    armedAtMs = armedPowerAction.length > 0 ? Date.now() : 0
  }
  onInputEnabledChanged: {
    disarmPower()
    if (inputEnabled) Qt.callLater(forcePasswordFocus)
  }

  // A VT switch, which the NVIDIA driver forces around every suspend, takes the
  // keyboard away and Qt drops the field's focus with it. Nothing gives it back
  // when the keyboard returns, so typing went nowhere until the field was clicked.
  Window.onActiveFocusItemChanged: Qt.callLater(restorePasswordFocus)
  Component.onCompleted: {
    viewReady = true
    if (armedPowerAction.length > 0) armedAtMs = Date.now()
    syncPasswordText()
    if (inputEnabled) Qt.callLater(forcePasswordFocus)
  }

  // Measures the masked password at full size; passwordDotScale compares this
  // against the field width to decide how far the dots must shrink to fit.
  TextMetrics {
    id: dotMetrics
    font.family: Style.font.family
    font.pixelSize: root.passwordDotFontSize
    font.letterSpacing: root.passwordDotLetterSpacing
    text: "●".repeat(passwordInput.text.length)
  }

  Rectangle {
    anchors.fill: parent
    color: Commons.Color.background

    BackgroundMedia {
      id: wallpaper
      objectName: "lockWallpaper"
      anchors.fill: parent
      path: root.loadBackground ? (root.video ? root.videoPosterPath : root.backgroundPath) : ""
      version: root.backgroundVersion
      versionPrefix: root.backgroundVersionPrefix
      // Decode only once sized, at the lock's own size: an unsized first
      // request decoded the file at its native resolution, then again once
      // sized. That size is what the lock service keeps decoded ahead of the
      // lock, so the first frame has the wallpaper.
      cached: true
      constrainDecode: true
      decodeSize: root.wallpaperDecodeSize.width > 0 && root.wallpaperDecodeSize.height > 0
        ? root.wallpaperDecodeSize
        : Qt.size(width, height)
    }

    MultiEffect {
      anchors.fill: wallpaper
      source: wallpaper
      autoPaddingEnabled: false
      blurEnabled: root.loadBackground && wallpaper.ready
      blur: 1.0
      blurMax: 128
      blurMultiplier: 1.25
      contrast: -0.08
    }

    MouseArea {
      property var lastHoverPosition: null

      anchors.fill: parent
      hoverEnabled: true
      onClicked: { root.disarmPower(); root.wakeRequested(); root.forcePasswordFocus() }
      onExited: lastHoverPosition = null
      onPositionChanged: function(mouse) {
        var previous = lastHoverPosition
        lastHoverPosition = Qt.point(mouse.x, mouse.y)
        if (previous && (previous.x !== mouse.x || previous.y !== mouse.y)) root.wakeRequested()
      }
    }

    BorderSurface {
      id: inputField
      width: root.fieldWidth
      height: root.fieldHeight
      anchors.centerIn: parent
      color: Commons.Color.lock.background
      borderSpec: root.inputBorderSpec
      radius: Style.cornerRadius
      clip: true

      transform: Translate {
        id: shakeTransform

        // A head shaking no: four swings that die down, 250ms in all.
        SequentialAnimation on x {
          id: shakeAnimation
          running: false
          NumberAnimation { to: -14; duration: Style.duration(45); easing.type: Easing.OutQuad }
          NumberAnimation { to: 12; duration: Style.duration(65); easing.type: Easing.InOutSine }
          NumberAnimation { to: -8; duration: Style.duration(55); easing.type: Easing.InOutSine }
          NumberAnimation { to: 4; duration: Style.duration(45); easing.type: Easing.InOutSine }
          NumberAnimation { to: 0; duration: Style.duration(40); easing.type: Easing.OutQuad }
        }
      }

      TextInput {
        id: passwordInput
        anchors.fill: parent
        anchors.topMargin: inputField.borderTop
        // Reserve the fingerprint icon's width on both sides so the centered
        // dots stay symmetric and never slide under the icon as they grow.
        anchors.rightMargin: inputField.borderRight + 18 + root.fingerprintReserve
        anchors.bottomMargin: inputField.borderBottom
        anchors.leftMargin: inputField.borderLeft + 18 + root.fingerprintReserve
        verticalAlignment: TextInput.AlignVCenter
        horizontalAlignment: TextInput.AlignHCenter
        activeFocusOnPress: true
        clip: true
        enabled: root.inputEnabled && !root.authenticatingPassword && !root.powerBusy
        readOnly: root.authenticatingPassword || root.powerBusy
        echoMode: TextInput.Password
        passwordCharacter: "\u25CF"
        passwordMaskDelay: 0
        color: Commons.Color.lock.text
        selectionColor: Commons.Color.lock.selection
        selectedTextColor: Commons.Color.lock.text
        font.family: Style.font.family
        font.pixelSize: text.length > 0 ? Math.max(1, Math.floor(root.passwordDotFontSize * root.passwordDotScale)) : root.fieldFontSize
        font.letterSpacing: text.length > 0 ? root.passwordDotLetterSpacing * root.passwordDotScale : 0
        cursorVisible: activeFocus && root.showPasswordCursor && text.length > 0
        cursorDelegate: Rectangle {
          width: 2
          color: Commons.Color.lock.text
          visible: passwordInput.cursorVisible
        }

        // Leaves the press to the field; a tap into it disarms like any other.
        TapHandler {
          onTapped: root.disarmPower()
        }

        onTextChanged: {
          if (root.syncingPasswordText) return
          root.passwordTextEdited(text)
          if (text.length > 0) {
            root.wakeRequested()
          }
          if (text.length > 0 && root.failureMessage.length > 0) root.clearFailureRequested()
        }

        onAccepted: {
          var submitted = root.passwordText
          root.passwordTextEdited("")
          if (submitted.length > 0) root.submitPassword(submitted)
        }

        Keys.onPressed: function(event) {
          root.wakeRequested()
          root.disarmPower()
          if (event.isAutoRepeat && root.dropsAutoRepeat(event.key)) {
            event.accepted = true
            return
          }
          if (event.key === Qt.Key_Escape || (event.modifiers & Qt.ControlModifier && event.key === Qt.Key_U)) {
            root.passwordTextEdited("")
            event.accepted = true
          }
        }
      }

      Text {
        textFormat: Text.PlainText
        anchors.fill: passwordInput
        text: root.authenticatingPassword ? Commons.I18n.t("lock.checking") : (root.failureMessage.length > 0 ? root.failureMessage : root.placeholderText)
        visible: passwordInput.text.length === 0
        color: root.authenticatingPassword ? Commons.Color.lock.text : (root.failureMessage.length > 0 ? Commons.Color.lock.textError : Commons.Color.lock.placeholder)
        font.family: Style.font.family
        font.pixelSize: root.fieldFontSize
        font.italic: !root.authenticatingPassword && root.failureMessage.length > 0
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
      }

      // Fingerprint hint pinned inside the field's right edge when a sensor is
      // enrolled, so the user knows they can touch to unlock instead of typing.
      // Matches hyprlock, which draws its fingerprint icon in the same spot.
      // A reader the shell cannot reach crosses out rather than disappears, so
      // it stops inviting touches that can never unlock.
      Text {
        id: fingerprintIcon
        objectName: "fingerprintIndicator"
        textFormat: Text.PlainText
        anchors.right: parent.right
        anchors.rightMargin: inputField.borderRight + 18
        anchors.verticalCenter: parent.verticalCenter
        visible: root.fingerprintConfigured
        text: root.fingerprintUnavailable ? "󰺱" : "󰈷"
        color: root.fingerprintUnavailable ? Commons.Color.lock.textError : Commons.Color.lock.placeholder
        font.family: Style.font.family
        font.pixelSize: Math.round(root.fieldFontSize * 1.1)
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
      }
    }

    // The crossed-out icon has no meaning to a user who has never seen it — it
    // is not intuitive that it signals a broken reader — so the words carry the
    // explanation and the icon only reinforces it.
    Text {
      objectName: "fingerprintUnavailableNotice"
      textFormat: Text.PlainText
      anchors.top: inputField.bottom
      anchors.topMargin: 18
      anchors.horizontalCenter: inputField.horizontalCenter
      visible: root.fingerprintConfigured && root.fingerprintUnavailable
      text: Commons.I18n.t("lock.fingerprintUnavailable")
      color: Commons.Color.lock.textError
      font.family: Style.font.family
      font.pixelSize: Style.font.heading
      font.italic: true
      horizontalAlignment: Text.AlignHCenter
    }

    // Suspend, reboot and shut down without unlocking, as every login screen
    // offers: whoever is at the machine holds its power button anyway. Styled
    // as the password field so both read as the same material; the armed one
    // takes the field's active border and asks for its confirming click.
    Row {
      objectName: "powerButtons"
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      anchors.rightMargin: root.powerMargin
      anchors.bottomMargin: root.powerMargin
      spacing: 12
      enabled: root.inputEnabled && !root.powerBusy && !root.authenticatingPassword

      PowerButton {
        objectName: "suspendButton"
        visible: root.suspendAvailable
        action: "suspend"
        glyph: "󰒲"
        label: Commons.I18n.t("lock.suspend")
        confirmLabel: Commons.I18n.t("lock.suspendConfirm")
      }

      PowerButton {
        objectName: "rebootButton"
        action: "reboot"
        glyph: "󰜉"
        label: Commons.I18n.t("lock.reboot")
        confirmLabel: Commons.I18n.t("lock.rebootConfirm")
      }

      PowerButton {
        objectName: "shutdownButton"
        action: "shutdown"
        glyph: "󰐥"
        label: Commons.I18n.t("lock.shutdown")
        confirmLabel: Commons.I18n.t("lock.shutdownConfirm")
      }
    }
  }

  component PowerButton: BorderSurface {
    id: button

    required property string action
    required property string glyph
    required property string label
    required property string confirmLabel

    readonly property bool armed: root.armedPowerAction === action
    readonly property bool hot: buttonMouse.containsMouse
    readonly property color contentColor: armed || hot ? Commons.Color.lock.text : Commons.Color.lock.placeholder

    implicitWidth: content.implicitWidth + contentLeftInset + contentRightInset
    implicitHeight: content.implicitHeight + contentTopInset + contentBottomInset
    topPadding: 12
    bottomPadding: 12
    leftPadding: 16
    rightPadding: 16
    radius: Style.cornerRadius
    color: Commons.Color.lock.background
    // The resting border is painted transparent at the active one's widths,
    // so arming changes nothing but the colour.
    readonly property var restingBorderSpec: {
      var w = root.activeBorderSpec.widths
      return Border.flat("transparent", [w.top, w.right, w.bottom, w.left].join(" "))
    }
    borderSpec: armed ? root.activeBorderSpec : restingBorderSpec

    TextMetrics {
      id: labelMetrics
      font.family: Style.font.family
      font.pixelSize: Style.font.title
      text: button.label
    }

    TextMetrics {
      id: confirmMetrics
      font.family: Style.font.family
      font.pixelSize: Style.font.title
      font.bold: true
      text: button.confirmLabel
    }

    Row {
      id: content
      anchors.centerIn: parent
      anchors.horizontalCenterOffset: (button.contentLeftInset - button.contentRightInset) / 2
      anchors.verticalCenterOffset: (button.contentTopInset - button.contentBottomInset) / 2
      spacing: 8

      Text {
        textFormat: Text.PlainText
        text: button.glyph
        color: button.contentColor
        font.family: Style.font.family
        font.pixelSize: Style.font.iconLarge
        anchors.verticalCenter: parent.verticalCenter
      }

      Text {
        textFormat: Text.PlainText
        text: button.armed ? button.confirmLabel : button.label
        width: Math.ceil(Math.max(labelMetrics.advanceWidth, labelMetrics.boundingRect.width, confirmMetrics.advanceWidth, confirmMetrics.boundingRect.width))
        horizontalAlignment: Text.AlignHCenter
        color: button.contentColor
        font.family: Style.font.family
        font.pixelSize: Style.font.title
        font.bold: button.armed
        anchors.verticalCenter: parent.verticalCenter
      }
    }

    MouseArea {
      id: buttonMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      // Hover stops here, so the pointer over a button counts as activity
      // the same as over the background.
      property var lastHoverPosition: null
      onExited: lastHoverPosition = null
      onPositionChanged: function(mouse) {
        var previous = lastHoverPosition
        lastHoverPosition = Qt.point(mouse.x, mouse.y)
        if (previous && (previous.x !== mouse.x || previous.y !== mouse.y)) root.wakeRequested()
      }
      onClicked: root.requestPower(button.action)
    }
  }
}
