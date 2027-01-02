pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Networking

QtObject {
  property int backend: Quickshell.env("NETWORK_TEST_BACKEND_NONE") === "1"
    ? NetworkBackendType.None
    : NetworkBackendType.NetworkManager
  property bool wifiEnabled: true
  property bool canCheckConnectivity: true
  property bool connectivityCheckEnabled: true
  property int connectivity: NetworkConnectivity.Full
  property int checks: 0
  function checkConnectivity() { checks++ }

  // NETWORK_TEST_NO_ADAPTER=1 removes the Wi-Fi device, modeling an iwlwifi
  // probe failure or a wired-only desktop. NETWORK_TEST_WIRED_DISCONNECTED=1
  // adds an unplugged wired interface.
  property bool noAdapter: Quickshell.env("NETWORK_TEST_NO_ADAPTER") === "1"
  property bool wiredDisconnected: Quickshell.env("NETWORK_TEST_WIRED_DISCONNECTED") === "1"
  property var devices: ({
    values: (noAdapter ? [] : [wifi]).concat(wiredDisconnected ? [wired] : [])
  })
  property QtObject wired: QtObject {
    property int type: DeviceType.Wired
    property string name: "test-eth"
    property bool connected: false
  }
  property QtObject wifi: QtObject {
    property int type: DeviceType.Wifi
    property string name: "test-wifi"
    property bool connected: true
    property bool scannerEnabled: false
    property var networks: ({ values: [network] })
  }
  property QtObject network: QtObject {
    property string name: "Guest Wi-Fi"
    property bool connected: true
    property bool known: true
    property bool stateChanging: false
    property real signalStrength: 0.8
    property int security: WifiSecurityType.Open
    signal connectionFailed(int reason)
  }
}
