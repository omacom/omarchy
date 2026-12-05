import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "VoiceModel.js" as VoiceModel

Item {
  id: root

  property var shell: null

  property bool opened: false
  property string phase: "idle"
  property string label: "Idle"
  property string icon: "\u{F036C}"
  property string mode: "live"
  property string brain: ""
  property bool aec: false
  property string caption: ""

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string stateFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/state.json") : ""
  readonly property bool pulsing: root.opened && (root.phase === "listening" || root.phase === "speaking") && !Style.reduceMotion
  readonly property int pad: Style.space(14)
  readonly property int gap: Style.space(12)
  readonly property int minWidth: Style.space(220)
  readonly property int maxWidth: Style.space(460)

  function applyState(payloadJson) {
    var next = VoiceModel.stateFromPayload(payloadJson)
    phase = next.phase
    label = next.label
    icon = next.icon
    mode = next.mode
    brain = next.brain
    aec = next.aec
    caption = next.caption
    opened = next.opened
  }

  function refreshFromFile() {
    if (stateFilePath === "") return
    stateFile.reload()
  }

  function open(payloadJson) {
    if (payloadJson && String(payloadJson).trim() !== "") {
      applyState(payloadJson)
    } else {
      refreshFromFile()
    }
  }

  function close() {
    opened = false
    phase = "idle"
    label = "Idle"
    caption = ""
  }

  // Stop active voice capture immediately when the desktop locks so room audio
  // can never trigger voice commands on a locked machine.
  Connections {
    target: root.shell
    ignoreUnknownSignals: true
    function onSessionLockedChanged() {
      if (root.shell && root.shell.sessionLocked && root.opened) {
        root.close()
        Quickshell.execDetached(["omarchy-voice", "stop"])
      }
    }
  }

  FileView {
    id: stateFile
    path: root.stateFilePath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.applyState(text())
    onLoadFailed: root.close()
  }

  ShellIpc {
    target: "voice"
    function refresh(): string {
      root.refreshFromFile()
      return "ok"
    }
    function update(payloadJson: string): string {
      root.applyState(payloadJson)
      return "ok"
    }
    function close(): string {
      root.close()
      return "ok"
    }
    function state(): string {
      return root.opened ? root.phase : "closed"
    }
    function ping(): string {
      return "ok"
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened
    shownKeyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-voice"
    // Only the floating voice card receives pointer input (for its stop button);
    // the rest of the monitor passes clicks straight through to the desktop.
    mask: Region {
      item: card
    }

    BorderSurface {
      id: card
      width: Math.max(root.minWidth, Math.min(root.maxWidth, card.borderLeft + root.pad + contentColumn.implicitWidth + root.pad + card.borderRight))
      height: card.borderTop + root.pad + contentColumn.implicitHeight + root.pad + card.borderBottom
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(67)
      color: Util.alpha(Commons.Color.background, 0.97)
      borderSpec: Border.surfaceSpec("popups", "border", root.phase === "error" ? Commons.Color.urgent : Commons.Color.popups.border, Math.max(1, Style.space(2)))
      radius: Style.cornerRadius
      opacity: root.opened ? 1 : 0

      Column {
        id: contentColumn
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: card.borderLeft + root.pad
        anchors.rightMargin: card.borderRight + root.pad
        anchors.topMargin: card.borderTop + root.pad
        spacing: root.caption !== "" ? Style.space(6) : 0

        Row {
          id: headerRow
          width: parent.width
          spacing: root.gap

          Text {
            textFormat: Text.PlainText
            anchors.verticalCenter: parent.verticalCenter
            text: root.icon
            font.family: Style.font.family
            font.pixelSize: Style.font.title
            color: root.phase === "error" ? Commons.Color.urgent : Commons.Color.accent
          }

          Row {
            id: barsRow
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(3)
            height: Style.space(16)

            Repeater {
              model: 3
              delegate: Rectangle {
                required property int index
                property real level: 0.45
                width: Style.space(3)
                height: Math.max(Style.space(4), Math.round(barsRow.height * level))
                radius: Math.min(2, Style.cornerRadius)
                anchors.verticalCenter: parent.verticalCenter
                color: root.phase === "error" ? Commons.Color.urgent : Commons.Color.accent

                SequentialAnimation on level {
                  running: root.pulsing
                  loops: Animation.Infinite
                  NumberAnimation {
                    to: index === 1 ? 1.0 : 0.78
                    duration: Style.duration(220 + index * 40)
                    easing.type: Easing.OutCubic
                  }
                  NumberAnimation {
                    to: index === 1 ? 0.35 : 0.25
                    duration: Style.duration(220 + index * 40)
                    easing.type: Easing.OutCubic
                  }
                }
              }
            }
          }

          Text {
            textFormat: Text.PlainText
            anchors.verticalCenter: parent.verticalCenter
            text: root.label
            font.family: Style.font.family
            font.pixelSize: Style.font.body
            font.bold: true
            color: Commons.Color.popups.text
          }

          Text {
            textFormat: Text.PlainText
            visible: root.aec
            anchors.verticalCenter: parent.verticalCenter
            text: "AEC"
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
            color: Util.alpha(Commons.Color.popups.text, 0.6)
          }

          Item {
            width: Math.max(Style.space(8), headerRow.width - Style.space(190))
            height: 1
          }

          Rectangle {
            id: stopButton
            width: Style.space(22)
            height: Style.space(22)
            radius: Math.min(4, Style.cornerRadius)
            anchors.verticalCenter: parent.verticalCenter
            color: stopMouse.containsMouse ? Util.alpha(Commons.Color.popups.text, 0.14) : "transparent"

            Text {
              textFormat: Text.PlainText
              anchors.centerIn: parent
              text: "×"
              font.family: Style.font.family
              font.pixelSize: Style.font.title
              color: Util.alpha(Commons.Color.popups.text, 0.75)
            }

            MouseArea {
              id: stopMouse
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: Quickshell.execDetached(["omarchy-voice", "stop"])
            }
          }
        }

        Text {
          textFormat: Text.PlainText
          visible: root.caption !== ""
          width: Math.min(root.maxWidth - root.pad * 2 - card.borderLeft - card.borderRight, implicitWidth)
          wrapMode: Text.Wrap
          maximumLineCount: 2
          elide: Text.ElideRight
          text: root.caption
          font.family: Style.font.family
          font.pixelSize: Style.font.body
          color: Util.alpha(Commons.Color.popups.text, 0.85)
        }
      }
    }
  }
}
