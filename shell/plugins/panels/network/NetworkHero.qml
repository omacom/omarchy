import QtQuick
import QtQuick.Layouts
import qs.Ui
import qs.Commons
import qs.Commons as Commons

// Hero header (status icon, SSID/Ethernet title, animated subtitle, QR / speed
// test / Wi-Fi power actions) and the captive portal sign-in action button.
Column {
  id: hero
  spacing: Style.space(12)

  required property color foreground
  required property color urgent
  required property string fontFamily
  required property string icon
  required property bool restricted
  required property bool networkManagerAvailable
  required property bool canShareWifi
  required property bool canRunSpeedTest
  required property bool canToggleWifi
  required property bool switchingNetwork
  required property bool switchHeldQr
  required property bool switchHeldSpeed
  required property bool wifiEnabled
  required property string toggleHint
  required property bool qrHeaderHasCursor
  required property bool speedHeaderHasCursor
  required property bool toggleHeaderHasCursor
  required property int qrHeaderIndex
  required property int speedHeaderIndex
  required property int toggleHeaderIndex
  required property string titleText
  required property string detailText
  required property string metaText
  required property string noAdapterHintText
  required property bool hasCaptivePortal
  required property bool portalHasCursor

  property alias heroMeta: heroMeta
  property alias heroNoAdapterHint: heroNoAdapterHint
  property alias heroSsid: heroSsid
  property alias portalAction: portalAction

  signal headerHovered(int index)
  signal qrClicked()
  signal speedTestClicked()
  signal toggleWifiClicked()
  signal portalHovered()
  signal portalClicked()

  // ---------- Hero: network icon · SSID + state · actions ----------
  Item {
    width: parent.width
    implicitHeight: Math.max(heroIcon.implicitHeight, heroLabels.implicitHeight, heroActions.implicitHeight)

    // Status only — the switch owns toggling, mouse and keyboard alike.
    Text {
      id: heroIcon
      textFormat: Text.PlainText
      text: hero.icon
      color: hero.restricted ? hero.urgent : hero.foreground
      font.family: hero.fontFamily
      font.pixelSize: Style.font.display
      opacity: hero.networkManagerAvailable ? 1.0 : 0.5
      anchors.left: parent.left
      anchors.verticalCenter: parent.verticalCenter
    }

    // Sharing belongs to the connected-network hero rather than the scan
    // result row. The radio switch remains beside it as the other hero action.
    RowLayout {
      id: heroActions
      spacing: Style.space(8)
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter

      PanelActionButton {
        id: qrAction
        visible: hero.canShareWifi || (hero.switchingNetwork && hero.switchHeldQr)
        enabled: hero.canShareWifi
        iconText: "󰐲"
        tooltipText: Commons.I18n.t("network.showQrCode")
        foreground: hero.foreground
        fontFamily: hero.fontFamily
        fontSize: Style.font.subtitle * 1.5
        hasCursor: hero.qrHeaderHasCursor
        Layout.alignment: Qt.AlignVCenter
        onHovered: function(on) { if (on) hero.headerHovered(hero.qrHeaderIndex) }
        onClicked: hero.qrClicked()
      }

      PanelActionButton {
        id: speedAction
        visible: hero.canRunSpeedTest || (hero.switchingNetwork && hero.switchHeldSpeed)
        enabled: hero.canRunSpeedTest
        iconText: "󰓅"
        tooltipText: Commons.I18n.t("network.runSpeedTest")
        foreground: hero.foreground
        fontFamily: hero.fontFamily
        fontSize: Style.font.subtitle * 1.5
        hasCursor: hero.speedHeaderHasCursor
        Layout.alignment: Qt.AlignVCenter
        onHovered: function(on) { if (on) hero.headerHovered(hero.speedHeaderIndex) }
        onClicked: hero.speedTestClicked()
      }

      ToggleSwitch {
        id: powerSwitch
        visible: hero.canToggleWifi
        checked: hero.wifiEnabled
        hasCursor: hero.toggleHeaderHasCursor
        foreground: hero.foreground
        Layout.alignment: Qt.AlignVCenter
        onHovered: function(on) { if (on) hero.headerHovered(hero.toggleHeaderIndex) }
        onToggled: hero.toggleWifiClicked()

        PanelToolTip {
          visible: powerSwitch.containsMouse
          text: hero.toggleHint
          fontFamily: hero.fontFamily
        }
      }
    }

    Column {
      id: heroLabels
      anchors.left: heroIcon.right
      anchors.leftMargin: Style.heroTitleInset(heroIcon.width)
      anchors.right: parent.right
      anchors.rightMargin: heroActions.width > 0 ? heroActions.width + Style.space(12) : 0
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(2)

      // Link detail rides inline after the name — "Ethernet (2.5gbit)" —
      // rather than in a pill, which crowded the on/off switch.
      Text {
        id: heroSsid
        textFormat: Text.PlainText
        width: parent.width
        text: hero.detailText !== "" ? hero.titleText + " (" + hero.detailText + ")" : hero.titleText
        color: hero.foreground
        font.family: hero.fontFamily
        font.pixelSize: Style.font.title
        font.bold: true
        elide: Text.ElideRight
      }

      Text {
        id: heroMeta
        textFormat: Text.PlainText
        width: parent.width
        text: hero.metaText
        visible: text !== ""
        color: hero.restricted ? hero.urgent : Qt.darker(hero.foreground, 1.4)
        font.family: hero.fontFamily
        font.pixelSize: Style.font.caption
        font.bold: true
        font.letterSpacing: 1.2
        elide: Text.ElideRight
      }

      // With the adapter gone the panel has no Wi-Fi list and no
      // rescan to offer; point at the diagnostic that names the card.
      Text {
        id: heroNoAdapterHint
        textFormat: Text.PlainText
        width: parent.width
        text: hero.noAdapterHintText
        visible: text !== ""
        color: Qt.darker(hero.foreground, 1.4)
        font.family: hero.fontFamily
        font.pixelSize: Style.font.caption
        elide: Text.ElideRight
      }
    }
  }

  Button {
    id: portalAction
    visible: hero.hasCaptivePortal
    width: parent.width
    text: Commons.I18n.t("network.openCaptivePortal")
    iconText: "󰏌"
    foreground: hero.urgent
    accent: hero.urgent
    fontFamily: hero.fontFamily
    verticalPadding: Style.space(10)
    bordered: true
    active: true
    hasCursor: hero.portalHasCursor
    onHovered: function(on) { if (on) hero.portalHovered() }
    onClicked: hero.portalClicked()
  }
}
