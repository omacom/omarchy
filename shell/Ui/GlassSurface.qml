import QtQuick
import qs.Commons

// A frosted-glass pane: Hyprland blurs whatever is behind it, this paints the
// pane itself — tinted fill, a directional specular rim, an overhead sheen,
// and micro-grain (see shaders/glass.frag). Drop glassEnabled when the tint is
// opaque so plain surfaces keep their cheap flat fill.
Item {
    id: root

    // Core appearance properties
    property color tintColor: Commons.Color.popups.background
    property real cornerRadius: Commons.Style.cornerRadius
    property bool glassEnabled: true

    // Shader tuning knobs
    property real rimStrength: 0.22
    property real sheenStrength: 0.06
    property real grainStrength: 0.012

    // Optional cursor-reactive highlight
    property bool interactiveSheen: false
    property point pointerPos: Qt.point(-1000, -1000)
    property real pointerActive: 0.0

    Behavior on pointerActive {
        NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
    }

    // Fallback plain rectangle when glass is disabled (e.g. opaque mode)
    Rectangle {
        anchors.fill: parent
        visible: !root.glassEnabled
        color: root.tintColor
        radius: root.cornerRadius
    }

    // Custom GLSL frosted glass surface
    ShaderEffect {
        id: shader
        anchors.fill: parent
        visible: root.glassEnabled

        // Uniforms must match the exact names in glass.frag!
        property color tintColor: root.tintColor
        property vector2d resolution: Qt.vector2d(width, height)
        property real cornerRadius: root.cornerRadius
        property real rimStrength: root.rimStrength
        property real sheenStrength: root.sheenStrength
        property real grainStrength: root.grainStrength
        property vector2d pointerPos: Qt.vector2d(root.pointerPos.x, root.pointerPos.y)
        property real pointerActive: root.pointerActive

        vertexShader: Qt.resolvedUrl("shaders/glass.vert.qsb")
        fragmentShader: Qt.resolvedUrl("shaders/glass.frag.qsb")
    }

    // Optional non-blocking pointer tracker for the cursor sheen
    HoverHandler {
        enabled: root.glassEnabled && root.interactiveSheen
        onPointChanged: root.pointerPos = point.position
        onHoveredChanged: root.pointerActive = hovered ? 1.0 : 0.0
    }
}
