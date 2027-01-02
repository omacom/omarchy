import QtQuick
import QtQuick.Controls

// Holds a panel's column, and scrolls it only where the screen is too short for
// all of it, as a small or heavily scaled one is with large text.
Flickable {
  id: root

  // The panel it is in.
  required property KeyboardPanel host
  // By the tallest the content can be drawn. The height is no guide, as it
  // trails the content while the card grows.
  readonly property bool overflows: contentHeight > host.contentRoom + 1

  clip: overflows
  interactive: overflows
  boundsBehavior: Flickable.StopAtBounds
  ScrollBar.vertical: ScrollBar { policy: root.overflows ? ScrollBar.AsNeeded : ScrollBar.AlwaysOff }

  onOverflowsChanged: if (!overflows) contentY = 0

  // The content outlives a close, and is to open at its top again.
  Connections {
    target: root.host
    function onOpenChanged() { if (root.host.open) root.contentY = 0 }
  }

  // Scrolls no further than it takes to show an item, or to the top for none.
  function reveal(item) {
    if (!overflows) return
    var top = item ? item.mapToItem(contentItem, 0, 0).y : 0
    var bottom = item ? top + item.height : 0
    contentY = Math.max(0, Math.min(top, contentHeight - height, Math.max(contentY, bottom - height)))
  }
}
