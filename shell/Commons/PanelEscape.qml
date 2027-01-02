pragma Singleton
import QtQuick
import Quickshell

// Escape as Hyprland passes it on (default/hypr/bindings/utilities.lua, through
// the global shortcut in shell.qml), for a panel that is opening but doesn't
// have the keyboard yet: that press went to the window beneath, and the panel
// cancels its open on it.
Singleton {
  signal pressed()
}
