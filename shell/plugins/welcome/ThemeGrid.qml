import QtQuick
import qs.Commons
import qs.Commons as Commons

// Live 6-column theme swatch grid for Welcome's Theme step. Clicking a swatch
// applies immediately; keyboard navigation debounces in WelcomeCard. While a
// switch is in flight, the active swatch's accent border gently breathes.
WelcomeScroll {
  id: root

  property var themes: []
  property int columns: 6
  property string activeTheme: ""
  property bool applying: false
  property bool pointerAwake: false

  property color foreground: Commons.Color.menu.text
  property color accent: Commons.Color.accent
  property string fontFamily: Style.font.menuFamily

  signal picked(string themeId, bool immediate)

  bodyHeight: themeGrid.height

  Grid {
    id: themeGrid
    width: root.innerWidth
    columns: root.columns
    spacing: Style.space(9)

    Repeater {
      model: root.themes

      Item {
        id: swatchCell
        required property int index
        required property var modelData
        readonly property bool selected: root.activeTheme === modelData.id
        readonly property bool hovered: root.pointerAwake && swatchPointer.containsMouse
        readonly property bool busy: selected && root.applying

        width: (themeGrid.width - (themeGrid.columns - 1) * themeGrid.spacing) / themeGrid.columns
        height: Style.space(78)

        onSelectedChanged: {
          if (selected) {
            root.kept = swatchCell
            root.follow()
          } else if (root.kept === swatchCell) {
            root.kept = null
          }
        }
        onYChanged: if (selected) root.follow()

        Accessible.role: Accessible.RadioButton
        Accessible.name: modelData.name
        Accessible.checked: selected
        Accessible.onPressAction: root.picked(modelData.id, true)

        // Mini desktop swatch card (background, 3 foreground bars, 1 accent pill, 5 palette dots).
        Rectangle {
          id: swatchBox
          property real busyPulse: 1
          width: parent.width
          height: Style.space(58)
          radius: Style.cornerRadius
          color: modelData.background
          border.width: swatchCell.selected ? Math.max(1, Style.space(2)) : Style.spacing.hairline
          border.color: swatchCell.selected ? Util.alpha(root.accent, swatchCell.busy ? busyPulse : 1)
            : swatchCell.hovered ? Util.alpha(root.foreground, 0.48)
            : Util.alpha(root.foreground, 0.2)

          SequentialAnimation {
            running: swatchCell.busy && root.visible && !Style.reduceMotion
            loops: Animation.Infinite
            NumberAnimation { target: swatchBox; property: "busyPulse"; from: 1; to: 0.38; duration: Style.duration(520); easing.type: Easing.InOutSine }
            NumberAnimation { target: swatchBox; property: "busyPulse"; from: 0.38; to: 1; duration: Style.duration(520); easing.type: Easing.InOutSine }
          }

          scale: swatchPointer.pressed ? 0.97 : 1
          Behavior on scale {
            NumberAnimation {
              duration: Style.duration(160)
              easing.type: Easing.Bezier
              easing.bezierCurve: Style.easeOut
            }
          }

          Column {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.topMargin: Style.space(9)
            anchors.leftMargin: Style.space(9)
            anchors.rightMargin: Style.space(9)
            spacing: Style.space(4)

            Rectangle {
              width: parent.width * 0.42
              height: Style.space(5)
              radius: Style.cornerRadius > 0 ? height / 2 : 0
              color: modelData.accent
            }

            Rectangle {
              width: parent.width * 0.84
              height: Style.space(3)
              radius: Style.cornerRadius > 0 ? 1 : 0
              color: Util.alpha(modelData.foreground, 0.78)
            }

            Rectangle {
              width: parent.width * 0.64
              height: Style.space(3)
              radius: Style.cornerRadius > 0 ? 1 : 0
              color: Util.alpha(modelData.foreground, 0.45)
            }

            Rectangle {
              width: parent.width * 0.50
              height: Style.space(3)
              radius: Style.cornerRadius > 0 ? 1 : 0
              color: Util.alpha(modelData.foreground, 0.28)
            }
          }

          Row {
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            anchors.leftMargin: Style.space(9)
            anchors.bottomMargin: Style.space(7)
            spacing: Style.space(4)

            Repeater {
              model: modelData.dots

              Rectangle {
                required property string modelData
                width: Style.space(5)
                height: width
                radius: width / 2
                color: modelData
              }
            }
          }
        }

        Text {
          textFormat: Text.PlainText
          text: modelData.name
          color: swatchCell.selected ? root.foreground : Util.alpha(root.foreground, 0.72)
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          font.bold: swatchCell.selected
          elide: Text.ElideRight
          horizontalAlignment: Text.AlignHCenter
          width: parent.width
          anchors.top: swatchBox.bottom
          anchors.topMargin: Style.space(4)
        }

        MouseArea {
          id: swatchPointer
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: root.picked(modelData.id, true)
        }
      }
    }
  }
}
