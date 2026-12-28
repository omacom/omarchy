import QtQuick
import QtQuick.Layouts
import qs.Ui
import qs.Commons
import qs.Commons as Commons

// Connection details grid: ping, packet loss, throughput rates, transfer totals,
// and copyable IP/Gateway addresses.
Column {
  id: stats
  spacing: Style.spacing.labelGap

  required property color foreground
  required property color urgent
  required property string fontFamily
  required property string pingText
  required property string packetLossText
  required property bool pingUrgent
  required property bool hasTransferStats
  required property string downloadRateText
  required property string uploadRateText
  required property string downloadedText
  required property string uploadedText
  required property string ipAddress
  required property string gateway

  signal copyRequested(string value)

  GridLayout {
    width: parent.width
    columns: 4
    columnSpacing: Style.space(20)
    rowSpacing: Style.spacing.labelGap

    // Always mounted: these two used to appear a beat after the panel
    // opened, once the first probe returned, shoving everything below
    // them down. They now hold their place and read "--" until there is
    // a sample, and while the internet is out of reach.
    InfoLabel { text: Commons.I18n.t("network.ping") }
    DetailValue {
      text: stats.pingText
      color: stats.pingUrgent ? stats.urgent : stats.foreground
    }
    InfoLabel { text: Commons.I18n.t("network.packetLoss") }
    DetailValue {
      text: stats.packetLossText
      color: stats.pingUrgent ? stats.urgent : stats.foreground
    }

    InfoLabel { text: Commons.I18n.t("network.receiving") }
    DetailValue { text: stats.hasTransferStats ? stats.downloadRateText : "--" }
    InfoLabel { text: Commons.I18n.t("network.sending") }
    DetailValue { text: stats.hasTransferStats ? stats.uploadRateText : "--" }

    InfoLabel { text: Commons.I18n.t("network.downloaded") }
    DetailValue { text: stats.hasTransferStats ? stats.downloadedText : "--" }
    InfoLabel { text: Commons.I18n.t("network.uploaded") }
    DetailValue { text: stats.hasTransferStats ? stats.uploadedText : "--" }

    InfoLabel { text: Commons.I18n.t("network.ipAddress") }
    DetailValue {
      text: stats.ipAddress || "--"
      copyable: !!stats.ipAddress
      tooltipText: Commons.I18n.t("network.copyIp")
    }
    InfoLabel { text: Commons.I18n.t("network.gateway") }
    DetailValue {
      text: stats.gateway || "--"
      copyable: !!stats.gateway
      tooltipText: Commons.I18n.t("network.copyGateway")
    }
  }

  component DetailValue: InfoValue {
    id: detailValue
    property bool copyable: false
    property string tooltipText: Commons.I18n.t("network.copyToClipboard")

    Layout.fillWidth: true
    horizontalAlignment: Text.AlignRight

    MouseArea {
      id: valueMouse
      anchors.fill: parent
      enabled: detailValue.copyable && detailValue.text !== ""
      hoverEnabled: enabled
      cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
      onClicked: stats.copyRequested(detailValue.text)
    }

    PanelToolTip {
      visible: valueMouse.enabled && valueMouse.containsMouse
      text: detailValue.tooltipText
      fontFamily: stats.fontFamily
    }
  }

  component InfoLabel: Text {
    textFormat: Text.PlainText
    color: stats.foreground
    opacity: 0.6
    font.family: stats.fontFamily
    font.pixelSize: Style.font.bodySmall
  }

  component InfoValue: Text {
    textFormat: Text.PlainText
    color: stats.foreground
    font.family: stats.fontFamily
    font.pixelSize: Style.font.bodySmall
  }
}
