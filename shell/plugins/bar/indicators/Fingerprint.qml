import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../../lock/FingerprintModel.js" as FingerprintModel
import "../../polkit/PolkitModel.js" as PolkitModel

BarIndicator {
  id: root

  property bool fingerprintConfigured: false
  property bool readerNeeded: false
  property bool readerScanning: false
  property bool readerRejected: false
  property bool readerMatched: false

  readonly property bool monitoring: !!root.bar && fingerprintConfigured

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

  readonly property color badgeColor: vividColor(readerRejected ? Commons.Color.urgent : Commons.Color.accent)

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
    if (FingerprintModel.parseNameOwnerLost(line)) {
      clearAll()
      return
    }

    var needed = FingerprintModel.parseFingerNeeded(line)
    if (needed !== null) {
      readerNeeded = needed
      if (!needed) {
        readerScanning = false
        scanTimer.stop()
      }
    }

    var present = FingerprintModel.parseFingerPresent(line)
    if (present === true) {
      readerNeeded = true
      readerRejected = false
      rejectTimer.stop()
      readerScanning = true
      scanTimer.restart()
    } else if (present === false) {
      readerScanning = false
      scanTimer.stop()
    }

    var status = FingerprintModel.parseVerifyStatus(line)
    if (status === "match") {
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
    onLoaded: root.fingerprintConfigured = PolkitModel.fingerprintConfiguredFromPamConfig(text())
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
      quickExits = elapsed >= 0 && elapsed < FingerprintModel.MONITOR_QUICK_EXIT_MS ? quickExits + 1 : 0
      monitorRestartTimer.interval = FingerprintModel.monitorRestartDelayMs(quickExits)
      monitorRestartTimer.restart()
    }
  }

  Timer {
    id: monitorRestartTimer
    interval: FingerprintModel.MONITOR_RESTART_BASE_MS
    repeat: false
    onTriggered: {
      if (root.monitoring && !monitorProc.running) monitorProc.running = true
    }
  }

  Timer {
    id: scanTimer
    interval: FingerprintModel.SCAN_TIMEOUT_MS
    repeat: false
    onTriggered: root.readerScanning = false
  }

  Timer {
    id: rejectTimer
    interval: FingerprintModel.REJECT_SHOW_MS
    repeat: false
    onTriggered: root.readerRejected = false
  }

  Timer {
    id: matchTimer
    interval: 350
    repeat: false
    onTriggered: root.readerMatched = false
  }

  // Outer expanding pulse ring so peripheral vision catches when the sensor
  // is armed or actively scanning a finger.
  Rectangle {
    id: pulseRing
    readonly property real baseSize: Math.max(root.glyphPaintedWidth, root.glyphPaintedHeight, Style.bar.iconSize) + 8
    property real ringScale: 1.0
    property real ringOpacity: 0.55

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

    ParallelAnimation {
      running: pulseRing.visible && !Style.reduceMotion
      loops: Animation.Infinite
      NumberAnimation {
        target: pulseRing
        property: "ringScale"
        from: 1.0
        to: root.readerScanning ? 1.55 : 1.38
        duration: Style.duration(root.readerScanning ? 550 : 1050)
        easing.type: Easing.OutQuad
      }
      NumberAnimation {
        target: pulseRing
        property: "ringOpacity"
        from: 0.75
        to: 0.0
        duration: Style.duration(root.readerScanning ? 550 : 1050)
        easing.type: Easing.OutQuad
      }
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
      NumberAnimation { duration: Style.duration(90); easing.type: Easing.OutBack }
    }
  }
}
