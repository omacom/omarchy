import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

Scope {
  id: root

  property string monitor: ""
  property string action: ""
  property rect target: Qt.rect(0, 0, 0, 0)
  property real shownAt: 0
  readonly property string actionCaption: {
    switch (action) {
    case "Choosing": return I18n.t("agentAction.choosing") // i18n: ignore
    case "Clicking": return I18n.t("agentAction.clicking") // i18n: ignore
    case "Dragging": return I18n.t("agentAction.dragging") // i18n: ignore
    case "Filling": return I18n.t("agentAction.filling") // i18n: ignore
    case "Focusing": return I18n.t("agentAction.focusing") // i18n: ignore
    case "Moving pointer": return I18n.t("agentAction.moving") // i18n: ignore
    case "Pressing": return I18n.t("agentAction.pressing") // i18n: ignore
    case "Scrolling": return I18n.t("agentAction.scrolling") // i18n: ignore
    default: return ""
    }
  }

  ShellIpc {
    target: "agent-action"

    function show(monitor: string, action: string, x: real, y: real, width: real, height: real, stamp: real): string {
      if (!Number.isFinite(x) || !Number.isFinite(y) || !Number.isFinite(stamp) || width <= 0 || height <= 0)
        return "invalid"
      const age = Date.now() - stamp
      if (stamp < root.shownAt || age >= 150)
        return "expired"
      root.shownAt = stamp
      root.target = Qt.rect(x, y, width, height)
      root.monitor = monitor
      root.action = action
      expiry.interval = 650 - Math.max(0, age)
      expiry.restart()
      return "ok"
    }
  }

  Timer {
    id: expiry
    interval: 650
    onTriggered: root.action = ""
  }

  Variants {
    model: Quickshell.screens

    delegate: PanelWindow {
      id: surface
      required property var modelData
      screen: modelData
      visible: root.action !== "" && root.monitor === modelData.name
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      WlrLayershell.namespace: "omarchy-agent-action"
      color: "transparent"
      mask: Region {}

      Rectangle {
        id: outline
        x: root.target.x - 3
        y: root.target.y - 3
        width: root.target.width + 6
        height: root.target.height + 6
        radius: Math.min(width, height) / 2
        color: "transparent"
        border.width: 3
        border.color: Commons.Color.accent
      }

      Rectangle {
        x: Math.max(4, Math.min(outline.x, surface.width - width - 4))
        y: outline.y >= height + 8 ? outline.y - height - 4 : outline.y + outline.height + 4
        width: caption.implicitWidth + 16
        height: caption.implicitHeight + 10
        radius: 6
        color: Commons.Color.background
        border.color: Commons.Color.accent

        Text {
          id: caption
          anchors.centerIn: parent
          text: root.actionCaption
          textFormat: Text.PlainText
          color: Commons.Color.foreground
          font.pixelSize: 13
        }
      }
    }
  }
}
