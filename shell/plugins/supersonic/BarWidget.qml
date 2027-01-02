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
  property var unsubscribe: null
  readonly property bool tooltipHovered: visible && opacity > 0 && mouseArea.containsMouse
  readonly property string tooltipText: tooltipHovered ? musicLabel.text + "\n" + I18n.t("media.supersonicControls") : ""
  onTooltipTextChanged: {
    if (!bar) return
    if (tooltipText) bar.showTooltip(root, tooltipText)
    else bar.hideTooltip(root)
  }

  // A service can register after the bar, or be replaced during a reload.
  onMusicChanged: {
    if (service && unsubscribe) unsubscribe()
    service = music?.barApi ?? music
    unsubscribe = service ? service.subscribe() : null
  }
  Component.onDestruction: if (service && unsubscribe) unsubscribe()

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

  TextMetrics { id: labelMetrics; font: musicLabel.font; text: musicLabel.text }

  Row {
    id: row
    anchors.centerIn: parent
    spacing: Style.space(6)
    Text {
      textFormat: Text.PlainText
      // The glyph represents the observed state; clicking still toggles it.
      text: root.service?.playing === true ? "󰐊" : (root.service?.playing === false ? "󰏤" : "󰐎")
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
      text: root.service ? root.service.metadataLabel + (root.service.track ? " | " + root.service.timingLabel : "") : ""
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
      if (mouse.button === Qt.MiddleButton) root.service?.action("next")
      else root.service?.action("playpause")
    }
    onWheel: function(wheel) {
      if (wheel.angleDelta.y > 0) root.service?.action("previous")
      else if (wheel.angleDelta.y < 0) root.service?.action("next")
    }
  }
}
