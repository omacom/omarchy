// Dismisses a batch of notifications, and says how many. It sits between the
// deck and the screen edge it hangs from: a long deck runs off the other one.

import QtQuick
import qs.Commons
import qs.Ui
import qs.Commons as Commons

Item {
  id: button

  property string label: ""             // translated, with %1 for the count
  property int count: 0
  property bool shown: false
  // What the deck moves over by to make room, the gap included.
  property real gap: 0
  readonly property real room: shown ? height + gap : 0
  // A hidden button can keep containsMouse until the pointer moves.
  readonly property bool hovered: shown && area.containsMouse

  signal clicked()

  // Held while it fades out, so it does not count down to zero on the way.
  property int drawnCount: 0
  onCountChanged: if (count > 0) drawnCount = count
  Component.onCompleted: drawnCount = count

  width: implicitWidth
  height: implicitHeight
  implicitWidth: Math.ceil(labelText.implicitWidth) + Style.space(12) * 2 + plate.borderLeft + plate.borderRight
  implicitHeight: Math.ceil(labelText.implicitHeight) + Style.space(6) * 2 + plate.borderTop + plate.borderBottom

  enabled: shown
  opacity: shown ? 1 : 0
  Behavior on opacity {
    NumberAnimation { duration: Style.duration(button.shown ? 180 : 120); easing.type: Easing.OutCubic }
  }

  BorderSurface {
    id: plate
    shadowSection: "notifications"
    anchors.fill: parent
    radius: Style.cornerRadius
    color: Commons.Color.notifications.background
    texture: Border.texture("notifications")
    borderSpec: Border.surfaceSpec("notifications", "border", Commons.Color.notifications.border,
                                   Math.max(1, Style.space(2)))
  }

  Rectangle {
    anchors.fill: plate
    anchors { leftMargin: plate.borderLeft; rightMargin: plate.borderRight
              topMargin: plate.borderTop; bottomMargin: plate.borderBottom }
    color: button.hovered ? Style.hoverFillFor(Commons.Color.notifications.text, Commons.Color.accent) : "transparent"
    Behavior on color { ColorAnimation { duration: Style.duration(120); easing.type: Easing.InOutQuad } }
  }

  Text {
    id: labelText
    anchors.centerIn: parent
    text: button.label.arg(Commons.I18n.formatNumber(button.drawnCount))
    textFormat: Text.PlainText
    color: button.hovered ? Commons.Color.notifications.text : Qt.darker(Commons.Color.notifications.text, 1.15)
    font.family: Style.font.family
    font.pixelSize: Style.font.body
  }

  MouseArea {
    id: area
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: button.clicked()
  }
}
