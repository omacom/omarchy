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
  property bool closing: false

  NumberAnimation {
    id: reveal
    target: root
    property: "coverOpacity"
    to: 0
    // A full-screen transition, as startup-cover.qml's fade-out.
    duration: Style.duration(420)
    easing.type: Easing.OutCubic
    onFinished: {
      root.closing = true;
      quitTimer.start();
    }
  }

  // Unload ScreencopyView and let a frame sync before quitting so its DMA-BUF
  // texture is freed while the GL context is still current (quickshell#1613).
  Timer {
    id: quitTimer
    interval: 50
    onTriggered: Qt.quit()
  }

  Variants {
    id: covers
    model: Quickshell.screens

    PanelWindow {
      id: coverWindow
      required property var modelData
      readonly property bool captured: stillLoader.item !== null && stillLoader.item.hasContent

      screen: modelData
      color: "transparent"
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      mask: Region {}
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      WlrLayershell.namespace: "omarchy-restart-cover"

      Loader {
        id: stillLoader
        anchors.fill: parent
        active: !root.closing

        sourceComponent: ScreencopyView {
          anchors.fill: parent
          captureSource: coverWindow.modelData
          // The compositor still draws the real pointer above the still.
          paintCursor: false
          opacity: root.coverOpacity
        }
      }
    }
  }

  SocketServer {
    active: !root.closing && covers.instances.length > 0 && covers.instances.every(cover => cover.captured)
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
