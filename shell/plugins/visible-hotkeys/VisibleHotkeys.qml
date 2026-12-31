import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.Commons
import qs.Ui

// The hotkey being pressed, for whoever is watching a screencast. Hyprland
// reports them while `omarchy toggle visible-hotkeys` is on (default/hypr/visible-hotkeys.lua).
Item {
  id: root

  property var keys: []
  property bool pressed: false
  property bool opened: false

  function open(payloadJson) { return true }
  function close() { opened = false }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      // The latest surface is on top, and Super + Space has just opened the menu.
      if (String(event.name) === "openlayer" && root.opened && String(event.data) !== "omarchy-visible-hotkeys") overlay.remap()

      var words = String(event.name) === "custom" ? String(event.data).split(" ") : []
      if (words[0] !== "omarchy-visible-hotkey") return
      root.pressed = words.length > 1
      if (root.pressed) {
        root.keys = words.slice(1)
        root.opened = true
      }
      linger.restart()
    }
  }

  Timer {
    id: linger
    interval: 1500
    onTriggered: root.opened = false // also when held, as a release can go missing
  }

  OverlayWindow {
    id: overlay
    shown: root.opened || caps.opacity > 0
    shownKeyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-visible-hotkeys"
    mask: Region {}

    KeyCaps {
      id: caps
      keys: root.keys
      pressed: root.pressed
      opacity: root.opened ? 1 : 0
      anchors { bottom: parent.bottom; bottomMargin: Style.space(150); horizontalCenter: parent.horizontalCenter } // clear of the volume display

      Behavior on opacity {
        enabled: !root.opened
        NumberAnimation { duration: Style.duration(200); easing.type: Easing.OutCubic }
      }
    }
  }
}
