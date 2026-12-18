import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "DialpadModel.js" as DialpadModel

Item {
  id: root

  property bool opened: false
  property bool dialActive: false
  property bool menuOpen: false
  property int selectedIndex: 0
  property string modeLabel: ""
  property string modeIcon: "󰓅"
  property string appClass: ""
  property var modes: []
  property int duration: 1400

  readonly property int ringSize: Style.space(220)
  readonly property int ringRadius: Style.space(76)
  readonly property int nodeSize: Style.space(44)
  readonly property int pad: Style.space(16)

  Commons.Translations {
    id: strings
    directory: Qt.resolvedUrl("i18n")
  }

  function open(payloadJson) {
    var next = DialpadModel.parsePayload(payloadJson)
    dialActive = next.active
    menuOpen = next.menuOpen
    selectedIndex = next.selectedIndex
    modeLabel = next.modeLabel
    modeIcon = next.modeIcon
    appClass = next.appClass
    modes = next.modes
    duration = next.duration
    opened = true

    if (duration > 0) {
      hideTimer.restart()
    } else {
      hideTimer.stop()
    }
  }

  function close() {
    opened = false
    menuOpen = false
    hideTimer.stop()
  }

  Timer {
    id: hideTimer
    interval: Math.max(100, root.duration)
    onTriggered: root.opened = false
  }

  ShellIpc {
    target: "dialpad"
    function show(payloadJson: string): string {
      root.open(payloadJson)
      return "ok"
    }
    function close(): string {
      root.close()
      return "ok"
    }
    function state(): string {
      return root.opened ? (root.menuOpen ? "menu" : "open") : "closed"
    }
    function ping(): string {
      return "ok"
    }
  }

  OverlayWindow {
    id: overlay
    shown: root.opened
    shownKeyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-dialpad"
    mask: Region {}

    // Compact mode status pill (shown on toggle / quick mode switch / action)
    BorderSurface {
      id: pill
      visible: !root.menuOpen
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: parent.bottom
      anchors.bottomMargin: Style.space(67)
      width: pill.borderLeft + root.pad + pillRow.implicitWidth + root.pad + pill.borderRight
      height: pill.borderTop + root.pad + pillRow.implicitHeight + root.pad + pill.borderBottom
      color: Util.alpha(Commons.Color.background, 0.97)
      borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Math.max(1, Style.space(2)))
      radius: Style.cornerRadius
      opacity: root.opened && !root.menuOpen ? 1 : 0
      scale: root.opened && !root.menuOpen ? 1 : 0.96

      Behavior on opacity {
        NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic }
      }
      Behavior on scale {
        NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
      }

      Row {
        id: pillRow
        anchors.centerIn: parent
        spacing: Style.space(12)

        Text {
          textFormat: Text.PlainText
          anchors.verticalCenter: parent.verticalCenter
          text: root.dialActive ? root.modeIcon : "󰓄"
          font.family: Style.font.family
          font.pixelSize: Style.font.displayLarge
          color: root.dialActive ? Commons.Color.accent : Commons.Color.popups.text
        }

        Column {
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(2)

          Text {
            textFormat: Text.PlainText
            text: root.dialActive ? (root.modeLabel || strings.t("status.on")) : strings.t("status.off")
            font.family: Style.font.family
            font.bold: true
            font.pixelSize: Style.font.title
            color: Commons.Color.popups.text
            maximumLineCount: 1
          }

          Text {
            textFormat: Text.PlainText
            visible: root.dialActive && root.appClass !== ""
            text: root.appClass
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
            color: Util.alpha(Commons.Color.popups.text, 0.7)
            maximumLineCount: 1
          }
        }
      }
    }

    // Radial mode selector wheel (shown on center long-press)
    BorderSurface {
      id: wheelCard
      visible: root.menuOpen
      anchors.centerIn: parent
      width: wheelCard.borderLeft + root.pad + root.ringSize + root.pad + wheelCard.borderRight
      height: wheelCard.borderTop + root.pad + root.ringSize + Style.space(28) + root.pad + wheelCard.borderBottom
      color: Util.alpha(Commons.Color.background, 0.97)
      borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Math.max(1, Style.space(2)))
      radius: Style.cornerRadius
      opacity: root.opened && root.menuOpen ? 1 : 0
      scale: root.opened && root.menuOpen ? 1 : 0.96

      Behavior on opacity {
        NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
      }
      Behavior on scale {
        NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
      }

      Item {
        id: ringArea
        width: root.ringSize
        height: root.ringSize
        anchors.top: parent.top
        anchors.topMargin: wheelCard.borderTop + root.pad
        anchors.horizontalCenter: parent.horizontalCenter

        // Outer track ring
        Rectangle {
          anchors.centerIn: parent
          width: root.ringRadius * 2
          height: root.ringRadius * 2
          radius: root.ringRadius
          color: "transparent"
          border.width: Math.max(1, Style.space(2))
          border.color: Util.alpha(Commons.Color.popups.text, 0.2)
        }

        // Center active mode label
        Column {
          anchors.centerIn: parent
          spacing: Style.space(2)
          width: root.ringRadius * 1.3

          Text {
            textFormat: Text.PlainText
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.modeIcon
            font.family: Style.font.family
            font.pixelSize: Style.font.displayLarge
            color: Commons.Color.accent
          }

          Text {
            textFormat: Text.PlainText
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            maximumLineCount: 1
            text: root.modeLabel
            font.family: Style.font.family
            font.bold: true
            font.pixelSize: Style.font.body
            color: Commons.Color.popups.text
          }
        }

        Repeater {
          model: root.modes

          delegate: Rectangle {
            required property var modelData
            required property int index

            readonly property bool selected: index === root.selectedIndex
            readonly property var pos: DialpadModel.radialItemPosition(
              index,
              root.modes.length,
              ringArea.width / 2,
              ringArea.height / 2,
              root.ringRadius
            )

            width: root.nodeSize
            height: root.nodeSize
            radius: width / 2
            x: Math.round(pos.x - width / 2)
            y: Math.round(pos.y - height / 2)
            color: selected ? Commons.Color.accent : Util.alpha(Commons.Color.popups.text, 0.14)
            border.width: selected ? 0 : 1
            border.color: Util.alpha(Commons.Color.popups.text, 0.25)

            Text {
              textFormat: Text.PlainText
              anchors.centerIn: parent
              text: modelData.icon || "󰓅"
              font.family: Style.font.family
              font.pixelSize: Style.font.title
              color: parent.selected ? Commons.Color.background : Commons.Color.popups.text
            }
          }
        }
      }

      Text {
        textFormat: Text.PlainText
        anchors.bottom: parent.bottom
        anchors.bottomMargin: wheelCard.borderBottom + root.pad
        anchors.horizontalCenter: parent.horizontalCenter
        text: strings.t("menu.hint")
        font.family: Style.font.family
        font.pixelSize: Style.font.caption
        color: Util.alpha(Commons.Color.popups.text, 0.65)
        maximumLineCount: 1
      }
    }
  }
}
