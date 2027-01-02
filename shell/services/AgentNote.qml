import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons

// A note an agent leaves beside a control on the person's screen (omarchy agent
// computer point). It stays until the agent clears it, the person closes it, or
// its window does. The follower says where the control is, and runs only
// while there is a note.
Scope {
  id: root

  property string note: ""
  property var place: null
  property Process follower: null

  function clear(): bool {
    const had = root.follower !== null
    if (had) root.follower.destroy()
    root.follower = null
    root.place = null
    root.note = ""
    return had
  }

  ShellIpc {
    target: "agent-note"

    function show(payload: string): string {
      let next
      try {
        next = JSON.parse(payload)
      } catch (e) {
        return "invalid"
      }
      if (typeof next?.note !== "string" || next.note === "" || typeof next.follow !== "object")
        return "invalid"
      root.clear()
      root.note = next.note
      root.follower = followerComponent.createObject(root, { reference: JSON.stringify(next.follow) })
      return "ok"
    }

    function clear(): string {
      return root.clear() ? "cleared" : "none"
    }
  }

  Component {
    id: followerComponent

    Process {
      id: process
      required property string reference
      command: ["omarchy-agent-computer", "point", "--follow", reference]
      running: true
      stdout: SplitParser {
        onRead: line => {
          if (root.follower !== process) return
          try {
            root.place = JSON.parse(line)
          } catch (e) {
            root.place = null
          }
        }
      }
      onExited: if (root.follower === process) root.clear()
    }
  }

  Variants {
    model: root.follower ? Util.realScreens(Quickshell.screens) : []

    delegate: PanelWindow {
      id: surface
      required property var modelData
      readonly property var at: root.place && root.place.monitor === modelData.name ? root.place : null
      screen: modelData
      visible: at !== null
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      WlrLayershell.namespace: "omarchy-agent-note"
      color: "transparent"
      // Only the ✕ takes the pointer: the app still scrolls and presses under the rest.
      mask: Region { item: press }

      Item {
        anchors.fill: parent
        opacity: surface.at ? 1 : 0
        Behavior on opacity {
          NumberAnimation { duration: Style.duration(180); easing.type: Easing.OutCubic }
        }

        Rectangle {
          id: outline
          x: (surface.at?.x ?? 0) - 6
          y: (surface.at?.y ?? 0) - 6
          width: (surface.at?.width ?? 0) + 12
          height: (surface.at?.height ?? 0) + 12
          radius: Math.min(height / 2, Math.max(4, Style.cornerRadius))
          color: "transparent"
          border.width: 5
          border.color: Commons.Color.background

          // The accent alone can be lost on an app of much the same color.
          Rectangle {
            anchors.fill: parent
            anchors.margins: 1
            radius: Math.max(0, outline.radius - 1)
            color: "transparent"
            border.width: 3
            border.color: Commons.Color.accent
          }
        }

        Rectangle {
          id: bubble
          readonly property int gap: 6
          readonly property bool below: outline.y + outline.height + gap + height + gap <= surface.height
          readonly property bool above: outline.y - gap - height >= gap
          x: Math.max(gap, Math.min(outline.x, surface.width - width - gap))
          // Beside the control, or inside the foot of one that fills the screen.
          y: below ? outline.y + outline.height + gap : above ? outline.y - gap - height : surface.height - height - gap
          width: words.width + close.width + Style.space(12) * 3
          height: words.height + Style.space(10) * 2
          radius: Style.cornerRadius
          color: Commons.Color.background
          border.width: 1
          border.color: Commons.Color.accent

          Text {
            id: words
            x: Style.space(12)
            y: Style.space(10)
            width: Math.min(implicitWidth, Style.space(320), surface.width - bubble.gap * 2 - close.width - Style.space(12) * 3)
            text: root.note
            textFormat: Text.PlainText
            wrapMode: Text.Wrap
            color: Commons.Color.foreground
            font.family: Style.font.family
            font.pixelSize: Style.font.body
          }

          Text {
            id: close
            anchors.right: parent.right
            anchors.rightMargin: Style.space(12)
            y: Style.space(10)
            text: "✕"
            textFormat: Text.PlainText
            color: Commons.Color.foreground
            opacity: press.containsMouse ? 1 : 0.5
            font.family: Style.font.family
            font.pixelSize: Style.font.body
          }

          MouseArea {
            id: press
            anchors { top: parent.top; bottom: parent.bottom; right: parent.right; left: close.left; leftMargin: -Style.space(12) }
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: root.clear()
          }
        }
      }
    }
  }
}
