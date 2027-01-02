import QtQuick
import Quickshell.Hyprland
import Quickshell.Io
import qs.Commons
import "../plugins/bar/widgets/KeyboardLayoutModel.js" as KeyboardLayoutModel

// Shows the OSD when the keyboard layout switches, however it was switched.
// This lives in the shell rather than in the bar's keyboard-layout widget, so
// it works without the widget and announces once however many bars there are.
Item {
  id: root

  // The shell host, for summoning the OSD.
  property var host: null
  // The layout each keyboard was last seen on. Hyprland also raises
  // activelayout when it configures a keyboard, so an event only announces when
  // it moves a keyboard off a layout already known.
  property var layouts: ({})

  function read() {
    if (!devicesProc.running) devicesProc.running = true
  }

  Component.onCompleted: read()

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (!event) return
      if (event.name === "configreloaded") {
        // A reload can put every keyboard on another layout without anyone
        // having switched, and raises its activelayout events after this one.
        root.layouts = {}
        root.read()
      } else if (event.name === "activelayout") {
        const layout = KeyboardLayoutModel.switchedLayout(root.layouts, event)
        // Locking puts the seat back on its first layout.
        if (layout && root.host && !root.host.sessionLocked)
          root.host.summon("omarchy.osd", JSON.stringify({ icon: "keyboard", message: layout }))
      }
    }
  }

  Connections {
    target: InputDevices
    function onChanged() { root.read() }
  }

  Process {
    id: devicesProc
    command: ["hyprctl", "-j", "devices"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        try {
          root.layouts = KeyboardLayoutModel.knownLayouts(root.layouts, JSON.parse(text).keyboards)
        } catch (e) {
          // Not a reading; the events keep what is known current.
        }
      }
    }
  }
}
