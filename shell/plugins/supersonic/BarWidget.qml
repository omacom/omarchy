import QtQuick
import Quickshell
import qs.Ui
import qs.Commons
import qs.Commons as Commons

BarWidget {
  id: root
  moduleName: "omarchy.supersonic"
  readonly property var music: bar?.shell?.firstPartyServiceFor(moduleName) ?? null
  property var service: null
  readonly property bool tooltipHovered: visible && opacity > 0 && mouseArea.containsMouse
  readonly property string tooltipText: tooltipHovered ? musicLabel.text + "\nLeft: play/pause · Middle: next · Scroll: previous/next" : ""
  onTooltipTextChanged: {
    if (!bar) return
    if (tooltipText) bar.showTooltip(root, tooltipText)
    else bar.hideTooltip(root)
  }

  // A service can register after the bar, or be replaced during a reload.
  onMusicChanged: {
    if (service) service.consumers--
    service = music
    if (service) service.consumers++
  }
  Component.onDestruction: if (service) service.consumers--

  readonly property color fg: bar ? bar.barForeground : Commons.Color.foreground
  readonly property string family: bar ? bar.fontFamily : Style.font.family
  readonly property real maxLabelWidth: {
    var requested = Number(setting("maxLabelWidth", 1000))
    if (!isFinite(requested)) requested = 1000
    var limit = Style.space(Math.max(120, Math.min(1600, requested)))
    var window = root.QsWindow.window
    return window ? Math.min(limit, window.width * 0.6) : limit
  }
  visible: service?.state === "ready" || service?.state === "idle"
  implicitWidth: visible ? (vertical ? barSize : row.implicitWidth + Style.space(14)) : 0
  implicitHeight: visible ? barSize : 0
  activeFocusOnTab: true
  Keys.onSpacePressed: service.action("playpause")

  TextMetrics { id: labelMetrics; font: musicLabel.font; text: musicLabel.text }

  Row {
    id: row
    anchors.centerIn: parent
    spacing: Style.space(6)
    Text {
      textFormat: Text.PlainText
      // The glyph represents the observed state; clicking still toggles it.
      text: service?.playing === true ? "󰐊" : (service?.playing === false ? "󰏤" : "󰐎")
      color: root.fg
      font.family: root.family
      font.pixelSize: Style.font.body
      anchors.verticalCenter: parent.verticalCenter
    }
    Text {
      id: musicLabel
      visible: !root.vertical
      width: visible ? Math.min(root.maxLabelWidth, Math.ceil(labelMetrics.advanceWidth)) : 0
      textFormat: Text.PlainText
      text: service ? service.metadataLabel + (service.track ? " | " + service.timingLabel : "") : ""
      color: root.fg
      font.family: root.family
      font.pixelSize: Style.font.body
      elide: Text.ElideRight
      anchors.verticalCenter: parent.verticalCenter
    }
  }
  MouseArea {
    id: mouseArea
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton | Qt.MiddleButton
    onClicked: function(mouse) {
      if (mouse.button === Qt.MiddleButton) service.action("next")
      else service.action("playpause")
    }
    onWheel: function(wheel) {
      if (wheel.angleDelta.y > 0) service.action("previous")
      else if (wheel.angleDelta.y < 0) service.action("next")
    }
  }
}
