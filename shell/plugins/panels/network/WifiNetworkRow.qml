import QtQuick
import Quickshell.Networking
import qs.Ui
import qs.Commons
import qs.Commons as Commons
import "Model.js" as Model

// A single Wi-Fi network entry. Collapses to a one-line pill normally;
// expands inline to a passphrase prompt when the user picks a network that
// requires credentials we do not have. Clicking a connected row disconnects.
CursorSurface {
  id: row
  required property var net
  required property int index
  required property var liveNetwork
  required property color urgent
  required property string fontFamily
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
  required property int selectedIndex
  required property bool wifiActionFocused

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

  readonly property bool isConnected: !!(net && net.connected)
  readonly property bool isKnown: !!(net && net.known)
  readonly property bool requiresCredentials: net
    ? Model.requiresCredentials(net.security, WifiSecurityType.Open, WifiSecurityType.Owe)
    : false
  readonly property bool isEnterprise: net
    ? (net.security === WifiSecurityType.Wpa2Eap || net.security === WifiSecurityType.WpaEap)
    : false
  readonly property bool canForget: Model.canForgetNetwork(net)
  readonly property bool isSelected: focusSection === "wifi" && selectedIndex === index
  readonly property bool forgetFocused: isSelected && wifiActionFocused && canForget
  readonly property bool forgetVisible: canForget && (!requiresCredentials || forgetFocused || rightMouse.containsMouse)

  hasCursor: cursorActive && isSelected && !wifiActionFocused
  current: isConnected
  // Gate on the matching *Kind/*Reason being non-empty so a hidden-SSID
  // row (ssid == "") doesn't match the "" defaults of actionSsid etc.
  readonly property bool isBusy: actionKind !== "" && actionSsid === (net ? net.ssid : "")
  readonly property bool isFailed: failureReason !== "" && failureSsid === (net ? net.ssid : "")
  readonly property bool isPasswordOpen: passwordSsid !== "" && passwordSsid === (net ? net.ssid : "")

  Connections {
    target: row.liveNetwork
    ignoreUnknownSignals: true
    function onConnectionFailed(reason) {
      if (row.net) row.networkConnectionFailed(row.net.ssid || "", reason, row.requiresCredentials)
    }
  }

  readonly property string statusText: {
    if (!net) return ""
    if (isPasswordOpen) return ""
    if (isBusy && actionKind === "connect") return Commons.I18n.t("network.connecting")
    if (isBusy && actionKind === "disconnect") return Commons.I18n.t("network.disconnecting")
    if (isBusy && actionKind === "forget") return Commons.I18n.t("network.forgetting")
    if (isFailed) return failureReason || Commons.I18n.t("network.failed")
    if (isConnected && kind === "wifi" && hasCaptivePortal) return Commons.I18n.t("network.signInRequired")
    if (isConnected) return Commons.I18n.t("network.connected")
    return ""
  }

  readonly property color statusColor: {
    if (isFailed) return urgent
    if (isBusy) return foreground
    if (isConnected && kind === "wifi" && hasCaptivePortal) return urgent
    if (isConnected) return foreground
    return Qt.darker(foreground, 1.5)
  }

  implicitHeight: rowBody.implicitHeight + (isPasswordOpen ? passwordPanel.implicitHeight + Style.spacing.md : 0)
  // The prompt slides open and shut instead of jumping, cropped meanwhile.
  // Both ways take the same time: moving the prompt to another row shrinks
  // one while the other grows, so the list's total height holds still.
  clip: true
  Behavior on implicitHeight {
    NumberAnimation { duration: Style.duration(180); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
  }

  MouseArea {
    id: rowMouse
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: parent.top
    height: rowBody.implicitHeight
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton
    cursorShape: row.isPasswordOpen ? Qt.ArrowCursor : Qt.PointingHandCursor
    enabled: !row.busy

    // Move the cursor here when the mouse enters; mouse leaving doesn't
    // clear it (so the cursor stays where the mouse last was and
    // subsequent j/k pick up from this row).
    onContainsMouseChanged: if (containsMouse) row.rowHovered(row.index)

    onClicked: {
      if (!row.net) return
      row.rowClicked(row.index, row.net)
    }
  }

  Item {
    id: rowBody
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: parent.top
    anchors.leftMargin: Style.space(10)
    anchors.rightMargin: Style.space(10)
    implicitHeight: Math.max(networkIcon.implicitHeight, networkInfo.implicitHeight, rightAction.implicitHeight) + Style.spacing.rowPaddingX

    Text {
      id: networkIcon
      textFormat: Text.PlainText
      text: row.net ? Model.connectionIcon("wifi", row.net.signal,
        row.isConnected && row.kind === "wifi" ? row.connectivity : "") : ""
      color: row.statusColor
      font.family: row.fontFamily
      font.pixelSize: Style.font.title
      anchors.left: parent.left
      anchors.verticalCenter: parent.verticalCenter
    }

    // The right edge shows a lock for networks that require credentials and
    // reveals Forget on hover. Known passwordless networks show Forget
    // directly rather than reserving an invisible or misleading target.
    Item {
      id: rightAction
      visible: row.requiresCredentials || row.canForget
      width: Style.space(22)
      implicitHeight: lockIndicator.implicitHeight
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter

      Text {
        id: lockIndicator
        textFormat: Text.PlainText
        visible: row.requiresCredentials || row.forgetVisible
        width: parent.width
        anchors.verticalCenter: parent.verticalCenter
        horizontalAlignment: Text.AlignHCenter
        text: row.forgetVisible ? "󰅙" : "󰌾"
        color: row.forgetVisible ? row.urgent : Qt.darker(row.foreground, 1.4)
        font.family: row.fontFamily
        font.pixelSize: Style.font.subtitle
      }

      BorderSurface {
        anchors.fill: parent
        visible: row.forgetFocused
        color: Style.hoverFillFor(row.urgent, row.urgent)
        borderSpec: Border.controlSpec("hover-cursor", row.urgent, row.urgent)
        radius: Style.cornerRadius
        z: -1
      }

      MouseArea {
        id: rightMouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton
        enabled: row.canForget && !row.busy
        cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
        onContainsMouseChanged: if (containsMouse) row.forgetHovered(row.index)
        onClicked: if (row.net) row.forgetClicked(row.net)
      }

      PanelToolTip {
        visible: rightMouse.containsMouse || row.forgetFocused
        text: Commons.I18n.t("network.forgetNetwork")
        fontFamily: row.fontFamily
      }
    }

    Column {
      id: networkInfo
      spacing: Style.space(1)
      anchors.left: networkIcon.right
      anchors.leftMargin: Style.space(10)
      anchors.right: rightAction.visible ? rightAction.left : parent.right
      anchors.rightMargin: rightAction.visible ? Style.space(8) : 0
      anchors.verticalCenter: parent.verticalCenter

      Text {
        textFormat: Text.PlainText
        text: row.net ? (row.net.ssid || Commons.I18n.t("network.hidden")) : ""
        color: row.foreground
        font.family: row.fontFamily
        font.pixelSize: Style.font.body
        elide: Text.ElideRight
        width: parent.width
      }
      Text {
        textFormat: Text.PlainText
        // Signal strength is conveyed by the wifi-bars icon and the
        // right-edge glyph/buttons carry protection or forget affordances,
        // so the second line only carries action status (Connecting…,
        // Connected, Failed, etc.). Collapses to zero height when empty
        // so rows without status keep a tight one-line look.
        text: row.statusText
        visible: row.statusText !== ""
        height: visible ? implicitHeight : 0
        color: row.statusColor
        font.family: row.fontFamily
        font.pixelSize: Style.font.caption
        elide: Text.ElideRight
        width: parent.width
      }
    }
  }

  WifiPasswordPrompt {
    id: passwordPanel
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: rowMouse.bottom
    anchors.leftMargin: Style.space(10)
    anchors.rightMargin: Style.space(10)
    anchors.topMargin: Style.space(4)
    foreground: row.foreground
    urgent: row.urgent
    fontFamily: row.fontFamily
    open: row.isPasswordOpen
    isEnterprise: row.isEnterprise
    isBusy: row.isBusy
    isFailed: row.isFailed
    failureReason: row.failureReason
    hasNetwork: !!row.net
    identityText: row.identityText
    passwordText: row.passwordText

    onIdentityEdited: function(text) { row.identityEdited(text) }
    onPasswordEdited: function(text) { row.passwordEdited(text) }
    onSubmitted: if (row.net) row.credentialsSubmitted(row.net.ssid, row.isEnterprise)
    onCancelled: row.passwordCancelled()
    onFailureDismissed: row.failureDismissed()
  }
}
