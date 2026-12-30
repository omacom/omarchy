import QtQuick
import QtQuick.Effects
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Item {
  id: root

  // Right-to-left languages read the lock screen mirrored.
  LayoutMirroring.enabled: Commons.I18n.rightToLeft
  LayoutMirroring.childrenInherit: true

  property string backgroundPath: ""
  property string videoPosterPath: ""
  property int backgroundVersion: 0
  property string backgroundVersionPrefix: "v"
  property size wallpaperDecodeSize: Qt.size(0, 0)
  property bool fingerprintConfigured: false
  property bool fingerprintUnavailable: false
  property bool fingerprintReady: false
  // The reader has a finger and is matching it.
  property bool fingerprintScanning: false
  // The reader has just rejected a finger.
  property bool fingerprintRejected: false
  // Goes up by one with each rejected finger.
  property int fingerprintRejectCount: 0
  property bool authenticatingPassword: false
  // PAM asked something after the password (Service.qml): the field takes
  // the answer, in the clear when PAM says so, with the prompt as placeholder.
  property bool awaitingResponse: false
  property string promptMessage: ""
  property bool responseVisible: false
  // What PAM said without asking, under the field.
  property string conversationMessage: ""
  property bool conversationError: false
  property string failureMessage: ""
  property int failedAttempts: 0
  property bool inputEnabled: true
  property bool loadBackground: true
  property string passwordText: ""
  property bool syncingPasswordText: false
  property bool viewReady: false
  property date now: new Date()
  property string timeFormat: ""

  // shell.json's lock. "clock" has a large clock over the field, "corner" a
  // small one in the corner, and "splash" looks like the drive unlock screen.
  // "theme" is a theme's own: the field where position and offset put it, with
  // what widgets lists around it. Anything else is the field alone.
  property var config: ({})
  property var shades: null
  readonly property string layout: String(config.layout || "")
  readonly property bool splash: layout === "splash"
  readonly property bool cornerClock: layout === "corner"
  readonly property bool themed: layout === "theme"

  readonly property string placeholderText: Commons.I18n.t("lock.enterPassword")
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
  readonly property bool answering: !authenticatingPassword || awaitingResponse
  readonly property bool masked: !(awaitingResponse && responseVisible)
  // A prompt the field can't fit shows whole under it.
  readonly property bool promptCut: awaitingResponse && (promptMetrics.advanceWidth > passwordInput.width || promptLine !== promptMessage)
  readonly property string promptLine: promptMessage.split("\n").pop()
  readonly property bool showPasswordCursor: inputEnabled && answering && failureMessage.length === 0
  // Either way of unlocking is being checked: the field says so in place of
  // its prompt, so a touch of the reader reads as taken, like a typed password.
  readonly property bool checking: !answering || fingerprintScanning
  readonly property bool errorState: failureMessage.length > 0
  readonly property var inputBorderSpec: errorState
    ? Border.surfaceSpec("lock", "border-error", Commons.Color.lock.borderError, root.outlineThickness, "border-alpha")
    : Border.surfaceSpec("lock", "border-active", Commons.Color.lock.borderActive, root.outlineThickness, "border-alpha")

  // A video wallpaper shows its still poster: nothing plays behind the lock.
  readonly property bool video: Util.isVideoPath(root.backgroundPath)

  signal submitPassword(string password)
  signal cancelRequested()
  signal passwordTextEdited(string password)
  signal clearFailureRequested()
  signal wakeRequested()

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

  // The prompt and as many of the message's last lines as fit in `rows`, with
  // about `columns` characters to a row before a line wraps.
  function latestLines(prompt, message, rows, columns) {
    var taken = line => Math.max(1, Math.ceil(line.length / columns))
    var asked = prompt === "" ? [] : prompt.split("\n")
    var lines = message === "" ? [] : message.split("\n")
    var left = asked.reduce((sum, line) => sum - taken(line), rows)
    var first = lines.length
    while (first > 0 && (left -= taken(lines[first - 1])) >= 0) first--
    return asked.concat(lines.slice(Math.min(first, lines.length - 1))).join("\n")
  }

  // Qt sends a text field its key repeats as fresh presses, each right after a
  // release of its own. Enter is told apart by that, so holding it answers one
  // prompt and not the next one too.
  property double enterReleasedAtMs: 0

  function isEnter(key) {
    return key === Qt.Key_Return || key === Qt.Key_Enter
  }

  function enterHeld(key, atMs) {
    return isEnter(key) && atMs - enterReleasedAtMs < 10
  }

  function syncPasswordText() {
    if (passwordInput.text === passwordText) return
    syncingPasswordText = true
    passwordInput.text = passwordText
    syncingPasswordText = false
  }

  // The field stays enabled but read-only while PAM works on an answer, so
  // Escape still reaches it to cancel.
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
  onInputEnabledChanged: {
    if (inputEnabled) Qt.callLater(forcePasswordFocus)
  }
  onAwaitingResponseChanged: {
    if (awaitingResponse) Qt.callLater(restorePasswordFocus)
  }

  // A VT switch, which the NVIDIA driver forces around every suspend, takes the
  // keyboard away and Qt drops the field's focus with it. Nothing gives it back
  // when the keyboard returns, so typing went nowhere until the field was clicked.
  Window.onActiveFocusItemChanged: Qt.callLater(restorePasswordFocus)
  Component.onCompleted: {
    viewReady = true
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

  TextMetrics {
    id: promptMetrics
    font.family: Style.font.family
    font.pixelSize: root.fieldFontSize
    text: root.promptLine
  }

  Rectangle {
    anchors.fill: parent
    color: root.splash ? Commons.Color.splashBackground : Commons.Color.background

    BackgroundMedia {
      id: wallpaper
      objectName: "lockWallpaper"
      anchors.fill: parent
      path: root.loadBackground && !root.splash ? (root.video ? root.videoPosterPath : root.backgroundPath) : ""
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
      blurEnabled: root.loadBackground && wallpaper.ready && root.config.blur !== false
      blur: 1.0
      blurMax: 128
      blurMultiplier: 1.25
      contrast: -0.08
    }

    Loader {
      id: mark
      objectName: "lockMark"
      transformOrigin: Item.Top
      scale: item ? Util.clamp((inputField.y - 16) / Math.max(1, item.markBottom), 0, 1) : 1
      anchors.fill: parent
      active: root.splash && root.loadBackground
      source: Util.fileUrl(Quickshell.env("OMARCHY_PATH") + "/default/splash/ui/Mark.qml")
      onLoaded: {
        item.asynchronous = true
        // Each new theme replaces the picture at the same path.
        item.picturePath = Qt.binding(() => Util.fileUrl(Commons.Color.currentThemePath + "/splash/unlock.png") + "?v=" + Commons.Color.themeRevision)
        item.color = Qt.binding(() => Commons.Color.splashAccent)
      }
    }

    Column {
      objectName: "lockClock"
      readonly property real screenSize: Math.min(root.width, root.height)

      visible: root.cornerClock || root.layout === "clock"
      readonly property int margin: Math.round(screenSize * 0.05)
      x: !root.cornerClock ? Math.round((root.width - width) / 2) : Commons.I18n.rightToLeft ? root.width - width - margin : margin
      y: root.cornerClock ? root.height - height - margin : Math.round(root.height / 4 - height / 2)

      // Keeps the text readable on any wallpaper, blurred or not.
      layer.enabled: visible
      layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: Commons.Color.background
        shadowBlur: 0.6
        shadowOpacity: 0.7
        shadowVerticalOffset: 2
      }

      Text {
        x: !root.cornerClock ? (parent.width - width) / 2 : Commons.I18n.rightToLeft ? parent.width - width : 0
        textFormat: Text.PlainText
        text: root.now.toLocaleDateString(Qt.locale(Commons.I18n.formatLocale), Commons.I18n.t("clock.dayMonthFormat"))
        color: Commons.Color.foreground
        font.family: Style.font.family
        font.pixelSize: Math.round(parent.screenSize * (root.cornerClock ? 0.02 : 0.027))
      }

      Text {
        x: !root.cornerClock ? (parent.width - width) / 2 : Commons.I18n.rightToLeft ? parent.width - width : 0
        textFormat: Text.PlainText
        // As the bar's clock, or else the session's own locale, which Setup >
        // Region > Formats sets.
        text: root.timeFormat ? root.now.toLocaleTimeString(Qt.locale(Commons.I18n.formatLocale), root.timeFormat)
          : root.now.toLocaleTimeString(Qt.locale(), Locale.ShortFormat)
        color: Commons.Color.foreground
        font.family: Style.font.family
        font.pixelSize: Math.round(parent.screenSize * (root.cornerClock ? 0.06 : 0.14))
      }
    }

    PlacedWidgets {
      model: root.themed ? Util.widgetList(root.config.widgets) : []
      now: root.now
      timeFormat: root.timeFormat
      shades: root.shades
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      onClicked: { root.wakeRequested(); root.forcePasswordFocus() }
      onPositionChanged: root.wakeRequested()
    }

    // A sibling keeps the shadow outside the password field's content clip.
    Loader {
      id: inputFieldShadow
      anchors.fill: inputField
      opacity: inputField.opacity
      transform: Translate { x: shakeTransform.x }
      readonly property var spec: Shadow.surfaceSpec("lock")
      active: spec.enabled
      sourceComponent: SurfaceShadow {
        spec: inputFieldShadow.spec
        radius: inputField.radius
        roundingPower: inputField.roundingPower
      }
    }

    BorderSurface {
      id: inputField
      objectName: "lockField"
      // Its place is known once the picture is. It takes typing meanwhile.
      opacity: mark.item && mark.item.loading ? 0 : 1
      width: root.fieldWidth
      height: root.fieldHeight
      readonly property point place: Util.placed(root.themed ? root.config : {}, width, height, parent)
      x: Util.clamp(place.x, 0, parent.width - width)
      // Under the mark, with room below for the fingerprint notice.
      y: Util.clamp(mark.item ? Math.round(mark.item.markBottom + 40) : place.y, 0, parent.height - height - 64)
      // Solid among widgets, so one behind the field never muddles the password.
      color: root.themed ? Util.alpha(Commons.Color.lock.background, 1) : Commons.Color.lock.background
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
        enabled: root.inputEnabled
        readOnly: !root.answering
        echoMode: root.masked ? TextInput.Password : TextInput.Normal
        passwordCharacter: "\u25CF"
        passwordMaskDelay: 0
        color: Commons.Color.lock.text
        selectionColor: Commons.Color.lock.selection
        selectedTextColor: Commons.Color.lock.text
        font.family: Style.font.family
        font.pixelSize: text.length > 0 && root.masked ? Math.max(1, Math.floor(root.passwordDotFontSize * root.passwordDotScale)) : root.fieldFontSize
        font.letterSpacing: text.length > 0 && root.masked ? root.passwordDotLetterSpacing * root.passwordDotScale : 0
        cursorVisible: activeFocus && root.showPasswordCursor && text.length > 0
        cursorDelegate: Rectangle {
          width: 2
          color: Commons.Color.lock.text
          visible: passwordInput.cursorVisible
        }

        onTextChanged: {
          if (!root.syncingPasswordText) root.passwordTextEdited(text)
          if (text.length > 0) {
            root.wakeRequested()
          }
          if (text.length > 0 && root.failureMessage.length > 0) root.clearFailureRequested()
        }

        onAccepted: {
          if (!root.answering) return
          var submitted = root.passwordText
          root.passwordTextEdited("")
          // PAM may ask for Enter alone (touch your key, then press Enter).
          if (submitted.length > 0 || root.awaitingResponse) root.submitPassword(submitted)
        }

        Keys.onReleased: function(event) {
          if (root.isEnter(event.key)) root.enterReleasedAtMs = Date.now()
        }
        Keys.onPressed: function(event) {
          root.wakeRequested()
          if (root.enterHeld(event.key, Date.now()) || (event.isAutoRepeat && root.dropsAutoRepeat(event.key))) {
            event.accepted = true
            return
          }
          // Undo could bring back a secret erased at one prompt in the clear
          // at the next.
          if (event.matches(StandardKey.Undo) || event.matches(StandardKey.Redo)) {
            event.accepted = true
            return
          }
          if (event.key === Qt.Key_Escape && root.authenticatingPassword && passwordInput.text.length === 0) {
            root.cancelRequested()
            event.accepted = true
          } else if (event.key === Qt.Key_Escape || (event.modifiers & Qt.ControlModifier && event.key === Qt.Key_U)) {
            root.passwordTextEdited("")
            event.accepted = true
          }
        }
      }

      Text {
        objectName: "passwordPlaceholder"
        textFormat: Text.PlainText
        anchors.fill: passwordInput
        text: root.checking ? Commons.I18n.t("lock.checking") : (root.awaitingResponse ? root.promptLine : (root.failureMessage.length > 0 ? root.failureMessage : root.placeholderText))
        visible: passwordInput.text.length === 0
        color: root.checking ? Commons.Color.lock.text : (root.failureMessage.length > 0 ? Commons.Color.lock.textError : Commons.Color.lock.placeholder)
        font.family: Style.font.family
        font.pixelSize: root.fieldFontSize
        font.italic: !root.checking && root.failureMessage.length > 0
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
        visible: root.fingerprintConfigured && (root.fingerprintReady || root.fingerprintRejected || root.fingerprintUnavailable)
        text: root.fingerprintUnavailable ? "󰺱" : "󰈷"
        // Red for a reader the shell can't reach, and for a moment after a
        // finger it rejected; bright while it matches one.
        color: root.fingerprintUnavailable || root.fingerprintRejected ? Commons.Color.lock.textError : (root.fingerprintScanning ? Commons.Color.lock.text : Commons.Color.lock.placeholder)
        font.family: Style.font.family
        font.pixelSize: Math.round(root.fieldFontSize * 1.1)
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        // While the reader matches, the icon breathes: the finger was taken
        // and the verdict is on its way. The icon's brighter color carries that
        // on its own where animations are off. A rejection's red moment holds
        // the breath, so the red is seen even when the finger stays on the
        // reader and is matched again at once; the breath resumes after it.
        SequentialAnimation {
          objectName: "fingerprintPulse"
          running: fingerprintIcon.visible && !root.fingerprintUnavailable && root.fingerprintScanning && !root.fingerprintRejected && !Style.reduceMotion
          loops: Animation.Infinite
          NumberAnimation { target: fingerprintIcon; property: "opacity"; to: 0.3; duration: Style.duration(420); easing.type: Easing.InOutQuad }
          NumberAnimation { target: fingerprintIcon; property: "opacity"; to: 1.0; duration: Style.duration(420); easing.type: Easing.InOutQuad }
          // A rejection stops the breath and starts the dip from wherever the
          // breath left the icon; drawing it whole first would flash it.
          onStopped: if (!root.fingerprintRejected) fingerprintIcon.opacity = 1
        }

        // A rejected finger dips the icon once, in red: every wrong finger
        // is seen, not only the lockout. The red alone carries it where
        // animations are off.
        SequentialAnimation {
          id: fingerprintRejectDip
          objectName: "fingerprintRejectDip"
          NumberAnimation { target: fingerprintIcon; property: "opacity"; to: 0.3; duration: Style.duration(120); easing.type: Easing.OutCubic }
          NumberAnimation { target: fingerprintIcon; property: "opacity"; to: 1.0; duration: Style.duration(240); easing.type: Easing.OutCubic }
          onStopped: fingerprintIcon.opacity = 1
        }

        Connections {
          target: root
          function onFingerprintRejectedChanged() {
            if (!root.fingerprintRejected && !fingerprintRejectDip.running) fingerprintIcon.opacity = 1
          }
          function onFingerprintRejectCountChanged() {
            if (!root.viewReady) return
            if (root.fingerprintRejectCount > 0 && root.fingerprintRejected && fingerprintIcon.visible && !root.fingerprintUnavailable && !Style.reduceMotion) {
              fingerprintRejectDip.restart()
            } else {
              fingerprintRejectDip.stop()
              fingerprintIcon.opacity = 1
            }
          }
        }
      }
    }

    // The crossed-out icon has no meaning to a user who has never seen it — it
    // is not intuitive that it signals a broken reader — so the words carry the
    // explanation and the icon only reinforces it.
    Text {
      id: fingerprintUnavailableNotice
      objectName: "fingerprintUnavailableNotice"
      textFormat: Text.PlainText
      anchors.top: inputField.bottom
      anchors.topMargin: 18
      x: Util.clamp(Math.round(inputField.x + (inputField.width - width) / 2), Style.gapsOut, root.width - width - Style.gapsOut)
      visible: root.fingerprintConfigured && root.fingerprintUnavailable
      width: Math.min(implicitWidth, root.width - Style.gapsOut * 2)
      wrapMode: Text.Wrap
      text: Commons.I18n.t("lock.fingerprintUnavailable")
      color: Commons.Color.lock.textError
      font.family: Style.font.family
      font.pixelSize: Style.font.heading
      font.italic: true
      horizontalAlignment: Text.AlignHCenter
    }

    // What PAM said without asking: touch your key, the number to match on
    // your phone, why it refused.
    Text {
      objectName: "conversationMessage"
      textFormat: Text.PlainText
      readonly property Item notice: fingerprintUnavailableNotice.visible ? fingerprintUnavailableNotice : inputField
      readonly property real under: notice.y + notice.height + 18
      readonly property real lineHeight: font.pixelSize * 1.4
      // Over a field that a theme put at the bottom of the screen.
      readonly property bool over: root.height - under < lineHeight * 5
      x: Util.clamp(Math.round(inputField.x + (inputField.width - width) / 2), Style.gapsOut, root.width - width - Style.gapsOut)
      y: over ? inputField.y - height - 18 : under
      width: Math.min(root.width - 80, root.fieldWidth * 2)
      visible: text.length > 0
      // The prompt, then as many of the latest lines as fit.
      readonly property int room: Math.max(1, Math.floor((over ? inputField.y - 38 : root.height - under - 20) / lineHeight))
      text: root.latestLines(root.promptCut ? root.promptMessage : "", root.conversationMessage, room, width / (font.pixelSize * 0.62))
      color: root.conversationError ? Commons.Color.lock.textError : Commons.Color.lock.text
      font.family: Style.font.family
      font.pixelSize: Style.font.heading
      wrapMode: Text.Wrap
      maximumLineCount: room
      elide: Text.ElideRight
      horizontalAlignment: Text.AlignHCenter
    }
  }
}
