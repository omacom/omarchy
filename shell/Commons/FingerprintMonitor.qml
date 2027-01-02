pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Single shell-wide event-driven monitor for fprintd D-Bus signals, shared by
// every screen's top-bar Fingerprint indicator so multi-monitor setups never
// spawn more than one gdbus monitor process (and zero when pam_fprintd is not
// configured or no indicator is mounted).
Singleton {
  id: root

  property int consumers: 0
  property bool fingerprintConfigured: false
  property bool readerNeeded: false
  property bool readerScanning: false
  property bool readerRejected: false
  property bool readerMatched: false

  readonly property bool active: readerNeeded || readerScanning || readerRejected || readerMatched
  readonly property bool monitoring: consumers > 0 && fingerprintConfigured

  function acquire() {
    consumers += 1
  }

  function release() {
    if (consumers > 0) consumers -= 1
  }

  function hasPamFprintd(content) {
    var lines = String(content || "").split(/\r?\n/)
    for (var i = 0; i < lines.length; i++) {
      var line = lines[i].trim()
      if (!line || line.charAt(0) === "#") continue
      if (/\bpam_fprintd\.so\b/.test(line)) return true
    }
    return false
  }

  function parseBoolProp(line, prop) {
    var text = String(line || "")
    if (text.indexOf("PropertiesChanged") === -1) return null
    var re = new RegExp("'" + prop + "':\\s*<(true|false)>")
    var match = re.exec(text)
    return match ? match[1] === "true" : null
  }

  function parseVerifyStatus(line) {
    var text = String(line || "")
    if (text.indexOf("VerifyStatus") === -1) return null
    var match = /'(verify-[a-z0-9-]+)'/.exec(text)
    if (!match) return null
    if (match[1] === "verify-match") return "match"
    if (match[1] === "verify-disconnected" || match[1] === "verify-unknown-error") return "error"
    return "reject"
  }

  function parseNameOwnerLost(line) {
    var text = String(line || "")
    if (text.indexOf("does not have an owner") !== -1) return true
    return text.indexOf("NameOwnerChanged") !== -1 &&
      text.indexOf("net.reactivated.Fprint") !== -1 &&
      /,\s*''\)\s*$/.test(text)
  }

  function restartDelayMs(quickExits) {
    var base = 1000
    var cap = 60000
    var exponent = Math.max(0, (quickExits || 0) - 4)
    return Math.min(cap, base * Math.pow(2, exponent))
  }

  function clearAll() {
    readerNeeded = false
    readerScanning = false
    readerRejected = false
    readerMatched = false
    scanTimer.stop()
    rejectTimer.stop()
    matchTimer.stop()
  }

  function applyMonitorLine(line) {
    if (parseNameOwnerLost(line)) {
      clearAll()
      return
    }

    var needed = parseBoolProp(line, "finger-needed")
    if (needed !== null) {
      readerNeeded = needed
      if (!needed) {
        readerScanning = false
        scanTimer.stop()
      }
    }

    var present = parseBoolProp(line, "finger-present")
    if (present === true) {
      readerRejected = false
      rejectTimer.stop()
      readerScanning = true
      scanTimer.restart()
    } else if (present === false) {
      readerScanning = false
      scanTimer.stop()
    }

    var status = parseVerifyStatus(line)
    if (status === "match") {
      readerNeeded = false
      readerScanning = false
      readerRejected = false
      scanTimer.stop()
      rejectTimer.stop()
      readerMatched = true
      matchTimer.restart()
    } else if (status === "reject") {
      readerScanning = false
      scanTimer.stop()
      readerRejected = true
      rejectTimer.restart()
    } else if (status === "error") {
      clearAll()
    }
  }

  onMonitoringChanged: {
    if (monitoring) {
      monitorRestartTimer.stop()
      if (!monitorProc.running) monitorProc.running = true
    } else {
      monitorRestartTimer.stop()
      if (monitorProc.running) monitorProc.running = false
      clearAll()
    }
  }

  FileView {
    path: root.consumers > 0 ? "/etc/pam.d/sudo" : ""
    watchChanges: root.consumers > 0
    printErrors: false
    onLoaded: root.fingerprintConfigured = root.hasPamFprintd(text())
    onLoadFailed: root.fingerprintConfigured = false
    onFileChanged: reload()
  }

  Process {
    id: monitorProc
    property double startedAtMs: 0
    property int quickExits: 0
    command: ["gdbus", "monitor", "--system", "--dest", "net.reactivated.Fprint"]
    stdout: SplitParser {
      onRead: function(line) { root.applyMonitorLine(line) }
    }
    onRunningChanged: {
      if (running) startedAtMs = Date.now()
    }
    onExited: function() {
      root.clearAll()
      if (!root.monitoring) return
      var elapsed = Date.now() - startedAtMs
      quickExits = elapsed >= 0 && elapsed < 10000 ? quickExits + 1 : 0
      monitorRestartTimer.interval = root.restartDelayMs(quickExits)
      monitorRestartTimer.restart()
    }
  }

  Timer {
    id: monitorRestartTimer
    interval: 1000
    repeat: false
    onTriggered: {
      if (root.monitoring && !monitorProc.running) monitorProc.running = true
    }
  }

  Timer {
    id: scanTimer
    interval: 4000
    repeat: false
    onTriggered: root.readerScanning = false
  }

  Timer {
    id: rejectTimer
    interval: 1200
    repeat: false
    onTriggered: root.readerRejected = false
  }

  Timer {
    id: matchTimer
    interval: 700
    repeat: false
    onTriggered: root.readerMatched = false
  }
}
