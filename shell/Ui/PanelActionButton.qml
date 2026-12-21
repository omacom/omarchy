import QtQuick
import qs.Commons
import qs.Commons as Commons

// Small (22×22 by default) icon button used at the right edge of panel rows
// for inline actions — forget network, confirm passphrase, unpair device,
// etc. Two visual modes are supported via `hoverColor`:
//   - default: hoverColor === foreground → subtle foreground-tint hover
//   - urgent:  hoverColor === bar.urgent → red-tint hover for destructive
//              actions like forget/unpair
//
// `enabled` gates clicks and dims the icon. The row that contains the
// button normally owns the panel cursor; this button keeps its own
// MouseArea hover (`_hot`) and emits `hovered(bool)` so the panel can
// treat the button as a cursor target. It is NOT part of the
// Cursor/CursorSurface handoff: panels that need the row-to-button claim
// sequence must check `containsMouse` before clearing an action focus,
// because Qt delivers the child MouseArea's hover before the row's
// HoverHandler.
//
// Set `focusable: true` to make the button keyboard-tabbable with the
// shared hover-cursor/focus tokens. Use this
// in form contexts where Tab walks a list
// of controls; leave it false for the right-edge actions on panel rows
// where the row's CursorSurface owns the keyboard cursor.
//
// Set `hasCursor: true` to have the button render the same hover state as
// mouse hover — so a panel's keyboard cursor lands on it identically.
// Use this when a PanelActionButton is itself the cursor target (rather
// than living inside a CursorSurface row). Emits `hovered(bool)` on
// pointer enter/leave so the panel can update its cursor state to match.
BorderSurface {
  id: root

  property string iconText: ""
  // An app's own icon in place of the glyph, when it has one.
  property string iconSource: ""
  property string tooltipText: ""
  property color foreground: Commons.Color.foreground
  property color hoverColor: foreground
  property string fontFamily: Style.font.family
  property real fontSize: Style.font.icon
  // Whole and odd, so an icon glyph (usually an odd number of pixels wide)
  // has the same space on both sides instead of one pixel more on one side.
  property real size: Math.round(Math.max(Style.space(22), fontSize + Style.spacing.sm * 2)) | 1

  property bool focusable: false
  property bool hasCursor: false
  property bool bordered: false
  // Lit by an accent outline and glyph instead of a fill, as the agents
  // panel's buttons are.
  property bool outlined: false

  signal clicked()
  signal hovered(bool isHovered)

  // The row's claim checks this before clearing an action focus that the
  // child MouseArea just set.
  readonly property alias containsMouse: mouse.containsMouse

  activeFocusOnTab: focusable
  Keys.onReturnPressed: if (focusable) root.clicked()
  Keys.onEnterPressed: if (focusable) root.clicked()
  Keys.onSpacePressed: if (focusable) root.clicked()

  implicitWidth: size
  implicitHeight: size
  radius: Style.cornerRadius

  readonly property bool _showFocusRing: focusable && activeFocus
  readonly property bool _hot: (mouse.containsMouse || root.hasCursor) && root.enabled
  readonly property var _borderSpec: _showFocusRing
    ? Border.controlSpec("focus", hoverColor, hoverColor)
    : (_hot && outlined
      ? Border.controlSpec("hover-cursor", Commons.Color.accent, Commons.Color.accent)
    : _hot && bordered
      ? Border.controlSpec("hover-cursor", hoverColor, hoverColor)
      : (bordered ? Border.controlSpec("normal", foreground, Commons.Color.accent) : Border.none()))

  color: _showFocusRing
    ? Style.focusFillFor(hoverColor, hoverColor)
    : (_hot && !outlined
      ? Style.hoverFillFor(hoverColor, hoverColor)
      : "transparent")
  borderSpec: _borderSpec

  Behavior on color { ColorAnimation { duration: Style.duration(60) } }

  Image {
    visible: root.iconSource !== ""
    anchors.centerIn: parent
    width: Math.round(root.fontSize * 1.15)
    height: width
    sourceSize: Qt.size(width * 2, height * 2)
    source: root.iconSource
    fillMode: Image.PreserveAspectFit
    smooth: true
    opacity: root.enabled ? 1 : 0.5
  }

  Text {
    visible: root.iconSource === ""
    textFormat: Text.PlainText
    // Snap to whole pixels so the glyph doesn't round away from the fill's center.
    x: Math.round((root.width - width) / 2)
    y: Math.round((root.height - height) / 2)
    text: root.iconText
    color: root.enabled
      ? (root._hot ? (root.outlined ? Commons.Color.accent : root.hoverColor) : root.foreground)
      : Qt.darker(root.foreground, 2.0)
    font.family: root.fontFamily
    font.pixelSize: root.fontSize
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: root.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    enabled: root.enabled && root.visible
    onContainsMouseChanged: root.hovered(containsMouse)
    onClicked: {
      if (root.focusable) root.forceActiveFocus()
      root.clicked()
    }
  }

  PanelToolTip {
    visible: root.tooltipText !== "" && mouse.containsMouse
    text: root.tooltipText
    fontFamily: root.fontFamily
  }
}
