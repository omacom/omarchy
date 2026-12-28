import QtQuick
import QtQuick.Controls
import qs.Commons
import qs.Commons as Commons

// Pointer-transparent tooltip rendered directly on Overlay.overlay. Drop-in:
// declare inside the hovered item and bind `visible` to the hover state, e.g.
//   PanelToolTip {
//     visible: mouse.containsMouse && !mouse.pressed
//     text: "Forget network"
//   }
//
// Rooted in an inert HoverHandler so it automatically receives its declaring
// Item as `parent` without occupying a layout slot in Row/Column/Grid/Layout,
// and never routes clicks through Qt Quick Controls' QQuickPopup/QQuickOverlay
// pointer interception.
//
// Defaults pull from [tooltip] in shell.toml via Commons.Color.tooltip.*. Override
// the panel* properties per-instance only when you need a tooltip that
// intentionally diverges from the theme.
HoverHandler {
  id: root

  enabled: false

  property bool visible: false
  property string text: ""
  property int delay: 400
  property int timeout: -1
  property int closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent | Popup.CloseOnReleaseOutsideParent
  property real margins: 6
  property real padding: 0
  property real leftPadding: padding
  property real rightPadding: padding
  property real topPadding: padding
  property real bottomPadding: padding
  property real x: NaN
  property real y: NaN

  property color panelForeground: Commons.Color.tooltip.text
  property color panelBackground: Commons.Color.tooltip.background
  property color panelBorder: Commons.Color.tooltip.border
  property real panelRadius: Style.cornerRadius
  property string fontFamily: Style.font.family
  property real fontSize: Style.font.bodySmall
  property var panelBorderSpec: Border.localOrSurfaceSpec("tooltip", "border", panelBorder, Commons.Color.tooltip.border, Style.normalBorderWidth)

  readonly property real implicitContentWidth: naturalProbe.implicitWidth
  property real implicitWidth: implicitContentWidth + leftPadding + rightPadding
  readonly property real width: popupSurface.width
  readonly property real height: popupSurface.height
  readonly property bool opened: popupSurface.visible

  property bool _shown: false
  readonly property bool _hasPointerClosePolicy: (closePolicy & (
    Popup.CloseOnPressOutside | Popup.CloseOnPressOutsideParent
    | Popup.CloseOnReleaseOutside | Popup.CloseOnReleaseOutsideParent
  )) !== 0

  function _dismiss() {
    delayTimer.stop()
    timeoutTimer.stop()
    _shown = false
  }

  function _pointInItem(item, scenePos) {
    if (!item || !item.visible) return false
    var local = item.mapFromItem(null, scenePos.x, scenePos.y)
    return item.contains(local)
  }

  function _tryCloseOnPointer(scenePos, isPress) {
    if (!popupSurface.visible) return false
    var onOutside = (closePolicy & (isPress ? Popup.CloseOnPressOutside : Popup.CloseOnReleaseOutside)) !== 0
    var onOutsideParent = (closePolicy & (isPress ? Popup.CloseOnPressOutsideParent : Popup.CloseOnReleaseOutsideParent)) !== 0
    if (!onOutside && !onOutsideParent) return false
    if (_pointInItem(popupSurface, scenePos)) return false
    if (onOutsideParent && _pointInItem(root.parent, scenePos)) return false
    _dismiss()
    return true
  }

  function _showNow() {
    _shown = true
    if (timeout > 0) {
      timeoutTimer.interval = timeout
      timeoutTimer.restart()
    } else {
      timeoutTimer.stop()
    }
  }

  function _syncVisibility() {
    if (visible && text !== "") {
      if (_shown) return
      if (delay <= 0) {
        delayTimer.stop()
        _showNow()
      } else {
        delayTimer.interval = delay
        delayTimer.restart()
      }
    } else {
      _dismiss()
    }
  }

  Component.onCompleted: _syncVisibility()
  onVisibleChanged: _syncVisibility()
  onTextChanged: _syncVisibility()
  onDelayChanged: _syncVisibility()
  onTimeoutChanged: {
    if (_shown) {
      if (timeout > 0) {
        timeoutTimer.interval = timeout
        timeoutTimer.restart()
      } else {
        timeoutTimer.stop()
      }
    }
  }

  Component.onDestruction: {
    delayTimer.stop()
    timeoutTimer.stop()
    dismissObserver.visible = false
    dismissObserver.parent = null
    popupSurface.visible = false
    popupSurface.parent = null
  }

  property Timer _delayTimer: Timer {
    id: delayTimer
    repeat: false
    onTriggered: {
      if (root.visible && root.text !== "") root._showNow()
    }
  }

  property Timer _timeoutTimer: Timer {
    id: timeoutTimer
    repeat: false
    onTriggered: root._dismiss()
  }

  // Own overlay-sized Item so sibling tooltips do not share a PointHandler
  // parent; PointHandler takes only a passive grab and leaves events unaccepted
  // so underlying controls still receive presses, releases, and clicks.
  property Item _dismissObserver: Item {
    id: dismissObserver

    readonly property Item overlay: popupSurface.overlay

    parent: overlay
    visible: popupSurface.visible && root._hasPointerClosePolicy && overlay !== null
    z: popupSurface.z + 1
    x: 0
    y: 0
    width: overlay ? overlay.width : 0
    height: overlay ? overlay.height : 0

    PointHandler {
      id: pointerObserver
      enabled: dismissObserver.visible
      target: null
      acceptedButtons: Qt.AllButtons
      grabPermissions: PointerHandler.ApprovesTakeOverByAnything
      onActiveChanged: {
        if (active) root._tryCloseOnPointer(point.scenePosition, true)
      }
      onGrabChanged: function(transition, eventPoint) {
        if (transition === PointerDevice.UngrabPassive) {
          root._tryCloseOnPointer(eventPoint.scenePosition, false)
        }
      }
    }
  }

  property Item _surface: BorderSurface {
    id: popupSurface

    readonly property Item overlay: root.parent ? root.parent.Overlay.overlay : null

    parent: overlay
    visible: root._shown && root.text !== "" && overlay !== null && root.parent !== null && root.parent.visible
    z: 100000
    shadowSection: "tooltip"
    color: root.panelBackground
    borderSpec: root.panelBorderSpec
    radius: root.panelRadius
    width: Math.ceil(root.implicitWidth)
    height: Math.ceil(tipText.implicitHeight + root.topPadding + root.bottomPadding)

    readonly property point _pos: {
      if (!visible || !overlay || !root.parent) return Qt.point(0, 0)
      void root.parent.x
      void root.parent.y
      var relX = isNaN(root.x) ? (root.parent.width - width) / 2 : root.x
      var relY = isNaN(root.y) ? -height - 3 : root.y
      var pt = root.parent.mapToItem(overlay, relX, relY)
      var px = pt.x
      var py = pt.y
      if (isNaN(root.y) && py < root.margins) {
        py = root.parent.mapToItem(overlay, 0, root.parent.height + 3).y
      }
      var maxX = Math.max(root.margins, overlay.width - width - root.margins)
      var maxY = Math.max(root.margins, overlay.height - height - root.margins)
      return Qt.point(
        Math.round(Math.max(root.margins, Math.min(px, maxX))),
        Math.round(Math.max(root.margins, Math.min(py, maxY)))
      )
    }
    x: _pos.x
    y: _pos.y

    Text {
      id: naturalProbe
      visible: false
      textFormat: Text.PlainText
      text: root.text
      font.family: root.fontFamily
      font.pixelSize: root.fontSize
      leftPadding: Border.left(root.panelBorderSpec) + Style.spacing.controlPaddingX
      rightPadding: Border.right(root.panelBorderSpec) + Style.spacing.controlPaddingX
      topPadding: Border.top(root.panelBorderSpec) + Style.spacing.controlPaddingY
      bottomPadding: Border.bottom(root.panelBorderSpec) + Style.spacing.controlPaddingY
    }

    Text {
      id: tipText
      textFormat: Text.PlainText
      text: root.text
      color: root.panelForeground
      font.family: root.fontFamily
      font.pixelSize: root.fontSize
      wrapMode: Text.WordWrap
      x: root.leftPadding
      y: root.topPadding
      width: Math.max(0, popupSurface.width - root.leftPadding - root.rightPadding)
      leftPadding: naturalProbe.leftPadding
      rightPadding: naturalProbe.rightPadding
      topPadding: naturalProbe.topPadding
      bottomPadding: naturalProbe.bottomPadding
    }
  }
}
