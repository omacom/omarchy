import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

Item {
  id: root

  property var shell: null
  property var manifest: null
  property bool previewMode: false
  property bool dismissed: false
  property bool chargingStateReady: false
  property bool wasCharging: false
  property int batteryHealthPercent: -1
  property bool batteryHealthRequested: false

  readonly property int thresholdPercent: 5
  readonly property var batteryDevice: UPower.displayDevice
  readonly property real batteryPercent: Model.percentage(root.batteryDevice)
  readonly property bool batteryCritical: Model.isCritical(root.batteryDevice, UPowerDeviceState.Discharging, root.thresholdPercent)
  readonly property int displayPercent: root.previewMode && root.batteryPercent >= root.thresholdPercent
    ? root.thresholdPercent - 1
    : Math.max(0, Math.round(root.batteryPercent))
  readonly property bool charging: Model.isCharging(root.batteryDevice, UPowerDeviceState.Charging)
  readonly property bool critical: Model.shouldShow(root.batteryCritical, root.previewMode, root.dismissed)
  readonly property string healthAdviceKey: Model.healthAdviceKey(root.batteryHealthPercent)

  function readBatteryHealth() {
    if (root.batteryHealthRequested || batteryHealthProcess.running) return
    root.batteryHealthRequested = true
    batteryHealthProcess.running = true
  }

  function open(payloadJson) {
    root.previewMode = true
    return true
  }

  function close() {
    if (root.previewMode && Model.shouldLatchDismissal(root.previewMode, root.batteryCritical))
      root.dismissed = true
    root.previewMode = false
  }

  function dismiss() {
    if (Model.shouldLatchDismissal(root.previewMode, root.batteryCritical))
      root.dismissed = true
    root.previewMode = false
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.battery-alert")
  }

  onBatteryCriticalChanged: if (!root.batteryCritical) root.dismissed = false
  onCriticalChanged: if (root.critical) root.readBatteryHealth()

  onChargingChanged: {
    if (!root.chargingStateReady) return
    var started = Model.startedCharging(root.wasCharging, root.batteryDevice, UPowerDeviceState.Charging)
    root.wasCharging = root.charging
    if (started)
      Util.notify(I18n.t("batteryAlert.chargingTitle"), I18n.t("batteryAlert.chargingBody"))
  }

  Component.onCompleted: {
    root.wasCharging = root.charging
    root.chargingStateReady = true
    if (root.critical) root.readBatteryHealth()
  }

  Process {
    id: batteryHealthProcess
    command: ["omarchy-battery-status", "--shell"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.batteryHealthPercent = Model.batteryHealthPercent(text)
    }
  }

  Variants {
    model: root.critical ? Quickshell.screens : []

    PanelWindow {
      id: panel
      required property var modelData

      screen: modelData
      anchors { top: true; bottom: true; left: true; right: true }
      color: "transparent"
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
      WlrLayershell.namespace: "omarchy-battery-alert"
      mask: Region { item: card }

      Rectangle {
        anchors.fill: parent
        color: Qt.rgba(0, 0, 0, 0.82)
        focus: true

        Keys.onEscapePressed: function(event) {
          event.accepted = true
          root.dismiss()
        }
      }

      BorderSurface {
        id: card
        anchors.centerIn: parent
        width: Math.min(Style.space(420), panel.width - Style.gapsOut * 2)
        height: column.implicitHeight + Style.space(40) + card.borderTop + card.borderBottom
        color: Util.alpha(Commons.Color.background, 0.97)
        borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.urgent, Math.max(1, Style.space(2)))
        radius: Style.cornerRadius

        Column {
          id: column
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.top: parent.top
          anchors.margins: Style.space(20)
          spacing: Style.space(14)

          Text {
            textFormat: Text.PlainText
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: I18n.t("batteryAlert.title")
            color: Commons.Color.urgent
            font.family: Style.font.family
            font.pixelSize: Style.font.title
            font.bold: true
          }

          Text {
            textFormat: Text.PlainText
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: I18n.t("batteryAlert.percentage").arg(I18n.formatNumber(root.displayPercent))
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.displayLarge
            font.bold: true
          }

          Text {
            textFormat: Text.PlainText
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            text: I18n.t("batteryAlert.body")
            color: Util.alpha(Commons.Color.popups.text, 0.85)
            font.family: Style.font.family
            font.pixelSize: Style.font.body
          }

          Rectangle {
            width: parent.width
            height: Style.space(1)
            color: Util.alpha(Commons.Color.popups.text, 0.2)
          }

          Column {
            width: parent.width
            spacing: Style.space(4)

            Text {
              textFormat: Text.PlainText
              width: parent.width
              horizontalAlignment: Text.AlignHCenter
              text: I18n.t("batteryAlert.healthTitle")
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.bodySmall
              font.bold: true
            }

            Text {
              textFormat: Text.PlainText
              width: parent.width
              horizontalAlignment: Text.AlignHCenter
              text: root.batteryHealthPercent >= 0
                ? I18n.t("batteryAlert.healthValue").arg(I18n.formatNumber(root.batteryHealthPercent))
                : I18n.t("batteryAlert.healthUnavailable")
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
            }

            Text {
              visible: root.batteryHealthPercent >= 0
              textFormat: Text.PlainText
              width: parent.width
              horizontalAlignment: Text.AlignHCenter
              wrapMode: Text.WordWrap
              text: root.healthAdviceKey === "good"
                ? I18n.t("batteryAlert.healthGood")
                : I18n.t("batteryAlert.healthDegraded")
              color: Util.alpha(Commons.Color.popups.text, 0.8)
              font.family: Style.font.family
              font.pixelSize: Style.font.caption
            }
          }

          PlugScene {
            anchors.horizontalCenter: parent.horizontalCenter
            active: root.critical
            accent: Commons.Color.urgent
            ink: Commons.Color.popups.text
          }

          Text {
            textFormat: Text.PlainText
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: I18n.t("batteryAlert.hint")
            color: Util.alpha(Commons.Color.popups.text, 0.7)
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
          }

          Button {
            anchors.horizontalCenter: parent.horizontalCenter
            text: I18n.t("batteryAlert.close")
            bordered: true
            focusable: true
            foreground: Commons.Color.popups.text
            onClicked: root.dismiss()

            Keys.onEscapePressed: function(event) {
              event.accepted = true
              root.dismiss()
            }
          }

          Text {
            textFormat: Text.PlainText
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: I18n.t("batteryAlert.dismissHint")
            color: Util.alpha(Commons.Color.popups.text, 0.7)
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
          }
        }
      }
    }
  }
}
