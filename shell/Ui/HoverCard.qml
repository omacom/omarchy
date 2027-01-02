import QtQuick
import QtQuick.Window
import QtQuick.Templates as T
import "../Commons"
import "../Commons" as Commons

// Optional rich content; ordinary tooltip consumers never create this host.
T.Popup {
  id: root
  property bool sourceHovered: false
  property Component content: null
  property real preferredWidth: Style.space(300)
  property int delay: 400
  property int closeDelay: 180
  readonly property Item loadedContent: body.item
  // The card's border and padding count as inside it, not just its content.
  readonly property bool containsMouse: hover.hovered || cardHover.hovered
  property bool keyboardOpened: false
  property bool dismissed: false
  // Only keyboard use holds the card open once the pointer leaves. A click on
  // one of its controls focuses that too, and must not leave the card behind.
  property bool keyboardFocused: false

  function openForKeyboard() {
    dismissed = false
    keyboardOpened = true
    keyboardFocused = true
    showTimer.stop()
    closeTimer.stop()
    open()
    // A card that hovering already opened neither loads nor opens again.
    focusContent()
  }

  function focusContent() {
    if (body.item) body.item.forceActiveFocus()
  }

  function syncHover() {
    if (sourceHovered || containsMouse || (visible && activeFocus && keyboardFocused)) {
      closeTimer.stop()
      if (!visible && !dismissed && sourceHovered) showTimer.restart()
    } else {
      showTimer.stop()
      if (visible) closeTimer.restart()
    }
  }

  onSourceHoveredChanged: {
    if (!sourceHovered) dismissed = false
    syncHover()
  }
  onContainsMouseChanged: syncHover()
  onActiveFocusChanged: {
    if (!activeFocus) keyboardFocused = false
    else if (!containsMouse && !pointerPress.active && !cardPress.active) keyboardFocused = true
    syncHover()
  }
  onKeyboardFocusedChanged: syncHover()
  x: parent ? Math.round((parent.width - width) / 2) : 0
  y: parent ? parent.height + margins : 0
  margins: Style.spacing.sm
  padding: Style.spacing.controlPaddingX
  leftPadding: padding + Border.left(card.borderSpec)
  rightPadding: padding + Border.right(card.borderSpec)
  topPadding: padding + Border.top(card.borderSpec)
  bottomPadding: padding + Border.bottom(card.borderSpec)
  implicitWidth: Math.min(preferredWidth, parent && parent.Window.window ? Math.max(1, parent.Window.window.width - margins * 2) : preferredWidth)
  implicitHeight: body.implicitHeight + topPadding + bottomPadding
  focus: keyboardOpened
  modal: false
  closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent

  background: BorderSurface {
    id: card
    shadowSection: "tooltip"
    color: Commons.Color.tooltip.background
    borderSpec: ToolTipStyle.borderSpec(Border.surfaceSpec("tooltip", "border", Commons.Color.tooltip.border, Style.normalBorderWidth))
    radius: ToolTipStyle.radius(Style.cornerRadius)
    HoverHandler { id: cardHover }
    PointHandler {
      id: cardPress
      acceptedButtons: Qt.AllButtons
      onActiveChanged: if (active) root.keyboardFocused = false
    }
  }
  contentItem: Item {
    implicitWidth: body.implicitWidth
    implicitHeight: body.implicitHeight
    HoverHandler { id: hover }
    Loader {
      id: body
      anchors.fill: parent
      active: root.visible
      sourceComponent: root.content
      Accessible.role: Accessible.Dialog
      onLoaded: if (root.keyboardOpened) root.focusContent()
      // Sees every key pressed inside, even those a control or Tab consumes.
      Keys.onShortcutOverride: root.keyboardFocused = true
      Keys.onEscapePressed: root.close()
    }
    // Passive observer above loaded controls so pointer clicks clear keyboard hold
    // without intercepting or stealing grabs from child MouseAreas/controls.
    Item {
      anchors.fill: parent
      z: 1
      PointHandler {
        id: pointerPress
        acceptedButtons: Qt.AllButtons
        onActiveChanged: if (active) root.keyboardFocused = false
      }
    }
  }
  onOpened: if (keyboardOpened) focusContent()
  onAboutToHide: {
    dismissed = sourceHovered
    showTimer.stop()
    closeTimer.stop()
  }
  onClosed: {
    // Popup restores keyboard focus itself and preserves a new outside target.
    keyboardOpened = false
    keyboardFocused = false
  }
  Timer { id: showTimer; interval: root.delay; onTriggered: if (root.sourceHovered && !root.dismissed) root.open() }
  Timer { id: closeTimer; interval: root.closeDelay; onTriggered: root.close() }
  enter: Transition {
    NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Style.duration(120); easing.type: Easing.OutCubic }
  }
  exit: Transition {
    NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Style.duration(80); easing.type: Easing.OutCubic }
  }
}
