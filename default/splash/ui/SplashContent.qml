pragma ComponentBehavior: Bound
import QtQuick

// One screen of the splash, laid out as the Omarchy Plymouth theme laid it
// out: the logo centred, the unlock field 40px under it with the lock to its
// left, and the progress bar where the field was. Clicking the eye inside the
// field's right edge (or pressing Tab) toggles showing the password instead of
// dots, and the keyboard in the bottom-right corner (or Shift+Tab) switches
// the layout it is typed in. The boot splash (shell.qml) and the login screen
// (greeter.qml) both draw it, each as its `shell`, which all its screens share:
// `phase`, `progress`, `colors`, `password` (Password.qml), `layouts`
// (Layouts.qml), `submit()`, `dismiss()` and `showPointer()`, and the boot
// splash's `message` too.
Item {
  id: root

  required property var shell
  // Explicit opt-in only from the boot shell; the ordinary greeter retains
  // its original physical keyboard interface.
  property bool bootTouchKeyboard: false
  property bool touchKeyboardOpen: false
  readonly property bool touchKeyboardVisible: bootTouchKeyboard && touchKeyboardOpen && shell.phase === "password"
  readonly property var colors: shell.colors
  readonly property Password password: shell.password
  readonly property Layouts layouts: shell.layouts

  readonly property real kbBottomMargin: Math.min(14, Math.max(8, Math.round(height * 0.025)))
  readonly property real kbHeight: Math.min(330, Math.round(height * 0.44))
  readonly property real kbY: height - kbHeight - kbBottomMargin
  readonly property real kbGap: Math.min(16, Math.max(8, Math.round(height * 0.02)))
  readonly property real availableTopHeight: kbY - kbGap
  readonly property real fieldGap: touchKeyboardVisible
    ? Math.min(40, Math.max(12, Math.round(availableTopHeight * 0.12)))
    : 40
  readonly property real messageGap: touchKeyboardVisible
    ? Math.min(24, Math.max(12, Math.round(availableTopHeight * 0.08)))
    : 24
  readonly property real reservedMessageHeight: Math.max(messageText.implicitHeight, 22)
  readonly property real topMargin: Math.min(16, Math.max(8, Math.round(availableTopHeight * 0.05)))
  readonly property real maxLogoHeight: Math.max(24, availableTopHeight - topMargin - fieldGap - field.height - messageGap - reservedMessageHeight)
  readonly property real openBlockHeight: logo.height + fieldGap + field.height + messageGap + reservedMessageHeight

  // The one font the boot image carries (etc/initcpio/install/omarchy-splash),
  // at the same path in the real root for the login screen.
  FontLoader {
    id: mono
    source: "file:///usr/share/fonts/noto/NotoSansMono-Regular.ttf"
  }

  // No cursor over the splash, as over Plymouth's, until the pointer moves
  // while the field is up, for the eye. The compositor hides it again once it
  // rests or a key is typed (shell.qml, greeter.lua). A compositor entering
  // the window under a pointer that stays put doesn't count as a move, nor
  // does one from before the field last came up.
  MouseArea {
    id: pointer

    property point last: Qt.point(NaN, NaN)
    property bool moved: false

    anchors.fill: parent
    acceptedButtons: Qt.NoButton
    hoverEnabled: true
    cursorShape: field.visible && moved ? Qt.ArrowCursor : Qt.BlankCursor
    onPositionChanged: mouse => {
      if (field.visible && !isNaN(last.x) && (mouse.x !== last.x || mouse.y !== last.y)) moved = true
      last = Qt.point(mouse.x, mouse.y)
    }
    onMovedChanged: if (moved) root.shell.showPointer()
  }

  function reveal(shown, held) {
    password.revealHeld = !!held && shown && field.visible
    password.revealed = shown && field.visible
  }

  Logo {
    id: logo
    objectName: "splash-logo"
    anchors.centerIn: parent
    anchors.verticalCenterOffset: root.touchKeyboardVisible
      ? Math.max(root.topMargin, Math.round((root.availableTopHeight - root.openBlockHeight) / 2)) + height / 2 - parent.height / 2
      : 0
    // Narrower than the logo on a portrait screen at scale 2.
    width: root.touchKeyboardVisible
      ? Math.min(810, parent.width - 80, root.maxLogoHeight * 81 / 19)
      : Math.min(810, parent.width - 80)
    height: width * 19 / 81
    color: root.colors.accent
  }

  Item {
    id: field
    objectName: "splash-field"
    visible: root.shell.phase === "password"
    onVisibleChanged: if (!visible) {
      pointer.moved = false
      root.touchKeyboardOpen = false
      root.reveal(false)
    }
    width: 286
    height: 48
    x: (parent.width - width) / 2
    y: logo.y + logo.height + root.fieldGap

    readonly property color color: root.password.failed ? root.colors.error : root.colors.foreground
    // Where the dots or the shown password stop, 8px before the eye.
    readonly property real contentEnd: width - eye.anchors.rightMargin - eye.width - 8

    Lock {
      anchors.right: parent.left
      anchors.rightMargin: 15
      anchors.verticalCenter: parent.verticalCenter
      height: parent.height * 0.8
      color: field.color
      cutout: root.colors.background
    }

    Rectangle {
      anchors.fill: parent
      color: Qt.rgba(0, 0, 0, 0.05)
      border.width: 2
      border.color: field.color
    }

    // Touch or stylus tap on the password area opens the on-screen keyboard
    // when enabled, leaving mouse/touchpad and the eye's hit area untouched.
    Item {
      objectName: "boot-touch-keyboard-field-tap"
      anchors {
        left: parent.left
        right: eye.left
        rightMargin: 8
        top: parent.top
        bottom: parent.bottom
      }

      TapHandler {
        enabled: root.bootTouchKeyboard && field.visible && root.password.editable
        acceptedDevices: PointerDevice.TouchScreen | PointerDevice.Stylus
        onTapped: {
          if (!root.touchKeyboardOpen) root.reveal(false)
          root.touchKeyboardOpen = true
        }
      }
    }

    Eye {
      id: eye
      objectName: "splash-eye"
      anchors.right: parent.right
      anchors.rightMargin: 16
      anchors.verticalCenter: parent.verticalCenter
      height: 14
      color: field.color
      // The field's own shade, over which it is drawn.
      cutout: Qt.tint(root.colors.background, Qt.rgba(0, 0, 0, 0.05))
      crossed: !root.password.revealed

      MouseArea {
        anchors.fill: parent
        anchors.margins: -8
        onClicked: root.reveal(!root.password.revealed)
      }
    }

    // The shown password, each character over its dot (Noto Sans Mono at 20px
    // advances 12px, the dots' pitch), its end in view once it outgrows them.
    Item {
      x: 18
      width: field.contentEnd - x
      height: parent.height
      clip: true
      visible: root.password.revealed

      Text {
        id: shown
        x: Math.min(0, parent.width - width)
        anchors.verticalCenter: parent.verticalCenter
        text: root.password.text
        textFormat: Text.PlainText
        font.family: mono.name
        font.pixelSize: 20
        color: root.colors.foreground
      }
    }

    Repeater {
      // As many as fit, the first ending 27px in (none while the field is
      // still being laid out).
      model: root.password.revealed ? 0 : Math.max(0, Math.min(Math.floor((field.contentEnd - 27) / 12) + 1, [...root.password.text].length))

      Rectangle {
        required property int index
        x: 20 + index * 12
        y: (field.height - height) / 2
        width: 7
        height: 7
        radius: 3.5
        color: root.colors.foreground
      }
    }
  }

  Loader {
    id: touchKeyboardLoader
    objectName: "boot-touch-keyboard-loader"
    active: root.touchKeyboardVisible
    visible: active
    x: (parent.width - width) / 2
    y: root.kbY
    width: Math.min(1200, parent.width - 32)
    height: root.kbHeight

    sourceComponent: TouchKeyboard {
      objectName: "boot-touch-keyboard"
      enabled: root.touchKeyboardVisible && root.password.editable
      backgroundColor: root.colors.background
      keyColor: Qt.tint(root.colors.background, Qt.alpha(root.colors.foreground, 0.10))
      activeColor: Qt.tint(root.colors.background, Qt.alpha(root.colors.accent, 0.65))
      borderColor: Qt.tint(root.colors.background, Qt.alpha(root.colors.foreground, 0.25))
      textColor: root.colors.foreground
      keyFontFamily: mono.name
      onKeyPressed: value => {
        if (enabled) root.password.append(value)
      }
      onBackspaceRequested: {
        if (enabled) root.password.removeLast()
      }
      onEnterRequested: {
        if (enabled) root.shell.submit()
      }
      onCloseRequested: {
        root.touchKeyboardOpen = false
        root.reveal(false)
      }
    }
  }

  // The layout the password is typed in, while there is another to switch to,
  // which a click, tap or Shift+Tab does.
  Item {
    id: layoutIndicator
    objectName: "splash-layout-indicator"
    x: parent.width - width - (root.touchKeyboardVisible ? 16 : 32)
    y: root.touchKeyboardVisible ? 12 : (parent.height - height - 32)
    width: toggle.width
    height: toggle.height
    visible: field.visible && root.layouts.count > 1

    property color tint: root.colors.foreground

    ColorAnimation {
      id: layoutFlash
      target: layoutIndicator
      property: "tint"
      from: root.colors.accent
      to: root.colors.foreground
      duration: 450
      easing.type: Easing.OutQuad
    }

    Connections {
      target: root.layouts
      function onIndexChanged() {
        if (field.visible) layoutFlash.restart()
      }
    }

    Row {
      id: toggle
      spacing: 10

      Text {
        anchors.verticalCenter: parent.verticalCenter
        text: root.layouts.label
        textFormat: Text.PlainText
        font.family: mono.name
        font.pixelSize: 16
        color: layoutIndicator.tint
      }

      Keyboard {
        anchors.verticalCenter: parent.verticalCenter
        height: 14
        color: layoutIndicator.tint
      }
    }

    MouseArea {
      anchors.fill: parent
      anchors.margins: -8
      onClicked: {
        root.layouts.next()
        root.password.touchReveal()
      }
    }
  }

  Rectangle {
    visible: root.shell.phase === "progress"
    width: 300
    height: 10
    x: (parent.width - width) / 2
    y: field.y + (field.height - height) / 2
    color: Qt.tint(root.colors.background, Qt.alpha(root.colors.foreground, 0.1))

    Rectangle {
      width: Math.max(1, Math.round(parent.width * root.shell.progress))
      height: parent.height
      color: root.colors.foreground
    }
  }

  // A boot hook's message, under the field or the bar.
  Text {
    id: messageText
    objectName: "splash-message"
    x: (parent.width - width) / 2
    y: field.y + field.height + root.messageGap
    width: Math.min(implicitWidth, parent.width - 80)
    text: root.shell.message ?? ""
    textFormat: Text.PlainText
    elide: Text.ElideRight
    font.family: mono.name
    font.pixelSize: 16
    color: root.colors.foreground
  }

  // Keys arrive through an invisible TextInput rather than a plain Item
  // because Qt runs dead-key compose only for an item that takes an input
  // method; composed text lands in `text`. Every key event is handled here,
  // so the TextInput never edits on its own.
  TextInput {
    id: input
    objectName: "splash-input"
    width: 1
    height: 1
    opacity: 0
    focus: true
    echoMode: TextInput.Password

    onTextChanged: {
      if (text === "") return
      root.password.append(text)
      text = ""
    }

    // Plymouth's line editing, but for Ctrl+C and Ctrl+D, which clear rather
    // than cancel the prompt (that dropped Plymouth's boot to the emergency
    // shell). Alt+F8 is the Windows sign-in screen's shortcut; Qt's key repeat
    // releases F8 too. Tab toggles visibility and Shift+Tab cycles layouts
    // when more than one is configured. Escape (or Ctrl+[) is the shell's to
    // handle.
    Keys.onReleased: event => {
      if (event.key === Qt.Key_F8 && !event.isAutoRepeat && root.password.revealHeld) {
        root.reveal(false)
      }
    }
    Keys.onPressed: event => {
      event.accepted = true
      const action = root.password.actionForKey(
        event.key, event.modifiers, event.text, event.isAutoRepeat,
        field.visible, root.layouts.count
      )
      if (action === "toggleReveal") {
        root.reveal(!root.password.revealed)
      } else if (action === "nextLayout") {
        root.layouts.next()
        root.password.touchReveal()
      } else if (action === "reveal") {
        root.reveal(true, true)
      } else if (action === "dismiss") {
        root.shell.dismiss()
      } else if (action === "submit") {
        root.shell.submit()
      } else if (action === "removeLast") {
        root.password.removeLast()
      } else if (action === "clear") {
        root.password.clear()
      } else if (action === "append") {
        root.password.append(event.text)
      }
    }
  }
}
