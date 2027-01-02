import QtQuick

Rectangle {
  id: strip

  property var bar: null
  property var settings: ({})
  readonly property bool acceptsBarAvailableWidth: true
  property real barAvailableWidth: -1

  implicitWidth: barAvailableWidth < 0 ? 20 : Math.min(settings.limit || Infinity, barAvailableWidth)
  implicitHeight: 20
  color: "steelblue"
  clip: true

  Text {
    anchors.centerIn: parent
    color: "white"
    text: strip.barAvailableWidth < 0 ? "?" : strip.barAvailableWidth + " px"
  }
}
