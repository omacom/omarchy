import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  property bool monitorAcquired: false
  readonly property bool wantsMonitor: indicatorBlock !== "active" && !!root.bar

  function syncMonitorRegistration() {
    if (wantsMonitor && !monitorAcquired) {
      monitorAcquired = true
      Commons.FingerprintMonitor.acquire()
    } else if (!wantsMonitor && monitorAcquired) {
      monitorAcquired = false
      Commons.FingerprintMonitor.release()
    }
  }

  Component.onCompleted: syncMonitorRegistration()
  Component.onDestruction: {
    if (monitorAcquired) {
      monitorAcquired = false
      Commons.FingerprintMonitor.release()
    }
  }
  onWantsMonitorChanged: syncMonitorRegistration()

  readonly property bool readerNeeded: Commons.FingerprintMonitor.readerNeeded
  readonly property bool readerScanning: Commons.FingerprintMonitor.readerScanning
  readonly property bool readerRejected: Commons.FingerprintMonitor.readerRejected
  readonly property bool readerMatched: Commons.FingerprintMonitor.readerMatched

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

  active: Commons.FingerprintMonitor.active
  activeText: "󰈷"
  activeTooltipText: readerRejected
    ? I18n.t("fingerprint.retryNoMatch")
    : (readerScanning ? I18n.t("polkit.checking") : I18n.t("fingerprint.touch"))
  useActiveColor: true
  activeColor: contrastColor(badgeColor)
  revealWhenInactive: false
  pressable: false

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
