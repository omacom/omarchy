import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Bluetooth
import Quickshell.Services.Pipewire
import qs.Ui
import qs.Commons
import qs.Commons as Commons
import "Model.js" as Model

Panel {
  id: root
  moduleName: "omarchy.bluetooth"
  ipcTarget: "omarchy.bluetooth"
  // manageIpc: false so this panel can own the single IpcHandler the target
  // permits — needed for the toggleBluetooth method below.
  manageIpc: false

  // Address -> "connecting" | "disconnecting" | "forgetting".
  // The actual Bluetooth sequencing lives in bin/omarchy-bluetooth;
  // this map only keeps the panel responsive while BlueZ catches up.
  property var pendingActions: ({})

  readonly property var adapter: Bluetooth.defaultAdapter

  // True while this instance owes BlueZ a StopDiscovery: set when it starts
  // discovery (or opens onto a session already running) and cleared once
  // discovery is confirmed down after close. Ownership, not state — BlueZ's
  // Discovering property also reflects sessions other clients hold, which are
  // never this panel's to stop.
  property bool owesDiscoveryStop: false
  // Explicit, session-scoped override for protected audio. Stopping the
  // override also suppresses the normal no-audio retry until this panel is
  // closed, so a transient sink disappearance cannot immediately restart it.
  property bool forcedDiscovery: false
  property bool discoveryStoppedForSession: false
  readonly property var devices: Bluetooth.devices ? Bluetooth.devices.values : []
  readonly property var pipewireNodes: Pipewire.nodes ? Pipewire.nodes.values : []
  readonly property var defaultAudioSink: Pipewire.defaultAudioSink
  property var pendingAudioOutputDevice: null
  property int pendingAudioOutputAttempts: 0

  // PipeWire node metadata is lazy in Quickshell. Track the default sink so
  // node.name and device.api are populated before deciding whether to scan.
  PwObjectTracker { objects: root.defaultAudioSink ? [root.defaultAudioSink] : [] }

  function deviceLabel(device) {
    return Model.deviceLabel(device)
  }

  function isUuidLike(value) {
    return Model.isUuidLike(value)
  }

  function isAddressLike(value) {
    return Model.isAddressLike(value)
  }

  function hasHumanName(device) {
    return Model.hasHumanName(device)
  }

  readonly property var deviceGroups: Model.deviceLists(devices)
  readonly property var connectedDevices: deviceGroups.connected || []
  readonly property var knownDevices: deviceGroups.known || []
  readonly property var discoveredDevices: deviceGroups.discovered || []

  readonly property string icon: {
    if (!adapter) return ""
    if (!adapter.enabled) return "󰂲"
    if (connectedDevices.length > 0) return "󰂱"
    return "󰂯"
  }

  property int phraseIndex: 0
  readonly property var activePhrases: [
    Commons.I18n.t("bluetooth.phrase1"),
    Commons.I18n.t("bluetooth.phrase2"),
    Commons.I18n.t("bluetooth.phrase3"),
    Commons.I18n.t("bluetooth.phrase4"),
    Commons.I18n.t("bluetooth.phrase5"),
    Commons.I18n.t("bluetooth.phrase6"),
    Commons.I18n.t("bluetooth.phrase7"),
    Commons.I18n.t("bluetooth.phrase8")
  ]
  readonly property bool scanActionVisible: adapter && adapter.enabled
    && (connectedBluetoothAudio || forcedDiscovery || discoveryStoppedForSession)
  readonly property bool rotatingPhrases: adapter && adapter.enabled
    && !connectedBluetoothAudio && !forcedDiscovery
  readonly property string heroStatusText: {
    if (!adapter) return Commons.I18n.t("bluetooth.noAdapter")
    if (!adapter.enabled) return Commons.I18n.t("bluetooth.turnedOff")
    if (forcedDiscovery) return Commons.I18n.t("bluetooth.scanning")
    if (connectedBluetoothAudio) return Commons.I18n.t("bluetooth.audioProtected")
    return activePhrases[phraseIndex % activePhrases.length]
  }

  // Single cursor model shared by keyboard and mouse. Sections:
  //   "scan"       — one-shot discovery override while audio is protected.
  //   "connected"  — currently connected devices; Enter disconnects.
  //   "known"      — remembered devices; Enter connects.
  //   "discovered" — unremembered devices visible while scanning; Enter connects.
  // Visuals always come from CursorSurface (hasCursor / current),
  // never from containsMouse. Mouse hover updates root cursor state too,
  // guaranteeing one highlight on screen.
  // The key follows the selected device; section and index are its last
  // position and let navigation fall back to a nearby row if it disappears.
  property var cursor: ({ key: "", section: "header", index: 0 })
  readonly property string focusSection: cursor.section
  readonly property int selectedIndex: cursor.index
  readonly property string focusedDeviceKey: cursor.key
  property bool actionFocused: false
  property bool cursorActive: false
  property var expandedDiscoveryGroups: ({})
  readonly property var discoveredRows: Model.discoveryRows(discoveredDevices, expandedDiscoveryGroups, focusedDeviceKey)

  // "header" is a virtual section for the hero Bluetooth on/off toggle; it
  // sits above the device sections so the adapter can be toggled by keyboard
  // even when it is off and no device rows exist.
  readonly property bool headerHasCursor: cursorActive && focusSection === "header"
  readonly property string toggleHint: root.adapter && root.adapter.enabled ? Commons.I18n.t("bluetooth.turnOff") : Commons.I18n.t("bluetooth.turnOn")

  readonly property color hoverFill: bar
    ? Style.hoverFillFor(bar.foreground, Commons.Color.accent)
    : "transparent"
  readonly property color selectedFill: bar
    ? Style.selectedFillFor(bar.foreground, Commons.Color.accent)
    : "transparent"

  function sectionCount(section) {
    if (section === "scan") return scanActionVisible ? 1 : 0
    return devicesForSection(section).length
  }

  readonly property var visibleSections: {
    var sections = []
    if (scanActionVisible) sections.push("scan")
    var deviceSections = Model.visibleSections(deviceGroups, adapter && adapter.discovering)
    for (var i = 0; i < deviceSections.length; i++) sections.push(deviceSections[i])
    return sections
  }

  function devicesForSection(section) {
    return section === "discovered" ? discoveredRows : Model.sectionDevices(deviceGroups, section)
  }

  // The scrollable half of the panel — remembered devices, then whatever the
  // scan turned up — flattened into one model so a ListView can own the
  // viewport. Each entry carries the section it came from, which is what lets
  // the delegate and the cursor keep working in section-relative terms.
  readonly property var scrollRows: {
    var rows = []
    for (var k = 0; k < knownDevices.length; k++)
      rows.push({ dev: Model.deviceRow(knownDevices[k]), section: "known", indexInSection: k })
    if (adapter && adapter.discovering)
      for (var d = 0; d < discoveredRows.length; d++)
        rows.push({ dev: discoveredRows[d], section: "discovered", indexInSection: d })
    return rows
  }

  // Connected devices render above the scroll area; same primitives-only
  // projection so those delegates never hold Device QObject wrappers either.
  readonly property var connectedRows: {
    var rows = []
    for (var i = 0; i < connectedDevices.length; i++)
      rows.push(Model.deviceRow(connectedDevices[i]))
    return rows
  }

  readonly property var scrollRowsByKey: {
    var rows = new Map()
    for (var i = 0; i < scrollRows.length; i++) rows.set(Model.rowKey(scrollRows[i].dev), scrollRows[i])
    return rows
  }

  // Live BlueZ device behind a row. Rows carry primitives only, so actions
  // resolve the backend object here rather than holding a wrapper that can
  // dangle mid-incubation. `devices` is already the raw device array (see the
  // property declaration), so it is iterated directly.
  function deviceFor(row) {
    var key = Model.rowKey(row)
    if (!key || row.groupKey) return null
    var sections = [connectedDevices, knownDevices, discoveredDevices]
    for (var s = 0; s < sections.length; s++) {
      var list = sections[s]
      for (var i = 0; i < list.length; i++) {
        if (Model.rowKey(list[i]) === key) return list[i]
      }
    }
    return null
  }

  function toggleDiscoveryGroup(row) {
    var expanded = Model.cloneMap(expandedDiscoveryGroups)
    if (row.expanded) delete expanded[row.groupKey]
    else expanded[row.groupKey] = true
    expandedDiscoveryGroups = expanded
  }

  // The hero and connected devices live outside the scroll area.
  readonly property int scrollRowIndex: {
    if (!focusedDeviceKey) return -1
    for (var i = 0; i < scrollRows.length; i++) {
      if (Model.rowKey(scrollRows[i].dev) === focusedDeviceKey) return i
    }
    return -1
  }

  // A row opens a section when it is the first of its kind in the flat list.
  function scrollSectionTitle(index) {
    var rows = scrollRows
    if (index < 0 || index >= rows.length) return ""
    if (index > 0 && rows[index - 1].section === rows[index].section) return ""
    return rows[index].section === "known" ? Commons.I18n.t("bluetooth.paired") : Commons.I18n.t("bluetooth.available")
  }

  function audioSinks() {
    var sinks = []
    for (var i = 0; i < pipewireNodes.length; i++) {
      var node = pipewireNodes[i]
      if (node && node.isSink && !node.isStream) sinks.push(node)
    }
    return sinks
  }

  function bluetoothAudioSink(device) {
    var sinks = audioSinks()
    for (var i = 0; i < sinks.length; i++) {
      if (Model.bluetoothSinkMatchesDevice(sinks[i], device)) return sinks[i]
    }
    return null
  }

  // Discovery shares the Bluetooth controller with A2DP. On controllers that
  // cannot sustain both reliably, opening this panel must not start a scan
  // while a connected Bluetooth audio sink exists.
  readonly property bool connectedBluetoothAudio: {
    var defaultSinkText = Model.nodeText(defaultAudioSink)
    if (defaultSinkText.indexOf("bluez_output") >= 0 || defaultSinkText.indexOf("bluez5") >= 0)
      return true

    for (var i = 0; i < connectedDevices.length; i++) {
      if (bluetoothAudioSink(connectedDevices[i])) return true
    }
    return false
  }

  function startForcedDiscovery() {
    if (!opened || adapter === null || !adapter.enabled) return
    discoveryStoppedForSession = false
    forcedDiscovery = true
    owesDiscoveryStop = true
    adapter.discovering = true
  }

  function stopForcedDiscovery() {
    if (!forcedDiscovery && !discoveryStoppedForSession) return
    forcedDiscovery = false
    discoveryStoppedForSession = true
    if (owesDiscoveryStop && adapter !== null && adapter.discovering)
      adapter.discovering = false
  }

  function toggleForcedDiscovery() {
    if (forcedDiscovery) stopForcedDiscovery()
    else startForcedDiscovery()
  }

  onConnectedBluetoothAudioChanged: {
    // Also cover a headset connected from this panel while discovery is still
    // running: settle the scan as soon as its PipeWire sink appears.
    if (connectedBluetoothAudio && !forcedDiscovery && owesDiscoveryStop
        && adapter !== null && adapter.discovering)
      adapter.discovering = false
  }

  function setDefaultAudioSink(sink) {
    if (!sink) return
    Pipewire.preferredDefaultAudioSink = sink
    if (sink.id !== undefined && sink.name) {
      Quickshell.execDetached([
        "omarchy-audio-output-set-default",
        String(sink.id),
        String(sink.name)
      ])
    }
  }

  function scheduleAudioOutputSwitch(device) {
    pendingAudioOutputDevice = {
      address: device && device.address ? device.address : "",
      name: device && device.name ? device.name : "",
      deviceName: device && device.deviceName ? device.deviceName : ""
    }
    pendingAudioOutputAttempts = 0
    audioSwitchTimer.restart()
  }

  function switchPendingAudioOutput() {
    if (!pendingAudioOutputDevice) return

    var sink = bluetoothAudioSink(pendingAudioOutputDevice)
    if (sink) {
      setDefaultAudioSink(sink)
      pendingAudioOutputDevice = null
      audioSwitchTimer.stop()
      return
    }

    pendingAudioOutputAttempts += 1
    if (pendingAudioOutputAttempts >= 8) {
      pendingAudioOutputDevice = null
      return
    }
    audioSwitchTimer.restart()
  }

  function deviceAt(section, index) {
    var list = devicesForSection(section)
    return index >= 0 && index < list.length ? list[index] : null
  }

  function cloneMap(map) {
    return Model.cloneMap(map)
  }

  function pendingAction(address) {
    return Model.pendingAction(pendingActions, address)
  }

  function setPendingAction(address, action) {
    if (!address) return
    pendingActions = Model.withPendingAction(pendingActions, address, action)
    if (action) pendingTimeout.restart()
  }

  function deviceCommand(action, address) {
    return ["omarchy-bluetooth", action, "--", address]
  }

  function runDeviceAction(device, action, pending) {
    if (!device || !device.address) return
    setPendingAction(device.address, pending)
    Quickshell.execDetached(deviceCommand(action, device.address))
  }

  function connectDevice(device) {
    if (!device || device.connected) return
    if (device.paired || device.bonded || device.trusted) runDeviceAction(device, "connect", "connecting")
    else runDeviceAction(device, "pair", "connecting")
  }

  function disconnectDevice(device) {
    if (!device || !device.address) return
    if (!device.connected) return
    setPendingAction(device.address, "disconnecting")
    // Keep the native D-Bus disconnect so devices on a secondary adapter drop
    // too, alongside the CLI call on the default controller.
    if (device.disconnect) device.disconnect()
    Quickshell.execDetached(deviceCommand("disconnect", device.address))
  }

  function forgetDevice(device) {
    if (!device || !device.address) return
    runDeviceAction(device, "forget", "forgetting")
  }

  function syncPendingActions() {
    var next = cloneMap(pendingActions)
    var changed = false

    for (var address in next) {
      var action = next[address]
      var found = null

      for (var i = 0; i < devices.length; i++) {
        var d = devices[i]
        if (d && d.address === address) {
          found = d
          break
        }
      }

      var finishedConnecting = action === "connecting" && found && found.connected
      if (finishedConnecting
          || (action === "disconnecting" && found && !found.connected)
          || (action === "forgetting" && (!found || (!found.paired && !found.bonded && !found.trusted)))) {
        if (finishedConnecting) scheduleAudioOutputSwitch(found)
        delete next[address]
        changed = true
      }
    }

    if (changed) pendingActions = next
  }

  function selectCursor(section, index, action) {
    var key = Model.rowKey(deviceAt(section, index))
    if (key !== focusedDeviceKey || section !== focusSection || index !== selectedIndex)
      cursor = { key: key, section: section, index: index }
    actionFocused = action
  }

  // Keep the address chosen by the user separate from its current list index.
  function moveCursor(delta) {
    reselectFocusedDevice()
    cursorActive = true
    var sections = ["header"].concat(visibleSections)
    var sectionIndex = sections.indexOf(focusSection)
    var index = selectedIndex + delta
    if (index >= 0 && index < sectionCount(focusSection)) {
      selectCursor(focusSection, index, false)
      revealCursor()
      return
    }

    var nextSection = sections[sectionIndex + delta]
    if (nextSection) {
      selectCursor(nextSection, delta < 0 ? Math.max(0, sectionCount(nextSection) - 1) : 0, false)
      revealCursor()
    }
  }

  function revealCursor() {
    if (panel.loadedContent) panel.loadedContent.revealDeviceCursor()
  }

  function setHeaderCursor() {
    cursorActive = true
    selectCursor("header", 0, false)
  }

  // Geometry changes can deliver hover events with a stationary pointer.
  property point lastPointerPosition: Qt.point(-1, -1)
  function hoverRow(row, position, action) {
    if (position.x === lastPointerPosition.x && position.y === lastPointerPosition.y) return
    lastPointerPosition = position
    cursorActive = true
    selectCursor(row.sectionName, row.rowIndex, action)
  }

  function moveCursorH(delta) {
    reselectFocusedDevice()
    if (!cursorActive) { cursorActive = true; return }
    if (focusSection !== "known" && focusSection !== "connected") return
    var dev = deviceAt(focusSection, selectedIndex)
    if (!dev || !dev.address) return
    if (delta > 0) actionFocused = true
    else if (delta < 0) actionFocused = false
  }

  function activateCursor() {
    if (!reselectFocusedDevice()) return
    if (focusSection === "header") {
      toggleBluetooth()
      return
    }
    if (focusSection === "scan") {
      toggleForcedDiscovery()
      return
    }
    if (actionFocused) {
      deleteSelected()
      return
    }

    if (focusSection === "connected" || focusSection === "known") {
      var dev = deviceAt(focusSection, selectedIndex)
      if (!dev) return
      if (dev.connected) disconnectDevice(dev)
      else connectDevice(dev)
      return
    }
    if (focusSection === "discovered") {
      var row = discoveredRows[selectedIndex]
      if (!row) return
      if (row.groupKey) {
        toggleDiscoveryGroup(row)
        return
      }
      var d = deviceFor(row)
      if (d) connectDevice(d)
    }
  }

  // 'x' forgets remembered devices. For connected devices this first
  // disconnects, then removes the BlueZ pairing record via omarchy-bluetooth.
  function deleteSelected() {
    if (!reselectFocusedDevice()) return
    if (focusSection !== "known" && focusSection !== "connected") return
    var dev = deviceAt(focusSection, selectedIndex)
    if (!dev) return
    forgetDevice(dev)
  }

  onOpenedChanged: {
    if (opened) {
      forcedDiscovery = false
      discoveryStoppedForSession = false
      // Adopt a discovery session that is already running — a popout handoff
      // from another monitor, or one leaked by an instance that could not
      // finish its own stop — so this close settles it either way.
      if (adapter !== null && adapter.discovering) owesDiscoveryStop = true
      if (connectedBluetoothAudio && owesDiscoveryStop) adapter.discovering = false
      expandedDiscoveryGroups = ({})
      lastPointerPosition = Qt.point(-1, -1)
      selectCursor(visibleSections[0] || "header", 0, false)
      cursorActive = false
    } else {
      // A forced scan belongs only to this visible panel session. The
      // discoveryStop timer owns both confirmed and late-confirming stops.
      forcedDiscovery = false
      discoveryStoppedForSession = false
    }
  }

  // Another per-monitor instance of this widget whose panel is open, if any.
  // All instances share the default adapter, and switching the popout to a
  // different monitor closes one instance as it opens the next, so the
  // closing side has to leave the scan alone for the side still on screen.
  function openSibling() {
    if (!bar || typeof bar.moduleWidgets !== "function") return null
    var items = bar.moduleWidgets(moduleName)
    for (var i = 0; i < items.length; i++) {
      if (items[i] && items[i] !== root && items[i].opened === true) return items[i]
    }
    return null
  }

  function reselectFocusedDevice() {
    if (focusSection === "header" || (focusSection === "scan" && scanActionVisible)) return true
    var sections = visibleSections
    for (var s = 0; s < sections.length; s++) {
      var section = sections[s]
      var list = devicesForSection(section)
      for (var i = 0; i < list.length; i++) {
        if (Model.rowKey(list[i]) === focusedDeviceKey) {
          selectCursor(section, i, section !== "discovered" && actionFocused)
          return true
        }
      }
    }

    // A vanished row may leave a fallback for navigation, but a pending
    // Enter or Delete must never act on that fallback.
    cursorActive = false
    if (sections.indexOf(focusSection) !== -1)
      selectCursor(focusSection, Math.min(selectedIndex, sectionCount(focusSection) - 1), false)
    else
      selectCursor(sections[0] || "header", 0, false)
    return false
  }

  function refreshDeviceCursor() {
    reselectFocusedDevice()
    syncPendingActions()
  }

  onDeviceGroupsChanged: Qt.callLater(refreshDeviceCursor)
  onVisibleSectionsChanged: Qt.callLater(refreshDeviceCursor)
  onDiscoveredRowsChanged: Qt.callLater(refreshDeviceCursor)

  readonly property bool panelAvailable: adapter !== null
  visible: panelAvailable
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  // BlueZ rejects StartDiscovery while the adapter is still powering up, and
  // discovery can also time out on its own. While the panel is open, keep
  // nudging it back on when no Bluetooth audio is active or the user has
  // explicitly chosen the one-shot override.
  Timer {
    id: discoveryRetry
    interval: 1000
    repeat: true
    triggeredOnStart: true
    running: root.opened && root.adapter !== null && root.adapter.enabled
      && !root.discoveryStoppedForSession
      && (!root.connectedBluetoothAudio || root.forcedDiscovery)
      && !root.adapter.discovering
    onTriggered: {
      root.owesDiscoveryStop = true
      root.adapter.discovering = true
    }
  }

  // The way back down. The BlueZ discovery session behind adapter.discovering
  // is held by quickshell's D-Bus connection, so nothing ends it at close:
  // without this timer, one visit to the panel left the radio in inquiry
  // until the next shell restart, starving A2DP audio on the same controller
  // into stutters.
  //
  // A timer bound to the confirmed state rather than a write at close time:
  // quickshell only forwards a discovering write that differs from the last
  // state BlueZ reported, so a stop issued while a just-fired StartDiscovery
  // is still awaiting confirmation would be swallowed and leak the session.
  // Binding to adapter.discovering means a confirmation landing at any point
  // after close re-arms the stop, and a reopen inside the first interval
  // keeps the scan running uninterrupted. Attempts are bounded so a session
  // some other BlueZ client keeps up cannot draw StopDiscovery fire forever.
  Timer {
    id: discoveryStop
    interval: 1000
    repeat: true
    property int attempts: 0
    running: !root.opened && root.owesDiscoveryStop && root.adapter !== null && root.adapter.discovering === true
    onRunningChanged: if (running) attempts = 0
    onTriggered: {
      // The scan now serves the open panel, so the debt moves with it — B may
      // have opened before BlueZ confirmed A's start, in which case B's own
      // open-time adoption saw nothing to adopt.
      var sibling = root.openSibling()
      if (sibling) {
        sibling.owesDiscoveryStop = true
        root.owesDiscoveryStop = false
        return
      }
      attempts += 1
      if (attempts > 3) { root.owesDiscoveryStop = false; return }
      root.adapter.discovering = false
    }
  }

  // The debt is settled the moment BlueZ reports discovery down — whether
  // because the stop above landed or the session ended some other way — so a
  // stale claim never touches a scan another client starts later. While the
  // panel is open, discoveryRetry re-incurs it as it restarts the scan.
  Connections {
    target: root.adapter
    function onDiscoveringChanged() {
      if (!root.adapter.discovering) {
        root.owesDiscoveryStop = false
      } else if (root.owesDiscoveryStop) {
        var sibling = !root.opened ? root.openSibling() : null
        if (sibling) {
          sibling.owesDiscoveryStop = true
          root.owesDiscoveryStop = false
          if (!sibling.discoveryStoppedForSession
              && (!sibling.connectedBluetoothAudio || sibling.forcedDiscovery))
            return
          root.adapter.discovering = false
          return
        }
        if (root.discoveryStoppedForSession
            || (root.connectedBluetoothAudio && !root.forcedDiscovery)) {
          // Catch a StartDiscovery confirmation that arrives after protection
          // or the explicit stop was requested.
          root.adapter.discovering = false
        }
      }
    }
    function onEnabledChanged() {
      if (!root.adapter.enabled) {
        root.forcedDiscovery = false
        root.discoveryStoppedForSession = false
      }
    }
  }

  // A destroyed instance cannot wait for BlueZ confirmations, so it hands any
  // debt to a surviving sibling — whose declarative stop catches even a start
  // confirmed after this object is gone — and only writes the stop directly
  // when it is the last one standing.
  Component.onDestruction: {
    if (!owesDiscoveryStop) return
    var items = bar && typeof bar.moduleWidgets === "function" ? bar.moduleWidgets(moduleName) : []
    for (var i = 0; i < items.length; i++) {
      if (items[i] && items[i] !== root) { items[i].owesDiscoveryStop = true; return }
    }
    if (adapter !== null && adapter.discovering) adapter.discovering = false
  }

  Timer {
    id: pendingTimeout
    interval: 20000
    repeat: false
    onTriggered: root.pendingActions = ({})
  }

  Timer {
    id: audioSwitchTimer
    interval: 500
    repeat: false
    onTriggered: root.switchPendingAudioOutput()
  }

  Timer {
    id: phraseTimer
    interval: 2800
    running: root.opened && root.rotatingPhrases
    repeat: true
    onTriggered: phraseSwap.restart()
  }

  SequentialAnimation {
    id: phraseSwap
    PropertyAnimation {
      target: panel.loadedContent ? panel.loadedContent.heroStatus : null; property: "opacity"
      to: 0.0; duration: Style.duration(150); easing.type: Easing.OutCubic
    }
    ScriptAction {
      script: root.phraseIndex = (root.phraseIndex + 1) % root.activePhrases.length
    }
    PropertyAnimation {
      target: panel.loadedContent ? panel.loadedContent.heroStatus : null; property: "opacity"
      to: 1.0; duration: Style.duration(200); easing.type: Easing.OutCubic
    }
  }

  Connections {
    target: root
    function onRotatingPhrasesChanged() {
      if (!root.rotatingPhrases) {
        phraseSwap.stop()
        if (panel.loadedContent) panel.loadedContent.heroStatus.opacity = 1.0
      }
    }
  }

  // Not adapter.enabled: that writes BlueZ's Powered, which nothing persists, so
  // the adapter came back on at the next boot. omarchy-bluetooth delegates power
  // changes to omarchy-bluetooth-power, moving the rfkill soft block so
  // systemd-rfkill restores it across reboots. Powered still follows the block,
  // so the switch and icon read it as before.
  //
  // Asking for a direction rather than a toggle: the helper runs detached and the
  // switch only moves once BlueZ catches up, so a second click inside that window
  // would re-read the old state and undo the first.
  function toggleBluetooth() {
    if (!adapter) return
    Quickshell.execDetached(["omarchy-bluetooth", adapter.enabled ? "off" : "on"])
  }

  ShellIpc {
    target: "omarchy.bluetooth"

    function open() { root.open() }
    function close() { root.close() }
    function show() { root.open() }
    function hide() { root.close() }
    function toggle() { root.toggle() }
    function toggleBluetooth() { root.toggleBluetooth() }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.icon
    onPressed: function(b) {
      if (b === Qt.RightButton) root.toggleBluetooth()
      else root.toggle()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(380))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias heroStatus: heroStatus
      function revealDeviceCursor() { Qt.callLater(deviceListView.revealCursor) }
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) {
          root.cursorActive = true
          root.revealCursor()
          return
        }
        if (dy !== 0) root.moveCursor(dy)
        else if (dx !== 0) root.moveCursorH(dx)
      }
      onActivateRequested: if (root.cursorActive) root.activateCursor()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onDeleteRequested: if (root.cursorActive) root.deleteSelected()
      onTextKey: function(t) {
        if (t === "b" || t === "B") root.toggleBluetooth()
      }

      Column {
        id: column
        anchors.fill: parent
        spacing: Style.space(14)

        // ---------- Hero: Bluetooth icon · status ----------
        Item {
          width: parent.width
          implicitHeight: Math.max(heroIcon.implicitHeight, heroLabels.implicitHeight, powerSwitch.implicitHeight)

          // Status only — the switch owns toggling, mouse and keyboard alike.
          Text {
            id: heroIcon
            textFormat: Text.PlainText
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: root.icon
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.display
            opacity: root.adapter && root.adapter.enabled ? 1.0 : 0.5
          }

          // Compact on/off switch on the trailing edge of the hero, and the
          // header's only cursor target.
          ToggleSwitch {
            id: powerSwitch
            visible: !!root.adapter
            checked: !!root.adapter && root.adapter.enabled
            hasCursor: root.headerHasCursor
            foreground: root.bar.foreground
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            onHovered: function(on) { if (on) root.setHeaderCursor() }
            onToggled: root.toggleBluetooth()

            PanelToolTip {
              visible: powerSwitch.containsMouse
              text: root.toggleHint
              fontFamily: root.bar.fontFamily
            }
          }

          Column {
            id: heroLabels
            anchors.left: heroIcon.right
            anchors.leftMargin: Style.heroTitleInset(heroIcon.width)
            anchors.right: parent.right
            anchors.rightMargin: powerSwitch.visible ? powerSwitch.width + Style.space(12) : 0
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(2)

            Text {
              text: Commons.I18n.t("bluetooth.title")
              textFormat: Text.PlainText
              color: root.bar.foreground
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.title
              font.bold: true
              elide: Text.ElideRight
              width: parent.width
            }

            Text {
              id: heroStatus
              textFormat: Text.PlainText
              text: root.heroStatusText.toUpperCase()
              color: Qt.darker(root.bar.foreground, 1.4)
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.caption
              font.bold: true
              font.letterSpacing: Commons.I18n.letterSpacing(1.2)
              elide: Text.ElideRight
              width: parent.width
            }
          }
        }

        // Scrollable device list — capped so a noisy neighborhood doesn't
        // grow the popup past the screen.
        PanelSeparator {
          foreground: root.bar.foreground
        }

        // Explicit escape hatch for controllers that cannot scan and stream
        // reliably at the same time. It is deliberately a panel-session
        // action rather than a persistent preference.
        CursorSurface {
          id: scanAction
          visible: root.scanActionVisible
          width: parent.width
          implicitHeight: scanActionContent.implicitHeight + Style.spacing.md * 2
          hasCursor: root.cursorActive && root.focusSection === "scan"
          current: root.forcedDiscovery
          bordered: true
          foreground: root.bar.foreground
          fill: root.hoverFill
          currentFill: root.selectedFill

          MouseArea {
            id: scanActionMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onContainsMouseChanged: if (containsMouse) {
              root.cursorActive = true
              root.selectCursor("scan", 0, false)
            }
            onClicked: root.toggleForcedDiscovery()
          }

          PanelToolTip {
            visible: scanActionMouse.containsMouse
            text: root.forcedDiscovery ? Commons.I18n.t("bluetooth.stopDiscovery") : Commons.I18n.t("bluetooth.allowDiscovery")
            fontFamily: root.bar.fontFamily
          }

          Item {
            id: scanActionContent
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: Style.space(10)
            anchors.rightMargin: Style.space(10)
            implicitHeight: Math.max(scanActionIcon.implicitHeight, scanActionLabels.implicitHeight, scanActionChevron.implicitHeight)

            Text {
              id: scanActionIcon
              anchors.left: parent.left
              anchors.verticalCenter: parent.verticalCenter
              text: "󰑐"
              color: root.bar.foreground
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.heading
            }

            Column {
              id: scanActionLabels
              anchors.left: scanActionIcon.right
              anchors.leftMargin: Style.space(10)
              anchors.right: scanActionChevron.left
              anchors.rightMargin: Style.space(8)
              anchors.verticalCenter: parent.verticalCenter
              spacing: Style.space(1)

              Text {
                textFormat: Text.PlainText
                width: parent.width
                text: root.forcedDiscovery ? Commons.I18n.t("bluetooth.stopScanning") : Commons.I18n.t("bluetooth.scanAnyway")
                color: root.bar.foreground
                font.family: root.bar.fontFamily
                font.pixelSize: Style.font.body
                font.bold: true
                elide: Text.ElideRight
              }

              Text {
                textFormat: Text.PlainText
                width: parent.width
                text: root.forcedDiscovery
                  ? Commons.I18n.t("bluetooth.discoveryEnabled")
                  : Commons.I18n.t("bluetooth.scanAudioWarning")
                color: Qt.darker(root.bar.foreground, 1.5)
                font.family: root.bar.fontFamily
                font.pixelSize: Style.font.caption
                elide: Text.ElideRight
              }
            }

            Text {
              id: scanActionChevron
              textFormat: Text.PlainText
              anchors.right: parent.right
              anchors.verticalCenter: parent.verticalCenter
              text: root.forcedDiscovery ? "󰅖" : "󰅂"
              color: Qt.darker(root.bar.foreground, 1.25)
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.heading
            }
          }
        }

        Column {
          id: connectedList
          visible: root.connectedDevices.length > 0
          width: parent.width
          spacing: Style.space(4)

          PanelSectionHeader {
            text: Commons.I18n.t("bluetooth.connected")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
            bottomPadding: Style.space(6)
          }

          Repeater {
            model: root.connectedRows
            DeviceRow {
              required property var modelData
              required property int index
              width: connectedList.width
              dev: modelData
              rowIndex: index
              sectionName: "connected"
              isDiscovered: false
            }
          }
        }

        PanelSeparator {
          visible: root.connectedDevices.length > 0 && root.scrollRows.length > 0
          foreground: root.bar.foreground
        }

        // Reconcile by identity so discovery updates keep the existing
        // delegates and scroll position.
        ListView {
          id: deviceListView
          width: parent.width
          height: Math.min(contentHeight, Style.space(400))
          spacing: Style.space(4)
          clip: true
          boundsBehavior: Flickable.StopAtBounds
          interactive: contentHeight > height

          ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

          model: ListModel { id: scrollModel }
          currentIndex: -1
          function revealCursor() {
            var index = root.scrollRowIndex
            if (index >= 0) positionViewAtIndex(index, ListView.Contain)
          }

          function refreshRows() {
            var rows = root.scrollRows
            var rowsByKey = root.scrollRowsByKey
            for (var i = scrollModel.count - 1; i >= 0; i--) {
              if (!rowsByKey.has(scrollModel.get(i).deviceKey)) scrollModel.remove(i)
            }
            for (var index = 0; index < rows.length; index++) {
              var key = Model.rowKey(rows[index].dev)
              var existing = index
              while (existing < scrollModel.count && scrollModel.get(existing).deviceKey !== key) existing++
              if (existing === scrollModel.count)
                scrollModel.insert(index, { deviceKey: key })
              else if (existing !== index)
                scrollModel.move(existing, index, 1)
            }
          }

          Component.onCompleted: refreshRows()
          Connections {
            target: root
            function onScrollRowsByKeyChanged() { deviceListView.refreshRows() }
          }

          delegate: Item {
            required property string deviceKey
            required property int index
            readonly property var rowData: root.scrollRowsByKey.get(deviceKey)
            readonly property string sectionTitle: root.scrollSectionTitle(index)

            width: ListView.view.width
            height: delegateColumn.implicitHeight

            Column {
              id: delegateColumn
              width: parent.width
              spacing: Style.space(10)
              // Rows sit close; a section break keeps the wider gap.
              topPadding: index > 0 && sectionTitle !== "" ? Style.space(6) : 0

              PanelSeparator {
                visible: index > 0 && sectionTitle !== ""
                foreground: root.bar.foreground
              }

              PanelSectionHeader {
                visible: sectionTitle !== ""
                text: sectionTitle
                foreground: root.bar.foreground
                fontFamily: root.bar.fontFamily
              }

              DeviceRow {
                width: parent.width
                dev: rowData ? rowData.dev : null
                rowIndex: rowData ? rowData.indexInSection : -1
                sectionName: rowData ? rowData.section : ""
                isDiscovered: sectionName === "discovered"
              }
            }
          }
        }

        Text {
          textFormat: Text.PlainText
          visible: root.connectedDevices.length === 0 && root.scrollRows.length === 0
          text: !root.adapter ? Commons.I18n.t("bluetooth.noBluetoothAdapter")
              : !root.adapter.enabled ? Commons.I18n.t("bluetooth.turnOnToScan")
              : Commons.I18n.t("bluetooth.scanning")
          color: Qt.darker(root.bar.foreground, 1.5)
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.bodySmall
          wrapMode: Text.WordWrap
          width: parent.width
        }
      }
    }
  }

  // Two-line device row showing name + live status. Pending state is owned
  // by the panel so it survives rows moving between sections.
  component DeviceRow: CursorSurface {
    id: row
    required property var dev
    required property int rowIndex
    required property string sectionName
    required property bool isDiscovered

    readonly property bool isConnected: !!(dev && dev.connected)
    readonly property int devState: dev && dev.state !== undefined ? dev.state : -1
    readonly property string action: root.pendingAction(dev ? dev.address : "")
    readonly property string actionTooltip: {
      if (!dev || dev.groupKey) return ""
      if (isConnected) return Commons.I18n.t("bluetooth.disconnect")
      if (isDiscovered) return Commons.I18n.t("bluetooth.pair")
      return Commons.I18n.t("bluetooth.connect")
    }

    readonly property bool rowSelected: root.cursorActive && Model.rowKey(dev) === root.focusedDeviceKey && !!root.focusedDeviceKey
    readonly property bool forgetAvailable: (sectionName === "known" || sectionName === "connected") && !isDiscovered
    readonly property bool showForgetButton: forgetAvailable && (rowMouse.containsMouse || rowSelected)

    hasCursor: rowSelected && !root.actionFocused
    current: isConnected
    foreground: root.bar.foreground
    fill: root.hoverFill
    currentFill: root.selectedFill

    readonly property string statusText: {
      if (!dev) return ""
      if (dev.showAddress && action === "" && devState !== 3 && !dev.pairing) return dev.address
      if (action === "forgetting") return Commons.I18n.t("bluetooth.forgetting")
      if (action === "disconnecting" || devState === 2) return Commons.I18n.t("bluetooth.disconnecting")
      if (isConnected) {
        if (dev.batteryAvailable) return Commons.I18n.formatNumber(Math.round(dev.battery * 100)) + "%"
        return sectionName === "connected" ? "" : Commons.I18n.t("bluetooth.connectedStatus")
      }
      if (action === "connecting" || devState === 3 || dev.pairing === true) return Commons.I18n.t("bluetooth.connecting")
      if (isDiscovered) return ""
      return ""
    }

    readonly property color statusColor: {
      if (isConnected) return root.bar.foreground
      if (action !== "" || devState === 3 || (dev && dev.pairing)) return root.bar.foreground
      return Qt.darker(root.bar.foreground, 1.5)
    }

    implicitHeight: rowContent.implicitHeight + Style.spacing.rowPaddingX

    MouseArea {
      id: rowMouse
      anchors.fill: parent
      hoverEnabled: true
      acceptedButtons: Qt.LeftButton | Qt.RightButton
      cursorShape: row.dev ? Qt.PointingHandCursor : Qt.ArrowCursor

      onPositionChanged: function(mouse) {
        root.hoverRow(row, mapToGlobal(mouse.x, mouse.y), false)
      }

      onClicked: function(mouse) {
        root.cursorActive = true
        root.selectCursor(row.sectionName, row.rowIndex, false)
        if (row.dev && row.dev.groupKey) {
          if (mouse.button === Qt.LeftButton) root.toggleDiscoveryGroup(row.dev)
          return
        }
        var dev = root.deviceFor(row.dev)
        if (!dev) return
        if (mouse.button === Qt.RightButton) {
          if (row.isConnected) root.disconnectDevice(dev)
          else if (!row.isDiscovered) root.forgetDevice(dev)
          return
        }
        if (row.isConnected) root.disconnectDevice(dev)
        else root.connectDevice(dev)
      }
    }

    PanelToolTip {
      visible: row.actionTooltip !== "" && rowMouse.containsMouse && !root.actionFocused
      text: row.actionTooltip
      fontFamily: root.bar.fontFamily
    }

    Item {
      id: rowContent
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      implicitHeight: Math.max(deviceIcon.implicitHeight, info.implicitHeight, forgetBtn.implicitHeight)

      Text {
        id: deviceIcon
        textFormat: Text.PlainText
        text: row.dev && row.dev.groupKey ? (row.dev.expanded ? "⌄" : "›") : row.isConnected ? "󰂱" : "󰂯"
        color: row.statusColor
        font.family: root.bar.fontFamily
        font.pixelSize: Style.font.heading
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
      }

      Column {
        id: info
        spacing: Style.space(1)
        anchors.left: deviceIcon.right
        anchors.leftMargin: Style.space(10)
        anchors.right: forgetBtn.visible ? forgetBtn.left : parent.right
        anchors.rightMargin: forgetBtn.visible ? Style.space(8) : 0
        anchors.verticalCenter: parent.verticalCenter

        Text {
          textFormat: Text.PlainText
          text: row.dev && row.dev.groupKey
            ? root.deviceLabel(row.dev) + " (" + Commons.I18n.formatNumber(row.dev.groupCount) + ")"
            : root.deviceLabel(row.dev) || Commons.I18n.t("bluetooth.device")
          color: root.bar.foreground
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.body
          elide: Text.ElideRight
          width: parent.width
        }
        Text {
          textFormat: Text.PlainText
          visible: row.statusText !== ""
          text: row.statusText
          color: row.statusColor
          font.family: root.bar.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
          width: parent.width
        }
      }

      PanelActionButton {
        id: forgetBtn
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        visible: row.showForgetButton
        iconText: "󰅙"
        tooltipText: Commons.I18n.t("bluetooth.forget")
        foreground: root.bar.foreground
        hoverColor: root.bar.foreground
        fontFamily: root.bar.fontFamily
        hasCursor: row.rowSelected && root.actionFocused
        HoverHandler {
          onPointChanged: if (hovered) root.hoverRow(row, forgetBtn.mapToGlobal(point.position.x, point.position.y), true)
        }
        onClicked: {
          root.cursorActive = true
          root.selectCursor(row.sectionName, row.rowIndex, true)
          var dev = root.deviceFor(row.dev)
          if (!dev) return
          root.forgetDevice(dev)
        }
      }
    }
  }
}
