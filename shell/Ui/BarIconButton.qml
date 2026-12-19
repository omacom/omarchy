import QtQuick
import Quickshell
import qs.Commons

WidgetButton {
  id: root

  property Component iconComponent: null
  property real slotSize: Style.bar.iconSlot
  property real opticalSize: Style.bar.iconCanvas
  property real iconSize: Math.min(Style.bar.iconSize, opticalSize)
  readonly property real visualIconSize: Style.bar.iconSize
  readonly property real canvasSize: Math.max(visualIconSize, opticalSize)
  property string labelText: ""
  property bool debugOpticalBounds: Quickshell.env("OMARCHY_DEBUG_BAR_ICONS") === "1"
  // The empty canvas either side of a full-size icon, and of a narrow one
  // (the battery).
  readonly property real labelInset: (canvasSize - visualIconSize) / 2
  readonly property real iconInset: (canvasSize - (glyph.visible ? glyph.paintedWidth : customIcon.paintedWidth)) / 2
  // The label starts where a full-size icon's ink would, so the gap to the
  // neighbour is an icon's, and sits a fixed gap from this icon's ink however
  // narrow it is. Whole pixels, so the slot's neighbours stay on the pixel grid.
  readonly property real labelExtent: label.visible && !vertical ? Math.round(label.implicitWidth + Style.space(6) + labelInset - iconInset) : 0
  // A vertical bar has no room beside the icon, so the label goes under it in
  // caption size, starting where a full-size icon's ink would end. The slot
  // grows by what the label adds, so the margins stay an icon's.
  readonly property real labelBelowExtent: label.visible && vertical ? Math.round(label.implicitHeight - labelInset) : 0
  // From the label's left edge to the icon's right, for marks that span both.
  readonly property real paintedContentWidth: content.width - labelInset - iconInset
  // From the icon's top to the label's bottom on a vertical bar.
  readonly property real paintedContentHeight: content.height - labelInset
  // A label shifts the icon within the centered group.
  readonly property real opticalCenterErrorX:
    content.x + opticalCanvas.x + (glyph.visible ? glyph.paintedCenterX : customIcon.width / 2 + customIcon.centerErrorX) - root.width / 2
      - labelExtent / 2
  readonly property real opticalCenterErrorY:
    content.y + (glyph.visible ? glyph.paintedCenterY : customIcon.height / 2 + customIcon.centerErrorY) - root.height / 2
      + labelBelowExtent / 2
  readonly property real glyphPaintedWidth: glyph.visible ? glyph.paintedWidth : 0
  readonly property real glyphPaintedHeight: glyph.visible ? glyph.paintedHeight : 0
  readonly property real glyphBaselineY: glyph.visible ? glyph.baselineY : 0
  readonly property int glyphFontSize: glyph.visible ? glyph.renderedFontSize : 0
  readonly property real componentPaintedWidth: customIcon.visible ? customIcon.paintedWidth : 0
  readonly property real componentPaintedHeight: customIcon.visible ? customIcon.paintedHeight : 0
  readonly property rect componentSourceBounds: customIcon.sourceBounds

  labelVisible: false
  hasVisualContent: text !== "" || iconComponent !== null || labelText !== ""
  fontSize: Style.bar.iconFont
  // A label widens the slot by what it adds, so the margins stay an icon's.
  fixedWidth: vertical ? -1 : slotSize + labelExtent
  fixedHeight: vertical ? slotSize + labelBelowExtent : -1

  Item {
    id: content
    // Exact coordinates preserve the center of odd-width slots.
    x: (root.width - width) / 2
    y: (root.height - height) / 2
    // The icon draws here rather than in WidgetButton's own label, so it takes
    // the press scale here too.
    scale: root.pressScale
    width: root.canvasSize + root.labelExtent
    height: root.canvasSize + root.labelBelowExtent

    Text {
      id: label
      visible: root.labelText !== ""
      textFormat: Text.PlainText
      text: root.labelText
      font.family: root.fontFamily
      font.pixelSize: root.vertical ? Style.font.caption : root.fontSize
      color: root.active && root.useActiveColor ? root.activeColor : root.foreground
      x: root.vertical ? Math.round((parent.width - implicitWidth) / 2) : root.labelInset
      // The figures center on the icon, measured as OpticalGlyph measures.
      y: root.vertical
        ? root.canvasSize - root.labelInset
        : parent.height / 2 - (baselineOffset + (figureMetrics.tightBoundingRect.y + figureMetrics.tightBoundingRect.height / 2) / 100)
      renderType: Text.NativeRendering
    }

    TextMetrics {
      id: figureMetrics
      font.family: label.font.family
      font.pixelSize: label.font.pixelSize * 100
      text: "0"
    }

    Item {
      id: opticalCanvas
      x: root.labelExtent
      width: root.canvasSize
      height: root.canvasSize

      OpticalGlyph {
        id: glyph
        anchors.fill: parent
        visible: root.iconComponent === null
        text: root.text
        fontFamily: root.fontFamily
        fontSize: root.fontSize
        paintedSize: root.visualIconSize
        color: root.active && root.useActiveColor ? root.activeColor : root.foreground
        rotation: root.textRotation
        debugBounds: root.debugOpticalBounds
      }

      BarIconContent {
        id: customIcon
        anchors.fill: parent
        visible: root.iconComponent !== null
        sourceComponent: root.iconComponent
        sourceSize: root.opticalSize
      }

      Rectangle {
        visible: root.debugOpticalBounds && root.iconComponent !== null
        anchors.fill: parent
        color: "transparent"
        border.width: 1
        border.color: "#4488ff"
      }
    }
  }

  Rectangle {
    visible: root.debugOpticalBounds
    anchors.fill: parent
    color: "transparent"
    border.width: 1
    border.color: "#ff4455"
  }
}
