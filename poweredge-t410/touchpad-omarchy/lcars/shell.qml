import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    id: root
    readonly property var outputs: JSON.parse(Quickshell.env("LCARS_OUTPUTS") || "[]")
    Variants {
        model: Quickshell.screens.filter(screen => root.outputs.indexOf(screen.name) >= 0)
        PanelWindow {
            required property var modelData
            screen: modelData
            color: "#06070b"
            anchors { top: true; bottom: true; left: true; right: true }
            exclusionMode: ExclusionMode.Ignore
            mask: Region {}
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
            WlrLayershell.namespace: "lcars-engineering"
            StatusWall { anchors.fill: parent }
        }
    }
}
