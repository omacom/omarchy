import QtQuick
import qs.Commons
import qs.Commons as Commons

BorderSurface {
  id: card
  shadowSection: "popups"

  // Right-to-left languages read the OSD mirrored, including on lock surfaces
  // where WlSessionLockSurface does not set mirroring on its contentItem.
  LayoutMirroring.enabled: Commons.I18n.rightToLeft
  LayoutMirroring.childrenInherit: true

  property var osd: Commons.OsdState
  property bool shown: osd ? !!osd.opened : false

  readonly property string icon: osd ? osd.icon : ""
  readonly property string message: osd ? osd.message : ""
  readonly property string iconKey: osd ? osd.iconKey : ""
  readonly property int value: osd ? osd.value : 0
  readonly property int maxValue: osd ? Math.max(1, osd.maxValue) : 100
  readonly property bool hasProgress: osd ? !!osd.hasProgress : false
  readonly property string widestIcon: osd ? osd.widestIcon : "\uf028"
  readonly property bool mediaOsd: iconKey.indexOf("media") === 0 || iconKey.indexOf("player") === 0

  // The card is built out of measured columns instead of fixed widths, so it
  // keeps exactly `pad` between border and content on every side whatever
  // glyph or message it carries. Messages grow with their text up to
  // `maxMessageWidth` and elide beyond it.
  readonly property int pad: Style.space(16)
  readonly property int gap: Style.space(16)
  // A glyph next to a message reads airier than it measures: the icon outline
  // and the letterforms both fall away from their ink extremes, so the space
  // between them opens up well past the nominal gap. Text takes two thirds of
  // it; the progress bar's hard edge keeps the full gap.
  readonly property int messageGap: Math.round(card.gap * 2 / 3)
  readonly property int barWidth: Style.space(142)
  readonly property int maxMessageWidth: card.mediaOsd ? Style.space(325) : Style.space(190)

  // Nerd Font glyphs draw well outside their monospace cell, so the icon
  // column is measured by ink rather than by advance width. Progress OSDs pin
  // it to the widest glyph the model can return, so the bar doesn't shift when
  // volume crosses an icon threshold.
  readonly property int iconInkWidth: Math.ceil(iconMetrics.tightBoundingRect.width)
  readonly property int iconWidth: card.hasProgress
    ? Math.max(card.iconInkWidth, Math.ceil(widestIconMetrics.tightBoundingRect.width))
    : card.iconInkWidth
  // Same idea for the readout: it is as wide as the longest percentage so the
  // digits don't jitter between 9% and 100%.
  readonly property int valueWidth: Math.ceil(Math.max(valueMetrics.advanceWidth, messageMetrics.advanceWidth))
  readonly property int messageWidth: Math.min(Math.ceil(messageMetrics.advanceWidth), card.maxMessageWidth)
  readonly property int contentWidth: card.hasProgress
    ? card.iconWidth + card.gap + card.barWidth + card.gap + card.valueWidth
    : (card.message === "" ? card.iconWidth : card.iconWidth + card.messageGap + card.messageWidth)

  // Visual-only card: never steal focus, clicks, or pointer hover (important
  // when hosted above the lock screen's wake MouseArea and password field).
  enabled: false
  width: card.borderLeft + card.pad + card.contentWidth + card.pad + card.borderRight
  height: card.borderTop + card.pad + Style.font.displayLarge + card.pad + card.borderBottom
  color: Util.alpha(Commons.Color.popups.background, 0.97)
  borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, Math.max(1, Style.space(2)))
  radius: Style.cornerRadius
  opacity: card.shown ? 1 : 0

  TextMetrics {
    id: messageMetrics
    font.family: Style.font.family
    font.bold: true
    font.pixelSize: Style.font.title
    text: card.message
  }

  TextMetrics {
    id: valueMetrics
    font: messageMetrics.font
    text: Commons.I18n.formatNumber(100) + "%"
  }

  TextMetrics {
    id: iconMetrics
    font.family: Style.font.family
    font.pixelSize: Style.font.displayLarge
    text: card.icon
  }

  TextMetrics {
    id: widestIconMetrics
    font: iconMetrics.font
    text: card.widestIcon
  }

  Row {
    anchors.fill: parent
    anchors.topMargin: card.borderTop + card.pad
    anchors.rightMargin: card.borderRight + card.pad
    anchors.bottomMargin: card.borderBottom + card.pad
    anchors.leftMargin: card.borderLeft + card.pad
    spacing: card.hasProgress ? card.gap : card.messageGap
    Item {
      width: card.iconWidth
      height: parent.height
      Text {
        textFormat: Text.PlainText
        // Sit the glyph's ink flush in the column, centered when the
        // column is wider than this particular glyph.
        x: Math.round((card.iconWidth - card.iconInkWidth) / 2 - iconMetrics.tightBoundingRect.x)
        anchors.verticalCenter: parent.verticalCenter
        text: card.icon
        font: iconMetrics.font
        color: Commons.Color.popups.text
      }
    }
    Rectangle {
      visible: card.hasProgress
      width: card.barWidth
      height: Math.max(Style.space(6), Style.spacing.sm)
      anchors.verticalCenter: parent.verticalCenter
      color: Util.alpha(Commons.Color.popups.text, 0.45)
      Rectangle {
        // Anchored so a right-to-left layout fills from the right.
        anchors.left: parent.left
        height: parent.height
        width: parent.width * (card.hasProgress ? card.value / card.maxValue : 0)
        color: Commons.Color.accent

        Behavior on width {
          enabled: card.shown
          NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic }
        }
      }
    }
    Text {
      textFormat: Text.PlainText
      visible: card.message !== ""
      width: card.hasProgress ? card.valueWidth : card.messageWidth
      // The readout hugs the card edge so a short percentage doesn't leave
      // a hole in the padding; the slack lands in the gap after the bar.
      horizontalAlignment: card.hasProgress ? Text.AlignRight : Text.AlignLeft
      anchors.verticalCenter: parent.verticalCenter
      text: card.message
      font: messageMetrics.font
      color: Commons.Color.popups.text
      elide: Text.ElideRight
      maximumLineCount: 1
    }
  }
}
