import QtQuick
import QtQuick.Effects
import qs.Commons
import "Programs.js" as Programs

// Two connected menus. Keep the previous branch open briefly while moving
// diagonally between columns, and never let a pointer timer override the keys.
Item {
  id: menus
  required property var host
  required property real availableHeight
  readonly property var colors: host.colors
  readonly property var folders: host.catalog.folders
  readonly property var topRows: folders.map(f => f.key).concat(Programs.shortcuts, host.recentIds.length ? ["clearHistory"] : [])
  readonly property int rowHeight: 22
  property int current: -1
  property int branch: -1
  readonly property var subRows: branch >= 0 && branch < folders.length ? folders[branch].children : []
  readonly property bool expanded: subRows.length > 0
  readonly property int pageSize: Math.max(1, Math.floor((availableHeight - 10) / rowHeight))
  readonly property int pad: 3
  width: 386
  height: topRows.length * rowHeight + 2 * pad
  onVisibleChanged: if (!visible) reset()
  onTopRowsChanged: reset()

  function reset() {
    delay.stop()
    current = branch = -1
  }
  function open(index) {
    reset()
    current = 0
    if (index >= 0 && index < folders.length) {
      current = index
      enter()
    }
  }
  function hover(index) {
    host.keepPrograms()
    if (current === index && (branch === index || delay.running)) return
    current = index
    delay.restart()
  }
  function enter() {
    delay.stop()
    branch = current < folders.length ? current : -1
    list.currentIndex = expanded ? 0 : -1
    list.positionViewAtBeginning()
  }
  function activate(index) {
    if (index < 0 || index >= topRows.length) return
    current = index
    if (index < folders.length) enter()
    else host.launch(topRows[index])
  }
  function navigate(event) {
    const key = event.key
    const enterKey = key === Qt.Key_Return || key === Qt.Key_Enter || key === Qt.Key_Space
    delay.stop()
    if (key === Qt.Key_Left || key === Qt.Key_Escape || key === Qt.Key_Backtab) {
      if (expanded) {
        current = branch
        branch = -1
      } else host.hidePrograms()
    } else if (expanded && enterKey) {
      if (list.currentIndex >= 0 && list.currentIndex < subRows.length) host.launch(subRows[list.currentIndex])
    } else if (!expanded && (key === Qt.Key_Right || key === Qt.Key_Tab || enterKey)) {
      if (enterKey || current < folders.length) activate(current)
    } else {
      const rows = expanded ? subRows : topRows
      const n = rows.length
      let i = expanded ? list.currentIndex : current
      if (key === Qt.Key_Up || key === Qt.Key_Down)
        i = (i + n + (key === Qt.Key_Up ? -1 : 1)) % n
      else if (key === Qt.Key_Home) i = 0
      else if (key === Qt.Key_End) i = n - 1
      else if (key === Qt.Key_PageUp) i = Math.max(0, i - pageSize)
      else if (key === Qt.Key_PageDown) i = Math.min(n - 1, i + pageSize)
      else if (event.text && event.text.trim()) {
        const letter = event.text.toLowerCase()
        for (let step = 1; step <= n; ++step) {
          const candidate = (i + step) % n
          if (host.displayName(rows[candidate]).toLowerCase().startsWith(letter)) {
            i = candidate
            break
          }
        }
      } else return
      if (expanded) {
        list.currentIndex = i
        list.positionViewAtIndex(i, ListView.Contain)
      } else current = i
    }
  }

  Timer {
    id: delay
    interval: 270
    onTriggered: menus.enter()
  }

  component Frame: Rectangle {
    color: "white"
    border.width: 1
    border.color: menus.colors.menuBorder
    RectangularShadow {
      anchors.fill: parent
      z: -1
      color: "#66000000"
      blur: 6
      offset: Qt.vector2d(3, 3)
    }
    Rectangle {
      x: 1; y: 1
      width: parent.width - 2
      height: parent.height - 2
      color: "transparent"
      border.color: menus.colors.menuMid
    }
    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      onEntered: menus.host.keepPrograms()
    }
  }
  component RowItem: Rectangle {
    id: row
    required property int index
    required property string modelData
    property bool sub: false
    readonly property bool folder: !sub && index < menus.folders.length
    readonly property bool lit: sub ? index === list.currentIndex : index === menus.current
    height: menus.rowHeight
    color: lit ? menus.colors.selection : "white"
    Artwork {
      x: 4; width: 16
      anchors.verticalCenter: parent.verticalCenter
      artwork: row.folder ? "folder" : row.modelData === "clearHistory" ? "trash" : menus.host.artwork(row.modelData)
      fallback: artwork ? "" : menus.host.fallback(row.modelData)
    }
    Text {
      x: 25; width: parent.width - (row.folder ? 44 : 30)
      anchors.verticalCenter: parent.verticalCenter
      text: menus.host.displayName(row.modelData)
      textFormat: Text.PlainText
      elide: Text.ElideRight
      color: row.lit ? "white" : "#101010"
      font.family: Style.font.family
      font.pixelSize: 11
    }
    Text {
      visible: row.folder
      anchors.right: parent.right
      anchors.rightMargin: 7
      anchors.verticalCenter: parent.verticalCenter
      text: "▶"
      font.pixelSize: 9
      color: row.lit ? "white" : "#202020"
    }
    Rectangle {
      visible: !row.lit && !row.sub && (row.index === menus.folders.length || row.modelData === "clearHistory")
      x: 2; width: parent.width - 4; height: 1
      color: "#b4c6de"
    }
    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      function highlight() {
        if (row.sub) {
          delay.stop()
          menus.host.keepPrograms()
          menus.current = menus.branch
          list.currentIndex = row.index
        } else menus.hover(row.index)
      }
      onEntered: highlight()
      onPositionChanged: highlight()
      onClicked: row.sub ? menus.host.launch(row.modelData) : menus.activate(row.index)
    }
  }

  Frame {
    id: first
    width: 174
    height: menus.height
    Column {
      x: menus.pad; y: menus.pad
      Repeater {
        model: menus.topRows
        delegate: RowItem { width: first.width - 2 * menus.pad }
      }
    }
  }
  Frame {
    id: second
    visible: menus.expanded
    x: first.width - 3
    width: menus.width - x
    height: Math.min(menus.subRows.length, menus.pageSize) * menus.rowHeight + 2 * menus.pad
    y: Math.min(menus.height - height, menus.branch * menus.rowHeight)
    readonly property bool overflow: menus.subRows.length > menus.pageSize
    ListView {
      id: list
      x: menus.pad; y: menus.pad
      width: parent.width - 2 * menus.pad - (second.overflow ? 13 : 0)
      height: parent.height - 2 * menus.pad
      model: menus.subRows
      clip: true
      boundsBehavior: Flickable.StopAtBounds
      keyNavigationEnabled: false
      highlightFollowsCurrentItem: false
      delegate: RowItem { sub: true; width: list.width }
    }
    Rectangle {
      id: scroll
      visible: second.overflow
      x: list.x + list.width; y: list.y
      width: 13; height: list.height
      color: "#ece9d8"
      Rectangle {
        id: thumb
        width: parent.width
        height: Math.max(18, parent.height * list.visibleArea.heightRatio)
        y: (parent.height - height) * list.contentY / Math.max(1, list.contentHeight - list.height)
        radius: 2
        border.color: menus.colors.menuBorder
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0; color: "white" }
          GradientStop { position: 1; color: menus.colors.menuSide }
        }
        Repeater {
          model: 3
          Rectangle {
            required property int index
            width: 5; height: 1; x: 4
            y: thumb.height / 2 + 2 * (index - 1)
            color: menus.colors.menuBorder
          }
        }
      }
      MouseArea {
        anchors.fill: parent
        property real offset: 0
        function seek(at) {
          const ratio = Math.max(0, Math.min(1, (at - offset) / Math.max(1, height - thumb.height)))
          list.contentY = ratio * (list.contentHeight - list.height)
        }
        onPressed: mouse => {
          offset = mouse.y >= thumb.y && mouse.y < thumb.y + thumb.height ? mouse.y - thumb.y : thumb.height / 2
          seek(mouse.y)
        }
        onPositionChanged: mouse => { if (pressed) seek(mouse.y) }
      }
    }
  }
}
