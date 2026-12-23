import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  property bool fingerprintConfigured: false
  property bool readerNeeded: false
  property bool readerScanning: false
  property bool readerRejected: false
  property bool readerMatched: false

  readonly property bool monitoring: !!root.bar && fingerprintConfigured

  // Self-contained helpers so cloning omarchy.indicators never breaks on
  // cross-plugin relative JS imports.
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

  // Boost muted/pastel theme accents to high-chroma so the badge pops over
  // any wallpaper (especially with bar.background = "none"), and choose a
  // pure dark/white glyph color with guaranteed WCAG contrast.
  function vividColor(c) {
    if (!c) return "#3b82f6"
    var h = c.hsvHue >= 0 ? c.hsvHue : 0.6
    var s = Math.max(c.hsvSaturation, 0.82)
    var v = Math.max(c.hsvValue, 0.92)
    return Qt.hsva(h, s, v, 1.0)
  }

  function contrastColor(bg) {
    if (!bg) return "#ffffff"
    var lum = 0.2126 * bg.r + 0.7152 * bg.g + 0.0722 * bg.b
    return lum > 0.52 ? "#111111" : "#ffffff"
  }

  readonly property color badgeColor: readerMatched
    ? "#22c55e"
    : vividColor(readerRejected ? Commons.Color.urgent : Commons.Color.accent)

  // The active-block instance is mounted by Indicators.qml right after the
  // inactive-block instance observes finger-needed=true, so seed readerNeeded
  // so root.active, activeColor, and the pulse ring engage on frame 1.
  Component.onCompleted: {
    if (indicatorBlock === "active") readerNeeded = true
  }

  active: readerNeeded || readerScanning || readerRejected || readerMatched
  activeText: "󰈷"
  activeTooltipText: readerRejected
    ? I18n.t("fingerprint.retryNoMatch")
    : (readerScanning ? I18n.t("polkit.checking") : I18n.t("fingerprint.touch"))
  useActiveColor: true
  activeColor: contrastColor(badgeColor)
  revealWhenInactive: false
  pressable: false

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
    path: "/etc/pam.d/sudo"
    watchChanges: true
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
    interval: 450
    repeat: false
    onTriggered: root.readerMatched = false
  }

  // Subtle expanding pulse ring so peripheral vision catches when the sensor
  // is armed or actively scanning a finger.
  Rectangle {
    id: pulseRing
    readonly property real baseSize: Math.max(root.glyphPaintedWidth, root.glyphPaintedHeight, Style.bar.iconSize) + 8
    property real ringScale: 1.0
    property real ringOpacity: 0.0

    z: -2
    visible: root.belongsInBlock && root.effectiveActive && (root.readerNeeded || root.readerScanning || root.readerRejected)
    width: baseSize * ringScale
    height: baseSize * ringScale
    radius: width / 2
    x: (root.width - width) / 2 + root.opticalCenterErrorX
    y: (root.height - height) / 2 + root.opticalCenterErrorY
    color: "transparent"
    border.width: root.readerScanning ? 2 : 1.5
    border.color: root.badgeColor
    opacity: ringOpacity

    SequentialAnimation {
      running: pulseRing.visible && !Style.reduceMotion
      loops: Animation.Infinite
      ParallelAnimation {
        NumberAnimation {
          target: pulseRing
          property: "ringScale"
          from: 1.0
          to: root.readerScanning ? 1.55 : 1.38
          duration: Style.duration(280)
          easing.type: Easing.OutCubic
        }
        NumberAnimation {
          target: pulseRing
          property: "ringOpacity"
          from: 0.75
          to: 0.0
          duration: Style.duration(280)
          easing.type: Easing.OutCubic
        }
      }
      PauseAnimation { duration: root.readerScanning ? 220 : 650 }
      onStopped: {
        pulseRing.ringScale = 1.0
        pulseRing.ringOpacity = 0.0
      }
    }
  }

  // High-contrast solid circular badge behind the glyph so the indicator
  // stays unmistakable over any theme or transparent-bar wallpaper.
  Rectangle {
    id: badge
    readonly property real size: Math.max(root.glyphPaintedWidth, root.glyphPaintedHeight, Style.bar.iconSize) + 8

    z: -1
    visible: root.belongsInBlock && root.effectiveActive
    width: size
    height: size
    radius: size / 2
    x: (root.width - width) / 2 + root.opticalCenterErrorX
    y: (root.height - height) / 2 + root.opticalCenterErrorY
    color: root.badgeColor
    border.width: 1
    border.color: Qt.rgba(root.activeColor.r, root.activeColor.g, root.activeColor.b, 0.25)
    scale: root.readerScanning ? 1.12 : 1.0
    Behavior on scale {
      enabled: !Style.reduceMotion
      NumberAnimation { duration: Style.duration(90); easing.type: Easing.OutCubic }
    }
  }
}
