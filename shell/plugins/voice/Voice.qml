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
  property int bgTasks: 0
  property string caption: ""

  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string stateFilePath: runtimeDir !== "" ? (runtimeDir + "/omarchy-voice/state.json") : ""
  readonly property bool animate: root.opened && !Style.reduceMotion
  readonly property bool activeBars: root.animate && (root.phase === "listening" || root.phase === "thinking" || root.phase === "speaking")

  readonly property color phaseColor: root.phase === "error"
    ? Commons.Color.urgent
    : Commons.Color.accent

  readonly property int pad: Style.space(14)
  readonly property int gap: Style.space(12)
  readonly property int cardWidth: Style.space(300)

  function applyState(payloadJson) {
    var next = VoiceModel.stateFromPayload(payloadJson)
    phase = next.phase
    label = next.label
    icon = next.icon
    mode = next.mode
    brain = next.brain
    aec = next.aec
    bgTasks = next.bgTasks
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
    // Only the corner voice card receives pointer input (for its stop button);
    // the rest of the monitor passes clicks straight through to the desktop.
    mask: Region {
      item: card
    }

    BorderSurface {
      id: card
      width: root.cardWidth
      height: card.borderTop + root.pad + contentColumn.implicitHeight + root.pad + card.borderBottom
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      anchors.rightMargin: Style.space(22)
      anchors.bottomMargin: Style.space(22)
      color: Util.alpha(Commons.Color.background, 0.94)
      borderSpec: Border.surfaceSpec(
        "popups",
        "border",
        Util.alpha(root.phaseColor, root.phase === "speaking" ? 0.85 : 0.45),
        Math.max(1, Style.space(2))
      )
      radius: Style.cornerRadius
      clip: true
      opacity: root.opened ? 1 : 0
      scale: root.opened ? 1.0 : 0.96
      transformOrigin: Item.BottomRight

      Behavior on height {
        enabled: root.opened
        NumberAnimation {
          duration: Style.duration(200)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      Behavior on opacity {
        NumberAnimation {
          duration: root.opened ? Style.duration(180) : Style.duration(120)
          easing.type: Easing.OutCubic
        }
      }

      Behavior on scale {
        NumberAnimation {
          duration: root.opened ? Style.duration(200) : Style.duration(130)
          easing.type: Easing.Bezier
          easing.bezierCurve: Style.easeOut
        }
      }

      // Soft corner ambient wash tinted by the active theme's accent color.
      Rectangle {
        anchors.fill: parent
        radius: card.radius
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0.0; color: Util.alpha(root.phaseColor, root.phase === "speaking" ? 0.16 : 0.09) }
          GradientStop { position: 0.48; color: Util.alpha(root.phaseColor, 0.03) }
          GradientStop { position: 1.0; color: "transparent" }
        }
      }

      Column {
        id: contentColumn
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: card.borderLeft + root.pad
        anchors.rightMargin: card.borderRight + root.pad
        anchors.topMargin: card.borderTop + root.pad
        spacing: root.caption !== "" ? Style.space(10) : 0

        Item {
          id: headerRow
          width: parent.width
          height: Style.space(38)

          // Living luminous voice orb on the left.
          Item {
            id: orbBox
            width: Style.space(38)
            height: Style.space(38)
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter

            // Outer breathing aura ring
            Rectangle {
              id: auraRing
              property real pulse: 0.0
              anchors.centerIn: parent
              width: Math.round(parent.width * (0.86 + pulse * 0.22))
              height: width
              radius: width / 2
              color: Util.alpha(root.phaseColor, root.phase === "speaking" ? (0.24 - pulse * 0.14) : (0.14 - pulse * 0.08))
              border.width: 1
              border.color: Util.alpha(root.phaseColor, 0.35 - pulse * 0.22)

              SequentialAnimation on pulse {
                running: root.activeBars
                loops: Animation.Infinite
                NumberAnimation {
                  to: 1.0
                  duration: root.phase === "speaking" ? Style.duration(520) : Style.duration(1200)
                  easing.type: Easing.OutCubic
                }
                NumberAnimation {
                  to: 0.0
                  duration: root.phase === "speaking" ? Style.duration(460) : Style.duration(1100)
                  easing.type: Easing.OutCubic
                }
              }
            }

            // Inner glowing core circle
            Rectangle {
              id: orbCore
              anchors.centerIn: parent
              width: Style.space(30)
              height: Style.space(30)
              radius: width / 2
              color: Util.alpha(root.phaseColor, root.phase === "speaking" ? 0.26 : 0.16)
              border.width: 1
              border.color: Util.alpha(root.phaseColor, root.phase === "speaking" ? 0.9 : 0.6)

              // 5-bar symmetric equalizer inside the orb
              Row {
                id: orbBars
                anchors.centerIn: parent
                spacing: Style.space(2)
                height: Style.space(16)

                Repeater {
                  model: 5
                  delegate: Rectangle {
                    required property int index
                    readonly property real centerWeight: 1.0 - Math.abs(index - 2) * 0.22
                    readonly property real minLvl: root.phase === "thinking" ? 0.22 : 0.24 * centerWeight
                    readonly property real maxLvl: root.phase === "speaking"
                      ? Math.min(1.0, 0.98 * centerWeight + 0.1)
                      : (root.phase === "thinking" ? 0.85 : 0.66 * centerWeight + 0.12)
                    property real level: minLvl + (maxLvl - minLvl) * 0.35
                    width: Math.max(2, Style.space(2))
                    height: Math.max(Style.space(3), Math.round(orbBars.height * level))
                    radius: width / 2
                    anchors.verticalCenter: parent.verticalCenter
                    color: root.phaseColor

                    SequentialAnimation on level {
                      running: root.activeBars
                      loops: Animation.Infinite
                      PauseAnimation {
                        duration: Style.duration(index * (root.phase === "thinking" ? 75 : 55))
                      }
                      NumberAnimation {
                        to: maxLvl
                        duration: Style.duration(root.phase === "speaking" ? (150 + (index % 3) * 35) : (root.phase === "thinking" ? 210 : (280 + (index % 3) * 55)))
                        easing.type: Easing.OutCubic
                      }
                      NumberAnimation {
                        to: minLvl
                        duration: Style.duration(root.phase === "speaking" ? (140 + ((4 - index) % 3) * 35) : (root.phase === "thinking" ? 210 : (260 + ((4 - index) % 3) * 55)))
                        easing.type: Easing.OutCubic
                      }
                    }
                  }
                }
              }
            }
          }

          // Phase label + subtle status subtitle
          Column {
            anchors.left: orbBox.right
            anchors.leftMargin: root.gap
            anchors.right: stopButton.left
            anchors.rightMargin: Style.space(8)
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(2)

            Row {
              spacing: Style.space(6)

              Text {
                textFormat: Text.PlainText
                anchors.verticalCenter: parent.verticalCenter
                text: root.label
                font.family: Style.font.family
                font.pixelSize: Style.font.body
                font.bold: true
                color: Commons.Color.popups.text
              }

              Rectangle {
                width: Style.space(5)
                height: Style.space(5)
                radius: width / 2
                anchors.verticalCenter: parent.verticalCenter
                color: root.phaseColor
                opacity: root.phase === "thinking" ? 0.9 : 0.75
              }
            }

            Text {
              textFormat: Text.PlainText
              text: {
                var taskTag = root.bgTasks > 0
                  ? (root.bgTasks === 1 ? "1 task running" : root.bgTasks + " tasks running")
                  : ""
                if (root.phase === "listening") {
                  return taskTag !== "" ? (taskTag + " · Speak anytime") : "Speak anytime"
                }
                if (root.phase === "thinking") {
                  return taskTag !== "" ? (taskTag + " · Working…") : "Working on it…"
                }
                if (root.phase === "speaking") {
                  return taskTag !== "" ? ("Omarchy · " + taskTag) : "Omarchy"
                }
                return "Check voice model"
              }
              font.family: Style.font.family
              font.pixelSize: Style.font.caption
              color: root.bgTasks > 0 ? Commons.Color.accent : Util.alpha(Commons.Color.popups.text, 0.56)
              elide: Text.ElideRight
              width: parent.width
            }
          }

          // Minimal stop button
          Rectangle {
            id: stopButton
            width: Style.space(24)
            height: Style.space(24)
            radius: width / 2
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            color: stopMouse.containsMouse ? Util.alpha(Commons.Color.popups.text, 0.14) : "transparent"

            Text {
              textFormat: Text.PlainText
              anchors.centerIn: parent
              text: "×"
              font.family: Style.font.family
              font.pixelSize: Style.font.title
              color: stopMouse.containsMouse ? Commons.Color.popups.text : Util.alpha(Commons.Color.popups.text, 0.58)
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

        // Subtle divider + live transcript/reply
        Rectangle {
          visible: root.caption !== ""
          width: parent.width
          height: 1
          color: Util.alpha(Commons.Color.popups.text, 0.1)
        }

        Text {
          textFormat: Text.PlainText
          visible: root.caption !== ""
          width: parent.width
          wrapMode: Text.Wrap
          maximumLineCount: 3
          elide: Text.ElideRight
          text: root.caption
          font.family: Style.font.family
          font.pixelSize: Style.font.body
          color: root.phase === "speaking"
            ? Commons.Color.popups.text
            : Util.alpha(Commons.Color.popups.text, 0.82)
        }
      }
    }
  }
}
