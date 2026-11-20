import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

// One ModemManager watcher for the whole shell. Bar widgets on every monitor
// read this singleton through firstPartyServiceFor("omarchy.cellular") and
// hold it with acquire()/release(), so a shell without the widget in its bar
// starts nothing at all.
//
// State arrives as a push: a single long-running `gdbus monitor` on
// ModemManager's bus name. Signal quality is read straight off that stream;
// every other change to the shown modem (state, registration, bearers, a
// modem coming or going, the daemon restarting) schedules one debounced
// `mmcli` read. While a panel is open, ModemManager's extended signal
// reporting is enabled on demand (`--signal-setup=3`) so live 5G NR / LTE
// RSRP/RSRQ/SNR updates arrive on the same monitor stream, and disabled
// (`--signal-setup=0`) as soon as the panel closes so the modem is never
// woken while closed. While the bearer is up, `ip monitor route` says when
// the default route moves, and `/proc/net/route` is read again. There is no
// periodic subprocess poll. The only timer that repeats reads two sysfs
// counters in-process while a panel is open to show them.
Item {
  id: root

  property var shell: null

  // Bar widgets holding the service, and panels showing live telemetry.
  property int consumers: 0
  property int openPanels: 0
  readonly property bool wanted: consumers > 0

  property var status: Model.parseStatus("", true)
  property int level: -1
  property string primaryIface: ""
  property real rxBytes: -1
  property real txBytes: -1
  property var rf: null
  property var cellLocation: null
  property bool refreshing: false
  property string pendingAction: ""
  property string pendingMode: ""
  // nmcli/mmcli reason in English; the panel translates the sentence around it.
  property string actionError: ""
  property string actionErrorKind: ""
  property real nowSeconds: Date.now() / 1000

  readonly property var view: Model.presentation(status, level, primaryIface, I18n.t, I18n.formatNumber)
  readonly property var modeOptions: Model.modeOptions(status.supportedModes, I18n.t)
  readonly property string currentModeId: Model.activeModeId(modeOptions, status.currentMode)
  readonly property bool available: view.visual !== "hidden"
  readonly property string device: status.primaryPort
  readonly property string modemPath: status.present && status.path.indexOf("/org/freedesktop/ModemManager1/Modem/") === 0 ? status.path : ""
  readonly property string iface: status.bearer && status.bearer.connected ? status.bearer.iface : ""
  // Whether cellular holds the default route only matters while it is up.
  readonly property bool routesWatched: wanted && iface !== ""
  // On-demand RF telemetry only runs while a panel is open on a live modem.
  readonly property bool rfWanted: wanted && openPanels > 0 && modemPath !== ""
    && (status.state === "connected" || status.state === "registered" || status.state === "connecting" || status.state === "disconnecting" || status.state === "searching")
  readonly property string rfTargetPath: rfWanted ? modemPath : ""

  property bool _refreshQueued: false
  property bool _routeReadQueued: false
  property bool _rfReadQueued: false
  property bool _locationReadQueued: false
  property string _rfSessionPath: ""
  property bool _rfSessionReady: false
  property bool _rfSessionClosing: false
  property string _rfFailedPath: ""
  property string _rfReadPath: ""
  property string _locationReadPath: ""
  property int _monitorFailures: 0
  property real _monitorStartedAt: 0
  property int _routeFailures: 0
  property real _routeStartedAt: 0

  function acquire() {
    consumers += 1
  }

  function release() {
    consumers = Math.max(0, consumers - 1)
  }

  function panelOpened() {
    openPanels += 1
    nowSeconds = Date.now() / 1000
    refresh()
    readCounters()
    syncRfSession()
    readLocation()
  }

  function panelClosed() {
    openPanels = Math.max(0, openPanels - 1)
    if (openPanels === 0) {
      rfDebounce.stop()
      _rfReadQueued = false
      _locationReadQueued = false
      _rfFailedPath = ""
      rf = null
      cellLocation = null
    }
    syncRfSession()
  }

  onWantedChanged: {
    if (wanted) {
      refresh()
    } else {
      debounce.stop()
      rfDebounce.stop()
      respawn.stop()
      monitor.running = false
      rf = null
      cellLocation = null
    }
    syncRfSession()
  }

  onRfTargetPathChanged: syncRfSession()

  onRoutesWatchedChanged: {
    if (routesWatched) {
      routeMonitor.running = true
    } else {
      routeRespawn.stop()
      routeMonitor.running = false
      _routeReadQueued = false
      primaryIface = ""
    }
  }

  Component.onDestruction: {
    if (rfSession.running && !_rfSessionClosing) {
      _rfSessionClosing = true
      rfSession.write("close\n")
    }
  }

  // Keeps one panel-scoped RF telemetry helper alive while a panel is open.
  // Closing writes a line to stdin so the helper disables `--signal-setup=0`
  // before exiting, and any reopened panel waits for exit before starting fresh.
  function syncRfSession() {
    if (rfSession.running) {
      if (_rfSessionPath !== rfTargetPath && !_rfSessionClosing) {
        _rfSessionClosing = true
        rfSession.write("close\n")
      }
      return
    }
    if (rfTargetPath !== "" && _rfFailedPath !== rfTargetPath) {
      _rfSessionPath = rfTargetPath
      _rfSessionReady = false
      _rfSessionClosing = false
      rfSession.command = Model.rfSessionCommand(_rfSessionPath)
      rfSession.running = true
    }
  }

  // Reads now, or right after the read in flight: a change that lands while
  // mmcli is still answering must not be lost behind its stale result.
  function refresh() {
    if (!wanted) return
    if (reader.running) {
      _refreshQueued = true
      return
    }
    refreshing = true
    reader.running = true
    if (openPanels > 0 && modemPath !== "") {
      readLocation()
      if (_rfSessionReady && _rfSessionPath === modemPath) readRf()
    }
  }

  function scheduleRefresh() {
    debounce.restart()
  }

  function scheduleRfRead() {
    if (!rfWanted) return
    rfDebounce.restart()
  }

  function readRf() {
    if (!rfWanted || modemPath === "") return
    if (rfReader.running) {
      _rfReadQueued = true
      return
    }
    _rfReadPath = modemPath
    rfReader.command = ["mmcli", "-m", _rfReadPath, "--signal-get", "-J"]
    rfReader.running = true
  }

  function readLocation() {
    if (!wanted || openPanels <= 0 || modemPath === "") return
    if (locationReader.running) {
      _locationReadQueued = true
      return
    }
    _locationReadPath = modemPath
    locationReader.command = ["mmcli", "-m", _locationReadPath, "--location-get", "-J"]
    locationReader.running = true
  }

  function applyStatus(raw, exitCode) {
    var next = Model.parseStatus(raw, exitCode !== 127)
    // Another modem picked starts its bars afresh rather than from this one's.
    var previous = next.path === status.path ? level : -1
    var pathChanged = next.path !== status.path
    level = next.present && next.signal >= 0 ? Model.signalLevel(next.signal, previous) : -1
    status = next
    if (next.installed && wanted && !monitor.running && !respawn.running) monitor.running = true
    if (!next.bearer || !next.bearer.connected) {
      rxBytes = -1
      txBytes = -1
    }
    if (pathChanged || !next.present) {
      _rfFailedPath = ""
      rf = null
      cellLocation = null
    }
    if (openPanels > 0 && next.present) {
      syncRfSession()
      if (pathChanged || cellLocation === null) readLocation()
    }
  }

  function applySignal(quality) {
    if (!status.present) return
    var next = Object.assign({}, status)
    next.signal = Math.max(0, Math.min(100, quality))
    level = Model.signalLevel(next.signal, level)
    status = next
  }

  function handleMonitorLine(line) {
    var event = Model.classifyMonitorLine(line, status)
    if (event.kind === "signal") {
      applySignal(event.quality)
    } else if (event.kind === "rf") {
      if (rfWanted) scheduleRfRead()
    } else if (event.kind === "owner") {
      if (event.present) {
        refresh()
      } else {
        // The daemon left the bus; mmcli would only say so slowly.
        status = Model.parseStatus("couldn't find the ModemManager process", true)
        level = -1
        rf = null
        cellLocation = null
      }
    } else if (event.kind === "refresh") {
      scheduleRefresh()
    }
  }

  function readRoutes() {
    if (!routesWatched) return
    if (routeReader.running) {
      _routeReadQueued = true
      return
    }
    routeReader.running = true
  }

  function readCounters() {
    if (iface === "") return
    rxFile.reload()
    txFile.reload()
  }

  function setData(enabled) {
    if (pendingAction !== "" || device === "") return
    actionError = ""
    actionErrorKind = ""
    pendingAction = enabled ? "connect" : "disconnect"
    action.command = ["nmcli", "device", enabled ? "connect" : "disconnect", device]
    action.running = true
  }

  function toggleData() {
    if (!view.canToggle) return
    setData(!view.connected)
  }

  function setMode(modeId) {
    if (pendingMode !== "" || modemPath === "") return
    var target = null
    for (var i = 0; i < modeOptions.length; i++) {
      if (modeOptions[i].id === modeId) {
        target = modeOptions[i]
        break
      }
    }
    if (!target || target.id === currentModeId) return
    actionError = ""
    actionErrorKind = ""
    pendingMode = target.id
    modeAction.command = ["mmcli", "-m", modemPath].concat(target.args)
    modeAction.running = true
  }

  // A burst of property changes (a reconnect sends a dozen) costs one read.
  Timer {
    id: debounce
    interval: 400
    onTriggered: root.refresh()
  }

  Timer {
    id: rfDebounce
    interval: 250
    onTriggered: root.readRf()
  }

  // gdbus monitor rides out ModemManager restarts on its own, printing the
  // name's new owner. It only ends when the system bus goes, or gdbus is
  // missing; back off so that is not a respawn loop.
  Timer {
    id: respawn
    onTriggered: if (root.wanted && root.status.installed) monitor.running = true
  }

  Timer {
    id: routeRespawn
    onTriggered: if (root.routesWatched) routeMonitor.running = true
  }

  Timer {
    id: counters
    interval: 2000
    repeat: true
    running: root.openPanels > 0 && root.iface !== ""
    onTriggered: {
      root.nowSeconds = Date.now() / 1000
      root.readCounters()
    }
  }

  Process {
    id: monitor
    command: ["gdbus", "monitor", "--system", "--dest", "org.freedesktop.ModemManager1"]
    environment: ({ LC_ALL: "C" })
    onRunningChanged: if (running) root._monitorStartedAt = Date.now()
    onExited: {
      if (!root.wanted) return
      root._monitorFailures = Date.now() - root._monitorStartedAt < 30000 ? root._monitorFailures + 1 : 0
      respawn.interval = Math.min(60000, 1000 * Math.pow(2, root._monitorFailures))
      respawn.restart()
    }
    stdout: SplitParser {
      onRead: function(line) { root.handleMonitorLine(line) }
    }
  }

  // A line per route added or removed; a reconnect prints a few at once,
  // which cost one read. Reading as it starts covers what changed before.
  Process {
    id: routeMonitor
    command: ["ip", "-4", "monitor", "route"]
    environment: ({ LC_ALL: "C" })
    onRunningChanged: if (running) {
      root._routeStartedAt = Date.now()
      root.readRoutes()
    }
    onExited: {
      if (!root.routesWatched) return
      root._routeFailures = Date.now() - root._routeStartedAt < 30000 ? root._routeFailures + 1 : 0
      routeRespawn.interval = Math.min(60000, 1000 * Math.pow(2, root._routeFailures))
      routeRespawn.restart()
    }
    stdout: SplitParser {
      onRead: function(line) { Qt.callLater(root.readRoutes) }
    }
  }

  // One read: the modem and each of its bearers. Exit 127 means no mmcli,
  // which is ModemManager not installed.
  Process {
    id: reader
    command: ["bash", "-c", "omarchy-cmd-present mmcli || exit 127\n"
      + "modem=$(mmcli -m any -K 2>&1)\n"
      + "printf '%s\\n' \"$modem\"\n"
      + "for bearer in $(printf '%s\\n' \"$modem\" | sed -n 's/^modem\\.generic\\.bearers\\.value\\[[0-9]*\\] *: *//p'); do mmcli -b \"$bearer\" -K 2>/dev/null; done"]
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: readerOut; waitForEnd: true }
    onExited: function(exitCode) {
      root.refreshing = false
      root.applyStatus(String(readerOut.text || ""), exitCode)
      if (root._refreshQueued) {
        root._refreshQueued = false
        root.refresh()
      }
    }
  }

  Process {
    id: rfSession
    stdinEnabled: true
    environment: ({ LC_ALL: "C" })
    stdout: SplitParser {
      onRead: function(line) {
        if (String(line || "").trim() === "ready" && root._rfSessionPath === root.rfTargetPath) {
          root._rfSessionReady = true
          root.readRf()
        }
      }
    }
    onExited: function(exitCode) {
      var finishedPath = root._rfSessionPath
      var wasReady = root._rfSessionReady
      var wasClosing = root._rfSessionClosing
      root._rfSessionPath = ""
      root._rfSessionReady = false
      root._rfSessionClosing = false
      if (exitCode !== 0 && !wasReady && !wasClosing) {
        root._rfFailedPath = finishedPath
      }
      root.syncRfSession()
    }
  }

  Process {
    id: rfReader
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: rfOut; waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode === 0 && root.rfWanted && root._rfReadPath === root.modemPath) {
        root.rf = Model.parseSignalJson(String(rfOut.text || ""))
      }
      root._rfReadPath = ""
      if (root._rfReadQueued) {
        root._rfReadQueued = false
        root.readRf()
      }
    }
  }

  Process {
    id: locationReader
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: locationOut; waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode === 0 && root.openPanels > 0 && root._locationReadPath === root.modemPath) {
        root.cellLocation = Model.parseLocationJson(String(locationOut.text || ""))
      }
      root._locationReadPath = ""
      if (root._locationReadQueued) {
        root._locationReadQueued = false
        root.readLocation()
      }
    }
  }

  Process {
    id: action
    environment: ({ LC_ALL: "C" })
    stderr: StdioCollector { id: actionErr; waitForEnd: true }
    onExited: function(exitCode) {
      root.actionError = Model.actionError(actionErr.text, exitCode)
      root.actionErrorKind = root.actionError !== "" ? "data" : ""
      root.pendingAction = ""
      root.refresh()
    }
  }

  Process {
    id: modeAction
    environment: ({ LC_ALL: "C" })
    stderr: StdioCollector { id: modeErr; waitForEnd: true }
    onExited: function(exitCode) {
      root.actionError = Model.actionError(modeErr.text, exitCode)
      root.actionErrorKind = root.actionError !== "" ? "mode" : ""
      root.pendingMode = ""
      root.refresh()
    }
  }

  Process {
    id: routeReader
    command: ["cat", "/proc/net/route"]
    environment: ({ LC_ALL: "C" })
    stdout: StdioCollector { id: routeOut; waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode === 0 && root.routesWatched) {
        root.primaryIface = Model.primaryRouteInterface(String(routeOut.text || ""))
      }
      if (root._routeReadQueued) {
        root._routeReadQueued = false
        root.readRoutes()
      }
    }
  }

  FileView {
    id: rxFile
    path: root.iface !== "" ? "/sys/class/net/" + root.iface + "/statistics/rx_bytes" : ""
    printErrors: false
    onLoaded: root.rxBytes = Model.parseCounter(text())
  }

  FileView {
    id: txFile
    path: root.iface !== "" ? "/sys/class/net/" + root.iface + "/statistics/tx_bytes" : ""
    printErrors: false
    onLoaded: root.txBytes = Model.parseCounter(text())
  }
}
