import QtQuick
import Quickshell
import Quickshell.Wayland

// One screen of the splash, wrapping SplashContent in a layer-shell window.
PanelWindow {
  id: window

  required property var shell
  // Explicit opt-in only from the boot shell; the ordinary greeter retains
  // its original physical keyboard interface.
  property bool bootTouchKeyboard: false

  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }
  exclusionMode: ExclusionMode.Ignore
  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
  WlrLayershell.namespace: "omarchy-splash"
  color: shell.colors.background

  SplashContent {
    anchors.fill: parent
    shell: window.shell
    bootTouchKeyboard: window.bootTouchKeyboard
  }
}
