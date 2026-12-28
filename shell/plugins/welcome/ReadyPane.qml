import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The Ready finale screen: summarizes staged choices (each row clickable to
// jump straight back and edit) and highlights the Agents handoff card when
// Agents is available and no default agent is configured yet.
Item {
  id: root

  property var plan: ({ changes: [], argv: [], hasInstalls: false })
  property var finale: ({ title: "", subtitle: "", primary: null, secondary: null })
  property bool agentsAvailable: false
  property bool pointerAwake: false

  property color foreground: Commons.Color.menu.text
  property color accent: Commons.Color.accent
  property color dim: Util.alpha(foreground, 0.66)
  property color surface: Commons.Color.menu.background
  property string fontFamily: Style.font.menuFamily

  signal editStep(string stepId)
  signal confirmPrimary()

  readonly property bool hasCards: (plan && plan.changes && plan.changes.length > 0) || agentsAvailable

  Column {
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left
    anchors.right: parent.right
    spacing: Style.space(16)

    Column {
      width: parent.width
      spacing: Style.space(8)

      // Calm 5-band Omarchy emblem when neither summary nor agent card appears.
      Item {
        visible: !root.hasCards
        anchors.horizontalCenter: parent.horizontalCenter
        width: Style.space(52)
        height: width

        BrandMark {
          anchors.centerIn: parent
          width: Style.space(40)
          height: width
          foreground: root.foreground
          accent: root.accent
          surface: root.surface
        }
      }

      Text {
        textFormat: Text.PlainText
        text: root.finale ? root.finale.title : ""
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.heading
        font.bold: true
        horizontalAlignment: root.hasCards ? Text.AlignLeft : Text.AlignHCenter
        wrapMode: Text.WordWrap
        width: parent.width
      }

      Text {
        textFormat: Text.PlainText
        text: root.finale ? root.finale.subtitle : ""
        color: root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        lineHeight: 1.35
        horizontalAlignment: root.hasCards ? Text.AlignLeft : Text.AlignHCenter
        wrapMode: Text.WordWrap
        width: parent.width
      }
    }

    // Staged changes summary card (distinct menu-entry icon per step; click any
    // row to jump straight back and edit that choice).
    BorderSurface {
      visible: !!root.plan && !!root.plan.changes && root.plan.changes.length > 0
      width: parent.width
      implicitHeight: changesCol.implicitHeight + Style.space(12)
      radius: Style.cornerRadius
      color: Style.normalFillFor(root.foreground, root.accent)
      borderSpec: Border.flat(Util.alpha(root.foreground, 0.2), Style.spacing.hairline)

      Column {
        id: changesCol
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: Style.space(6)
        anchors.rightMargin: Style.space(6)

        Repeater {
          model: root.plan ? root.plan.changes : []

          Item {
            id: changeRow
            required property int index
            required property var modelData
            readonly property bool hovered: root.pointerAwake && rowMouse.containsMouse

            width: parent.width
            height: Style.space(36)

            Rectangle {
              visible: index > 0
              anchors.top: parent.top
              anchors.left: parent.left
              anchors.right: parent.right
              anchors.leftMargin: Style.space(10)
              anchors.rightMargin: Style.space(10)
              height: Style.spacing.hairline
              color: Util.alpha(root.foreground, 0.1)
            }

            Rectangle {
              anchors.fill: parent
              anchors.topMargin: Style.space(2)
              anchors.bottomMargin: Style.space(2)
              radius: Style.cornerRadius > 0 ? Math.max(0, Style.cornerRadius - 1) : 0
              color: changeRow.hovered ? Style.hoverFillFor(root.foreground, root.accent) : "transparent"
              Behavior on color { ColorAnimation { duration: Style.duration(110) } }
            }

            Text {
              id: sumIcon
              textFormat: Text.PlainText
              text: modelData.icon
              color: root.accent
              font.family: modelData.iconFont !== "" ? modelData.iconFont : root.fontFamily
              font.pixelSize: Style.font.icon
              horizontalAlignment: Text.AlignHCenter
              width: Style.space(20)
              anchors.left: parent.left
              anchors.leftMargin: Style.space(10)
              anchors.verticalCenter: parent.verticalCenter
            }

            Text {
              textFormat: Text.PlainText
              text: modelData.title
              color: changeRow.hovered ? root.foreground : root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
              elide: Text.ElideRight
              anchors.left: sumIcon.right
              anchors.leftMargin: Style.space(10)
              anchors.right: sumValue.left
              anchors.rightMargin: Style.space(16)
              anchors.verticalCenter: parent.verticalCenter
              Behavior on color { ColorAnimation { duration: Style.duration(110) } }
            }

            Text {
              id: sumValue
              textFormat: Text.PlainText
              text: modelData.label
              color: root.foreground
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
              font.bold: true
              horizontalAlignment: Text.AlignRight
              elide: Text.ElideRight
              width: Math.min(implicitWidth, parent.width * 0.55)
              anchors.right: rowChevron.visible ? rowChevron.left : parent.right
              anchors.rightMargin: rowChevron.visible ? Style.space(8) : Style.space(10)
              anchors.verticalCenter: parent.verticalCenter
            }

            Text {
              id: rowChevron
              visible: changeRow.hovered
              textFormat: Text.PlainText
              text: "\u{f054}"
              color: Util.alpha(root.foreground, 0.55)
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
              anchors.right: parent.right
              anchors.rightMargin: Style.space(10)
              anchors.verticalCenter: parent.verticalCenter
            }

            Accessible.role: Accessible.Button
            Accessible.name: modelData.title + ": " + modelData.label
            Accessible.onPressAction: root.editStep(modelData.page)

            MouseArea {
              id: rowMouse
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: root.editStep(modelData.page)
            }
          }
        }
      }
    }

    // Agents handoff card (when Agents panel is available and no default agent
    // is configured yet). Clicking it runs the primary Agents action.
    BorderSurface {
      id: agentCard
      visible: root.agentsAvailable
      readonly property bool hovered: root.pointerAwake && agentCardMouse.containsMouse
      width: parent.width
      implicitHeight: Math.max(Style.space(76), agentRow.implicitHeight + Style.space(24))
      radius: Style.cornerRadius
      color: Util.alpha(root.accent, hovered ? 0.13 : 0.08)
      borderSpec: Border.flat(Util.alpha(root.accent, hovered ? 0.68 : 0.42), Style.spacing.hairline)

      Behavior on color { ColorAnimation { duration: Style.duration(120) } }

      MouseArea {
        id: agentCardMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.confirmPrimary()
      }

      Item {
        id: agentRow
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Style.space(16)
        anchors.rightMargin: Style.space(16)
        anchors.verticalCenter: parent.verticalCenter
        implicitHeight: Math.max(agentTile.height, agentCopy.implicitHeight)
        height: implicitHeight

        Rectangle {
          id: agentTile
          width: Style.space(42)
          height: width
          radius: Style.cornerRadius
          color: Util.alpha(root.accent, 0.16)
          border.width: Style.spacing.hairline
          border.color: Util.alpha(root.accent, 0.48)
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter

          Text {
            textFormat: Text.PlainText
            text: "\u{f06a9}"
            color: root.accent
            font.family: root.fontFamily
            font.pixelSize: Style.font.iconLarge
            anchors.centerIn: parent
          }
        }

        Column {
          id: agentCopy
          anchors.left: agentTile.right
          anchors.leftMargin: Style.space(14)
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(3)

          Text {
            textFormat: Text.PlainText
            text: Commons.I18n.t("welcome.agentCardTitle")
            color: root.foreground
            font.family: root.fontFamily
            font.pixelSize: Style.font.subtitle
            font.bold: true
            width: parent.width
            elide: Text.ElideRight
          }

          Text {
            textFormat: Text.PlainText
            text: Commons.I18n.t("welcome.agentCardDetail")
            color: Util.alpha(root.foreground, 0.72)
            font.family: root.fontFamily
            font.pixelSize: Style.font.bodySmall
            lineHeight: 1.3
            wrapMode: Text.WordWrap
            width: parent.width
          }
        }
      }
    }
  }
}
