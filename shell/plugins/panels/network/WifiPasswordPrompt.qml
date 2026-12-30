import QtQuick
import qs.Ui
import qs.Commons
import qs.Commons as Commons

// Inline passphrase (and enterprise identity) prompt shown inside a Wi-Fi
// network row when credentials are needed or a saved passphrase failed.
Item {
  id: passwordPanel
  visible: opacity > 0
  opacity: open ? 1 : 0
  Behavior on opacity {
    NumberAnimation { duration: Style.duration(passwordPanel.open ? 180 : 90); easing.type: Easing.OutCubic }
  }
  implicitHeight: (idField.visible ? idField.implicitHeight + Style.space(4) : 0) + pwField.implicitHeight + Style.spacing.rowGap
  height: implicitHeight

  required property color foreground
  required property color urgent
  required property string fontFamily
  required property bool open
  required property bool isEnterprise
  required property bool isBusy
  required property bool isFailed
  required property string failureReason
  required property bool hasNetwork
  required property string identityText
  required property string passwordText

  signal identityEdited(string text)
  signal passwordEdited(string text)
  signal submitted()
  signal cancelled()
  signal failureDismissed()

  // Show-password toggle; every prompt opens masked again. Reset on
  // close, not when the fade-out ends, or reopening mid-fade stays clear.
  property bool revealed: false
  onOpenChanged: if (!open) revealed = false

  Timer {
    id: failureTimer
    interval: 2000
    running: passwordPanel.isFailed && passwordPanel.open
    onTriggered: {
      passwordPanel.failureDismissed()
      pwField.forceActiveFocus()
    }
  }

  TextField {
    id: idField
    visible: passwordPanel.isEnterprise && !passwordPanel.isBusy && !passwordPanel.isFailed
    anchors.left: parent.left
    anchors.right: pwActions.left
    anchors.top: parent.top
    anchors.rightMargin: Style.space(6)
    placeholderText: Commons.I18n.t("network.identity")
    font.family: Style.font.family
    font.pixelSize: Style.font.body
    foreground: passwordPanel.foreground
    horizontalPadding: Style.spacing.controlGap
    verticalPadding: Style.spacing.controlPaddingY
    enabled: !passwordPanel.isBusy
    text: passwordPanel.open ? passwordPanel.identityText : ""

    onAccepted: pwField.forceActiveFocus()
    onTextChanged: if (passwordPanel.open && text !== passwordPanel.identityText) passwordPanel.identityEdited(text)
    Keys.onEscapePressed: passwordPanel.cancelled()

    onVisibleChanged: if (visible) Qt.callLater(forceActiveFocus)
    Component.onCompleted: if (visible) Qt.callLater(forceActiveFocus)
  }

  TextField {
    id: pwField
    visible: !passwordPanel.isBusy && !passwordPanel.isFailed
    anchors.left: parent.left
    anchors.right: pwActions.left
    anchors.bottom: parent.bottom
    anchors.bottomMargin: Style.spacing.rowGap / 2
    anchors.rightMargin: Style.space(6)
    password: true
    revealed: passwordPanel.revealed
    placeholderText: Commons.I18n.t("network.passphrase")
    font.family: Style.font.family
    font.pixelSize: Style.font.body
    foreground: passwordPanel.foreground
    horizontalPadding: Style.spacing.controlGap
    verticalPadding: Style.spacing.controlPaddingY
    enabled: !passwordPanel.isBusy
    text: passwordPanel.open ? passwordPanel.passwordText : ""

    onAccepted: passwordPanel.submitted()
    onTextChanged: if (passwordPanel.open && text !== passwordPanel.passwordText) passwordPanel.passwordEdited(text)
    Keys.onEscapePressed: passwordPanel.cancelled()

    onVisibleChanged: if (visible && !passwordPanel.isEnterprise) Qt.callLater(forceActiveFocus)
    Component.onCompleted: if (visible && !passwordPanel.isEnterprise) Qt.callLater(forceActiveFocus)
  }

  BorderSurface {
    id: statusMsgWrapper
    visible: passwordPanel.isBusy || passwordPanel.isFailed
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    height: Style.spacing.controlHeight
    color: Style.normalFillFor(passwordPanel.foreground)
    borderSpec: Border.controlSpec("normal", passwordPanel.foreground, Commons.Color.accent)
    radius: Style.cornerRadius

    Text {
      textFormat: Text.PlainText
      anchors.fill: parent
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
      text: passwordPanel.isFailed ? passwordPanel.failureReason : Commons.I18n.t("network.connecting")
      wrapMode: Text.WordWrap
      leftPadding: Style.space(4)
      rightPadding: Style.space(4)
      color: passwordPanel.isFailed ? passwordPanel.urgent : passwordPanel.foreground
      font.family: passwordPanel.fontFamily
      font.pixelSize: Style.font.bodySmall
    }
  }

  // Not focus targets, so typing carries on in pwField after a click.
  Row {
    id: pwActions
    visible: !passwordPanel.isBusy && !passwordPanel.isFailed
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    spacing: Style.space(2)

    PanelActionButton {
      iconText: passwordPanel.revealed ? "󰈉" : "󰈈"
      tooltipText: passwordPanel.revealed ? Commons.I18n.t("network.hidePassword") : Commons.I18n.t("network.showPassword")
      foreground: passwordPanel.foreground
      fontFamily: passwordPanel.fontFamily
      onClicked: passwordPanel.revealed = !passwordPanel.revealed
    }

    PanelActionButton {
      enabled: passwordPanel.hasNetwork && pwField.text.length > 0 && (!passwordPanel.isEnterprise || idField.text.length > 0)
      iconText: "󰄬"
      tooltipText: Commons.I18n.t("network.connect")
      foreground: passwordPanel.foreground
      fontFamily: passwordPanel.fontFamily
      onClicked: passwordPanel.submitted()
    }

    PanelActionButton {
      iconText: "✕"
      fontSize: Style.font.bodySmall
      tooltipText: Commons.I18n.t("common.cancel")
      foreground: passwordPanel.foreground
      fontFamily: passwordPanel.fontFamily
      onClicked: passwordPanel.cancelled()
    }
  }
}
