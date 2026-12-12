import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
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

  // Live connection details from `ip` / /sys / iw.
  property var info: ({})  // { iface, type, ip, prefix, gateway, speed, duplex, ssid, signal, freq, bitrate, rx_bytes, tx_bytes, router_ping_ms, internet_ping_ms }

  // Throughput tracking. Rates are computed as deltas between successive
  // `omarchy-network-status --verbose` samples (~1.5s apart via detailsPoll).
  // We hold "prev" alongside a timestamp so the first sample after open or
  // after an interface switch doesn't manufacture a spike.
  property real prevRxBytes: 0
  property real prevTxBytes: 0
  property real prevSampleTime: 0
  property string prevIface: ""
  property real downloadRate: 0  // bytes/sec
  property real uploadRate: 0    // bytes/sec
  property string pingIface: ""
  property var routerPingSamples: []
  property var internetPingSamples: []
  property real routerPingLatency: -1
  property real internetPingLatency: -1
  property int internetPingPacketLoss: 0
  readonly property int pingHistoryWindow: 24
  readonly property int pingAverageWindow: 5
  readonly property bool hasInternetPing: Model.internetPingReadable(internetPingSamples, connectivity)
  // Every stat row stays mounted whether or not there is data behind it, so a
  // sample arriving late never reflows the grid. This says whether the numbers
  // are real yet or the row should read "--".
  readonly property bool hasTransferStats: info.rx_bytes !== undefined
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
  readonly property var wifiNetworkObjects: wifiDevice && wifiDevice.networks ? wifiDevice.networks.values : []
  // Bound here rather than in a row, so it also sees networks with no delegate:
  // scrolled out of view, or the panel closed.
  readonly property string wifiStateKey: Model.wifiStateKey(wifiNetworkObjects)
  readonly property var connectedWifiNetwork: findConnectedWifiNetwork()
  property var wifiNetworks: []
  property bool scanning: false
  property bool wifiStationAvailable: false
  property string dnsProvider: ""
  property string pendingDnsProvider: ""
  // Wi-Fi band state from `omarchy-network-band`. `bandCurrent` is the band
  // the radio is actually on; `bandSelected` is the pinned choice ("auto" when
  // nothing is pinned), and the two differ whenever Auto is in effect.
  property string bandCurrent: ""
  property string bandSelected: "auto"
  property var bandAvailable: []
  property string pendingBand: ""

  // Per-row in-flight state. `actionSsid` flips on for the row whose action
  // is currently running so it can render "Connecting…" / "Disconnecting…" /
  // "Forgetting…". `passwordSsid` is the row currently expanded into
  // password-entry mode; we keep it open across refresh cycles so a slow scan
  // doesn't collapse the input the user is typing into. Rows must gate
  // comparisons on the matching `*Kind`/`*Reason` being non-empty so a
  // hidden-SSID row (ssid == "") doesn't collide with the "" defaults.
  property string actionSsid: ""
  property string actionKind: ""  // "connect" | "disconnect" | "forget"
  property string failureSsid: ""
  property string failureReason: ""
  property string failureKind: ""  // the actionKind that failed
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

  // True while any wifi action is mid-flight. Rows
  // disable themselves on this so clicks on the other rows don't silently
  // no-op against runNetworkAction's serialized guard.
  readonly property bool busy: actionKind !== ""
  // Connecting to one network while another is up drops the first before the
  // second comes in, and in between the panel would fall back to its
  // disconnected layout: stats, band row and header gone, then back. Through
  // the switch the hero names where it is going and the sections hold their
  // place, reading "--" until the new link reports. A failed connect ends
  // the action, so the panel still settles on the truth.
  property bool switchingNetwork: false
  // The hero buttons that were showing when the switch began keep their
  // place, disabled, so the name beside them doesn't reflow twice.
  property bool switchHeldQr: false
  property bool switchHeldSpeed: false
  onActionKindChanged: if (actionKind !== "connect") switchingNetwork = false

  // Index into `wifiNetworks` for keyboard navigation. -1 = no selection.
  property int selectedIndex: -1
  // The network under the cursor when the rows were last rebuilt, so the
  // cursor follows it when a state change re-sorts the list.
  // null rather than "", which is a hidden network's SSID.
  property var cursorSsid: null
  property bool wifiActionFocused: false
  property bool cursorActive: false

  // Keyboard focus zone for the panel. j/k crosses row boundaries:
  // header actions ⇄ portal ⇄ band ⇄ DNS row ⇄ hotspot ⇄ Wi-Fi networks. h/l move
  // within header actions, band pills, or DNS providers.
  property string focusSection: "dns"  // "header" | "portal" | "band" | "dns" | "hotspot" | "wifi"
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
  // China offers Alibaba's resolver in place of Cloudflare's and Google's
  // (docs/regions.md); the region comes with the DNS reading.
  property string region: "global"
  readonly property var dnsProviders: region === "cn" ? ["DHCP", "AliDNS", "Custom"] : ["DHCP", "Cloudflare", "Google", "Custom"]
  property int dnsIndex: 0
  // ["2.4", "5", ...], or empty when there is nothing to choose between.
  // Wi-Fi only: on Ethernet the band of a secondary radio is not what the
  // panel is describing.
  // `bandBusy` keeps the section mounted across the reconnect a band change
  // causes: `kind` stops being "wifi" for a second or two in the middle of it,
  // and without this the whole segment would vanish and rebuild itself.
  // Worth showing when there is a real choice, or when a pin is in force even
  // though only one band answers right now -- otherwise the Automatic switch
  // vanishes and the pin becomes unclearable from the panel.
  readonly property bool canSelectBand: (kind === "wifi" || bandBusy || switchingNetwork)
    && (bandAvailable.length > 1 || bandPinned)
  // While a change is in flight, show the state that was asked for rather than
  // the one still in force, so the row answers the click immediately instead of
  // after the reconnect. actionProc puts it back if the change failed.
  readonly property string bandEffective: pendingBand !== "" ? pendingBand : bandSelected
  readonly property bool bandPinned: bandEffective !== "auto"
  // Under Automatic there is nothing to pick, so the pills collapse away and
  // the header states the live band instead.
  readonly property bool bandPillsVisible: canSelectBand && bandPinned
  readonly property string bandSectionTitle: Model.bandSectionTitle(bandEffective, bandCurrent, Commons.I18n.t, Commons.I18n.formatNumber)
  readonly property bool bandBusy: pendingBand !== ""
  // The DNS pills show a choice the moment it's made, and fall back if it fails.
  readonly property string dnsEffective: pendingDnsProvider !== "" ? pendingDnsProvider : dnsProvider
  // The speed test needs an interface to test, so its hero action only
  // appears once there is one.
  readonly property bool canRunSpeedTest: !!info.iface
  property int bandIndex: 0
  // The band section has up to two cursor rows: the Automatic switch on the
  // header line, then the pills. Same shape as wifiActionFocused.
  property bool bandAutoFocused: true

  // --- Hotspot (AP-mode internet sharing) state from `omarchy-hotspot
  // status`. `hotspot` is the raw key/value map; the mirrors below make the
  // QML bindings readable. `hotspotBusy` covers an in-flight start/stop.
  property var hotspot: ({})
  property bool hotspotBusy: false
  property string hotspotActionKind: ""  // "start" | "stop" | "apply"
  property string hotspotSsid: ""
  property string hotspotPassword: ""
  // The band the AP is configured for. Empty until the first status poll
  // fills it from the card's capabilities (see Model.hotspotDefaultBand).
  property string hotspotBand: ""
  // AP bands the card reports (["2.4"], ["2.4", "5"], ...). `omarchy-hotspot`
  // derives them from `iw phy` band presence, which over-approximates AP
  // support, so this is a best-effort hint. The selector only appears when
  // there is more than one.
  property var hotspotBands: []
  // auto | always | never: whether joining devices are told to save data
  // (Model.hotspotSaveData). Prefilled from the profile like the band.
  property string hotspotSaveData: "auto"
  // wpa2 | mixed | wpa3: how joining devices authenticate
  // (Model.hotspotSecurity). Prefilled from the profile like the band.
  property string hotspotSecurity: "mixed"
  property string hotspotError: ""
  property string hotspotStatusError: ""
  // A save the running AP has not picked up (its firewall step or restart
  // did not finish): the saved name and password are not what is on air, so
  // the join QR is withheld and the panel says how to finish.
  readonly property bool hotspotRestartPending: hotspotActive && hotspot.pending === "1"
  readonly property string hotspotMessage: hotspotError !== "" ? hotspotError : (hotspotStatusError !== "" ? hotspotStatusError : (hotspotRestartPending ? Commons.I18n.t("network.hotspotRestartPending") : ""))
  // The credential fields hide behind a cog so the section stays compact.
  property bool hotspotSetupOpen: false
  // Reveal the passphrase in the setup dropdown (eye toggle).
  property bool hotspotPasswordVisible: false
  // Keyboard cursor row inside the hotspot section. 0=toggle 1=cog, and 2=QR
  // only while the AP is on air. The band selector is mouse-only.
  property int hotspotFocusIndex: 0
  // The status poll carries the saved profile's ssid/band/password. They
  // prefill the editable fields once per open; after that the poll must leave
  // them alone so it doesn't fight the user's typing and revert the values.
  property bool hotspotLoaded: false
  // The hotspot fields the user has changed since opening the panel, by name.
  // The first status read fills only the others, so a late read never
  // overwrites an edit, and an edit to one field never stops the rest from
  // loading what the profile holds now.
  property var hotspotEditedFields: ({})
  function markHotspotEdited(field) {
    var next = Object.assign({}, hotspotEditedFields)
    next[field] = true
    hotspotEditedFields = next
  }
  // The save-data choice the running AP started with. Saving a new one
  // while on air changes the profile, not the AP, so the notice that it waits
  // for the next start compares against this, not the saved value.
  property string hotspotSaveDataOnAir: ""
  property string hotspotSecurityOnAir: ""
  // As with save-data: the mode on air while the hotspot runs, the saved one
  // while it's off.
  readonly property string hotspotSecurityInEffect: hotspotActive && hotspotSecurityOnAir !== "" ? hotspotSecurityOnAir : Model.hotspotSecurity(hotspot)
  // The choice the pills show as filled: what is on air while the hotspot
  // runs, so a saved change doesn't look live before the next start; what the
  // profile holds while it's off.
  readonly property string hotspotSaveDataInEffect: hotspotActive && hotspotSaveDataOnAir !== "" ? hotspotSaveDataOnAir : Model.hotspotSaveData(hotspot)
  property bool hotspotRefreshPending: false
  property int hotspotStatusGeneration: 0
  readonly property string hotspotCommand: "omarchy-hotspot"
  readonly property bool hotspotAvailable: hotspot.ap_capable === "1"
  readonly property bool hotspotActive: hotspot.active === "1"
  // The hotspot's radio hides the station list of its own device: the scan
  // would show the AP's own SSID. A second adapter keeps its rows and its
  // connection controls.
  readonly property bool hotspotRadioTaken: hotspotActive && hotspot.iface !== "" && !!wifiDevice && hotspot.iface === wifiDevice.name
  readonly property bool hotspotConfigured: hotspot.configured === "1"
  // The AP runs on the Wi-Fi radio, so the internet it shares has to come
  // from somewhere else (ethernet / USB tether). When the default route still
  // rides the same Wi-Fi radio (or nothing at all), clients would get no
  // internet -- that is a warning, not a blocker.
  readonly property bool hotspotHasUpstream: hotspot.upstream !== "wifi" && hotspot.upstream !== "none" && hotspot.upstream !== ""
  readonly property var hotspotClients: Model.hotspotClients(hotspot)
  // Alias editing. The MAC identifies the client; the label itself is free text
  // and reaches the command over stdin, never argv.
  property string hotspotAliasMac: ""
  property string hotspotAliasDraft: ""
  property bool hotspotAliasBusy: false
  // Participant limit. The profile's shared DHCP range is the source of
  // truth, so the poll seeds this once per open exactly like the band and
  // then leaves the user's choice alone.
  property var hotspotLimitChoices: ["", "4", "8", "16"]
  property string hotspotMaxClients: ""
  readonly property bool hotspotFull: Model.hotspotAtCapacity(hotspot)
  // The limit the next start/apply will run with. An empty choice means
  // unlimited and is passed explicitly, so a stale default can never clear a
  // limit the profile still has.
  readonly property string hotspotLimitArgument: hotspotMaxClients === "" ? "unlimited" : hotspotMaxClients
  // Keyboard cycle is toggle / cog, plus QR only while the AP is on air
  // with the saved settings.
  readonly property int hotspotFocusMax: hotspotActive && !hotspotRestartPending ? 2 : 1
  onHotspotFocusMaxChanged: if (hotspotFocusIndex > hotspotFocusMax) hotspotFocusIndex = hotspotFocusMax

  onHotspotActiveChanged: {
    if (hotspotFocusIndex > hotspotFocusMax) hotspotFocusIndex = hotspotFocusMax
    syncHotspotClientModel()
  }

  // Connected clients as rows keyed by MAC. A status poll replaces
  // hotspotClients every two seconds; syncing in place keeps each row, and a
  // long label's scroll, alive across polls.
  ListModel { id: hotspotClientModel }
  onHotspotClientsChanged: syncHotspotClientModel()

  // The full client record behind a row, for naming it.
  function hotspotClientFor(mac) {
    for (var i = 0; i < hotspotClients.length; i++) {
      if (String(hotspotClients[i].mac || "").toLowerCase() === mac) return hotspotClients[i]
    }
    return { mac: mac }
  }

  function syncHotspotClientModel() {
    Model.syncKeyedRows(hotspotClientModel, hotspotActive ? Model.hotspotClientRows(hotspotClients, Commons.I18n.formatNumber) : [], "mac")
  }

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
    function toggleHotspot() { root.toggleHotspot() }
    function openHotspotSetup() { root.openHotspotSetup() }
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
  // at the root; items never read containsMouse for visuals. See
  // CursorSurface for the shared chrome shared by rows and pills.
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
      refreshHotspot()
      hotspotFocusIndex = 0
      hotspotLoaded = false
      hotspotEditedFields = ({})
      resetHotspotErrors()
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
      prevSampleTime = 0
      downloadRate = 0
      uploadRate = 0
      pingIface = ""
      routerPingSamples = []
      internetPingSamples = []
      routerPingLatency = -1
      internetPingLatency = -1
      internetPingPacketLoss = 0
      // Quickshell's WifiDevice.scannerEnabled write is synchronous on D-Bus
      // (~80-100ms), so wait for KeyboardPanel's close fade to finish
      // (panel.onVisibleChanged) before releasing it; release now only if the
      // panel is already hidden.
      if (!panel.visible) releaseScanner()
    }
  }

  // When the passphrase prompt closes (Esc / Cancel / success) restore
  // focus to the keyCatcher so j/k/Enter resume working without a click.
  // The KeyboardPanel's focusTarget covers initial popup-open; this handles
  // the inline-editor case where focus was handed off to a child.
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
    // Only act on a row that still resolves. disconnect() falls back to
    // connectedWifiNetwork when handed null, so a row left stale by scan churn
    // would otherwise tear down whatever is connected now instead.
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
    // AvailableConnections, and Quickshell only builds known networks from
    // that list. An OWE transition-mode network does this between scans: the
    // in-use access point carries the hidden "_owetm_" SSID, so the profile
    // for the open SSID looks out of range even while it is connected. Trust
    // the device's own state then instead of flickering to disconnected.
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

  // Switching Wi-Fi networks always passes through a non-"wifi" kind (both the
  // device and the old network drop out of the connected state while the new
  // profile activates), so this also covers a change of network.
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
      // The link changed mid-read and the restarted poll skipped while this
      // one was running; read again now instead of a full interval later.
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
  }, connectivityChecksEnabled, limitedSettled)
  // A network switch passes through Limited for a fraction of a second while
  // NetworkManager's first probe is in flight. Wait that out rather than flash
  // the outage warning on every connect.
  readonly property bool nativeLimited: Networking.connectivity === NetworkConnectivity.Limited
  property bool limitedSettled: false
  onNativeLimitedChanged: if (!nativeLimited) limitedSettled = false
  Timer {
    id: limitedSettle
    interval: 3000
    running: root.nativeLimited
    onTriggered: root.limitedSettled = true
  }
  readonly property bool hasCaptivePortal: connectivity === "portal"
  readonly property bool restricted: hasCaptivePortal || connectivity === "limited"
  readonly property string icon: Model.connectionIcon(kind, signalStrength, connectivity)
  // Keyed on the device rather than the SSID: on an OWE transition-mode
  // network the listed network comes and goes with every scan while the link
  // stays up, and a real network switch already passes through "disconnected".
  readonly property string connectionKey: kind === "wifi" && wifiDevice
    ? kind + ":" + wifiDevice.name
    : (kind === "ethernet" && wiredDevice ? kind + ":" + wiredDevice.name : "")

  onConnectionKeyChanged: Qt.callLater(checkConnectivity)
  onConnectivityChecksEnabledChanged: Qt.callLater(checkConnectivity)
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
    // Explicit user action only. argv (not a shell string), and a fixed HTTP
    // URL: let the browser handle the redirect without trusting portal input.
    // The command pauses a Tailscale exit node and re-checks quickly until the
    // sign-in completes.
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

  // The share card is its own panel plugin (omarchy.wifiqr) so a replacement
  // design can take it over; summon() routes to whichever implementation is
  // enabled. The panel's own button pins the interface it is showing. The
  // IPC route forces self-detection instead: details polling stops while the
  // panel is closed, so its cached interface can be stale.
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
    if (scanWifi === undefined) scanWifi = false
    if (!detailsProc.running) detailsProc.running = true
    if (!dnsProc.running) {
      dnsProc.command = ["bash", "-c", root.dnsCommand("") + "; omarchy-region"]
      dnsProc.running = true
    }
    if (!bandProc.running) {
      bandProc.command = ["omarchy-network-band"]
      bandProc.running = true
    }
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

  function formatHeaderSpeed(mbps) {
    return Model.formatHeaderSpeed(mbps, Commons.I18n.formatNumber)
  }

  function formatHeaderFreq(mhz) {
    return Model.formatHeaderFreq(mhz, Commons.I18n.formatNumber)
  }

  function headerDetail() {
    return Model.headerDetail(info, Commons.I18n.formatNumber)
  }

  function updateDetails(raw) {
    var next = Model.parseKeyValue(raw)

    // A band change tears the link down and brings it back, and the status
    // command reports nothing at all while there is no route. Publishing that
    // would blank every stat and unmount the whole section mid-toggle, so the
    // last good sample stands until the reconnect settles. A real disconnect is
    // still reported, because nothing is in flight then.
    if (bandBusy && !next.iface) return

    info = next
    updateThroughput(next)
    updatePingLatency(next)
  }

  function updateThroughput(next) {
    var state = Model.throughputState({
      prevIface: prevIface,
      prevRxBytes: prevRxBytes,
      prevTxBytes: prevTxBytes,
      prevSampleTime: prevSampleTime,
      downloadRate: downloadRate,
      uploadRate: uploadRate
    }, next, Date.now() / 1000)

    prevIface = state.prevIface
    prevRxBytes = state.prevRxBytes
    prevTxBytes = state.prevTxBytes
    prevSampleTime = state.prevSampleTime
    downloadRate = state.downloadRate
    uploadRate = state.uploadRate
  }

  function updatePingLatency(next) {
    var state = Model.pingLatencyState({
      pingIface: pingIface,
      routerPingSamples: routerPingSamples,
      internetPingSamples: internetPingSamples
    }, next, pingHistoryWindow, pingAverageWindow)

    pingIface = state.pingIface
    routerPingSamples = state.routerPingSamples
    internetPingSamples = state.internetPingSamples
    routerPingLatency = state.routerPingLatency
    internetPingLatency = state.internetPingLatency
    internetPingPacketLoss = state.internetPingPacketLoss
  }

  function formatBytes(bytes) {
    return Model.formatBytes(bytes, Commons.I18n.formatNumber)
  }

  function formatRate(bytesPerSec) {
    return Model.formatRate(bytesPerSec, Commons.I18n.formatNumber)
  }

  function formatPingLatency(ms) {
    return Model.formatPingLatency(ms, hasInternetPing, Commons.I18n.t, Commons.I18n.formatNumber)
  }

  function formatPacketLoss(percent) {
    return Model.formatPacketLoss(percent, hasInternetPing, Commons.I18n.formatNumber)
  }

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
    // While the hotspot borrows this radio, the station list is meaningless
    // -- it would even surface the AP's own SSID. Drop the section only for
    // the radio hosting the AP; a second adapter keeps its upstream list.
    // The existing onWifiNetworksChanged bounce moves the cursor back to DNS.
    if (hotspotRadioTaken) nets = []
    // A new model rebuilds every delegate, which takes focus from a passphrase
    // being typed, so identical rows are left in place.
    if (JSON.stringify(nets) === JSON.stringify(wifiNetworks)) return
    var selected = wifiNetworks[selectedIndex]
    cursorSsid = selected ? selected.ssid : null
    wifiNetworks = nets
  }

  function wifiSectionTitle(index) {
    return Model.wifiSectionTitle(wifiNetworks, index, Commons.I18n.t)
  }

  function wifiIconFor(strength) {
    return Model.wifiIconFor(strength)
  }

  // The provider on the first line, the region on the second.
  function updateDns(raw) {
    var lines = String(raw || "").trim().split("\n")
    dnsProvider = lines[0].trim() || "DHCP"
    region = (lines[1] || "").trim() || "global"
  }

  function updateBand(raw) {
    var status = Model.parseBandStatus(raw)

    // Mid-reconnect there is no connected station, so the command reports
    // nothing. Publishing that would empty the option list and unmount the
    // section on every toggle -- same guard as updateDetails.
    if ((bandBusy || switchingNetwork) && status.available.length === 0) return

    bandCurrent = status.band
    bandSelected = status.selected
    bandAvailable = status.available
  }

  // Pinning a band reassociates, but the panel deliberately stays open: the
  // reconnect is the thing you want to watch, and the details rows above
  // report it as it happens.
  function setBand(band) {
    if (!band || actionProc.running) return

    root.pendingBand = band
    actionProc.command = ["omarchy-network-wifi", "band", band]
    actionProc.running = true
  }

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

  function dnsCommand(provider) {
    var command = "omarchy-dns"
    if (provider) command += " " + Util.shellQuote(provider)
    return command
  }

  function setDns(provider) {
    if (!root.bar || !provider || actionProc.running) return

    if (provider === "Custom") {
      var launcher = "omarchy-launch-floating-terminal-with-presentation"
      root.bar.run(launcher + " " + Util.shellQuote(root.dnsCommand(provider)))
      root.close()
      return
    }

    // The panel stays open, so the choice can be seen taking hold and another
    // tried without reopening it.
    root.pendingDnsProvider = provider
    actionProc.command = ["bash", "-c", root.dnsCommand(provider)]
    actionProc.running = true
  }

  function requiresCredentials(security) {
    return Model.requiresCredentials(security, WifiSecurityType.Open, WifiSecurityType.Owe)
  }

  function openPasswordPrompt(ssid) {
    if (passwordSsid !== ssid) {
      passwordText = ""
      identityText = ""
    }
    passwordSsid = ssid
  }

  function networkForSsid(ssid) {
    var networks = wifiNetworkObjects || []
    for (var i = 0; i < networks.length; i++) {
      if (networks[i] && networks[i].name === ssid) return networks[i]
    }
    return null
  }

  function wifiIndexForSsid(ssid) {
    for (var i = 0; i < wifiNetworks.length; i++) {
      if (wifiNetworks[i] && wifiNetworks[i].ssid === ssid) return i
    }
    return -1
  }

  function runNetworkAction(kind, network, callback) {
    if (actionKind !== "" || wifiAction.running || !network) return
    var ssid = network.name || ""
    actionSsid = ssid
    switchingNetwork = kind === "connect" && root.kind !== "disconnected"
    switchHeldQr = switchingNetwork && canShareWifi
    switchHeldSpeed = switchingNetwork && canRunSpeedTest
    actionKind = kind
    failureSsid = ""
    failureReason = ""
    // Already in the asked-for state: no-op without spawning the CLI.
    checkActionCompletion(network)
    if (actionKind === "") return
    callback(network)
    // Safety net: if neither NM nor the CLI settles the action, clear the busy
    // state so the row doesn't get stuck on "Connecting…" / "Disconnecting…" forever.
    actionTimeout.restart()
  }

  function clearNetworkAction() {
    actionTimeout.stop()
    actionCancelFallback.stop()
    wifiActionFailDelay.stop()
    wifiAction.timedOut = false
    if (actionKind === "connect" && passwordSsid === actionSsid) passwordSsid = ""
    failureSsid = ""
    failureReason = ""
    actionSsid = ""
    actionKind = ""
    refresh()
  }

  function failNetworkAction(network, reason) {
    if (!network || actionKind === "" || actionSsid !== (network.name || "")) return
    actionTimeout.stop()
    actionCancelFallback.stop()
    wifiActionFailDelay.stop()
    wifiAction.timedOut = false
    failureSsid = actionSsid
    failureKind = actionKind
    failureReason = networkFailureReason(reason, requiresCredentials(network.security))
    actionSsid = ""
    actionKind = ""
    refresh()
  }

  function networkFailureReason(reason, needsCredentials) {
    return Model.networkFailureReason(reason, needsCredentials, connectionFailReasons, Commons.I18n.t)
  }

  function shouldRepromptPassphrase(reason, needsCredentials) {
    return Model.shouldRepromptPassphrase(reason, needsCredentials, connectionFailReasons)
  }

  function checkActionCompletion(network) {
    if (!network) return
    var settled = network.connected && !network.stateChanging
    // A prompt only opens for a network that is not connected, so once it is
    // there is nothing left to ask, whether or not its error is still showing.
    if (settled && passwordSsid !== "" && passwordSsid === (network.name || "")) passwordSsid = ""
    // NetworkManager can connect a network on its own after a panel connect to
    // it failed; only a failed connect, since a timed-out disconnect stays connected.
    if (settled && failureKind === "connect" && failureReason !== "" && failureSsid === (network.name || "")) {
      failureSsid = ""
      failureReason = ""
    }
    if (actionKind === "" || actionSsid !== (network.name || "")) return
    if (actionKind === "connect" && network.connected) clearNetworkAction()
    else if (actionKind === "disconnect" && !network.connected && !network.stateChanging) clearNetworkAction()
    else if (actionKind === "forget" && !network.known && !network.stateChanging) clearNetworkAction()
  }

  function runWifiCli(ssid, command, secret) {
    wifiAction.targetSsid = ssid
    wifiAction.sendSecret = secret !== undefined
    wifiAction.secret = secret !== undefined ? secret : ""
    wifiAction.timedOut = false
    wifiAction.command = command
    wifiAction.running = true
  }

  function wifiConnectCommand(ssid, extraArgs) {
    var cmd = ["omarchy-network-wifi", "connect"]
    if (extraArgs) {
      for (var i = 0; i < extraArgs.length; i++) cmd.push(extraArgs[i])
    }
    if (wifiDevice && wifiDevice.name) {
      cmd.push("--interface")
      cmd.push(wifiDevice.name)
    }
    cmd.push("--")
    cmd.push(ssid)
    return cmd
  }

  function connectDirectly(ssid) {
    runNetworkAction("connect", networkForSsid(ssid), function(network) {
      runWifiCli(network.name || ssid, wifiConnectCommand(network.name || ssid))
    })
  }

  function connectWithPassphrase(ssid, passphrase) {
    runNetworkAction("connect", networkForSsid(ssid), function(network) {
      runWifiCli(network.name || ssid, wifiConnectCommand(network.name || ssid, ["--password-stdin"]), passphrase)
    })
  }

  function connectEnterprise(ssid, identity, passphrase) {
    runNetworkAction("connect", networkForSsid(ssid), function(network) {
      runWifiCli(
        network.name || ssid,
        wifiConnectCommand(network.name || ssid, ["--identity", identity, "--password-stdin"]),
        passphrase
      )
    })
  }

  // Runs Wi-Fi connect/disconnect/forget actions through `omarchy-network-wifi`.
  // Passphrases travel over stdin, never argv.
  Process {
    id: wifiAction
    property string targetSsid: ""
    property string secret: ""
    property bool sendSecret: false
    property bool timedOut: false
    stdinEnabled: true
    stderr: StdioCollector { id: wifiActionStderr; waitForEnd: true }
    onStarted: {
      if (sendSecret) write(secret + "\n")
      secret = ""
      sendSecret = false
    }
    onExited: function(exitCode) {
      var ssid = targetSsid
      var wasTimedOut = timedOut
      var errText = String(wifiActionStderr.text || "").trim()
      targetSsid = ""
      secret = ""
      sendSecret = false
      timedOut = false
      if (wasTimedOut) {
        actionCancelFallback.stop()
        root.finishActionTimeout()
        return
      }
      if (exitCode !== 0 && root.actionKind !== "" && root.actionSsid === ssid) {
        // Give NetworkManager's own connectionFailed signal a short head start
        // so specific reasons (Wrong password, reprompt) win over a generic fallback.
        wifiActionFailDelay.failedSsid = ssid
        wifiActionFailDelay.failedReason = errText.indexOf("Secrets were required") >= 0
          ? root.connectionFailReasons.NoSecrets
          : -1
        wifiActionFailDelay.restart()
      }
    }
  }

  Timer {
    id: wifiActionFailDelay
    property string failedSsid: ""
    property int failedReason: -1
    interval: 750
    repeat: false
    onTriggered: {
      if (root.actionKind === "" || root.actionSsid !== failedSsid) return
      var net = root.networkForSsid(failedSsid)
      var reason = failedReason
      if (net) {
        var ours = root.actionKind === "connect"
        root.failNetworkAction(net, reason)
        if (ours && root.shouldRepromptPassphrase(reason, root.requiresCredentials(net.security)))
          root.openPasswordPrompt(failedSsid)
      } else {
        actionTimeout.stop()
        root.failureSsid = failedSsid
        root.failureKind = root.actionKind
        root.failureReason = root.networkFailureReason(reason, false)
        root.actionSsid = ""
        root.actionKind = ""
        root.refresh()
      }
    }
  }

  function disconnect(network) {
    runNetworkAction("disconnect", network || connectedWifiNetwork, function(net) {
      var cmd = wifiDevice && wifiDevice.name
        ? ["omarchy-network-wifi", "disconnect", "--", wifiDevice.name]
        : ["omarchy-network-wifi", "disconnect"]
      runWifiCli(net.name || "", cmd)
    })
  }

  // Disconnect from a row's SSID. Rows are primitive snapshots that can outlive
  // their WifiNetwork, and disconnect()'s null fallback targets whatever is
  // connected now, so a stale row must do nothing rather than hit an unrelated
  // network. Callers that mean "drop the current connection" call disconnect().
  function disconnectRow(ssid) {
    var network = networkForSsid(ssid)
    if (network) disconnect(network)
  }

  function forget(net) {
    runNetworkAction("forget", net ? networkForSsid(net.ssid) : null, function(network) {
      runWifiCli(network.name || "", ["omarchy-network-wifi", "forget", "--ssid", "--", network.name])
    })
  }

  // --- Hotspot (AP mode) actions ---

  function resetHotspotErrors() {
    hotspotError = ""
    hotspotStatusError = ""
  }

  // A poll never discards a status run already in flight; it just lets that
  // run publish. Only a refresh after an action marks the in-flight result
  // stale, since it may describe the state from before the action.
  function refreshHotspot(discardRunning) {
    if (hotspotProc.running) {
      if (discardRunning) hotspotRefreshPending = true
      return
    }
    hotspotRefreshPending = false
    hotspotStatusGeneration++
    hotspotProc.command = [hotspotCommand, "status"]
    hotspotProc.runGeneration = hotspotStatusGeneration
    hotspotProc.running = true
  }

  function completeHotspotStatus(run, raw, exitCode, errorOutput) {
    if (run !== hotspotStatusGeneration) return
    if (hotspotRefreshPending) {
      hotspotRefreshPending = false
      refreshHotspot()
      return
    }
    updateHotspot(raw, exitCode, errorOutput)
  }

  // One whole sentence per action, since other languages don't build these
  // from a verb. Without a reason the message is the bare failure; an empty
  // reason (stderr said nothing) points at the diagnose command instead.
  function hotspotActionFailure(kind, reason) {
    var diagnose = "omarchy hotspot diagnose"
    if (kind === "stop") {
      if (reason === undefined) return Commons.I18n.t("network.hotspotStopFailed")
      return reason !== "" ? Commons.I18n.t("network.hotspotStopFailedReason").arg(reason)
        : Commons.I18n.t("network.hotspotStopFailedDiagnose").arg(diagnose)
    }
    if (kind === "apply") {
      if (reason === undefined) return Commons.I18n.t("network.hotspotApplyFailed")
      return reason !== "" ? Commons.I18n.t("network.hotspotApplyFailedReason").arg(reason)
        : Commons.I18n.t("network.hotspotApplyFailedDiagnose").arg(diagnose)
    }
    if (reason === undefined) return Commons.I18n.t("network.hotspotStartFailed")
    return reason !== "" ? Commons.I18n.t("network.hotspotStartFailedReason").arg(reason)
      : Commons.I18n.t("network.hotspotStartFailedDiagnose").arg(diagnose)
  }

  function updateHotspot(raw, exitCode, errorOutput) {
    var output = String(raw || "").trim()
    if (exitCode !== 0 || output === "") {
      var reason = String(errorOutput || "").replace(/\s+/g, " ").trim().slice(0, 500)
      if (reason !== "") hotspotStatusError = Commons.I18n.t("network.hotspotStatusFailedReason").arg(reason)
      else if (exitCode !== 0) hotspotStatusError = Commons.I18n.t("network.hotspotStatusFailed")
      else hotspotStatusError = Commons.I18n.t("network.hotspotStatusEmpty")
      return
    }
    hotspotStatusError = ""
    var next = Model.parseHotspotStatus(output)
    if (next.ap_capable !== "1" && hotspot.ap_capable === "1") next.ap_capable = "1"
    var wasActive = hotspot.active === "1"
    hotspot = next
    // What is on air comes from the applied connection when status can read
    // it, so a restart this panel didn't see is still right. Otherwise the
    // panel keeps what it saw the hotspot come on air with.
    var saveDataOnAir = Model.hotspotSaveDataOnAir(next)
    var securityOnAir = Model.hotspotSecurityOnAir(next)
    if (next.active !== "1") {
      hotspotSaveDataOnAir = ""
      hotspotSecurityOnAir = ""
    } else {
      if (saveDataOnAir !== "") hotspotSaveDataOnAir = saveDataOnAir
      else if (!wasActive || hotspotSaveDataOnAir === "") hotspotSaveDataOnAir = Model.hotspotSaveData(next)
      if (securityOnAir !== "") hotspotSecurityOnAir = securityOnAir
      else if (!wasActive || hotspotSecurityOnAir === "") hotspotSecurityOnAir = Model.hotspotSecurity(next)
    }
    var bands = Model.hotspotBands(next)
    if (bands.length > 0 && hotspotBands.join(",") !== bands.join(",")) hotspotBands = bands
    if (!hotspotLoaded) {
      hotspotLoaded = true
      if (!hotspotEditedFields.ssid && next.ssid) hotspotSsid = next.ssid
      if (!hotspotEditedFields.password && next.password) hotspotPassword = next.password
      if (!hotspotEditedFields.band) hotspotBand = Model.hotspotDefaultBand(next)
      if (!hotspotEditedFields.saveData) hotspotSaveData = Model.hotspotSaveData(next)
      if (!hotspotEditedFields.security) hotspotSecurity = Model.hotspotSecurity(next)
      if (!hotspotEditedFields.limit) hotspotMaxClients = Model.hotspotMaxClients(next)
    }
    if ((next.active === "1") !== wasActive) syncWifiNetworks()
  }

  // Start and Save send the whole draft. A reopen keeps the last draft until
  // the first status read refreshes it, so acting before then would send
  // settings changed elsewhere (the CLI, another session) back as stale ones.
  function startHotspot() {
    if (hotspotBusy || !hotspotLoaded) return
    var err = Model.hotspotCredentialsError(hotspotSsid, hotspotPassword, Commons.I18n.t)
    if (err !== "") { hotspotError = err; return }
    hotspotActionKind = "start"
    hotspotBusy = true
    hotspotError = ""
    hotspotActionProc.secret = hotspotPassword
    // Options first, then `--`, so a name starting with a dash stays a name.
    hotspotActionProc.command = [hotspotCommand, "start", "--save-data=" + hotspotSaveData, "--security=" + hotspotSecurity, "--", hotspotSsid.trim(), hotspotBand, hotspotLimitArgument]
    hotspotActionProc.running = true
  }

  function stopHotspot() {
    if (hotspotBusy) return
    hotspotActionKind = "stop"
    hotspotBusy = true
    hotspotError = ""
    hotspotActionProc.command = [hotspotCommand, "stop"]
    hotspotActionProc.running = true
  }

  function toggleHotspot() {
    if (hotspotActive) stopHotspot()
    else startHotspot()
  }

  function toggleHotspotSetup() {
    hotspotSetupOpen = !hotspotSetupOpen
  }

  // Opens the panel with the credential box (SSID / password / band) already
  // unfolded and the hotspot section focused. Used by the setup menu entry.
  function openHotspotSetup() {
    open()
    hotspotSetupOpen = true
    focusHotspot()
  }

  // Apply writes the editable credentials into the NetworkManager profile
  // without starting the AP, so edits survive restarts on their own. The
  // profile is the single source of truth; no plaintext copy is kept.
  function applyHotspot() {
    if (hotspotBusy || !hotspotLoaded) return
    var err = Model.hotspotCredentialsError(hotspotSsid, hotspotPassword, Commons.I18n.t)
    if (err !== "") { hotspotError = err; return }
    hotspotActionKind = "apply"
    hotspotBusy = true
    hotspotError = ""
    hotspotActionProc.secret = hotspotPassword
    hotspotActionProc.command = [hotspotCommand, "apply", "--save-data=" + hotspotSaveData, "--security=" + hotspotSecurity, "--", hotspotSsid.trim(), hotspotBand, hotspotLimitArgument]
    hotspotActionProc.running = true
  }

  function beginHotspotAlias(client) {
    if (hotspotAliasBusy) return
    hotspotAliasMac = String((client || {}).mac || "")
    hotspotAliasDraft = String((client || {}).alias || "")
    hotspotError = ""
  }

  function cancelHotspotAlias() {
    hotspotAliasMac = ""
    hotspotAliasDraft = ""
  }

  function saveHotspotAlias() {
    if (hotspotAliasBusy) return
    if (hotspotAliasMac === "") return
    var label = hotspotAliasDraft.trim()
    if (label.length > 64 || /[\u0000-\u001f\u007f]/.test(label)) {
      hotspotError = Commons.I18n.t("network.clientNameInvalid").arg(Commons.I18n.formatNumber(1)).arg(Commons.I18n.formatNumber(64))
      return
    }
    if (label === "") {
      removeHotspotAlias()
      return
    }
    hotspotAliasBusy = true
    hotspotError = ""
    hotspotAliasProc.secret = label
    hotspotAliasProc.command = [hotspotCommand, "alias-set", hotspotAliasMac]
    hotspotAliasProc.running = true
  }

  function removeHotspotAlias() {
    if (hotspotAliasBusy) return
    if (hotspotAliasMac === "") return
    hotspotAliasBusy = true
    hotspotError = ""
    hotspotAliasProc.secret = ""
    hotspotAliasProc.command = [hotspotCommand, "alias-remove", hotspotAliasMac]
    hotspotAliasProc.running = true
  }

  function generateHotspotPassword() {
    if (hotspotPasswordProc.running) return
    // The secret comes from omarchy-hotspot over /dev/urandom, never from
    // Math.random(): a WPA2 pre-shared key must not be predictable.
    hotspotPasswordProc.command = [hotspotCommand, "generate-password"]
    hotspotPasswordProc.running = true
  }

  function focusHotspot() {
    if (!hotspotAvailable) return
    cursorActive = true
    focusSection = "hotspot"
    hotspotFocusIndex = 0
  }

  function activateHotspot() {
    if (hotspotFocusIndex === 0) toggleHotspot()
    else if (hotspotFocusIndex === 1) toggleHotspotSetup()
    else if (hotspotFocusIndex === 2) summonHotspotQr()
  }

  function summonHotspotQr() {
    // Same floating card the hero's Wi-Fi QR button opens, aimed at the
    // hotspot's interface. The wifiqr plugin reads the active connection on
    // that interface, so the card shows the hotspot's join QR while it runs.
    // Hidden while the AP is down: the same iface would otherwise QR the
    // station network the radio is joined to.
    if (!hotspotActive || hotspotRestartPending) return
    controller.hide()
    cancelPasswordPrompt()
    var payload = {}
    if (hotspot.iface) payload.iface = hotspot.iface
    if (hotspotSsid) payload.ssid = hotspotSsid
    bar.shell.summon("omarchy.wifiqr", JSON.stringify(payload))
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Component.onCompleted: refresh()

  // Pulls everything we want about the active route's interface in one shot.
  Process {
    id: detailsProc
    command: ["omarchy-network-status", "--verbose"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.updateDetails(text)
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

  Process {
    id: dnsProc
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.updateDns(text)
    }
  }

  Process {
    id: bandProc
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.updateBand(text)
    }
  }

  // Slower than detailsPoll on purpose: this shells out to nmcli several times,
  // and band availability only moves when a scan turns up a new BSSID.
  Timer {
    id: bandPoll
    interval: 4000
    repeat: true
    running: root.opened
    onTriggered: {
      if (bandProc.running) return
      bandProc.command = ["omarchy-network-band"]
      bandProc.running = true
    }
  }

  // Action runner for DNS provider and Wi-Fi band changes.
  Process {
    id: actionProc
    stdout: StdioCollector { id: actionStdout; waitForEnd: true }
    stderr: StdioCollector { id: actionStderr; waitForEnd: true }
    onExited: function(exitCode) {
      if (root.pendingDnsProvider !== "") {
        if (exitCode === 0) root.dnsProvider = root.pendingDnsProvider
        root.pendingDnsProvider = ""
      }
      if (root.pendingBand !== "") {
        // A refused or reverted pin leaves bandSelected alone, so the pills
        // keep showing what is actually in force rather than what was asked.
        if (exitCode === 0) root.bandSelected = root.pendingBand
        root.pendingBand = ""
        // The panel stayed open through the reconnect, so pull fresh state now
        // instead of leaving stale readings until the next poll tick.
        root.refresh()
      }
    }
  }

  // Poll details while the panel is open so the IP/route header catches up
  // as soon as NetworkManager finishes activating a connection.
  Timer {
    id: detailsPoll
    interval: 1500
    repeat: true
    running: root.opened
    onTriggered: if (!detailsProc.running) detailsProc.running = true
  }

  // Hotspot state poll. Status read is cheap (nmcli + iw), so 2s keeps the
  // toggle, client count and QR in step with reality while the panel is open.
  Timer {
    id: hotspotPoll
    interval: 2000
    repeat: true
    running: root.opened
    onTriggered: root.refreshHotspot()
  }

  Process {
    id: hotspotProc
    property int runGeneration: 0
    stdout: StdioCollector { id: hotspotStatusOut; waitForEnd: true }
    stderr: StdioCollector { id: hotspotStatusErr; waitForEnd: true }
    onExited: function(exitCode) {
      const run = hotspotProc.runGeneration
      const raw = hotspotStatusOut.text
      const errorOutput = hotspotStatusErr.text
      Qt.callLater(function() {
        root.completeHotspotStatus(run, raw, exitCode, errorOutput)
      })
    }
  }

  // Fill the editable password field with a fresh secret from omarchy-hotspot
  // (see generateHotspotPassword). The command prints only the 10-char key.
  Process {
    id: hotspotPasswordProc
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var pw = String(text || "").replace(/\s+/g, "").trim()
        if (pw !== "") {
          root.markHotspotEdited("password")
          root.hotspotPassword = pw
        }
      }
    }
  }

  // Start/stop/apply runner. The passphrase travels over stdin for `start`
  // and `apply`, never argv (see omarchy-hotspot). onExited refreshes both
  // the hotspot state and the hero/connection rows, since switching the radio
  // to AP changes them.
  // Alias writes are their own process: the hotspot toggle must stay usable
  // while a rename is in flight, and the draft text belongs to this editor.
  Process {
    id: hotspotAliasProc
    property string secret: ""
    stdinEnabled: true
    stdout: StdioCollector { waitForEnd: true }
    stderr: StdioCollector { id: hotspotAliasErr; waitForEnd: true }
    onStarted: {
      if (secret !== "") {
        write(secret + "\n")
        secret = ""
      }
    }
    onExited: function(exitCode) {
      root.hotspotAliasBusy = false
      if (exitCode !== 0) {
        root.hotspotError = Commons.I18n.t("network.clientNameSaveFailed")
        Qt.callLater(function() {
          var reason = String(hotspotAliasErr.text || "").replace(/\s+/g, " ").trim().slice(0, 500)
          if (reason !== "") root.hotspotError = reason
        })
        return
      }
      root.hotspotAliasMac = ""
      root.hotspotAliasDraft = ""
      root.refreshHotspot()
    }
  }

  Process {
    id: hotspotActionProc
    property string secret: ""
    stdinEnabled: true
    stdout: StdioCollector { waitForEnd: true }
    stderr: StdioCollector { id: hotspotErr; waitForEnd: true }
    onStarted: {
      if (secret !== "") {
        write(secret + "\n")
        secret = ""
      }
    }
    onExited: function(exitCode) {
      root.hotspotBusy = false
      if (exitCode !== 0) {
        var kind = root.hotspotActionKind
        root.hotspotError = root.hotspotActionFailure(kind)
        // stderr may still be draining when the process exits, so read it
        // after the event loop settles and surface the command's own reason
        // (missing dnsmasq, unsupported band, ...) instead of a generic line.
        Qt.callLater(function() {
          var reason = String(hotspotErr.text || "").replace(/\s+/g, " ").trim()
          root.hotspotError = root.hotspotActionFailure(kind, reason)
        })
      }
      root.hotspotActionKind = ""
      Qt.callLater(function() {
        root.refreshHotspot(true)
        root.refresh()
      })
    }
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

  function finishActionTimeout() {
    if (!root.actionKind) return
    var reason
    if (root.actionKind === "connect") reason = Commons.I18n.t("network.timedOutConnecting")
    else if (root.actionKind === "disconnect") reason = Commons.I18n.t("network.timedOutDisconnecting")
    else reason = Commons.I18n.t("network.timedOutForgetting")
    root.failureSsid = root.actionSsid
    root.failureKind = root.actionKind
    root.failureReason = reason
    root.actionSsid = ""
    root.actionKind = ""
    root.refresh()
  }

  Timer {
    id: actionTimeout
    // Must outlast both NetworkManager's 25s supplicant timeout and
    // omarchy-network-wifi's 28s nmcli wait + cleanup so the CLI settles and
    // rolls back on its own; if this fires while wifiAction is still running,
    // signal SIGTERM and wait for cleanup to exit before releasing the action.
    interval: 35000
    repeat: false
    onTriggered: {
      if (!root.actionKind) return
      wifiActionFailDelay.stop()
      if (wifiAction.running) {
        wifiAction.timedOut = true
        wifiAction.signal(15)
        actionCancelFallback.restart()
        return
      }
      root.finishActionTimeout()
    }
  }

  Timer {
    id: actionCancelFallback
    interval: 8000
    repeat: false
    onTriggered: {
      wifiAction.timedOut = false
      wifiAction.running = false
      root.finishActionTimeout()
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
      // open() is enough: onOpenedChanged runs refresh(true), which defers the
      // PHY scan past the first frame. The bare refresh() that used to follow
      // took the no-scan branch and set scannerEnabled synchronously, undoing
      // that deferral and stalling the open on NetworkManager's AP flood.
      else root.open()
    }
  }

  // Keyboard-driven popup anchored to the bar widget icon. The shared
  // KeyboardPanel handles the layer-shell PanelWindow scaffolding
  // (focus priming on open, screen binding, anchored-to-icon positioning,
  // outside-click via an overlay MouseArea + Region mask that lets the bar
  // remain clickable, fade animation, popout coordination). What stays
  // here is the wifi-specific UI inside.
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
      property alias heroMeta: heroMeta
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      // Freeze the cursor model while the inline password prompt is open;
      // the TextField inside owns input until Esc/Enter/Cancel. The hotspot
      // fields own it while focused, or letters like j/k/x and Space would
      // move the cursor instead of reaching the field.
      blocked: root.passwordSsid !== "" || hotspotSsidField.activeFocus || hotspotPwField.activeFocus
        || hotspotAliasField.activeFocus

      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) {
          root.cursorActive = true
          if (dy >= 0) return
        }
        if (dy !== 0) {
          // Hidden sections drop out of the keyboard chain entirely.
          if (root.focusSection === "header") {
            if (dy > 0) {
              if (root.hasCaptivePortal) {
                root.focusSection = "portal"
              } else if (root.canSelectBand) {
                root.focusSection = "band"
                root.bandAutoFocused = true
              } else {
                root.focusSection = "dns"
              }
            }
          } else if (root.focusSection === "portal") {
            if (dy < 0 && root.headerActionCount > 0) {
              root.focusSection = "header"
              root.headerIndex = 0
            } else if (dy > 0) {
              root.focusSection = root.canSelectBand ? "band" : "dns"
              root.bandAutoFocused = true
            }
          } else if (root.focusSection === "band") {
            // Automatic on the header line, then the pills -- which collapse
            // away under Automatic, leaving a single row to walk.
            if (dy < 0) {
              if (!root.bandAutoFocused) {
                root.bandAutoFocused = true
              } else if (root.hasCaptivePortal) {
                root.focusSection = "portal"
              } else if (root.headerActionCount > 0) {
                root.focusSection = "header"
                root.headerIndex = 0
              }
            } else if (root.bandAutoFocused && root.bandPillsVisible) {
              root.bandAutoFocused = false
            } else {
              root.focusSection = "dns"
            }
          } else if (root.focusSection === "dns") {
            // k from DNS moves up into the band section when it's on screen,
            // then the disconnect button; otherwise stays put. j drops into
            // the hotspot section if there is one, else the wifi list.
            if (dy < 0) {
              if (root.canSelectBand) {
                root.focusSection = "band"
                root.bandAutoFocused = !root.bandPillsVisible
              } else if (root.hasCaptivePortal) {
                root.focusSection = "portal"
              } else if (root.headerActionCount > 0) {
                root.focusSection = "header"
                root.headerIndex = 0
              }
            } else if (root.hotspotAvailable) {
              root.focusSection = "hotspot"
              root.hotspotFocusIndex = 0
            } else if (root.wifiNetworks.length > 0) {
              root.focusSection = "wifi"
              if (root.selectedIndex < 0) root.selectedIndex = 0
            }
          } else if (root.focusSection === "hotspot") {
            // Hotspot is a small vertical block (toggle / cog, plus QR while
            // the AP is on). k walks back up to DNS, j down into the wifi list.
            if (dy < 0) {
              if (root.hotspotFocusIndex > 0) root.hotspotFocusIndex--
              else root.focusSection = "dns"
            } else if (root.hotspotFocusIndex < root.hotspotFocusMax) {
              root.hotspotFocusIndex++
            } else if (root.wifiNetworks.length > 0) {
              root.focusSection = "wifi"
              if (root.selectedIndex < 0) root.selectedIndex = 0
            }
          } else {  // wifi
            // k from the top row escapes back up to the hotspot section when
            // present, else the DNS row; never wraps around the list.
            if (dy < 0 && root.selectedIndex <= 0) {
              if (root.hotspotAvailable) {
                root.focusSection = "hotspot"
                root.hotspotFocusIndex = root.hotspotFocusMax
              } else {
                root.focusSection = "dns"
              }
              root.wifiActionFocused = false
            }
            else root.selectByDelta(dy)
          }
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
          else if (root.focusSection === "hotspot") root.activateHotspot()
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

      // ---------- Hero: network icon · SSID + state · actions ----------
      Item {
        width: parent.width
        implicitHeight: Math.max(heroIcon.implicitHeight, heroLabels.implicitHeight, heroActions.implicitHeight)

        // Status only — the switch owns toggling, mouse and keyboard alike.
        Text {
          id: heroIcon
          textFormat: Text.PlainText
          text: root.icon
          color: root.restricted ? root.bar.urgent : root.bar.foreground
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.display
          opacity: root.networkManagerAvailable ? 1.0 : 0.5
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
            visible: root.canShareWifi || (root.switchingNetwork && root.switchHeldQr)
            enabled: root.canShareWifi
            iconText: "󰐲"
            tooltipText: Commons.I18n.t("network.showQrCode")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            fontSize: Style.font.subtitle * 1.5
            hasCursor: root.qrHeaderHasCursor
            Layout.alignment: Qt.AlignVCenter
            onHovered: function(on) { if (on) root.setHeaderCursor(root.qrHeaderIndex) }
            onClicked: root.summonWifiQr()
          }

          PanelActionButton {
            id: speedAction
            visible: root.canRunSpeedTest || (root.switchingNetwork && root.switchHeldSpeed)
            enabled: root.canRunSpeedTest
            iconText: "󰓅"
            tooltipText: Commons.I18n.t("network.runSpeedTest")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            fontSize: Style.font.subtitle * 1.5
            hasCursor: root.speedHeaderHasCursor
            Layout.alignment: Qt.AlignVCenter
            onHovered: function(on) { if (on) root.setHeaderCursor(root.speedHeaderIndex) }
            onClicked: root.summonSpeedTest()
          }

          ToggleSwitch {
            id: powerSwitch
            visible: root.canToggleWifi
            checked: Networking.wifiEnabled
            hasCursor: root.toggleHeaderHasCursor
            foreground: root.bar.foreground
            Layout.alignment: Qt.AlignVCenter
            onHovered: function(on) { if (on) root.setHeaderCursor(root.toggleHeaderIndex) }
            onToggled: root.toggleNetwork()

            PanelToolTip {
              visible: powerSwitch.containsMouse
              text: root.toggleHint
              fontFamily: root.bar.fontFamily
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

            readonly property string title: {
              if (root.switchingNetwork) return root.actionSsid || Commons.I18n.t("network.hidden")
              // The HTTP restriction does not undo association. Show the live
              // SSID even before route/details polling has returned anything.
              if (root.kind === "wifi" && root.connectedWifiNetwork) return root.connectedWifiNetwork.name || "Wi-Fi"
              if (root.info.type === "wifi") return root.info.ssid || "Wi-Fi"
              if (root.info.type === "ethernet") return Commons.I18n.t("network.ethernet")
              return root.info.iface || (root.kind === "disconnected" ? Commons.I18n.t("network.disconnected") : Commons.I18n.t("network.noConnection"))
            }
            readonly property string detail: root.switchingNetwork ? "" : root.headerDetail()

            text: heroSsid.detail !== "" ? heroSsid.title + " (" + heroSsid.detail + ")" : heroSsid.title
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.title
            font.bold: true
            elide: Text.ElideRight
          }

          Text {
            id: heroMeta
            textFormat: Text.PlainText
            width: parent.width
            text: {
              // The sign-in button right below already says what a portal needs.
              if (root.switchingNetwork) return Commons.I18n.t("network.connecting").toUpperCase()
              if (root.hasCaptivePortal) return ""
              if (root.restricted) return Commons.I18n.t("network.limitedAccessHeader")
              if (root.info.type === "wifi") {
                if (root.canDisconnect) return root.connectionPhrase.toUpperCase()
                if (root.kind === "disconnected") return Commons.I18n.t("network.notConnected")
                return ""
              }
              if (root.info.type === "ethernet") return root.connectionPhrase.toUpperCase()
              if (root.kind === "disconnected") return Commons.I18n.t("network.notConnected")
              return ""
            }
            visible: text !== ""
            color: root.restricted ? root.bar.urgent : Qt.darker(root.bar.foreground, 1.4)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
            font.bold: true
            font.letterSpacing: 1.2
            elide: Text.ElideRight
          }
        }

      }

      Button {
        id: portalAction
        visible: root.hasCaptivePortal
        width: parent.width
        text: Commons.I18n.t("network.openCaptivePortal")
        iconText: "󰏌"
        foreground: root.bar.urgent
        accent: root.bar.urgent
        fontFamily: root.bar.fontFamily
        verticalPadding: Style.space(10)
        bordered: true
        active: true
        hasCursor: root.cursorActive && root.focusSection === "portal"
        onHovered: function(on) {
          if (!on) return
          root.cursorActive = true
          root.focusSection = "portal"
        }
        onClicked: root.openCaptivePortal()
      }

      // Connection details: transfer metrics first, then IP/Gateway.
      Column {
        // Held while connected but before the details poll has answered
        // (just opened, or a switch that has just landed) as well as through
        // a switch, so the grid never drops out for a beat and comes back.
        visible: !!root.info.iface || root.kind !== "disconnected" || root.switchingNetwork
        width: parent.width
        spacing: Style.spacing.labelGap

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
            text: root.formatPingLatency(root.internetPingLatency)
            color: root.hasInternetPing && root.internetPingPacketLoss > 0 ? root.bar.urgent : root.bar.foreground
          }
          InfoLabel { text: Commons.I18n.t("network.packetLoss") }
          DetailValue {
            text: root.formatPacketLoss(root.internetPingPacketLoss)
            color: root.hasInternetPing && root.internetPingPacketLoss > 0 ? root.bar.urgent : root.bar.foreground
          }

          InfoLabel { text: Commons.I18n.t("network.receiving") }
          DetailValue { text: root.hasTransferStats ? root.formatRate(root.downloadRate) : "--" }
          InfoLabel { text: Commons.I18n.t("network.sending") }
          DetailValue { text: root.hasTransferStats ? root.formatRate(root.uploadRate) : "--" }

          InfoLabel { text: Commons.I18n.t("network.downloaded") }
          DetailValue { text: root.hasTransferStats ? root.formatBytes(parseFloat(root.info.rx_bytes || "0")) : "--" }
          InfoLabel { text: Commons.I18n.t("network.uploaded") }
          DetailValue { text: root.hasTransferStats ? root.formatBytes(parseFloat(root.info.tx_bytes || "0")) : "--" }

          InfoLabel { text: Commons.I18n.t("network.ipAddress") }
          DetailValue {
            text: root.info.ip || "--"
            copyable: !!root.info.ip
            tooltipText: Commons.I18n.t("network.copyIp")
          }
          InfoLabel { text: Commons.I18n.t("network.gateway") }
          DetailValue {
            text: root.info.gateway || "--"
            copyable: !!root.info.gateway
            tooltipText: Commons.I18n.t("network.copyGateway")
          }
        }
      }

      // Wi-Fi band selection. Only on Wi-Fi, and only when the network answers
      // on more than one band -- a single-band AP has nothing to toggle.
      PanelSeparator {
        visible: root.canSelectBand
        foreground: root.bar.foreground
      }

      Column {
        visible: root.canSelectBand
        width: parent.width
        spacing: Style.space(10)

        // "Automatic" rides on the header line rather than under the pills: it
        // qualifies the whole row, and at header scale it reads as a modifier
        // instead of competing with the band choices for attention.
        Item {
          width: parent.width
          implicitHeight: Math.max(bandHeader.implicitHeight, bandAutoRow.implicitHeight)

          PanelSectionHeader {
            id: bandHeader
            text: root.bandSectionTitle
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
          }

          Row {
            id: bandAutoRow
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(6)

            PanelSectionHeader {
              id: bandAutoLabel
              text: Commons.I18n.t("network.automatic")
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              anchors.verticalCenter: parent.verticalCenter
            }

            // Sized off the label rather than the theme's control height so it
            // reads as part of the header, and centred on the label's *glyphs*:
            // PanelSectionHeader carries topPadding to protect Nerd Font
            // overshoot, which pushes its text below its own box centre, so a
            // plain verticalCenter would sit the switch visibly high.
            ToggleSwitch {
              id: bandAutoSwitch
              trackHeight: Math.round(bandAutoLabel.font.pixelSize * 1.2)
              cursorPad: Style.space(3)
              anchors.verticalCenter: bandAutoLabel.verticalCenter
              anchors.verticalCenterOffset: Math.round(bandAutoLabel.topPadding / 2)
              checked: !root.bandPinned
              busy: root.bandBusy
              hasCursor: root.cursorActive && root.focusSection === "band" && root.bandAutoFocused
              foreground: root.bar.foreground
              onToggled: root.toggleBandAuto()

              onHovered: function(isHovered) {
                if (!isHovered) return
                root.cursorActive = true
                root.focusSection = "band"
                root.bandAutoFocused = true
              }

              PanelToolTip {
                visible: bandAutoSwitch.containsMouse
                text: root.bandPinned
                  ? Commons.I18n.t("network.bandAutoTooltip")
                  : Commons.I18n.t("network.stayOnBand").arg(root.bandLabel(root.bandCurrent))
                fontFamily: root.bar.fontFamily
              }
            }
          }
        }

        // Collapsing container: the pills animate their height so toggling
        // Automatic slides the sections below into place instead of snapping.
        // `visible` only drops at a real zero, which keeps the row rendered for
        // the whole animation and takes it out of the Column's spacing once
        // it's actually gone.
        Item {
          id: bandPillsClip
          width: parent.width
          clip: true
          visible: height > 0
          height: root.bandPillsVisible ? bandRow.implicitHeight : 0
          opacity: root.bandPillsVisible ? 1 : 0

          Behavior on height {
            NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic }
          }
          Behavior on opacity {
            NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic }
          }

          Row {
            id: bandRow
            width: parent.width
            spacing: Style.space(6)

            readonly property int count: Math.max(1, root.bandAvailable.length)
            readonly property real cellWidth: (width - spacing * (count - 1)) / count

            // Wrapper takes modelData/index from the Repeater's delegate
            // context, which doesn't bind into nested `component` declarations,
            // and passes them down explicitly -- same shape as the network
            // list delegate.
            Repeater {
              model: root.bandAvailable

              delegate: Item {
                required property var modelData
                required property int index
                width: bandRow.cellWidth
                height: bandPill.implicitHeight

                BandPill {
                  id: bandPill
                  band: modelData
                  slot: index
                  width: parent.width
                }
              }
            }
          }
        }

      }

      // DNS provider selection.
      PanelSeparator {
        foreground: root.bar.foreground
      }

      Column {
        width: parent.width
        spacing: Style.space(10)

        PanelSectionHeader {
          text: Commons.I18n.t("network.dnsProvider")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
        }

        Row {
          id: dnsRow
          width: parent.width
          spacing: Style.space(6)

          readonly property int count: root.dnsProviders.length
          readonly property real cellWidth: (width - spacing * (count - 1)) / count

          Repeater {
            model: root.dnsProviders

            DnsProviderPill {
              required property string modelData
              provider: modelData
              tooltipText: modelData === "DHCP" ? Commons.I18n.t("network.dnsFromDhcp")
                : modelData === "Custom" ? Commons.I18n.t("network.setCustomDns")
                : Commons.I18n.t("network.setDnsTo").arg(modelData)
              width: dnsRow.cellWidth
              onClicked: root.setDns(provider)
            }
          }
        }
      }

      // Hotspot: share this machine's internet as a Wi-Fi access point.
      // Shown whenever any adapter can run AP mode; the toggle lives here
      // with credentials tucked behind a cog.
      PanelSeparator {
        visible: root.hotspotAvailable
        foreground: root.bar.foreground
      }

      Column {
        visible: root.hotspotAvailable
        width: parent.width
        spacing: Style.space(10)

        Item {
          width: parent.width
          implicitHeight: Math.max(hotspotHeader.implicitHeight, hotspotStatusLine.implicitHeight)

          PanelSectionHeader {
            id: hotspotHeader
            text: root.hotspotActive ? Commons.I18n.t("network.hotspotActive") : Commons.I18n.t("network.hotspot")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
          }

          Text {
            id: hotspotStatusLine
            textFormat: Text.PlainText
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            text: {
              if (root.hotspotBusy) {
                if (root.hotspotActionKind === "stop") return Commons.I18n.t("network.hotspotStopping")
                if (root.hotspotActionKind === "apply") return Commons.I18n.t("network.hotspotSaving")
                return Commons.I18n.t("network.hotspotStarting")
              }
              if (root.hotspotActive) {
                var band = String(root.hotspot.band || root.hotspotBand)
                var bandNumber = Number(band)
                if (band !== "" && isFinite(bandNumber)) band = Commons.I18n.formatNumber(bandNumber)
                var count = root.hotspotClients.length
                // What is on air, from status: the editor's draft is not
                // broadcast until it is saved.
                var liveSsid = String(root.hotspot.ssid || "")
                if (count === 0) return Commons.I18n.t("network.hotspotOnAir").arg(liveSsid).arg(band)
                var limit = Model.hotspotMaxClients(root.hotspot)
                if (limit === "") {
                  return Commons.I18n.tn("network.hotspotOnAirClients", count)
                    .arg(liveSsid).arg(band).arg(Commons.I18n.formatNumber(count))
                }
                // A full hotspot always has a limit to be full against.
                var line = root.hotspotFull ? Commons.I18n.tn("network.hotspotOnAirClientsFull", count)
                  : Commons.I18n.tn("network.hotspotOnAirClientsLimit", count)
                return line.arg(liveSsid).arg(band).arg(Commons.I18n.formatNumber(count))
                  .arg(Commons.I18n.formatNumber(Number(limit)))
              }
              return root.hotspotConfigured ? Commons.I18n.t("network.hotspotOff") : Commons.I18n.t("network.hotspotNotConfigured")
            }
            color: Qt.darker(root.bar.foreground, 1.4)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
            font.bold: true
            font.letterSpacing: 1.2
            elide: Text.ElideRight
          }
        }

        // The AP runs on the Wi-Fi radio, so the internet it shares has to
        // come from somewhere else (ethernet / USB tether). Warn when there
        // is no such upstream, but still allow a LAN-only hotspot.
        Item {
          visible: !root.hotspotHasUpstream
          width: parent.width
          implicitHeight: hotspotWarning.implicitHeight + Style.space(6)
          Rectangle {
            anchors.fill: parent
            radius: Style.cornerRadius
            color: Qt.rgba(0.8, 0.5, 0.05, 0.12)
          }
          Text {
            id: hotspotWarning
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: Style.space(8)
            anchors.rightMargin: Style.space(8)
            anchors.verticalCenter: parent.verticalCenter
            wrapMode: Text.Wrap
            text: root.hotspotActive
              ? Commons.I18n.t("network.hotspotSharingRadio")
              : Commons.I18n.t("network.hotspotNoUpstream")
            color: Qt.darker(root.bar.foreground, 1.25)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
          }
        }

        Item {
          width: parent.width
          implicitHeight: Math.max(hotspotToggleLabel.implicitHeight, Math.max(hotspotCogButton.implicitHeight, hotspotToggle.implicitHeight))

          Text {
            id: hotspotToggleLabel
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: root.hotspotActive ? Commons.I18n.t("network.hotspotSharing") : Commons.I18n.t("network.hotspotShare")
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.body
          }

          Button {
            id: hotspotQrButton
            visible: root.hotspotActive && !root.hotspotRestartPending
            anchors.right: hotspotToggle.left
            anchors.rightMargin: visible ? Style.space(8) : 0
            anchors.verticalCenter: parent.verticalCenter
            iconText: "󰐲"
            width: visible ? Style.space(30) : 0
            height: Style.spacing.controlHeight
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            iconSize: Style.font.subtitle
            horizontalPadding: 0
            verticalPadding: 0
            bordered: true
            hasCursor: root.cursorActive && root.focusSection === "hotspot" && root.hotspotFocusIndex === 2
            onClicked: root.summonHotspotQr()
            onHovered: function(isHovered) {
              if (!isHovered) return
              root.cursorActive = true
              root.focusSection = "hotspot"
              root.hotspotFocusIndex = 2
            }

            tooltipText: Commons.I18n.t("network.showQrCode")
          }

          Button {
            id: hotspotCogButton
            anchors.right: hotspotQrButton.left
            anchors.rightMargin: Style.space(8)
            anchors.verticalCenter: parent.verticalCenter
            iconText: ""
            width: Style.space(30)
            height: Style.spacing.controlHeight
            active: root.hotspotSetupOpen
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            iconSize: Style.font.subtitle
            horizontalPadding: 0
            verticalPadding: 0
            bordered: true
            hasCursor: root.cursorActive && root.focusSection === "hotspot" && root.hotspotFocusIndex === 1
            onClicked: root.toggleHotspotSetup()
            onHovered: function(isHovered) {
              if (!isHovered) return
              root.cursorActive = true
              root.focusSection = "hotspot"
              root.hotspotFocusIndex = 1
            }

            tooltipText: root.hotspotSetupOpen ? Commons.I18n.t("network.hideHotspotSettings") : Commons.I18n.t("network.hotspotSettings")
          }

          ToggleSwitch {
            id: hotspotToggle
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            checked: root.hotspotActive
            busy: root.hotspotBusy
            hasCursor: root.cursorActive && root.focusSection === "hotspot" && root.hotspotFocusIndex === 0
            foreground: root.bar.foreground
            onToggled: root.toggleHotspot()
            onHovered: function(isHovered) {
              if (!isHovered) return
              root.cursorActive = true
              root.focusSection = "hotspot"
              root.hotspotFocusIndex = 0
            }

            PanelToolTip {
              visible: hotspotToggle.containsMouse
              text: root.hotspotActive ? Commons.I18n.t("network.turnHotspotOff") : Commons.I18n.t("network.startHotspot")
              fontFamily: root.bar.fontFamily
            }
          }
        }

        // AP band selector. Most cards serve a single band and get no
        // selector at all; only a real choice is worth a row. Mouse-only:
        // the keyboard cursor cycle stays on the toggle / cog / QR row.
        Row {
          visible: root.hotspotBands.length > 1
          width: parent.width
          spacing: Style.space(6)

          Repeater {
            model: root.hotspotBands
            delegate: HotspotBandPill {
              required property var modelData
              required property int index
              band: modelData
              slot: index
            }
          }
        }

        Column {
          id: hotspotSetupBody
          visible: root.hotspotSetupOpen
          width: parent.width
          spacing: Style.space(10)
          enabled: root.hotspotSetupOpen

          TextField {
            id: hotspotSsidField
            width: parent.width
            enabled: !root.hotspotBusy
            placeholderText: Commons.I18n.t("network.hotspotName")
            font.family: Style.font.family
            font.pixelSize: Style.font.body
            foreground: root.bar.foreground
            horizontalPadding: Style.spacing.controlGap
            verticalPadding: Style.spacing.controlPaddingY
            text: root.hotspotSsid
            onTextChanged: if (text !== root.hotspotSsid) {
              root.markHotspotEdited("ssid")
              root.hotspotSsid = text
            }
            // Hand keys back to the panel, so a second Escape closes it.
            Keys.onEscapePressed: keyCatcher.forceActiveFocus()
          }

          // Participant limit. NetworkManager enforces it as the shared DHCP
          // range, so a device past the last lease associates but never gets an
          // address. Mouse-only: the keyboard cursor cycle stays on the
          // toggle / cog / QR row.
          Row {
            visible: root.hotspotSetupOpen
            width: parent.width
            spacing: Style.space(6)

            Repeater {
              model: root.hotspotLimitChoices
              delegate: HotspotLimitPill {
                required property var modelData
                limit: modelData
              }
            }
          }

          Row {
            width: parent.width
            spacing: Style.space(6)

            TextField {
              id: hotspotPwField
              width: parent.width - Style.space(120)
              enabled: !root.hotspotBusy
              password: !root.hotspotPasswordVisible
              placeholderText: Commons.I18n.t("network.hotspotPasswordPlaceholder")
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              foreground: root.bar.foreground
              horizontalPadding: Style.spacing.controlGap
              verticalPadding: Style.spacing.controlPaddingY
              text: root.hotspotPassword
              onTextChanged: if (text !== root.hotspotPassword) {
                root.markHotspotEdited("password")
                root.hotspotPassword = text
              }
              Keys.onEscapePressed: keyCatcher.forceActiveFocus()
            }

            Button {
              id: hotspotEyeBtn
              width: Style.space(34)
              height: Style.spacing.controlHeight
              iconText: root.hotspotPasswordVisible ? "" : ""
              tooltipText: root.hotspotPasswordVisible ? Commons.I18n.t("network.hidePassword") : Commons.I18n.t("network.showPassword")
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              iconSize: Style.font.subtitle
              horizontalPadding: 0
              verticalPadding: 0
              bordered: true
              onClicked: root.hotspotPasswordVisible = !root.hotspotPasswordVisible
            }

            Button {
              id: hotspotRandomBtn
              width: Style.space(34)
              height: Style.spacing.controlHeight
              iconText: ""
              tooltipText: Commons.I18n.t("network.randomPassword")
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              iconSize: Style.font.subtitle
              horizontalPadding: 0
              verticalPadding: 0
              bordered: true
              onClicked: root.generateHotspotPassword()
            }

            Button {
              id: hotspotApplyBtn
              width: Style.space(34)
              height: Style.spacing.controlHeight
              iconText: "󰄬"
              tooltipText: Commons.I18n.t("network.applyCredentials")
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              iconSize: Style.font.subtitle
              horizontalPadding: 0
              verticalPadding: 0
              bordered: true
              enabled: root.hotspotLoaded && !root.hotspotBusy
              onClicked: root.applyHotspot()
            }
          }

          // Whether joining phones are told to save data. Saved with the
          // credentials by the checkmark or the next start. Mouse-only, like
          // the band row.
          Text {
            textFormat: Text.PlainText
            width: parent.width
            text: Commons.I18n.t("network.hotspotSaveDataHeading")
            color: Qt.darker(root.bar.foreground, 1.35)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
          }

          Row {
            width: parent.width
            spacing: Style.space(6)

            Repeater {
              model: Model.hotspotSaveDataChoices
              delegate: HotspotSaveDataPill {
                required property var modelData
                choice: modelData
              }
            }
          }

          // How joining devices authenticate. Saved and applied like the
          // save-data choice above.
          Text {
            textFormat: Text.PlainText
            width: parent.width
            text: Commons.I18n.t("network.hotspotSecurityHeading")
            color: Qt.darker(root.bar.foreground, 1.35)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
          }

          Row {
            width: parent.width
            spacing: Style.space(6)

            Repeater {
              model: Model.hotspotSecurityChoices
              delegate: HotspotSecurityPill {
                required property var modelData
                choice: modelData
              }
            }
          }
        }

        Text {
          id: hotspotMessageText
          textFormat: Text.PlainText
          visible: root.hotspotMessage !== ""
          width: parent.width
          wrapMode: Text.Wrap
          elide: Text.ElideRight
          maximumLineCount: 4
          text: root.hotspotMessage
          color: root.bar.urgent
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.caption
        }

        // Alias editor for one client. Only the MAC travels to the command; the
        // label is written over stdin, and the client list refreshes after.
        Column {
          id: hotspotAliasEditor
          visible: root.hotspotAliasMac !== ""
          width: parent.width
          spacing: Style.space(6)

          TextField {
            id: hotspotAliasField
            width: parent.width
            enabled: !root.hotspotAliasBusy
            placeholderText: Commons.I18n.t("network.nameClient")
            font.family: Style.font.family
            font.pixelSize: Style.font.body
            foreground: root.bar.foreground
            horizontalPadding: Style.spacing.controlGap
            verticalPadding: Style.spacing.controlPaddingY
            text: root.hotspotAliasDraft
            onTextChanged: if (text !== root.hotspotAliasDraft) root.hotspotAliasDraft = text
            onAccepted: root.saveHotspotAlias()
            // Drop the rename and hand keys back to the panel, so a second
            // Escape closes it.
            Keys.onEscapePressed: {
              root.cancelHotspotAlias()
              keyCatcher.forceActiveFocus()
            }
          }

          Row {
            width: parent.width
            spacing: Style.space(6)

            Button {
              width: parent.width - Style.space(120)
              height: Style.spacing.controlHeight
              text: Commons.I18n.t("network.saveClientName")
              enabled: !root.hotspotAliasBusy
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              horizontalPadding: Style.spacing.controlPaddingX
              verticalPadding: Style.spacing.controlPaddingY
              bordered: true
              onClicked: root.saveHotspotAlias()
            }

            Button {
              id: hotspotAliasClearBtn
              width: Style.space(34)
              height: Style.spacing.controlHeight
              iconText: "\u232b"
              tooltipText: Commons.I18n.t("network.removeClientName")
              enabled: !root.hotspotAliasBusy
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              iconSize: Style.font.subtitle
              horizontalPadding: 0
              verticalPadding: 0
              bordered: true
              onClicked: root.removeHotspotAlias()
            }

            Button {
              width: Style.space(34)
              height: Style.spacing.controlHeight
              iconText: "\u2715"
              tooltipText: Commons.I18n.t("common.cancel")
              enabled: !root.hotspotAliasBusy
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              iconSize: Style.font.subtitle
              horizontalPadding: 0
              verticalPadding: 0
              bordered: true
              onClicked: root.cancelHotspotAlias()
            }
          }
        }

        // Connected clients, label + signal. Hidden while idle. Clicking a row
        // names it; the editor above stays keyboard-reachable on its own. A
        // label too long for the row scrolls back and forth instead of eliding,
        // so the signal at its end stays readable; one that fits stays still,
        // and nothing moves with animations turned off.
        // The scroll is constant reading motion like the media title's
        // marquee, not a UI transition, so it moves at a steady 30px/s on a
        // linear curve rather than within the 300ms transition budget.
        ListView {
          model: hotspotClientModel
          // Capped and scrollable like the Wi-Fi list: the card's height is
          // capped, its contents are not, so a crowded hotspot would push the
          // lower rows off a short screen.
          visible: count > 0
          width: parent.width
          height: Math.min(contentHeight, Style.space(120))
          clip: true
          interactive: contentHeight > height
          boundsBehavior: Flickable.StopAtBounds
          ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }
          delegate: Item {
            id: clientRow
            required property string mac
            required property string label
            width: parent.width
            height: clientText.implicitHeight
            clip: true
            readonly property real overflow: Math.max(0, clientText.implicitWidth - width)
            readonly property int scrollMs: Math.max(1, Math.round(overflow / 30 * 1000))

            Text {
              id: clientText
              textFormat: Text.PlainText
              text: (root.hotspotAliasMac.toLowerCase() === clientRow.mac ? "\u270e " : "") + clientRow.label
              color: Qt.darker(root.bar.foreground, 1.35)
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.caption
            }

            SequentialAnimation {
              running: clientRow.overflow > 0 && clientRow.visible && !Style.reduceMotion
              loops: Animation.Infinite
              onRunningChanged: if (!running) clientText.x = 0
              PauseAnimation { duration: Style.duration(1500) }
              NumberAnimation {
                target: clientText; property: "x"
                from: 0; to: -clientRow.overflow
                duration: Style.duration(clientRow.scrollMs)
                easing.type: Easing.Linear
              }
              PauseAnimation { duration: Style.duration(1500) }
              NumberAnimation {
                target: clientText; property: "x"
                from: -clientRow.overflow; to: 0
                duration: Style.duration(clientRow.scrollMs)
                easing.type: Easing.Linear
              }
            }

            MouseArea {
              anchors.fill: parent
              cursorShape: Qt.PointingHandCursor
              onClicked: root.beginHotspotAlias(root.hotspotClientFor(clientRow.mac))
            }
          }
        }
      }


      // Wi-Fi networks (only if a Wi-Fi station is available). Hidden while
      // the hotspot owns the radio — see syncWifiNetworks.
      PanelSeparator {
        visible: root.wifiStationAvailable && !root.hotspotRadioTaken
        foreground: root.bar.foreground
      }

      PanelSectionHeader {
        visible: root.wifiStationAvailable && !root.hotspotRadioTaken && root.scanning
        text: Commons.I18n.t("network.scanningWifi")
        foreground: root.bar.foreground
        fontFamily: root.bar.fontFamily
      }

      // Scrollable network list — cap the height so a busy neighbourhood
      // doesn't push the popup off-screen. ListView (vs Repeater+Column)
      // gives us positionViewAtIndex for free, which is what keeps the
      // keyboard-selected row scrolled into view as j/k walk past the
      // visible window.
      ListView {
        id: networkList
        visible: root.wifiStationAvailable
        width: parent.width
        height: Math.min(contentHeight, Style.space(252))
        spacing: Style.space(4)
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        interactive: contentHeight > height

        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        model: root.wifiStationAvailable ? root.wifiNetworks : []
        currentIndex: root.selectedIndex
        onCurrentIndexChanged: if (currentIndex >= 0) positionViewAtIndex(currentIndex, ListView.Contain)

        // Wrapper takes the required props from ListView's delegate context
        // (which doesn't bind into nested `component` declarations like
        // NetworkRow) and passes them down explicitly.
        delegate: Item {
          required property var modelData
          required property int index
          readonly property string sectionTitle: root.wifiSectionTitle(index)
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
            topPadding: index > 0 && sectionTitle !== "" ? Style.space(8) : 0

            PanelSectionHeader {
              visible: sectionTitle !== ""
              text: sectionTitle
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              height: visible ? implicitHeight : 0
            }

            NetworkRow {
              id: row
              width: parent.width
              net: modelData
              index: parent.parent.index
            }
          }
        }
      }
    }
    }
  }

  // One Wi-Fi band pill. `active` (fill) is the band actually in use and
  // `selected` (bold) is the pinned choice; with Automatic on nothing is
  // pinned, so only the live band lights up and the two can no longer read as
  // a contradiction. They land on the same pill once a band is pinned.
  component BandPill: Button {
    id: pill
    required property string band
    required property int slot

    text: root.bandLabel(band)
    tooltipText: root.bandTooltip(band)
    fontSize: Style.font.bodySmall
    foreground: root.bar.foreground
    fontFamily: root.bar.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: root.bandCurrent === band
    selected: root.bandEffective === band
    hasCursor: root.cursorActive && root.focusSection === "band"
      && !root.bandAutoFocused && root.bandIndex === slot

    onClicked: root.setBand(band)

    onHovered: function(isHovered) {
      if (!isHovered) return
      root.cursorActive = true
      root.focusSection = "band"
      root.bandAutoFocused = false
      root.bandIndex = pill.slot
    }
  }

  // One AP-band pill for the hotspot section. `selected` (bold) is the band
  // the hotspot would start with; `active` (fill) is the band actually
  // serving while the AP is up. Mouse-only: the hotspot cursor cycle stays on
  // the toggle / cog / QR row.
  // One participant-limit pill. An empty `limit` is unlimited, the only state
  // that clears the profile's shared DHCP range.
  component HotspotLimitPill: Button {
    id: pill
    required property string limit

    text: Model.hotspotLimitLabel(limit, Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber)
    fontSize: Style.font.bodySmall
    foreground: root.bar.foreground
    fontFamily: root.bar.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: root.hotspotActive && Model.hotspotMaxClients(root.hotspot) === limit
    selected: root.hotspotMaxClients === limit

    onClicked: {
      root.markHotspotEdited("limit")
      root.hotspotMaxClients = limit
    }
  }

  component HotspotBandPill: Button {
    id: pill
    required property string band
    required property int slot

    text: root.bandLabel(band)
    fontSize: Style.font.bodySmall
    foreground: root.bar.foreground
    fontFamily: root.bar.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: root.hotspotActive && root.hotspot.band === band
    selected: root.hotspotBand === band

    onClicked: {
      root.markHotspotEdited("band")
      root.hotspotBand = band
    }
  }

  // One save-data choice. `selected` is what the next apply or start writes;
  // `active` (fill) is the choice in effect (hotspotSaveDataInEffect).
  component HotspotSaveDataPill: Button {
    required property string choice

    text: Model.hotspotSaveDataLabel(choice, Commons.I18n.t)
    tooltipText: Model.hotspotSaveDataTooltip(choice, root.hotspotActive, root.hotspotSaveDataOnAir, Commons.I18n.t)
    fontSize: Style.font.bodySmall
    foreground: root.bar.foreground
    fontFamily: root.bar.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: root.hotspot.configured === "1" && root.hotspotSaveDataInEffect === choice
    selected: root.hotspotSaveData === choice
    enabled: !root.hotspotBusy

    onClicked: {
      root.markHotspotEdited("saveData")
      root.hotspotSaveData = choice
    }
  }

  // One security choice, with the same selected/active split as save-data.
  component HotspotSecurityPill: Button {
    required property string choice

    text: Model.hotspotSecurityLabel(choice)
    tooltipText: Model.hotspotSecurityTooltip(choice, root.hotspotActive, root.hotspotSecurityOnAir, Commons.I18n.t)
    fontSize: Style.font.bodySmall
    foreground: root.bar.foreground
    fontFamily: root.bar.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: root.hotspot.configured === "1" && root.hotspotSecurityInEffect === choice
    selected: root.hotspotSecurity === choice
    enabled: !root.hotspotBusy

    onClicked: {
      root.markHotspotEdited("security")
      root.hotspotSecurity = choice
    }
  }

  // One DNS provider pill. The cursor + current visuals come entirely from
  // CursorSurface; this component just binds them to the panel's cursor
  // state and renders the label/tooltip/click target.
  component DnsProviderPill: Button {
    id: pill
    required property string provider
    required property int index

    text: provider === "Custom" ? Commons.I18n.t("network.dnsCustom") : provider
    fontSize: Style.font.bodySmall
    foreground: root.bar.foreground
    fontFamily: root.bar.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    // Map the panel's domain semantics onto Button's structural props:
    // `current DNS` is the pill's `active` fill; the keyboard cursor lights
    // up `hasCursor`.
    active: root.dnsEffective === provider
    hasCursor: root.cursorActive && root.focusSection === "dns" && root.dnsIndex === index

    onHovered: function(isHovered) {
      if (!isHovered) return
      root.cursorActive = true
      root.focusSection = "dns"
      root.dnsIndex = pill.index
    }
  }

  // A single Wi-Fi network entry. Collapses to a one-line pill normally;
  // expands inline to a passphrase prompt when the user picks a network that
  // requires credentials we do not have. Clicking a connected row
  // disconnects.
  component NetworkRow: CursorSurface {
    id: row
    required property var net
    required property int index

    readonly property bool isConnected: net && net.connected
    readonly property bool isKnown: !!(net && net.known)
    readonly property bool requiresCredentials: net ? root.requiresCredentials(net.security) : false
    readonly property bool isEnterprise: net
      ? (net.security === WifiSecurityType.Wpa2Eap || net.security === WifiSecurityType.WpaEap)
      : false
    readonly property bool canForget: root.canForgetNetwork(net)
    readonly property bool isSelected: root.focusSection === "wifi" && root.selectedIndex === index
    readonly property bool forgetFocused: isSelected && root.wifiActionFocused && canForget
    readonly property bool forgetVisible: canForget && (!requiresCredentials || forgetFocused || rightMouse.containsMouse)

    hasCursor: root.cursorActive && isSelected && !root.wifiActionFocused
    current: isConnected
    foreground: root.bar.foreground
    fill: root.hoverFill
    currentFill: root.selectedFill
    // Gate on the matching *Kind/*Reason being non-empty so a hidden-SSID
    // row (ssid == "") doesn't match the "" defaults of actionSsid etc.
    readonly property bool isBusy: root.actionKind !== "" && root.actionSsid === (net ? net.ssid : "")
    readonly property bool isFailed: root.failureReason !== "" && root.failureSsid === (net ? net.ssid : "")
    readonly property bool isPasswordOpen: root.passwordSsid !== "" && root.passwordSsid === (net ? net.ssid : "")

    function submitCredentials() {
      if (!net || root.busy || root.passwordText.length === 0) return
      if (!isEnterprise) return root.connectWithPassphrase(net.ssid, root.passwordText)
      if (root.identityText.length > 0) root.connectEnterprise(net.ssid, root.identityText, root.passwordText)
    }

    Connections {
      target: row.net ? root.networkForSsid(row.net.ssid) : null
      function onConnectionFailed(reason) {
        // Background auto-connect retries fire this too; only reprompt for
        // the connect started from this panel. Checked before
        // failNetworkAction, which clears the action state.
        var ours = root.actionKind === "connect" && root.actionSsid === (row.net.ssid || "")
        root.failNetworkAction(root.networkForSsid(row.net.ssid), reason)
        if (ours && root.shouldRepromptPassphrase(reason, row.requiresCredentials)) root.openPasswordPrompt(row.net.ssid)
      }
    }

    readonly property string statusText: {
      if (!net) return ""
      if (isPasswordOpen) return ""
      if (isBusy && root.actionKind === "connect") return Commons.I18n.t("network.connecting")
      if (isBusy && root.actionKind === "disconnect") return Commons.I18n.t("network.disconnecting")
      if (isBusy && root.actionKind === "forget") return Commons.I18n.t("network.forgetting")
      if (isFailed) return root.failureReason || Commons.I18n.t("network.failed")
      if (isConnected && root.kind === "wifi" && root.hasCaptivePortal) return Commons.I18n.t("network.signInRequired")
      if (isConnected) return Commons.I18n.t("network.connected")
      return ""
    }

    readonly property color statusColor: {
      if (isFailed) return root.bar.urgent
      if (isBusy) return root.bar.foreground
      if (isConnected && root.kind === "wifi" && root.hasCaptivePortal) return root.bar.urgent
      if (isConnected) return root.bar.foreground
      return Qt.darker(root.bar.foreground, 1.5)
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
      enabled: !root.busy

      // Move the cursor here when the mouse enters; mouse leaving doesn't
      // clear it (so the cursor stays where the mouse last was and
      // subsequent j/k pick up from this row).
      onContainsMouseChanged: if (containsMouse) { root.cursorActive = true; root.focusSection = "wifi"; root.selectedIndex = row.index; root.wifiActionFocused = false }

      onClicked: {
        if (!row.net) return
        // Resync cursor in case keyboard nav moved it away while the mouse
        // stayed parked on this row — the click target is unambiguously here.
        root.cursorActive = true
        root.focusSection = "wifi"
        root.selectedIndex = row.index
        root.wifiActionFocused = false
        if (row.isPasswordOpen) return
        if (row.isConnected) {
          root.disconnectRow(row.net.ssid)
          return
        }
        if (row.requiresCredentials && !row.isKnown) {
          root.openPasswordPrompt(row.net.ssid)
          return
        }
        root.connectDirectly(row.net.ssid)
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
          row.isConnected && root.kind === "wifi" ? root.connectivity : "") : ""
        color: row.statusColor
        font.family: root.bar.fontFamily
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
          color: row.forgetVisible ? root.bar.urgent : Qt.darker(root.bar.foreground, 1.4)
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.subtitle
        }

        BorderSurface {
          anchors.fill: parent
          visible: row.forgetFocused
          color: Style.hoverFillFor(root.bar.urgent, root.bar.urgent)
          borderSpec: Border.controlSpec("hover-cursor", root.bar.urgent, root.bar.urgent)
          radius: Style.cornerRadius
          z: -1
        }

        MouseArea {
          id: rightMouse
          anchors.fill: parent
          hoverEnabled: true
          acceptedButtons: Qt.LeftButton
          enabled: row.canForget && !root.busy
          cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
          onContainsMouseChanged: if (containsMouse) { root.cursorActive = true; root.focusSection = "wifi"; root.selectedIndex = row.index; root.wifiActionFocused = true }
          onClicked: if (row.net) root.forget(row.net)
        }

        PanelToolTip {
          visible: rightMouse.containsMouse || row.forgetFocused
          text: Commons.I18n.t("network.forgetNetwork")
          fontFamily: root.bar.fontFamily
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
          color: root.bar.foreground
          font.family: root.bar.fontFamily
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
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
          width: parent.width
        }
      }
    }

    Timer {
      id: failureTimer
      interval: 2000
      running: row.isFailed && row.isPasswordOpen
      onTriggered: {
        root.failureSsid = ""
        root.failureReason = ""
        pwField.forceActiveFocus()
      }
    }

    // Inline passphrase prompt — shown when we hit a protected network we
    // don't have saved credentials for, or when a connect fails because the
    // saved passphrase is wrong. Submitting (Enter or the check button) fires
    // connect; Esc cancels back to the row.
    Item {
      id: passwordPanel
      visible: opacity > 0
      opacity: row.isPasswordOpen ? 1 : 0
      Behavior on opacity {
        NumberAnimation { duration: Style.duration(row.isPasswordOpen ? 180 : 90); easing.type: Easing.OutCubic }
      }
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.top: rowMouse.bottom
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      anchors.topMargin: Style.space(4)
      implicitHeight: (idField.visible ? idField.implicitHeight + Style.space(4) : 0) + pwField.implicitHeight + Style.spacing.rowGap
      height: implicitHeight

      // Show-password toggle; every prompt opens masked again. Reset on
      // close, not when the fade-out ends, or reopening mid-fade stays clear.
      property bool revealed: false
      readonly property bool open: row.isPasswordOpen
      onOpenChanged: if (!open) revealed = false

      TextField {
        id: idField
        visible: row.isEnterprise && !row.isBusy && !row.isFailed
        anchors.left: parent.left
        anchors.right: pwActions.left
        anchors.top: parent.top
        anchors.rightMargin: Style.space(6)
        placeholderText: Commons.I18n.t("network.identity")
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        foreground: root.bar.foreground
        horizontalPadding: Style.spacing.controlGap
        verticalPadding: Style.spacing.controlPaddingY
        enabled: !row.isBusy
        text: row.isPasswordOpen ? root.identityText : ""

        onAccepted: pwField.forceActiveFocus()
        onTextChanged: if (row.isPasswordOpen && text !== root.identityText) root.identityText = text
        Keys.onEscapePressed: root.cancelPasswordPrompt()

        onVisibleChanged: if (visible) Qt.callLater(forceActiveFocus)
        Component.onCompleted: if (visible) Qt.callLater(forceActiveFocus)
      }

      TextField {
        id: pwField
        visible: !row.isBusy && !row.isFailed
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
        foreground: root.bar.foreground
        horizontalPadding: Style.spacing.controlGap
        verticalPadding: Style.spacing.controlPaddingY
        enabled: !row.isBusy
        text: row.isPasswordOpen ? root.passwordText : ""

        onAccepted: row.submitCredentials()
        onTextChanged: if (row.isPasswordOpen && text !== root.passwordText) root.passwordText = text
        Keys.onEscapePressed: root.cancelPasswordPrompt()

        onVisibleChanged: if (visible && !row.isEnterprise) Qt.callLater(forceActiveFocus)
        Component.onCompleted: if (visible && !row.isEnterprise) Qt.callLater(forceActiveFocus)
      }

      BorderSurface {
        id: statusMsgWrapper
        visible: row.isBusy || row.isFailed
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        height: Style.spacing.controlHeight
        color: Style.normalFillFor(root.bar.foreground)
        borderSpec: Border.controlSpec("normal", root.bar.foreground, Commons.Color.accent)
        radius: Style.cornerRadius

        Text {
          textFormat: Text.PlainText
          anchors.fill: parent
          horizontalAlignment: Text.AlignHCenter
          verticalAlignment: Text.AlignVCenter
          text: row.isFailed ? Commons.I18n.t("network.wrongPassword") : Commons.I18n.t("network.connecting")
          color: row.isFailed ? root.bar.urgent : root.bar.foreground
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.bodySmall
        }
      }

      // Not focus targets, so typing carries on in pwField after a click.
      Row {
        id: pwActions
        visible: !row.isBusy && !row.isFailed
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(2)

        PanelActionButton {
          iconText: passwordPanel.revealed ? "󰈉" : "󰈈"
          tooltipText: passwordPanel.revealed ? Commons.I18n.t("network.hidePassword") : Commons.I18n.t("network.showPassword")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          onClicked: passwordPanel.revealed = !passwordPanel.revealed
        }

        PanelActionButton {
          enabled: row.net && pwField.text.length > 0 && (!row.isEnterprise || idField.text.length > 0)
          iconText: "󰄬"
          tooltipText: Commons.I18n.t("network.connect")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          onClicked: row.submitCredentials()
        }

        PanelActionButton {
          iconText: "✕"
          fontSize: Style.font.bodySmall
          tooltipText: Commons.I18n.t("common.cancel")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          onClicked: root.cancelPasswordPrompt()
        }
      }
    }
  }


  component DetailValue: InfoValue {
    property bool copyable: false
    property string tooltipText: Commons.I18n.t("network.copyToClipboard")

    Layout.fillWidth: true
    horizontalAlignment: Text.AlignRight

    MouseArea {
      id: valueMouse
      anchors.fill: parent
      enabled: copyable && parent.text !== ""
      hoverEnabled: enabled
      cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
      onClicked: root.copyToClipboard(parent.text)
    }

    PanelToolTip {
      visible: valueMouse.enabled && valueMouse.containsMouse
      text: tooltipText
      fontFamily: root.bar.fontFamily
    }
  }

  component InfoLabel: Text {
    textFormat: Text.PlainText
    color: root.bar.foreground
    opacity: 0.6
    font.family: root.bar.fontFamily
    font.pixelSize: Style.font.bodySmall
  }

  component InfoValue: Text {
    textFormat: Text.PlainText
    color: root.bar.foreground
    font.family: root.bar.fontFamily
    font.pixelSize: Style.font.bodySmall
  }
}
