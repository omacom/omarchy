import QtQuick
import Quickshell.Networking
import Quickshell.Services.UPower
import qs.Commons
import qs.Commons as Commons
import "../panels/clock" as Clock
import "../panels/network/Model.js" as NetworkModel
import "../panels/power/Model.js" as PowerModel

// The optional readout around the password field: the time, whether the
// machine is online, and how much battery is left. The lock view loads it only
// while the lock is showing and shell.json's lock.style asks for it, so the
// plain lock pays nothing for it.
//
// The network shows as its icon alone. Its name would tell anyone looking at
// a locked screen where the machine is.
Item {
  id: root

  // "clock": the time and date above the field, status in the corner.
  // "line": one line under the field. "corner": status in the corner alone.
  property string style: "clock"
  // Where the password field starts and ends down the lock view, which this
  // fills: the clock sits above the field and the line below it.
  property real fieldTop: 0
  property real fieldBottom: 0
  // Room under the field already taken by the lock view's own notice.
  property real belowFieldOffset: 0
  // Bumped by the lock service when the system clock jumped. The clock's timer
  // stands still through a suspend, so without this the lock would show the
  // time from before the sleep for up to a minute after the lid opens.
  property int clockResyncs: 0
  onClockResyncsChanged: clock.resync()

  readonly property var formatLocale: Qt.locale(Commons.I18n.formatLocale)
  readonly property string timeText: clock.date.toLocaleTimeString(formatLocale, Locale.ShortFormat)
  readonly property string dateText: clock.date.toLocaleDateString(formatLocale, Locale.LongFormat)

  readonly property var networkDevices: Networking.devices ? Networking.devices.values : []
  readonly property var wiredDevice: findDevice(DeviceType.Wired)
  readonly property var wifiDevice: findDevice(DeviceType.Wifi)
  readonly property var connectedWifiNetwork: {
    var networks = wifiDevice && wifiDevice.networks ? wifiDevice.networks.values : []
    for (var i = 0; i < networks.length; i++) {
      if (networks[i] && networks[i].connected) return networks[i]
    }
    return null
  }
  // Wired wins when both are up, as it does on the bar.
  readonly property string networkKind: {
    if (wiredDevice && wiredDevice.connected) return "ethernet"
    if (connectedWifiNetwork || (wifiDevice && wifiDevice.connected)) return "wifi"
    return "disconnected"
  }
  // A connected network can have no strength of its own to report (the
  // network panel reads it from nmcli then). Being connected is all that is
  // known here, so show the plain connected icon rather than a weak signal.
  readonly property int signalStrength: {
    var strength = NetworkModel.connectedSignalStrength(connectedWifiNetwork ? connectedWifiNetwork.signalStrength : 0, -1)
    return strength > 0 ? strength : 100
  }
  // NetworkManager's own probe, as the bar reads it: a sign-in page or a link
  // with no internet shows as that, not as a healthy connection.
  readonly property string connectivity: NetworkModel.connectivityState(networkKind, Networking.connectivity, {
    Portal: NetworkConnectivity.Portal, Limited: NetworkConnectivity.Limited,
    Full: NetworkConnectivity.Full, None: NetworkConnectivity.None
  }, Networking.backend === NetworkBackendType.NetworkManager
    && Networking.canCheckConnectivity && Networking.connectivityCheckEnabled, limitedSettled)
  // Every fresh link reads Limited until its first probe answers.
  readonly property bool nativeLimited: Networking.connectivity === NetworkConnectivity.Limited
  property bool limitedSettled: false
  onNativeLimitedChanged: if (!nativeLimited) limitedSettled = false
  readonly property string networkIcon: NetworkModel.connectionIcon(networkKind, signalStrength, connectivity)

  readonly property var battery: UPower.displayDevice
  readonly property bool batteryPresent: !!(battery && battery.isPresent)
  readonly property string batteryIcon: PowerModel.batteryIcon(battery, UPower.onBattery, {
    Charging: UPowerDeviceState.Charging,
    Discharging: UPowerDeviceState.Discharging,
    FullyCharged: UPowerDeviceState.FullyCharged,
    PendingCharge: UPowerDeviceState.PendingCharge
  }, false, "")
  readonly property string batteryText: batteryPresent
    ? Commons.I18n.formatNumber(Math.round(PowerModel.batteryFraction(battery) * 100)) + "%"
    : ""

  readonly property int edgeMargin: Style.space(28)
  readonly property int statusFontSize: Math.round(Style.font.heading * 1.125)

  function findDevice(type) {
    var fallback = null
    for (var i = 0; i < networkDevices.length; i++) {
      var device = networkDevices[i]
      if (!device || device.type !== type) continue
      if (device.connected) return device
      if (!fallback) fallback = device
    }
    return fallback
  }

  Clock.WallClock { id: clock }

  Timer {
    interval: 3000
    running: root.nativeLimited
    onTriggered: root.limitedSettled = true
  }

  component StatusText: Text {
    textFormat: Text.PlainText
    color: Commons.Color.lock.text
    font.family: Style.font.family
    font.pixelSize: root.statusFontSize
    verticalAlignment: Text.AlignVCenter
  }

  component StatusIcons: Row {
    spacing: Style.space(14)

    StatusText {
      objectName: "lockNetworkIcon"
      text: root.networkIcon
      font.pixelSize: Math.round(root.statusFontSize * 1.2)
      anchors.verticalCenter: parent.verticalCenter
    }

    Row {
      visible: root.batteryPresent
      spacing: Style.space(6)
      anchors.verticalCenter: parent.verticalCenter

      StatusText {
        objectName: "lockBatteryIcon"
        text: root.batteryIcon
        font.pixelSize: Math.round(root.statusFontSize * 1.2)
        anchors.verticalCenter: parent.verticalCenter
      }

      StatusText {
        text: root.batteryText
        anchors.verticalCenter: parent.verticalCenter
      }
    }
  }

  StatusIcons {
    objectName: "lockStatusCorner"
    visible: root.style !== "line"
    anchors.top: parent.top
    anchors.right: parent.right
    anchors.topMargin: root.edgeMargin
    anchors.rightMargin: root.edgeMargin
  }

  Column {
    objectName: "lockStatusClock"
    visible: root.style === "clock"
    y: root.fieldTop - height - Style.space(28)
    anchors.horizontalCenter: parent.horizontalCenter

    StatusText {
      text: root.timeText
      font.pixelSize: Style.font.displayLarge * 3
      anchors.horizontalCenter: parent.horizontalCenter
    }

    StatusText {
      text: root.dateText
      anchors.horizontalCenter: parent.horizontalCenter
    }
  }

  Row {
    objectName: "lockStatusLine"
    visible: root.style === "line"
    y: root.fieldBottom + Style.space(18) + root.belowFieldOffset
    anchors.horizontalCenter: parent.horizontalCenter
    spacing: Style.space(18)

    StatusText {
      text: root.timeText
      anchors.verticalCenter: parent.verticalCenter
    }

    StatusIcons {
      anchors.verticalCenter: parent.verticalCenter
    }
  }
}
