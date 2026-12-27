import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Commons as Commons
import "LockLayout.js" as LockLayout

// The image, clock and date a theme can place around the password field. It
// only draws: it takes no input and is never told what is typed. Things in the
// same cell stack, and shrink to leave the field its room. An image placed
// freely can reach under the field, which is drawn over all of this.
Item {
  id: root

  required property var layout
  required property var grid
  required property var fieldCell
  required property real fieldHeight
  required property date now

  // Height of what is stacked above the field in the field's own cell.
  property real fieldStackHeight: 0

  // Every theme's image has the same path, so a switch while this shows has to
  // ask for it again.
  property int imageVersion: 0
  Connections {
    target: Commons.Color
    function onThemeShellValuesChanged() { root.imageVersion++ }
  }

  // Keeps the text readable on any wallpaper, blurred or not.
  layer.enabled: true
  layer.effect: MultiEffect {
    shadowEnabled: true
    shadowColor: Commons.Color.background
    shadowBlur: 0.6
    shadowOpacity: 0.7
    shadowVerticalOffset: 2
  }

  // Its implicit size is the size it is drawn at, which the loaders take on;
  // an Image's own is the size it was decoded at.
  component ThemeImage: Item {
    readonly property real aspect: image.implicitHeight > 0 ? image.implicitWidth / image.implicitHeight : 0
    implicitHeight: image.status === Image.Error ? 0 : Math.min(root.height * root.layout.imageSize, aspect > 0 ? root.width / aspect : root.height)
    // A column skips an item with no width, and the field would jump as the
    // image arrived, so it holds its height while it loads.
    implicitWidth: Math.max(1, implicitHeight * aspect)

    Image {
      id: image
      anchors.fill: parent
      // The one name there is, so a theme can't point at another file.
      source: Util.fileUrl(Commons.Color.currentThemePath + "/lock-screen.png") + "?v=" + root.imageVersion
      // Only ever shrinks the decode, keeping its shape.
      sourceSize: Qt.size(Math.ceil(root.width * Screen.devicePixelRatio), Math.ceil(root.height * root.layout.imageSize * Screen.devicePixelRatio))
      asynchronous: true
      cache: false
    }
  }

  Loader {
    objectName: "lockImage"
    active: root.layout.imageSpot !== null
    visible: active
    x: active ? (root.width - width) * root.layout.imageSpot.x : 0
    y: active ? (root.height - height) * root.layout.imageSpot.y : 0
    sourceComponent: ThemeImage {}
  }

  Repeater {
    model: LockLayout.stacks(root.layout, root.grid)

    Item {
      id: cell

      required property var modelData
      readonly property bool holdsField: modelData.key === root.fieldCell.key
      // On a short screen the one row holds every position, and the field's decides.
      readonly property real alignY: holdsField ? root.fieldCell.alignY : modelData.alignY
      readonly property real room: root.grid.cellHeight - (holdsField ? root.fieldHeight + root.grid.gap : 0)
      readonly property real fit: Math.max(0, Math.min(1, room / stack.height, width / stack.width))

      x: modelData.x
      y: modelData.y
      width: root.grid.cellWidth
      height: root.grid.cellHeight

      Binding {
        when: cell.holdsField
        root.fieldStackHeight: stack.height * cell.fit
      }

      Column {
        id: stack
        scale: cell.fit
        transformOrigin: Item.TopLeft
        x: (cell.width - width * cell.fit) * cell.modelData.alignX
        y: (cell.room - height * cell.fit) * cell.alignY
        spacing: 12

        Loader {
          objectName: "lockImage"
          active: cell.modelData.image === true
          visible: active
          x: (stack.width - width) * cell.modelData.alignX
          sourceComponent: ThemeImage {}
        }

        Text {
          objectName: "lockClock"
          visible: cell.modelData.clock === true
          x: (stack.width - width) * cell.modelData.alignX
          textFormat: Text.PlainText
          text: root.now.toLocaleTimeString(Qt.locale(Commons.I18n.formatLocale), root.layout.clockFormat)
          color: Commons.Color.foreground
          font.family: Style.font.family
          font.pixelSize: Math.round(root.height * 0.17 * root.layout.clockScale)
          font.weight: Font.Light
        }

        Text {
          objectName: "lockDate"
          visible: cell.modelData.date === true
          x: (stack.width - width) * cell.modelData.alignX
          textFormat: Text.PlainText
          text: root.now.toLocaleDateString(Qt.locale(Commons.I18n.formatLocale), Commons.I18n.t("clock.dayMonthFormat"))
          color: Commons.Color.foreground
          font.family: Style.font.family
          font.pixelSize: Math.round(Style.font.heading * 1.5)
        }
      }
    }
  }
}
