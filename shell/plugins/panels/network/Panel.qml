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
    optionsSsid = ""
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
  readonly property bool wifiRadioOn: !!wifiDevice && Networking.wifiEnabled
  property bool wifiHardwareMissing: false
  property int wifiHardwareGeneration: 0
  property int wifiHardwareRequest: -1
  readonly property bool needsWifiHardwareCheck: networkManagerAvailable && kind === "disconnected" && !wifiDevice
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
  // Only an open panel shows the rows' signal.
  readonly property string wifiSignalKey: opened ? Model.wifiSignalKey(wifiNetworkObjects, wifiOrderHeld) : ""
  readonly property var connectedWifiNetwork: findConnectedWifiNetwork()
  property var wifiNetworks: []
  // Saved-profile details for per-network options, from
  // `omarchy-network-wifi list --known --json` (ssid/uuid/autoconnect).
  property var knownProfiles: []
  // SSID whose options sub-row is expanded ("" = none; one at a time).
  property string optionsSsid: ""
  // Lazily queried per-profile metered flags, keyed by SSID.
  property var meteredByUuid: ({})
  // Write generations per SSID: a metered read that started before a
  // write lands must not overwrite the post-write re-read.
  property var meteredWriteGen: ({})
  // Metered reads queued while another read was in flight, by UUID.
  property var meteredQueuedUuids: ({})
  // Which option write optionProc is running, for its exit handler.
  property string optionTargetUuid: ""
  property bool optionTargetMetered: false
  // A known-profiles refresh asked for while one was already running.
  property bool knownRefreshPending: false
  // SSID whose password was just copied, for the transient "Copied" label.
  property string copiedSsid: ""
  // Keyboard focus inside the open options sub-row: 0 autoconnect,
  // 1 metered, 2 copy password; -1 = none (row activation owns Enter).
  property int optionsFocusIndex: -1
  // Last keyboard navigation time; whole-panel reveals follow the keyboard
  // only, so hover-driven cursor moves never scroll under the pointer.
  property real lastKeyboardNavMs: 0
  // Expansion animations run ~180ms; height-change reveals only apply
  // inside this window, so later scan-driven growth never scrolls the card.
  property real expansionRevealUntilMs: 0
  onOptionsSsidChanged: {
    optionsFocusIndex = -1
    if (optionsSsid !== "") expansionRevealUntilMs = Date.now() + 300
  }
  property bool scanning: false
  // Off while the scan started by opening the panel lands, so the list opens
  // sorted by signal, then on until it closes, so later scans don't move rows.
  property bool wifiOrderSettled: false
  readonly property bool wifiOrderHeld: wifiOrderSettled || passwordSsid !== ""
  property bool wifiRowsUpdating: false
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
  property string failureKind: ""  // the actionKind that failed
  property int failureCode: -1
  property bool failureNeedsCredentials: false
  property bool failureTimedOut: false
  property string failureValidationStderr: ""
  readonly property string failureReason: {
    if (failureSsid === "") return ""
    if (failureTimedOut) {
      if (failureKind === "connect") return Commons.I18n.t("network.timedOutConnecting")
      if (failureKind === "disconnect") return Commons.I18n.t("network.timedOutDisconnecting")
      return Commons.I18n.t("network.timedOutForgetting")
    }
    if (failureValidationStderr !== "") return Model.wifiCredentialValidationError(failureValidationStderr, Commons.I18n.t)
    return networkFailureReason(failureCode, failureNeedsCredentials)
  }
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
      wifiOrderSettled = false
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
    if (passwordSsid !== "") expansionRevealUntilMs = Date.now() + 300
    if (passwordSsid === "" && opened) {
      passwordText = ""
      Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
    }
    // Reconciles rows whose removal or reordering was deferred while typing.
    if (passwordSsid === "") Qt.callLater(rebuildWifiRows)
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

  // A retained prompt can outlive the last scan and block keyboard navigation.
  onWifiRadioOnChanged: if (!wifiRadioOn && passwordSsid !== "") cancelPasswordPrompt()

  onWifiDeviceChanged: {
    setScannerEnabled(true)
    syncWifiNetworks()
    resetActiveApSignal()
    // An adapter switch rebinds open options to another adapter's profile
    // for the same SSID; its metered flag needs a fresh read.
    if (optionsSsid !== "") {
      var adapterProfile = profileForSsid(optionsSsid)
      if (adapterProfile && !(adapterProfile.uuid in meteredByUuid)) queryMetered(optionsSsid)
    }
  }

  // A scan reports its networks one at a time, dozens in a burst, so gather
  // them into one update of the list. An action can't wait for that: a network
  // may drop and start reconnecting in between.
  onWifiNetworkObjectsChanged: wifiRowsUpdate.start()
  onWifiSignalKeyChanged: if (opened) wifiRowsUpdate.start()
  onWifiStateKeyChanged: {
    Qt.callLater(checkWifiActions)
    wifiRowsUpdate.start()
  }

  function hoverWifiRow(index, actionFocused) {
    // Moving the cursor also scrolls the list. Keep it on the prompt while typing.
    if (passwordSsid !== "") return
    cursorActive = true
    focusSection = "wifi"
    selectedIndex = index
    wifiActionFocused = actionFocused
  }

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
    // With options open on the selected row, Left/Right walks the options
    // instead of the Forget affordance.
    var selectedNet = wifiNetworks[selectedIndex]
    if (optionsSsid !== "" && selectedNet && selectedNet.ssid === optionsSsid) {
      // The copy slot only exists when there is a PSK to copy.
      var optionCount = canCopyPasswordFor(selectedNet) ? 3 : 2
      optionsFocusIndex = optionsFocusIndex < 0
        ? (delta > 0 ? 0 : optionCount - 1)
        : (optionsFocusIndex + delta + optionCount) % optionCount
      return
    }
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
    // Enter/Space with options open on this row operates the focused
    // option (or nothing, before one is focused) — never the row itself,
    // so a stale Forget focus can't delete the profile from under options.
    // A write already in flight owns the switches (their `busy` swallows
    // mouse clicks); keyboard activation respects the same guard.
    if (optionsSsid === net.ssid) {
      if (optionsFocusIndex >= 0 && !optionProc.running) {
        var optionProfile = profileForSsid(net.ssid)
        if (optionsFocusIndex === 0 && optionProfile) setAutoconnect(net.ssid, !optionProfile.autoconnect)
        else if (optionsFocusIndex === 1 && optionProfile) {
          if (optionProfile.uuid in meteredByUuid) setMetered(net.ssid, !(meteredByUuid[optionProfile.uuid] === true))
          else queryMetered(net.ssid)
        } else if (optionsFocusIndex === 2 && canCopyPasswordFor(net)) copyProfilePassword(net.ssid)
      }
      return
    }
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
    // Cloud VMs and other systemd-networkd hosts run without NetworkManager,
    // so fall back to the active wired route reported by omarchy-network-status.
    if (!networkManagerAvailable && info.type === "ethernet" && info.iface) return "ethernet"
    return "disconnected"
  }
  readonly property int signalStrength: kind === "wifi"
    ? Model.connectedSignalStrength(connectedWifiNetwork ? connectedWifiNetwork.signalStrength : 0, activeApSignal)
    : -1
  // Filled by activeApSignalPoll from nmcli while the connected network has no
  // strength of its own to report.
  property int activeApSignal: -1
  // Also under a wired-preferred kind: an OWE transition-mode link can be
  // connected on the device while Quickshell has no connected network row
  // for it, and the hero Wi-Fi line still needs a signal reading there.
  // The wired branch only feeds the open panel's hero line (the bar pill
  // shows Ethernet), so it must not keep polling while the panel is closed.
  readonly property bool needsActiveApSignal: (kind === "wifi"
      || (kind === "ethernet" && opened && wifiDevice && wifiDevice.connected))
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

  // --- Per-network options (saved profiles) -------------------------------
  // The list rows own connect/disconnect/forget; these helpers back the
  // options sub-row: autoconnect + metered toggles and password copy,
  // keyed by the profile UUID from `list --known`.

  function profileForSsid(ssid) {
    return Model.profileForSsid(knownProfiles, ssid, wifiDevice ? wifiDevice.name : "")
  }

  // Copyable only when a saved PSK actually exists to copy: credentialed
  // profiles that are not enterprise (incl. Suite-B, which has no PSK).
  function canCopyPasswordFor(net) {
    if (!net) return false
    var security = net.security
    return requiresCredentials(security)
      && security !== WifiSecurityType.Wpa2Eap && security !== WifiSecurityType.WpaEap
      && security !== WifiSecurityType.Wpa3SuiteB192
  }

  function refreshKnownProfiles() {
    if (knownProc.running) {
      knownRefreshPending = true
      return
    }
    knownProc.running = true
  }

  // The header refresh button: rescan nearby networks and re-read every
  // polled source, instead of waiting on the scan timers.
  function refreshWifiNetworks() {
    refreshKnownProfiles()
    // Metered changes made outside the panel are not in the known-profiles
    // JSON; force a re-read for the row whose options are open.
    if (optionsSsid !== "") {
      var openProfile = profileForSsid(optionsSsid)
      if (openProfile && (openProfile.uuid in meteredByUuid)) {
        var cached = {}
        for (var key in meteredByUuid) if (key !== openProfile.uuid) cached[key] = meteredByUuid[key]
        meteredByUuid = cached
      }
      queryMetered(optionsSsid)
    }
    startDetailsRead()
    if (wifiDevice && !scanProc.running) {
      // A forced rescan: toggling scannerEnabled only restarts the
      // backend's normal scan timer, which can skip a fresh scan when
      // one just finished.
      scanning = true
      scanProc.command = ["nmcli", "device", "wifi", "rescan", "ifname", wifiDevice.name]
      scanProc.running = true
    }
    syncWifiNetworks()
  }

  function toggleNetworkOptions(ssid) {
    optionsSsid = optionsSsid === ssid ? "" : ssid
    if (optionsSsid !== "") {
      // Opening options owns Enter for this row; a stale Forget focus
      // from earlier Right presses must not survive into it.
      wifiActionFocused = false
      queryMetered(ssid)
    }
  }

  function profileByUuid(uuid) {
    for (var i = 0; i < knownProfiles.length; i++)
      if (knownProfiles[i] && knownProfiles[i].uuid === uuid) return knownProfiles[i]
    return null
  }

  function queryMetered(ssid) {
    var profile = profileForSsid(ssid)
    if (profile) startMeteredQuery(profile)
  }

  function startMeteredQuery(profile) {
    var uuid = profile.uuid
    if (meteredProc.running) {
      var queued = {}
      for (var key in meteredQueuedUuids) queued[key] = true
      queued[uuid] = true
      meteredQueuedUuids = queued
      return
    }
    meteredProc.pendingUuid = uuid
    meteredProc.pendingGen = meteredWriteGen[uuid] || 0
    meteredProc.command = ["nmcli", "-t", "-f", "connection.metered", "connection", "show", "uuid", uuid]
    meteredProc.running = true
  }

  function runOptionCommand(command) {
    if (optionProc.running) return
    optionProc.command = command
    optionProc.running = true
  }

  function setAutoconnect(ssid, on) {
    var profile = profileForSsid(ssid)
    if (!profile) return
    optionTargetUuid = profile.uuid
    optionTargetMetered = false
    runOptionCommand(["nmcli", "connection", "modify", "uuid", profile.uuid,
      "connection.autoconnect", on ? "yes" : "no"])
  }

  function setMetered(ssid, on) {
    var profile = profileForSsid(ssid)
    if (!profile) return
    // No optimistic cache write: the switch settles from the re-read after
    // the write lands (see optionProc.onExited), so a dropped or rejected
    // write can never leave the switch showing the requested value. The
    // generation bump invalidates any read started before this write.
    var gens = {}
    for (var genKey in meteredWriteGen) gens[genKey] = meteredWriteGen[genKey]
    gens[profile.uuid] = (gens[profile.uuid] || 0) + 1
    meteredWriteGen = gens
    optionTargetUuid = profile.uuid
    optionTargetMetered = true
    runOptionCommand(["nmcli", "connection", "modify", "uuid", profile.uuid,
      "connection.metered", on ? "yes" : "no"])
  }

  // The PSK goes nmcli -> wl-copy inside one shell pipeline and never
  // enters QML, logs, or the panel. --escape no keeps nmcli from
  // backslash-escaping ':' and '\' in the value, --sensitive marks the
  // copy so the clipboard manager never saves it to history, and the
  // pipeline fails without touching the clipboard when the profile has
  // no PSK (enterprise/WEP). "Copied" is only claimed on success.
  function copyProfilePassword(ssid) {
    var profile = profileForSsid(ssid)
    if (!profile || copyProc.running) return
    copyProc.pendingSsid = ssid
    copyProc.command = ["bash", "-c",
      "psk=$(nmcli --escape no -s -g 802-11-wireless-security.psk connection show uuid \"$1\")"
      + " && [ -n \"$psk\" ] && printf %s \"$psk\" | wl-copy --sensitive",
      "bash", profile.uuid]
    copyProc.running = true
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
  // A network switch passes through Limited for a fraction of a second while
  // NetworkManager's first probe is in flight. Wait that out rather than flash
  // the outage warning on every connect.
  readonly property bool nativeLimited: Networking.connectivity === NetworkConnectivity.Limited
  readonly property bool nativeFull: Networking.connectivity === NetworkConnectivity.Full
  property bool limitedSettled: false
  property string portalIface: ""
  property int detailsGeneration: 0
  property int detailsRequest: -1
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

  function resetPortalIface() {
    detailsGeneration++
    var gen = detailsGeneration
    Qt.callLater(function() {
      if (detailsGeneration === gen && portalIface !== "") portalIface = ""
    })
  }

  function startDetailsRead() {
    if (detailsProc.running) return
    detailsRequest = detailsGeneration
    detailsProc.running = true
  }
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
    checkWifiHardware()
    if (scanWifi === undefined) scanWifi = false
    refreshKnownProfiles()
    startDetailsRead()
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
    if (detailsRequest === detailsGeneration) {
      portalIface = connectivityChecksEnabled && kind !== "disconnected" && !nativeFull
        ? (next.portal_iface || "")
        : ""
    }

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

  function checkWifiActions() {
    var networks = wifiNetworkObjects || []
    for (var i = 0; i < networks.length; i++) checkActionCompletion(networks[i])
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
    // Pin rows up to the open prompt so scans never shift the editor vertically.
    nets = Model.sortWifiRows(nets, wifiOrderHeld ? wifiNetworks : null, wifiRadioOn ? passwordSsid : "")
    if (JSON.stringify(nets) === JSON.stringify(wifiNetworks)) return
    var selected = wifiNetworks[selectedIndex]
    cursorSsid = selected ? selected.ssid : null
    wifiRowsUpdating = true
    wifiNetworks = nets
    wifiRowsUpdating = false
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

  function isEnterpriseSecurity(security) {
    return security === WifiSecurityType.Wpa2Eap || security === WifiSecurityType.WpaEap
      || security === WifiSecurityType.Wpa3SuiteB192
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
    failureTimedOut = false
    failureValidationStderr = ""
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
    failureTimedOut = false
    failureValidationStderr = ""
    actionSsid = ""
    actionKind = ""
    // A completed connect/disconnect/forget changes which profile the
    // options sub-row describes; close it rather than leave it stale.
    optionsSsid = ""
    refresh()
  }

  function failNetworkAction(network, reason, validationStderr) {
    if (!network || actionKind === "" || actionSsid !== (network.name || "")) return
    actionTimeout.stop()
    actionCancelFallback.stop()
    wifiActionFailDelay.stop()
    wifiAction.timedOut = false
    failureSsid = actionSsid
    failureKind = actionKind
    failureCode = reason
    failureNeedsCredentials = requiresCredentials(network.security)
    failureTimedOut = false
    failureValidationStderr = validationStderr || ""
    actionSsid = ""
    actionKind = ""
    refresh()
  }

  function networkFailureReason(reason, needsCredentials) {
    return Model.networkFailureReason(reason, needsCredentials, connectionFailReasons, Commons.I18n.t)
  }

  function shouldRepromptPassphrase(reason, needsCredentials, isEnterprise) {
    return Model.shouldRepromptPassphrase(reason, needsCredentials, connectionFailReasons, isEnterprise)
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
      failureTimedOut = false
      failureValidationStderr = ""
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

  // A prompt can outlast its network's place in the scan results, and
  // NetworkManager may still find it, so these two go by SSID alone.
  function connectWithPassphrase(ssid, passphrase) {
    runNetworkAction("connect", networkForSsid(ssid) || { name: ssid }, function(network) {
      runWifiCli(network.name || ssid, wifiConnectCommand(network.name || ssid, ["--password-stdin"]), passphrase)
    })
  }

  function connectEnterprise(ssid, identity, passphrase) {
    runNetworkAction("connect", networkForSsid(ssid) || { name: ssid }, function(network) {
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
        // Usage errors from an open credential prompt are local validation
        // failures, so there is no NetworkManager signal to wait for.
        if (exitCode === 2 && root.actionKind === "connect" && root.passwordSsid === ssid) {
          const net = root.networkForSsid(ssid)
          if (net && Model.wifiCredentialValidationError(errText, Commons.I18n.t) !== "") {
            root.failNetworkAction(net, -1, errText)
            return
          }
        }
        // Give NetworkManager's own connectionFailed signal a short head start
        // so specific reasons (Wrong password, reprompt) win over a generic fallback.
        wifiActionFailDelay.failedSsid = ssid
        wifiActionFailDelay.failedReason = errText.indexOf("Secrets were required") >= 0
          ? root.connectionFailReasons.NoSecrets
          : errText.indexOf("network could not be found") >= 0
            ? root.connectionFailReasons.WifiNetworkLost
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
        if (ours && root.shouldRepromptPassphrase(reason, root.requiresCredentials(net.security), root.isEnterpriseSecurity(net.security)))
          root.openPasswordPrompt(failedSsid)
      } else {
        actionTimeout.stop()
        root.failureSsid = failedSsid
        root.failureKind = root.actionKind
        root.failureCode = reason
        root.failureNeedsCredentials = root.passwordSsid === failedSsid
        root.failureTimedOut = false
        root.failureValidationStderr = ""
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
    id: wifiRowsUpdate
    interval: 60
    onTriggered: root.syncWifiNetworks()
  }

  Timer {
    id: wifiOrderSettle
    interval: 4000
    running: root.opened
    onTriggered: root.wifiOrderSettled = true
  }

  Process {
    id: scanProc
    stdout: StdioCollector { waitForEnd: true }
    stderr: StdioCollector { waitForEnd: true }
    onExited: {
      root.scanning = false
      root.syncWifiNetworks()
    }
  }

  Process {
    id: knownProc
    command: ["omarchy-network-wifi", "list", "--known", "--json"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        root.knownProfiles = Model.parseKnownProfiles(text)
        // Options may have been opened before the profiles landed; the
        // metered query needs the profile, so retry it now it exists.
        if (root.optionsSsid !== "") {
          var openProfile = root.profileForSsid(root.optionsSsid)
          if (openProfile && !(openProfile.uuid in root.meteredByUuid)) root.queryMetered(root.optionsSsid)
        }
      }
    }
    onExited: {
      if (root.knownRefreshPending) {
        root.knownRefreshPending = false
        root.refreshKnownProfiles()
      }
    }
  }

  Process {
    id: meteredProc
    property string pendingUuid: ""
    property int pendingGen: 0
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var uuid = meteredProc.pendingUuid
        var stale = (root.meteredWriteGen[uuid] || 0) !== meteredProc.pendingGen
        if (!stale) {
          var next = {}
          for (var key in root.meteredByUuid) next[key] = root.meteredByUuid[key]
          next[uuid] = Model.parseMetered(text)
          root.meteredByUuid = next
        }
        // A queued or invalidated read re-runs now, so the switch always
        // settles on the value read after the last write.
        var queuedUuid = ""
        for (var queuedKey in root.meteredQueuedUuids) { queuedUuid = queuedKey; break }
        if (queuedUuid !== "") {
          var drained = {}
          for (var drainKey in root.meteredQueuedUuids) if (drainKey !== queuedUuid) drained[drainKey] = true
          root.meteredQueuedUuids = drained
          var queuedProfile = root.profileByUuid(queuedUuid)
          if (queuedProfile) root.startMeteredQuery(queuedProfile)
        } else if (stale) {
          var staleProfile = root.profileByUuid(uuid)
          if (staleProfile) root.startMeteredQuery(staleProfile)
        }
      }
    }
  }

  // nmcli modify for the per-network options; re-reads the saved profiles
  // when it lands so the toggles settle on the values actually in force.
  // A metered write also re-reads the metered flag, success or failure,
  // so a rejected change settles back to the value NetworkManager holds.
  Process {
    id: optionProc
    stdout: StdioCollector { waitForEnd: true }
    onExited: {
      root.refreshKnownProfiles()
      if (root.optionTargetMetered && root.optionTargetUuid !== "") {
        var uuid = root.optionTargetUuid
        root.optionTargetUuid = ""
        root.optionTargetMetered = false
        var cached = {}
        for (var key in root.meteredByUuid) if (key !== uuid) cached[key] = root.meteredByUuid[key]
        root.meteredByUuid = cached
        var profile = root.profileByUuid(uuid)
        if (profile) root.startMeteredQuery(profile)
      }
    }
  }

  Process {
    id: copyProc
    property string pendingSsid: ""
    stdout: StdioCollector { waitForEnd: true }
    stderr: StdioCollector { waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode === 0 && copyProc.pendingSsid !== "") {
        root.copiedSsid = copyProc.pendingSsid
        copiedTimer.restart()
      }
      copyProc.pendingSsid = ""
    }
  }

  Timer {
    id: copiedTimer
    interval: 1600
    onTriggered: root.copiedSsid = ""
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
    onTriggered: root.startDetailsRead()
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
    root.failureSsid = root.actionSsid
    root.failureKind = root.actionKind
    root.failureTimedOut = true
    root.failureValidationStderr = ""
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
      // the TextField inside owns input until Esc/Enter/Cancel.
      blocked: root.passwordSsid !== ""

      onMoveRequested: function(dx, dy) {
        root.lastKeyboardNavMs = Date.now()
        if (!root.cursorActive) {
          root.cursorActive = true
          // The activating press changes no section or index, so no
          // reveal handler runs for it; reveal the current section here.
          if (dy > 0) revealSection(root.focusSection)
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
            // then the disconnect button; otherwise stays put. j drops into the
            // wifi list if there's anywhere to land.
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
            } else if (root.wifiNetworks.length > 0) {
              root.focusSection = "wifi"
              if (root.selectedIndex < 0) root.selectedIndex = 0
            }
          } else {  // wifi
            // k from the top row escapes back up to the DNS row rather than
            // wrapping around to the bottom of the list.
            if (dy < 0 && root.selectedIndex <= 0) {
              root.focusSection = "dns"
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
        root.lastKeyboardNavMs = Date.now()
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
        root.lastKeyboardNavMs = Date.now()
        if (t === "r" || t === "R") root.refresh()
        else if (t === "w" || t === "W") root.toggleNetwork()
        else if (t === "o" || t === "O") {
          var selected = root.wifiNetworks[root.selectedIndex]
          if (selected && selected.known) {
            root.cursorActive = true
            root.focusSection = "wifi"
            root.toggleNetworkOptions(selected.ssid)
          }
        }
      }

      // Whole-panel scrolling: the fitted card height can be shorter than
      // the stacked sections (hero + stats + DNS + band + network list), in
      // which case the content flicks and focus reveals its section instead
      // of painting past the card's bottom edge.
      function revealItem(item) {
        if (!item || Date.now() - root.lastKeyboardNavMs > 1000) return
        // Opening options/password changes the layout after the signal that
        // asked for the reveal; measure on the next tick, when the new
        // heights (and any overflow they create) are in force.
        Qt.callLater(function() {
          if (panelFlick.contentHeight <= panelFlick.height) return
          var mapped = item.mapToItem(column, 0, 0)
          var top = mapped.y - Style.space(8)
          var bottom = mapped.y + item.height + Style.space(8)
          if (top < panelFlick.contentY) panelFlick.contentY = Math.max(0, top)
          else if (bottom > panelFlick.contentY + panelFlick.height)
            panelFlick.contentY = Math.min(panelFlick.contentHeight - panelFlick.height, bottom - panelFlick.height)
        })
      }

      // Aligning the list's top (not its bottom) keeps the first rows —
      // where keyboard focus lands from DNS — inside the viewport even
      // when the capped list is taller than the card.
      function revealListTop() {
        if (Date.now() - root.lastKeyboardNavMs > 1000) return
        Qt.callLater(function() {
          if (panelFlick.contentHeight <= panelFlick.height) return
          var mapped = networkList.mapToItem(column, 0, 0)
          panelFlick.contentY = Math.max(0, Math.min(mapped.y - Style.space(8),
            panelFlick.contentHeight - panelFlick.height))
        })
      }

      // Align the selected row itself (not just the list) into the card
      // viewport: the inner ListView scrolls within its own taller
      // viewport, which can leave the row below the card's edge. Selection
      // reveals follow the keyboard only (hover must never move the click
      // target); expansion reveals are forced — opening options/passphrase
      // by mouse or keyboard should always bring the controls into view.
      function revealSelectedRow() { revealSelectedRowMode(false) }
      function revealExpandedRow() { revealSelectedRowMode(true) }
      function revealSelectedRowMode(force) {
        if (!force && Date.now() - root.lastKeyboardNavMs > 1000) return
        Qt.callLater(function() {
          if (panelFlick.contentHeight <= panelFlick.height) return
          var item = networkList.itemAtIndex(root.selectedIndex)
          if (!item) { revealListTop(); return }
          var mapped = item.mapToItem(column, 0, 0)
          var top = mapped.y - Style.space(8)
          var bottom = mapped.y + item.height + Style.space(8)
          if (top < panelFlick.contentY) panelFlick.contentY = Math.max(0, top)
          else if (bottom > panelFlick.contentY + panelFlick.height)
            panelFlick.contentY = Math.min(panelFlick.contentHeight - panelFlick.height, bottom - panelFlick.height)
        })
      }

      function revealSection(section) {
        if (Date.now() - root.lastKeyboardNavMs > 1000) return
        if (section === "wifi") revealListTop()
        else if (section === "dns") revealItem(dnsRow)
        else if (section === "band") revealItem(bandSection)
        else if (section === "portal") revealItem(portalAction)
        else if (section === "header") panelFlick.contentY = 0
      }

      Connections {
        target: root
        function onFocusSectionChanged() { keyCatcher.revealSection(root.focusSection) }
        function onSelectedIndexChanged() { if (root.focusSection === "wifi") keyCatcher.revealSelectedRow() }
        function onOptionsSsidChanged() { if (root.optionsSsid !== "") keyCatcher.revealExpandedRow() }
        function onPasswordSsidChanged() { if (root.passwordSsid !== "") keyCatcher.revealExpandedRow() }
      }

      // Expanding a row grows the column after those signals fired; reveal
      // again once the new height lands so the expanded controls stay in view.
      Connections {
        target: column
        function onImplicitHeightChanged() {
          if ((root.optionsSsid !== "" || root.passwordSsid !== "")
            && Date.now() < root.expansionRevealUntilMs) keyCatcher.revealExpandedRow()
        }
      }

    Flickable {
      id: panelFlick
      anchors.fill: parent
      contentWidth: width
      contentHeight: column.implicitHeight
      clip: true
      boundsBehavior: Flickable.StopAtBounds
      flickableDirection: Flickable.VerticalFlick
      interactive: contentHeight > height + 1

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
          opacity: root.networkManagerAvailable || root.kind !== "disconnected" ? 1.0 : 0.5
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
              // A missing adapter is not a dead connection (iwlwifi probe
              // failures, no driver): the Wi-Fi list is hidden and nothing
              // can rescan or reconnect, so say the hardware is gone.
              if (root.wifiAdapterMissing) return Commons.I18n.t("network.noWifiAdapter")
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
            font.letterSpacing: Commons.I18n.letterSpacing(1.2)
            elide: Text.ElideRight
          }

          // While wired is the preferred kind, a connected Wi-Fi link is
          // otherwise invisible in the hero. Keep its essentials here.
          Text {
            visible: root.kind === "ethernet"
              && (!!root.connectedWifiNetwork || (root.wifiDevice && root.wifiDevice.connected))
            width: parent.width
            textFormat: Text.PlainText
            readonly property string wifiLine: {
              if (!root.connectedWifiNetwork && !(root.wifiDevice && root.wifiDevice.connected)) return ""
              var ssid = root.connectedWifiNetwork && root.connectedWifiNetwork.name
                ? root.connectedWifiNetwork.name : Commons.I18n.t("network.hidden")
              var parts = [Commons.I18n.t("network.wifi"), ssid]
              var strength = Model.connectedSignalStrength(
                root.connectedWifiNetwork ? root.connectedWifiNetwork.signalStrength : 0, root.activeApSignal)
              if (strength > 0) parts.push(Commons.I18n.formatNumber(strength) + "%")
              return parts.filter(function(part) { return part !== "" }).join(" · ")
            }
            text: wifiLine
            color: Qt.darker(root.bar.foreground, 1.4)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
            elide: Text.ElideRight
          }

          // With the adapter gone the panel has no Wi-Fi list and no
          // rescan to offer; point at the diagnostic that names the card.
          Text {
            id: heroNoAdapterHint
            textFormat: Text.PlainText
            width: parent.width
            text: root.wifiAdapterMissing ? Commons.I18n.t("network.noWifiAdapterHint") : ""
            visible: text !== ""
            color: Qt.darker(root.bar.foreground, 1.4)
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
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
        id: bandSection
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


      // Wi-Fi networks (only if a Wi-Fi station is available).
      PanelSeparator {
        visible: root.wifiStationAvailable
        foreground: root.bar.foreground
      }

      RowLayout {
        visible: root.wifiStationAvailable
        width: parent.width

        PanelSectionHeader {
          visible: root.scanning
          text: Commons.I18n.t("network.scanningWifi")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          Layout.alignment: Qt.AlignVCenter
        }

        Item { Layout.fillWidth: true }

        PanelActionButton {
          iconText: "󰑐"
          tooltipText: Commons.I18n.t("network.refreshNetworks")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          Layout.alignment: Qt.AlignVCenter
          onClicked: root.refreshWifiNetworks()
        }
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

        // Keyed rows, so a scan only adds, moves and removes the networks that
        // changed. A plain array would rebuild every row, prompt included.
        model: ScriptModel {
          objectProp: "ssid"
          values: root.wifiStationAvailable ? root.wifiNetworks : []
        }
        // The panel keeps the cursor. ListView's own would move with every
        // row added above it, taking the scroll position and focus along.
        currentIndex: -1

        // Scroll to the cursor when the user moves it, not when a scan does.
        Connections {
          target: root
          function onSelectedIndexChanged() {
            if (!root.wifiRowsUpdating && root.selectedIndex >= 0) networkList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
          }
          // A failed connect can reopen the prompt on a row scrolled away.
          function onPasswordSsidChanged() {
            var index = root.passwordSsid !== "" ? root.wifiIndexForSsid(root.passwordSsid) : -1
            if (index >= 0) networkList.positionViewAtIndex(index, ListView.Contain)
          }
        }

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
            if (row.isPasswordOpen || row.optionsOpen) networkList.positionViewAtIndex(index, ListView.Contain)
          }
          onHeightChanged: if (row.isPasswordOpen || row.optionsOpen) Qt.callLater(revealPrompt)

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
    // Per-network options sub-row: open for this row only, and never while
    // the passphrase prompt owns the space below the row.
    readonly property bool optionsOpen: !isPasswordOpen && root.optionsSsid !== "" && !!net && root.optionsSsid === net.ssid
    readonly property var profile: net ? root.profileForSsid(net.ssid) : null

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
        if (ours && root.shouldRepromptPassphrase(reason, row.requiresCredentials, root.isEnterpriseSecurity(row.net.security))) root.openPasswordPrompt(row.net.ssid)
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
      + (optionsOpen ? optionsPanel.implicitHeight + Style.spacing.md : 0)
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

      onContainsMouseChanged: if (containsMouse) root.hoverWifiRow(row.index, false)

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
      Row {
        id: rightAction
        visible: row.isKnown || row.requiresCredentials || row.canForget
        spacing: Style.space(2)
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter

        PanelActionButton {
          id: optionsButton
          visible: row.isKnown
          iconText: "󰒓"
          tooltipText: Commons.I18n.t("network.options")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          enabled: !root.busy
          onHovered: function(isHovered) {
            if (!isHovered) return
            root.hoverWifiRow(row.index, false)
          }
          onClicked: if (row.net) root.toggleNetworkOptions(row.net.ssid)
        }

        Item {
          visible: row.requiresCredentials || row.canForget
          width: Style.space(22)
          implicitHeight: lockIndicator.implicitHeight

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
          onContainsMouseChanged: if (containsMouse) root.hoverWifiRow(row.index, true)
          onClicked: if (row.net) root.forget(row.net)
        }

          PanelToolTip {
            visible: rightMouse.containsMouse || row.forgetFocused
            text: Commons.I18n.t("network.forgetNetwork")
            fontFamily: root.bar.fontFamily
          }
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
          // Connected, Failed, etc.). The column skips it when empty, so
          // rows without status keep a tight one-line look.
          text: row.statusText
          visible: row.statusText !== ""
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
        root.failureTimedOut = false
        root.failureValidationStderr = ""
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
          text: row.isFailed ? root.failureReason : Commons.I18n.t("network.connecting")
          wrapMode: Text.WordWrap
          leftPadding: Style.space(4)
          rightPadding: Style.space(4)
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

    // Per-network options for saved profiles: autoconnect and metered
    // toggles plus password copy. Same slide treatment as the passphrase
    // prompt above; the two never open together (see optionsOpen).
    Item {
      id: optionsPanel
      visible: opacity > 0
      opacity: row.optionsOpen ? 1 : 0
      Behavior on opacity {
        NumberAnimation { duration: Style.duration(row.optionsOpen ? 180 : 90); easing.type: Easing.OutCubic }
      }
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.top: rowMouse.bottom
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      anchors.topMargin: Style.space(4)
      implicitHeight: optionsColumn.implicitHeight
      height: implicitHeight
      clip: true

      Column {
        id: optionsColumn
        width: parent.width
        spacing: Style.space(4)

        Row {
          width: parent.width
          spacing: Style.space(8)

          Text {
            textFormat: Text.PlainText
            text: Commons.I18n.t("network.connectAutomatically")
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.bodySmall
            anchors.verticalCenter: parent.verticalCenter
          }

          ToggleSwitch {
            anchors.verticalCenter: parent.verticalCenter
            checked: row.profile ? row.profile.autoconnect : false
            busy: root.busy || optionProc.running
            enabled: !!row.profile
            hasCursor: row.optionsOpen && row.isSelected && root.optionsFocusIndex === 0
            foreground: root.bar.foreground
            onToggled: if (row.net) root.setAutoconnect(row.net.ssid, !checked)
          }
        }

        Row {
          width: parent.width
          spacing: Style.space(8)

          Text {
            textFormat: Text.PlainText
            text: Commons.I18n.t("network.meteredConnection")
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.bodySmall
            anchors.verticalCenter: parent.verticalCenter
          }

          ToggleSwitch {
            anchors.verticalCenter: parent.verticalCenter
            checked: row.profile ? root.meteredByUuid[row.profile.uuid] === true : false
            busy: root.busy || optionProc.running
            enabled: !!row.profile && (row.profile.uuid in root.meteredByUuid)
            hasCursor: row.optionsOpen && row.isSelected && root.optionsFocusIndex === 1
            foreground: root.bar.foreground
            onToggled: if (row.net) root.setMetered(row.net.ssid, !checked)
          }
        }

        Button {
          // No PSK exists to copy on enterprise profiles (incl. Suite-B);
          // the pipeline also refuses empty values, so this stays honest.
          visible: root.canCopyPasswordFor(row.net)
          text: root.copiedSsid !== "" && root.copiedSsid === (row.net ? row.net.ssid : "")
            ? Commons.I18n.t("network.copied")
            : Commons.I18n.t("network.copyPassword")
          foreground: root.bar.foreground
          fontFamily: root.bar.fontFamily
          bordered: true
          hasCursor: row.optionsOpen && row.isSelected && root.optionsFocusIndex === 2
          horizontalPadding: Style.spacing.controlPaddingX
          verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
          enabled: !!row.profile && !root.busy
          onClicked: if (row.net) root.copyProfilePassword(row.net.ssid)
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
