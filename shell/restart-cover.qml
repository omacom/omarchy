import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons

// The restart cover: a still of each screen, held over the desktop while
// omarchy-restart-shell swaps the shell underneath. Without it a restart shows
// the bar vanish, the wallpaper cut to black, and every window grow into the
// bar's space and shrink back. omarchy-restart-shell starts this small
// instance, waits for the socket below, which is there once every screen has
// its still, and writes to it once the fresh shell's desktop is up; the still
// then fades into the new desktop and this quits. The windows take no input,
// so typing and clicks reach the desktop underneath all along.
ShellRoot {
  id: root

  property real coverOpacity: 1
  // Set once the fade has finished. Quitting on the spot destroyed each
  // ScreencopyView's scene graph at exit, where it sometimes segfaulted in
  // QOpenGLContext::resolveInterface (#22860). Hiding the windows first lets
  // the render loop release them while it is still running.
  property bool released: false

  NumberAnimation {
    id: reveal
    target: root
    property: "coverOpacity"
    to: 0
    // A full-screen transition, as startup-cover.qml's fade-out.
    duration: Style.duration(420)
    easing.type: Easing.OutCubic
    onFinished: root.released = true
  }

  // Lets a few frames render with the windows hidden before the process exits.
  Timer {
    running: root.released
    interval: 100
    onTriggered: Qt.quit()
  }

  Variants {
    id: covers
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      readonly property bool captured: still.hasContent

      screen: modelData
      visible: !root.released
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      mask: Region {}
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      WlrLayershell.namespace: "omarchy-restart-cover"

      ScreencopyView {
        id: still
        anchors.fill: parent
        captureSource: modelData
        // The compositor still draws the real pointer above the still.
        paintCursor: false
        opacity: root.coverOpacity
      }
    }
  }

  SocketServer {
    active: covers.instances.length > 0 && covers.instances.every(cover => cover.captured)
    path: Quickshell.env("XDG_RUNTIME_DIR") + "/hypr/" + Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") + "/restart-cover.sock"
    handler: Socket {
      parser: SplitParser {
        onRead: reveal.start()
      }
    }
  }

  // A frozen screen reads as a hang, so a restart that drags on, or a caller
  // that died, loses the cover rather than keeping it.
  Timer {
    running: true
    interval: 4000
    onTriggered: reveal.start()
  }
}
