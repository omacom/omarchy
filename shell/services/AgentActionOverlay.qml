import QtQuick
import QtQuick.Shapes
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
  // The agent's own pointer, with `omarchy toggle agent-pointer` on: it flies from the person's
  // pointer to the target's centre before the action lands, so the eye can follow it there.
  property bool pointing: false
  property real pointerX: 0
  property real pointerY: 0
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

    // flight is how many milliseconds the agent's pointer takes to fly in from fromX,fromY, or 0 for
    // the outline alone; the caller waits as long before acting, so the action lands with the pointer.
    function show(monitor: string, action: string, x: real, y: real, width: real, height: real, stamp: real, flight: int, fromX: real, fromY: real): string {
      if (!Number.isFinite(x) || !Number.isFinite(y) || !Number.isFinite(stamp) || width <= 0 || height <= 0)
        return "invalid"
      const age = Date.now() - stamp
      if (stamp < root.shownAt || age >= 150)
        return "expired"
      // Still up from the last action on this monitor: carry on from where it is.
      const flying = root.pointing && root.action !== "" && root.monitor === monitor
      root.pointing = flight > 0 && Number.isFinite(fromX) && Number.isFinite(fromY)
      if (root.pointing) {
        travel.stop()
        if (!flying) {
          root.pointerX = fromX
          root.pointerY = fromY
        }
        travelX.to = x + width / 2
        travelY.to = y + height / 2
        travelX.duration = travelY.duration = Style.duration(flight)
        travel.start()
      }
      root.shownAt = stamp
      root.target = Qt.rect(x, y, width, height)
      root.monitor = monitor
      root.action = action
      // The outline stays as long after the pointer lands as it would without one.
      expiry.interval = 650 + (root.pointing ? Style.duration(flight) : 0) - Math.max(0, age)
      expiry.restart()
      return "ok"
    }
  }

  Timer {
    id: expiry
    onTriggered: root.action = ""
  }

  // Picks up speed and settles like a hand moving a mouse, so the eye can follow it across the
  // screen; the strong ease-out the shell uses elsewhere covers most of the way at once and reads as a jump.
  ParallelAnimation {
    id: travel
    NumberAnimation { id: travelX; target: root; property: "pointerX"; easing.type: Easing.InOutCubic }
    NumberAnimation { id: travelY; target: root; property: "pointerY"; easing.type: Easing.InOutCubic }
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

      // The shape's origin is the arrow's tip, so the tip lands on the target's centre.
      Shape {
        visible: root.pointing
        x: root.pointerX
        y: root.pointerY
        width: 25
        height: 36
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
          fillColor: Commons.Color.accent
          strokeColor: Commons.Color.background
          strokeWidth: 2
          joinStyle: ShapePath.RoundJoin
          startX: 0; startY: 0
          PathLine { x: 0; y: 31 }
          PathLine { x: 8; y: 24 }
          PathLine { x: 14; y: 36 }
          PathLine { x: 20; y: 34 }
          PathLine { x: 14; y: 22 }
          PathLine { x: 25; y: 22 }
          PathLine { x: 0; y: 0 }
        }
      }
    }
  }
}
