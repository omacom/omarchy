import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Networking
import qs.Ui
import qs.Commons
import qs.Commons as Commons
import "Model.js" as Model

Panel {
  id: root
  moduleName: "omarchy.network"
  ipcTarget: "omarchy.network"
  // manageIpc: false so this panel can own the single IpcHandler the target
  // permits — needed for the toggleNetwork method below.
  manageIpc: false

  // Centralized close so callers can't forget to drop the passphrase prompt.
  function close() {
    root.controller.hide()
    cancelPasswordPrompt()
  }

  function cancelPasswordPrompt() {
    passwordSsid = ""
    passwordText = ""
    identityText = ""
  }

  // Live details, throughput, ping, DNS, and band state owned by NetworkDetailsPoller.
  property alias info: details.info
  property alias prevRxBytes: details.prevRxBytes
  property alias prevTxBytes: details.prevTxBytes
  property alias prevSampleTime: details.prevSampleTime
  property alias prevIface: details.prevIface
  property alias downloadRate: details.downloadRate
  property alias uploadRate: details.uploadRate
  property alias pingIface: details.pingIface
  property alias routerPingSamples: details.routerPingSamples
  property alias internetPingSamples: details.internetPingSamples
  property alias routerPingLatency: details.routerPingLatency
  property alias internetPingLatency: details.internetPingLatency
  property alias internetPingPacketLoss: details.internetPingPacketLoss
  readonly property int pingHistoryWindow: details.pingHistoryWindow
  readonly property int pingAverageWindow: details.pingAverageWindow
  readonly property bool hasInternetPing: Model.internetPingReadable(internetPingSamples, connectivity)
  // Every stat row stays mounted whether or not there is data behind it, so a
  // sample arriving late never reflows the grid. This says whether the numbers
  // are real yet or the row should read "--".
  readonly property bool hasTransferStats: info.rx_bytes !== undefined
  property alias dnsProvider: details.dnsProvider
  property alias pendingDnsProvider: details.pendingDnsProvider
  property alias region: details.region
  property alias bandCurrent: details.bandCurrent
  property alias bandSelected: details.bandSelected
  property alias bandAvailable: details.bandAvailable
  property alias pendingBand: details.pendingBand
  property alias portalIface: details.portalIface

  // Per-row Wi-Fi action state owned by WifiActionRunner.
  property alias actionSsid: wifiActions.actionSsid
  property alias actionKind: wifiActions.actionKind
  property alias failureSsid: wifiActions.failureSsid
  readonly property string failureReason: wifiActions.failureReason
  property alias failureKind: wifiActions.failureKind
  readonly property bool busy: wifiActions.busy
  property alias switchingNetwork: wifiActions.switchingNetwork
  property alias switchHeldQr: wifiActions.switchHeldQr
  property alias switchHeldSpeed: wifiActions.switchHeldSpeed

  property int connectionPhraseIndex: 0
  readonly property var connectionPhrases: [
    Commons.I18n.t("network.phrase1"),
    Commons.I18n.t("network.phrase2"),
    Commons.I18n.t("network.phrase3"),
    Commons.I18n.t("network.phrase4"),
    Commons.I18n.t("network.phrase5"),
    Commons.I18n.t("network.phrase6"),
    Commons.I18n.t("network.phrase7")
  ]
  readonly property string connectionPhrase: connectionPhrases[connectionPhraseIndex % connectionPhrases.length]
  readonly property bool networkManagerAvailable: Networking.backend === NetworkBackendType.NetworkManager
  readonly property var networkDevices: Networking.devices ? Networking.devices.values : []
  readonly property var wifiDevice: findDevice(DeviceType.Wifi)
  property bool wifiHardwareMissing: false
  property int wifiHardwareGeneration: 0
  property int wifiHardwareRequest: -1
  readonly property bool needsWifiHardwareCheck: kind === "disconnected" && !wifiDevice
  // No bound Wi-Fi device is a different state from a link that is down,
  // but a wired desktop with no Wi-Fi card at all is also disconnected when
  // its cable is unplugged. Ask `omarchy-rollcall` whether a Wi-Fi card is
  // actually present without a driver before calling the hardware gone.
  readonly property bool wifiAdapterMissing: needsWifiHardwareCheck && wifiHardwareMissing

  onNeedsWifiHardwareCheckChanged: {
    if (needsWifiHardwareCheck) {
      checkWifiHardware()
    } else {
      wifiHardwareGeneration++
      wifiHardwareMissing = false
    }
  }

  function checkWifiHardware() {
    if (!needsWifiHardwareCheck || wifiHardwareProc.running) return
    wifiHardwareRequest = wifiHardwareGeneration
    wifiHardwareProc.running = true
  }

  function finishWifiHardwareCheck(raw) {
    if (wifiHardwareRequest !== wifiHardwareGeneration || !needsWifiHardwareCheck) return
    wifiHardwareMissing = Model.parseWifiRollcallMissing(raw)
  }
  readonly property var wifiNetworkObjects: wifiDevice && wifiDevice.networks ? wifiDevice.networks.values : []
  // Bound here rather than in a row, so it also sees networks with no delegate:
  // scrolled out of view, or the panel closed.
  readonly property string wifiStateKey: Model.wifiStateKey(wifiNetworkObjects)
  readonly property var connectedWifiNetwork: findConnectedWifiNetwork()
  property var wifiNetworks: []
  property bool scanning: false
  property bool wifiStationAvailable: false

  property string passwordSsid: ""
  property string passwordText: ""
  property string identityText: ""

  // ConnectionFailReason values as a plain object, so Model.js helpers stay
  // pure JS and Node-testable.
  readonly property var connectionFailReasons: ({
    NoSecrets: ConnectionFailReason.NoSecrets,
    WifiAuthTimeout: ConnectionFailReason.WifiAuthTimeout,
    WifiNetworkLost: ConnectionFailReason.WifiNetworkLost,
    WifiClientDisconnected: ConnectionFailReason.WifiClientDisconnected,
    WifiClientFailed: ConnectionFailReason.WifiClientFailed
  })

  // Index into `wifiNetworks` for keyboard navigation. -1 = no selection.
  property int selectedIndex: -1
  // The network under the cursor when the rows were last rebuilt, so the
  // cursor follows it when a state change re-sorts the list.
  // null rather than "", which is a hidden network's SSID.
  property var cursorSsid: null
  property bool wifiActionFocused: false
  property bool cursorActive: false

  // Keyboard focus zone for the panel. j/k crosses row boundaries:
  // header actions ⇄ portal ⇄ band ⇄ DNS row ⇄ Wi-Fi networks. h/l move
  // within header actions, band pills, or DNS providers.
  property string focusSection: "dns"  // "header" | "portal" | "band" | "dns" | "wifi"
  property int headerIndex: 0
  readonly property bool canDisconnect: !!connectedWifiNetwork
  readonly property bool headerHasDisconnect: false
  readonly property bool canShareWifi: info.type === "wifi" && canShareNetwork(connectedWifiNetwork)
  // The hero switch is the Wi-Fi radio, so it only exists when there is a
  // radio to switch. On a wired box it would otherwise sit there reading
  // "off" beside a perfectly live Ethernet connection.
  readonly property bool canToggleWifi: networkManagerAvailable && wifiStationAvailable
  readonly property int qrHeaderIndex: canShareWifi ? 0 : -1
  readonly property int speedHeaderIndex: canRunSpeedTest ? (canShareWifi ? 1 : 0) : -1
  readonly property int toggleHeaderIndex: canToggleWifi ? (canShareWifi ? 1 : 0) + (canRunSpeedTest ? 1 : 0) : -1
  readonly property int headerActionCount: (canShareWifi ? 1 : 0) + (canRunSpeedTest ? 1 : 0) + (canToggleWifi ? 1 : 0)
  readonly property bool qrHeaderHasCursor: cursorActive && focusSection === "header" && headerIndex === qrHeaderIndex
  readonly property bool speedHeaderHasCursor: cursorActive && focusSection === "header" && headerIndex === speedHeaderIndex
  readonly property bool toggleHeaderHasCursor: cursorActive && focusSection === "header" && headerIndex === toggleHeaderIndex
  readonly property string toggleHint: Networking.wifiEnabled ? Commons.I18n.t("network.turnWifiOff") : Commons.I18n.t("network.turnWifiOn")
  readonly property var dnsProviders: region === "cn" ? ["DHCP", "AliDNS", "Custom"] : ["DHCP", "Cloudflare", "Google", "Custom"]
  property int dnsIndex: 0
  readonly property bool canSelectBand: (kind === "wifi" || bandBusy || switchingNetwork)
    && (bandAvailable.length > 1 || bandPinned)
  readonly property string bandEffective: pendingBand !== "" ? pendingBand : bandSelected
  readonly property bool bandPinned: bandEffective !== "auto"
  readonly property bool bandPillsVisible: canSelectBand && bandPinned
  readonly property string bandSectionTitle: Model.bandSectionTitle(bandEffective, bandCurrent, Commons.I18n.t, Commons.I18n.formatNumber)
  readonly property bool bandBusy: details.bandBusy
  readonly property string dnsEffective: pendingDnsProvider !== "" ? pendingDnsProvider : dnsProvider
  readonly property bool canRunSpeedTest: !!info.iface
  property int bandIndex: 0
  // The band section has up to two cursor rows: the Automatic switch on the
  // header line, then the pills. Same shape as wifiActionFocused.
  property bool bandAutoFocused: true

  onHeaderActionCountChanged: clampHeaderIndex()

  // Availability shifts as scans land, so the option list can shrink out from
  // under the cursor. Clamp the index and evacuate the section before it
  // disappears, or the panel is left highlighting nothing.
  onBandAvailableChanged: {
    if (bandIndex > bandAvailable.length - 1) bandIndex = Math.max(0, bandAvailable.length - 1)
  }

  onCanSelectBandChanged: {
    if (!canSelectBand && focusSection === "band") {
      focusSection = "dns"
      bandAutoFocused = true
    }
  }

  // Collapsing the pills out from under the cursor would leave it pointing at
  // nothing, so send it up to the switch that is still on screen.
  onBandPillsVisibleChanged: {
    if (!bandPillsVisible) bandAutoFocused = true
  }

  function clampHeaderIndex() {
    var max = Math.max(0, headerActionCount - 1)
    if (headerIndex > max) headerIndex = max
    if (headerIndex < 0) headerIndex = 0
  }

  function selectHeaderByDelta(delta) {
    headerIndex = Math.max(0, Math.min(headerActionCount - 1, headerIndex + delta))
  }

  function toggleNetwork() {
    if (!networkManagerAvailable) return
    Quickshell.execDetached(["omarchy-network-wifi", Networking.wifiEnabled ? "off" : "on"])
  }

  ShellIpc {
    target: "omarchy.network"

    function open() { root.open() }
    function close() { root.close() }
    function show() { root.open() }
    function hide() { root.close() }
    function toggle() { root.toggle() }
    function toggleNetwork() { root.toggleNetwork() }
    // Compat routes for configs that summon the centered cards through the
    // network target; both cards are their own plugins now.
    function showQr() { root.summonWifiQr(true) }
    function speedTest() { root.summonSpeedTest() }
    function openCaptivePortal() { root.openCaptivePortal() }
    function checkConnectivity() { root.checkConnectivity() }
  }

  function activateHeader() {
    if (headerIndex === qrHeaderIndex) summonWifiQr()
    else if (headerIndex === speedHeaderIndex) summonSpeedTest()
    else if (headerIndex === toggleHeaderIndex) toggleNetwork()
  }

  function setHeaderCursor(index) {
    cursorActive = true
    focusSection = "header"
    headerIndex = index
  }

  function selectDnsByDelta(delta) {
    dnsIndex = Math.max(0, Math.min(dnsProviders.length - 1, dnsIndex + delta))
  }

  function activateDns() {
    if (dnsIndex < 0 || dnsIndex >= dnsProviders.length) return
    setDns(dnsProviders[dnsIndex])
  }

  function selectBandByDelta(delta) {
    bandIndex = Math.max(0, Math.min(bandAvailable.length - 1, bandIndex + delta))
  }

  function activateBand() {
    if (bandAutoFocused) {
      toggleBandAuto()
      return
    }
    if (bandIndex < 0 || bandIndex >= bandAvailable.length) return
    setBand(bandAvailable[bandIndex])
  }

  // Switching Automatic off has to commit to something, so it pins whatever
  // band the radio already landed on -- the reading the pills are showing.
  function toggleBandAuto() {
    if (bandSelected !== "auto") {
      setBand("auto")
      return
    }
    if (bandCurrent === "") return
    setBand(bandCurrent)
  }

  // Park the cursor on the pinned band, so opening the panel highlights the
  // pill the user would expect. Under Automatic there are no pills, so the
  // cursor belongs on the switch.
  function syncBandIndex() {
    var idx = bandAvailable.indexOf(bandSelected)
    bandIndex = idx >= 0 ? idx : 0
    bandAutoFocused = !bandPillsVisible
  }

  function bandLabel(band) {
    return Model.bandLabel(band, Commons.I18n.t, Commons.I18n.formatNumber)
  }

  function bandTooltip(band) {
    return Model.bandTooltip(band, Commons.I18n.t, Commons.I18n.formatNumber)
  }

  // Single cursor model: exactly one highlighted spot across the whole
  // panel, located via `focusSection` + (`headerIndex` | `dnsIndex` |
  // `selectedIndex`). Mouse hover and keyboard nav both mutate this state
  // at the root; items never read containsMouse for visuals.
  readonly property color hoverFill: bar ? Style.hoverFillFor(bar.foreground, Commons.Color.accent) : "transparent"
  readonly property color selectedFill: bar ? Style.selectedFillFor(bar.foreground, Commons.Color.accent) : "transparent"

  // scannerEnabled lives on the shared WifiDevice, which has no reference
  // counting, and a bar widget is instantiated once per monitor. Tracking the
  // device this instance turned scanning on for keeps the release correct when
  // the panel closes, the device is replaced, or the widget is destroyed —
  // without a closed instance ever claiming the scanner.
  property var scannerDevice: null

  function setScannerEnabled(enabled) {
    var nextDevice = opened ? wifiDevice : null

    if (scannerDevice && scannerDevice !== nextDevice)
      scannerDevice.scannerEnabled = false

    scannerDevice = nextDevice

    if (scannerDevice && scannerDevice.scannerEnabled !== enabled)
      scannerDevice.scannerEnabled = enabled
  }

  function otherPanelOpen() {
    if (!bar || typeof bar.moduleWidgets !== "function") return false
    var peers = bar.moduleWidgets(moduleName)
    for (var i = 0; i < peers.length; i++)
      if (peers[i] && peers[i] !== root && peers[i].opened === true) return true
    return false
  }

  function releaseScanner() {
    if (!scannerDevice) return
    if (otherPanelOpen()) scannerDevice = null
    else setScannerEnabled(false)
  }

  Component.onDestruction: {
    if (scannerDevice && !otherPanelOpen()) scannerDevice.scannerEnabled = false
  }

  // KeyboardPanel primes layer-shell focus whenever the panel opens. That's
  // what makes the SUPER+CTRL+W keybind land here with navigation ready.
  onOpenedChanged: {
    if (opened) {
      refresh(!(wifiDevice && wifiDevice.scannerEnabled))
      selectedIndex = wifiNetworks.length > 0 ? 0 : -1
      wifiActionFocused = false
      focusSection = hasCaptivePortal ? "portal" : (wifiNetworks.length > 0 ? "wifi" : "dns")
      var idx = dnsProviders.indexOf(dnsProvider)
      dnsIndex = idx >= 0 ? idx : 0
      syncBandIndex()
      cursorActive = hasCaptivePortal
    } else {
      // Drop a restart armed by this open: without it a close/reopen inside
      // the 100ms window reuses the running timer and re-enables the scanner
      // almost immediately, undoing the deferral #6605 restored.
      scanRestart.stop()
      // Reset throughput tracking so the next open doesn't compute a fake
      // rate from a sample taken minutes ago.
      details.resetSamples()
      // Quickshell's WifiDevice.scannerEnabled write is synchronous on D-Bus
      // (~80-100ms), so wait for KeyboardPanel's close fade to finish
      // (panel.onVisibleChanged) before releasing it; release now only if the
      // panel is already hidden.
      if (!panel.visible) releaseScanner()
    }
  }

  // When the passphrase prompt closes (Esc / Cancel / success) restore
  // focus to the keyCatcher so j/k/Enter resume working without a click.
  onPasswordSsidChanged: {
    if (passwordSsid === "" && opened) {
      passwordText = ""
      Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
    }
  }

  // Keep selectedIndex valid as scans refresh the network list.
  // If the list empties (station gone, e.g. wifi off), bounce the cursor
  // back to the DNS row so the panel doesn't end up with no cursor at all.
  onWifiNetworksChanged: {
    if (wifiNetworks.length === 0) {
      selectedIndex = -1
      wifiActionFocused = false
      if (focusSection === "wifi") focusSection = "dns"
    } else if (passwordSsid !== "") {
      var passwordIndex = wifiIndexForSsid(passwordSsid)
      if (passwordIndex >= 0) {
        selectedIndex = passwordIndex
        focusSection = "wifi"
      }
    } else if (cursorSsid !== null && wifiIndexForSsid(cursorSsid) >= 0) {
      selectedIndex = wifiIndexForSsid(cursorSsid)
    } else if (selectedIndex >= wifiNetworks.length) {
      selectedIndex = wifiNetworks.length - 1
    } else if (selectedIndex < 0 && opened) {
      selectedIndex = 0
    }

    if (selectedIndex < 0 || selectedIndex >= wifiNetworks.length || !canForgetNetwork(wifiNetworks[selectedIndex])) {
      wifiActionFocused = false
    }
  }

  onWifiDeviceChanged: {
    setScannerEnabled(true)
    syncWifiNetworks()
    resetActiveApSignal()
  }

  onWifiNetworkObjectsChanged: syncWifiNetworks()
  onWifiStateKeyChanged: Qt.callLater(rebuildWifiRows)

  function selectByDelta(delta) {
    if (wifiNetworks.length === 0) { selectedIndex = -1; return }
    if (selectedIndex < 0) selectedIndex = delta > 0 ? 0 : wifiNetworks.length - 1
    else selectedIndex = Math.max(0, Math.min(wifiNetworks.length - 1, selectedIndex + delta))
    wifiActionFocused = false
  }

  function canForgetNetwork(net) {
    return Model.canForgetNetwork(net)
  }

  function canShareNetwork(net) {
    if (!net || !net.connected) return false
    return net.security !== WifiSecurityType.Wpa2Eap && net.security !== WifiSecurityType.WpaEap
  }

  function selectWifiActionByDelta(delta) {
    if (selectedIndex < 0 || selectedIndex >= wifiNetworks.length) return
    if (!canForgetNetwork(wifiNetworks[selectedIndex])) {
      wifiActionFocused = false
      return
    }
    if (delta > 0) wifiActionFocused = true
    else if (delta < 0) wifiActionFocused = false
  }

  // Enter/Space on the highlighted row. Mirrors row-click semantics:
  // connected → disconnect, credentials-required/unknown → prompt,
  // passwordless/known → connect.
  function activateSelected() {
    if (busy || selectedIndex < 0 || selectedIndex >= wifiNetworks.length) return
    var net = wifiNetworks[selectedIndex]
    if (!net) return
    if (wifiActionFocused && canForgetNetwork(net)) { forget(net); return }
    if (net.connected) { disconnectRow(net.ssid); return }
    if (requiresCredentials(net.security) && !net.known) { openPasswordPrompt(net.ssid); return }
    connectDirectly(net.ssid)
  }

  // Bar pill state, derived from the native NetworkManager service so the
  // icon reflects connection changes without polling. Wired is preferred
  // when both are up, matching the default-route device.
  readonly property var wiredDevice: findDevice(DeviceType.Wired)
  readonly property string kind: {
    if (wiredDevice && wiredDevice.connected) return "ethernet"
    if (connectedWifiNetwork) return "wifi"
    // NetworkManager can leave the active profile out of the device's
    // AvailableConnections (e.g., OWE transition mode "_owetm_" between scans).
    // Trust the device's own state then instead of flickering to disconnected.
    if (wifiDevice && wifiDevice.connected) return "wifi"
    return "disconnected"
  }
  readonly property int signalStrength: kind === "wifi"
    ? Model.connectedSignalStrength(connectedWifiNetwork ? connectedWifiNetwork.signalStrength : 0, activeApSignal)
    : -1
  // Filled by activeApSignalPoll from nmcli while the connected network has no
  // strength of its own to report.
  property int activeApSignal: -1
  readonly property bool needsActiveApSignal: kind === "wifi"
    && !(connectedWifiNetwork && connectedWifiNetwork.signalStrength > 0)
  // Bumped whenever the cached reading stops describing the current link, so
  // an nmcli read still in flight from before cannot write a stale strength.
  property int activeApSignalGeneration: 0
  property int activeApSignalRequest: -1
  onKindChanged: if (kind !== "wifi") resetActiveApSignal()

  function resetActiveApSignal() {
    activeApSignal = -1
    activeApSignalGeneration++
  }

  function pollActiveApSignal() {
    if (activeApSignalProc.running) return
    activeApSignalRequest = activeApSignalGeneration
    activeApSignalProc.running = true
  }

  function finishActiveApSignal(raw) {
    if (activeApSignalRequest !== activeApSignalGeneration) {
      if (needsActiveApSignal) activeApSignalPoll.restart()
      return
    }
    activeApSignal = Model.parseActiveApSignal(raw)
  }

  function copyToClipboard(value) {
    if (!value || !root.bar) return
    Quickshell.execDetached(["bash", "-c", "printf %s " + Util.shellQuote(value) + " | wl-copy"])
  }

  // NetworkManager performs the HTTP probe (including unexpected page bodies,
  // not just redirects). Consume its native notifications rather than running
  // a second curl loop or mistaking an ordinary timeout for a captive portal.
  readonly property bool connectivityChecksEnabled: networkManagerAvailable
    && Networking.canCheckConnectivity && Networking.connectivityCheckEnabled
  readonly property string connectivity: Model.connectivityState(kind, Networking.connectivity, {
    Portal: NetworkConnectivity.Portal, Limited: NetworkConnectivity.Limited,
    Full: NetworkConnectivity.Full, None: NetworkConnectivity.None
  }, connectivityChecksEnabled, limitedSettled, portalIface)
  readonly property bool nativeLimited: Networking.connectivity === NetworkConnectivity.Limited
  readonly property bool nativeFull: Networking.connectivity === NetworkConnectivity.Full
  property bool limitedSettled: false
  readonly property string connectedLinksKey: {
    var devices = networkDevices || []
    var names = []
    for (var i = 0; i < devices.length; i++) {
      var device = devices[i]
      if (device && device.connected && device.name) names.push(device.name)
    }
    return names.sort().join(",")
  }
  onNativeLimitedChanged: if (!nativeLimited) limitedSettled = false
  onNativeFullChanged: if (nativeFull) resetPortalIface()
  onConnectedLinksKeyChanged: resetPortalIface()

  function resetPortalIface() { details.resetPortalIface() }
  function startDetailsRead() { details.startDetailsRead() }

  Timer {
    id: limitedSettle
    interval: 3000
    running: root.nativeLimited
    onTriggered: root.limitedSettled = true
  }

  readonly property bool hasCaptivePortal: connectivity === "portal"
  readonly property bool restricted: hasCaptivePortal || connectivity === "limited"
  readonly property string icon: Model.connectionIcon(kind, signalStrength, connectivity)
  readonly property string connectionKey: kind === "wifi" && wifiDevice
    ? kind + ":" + wifiDevice.name
    : (kind === "ethernet" && wiredDevice ? kind + ":" + wiredDevice.name : "")

  onConnectionKeyChanged: {
    resetPortalIface()
    Qt.callLater(checkConnectivity)
  }
  onConnectivityChecksEnabledChanged: {
    if (!connectivityChecksEnabled) resetPortalIface()
    Qt.callLater(checkConnectivity)
  }
  onHasCaptivePortalChanged: {
    if (hasCaptivePortal && opened && passwordSsid === "") {
      focusSection = "portal"
      cursorActive = true
    } else if (!hasCaptivePortal && focusSection === "portal") {
      focusSection = headerActionCount > 0 ? "header" : "dns"
      headerIndex = 0
    }
  }
  onRestrictedChanged: {
    connectionPhraseSwap.stop()
    if (panel.loadedContent) panel.loadedContent.heroMeta.opacity = 1.0
  }

  function checkConnectivity() {
    if (connectivityChecksEnabled && kind !== "disconnected") Networking.checkConnectivity()
  }

  function openCaptivePortal() {
    if (!hasCaptivePortal) return
    Util.execArgv(["omarchy-network-captive-portal", Model.captivePortalUrl])
    close()
  }

  // Keep checking while login is needed, even with the panel closed in favour
  // of the browser. Normal connected operation relies on NM's own schedule.
  Timer {
    id: connectivityPoll
    interval: 10000
    repeat: true
    running: root.restricted && root.connectivityChecksEnabled
    onTriggered: root.checkConnectivity()
  }

  function summonWifiQr(forceDetect) {
    controller.hide()
    cancelPasswordPrompt()
    var payload = {}
    if (!forceDetect && info.type === "wifi" && info.iface) {
      payload.iface = info.iface
      if (info.ssid) payload.ssid = info.ssid
    }
    bar.shell.summon("omarchy.wifiqr", JSON.stringify(payload))
  }

  function refresh(scanWifi) {
    checkConnectivity()
    checkWifiHardware()
    if (scanWifi === undefined) scanWifi = false
    startDetailsRead()
    details.readDns()
    details.readBand()
    // A closed panel has no nearby-network list to fill, and bare refresh()
    // reaches here from action completion, timeouts and construction.
    if (opened && wifiDevice) {
      if (scanWifi) {
        scanning = true
        setScannerEnabled(false)
        scanRestart.start()
      } else {
        setScannerEnabled(true)
      }
    }
    syncWifiNetworks()
  }

  function formatHeaderSpeed(mbps) { return Model.formatHeaderSpeed(mbps, Commons.I18n.formatNumber) }
  function formatHeaderFreq(mhz) { return Model.formatHeaderFreq(mhz, Commons.I18n.formatNumber) }
  function headerDetail() { return Model.headerDetail(info, Commons.I18n.formatNumber) }
  function formatBytes(bytes) { return Model.formatBytes(bytes, Commons.I18n.formatNumber) }
  function formatRate(bytesPerSec) { return Model.formatRate(bytesPerSec, Commons.I18n.formatNumber) }
  function formatPingLatency(ms) { return Model.formatPingLatency(ms, hasInternetPing, Commons.I18n.t, Commons.I18n.formatNumber) }
  function formatPacketLoss(percent) { return Model.formatPacketLoss(percent, hasInternetPing, Commons.I18n.formatNumber) }
  function wifiSectionTitle(index) { return Model.wifiSectionTitle(wifiNetworks, index, Commons.I18n.t) }
  function wifiIconFor(strength) { return Model.wifiIconFor(strength) }

  // Prefer a connected device: a machine can expose several NICs of the
  // same type (e.g. an idle onboard port alongside the active adapter),
  // and the first-enumerated one may be carrierless.
  function findDevice(type) {
    var devices = networkDevices || []
    var fallback = null
    for (var i = 0; i < devices.length; i++) {
      var device = devices[i]
      if (!device || device.type !== type) continue
      if (device.connected) return device
      if (!fallback) fallback = device
    }
    return fallback
  }

  function findConnectedWifiNetwork() {
    var networks = wifiNetworkObjects || []
    for (var i = 0; i < networks.length; i++) {
      if (networks[i] && networks[i].connected) return networks[i]
    }
    return null
  }

  function syncWifiNetworks() {
    rebuildWifiRows()
    wifiStationAvailable = !!wifiDevice
    scanning = false
  }

  function rebuildWifiRows() {
    var nets = []
    var networks = wifiNetworkObjects || []

    for (var i = 0; i < networks.length; i++) {
      var network = networks[i]
      if (!network) continue
      checkActionCompletion(network)
      var row = Model.wifiRow(network)
      if (row) nets.push(row)
    }
    nets = Model.sortWifiRows(nets, passwordSsid !== "" ? wifiNetworks : null)
    // A new model rebuilds every delegate, which takes focus from a passphrase
    // being typed, so identical rows are left in place.
    if (JSON.stringify(nets) === JSON.stringify(wifiNetworks)) return
    var selected = wifiNetworks[selectedIndex]
    cursorSsid = selected ? selected.ssid : null
    wifiNetworks = nets
  }

  function setBand(band) { details.setBand(band) }
  function dnsCommand(provider) { return details.dnsCommand(provider) }
  function setDns(provider) { details.setDns(provider) }

  // The speed test is its own panel plugin (omarchy.speedtest) so a
  // replacement design can take it over; summon() routes to whichever
  // implementation is enabled. The payload names the connection when this
  // panel knows it; the plugin looks it up itself otherwise.
  function summonSpeedTest() {
    controller.hide()
    cancelPasswordPrompt()
    // Release the periodic scanner immediately rather than waiting for the
    // close fade, so Quickshell cannot arm a fresh scan after the speed test
    // launcher aborts the in-flight one.
    releaseScanner()
    var connection = ""
    if (info.type === "wifi") connection = info.ssid || "Wi-Fi"
    else if (info.type === "ethernet") connection = Commons.I18n.t("network.ethernet")
    bar.shell.summon("omarchy.speedtest", connection ? JSON.stringify({ connection: connection }) : "{}")
  }

  function requiresCredentials(security) { return wifiActions.requiresCredentials(security) }
  function isEnterpriseSecurity(security) { return wifiActions.isEnterpriseSecurity(security) }
  function networkForSsid(ssid) { return wifiActions.networkForSsid(ssid) }
  function networkFailureReason(reason, needsCredentials) { return wifiActions.networkFailureReason(reason, needsCredentials) }
  function shouldRepromptPassphrase(reason, needsCredentials, isEnterprise) { return wifiActions.shouldRepromptPassphrase(reason, needsCredentials, isEnterprise) }
  function runNetworkAction(action, network, callback) { wifiActions.runNetworkAction(action, network, callback) }
  function clearNetworkAction() { wifiActions.clearNetworkAction() }
  function failNetworkAction(network, reason, validationStderr) { wifiActions.failNetworkAction(network, reason, validationStderr) }
  function checkActionCompletion(network) { wifiActions.checkActionCompletion(network) }
  function connectDirectly(ssid) { wifiActions.connectDirectly(ssid) }
  function connectWithPassphrase(ssid, passphrase) { wifiActions.connectWithPassphrase(ssid, passphrase) }
  function connectEnterprise(ssid, identity, passphrase) { wifiActions.connectEnterprise(ssid, identity, passphrase) }
  function disconnect(network) { wifiActions.disconnect(network) }
  function disconnectRow(ssid) { wifiActions.disconnectRow(ssid) }
  function forget(net) { wifiActions.forget(net) }

  function openPasswordPrompt(ssid) {
    if (passwordSsid !== ssid) {
      passwordText = ""
      identityText = ""
    }
    passwordSsid = ssid
  }

  function wifiIndexForSsid(ssid) {
    for (var i = 0; i < wifiNetworks.length; i++) {
      if (wifiNetworks[i] && wifiNetworks[i].ssid === ssid) return i
    }
    return -1
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Component.onCompleted: refresh()

  NetworkDetailsPoller {
    id: details
    opened: root.opened
    connectivityChecksEnabled: root.connectivityChecksEnabled
    kind: root.kind
    nativeFull: root.nativeFull
    switchingNetwork: root.switchingNetwork
    bar: root.bar
    onRefreshRequested: root.refresh()
    onCloseRequested: root.close()
  }

  WifiActionRunner {
    id: wifiActions
    kind: root.kind
    canShareWifi: root.canShareWifi
    canRunSpeedTest: root.canRunSpeedTest
    wifiDevice: root.wifiDevice
    connectedWifiNetwork: root.connectedWifiNetwork
    wifiNetworkObjects: root.wifiNetworkObjects
    passwordSsid: root.passwordSsid
    connectionFailReasons: root.connectionFailReasons
    onRefreshRequested: root.refresh()
    onPasswordPromptRequested: function(ssid) { root.openPasswordPrompt(ssid) }
    onPasswordPromptCleared: root.passwordSsid = ""
  }

  // Distinguishes a Wi-Fi card whose driver failed to bind from a wired-only
  // desktop whose cable is unplugged. Only runs when disconnected without a
  // bound Wi-Fi device.
  Process {
    id: wifiHardwareProc
    command: ["omarchy-rollcall", "--json", "wifi"]
    onRunningChanged: if (!running && root.needsWifiHardwareCheck && root.wifiHardwareRequest !== root.wifiHardwareGeneration) root.checkWifiHardware()
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.finishWifiHardwareCheck(text)
    }
  }

  // Reads the in-use access point's strength without triggering a scan, for
  // the connected network that has none of its own (see signalStrength).
  Process {
    id: activeApSignalProc
    command: ["nmcli", "-t", "-f", "IN-USE,SIGNAL", "device", "wifi", "list", "ifname", root.wifiDevice ? root.wifiDevice.name : "", "--rescan", "no"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.finishActiveApSignal(text)
    }
  }

  Timer {
    id: activeApSignalPoll
    interval: 5000
    repeat: true
    triggeredOnStart: true
    running: root.needsActiveApSignal
    onTriggered: root.pollActiveApSignal()
  }

  Timer {
    id: scanRestart
    interval: 100
    repeat: false
    onTriggered: {
      if (root.opened && root.wifiDevice) {
        root.setScannerEnabled(true)
        scanDone.start()
      }
    }
  }

  Timer {
    id: scanDone
    interval: 1500
    repeat: false
    onTriggered: root.syncWifiNetworks()
  }

  Timer {
    id: connectionPhraseTimer
    interval: 2800
    running: root.opened && !root.restricted && (root.info.type === "ethernet" || (root.info.type === "wifi" && root.canDisconnect))
    repeat: true
    onTriggered: connectionPhraseSwap.restart()
  }

  SequentialAnimation {
    id: connectionPhraseSwap
    PropertyAnimation {
      target: panel.loadedContent ? panel.loadedContent.heroMeta : null; property: "opacity"
      to: 0.0; duration: Style.duration(150); easing.type: Easing.OutCubic
    }
    ScriptAction {
      script: root.connectionPhraseIndex = (root.connectionPhraseIndex + 1) % root.connectionPhrases.length
    }
    PropertyAnimation {
      target: panel.loadedContent ? panel.loadedContent.heroMeta : null; property: "opacity"
      to: 1.0; duration: Style.duration(200); easing.type: Easing.OutCubic
    }
  }

  Connections {
    target: root
    function onInfoChanged() {
      if (!(root.info.type === "ethernet" || (root.info.type === "wifi" && root.canDisconnect))) {
        connectionPhraseSwap.stop()
        if (panel.loadedContent) panel.loadedContent.heroMeta.opacity = 1.0
      }
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.icon
    active: root.restricted
    tooltipText: root.hasCaptivePortal ? Commons.I18n.t("network.signInToNetwork")
      : (root.restricted ? Commons.I18n.t("network.limitedAccess") : "")

    onPressed: function(b) {
      if (root.opened) root.close()
      else root.open()
    }
  }

  readonly property string heroTitleText: {
    if (switchingNetwork) return actionSsid || Commons.I18n.t("network.hidden")
    if (kind === "wifi" && connectedWifiNetwork) return connectedWifiNetwork.name || "Wi-Fi"
    if (info.type === "wifi") return info.ssid || "Wi-Fi"
    if (info.type === "ethernet") return Commons.I18n.t("network.ethernet")
    return info.iface || (kind === "disconnected" ? Commons.I18n.t("network.disconnected") : Commons.I18n.t("network.noConnection"))
  }

  readonly property string heroMetaText: {
    if (switchingNetwork) return Commons.I18n.t("network.connecting").toUpperCase()
    if (hasCaptivePortal) return ""
    if (restricted) return Commons.I18n.t("network.limitedAccessHeader")
    // A missing adapter is not a dead connection (iwlwifi probe
    // failures, no driver): the Wi-Fi list is hidden and nothing
    // can rescan or reconnect, so say the hardware is gone.
    if (wifiAdapterMissing) return Commons.I18n.t("network.noWifiAdapter")
    if (info.type === "wifi") {
      if (canDisconnect) return connectionPhrase.toUpperCase()
      if (kind === "disconnected") return Commons.I18n.t("network.notConnected")
      return ""
    }
    if (info.type === "ethernet") return connectionPhrase.toUpperCase()
    if (kind === "disconnected") return Commons.I18n.t("network.notConnected")
    return ""
  }

  // Keyboard-driven popup anchored to the bar widget icon.
  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    onVisibleChanged: if (!visible && !root.opened) root.releaseScanner()
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(380))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    // Catches all unhandled keys for keyboard navigation. AfterItem priority
    // lets the passphrase TextField (a child via focus chain) get its keys
    // first; only events the focused subtree ignores bubble back here.
    content: PanelKeyCatcher {
      id: keyCatcher
      property alias heroMeta: hero.heroMeta
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      // Freeze the cursor model while the inline password prompt is open;
      // the TextField inside owns input until Esc/Enter/Cancel.
      blocked: root.passwordSsid !== ""

      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) {
          root.cursorActive = true
          if (dy >= 0) return
        }
        if (dy !== 0) {
          var next = Model.moveVerticalFocus({
            focusSection: root.focusSection,
            headerIndex: root.headerIndex,
            headerActionCount: root.headerActionCount,
            hasCaptivePortal: root.hasCaptivePortal,
            canSelectBand: root.canSelectBand,
            bandAutoFocused: root.bandAutoFocused,
            bandPillsVisible: root.bandPillsVisible,
            wifiCount: root.wifiNetworks.length,
            selectedIndex: root.selectedIndex,
            wifiActionFocused: root.wifiActionFocused
          }, dy)
          root.focusSection = next.focusSection
          root.headerIndex = next.headerIndex
          root.bandAutoFocused = next.bandAutoFocused
          root.selectedIndex = next.selectedIndex
          root.wifiActionFocused = next.wifiActionFocused
          if (next.selectDelta !== 0) root.selectByDelta(next.selectDelta)
        }
        if (dx !== 0) {
          if (root.focusSection === "header") root.selectHeaderByDelta(dx)
          else if (root.focusSection === "band") { if (!root.bandAutoFocused) root.selectBandByDelta(dx) }
          else if (root.focusSection === "dns") root.selectDnsByDelta(dx)
          else if (root.focusSection === "wifi") root.selectWifiActionByDelta(dx)
        }
      }
      onActivateRequested: {
        if (root.cursorActive) {
          if (root.focusSection === "header") root.activateHeader()
          else if (root.focusSection === "portal") root.openCaptivePortal()
          else if (root.focusSection === "band") root.activateBand()
          else if (root.focusSection === "dns") root.activateDns()
          else root.activateSelected()
        }
      }
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t === "r" || t === "R") root.refresh()
        else if (t === "w" || t === "W") root.toggleNetwork()
      }

      Column {
        id: column
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: Style.space(12)

        NetworkHero {
          id: hero
          width: parent.width
          foreground: root.bar.foreground
          urgent: root.bar.urgent
          fontFamily: root.bar.fontFamily
          icon: root.icon
          restricted: root.restricted
          networkManagerAvailable: root.networkManagerAvailable
          canShareWifi: root.canShareWifi
          canRunSpeedTest: root.canRunSpeedTest
          canToggleWifi: root.canToggleWifi
          switchingNetwork: root.switchingNetwork
          switchHeldQr: root.switchHeldQr
          switchHeldSpeed: root.switchHeldSpeed
          wifiEnabled: Networking.wifiEnabled
          toggleHint: root.toggleHint
          qrHeaderHasCursor: root.qrHeaderHasCursor
          speedHeaderHasCursor: root.speedHeaderHasCursor
          toggleHeaderHasCursor: root.toggleHeaderHasCursor
          qrHeaderIndex: root.qrHeaderIndex
          speedHeaderIndex: root.speedHeaderIndex
          toggleHeaderIndex: root.toggleHeaderIndex
          titleText: root.heroTitleText
          detailText: root.switchingNetwork ? "" : root.headerDetail()
          metaText: root.heroMetaText
          noAdapterHintText: root.wifiAdapterMissing ? Commons.I18n.t("network.noWifiAdapterHint") : ""
          hasCaptivePortal: root.hasCaptivePortal
          portalHasCursor: root.cursorActive && root.focusSection === "portal"

          onHeaderHovered: function(index) { root.setHeaderCursor(index) }
          onQrClicked: root.summonWifiQr()
          onSpeedTestClicked: root.summonSpeedTest()
          onToggleWifiClicked: root.toggleNetwork()
          onPortalHovered: {
            root.cursorActive = true
            root.focusSection = "portal"
          }
          onPortalClicked: root.openCaptivePortal()
        }

        ConnectionStats {
          visible: !!root.info.iface || root.kind !== "disconnected" || root.switchingNetwork
          width: parent.width
          foreground: root.bar.foreground
          urgent: root.bar.urgent
          fontFamily: root.bar.fontFamily
          pingText: root.formatPingLatency(root.internetPingLatency)
          packetLossText: root.formatPacketLoss(root.internetPingPacketLoss)
          pingUrgent: root.hasInternetPing && root.internetPingPacketLoss > 0
          hasTransferStats: root.hasTransferStats
          downloadRateText: root.formatRate(root.downloadRate)
          uploadRateText: root.formatRate(root.uploadRate)
          downloadedText: root.formatBytes(parseFloat(root.info.rx_bytes || "0"))
          uploadedText: root.formatBytes(parseFloat(root.info.tx_bytes || "0"))
          ipAddress: root.info.ip || ""
          gateway: root.info.gateway || ""
          onCopyRequested: function(value) { root.copyToClipboard(value) }
        }

        BandSelector {
          id: bandSection
          visible: root.canSelectBand
          width: parent.width
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          sectionTitle: root.bandSectionTitle
          bandCurrent: root.bandCurrent
          bandEffective: root.bandEffective
          bandPinned: root.bandPinned
          bandBusy: root.bandBusy
          bandPillsVisible: root.bandPillsVisible
          bandAvailable: root.bandAvailable
          cursorActive: root.cursorActive
          focusSection: root.focusSection
          bandAutoFocused: root.bandAutoFocused
          bandIndex: root.bandIndex

          onAutoToggled: root.toggleBandAuto()
          onAutoHovered: {
            root.cursorActive = true
            root.focusSection = "band"
            root.bandAutoFocused = true
          }
          onBandChosen: function(band) { root.setBand(band) }
          onBandHovered: function(slot) {
            root.cursorActive = true
            root.focusSection = "band"
            root.bandAutoFocused = false
            root.bandIndex = slot
          }
        }

        DnsSelector {
          width: parent.width
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          dnsProviders: root.dnsProviders
          dnsEffective: root.dnsEffective
          cursorActive: root.cursorActive
          focusSection: root.focusSection
          dnsIndex: root.dnsIndex

          onProviderChosen: function(provider) { root.setDns(provider) }
          onProviderHovered: function(index) {
            root.cursorActive = true
            root.focusSection = "dns"
            root.dnsIndex = index
          }
        }

        WifiNetworkList {
          id: wifiList
          visible: root.wifiStationAvailable
          width: parent.width
          foreground: root.bar.foreground
          urgent: root.bar.urgent
          fontFamily: root.bar.fontFamily
          hoverFill: root.hoverFill
          selectedFill: root.selectedFill
          wifiStationAvailable: root.wifiStationAvailable
          scanning: root.scanning
          wifiNetworks: root.wifiNetworks
          wifiNetworkObjects: root.wifiNetworkObjects
          selectedIndex: root.selectedIndex
          kind: root.kind
          connectivity: root.connectivity
          hasCaptivePortal: root.hasCaptivePortal
          busy: root.busy
          actionKind: root.actionKind
          actionSsid: root.actionSsid
          failureReason: root.failureReason
          failureSsid: root.failureSsid
          passwordSsid: root.passwordSsid
          passwordText: root.passwordText
          identityText: root.identityText
          cursorActive: root.cursorActive
          focusSection: root.focusSection
          wifiActionFocused: root.wifiActionFocused

          onRowHovered: function(rowIndex) {
            root.cursorActive = true
            root.focusSection = "wifi"
            root.selectedIndex = rowIndex
            root.wifiActionFocused = false
          }
          onRowClicked: function(rowIndex, net) {
            root.cursorActive = true
            root.focusSection = "wifi"
            root.selectedIndex = rowIndex
            root.wifiActionFocused = false
            if (root.passwordSsid !== "" && root.passwordSsid === net.ssid) return
            if (net.connected) {
              root.disconnectRow(net.ssid)
              return
            }
            if (root.requiresCredentials(net.security) && !net.known) {
              root.openPasswordPrompt(net.ssid)
              return
            }
            root.connectDirectly(net.ssid)
          }
          onForgetHovered: function(rowIndex) {
            root.cursorActive = true
            root.focusSection = "wifi"
            root.selectedIndex = rowIndex
            root.wifiActionFocused = true
          }
          onForgetClicked: function(net) { root.forget(net) }
          onNetworkConnectionFailed: function(ssid, reason, needsCredentials) {
            var ours = root.actionKind === "connect" && root.actionSsid === ssid
            var net = root.networkForSsid(ssid)
            root.failNetworkAction(net, reason)
            if (ours && root.shouldRepromptPassphrase(reason, needsCredentials, net ? root.isEnterpriseSecurity(net.security) : false))
              root.openPasswordPrompt(ssid)
          }
          onIdentityEdited: function(text) { root.identityText = text }
          onPasswordEdited: function(text) { root.passwordText = text }
          onCredentialsSubmitted: function(ssid, enterprise) {
            if (root.busy || root.passwordText.length === 0) return
            if (!enterprise) {
              root.connectWithPassphrase(ssid, root.passwordText)
              return
            }
            if (root.identityText.length > 0) root.connectEnterprise(ssid, root.identityText, root.passwordText)
          }
          onPasswordCancelled: root.cancelPasswordPrompt()
          onFailureDismissed: wifiActions.clearFailure()
        }
      }
    }
  }
}
