import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  property bool fingerprintConfigured: false
  property bool ownNeeded: false
  property bool ownScanning: false
  property bool ownRejected: false
  property bool ownMatched: false

  // Indicators.qml keeps the inactive-block instance mounted permanently and
  // creates/destroys the active-block instance on demand. Only the permanent
  // owner runs gdbus monitor and publishes live state through indicatorHost,
  // so the visible active-block badge renders frame 1 with zero missed D-Bus
  // signals and without spawning a second gdbus process.
  readonly property bool hostSupportsSharing: !!root.indicatorHost && typeof root.indicatorHost.setIndicatorSharedState === "function"
  readonly property bool isMonitorOwner: indicatorBlock !== "active" || !hostSupportsSharing
  readonly property var sharedState: (!isMonitorOwner && root.indicatorHost && root.indicatorHost.indicatorSharedStates)
    ? root.indicatorHost.indicatorSharedStates["Fingerprint"] : null

  readonly property bool readerNeeded: isMonitorOwner ? ownNeeded : !!(sharedState && sharedState.needed)
  readonly property bool readerScanning: isMonitorOwner ? ownScanning : !!(sharedState && sharedState.scanning)
  readonly property bool readerRejected: isMonitorOwner ? ownRejected : !!(sharedState && sharedState.rejected)
  readonly property bool readerMatched: isMonitorOwner ? ownMatched : !!(sharedState && sharedState.matched)

  readonly property bool monitoring: isMonitorOwner && !!root.bar && fingerprintConfigured

  function publishSharedState() {
    if (!isMonitorOwner || !hostSupportsSharing) return
    root.indicatorHost.setIndicatorSharedState("Fingerprint", {
      needed: ownNeeded,
      scanning: ownScanning,
      rejected: ownRejected,
      matched: ownMatched
    })
  }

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
    : (readerRejected
      ? vividColor(Commons.Color.urgent)
      : (readerScanning ? vividColor(Commons.Color.warning) : vividColor(Commons.Color.accent)))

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
    ownNeeded = false
    ownScanning = false
    ownRejected = false
    ownMatched = false
    scanTimer.stop()
    rejectTimer.stop()
    matchTimer.stop()
    publishSharedState()
  }

  function applyMonitorLine(line) {
    if (parseNameOwnerLost(line)) {
      clearAll()
      return
    }

    var needed = parseBoolProp(line, "finger-needed")
    if (needed !== null) {
      ownNeeded = needed
      if (!needed) {
        ownScanning = false
        scanTimer.stop()
      }
    }

    var present = parseBoolProp(line, "finger-present")
    if (present === true) {
      ownRejected = false
      rejectTimer.stop()
      ownScanning = true
      scanTimer.restart()
    } else if (present === false) {
      ownScanning = false
      scanTimer.stop()
    }

    var status = parseVerifyStatus(line)
    if (status === "match") {
      ownNeeded = false
      ownScanning = false
      ownRejected = false
      scanTimer.stop()
      rejectTimer.stop()
      ownMatched = true
      matchTimer.restart()
    } else if (status === "reject") {
      ownScanning = false
      scanTimer.stop()
      ownRejected = true
      rejectTimer.restart()
    } else if (status === "error") {
      clearAll()
      return
    }

    publishSharedState()
  }

  onIndicatorHostChanged: publishSharedState()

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
    path: root.isMonitorOwner ? "/etc/pam.d/sudo" : ""
    watchChanges: root.isMonitorOwner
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
    onTriggered: {
      root.ownScanning = false
      root.publishSharedState()
    }
  }

  Timer {
    id: rejectTimer
    interval: 1200
    repeat: false
    onTriggered: {
      root.ownRejected = false
      root.publishSharedState()
    }
  }

  Timer {
    id: matchTimer
    interval: 700
    repeat: false
    onTriggered: {
      root.ownMatched = false
      root.publishSharedState()
    }
  }

  // Subtle expanding pulse ring so peripheral vision catches when the sensor
  // is armed, scanning, or rejected.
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
    scale: (root.readerScanning || root.readerMatched) ? 1.12 : 1.0
    Behavior on scale {
      enabled: !Style.reduceMotion
      NumberAnimation { duration: Style.duration(90); easing.type: Easing.OutCubic }
    }
  }
}
