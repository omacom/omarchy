import QtQuick
import QtQuick.Controls
import qs.Ui
import qs.Commons
import qs.Commons as Commons
import "Model.js" as Model

// Scrollable Wi-Fi network list with section headers ("KNOWN NETWORKS" /
// "OTHER NETWORKS") and inline per-row credential prompts.
Column {
  id: section
  spacing: Style.space(12)

  required property color foreground
  required property color urgent
  required property string fontFamily
  required property color hoverFill
  required property color selectedFill
  required property bool wifiStationAvailable
  required property bool scanning
  required property var wifiNetworks
  required property var wifiNetworkObjects
  required property int selectedIndex
  required property string kind
  required property string connectivity
  required property bool hasCaptivePortal
  required property bool busy
  required property string actionKind
  required property string actionSsid
  required property string failureReason
  required property string failureSsid
  required property string passwordSsid
  required property string passwordText
  required property string identityText
  required property bool cursorActive
  required property string focusSection
  required property bool wifiActionFocused

  property alias networkList: networkList

  signal rowHovered(int rowIndex)
  signal rowClicked(int rowIndex, var network)
  signal forgetHovered(int rowIndex)
  signal forgetClicked(var network)
  signal networkConnectionFailed(string ssid, int reason, bool needsCredentials)
  signal identityEdited(string text)
  signal passwordEdited(string text)
  signal credentialsSubmitted(string ssid, bool enterprise)
  signal passwordCancelled()
  signal failureDismissed()

  function networkForSsid(ssid) {
    var networks = wifiNetworkObjects || []
    for (var i = 0; i < networks.length; i++) {
      if (networks[i] && networks[i].name === ssid) return networks[i]
    }
    return null
  }

  PanelSeparator {
    foreground: section.foreground
  }

  PanelSectionHeader {
    visible: section.scanning
    text: Commons.I18n.t("network.scanningWifi")
    foreground: section.foreground
    fontFamily: section.fontFamily
  }

  // Scrollable network list — cap the height so a busy neighbourhood
  // doesn't push the popup off-screen. ListView (vs Repeater+Column)
  // gives us positionViewAtIndex for free, which is what keeps the
  // keyboard-selected row scrolled into view as j/k walk past the
  // visible window.
  ListView {
    id: networkList
    width: parent.width
    height: Math.min(contentHeight, Style.space(252))
    spacing: Style.space(4)
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    interactive: contentHeight > height

    ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

    model: section.wifiStationAvailable ? section.wifiNetworks : []
    currentIndex: section.selectedIndex
    onCurrentIndexChanged: if (currentIndex >= 0) positionViewAtIndex(currentIndex, ListView.Contain)

    delegate: Item {
      id: delegateRoot
      required property var modelData
      required property int index
      readonly property string sectionTitle: Model.wifiSectionTitle(section.wifiNetworks, index, Commons.I18n.t)
      width: ListView.view.width
      height: delegateColumn.implicitHeight

      // Opening the passphrase prompt grows the row, which can push the
      // field below the list's clip on the bottom rows; scroll it in.
      function revealPrompt() {
        if (row.isPasswordOpen) networkList.positionViewAtIndex(index, ListView.Contain)
      }
      onHeightChanged: if (row.isPasswordOpen) Qt.callLater(revealPrompt)

      Column {
        id: delegateColumn
        width: parent.width
        spacing: Style.space(4)
        // A header that follows rows needs air above it, or it reads as
        // a caption for the row it sits under.
        topPadding: delegateRoot.index > 0 && delegateRoot.sectionTitle !== "" ? Style.space(8) : 0

        PanelSectionHeader {
          visible: delegateRoot.sectionTitle !== ""
          text: delegateRoot.sectionTitle
          foreground: section.foreground
          fontFamily: section.fontFamily
          height: visible ? implicitHeight : 0
        }

        WifiNetworkRow {
          id: row
          width: parent.width
          net: delegateRoot.modelData
          index: delegateRoot.index
          liveNetwork: delegateRoot.modelData ? section.networkForSsid(delegateRoot.modelData.ssid) : null
          foreground: section.foreground
          urgent: section.urgent
          fontFamily: section.fontFamily
          fill: section.hoverFill
          currentFill: section.selectedFill
          kind: section.kind
          connectivity: section.connectivity
          hasCaptivePortal: section.hasCaptivePortal
          busy: section.busy
          actionKind: section.actionKind
          actionSsid: section.actionSsid
          failureReason: section.failureReason
          failureSsid: section.failureSsid
          passwordSsid: section.passwordSsid
          passwordText: section.passwordText
          identityText: section.identityText
          cursorActive: section.cursorActive
          focusSection: section.focusSection
          selectedIndex: section.selectedIndex
          wifiActionFocused: section.wifiActionFocused

          onRowHovered: function(rowIndex) { section.rowHovered(rowIndex) }
          onRowClicked: function(rowIndex, network) { section.rowClicked(rowIndex, network) }
          onForgetHovered: function(rowIndex) { section.forgetHovered(rowIndex) }
          onForgetClicked: function(network) { section.forgetClicked(network) }
          onNetworkConnectionFailed: function(ssid, reason, needsCredentials) {
            section.networkConnectionFailed(ssid, reason, needsCredentials)
          }
          onIdentityEdited: function(text) { section.identityEdited(text) }
          onPasswordEdited: function(text) { section.passwordEdited(text) }
          onCredentialsSubmitted: function(ssid, enterprise) { section.credentialsSubmitted(ssid, enterprise) }
          onPasswordCancelled: section.passwordCancelled()
          onFailureDismissed: section.failureDismissed()
        }
      }
    }
  }
}
