import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Full-screen disk recovery key overlay: displays the staged 24-character
// recovery key large on a dimmed scrim with a one-click clipboard copy button
// and clear guidance to store it in a password manager.
//
// Esc or clicking the scrim dismisses without deleting the staged key so the
// user can re-open it from the notification. Clicking "Done" removes the
// staged key file from disk and dismisses both the overlay and notification.
//
// For previewing without a staged disk key:
//   omarchy-shell shell summon omarchy.recoverykey '{"demo": true}'
Item {
  id: root

  property var shell: null
  property var manifest: null

  property bool opened: false
  property bool demo: false
  property string recoveryKey: ""
  property bool copied: false
  property bool saved: false
  property bool pendingSave: false
  property real veil: 0

  property string omarchyPath: Quickshell.env("OMARCHY_PATH") || ""
  readonly property string homeDir: Quickshell.env("HOME") || ""
  readonly property string stateDir: Quickshell.env("XDG_STATE_HOME") || (homeDir ? homeDir + "/.local/state" : "")
  readonly property string keyPath: stateDir ? stateDir + "/omarchy/disk-recovery-key" : ""

  // The scrim below is fixed near-black regardless of theme, so text on it
  // uses a fixed light palette for contrast on any wallpaper.
  readonly property color onScrim: "#ffffff"
  readonly property color onScrimDim: Qt.rgba(1, 1, 1, 0.62)
  readonly property color onScrimMuted: Qt.rgba(1, 1, 1, 0.42)
  readonly property string fontFamily: Style.font.family

  readonly property string formattedKey: String(root.recoveryKey || "").trim()

  NumberAnimation {
    id: fadeIn
    target: root
    property: "veil"
    to: 1
    duration: Style.duration(180)
    easing.type: Easing.OutCubic
  }

  NumberAnimation {
    id: fadeOut
    target: root
    property: "veil"
    to: 0
    duration: Style.duration(120)
    easing.type: Easing.OutCubic
    onFinished: root.finishDismiss()
  }

  function open(payloadJson) {
    var payload = {}
    try { payload = JSON.parse(payloadJson || "{}") || {} } catch (e) {}
    fadeOut.stop()
    fadeIn.stop()
    root.demo = payload.demo === true
    root.copied = false
    root.saved = false
    root.pendingSave = false
    root.recoveryKey = root.demo
      ? "K7MP-4XNR-9QWT-6VBC-2HJD-8FZY"
      : ""
    root.veil = Style.duration(1) > 0 ? 0 : 1
    root.opened = true
    if (!root.demo && root.keyPath !== "") {
      keyFile.reload()
    }
    if (Style.duration(1) > 0) fadeIn.restart()
    Qt.callLater(function() {
      if (root.opened) keyCatcher.forceActiveFocus()
    })
  }

  function close() {
    fadeIn.stop()
    fadeOut.stop()
    root.opened = false
    root.demo = false
    root.copied = false
    root.saved = false
    root.pendingSave = false
    root.veil = 0
    // Drop the recovery key from shell memory as soon as the overlay closes.
    root.recoveryKey = ""
  }

  function finishDismiss() {
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.recoverykey")
    else close()
  }

  function dismiss() {
    if (!root.opened || fadeOut.running) return
    // Clicking the toast closes it on activation; if the user dismisses the
    // overlay via Esc/scrim without clicking Done, re-post the sticky reminder.
    if (!root.saved && !root.demo && root.recoveryKey !== "" && root.omarchyPath !== "") {
      Quickshell.execDetached(["bash", root.omarchyPath + "/install/user/first-run/disk-recovery-key.sh"])
    }
    fadeIn.stop()
    if (Style.duration(1) > 0) fadeOut.restart()
    else finishDismiss()
  }

  function copyKey() {
    if (root.recoveryKey === "" || copyProcess.running) return
    if (root.demo) {
      copyProcess.command = ["bash", "-c", 'set -o pipefail; printf "%s" "$1" | wl-copy --sensitive >/dev/null 2>&1', "_", root.recoveryKey]
      copyProcess.running = true
    } else if (root.keyPath !== "") {
      // Read directly from the 0600 staged file so the secret never enters argv,
      // and mark sensitive so clipboard history never persists it to disk.
      copyProcess.command = ["bash", "-c", 'set -o pipefail; tr -d "\\r\\n" < "$1" | wl-copy --sensitive >/dev/null 2>&1', "_", root.keyPath]
      copyProcess.running = true
    }
  }

  function finalizeSave() {
    root.saved = true
    if (!root.demo && root.keyPath !== "") {
      Quickshell.execDetached(["rm", "-f", "--", root.keyPath])
      Quickshell.execDetached(["omarchy-shell", "notifications", "dismiss", Commons.I18n.t("recoverykey.toastTitle")])
    }
    root.dismiss()
  }

  function confirmSaved() {
    if (copyProcess.running) {
      root.pendingSave = true
      return
    }
    root.finalizeSave()
  }

  Process {
    id: copyProcess
    onExited: function(code, status) {
      if (!root.opened) return
      if (code === 0) {
        root.copied = true
        if (root.pendingSave) {
          root.pendingSave = false
          root.finalizeSave()
        }
      } else {
        root.pendingSave = false
      }
    }
  }

  FileView {
    id: keyFile
    path: root.opened && !root.demo ? root.keyPath : ""
    onLoaded: {
      if (root.opened && !root.demo) {
        root.recoveryKey = String(text() || "").trim()
      }
    }
  }

  PanelWindow {
    id: window

    Binding { target: window.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
    Binding { target: window.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

    visible: root.opened
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "omarchy-recovery-key"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    Rectangle {
      anchors.fill: parent
      color: Qt.rgba(0, 0, 0, 0.84)
      opacity: root.veil

      MouseArea {
        anchors.fill: parent
        onClicked: root.dismiss()
      }
    }

    Item {
      id: keyCatcher
      anchors.fill: parent
      focus: true
      opacity: root.veil

      Keys.onEscapePressed: root.dismiss()
      Keys.onReturnPressed: if (root.recoveryKey !== "") root.copyKey()
      Keys.onEnterPressed: if (root.recoveryKey !== "") root.copyKey()

      // What the content has across. The key takes two lines and the rest wraps
      // before anything shrinks.
      readonly property real room: width - Style.space(48)

      TextMetrics {
        id: keyLine
        font: keyText.font
        text: root.formattedKey
      }

      Item {
        anchors.centerIn: parent
        width: content.implicitWidth
        height: content.implicitHeight
        // Shrink proportionally on small or heavily scaled displays rather than clipping.
        scale: Math.min(1,
          keyCatcher.room / Math.max(1, width),
          (keyCatcher.height - Style.space(48)) / Math.max(1, height))

        // Swallow clicks on the centered content so only the outer scrim dismisses.
        MouseArea { anchors.fill: parent; onClicked: {} }

        ColumnLayout {
          id: content
          anchors.fill: parent
          spacing: Style.space(22)

          ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Style.space(10)

            Text {
              text: "󰒃"
              textFormat: Text.PlainText
              color: Commons.Color.accent
              font.family: root.fontFamily
              font.pixelSize: Style.space(44)
              Layout.alignment: Qt.AlignHCenter
              horizontalAlignment: Text.AlignHCenter
            }

            Text {
              text: Commons.I18n.t("recoverykey.title")
              textFormat: Text.PlainText
              color: root.onScrimDim
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
              font.bold: true
              font.letterSpacing: Commons.I18n.letterSpacing(2.2)
              Layout.alignment: Qt.AlignHCenter
              horizontalAlignment: Text.AlignHCenter
            }

            Text {
              text: Commons.I18n.t("recoverykey.subtitle")
              wrapMode: Text.Wrap
              Layout.maximumWidth: keyCatcher.room
              textFormat: Text.PlainText
              color: root.onScrimDim
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
              Layout.alignment: Qt.AlignHCenter
              horizontalAlignment: Text.AlignHCenter
            }
          }

          // Solid opaque recovery key box so busy wallpapers never bleed behind the letters.
          CornerRectangle {
            visible: root.formattedKey !== ""
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Style.space(4)
            implicitWidth: keyText.implicitWidth + Style.space(64)
            implicitHeight: keyText.implicitHeight + Style.space(44)
            radius: Style.cornerRadius
            color: Commons.Color.background
            border.width: 1
            border.color: root.copied ? Commons.Color.accent : Commons.Color.border

            Behavior on border.color {
              ColorAnimation { duration: Style.duration(160); easing.type: Easing.InOutQuad }
            }

            Text {
              id: keyText
              anchors.centerIn: parent
              LayoutMirroring.enabled: false
              readonly property int middle: root.formattedKey.indexOf("-", root.formattedKey.length / 2 - 1) + 1
              text: middle > 0 && keyLine.advanceWidth + Style.space(64) > keyCatcher.room
                ? root.formattedKey.slice(0, middle) + "\n" + root.formattedKey.slice(middle)
                : root.formattedKey
              textFormat: Text.PlainText
              color: Commons.Color.foreground
              font.family: root.fontFamily
              font.pixelSize: Style.space(28)
              font.bold: true
              font.letterSpacing: 1.5
            }
          }

          Text {
            visible: root.formattedKey === ""
            text: Commons.I18n.t("recoverykey.missing")
            wrapMode: Text.Wrap
            horizontalAlignment: Text.AlignHCenter
            Layout.maximumWidth: keyCatcher.room
            textFormat: Text.PlainText
            color: root.onScrimDim
            font.family: root.fontFamily
            font.pixelSize: Style.font.body
            Layout.alignment: Qt.AlignHCenter
          }

          // Side-by-side actions + password-manager hint right underneath.
          ColumnLayout {
            visible: root.formattedKey !== ""
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Style.space(6)
            spacing: Style.space(14)

            GridLayout {
              Layout.alignment: Qt.AlignHCenter
              columns: copyButton.implicitWidth + dismissButton.implicitWidth + columnSpacing > keyCatcher.room ? 1 : 2
              columnSpacing: Style.space(12)
              rowSpacing: Style.space(12)

              CornerRectangle {
                id: copyButton
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: copyRow.implicitWidth + Style.space(40)
                implicitHeight: copyRow.implicitHeight + Style.space(22)
                radius: Style.cornerRadius
                color: copyMouse.pressed
                  ? Qt.darker(Commons.Color.accent, 1.15)
                  : copyMouse.containsMouse
                    ? Qt.lighter(Commons.Color.accent, 1.08)
                    : Commons.Color.accent
                scale: copyMouse.pressed ? 0.97 : 1

                Behavior on scale {
                  NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
                }
                Behavior on color {
                  ColorAnimation { duration: Style.duration(140); easing.type: Easing.InOutQuad }
                }

                Row {
                  id: copyRow
                  anchors.centerIn: parent
                  spacing: Style.space(10)

                  Text {
                    text: root.copied ? "󰄬" : "󰆏"
                    textFormat: Text.PlainText
                    color: Commons.Color.background
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.bodyLarge
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                  }

                  Text {
                    text: root.copied ? Commons.I18n.t("recoverykey.copied") : Commons.I18n.t("recoverykey.copyButton")
                    textFormat: Text.PlainText
                    color: Commons.Color.background
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.bodyLarge
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                  }
                }

                MouseArea {
                  id: copyMouse
                  anchors.centerIn: parent
                  width: parent.width / Math.max(0.01, parent.scale)
                  height: parent.height / Math.max(0.01, parent.scale)
                  hoverEnabled: true
                  cursorShape: Qt.PointingHandCursor
                  onClicked: root.copyKey()
                }
              }

              CornerRectangle {
                id: dismissButton
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: dismissLabel.implicitWidth + Style.space(40)
                implicitHeight: copyButton.implicitHeight
                radius: Style.cornerRadius
                color: dismissMouse.pressed
                  ? Qt.darker(Commons.Color.background, 1.1)
                  : dismissMouse.containsMouse
                    ? Qt.lighter(Commons.Color.background, 1.2)
                    : Commons.Color.background
                border.width: 1
                border.color: dismissMouse.containsMouse ? Commons.Color.accent : Commons.Color.border
                scale: dismissMouse.pressed ? 0.97 : 1

                Behavior on scale {
                  NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
                }
                Behavior on color {
                  ColorAnimation { duration: Style.duration(140); easing.type: Easing.InOutQuad }
                }
                Behavior on border.color {
                  ColorAnimation { duration: Style.duration(140); easing.type: Easing.InOutQuad }
                }

                Text {
                  id: dismissLabel
                  anchors.centerIn: parent
                  text: Commons.I18n.t("recoverykey.doneButton")
                  textFormat: Text.PlainText
                  color: Commons.Color.foreground
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.bodyLarge
                  font.bold: true
                }

                MouseArea {
                  id: dismissMouse
                  anchors.centerIn: parent
                  width: parent.width / Math.max(0.01, parent.scale)
                  height: parent.height / Math.max(0.01, parent.scale)
                  hoverEnabled: true
                  cursorShape: Qt.PointingHandCursor
                  onClicked: root.confirmSaved()
                }
              }
            }

            Text {
              text: Commons.I18n.t("recoverykey.copyHint")
              wrapMode: Text.Wrap
              Layout.maximumWidth: keyCatcher.room
              textFormat: Text.PlainText
              color: root.onScrimDim
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
              Layout.alignment: Qt.AlignHCenter
              horizontalAlignment: Text.AlignHCenter
            }
          }
        }
      }
    }
  }
}
