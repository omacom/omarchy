import QtQuick
import Quickshell.Networking
import Quickshell.Services.UPower
import qs.Commons as Commons
import "../panels/network/Model.js" as NetworkModel
import "../panels/power/Model.js" as PowerModel

// What the lock screen's status shows: whether the machine is online and how
// much battery is left. The lock service keeps one for every output, and only
// while shell.json's lock.status is on.
//
// The network is its icon alone. Its name would tell anyone looking at a locked
// screen where the machine is.
Item {
  id: root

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
  // A connected network can have no strength of its own to report, and the
  // network panel reads it from nmcli then. Being connected is all that is
  // known here, so it shows as connected rather than as a weak signal.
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
  // Every fresh link reads Limited until its first probe answers. This lives as
  // long as the setting is on, not as long as a lock, so a network that was
  // already limited when the screen locked shows as limited at once.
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

  Timer {
    interval: 3000
    running: root.nativeLimited
    onTriggered: root.limitedSettled = true
  }
}
