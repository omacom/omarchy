import QtQuick
import qs.Commons
import qs.Commons as Commons
import "../../../default/splash/ui" as SplashUi

// Session lock view sharing the boot splash and login screen look:
// solid theme background, centered five-band Omarchy wordmark, compact
// password box 40px underneath with padlock, reveal-password eye, and
// bottom-right layout switcher — plus lock-screen fingerprint feedback,
// wrong-password shake, and PAM checking progress.
Item {
  id: root

  property bool fingerprintConfigured: false
  property bool fingerprintUnavailable: false
  property bool authenticatingPassword: false
  property string failureMessage: ""
  property int failedAttempts: 0
  property bool inputEnabled: true
  property string passwordText: ""
  property bool passwordRevealed: false
  property bool passwordRevealHeld: false
  property string layoutLabel: ""
  property int layoutCount: 1
  property int layoutIndex: 0
  property bool syncingPasswordText: false
  property bool viewReady: false
  property real authProgress: 0

  readonly property int fieldWidth: 286
  readonly property int fieldHeight: 48
  readonly property int passwordDotFontSize: 13
  readonly property real passwordDotLetterSpacing: 4
  readonly property string monoFamily: mono.status === FontLoader.Ready ? mono.name : Style.font.family
  // Space inside the right edge reserved for the reveal-password eye toggle.
  readonly property real eyeReserve: eye.anchors.rightMargin + eye.width + 8
  // Shrink the dots to fit once the password outgrows the field, so every
  // keystroke stays visible — otherwise long passwords clip with no feedback.
  readonly property real passwordDotScale: dotMetrics.advanceWidth > 0
    ? Math.min(1, (passwordInput.width - 4) / dotMetrics.advanceWidth)
    : 1
  readonly property bool showPasswordCursor: inputEnabled && !authenticatingPassword && passwordRevealed
  readonly property bool errorState: failureMessage.length > 0
  readonly property color fieldColor: errorState ? Commons.Color.splashError : Commons.Color.splashForeground

  signal submitPassword(string password)
  signal passwordTextEdited(string password)
  signal clearFailureRequested()
  signal wakeRequested()
  signal revealRequested(bool shown, bool held)
  signal revealTouched()
  signal nextLayoutRequested()

  function forcePasswordFocus() {
    passwordInput.forceActiveFocus()
  }

  function clearPassword() {
    passwordTextEdited("")
  }

  function setReveal(shown, held) {
    var active = !!shown && !authenticatingPassword
    revealRequested(active, !!held && active)
  }

  function toggleReveal() {
    setReveal(!passwordRevealed, false)
  }

  // Waking a DPMS-blanked display can stall the compositor for seconds while
  // the monitor modesets, so the wake key's release arrives late and client-side
  // key repeat floods the field with that character. A held key has no business
  // typing a password; only holding Backspace/Delete to clear stays useful.
  function dropsAutoRepeat(key) {
    return key !== Qt.Key_Backspace && key !== Qt.Key_Delete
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
  onAuthenticatingPasswordChanged: {
    if (authenticatingPassword) {
      pointerArea.moved = false
      if (Style.reduceMotion) {
        authProgressAnimation.stop()
        authProgress = 0.5
      } else {
        authProgress = 0
        authProgressAnimation.restart()
      }
    } else {
      authProgressAnimation.stop()
      authProgress = 0
      if (inputEnabled) Qt.callLater(forcePasswordFocus)
    }
  }
  onInputEnabledChanged: {
    if (inputEnabled) Qt.callLater(forcePasswordFocus)
  }

  // A VT switch, which the NVIDIA driver forces around every suspend, takes the
  // keyboard away and Qt drops the field's focus with it. Clear any held Alt+F8
  // reveal on focus loss (its key release will never arrive from another VT)
  // before restoring focus once the keyboard returns.
  Window.onActiveFocusItemChanged: {
    if (root.passwordRevealHeld && !passwordInput.activeFocus) root.setReveal(false, false)
    Qt.callLater(restorePasswordFocus)
  }
  Component.onCompleted: {
    viewReady = true
    syncPasswordText()
    if (inputEnabled) Qt.callLater(forcePasswordFocus)
  }

  // The same monospace face the boot splash and login screen use.
  FontLoader {
    id: mono
    source: "file:///usr/share/fonts/noto/NotoSansMono-Regular.ttf"
  }

  // Measures the masked password at full size; passwordDotScale compares this
  // against the field width to decide how far the dots must shrink to fit.
  TextMetrics {
    id: dotMetrics
    font.family: root.monoFamily
    font.pixelSize: root.passwordDotFontSize
    font.letterSpacing: root.passwordDotLetterSpacing
    text: "\u25CF".repeat(passwordInput.text.length)
  }

  NumberAnimation {
    id: authProgressAnimation
    target: root
    property: "authProgress"
    from: 0
    to: 0.7
    duration: Style.duration(1500)
    easing.type: Easing.OutQuad
  }

  Rectangle {
    anchors.fill: parent
    color: Commons.Color.splashBackground

    // Hide the cursor until the pointer moves while the field is up (for the
    // eye and layout buttons), matching Splash.qml.
    MouseArea {
      id: pointerArea

      property point last: Qt.point(NaN, NaN)
      property bool moved: false

      anchors.fill: parent
      hoverEnabled: true
      cursorShape: !root.authenticatingPassword && moved ? Qt.ArrowCursor : Qt.BlankCursor
      onPositionChanged: function(mouse) {
        if (!root.authenticatingPassword && !isNaN(last.x) && (mouse.x !== last.x || mouse.y !== last.y)) {
          moved = true
        }
        last = Qt.point(mouse.x, mouse.y)
        root.wakeRequested()
      }
      onClicked: {
        root.wakeRequested()
        root.forcePasswordFocus()
      }
    }

    SplashUi.Logo {
      id: logo
      objectName: "lockLogo"
      anchors.centerIn: parent
      // Narrower than the logo on a portrait screen at scale 2.
      width: Math.min(810, parent.width - 80)
      height: width * 19 / 81
      color: Commons.Color.splashAccent
    }

    Item {
      id: fieldGroup
      visible: !root.authenticatingPassword
      width: root.fieldWidth
      height: root.fieldHeight
      x: (parent.width - width) / 2
      y: logo.y + logo.height + 40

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

      SplashUi.Lock {
        anchors.right: inputField.left
        anchors.rightMargin: 15
        anchors.verticalCenter: inputField.verticalCenter
        height: inputField.height * 0.8
        color: root.fieldColor
        cutout: Commons.Color.splashBackground
      }

      Rectangle {
        id: inputField
        objectName: "lockInputField"
        anchors.fill: parent
        color: Qt.rgba(0, 0, 0, 0.05)
        border.width: 2
        border.color: root.fieldColor

        TextInput {
          id: passwordInput
          objectName: "lockPasswordInput"
          anchors.top: parent.top
          anchors.bottom: parent.bottom
          anchors.left: parent.left
          anchors.leftMargin: 18
          anchors.right: eye.left
          anchors.rightMargin: 8
          verticalAlignment: TextInput.AlignVCenter
          horizontalAlignment: TextInput.AlignLeft
          activeFocusOnPress: true
          clip: true
          enabled: root.inputEnabled && !root.authenticatingPassword
          readOnly: root.authenticatingPassword
          echoMode: root.passwordRevealed ? TextInput.Normal : TextInput.Password
          passwordCharacter: "\u25CF"
          passwordMaskDelay: 0
          color: Commons.Color.splashForeground
          selectionColor: Util.alpha(Commons.Color.splashAccent, 0.35)
          selectedTextColor: Commons.Color.splashForeground
          font.family: root.monoFamily
          font.pixelSize: root.passwordRevealed
            ? 20
            : Math.max(1, Math.floor(root.passwordDotFontSize * root.passwordDotScale))
          font.letterSpacing: root.passwordRevealed
            ? 0
            : root.passwordDotLetterSpacing * root.passwordDotScale
          cursorVisible: activeFocus && root.showPasswordCursor
          cursorDelegate: Rectangle {
            width: 2
            color: Commons.Color.splashForeground
            visible: passwordInput.cursorVisible
          }

          onActiveFocusChanged: {
            if (!activeFocus && root.passwordRevealHeld) root.setReveal(false, false)
          }

          onTextChanged: {
            if (!root.syncingPasswordText) {
              pointerArea.moved = false
              root.passwordTextEdited(text)
              root.revealTouched()
            }
            if (text.length > 0) {
              root.wakeRequested()
            }
            if (text.length > 0 && root.failureMessage.length > 0) root.clearFailureRequested()
          }

          onAccepted: {
            var submitted = root.passwordText
            root.setReveal(false, false)
            root.passwordTextEdited("")
            if (submitted.length > 0) root.submitPassword(submitted)
          }

          Keys.onReleased: function(event) {
            if (event.key === Qt.Key_F8 && !event.isAutoRepeat && root.passwordRevealHeld) {
              root.setReveal(false, false)
              event.accepted = true
            }
          }

          Keys.onPressed: function(event) {
            root.wakeRequested()
            if (event.isAutoRepeat && root.dropsAutoRepeat(event.key)) {
              event.accepted = true
              return
            }

            var extraModifiers = event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier)
            var backtab = event.key === Qt.Key_Backtab || (event.key === Qt.Key_Tab && (event.modifiers & Qt.ShiftModifier))
            if (backtab && !extraModifiers) {
              if (!event.isAutoRepeat && root.layoutCount > 1) {
                root.nextLayoutRequested()
                root.revealTouched()
              }
              event.accepted = true
              return
            }
            if (event.key === Qt.Key_Tab && !extraModifiers) {
              if (!event.isAutoRepeat) root.toggleReveal()
              event.accepted = true
              return
            }
            if (event.key === Qt.Key_F8 && (event.modifiers & Qt.AltModifier)) {
              root.setReveal(true, true)
              event.accepted = true
              return
            }
            if (event.key === Qt.Key_Escape
                || ((event.modifiers & Qt.ControlModifier)
                    && (event.key === Qt.Key_U || event.key === Qt.Key_W
                        || event.key === Qt.Key_C || event.key === Qt.Key_D))) {
              root.passwordTextEdited("")
              root.revealTouched()
              event.accepted = true
            }
          }
        }

        SplashUi.Eye {
          id: eye
          objectName: "lockPasswordEye"
          anchors.right: parent.right
          anchors.rightMargin: 16
          anchors.verticalCenter: parent.verticalCenter
          height: 14
          color: root.fieldColor
          // The field's own shade, over which it is drawn.
          cutout: Qt.tint(Commons.Color.splashBackground, Qt.rgba(0, 0, 0, 0.05))
          crossed: !root.passwordRevealed

          MouseArea {
            anchors.fill: parent
            anchors.margins: -8
            cursorShape: Qt.PointingHandCursor
            onClicked: {
              root.wakeRequested()
              root.toggleReveal()
              root.forcePasswordFocus()
            }
          }
        }
      }

      // Fingerprint hint pinned outside the field's right edge when a sensor is
      // enrolled, mirroring the padlock on the left so the compact splash field
      // stays uncluttered and long passwords never slide underneath it.
      // A reader the shell cannot reach crosses out rather than disappears, so
      // it stops inviting touches that can never unlock.
      Text {
        id: fingerprintIcon
        objectName: "fingerprintIndicator"
        textFormat: Text.PlainText
        anchors.left: inputField.right
        anchors.leftMargin: 15
        anchors.verticalCenter: inputField.verticalCenter
        visible: root.fingerprintConfigured
        text: root.fingerprintUnavailable ? "󰺱" : "󰈷"
        color: root.fingerprintUnavailable
          ? Commons.Color.splashError
          : Util.alpha(Commons.Color.splashForeground, 0.72)
        font.family: Style.font.family
        font.pixelSize: Math.round(inputField.height * 0.62)
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
      }
    }

    Rectangle {
      id: progressBar
      objectName: "lockProgressBar"
      visible: root.authenticatingPassword
      width: 300
      height: 10
      x: (parent.width - width) / 2
      y: fieldGroup.y + (fieldGroup.height - height) / 2
      color: Qt.tint(Commons.Color.splashBackground, Qt.alpha(Commons.Color.splashForeground, 0.1))

      Rectangle {
        width: Math.max(1, Math.round(parent.width * root.authProgress))
        height: parent.height
        color: Commons.Color.splashForeground
      }
    }

    Column {
      id: notices
      x: (parent.width - width) / 2
      y: fieldGroup.y + fieldGroup.height + 24
      width: Math.min(Math.max(failureNotice.implicitWidth, fingerprintUnavailableNotice.implicitWidth), parent.width - 80)
      spacing: 8

      Text {
        id: failureNotice
        objectName: "lockFailureNotice"
        textFormat: Text.PlainText
        width: parent.width
        visible: !root.authenticatingPassword && root.failureMessage.length > 0
        text: root.failureMessage
        color: Commons.Color.splashError
        font.family: root.monoFamily
        font.pixelSize: 16
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
      }

      // The crossed-out icon has no meaning to a user who has never seen it — it
      // is not intuitive that it signals a broken reader — so the words carry the
      // explanation and the icon only reinforces it.
      Text {
        id: fingerprintUnavailableNotice
        objectName: "fingerprintUnavailableNotice"
        textFormat: Text.PlainText
        width: parent.width
        visible: root.fingerprintConfigured && root.fingerprintUnavailable
        text: Commons.I18n.t("lock.fingerprintUnavailable")
        color: Commons.Color.splashError
        font.family: root.monoFamily
        font.pixelSize: 16
        font.italic: true
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
      }
    }

    // The layout the password is typed in, while there is another to switch to,
    // which a click, tap or Shift+Tab does — matching Splash.qml.
    Item {
      id: layoutIndicator
      objectName: "lockLayoutIndicator"
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      anchors.margins: 32
      width: layoutToggle.width
      height: layoutToggle.height
      visible: !root.authenticatingPassword && root.layoutCount > 1 && root.layoutLabel.length > 0

      property color tint: Commons.Color.splashForeground

      ColorAnimation {
        id: layoutFlash
        target: layoutIndicator
        property: "tint"
        from: Commons.Color.splashAccent
        to: Commons.Color.splashForeground
        duration: Style.duration(250)
        easing.type: Easing.OutQuad
      }

      Connections {
        target: root
        function onLayoutIndexChanged() {
          if (layoutIndicator.visible && !Style.reduceMotion) layoutFlash.restart()
        }
      }

      Row {
        id: layoutToggle
        spacing: 10

        Text {
          textFormat: Text.PlainText
          anchors.verticalCenter: parent.verticalCenter
          text: root.layoutLabel
          font.family: root.monoFamily
          font.pixelSize: 16
          color: layoutIndicator.tint
        }

        SplashUi.Keyboard {
          anchors.verticalCenter: parent.verticalCenter
          height: 14
          color: layoutIndicator.tint
        }
      }

      MouseArea {
        anchors.fill: parent
        anchors.margins: -8
        cursorShape: Qt.PointingHandCursor
        onClicked: {
          root.wakeRequested()
          root.nextLayoutRequested()
          root.revealTouched()
          root.forcePasswordFocus()
        }
      }
    }
  }
}
