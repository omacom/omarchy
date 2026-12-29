import QtQuick
import qs.Commons

// The look of onboarding's cards: Omi, a title and the
// ✕, then what the card has (this item's children), then its buttons. What Omi
// has to say shows above it, and the line along the bottom is how far along
// the tutorial is.
FocusScope {
  id: panel

  property var host
  readonly property alias tones: shades
  property string title: ""
  property string says: ""
  // One small line under the title, for what the picture can't say.
  property string note: ""
  // The ✕'s key, shown in its tooltip.
  property string crossKey: ""
  property bool crossed: true
  // Icon buttons beside the ✕.
  property alias tools: toolRow.data
  // The buttons, left and right.
  property alias before: leftRow.data
  property alias after: rightRow.data
  default property alias content: column.data

  // Wide enough for a row that can't wrap.
  property real need: 0
  readonly property real pad: Style.space(20)
  // What is above the card for Omi's line.
  readonly property real above: Style.space(44)

  signal closed()

  implicitWidth: Math.min(Style.space(660), Math.ceil(Math.max(Style.space(428), need + 2 * pad,
    leftRow.width + rightRow.width + Style.space(24) + 2 * pad,
    heading.anchors.leftMargin + heading.implicitWidth + head.toolsWidth + 2 * pad, words.implicitWidth + 2 * pad)))
  implicitHeight: above + box.height

  // Left and right are the same in any language.
  LayoutMirroring.enabled: false
  LayoutMirroring.childrenInherit: true

  Tones { id: shades }

  OmiSays {
    id: words
    x: 0
    anchors.bottom: box.top
    anchors.bottomMargin: Style.space(10)
    // Points at Omi's middle.
    tip: panel.pad + omi.bodyWidth / 2
    tones: shades
    text: panel.says
  }

  Rectangle {
    id: box
    y: panel.above
    width: parent.width
    height: Math.ceil(foot.y + (foot.visible ? foot.height : -Style.space(20)) + panel.pad)
    color: shades.background
    border.width: 1
    border.color: shades.line

    // Clicks stay on the card.
    MouseArea { anchors.fill: parent }

    Along { tones: shades; place: panel.host ? panel.host.along : null; visible: of > 0 && panel.crossed }

    Item {
      id: head
      x: panel.pad
      y: Style.space(14)
      width: parent.width - 2 * panel.pad
      height: Style.space(34)
      // What the title leaves room for, on its right.
      readonly property real toolsWidth: cross.width + cross.anchors.rightMargin + Style.space(8)
        + (toolRow.width > 0 ? toolRow.width + toolRow.anchors.rightMargin : 0)
      CardOmi {
        id: omi
        host: panel.host
        size: Style.space(34)
        // Its frame on the margin, as the text under it is.
        x: -bodyLeft
        color: shades.accent
        anchors.verticalCenter: parent.verticalCenter
      }
      Words {
        id: heading
        anchors { left: parent.left; leftMargin: omi.bodyWidth + Style.space(12); right: parent.right; rightMargin: head.toolsWidth; verticalCenter: parent.verticalCenter }
        tones: shades
        level: "title"
        text: panel.title
        elide: Text.ElideRight
      }
      // Set apart from the ✕, which leaves rather than moves.
      Row {
        id: toolRow
        anchors { right: cross.left; rightMargin: Style.space(8); verticalCenter: parent.verticalCenter }
      }
      PlainButton {
        id: cross
        anchors { right: parent.right; rightMargin: -Style.space(8); verticalCenter: parent.verticalCenter }
        width: panel.crossed ? implicitWidth : 0
        visible: panel.crossed
        tones: shades
        label: I18n.t("onboarding.close")
        key: panel.crossKey
        tipped: true
        tipFlush: true
        onClicked: panel.closed()
        LineIcon { anchors.centerIn: parent; width: Style.space(14); color: cross.ink }
      }
    }

    Column {
      id: column
      x: panel.pad
      y: head.y + head.height + Style.space(14)
      width: parent.width - 2 * panel.pad
      spacing: Style.space(12)
      Words {
        width: parent.width
        visible: text !== ""
        tones: shades
        level: "note"
        text: panel.note
        wrapMode: Text.Wrap
      }
    }

    Item {
      id: foot
      x: panel.pad
      y: column.y + column.height + Style.space(20)
      width: parent.width - 2 * panel.pad
      height: Style.space(34)
      visible: leftRow.width + rightRow.width > 0
      Row { id: leftRow; anchors.left: parent.left; spacing: Style.space(8) }
      Row { id: rightRow; anchors.right: parent.right; spacing: Style.space(8) }
    }
  }
}
