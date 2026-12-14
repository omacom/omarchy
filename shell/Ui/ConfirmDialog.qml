import QtQuick
import QtQuick.Controls as Controls
import qs.Commons
import qs.Commons as Commons

Item {
  id: root

  property bool opened: false
  property string message: ""
  property string cancelText: Commons.I18n.t("common.cancel")
  property string confirmText: Commons.I18n.t("common.confirm")
  property int selectedIndex: 1
  property bool scrollable: false
  property bool selectOnHover: true
  property color background: Commons.Color.background
  property color foreground: Commons.Color.foreground
  property color scrim: Util.alpha(Commons.Color.background, 0.7)
  property color selectedBackground: Util.alpha(Commons.Color.foreground, 0.08)
  property color selectedText: Commons.Color.accent
  property string fontFamily: Style.font.family
  property int cornerRadius: Style.cornerRadius

  signal canceled()
  signal confirmed()

  function handleKey(event) {
    if (!root.opened) return false

    if (root.scrollable && (event.key === Qt.Key_PageUp || event.key === Qt.Key_PageDown)) {
      var offset = event.key === Qt.Key_PageUp ? -messageView.height : messageView.height
      messageView.contentY = Math.max(0, Math.min(messageView.contentY + offset, messageView.contentHeight - messageView.height))
      return true
    }
    if (event.key === Qt.Key_Escape) {
      root.canceled()
      return true
    } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Right || event.text === "h" || event.text === "l" || event.key === Qt.Key_Tab || event.key === Qt.Key_Backtab) {
      root.selectedIndex = root.selectedIndex === 0 ? 1 : 0
      return true
    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
      if (root.selectedIndex === 0) root.canceled()
      else root.confirmed()
      return true
    }

    return false
  }

  visible: opened

  Rectangle {
    anchors.fill: parent
    color: root.scrim

    MouseArea { anchors.fill: parent; onClicked: root.canceled() }

    BorderSurface {
      id: card
      width: Math.min(parent.width - Style.space(32), Style.space(root.scrollable ? 660 : 370))
      // Grows with the wrapped message so narrow hosts (like the menu card)
      // don't squeeze the text into the buttons.
      readonly property real chromeHeight: card.contentTopInset + card.contentBottomInset + Style.space(54)
      height: root.scrollable
        ? Math.min(parent.height - Style.space(32), chromeHeight + messageText.implicitHeight)
        : chromeHeight + messageText.implicitHeight
      anchors.centerIn: parent
      color: root.background
      borderSpec: Border.flat(root.selectedText, Style.normalBorderWidth)
      padding: Style.space(18)
      radius: root.cornerRadius

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset

        Flickable {
          id: messageView
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.top: parent.top
          anchors.bottom: buttons.top
          anchors.bottomMargin: Style.space(20)
          clip: root.scrollable
          interactive: root.scrollable && contentHeight > height
          boundsBehavior: Flickable.StopAtBounds
          contentHeight: messageText.implicitHeight
          onVisibleChanged: if (visible) contentY = 0

          Text {
            id: messageText
            width: messageView.width
            textFormat: Text.PlainText
            text: root.message
            color: root.foreground
            font.family: root.fontFamily
            font.pixelSize: Style.font.title
            wrapMode: root.scrollable ? Text.Wrap : Text.WordWrap
          }
          WheelScroll { enabled: messageView.interactive; flickable: messageView }
          Controls.ScrollBar.vertical: Controls.ScrollBar {
            policy: messageView.interactive ? Controls.ScrollBar.AlwaysOn : Controls.ScrollBar.AlwaysOff
          }
        }

        Row {
          id: buttons
          anchors.right: parent.right
          anchors.bottom: parent.bottom
          spacing: Style.space(10)

          Repeater {
            model: [root.cancelText, root.confirmText]

            BorderSurface {
              required property int index
              required property string modelData

              readonly property bool selected: root.selectedIndex === index
              readonly property bool destructive: index === 1

              width: Style.space(88)
              height: Style.space(34)
              color: selected
                ? (destructive ? Util.alpha(Commons.Color.urgent, 0.22) : root.selectedBackground)
                : "transparent"
              borderSpec: Border.flat(destructive
                ? (selected ? Commons.Color.urgent : Util.alpha(Commons.Color.urgent, 0.56))
                : (selected ? root.selectedText : Util.alpha(root.foreground, 0.38)), Style.normalBorderWidth)
              radius: 0

              Text {
                textFormat: Text.PlainText
                anchors.centerIn: parent
                text: modelData
                color: destructive ? (selected ? Commons.Color.urgent : root.foreground) : (selected ? root.selectedText : root.foreground)
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
              }

              MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: if (root.selectOnHover) root.selectedIndex = index
                onClicked: {
                  if (index === 0) root.canceled()
                  else root.confirmed()
                }
              }
            }
          }
        }
      }
    }
  }
}
