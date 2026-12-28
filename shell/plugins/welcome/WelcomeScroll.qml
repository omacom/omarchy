import QtQuick
import qs.Commons
import qs.Commons as Commons

// Vertically scrollable region with a small bleed margin so focus borders never
// clip, automatic top/bottom gradient edge fades when overflowing, and smooth
// keyboard-follow reveal for the currently selected child item.
Item {
  id: root

  default property alias content: inner.data
  property real bodyHeight: 0
  property bool pointing: false
  property color fadeColor: Commons.Color.menu.background
  property Item kept: null

  readonly property real bleed: Style.space(4)
  readonly property real fade: Math.min(Style.space(24), height / 2)
  readonly property real innerWidth: Math.max(0, width)
  property alias contentY: flick.contentY
  readonly property alias contentHeight: flick.contentHeight

  property bool due: false
  onPointingChanged: if (pointing) due = false

  function reset() {
    due = false
    flick.contentY = 0
  }

  function reveal() {
    if (!due) return
    due = false
    if (!kept) return
    var top = kept.y
    var bottom = top + kept.height + bleed * 2
    var yPos = flick.contentY
    if (top - fade < yPos) yPos = Math.floor(top - fade)
    else if (bottom + fade > yPos + flick.height) yPos = Math.ceil(bottom + fade - flick.height)
    flick.contentY = Math.max(0, Math.min(Math.max(0, flick.contentHeight - flick.height), yPos))
  }

  function follow() {
    if (pointing) return
    due = true
    Qt.callLater(reveal)
  }

  Flickable {
    id: flick
    anchors.fill: parent
    anchors.margins: -root.bleed
    clip: true
    contentHeight: root.bodyHeight + root.bleed * 2
    boundsBehavior: Flickable.StopAtBounds
    interactive: contentHeight > height

    onContentHeightChanged: root.follow()
    onHeightChanged: root.follow()

    Item {
      id: inner
      x: root.bleed
      y: root.bleed
      width: root.innerWidth
      height: root.bodyHeight
    }
  }

  Repeater {
    model: root.visible ? 2 : 0

    Rectangle {
      required property int index
      readonly property bool atTop: index === 0
      readonly property real hidden: atTop ? flick.contentY : flick.contentHeight - flick.height - flick.contentY

      x: flick.x
      y: atTop ? flick.y : flick.y + flick.height - height
      width: flick.width
      height: root.fade
      visible: opacity > 0
      opacity: flick.contentHeight > flick.height ? Util.clamp(hidden / height, 0, 1) : 0
      gradient: Gradient {
        GradientStop { position: 0; color: Util.alpha(root.fadeColor, atTop ? 1 : 0) }
        GradientStop { position: 1; color: Util.alpha(root.fadeColor, atTop ? 0 : 1) }
      }
    }
  }
}
