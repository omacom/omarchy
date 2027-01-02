import QtQuick
import Quickshell.Io
import Quickshell.Services.UPower
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

Panel {
  id: root
  moduleName: "omarchy.power"
  ipcTarget: "omarchy.power"
  // manageIpc: false so this panel can own the single IpcHandler the target
  // permits — needed for the togglePercentage method below.
  manageIpc: false
  property var batteryInfo: ({})
  property var profiles: []
  property string activeProfile: ""
  property int profileIndex: 0
  property string activeChargeLimit: ""
  property string focusRow: "profile"
  property string chargeLimitError: ""
  property bool cursorActive: false
  readonly property var batteryService: bar && bar.shell && typeof bar.shell.firstPartyServiceFor === "function"
    ? bar.shell.firstPartyServiceFor("omarchy.battery") : null
  readonly property bool showPercentage: setting("showPercentage", false) === true
  // With the percentage shown the button paints a text block wider than an
  // icon, so the open-panel mark takes the painted width instead of the
  // icon-sized fraction of the slot the fallback assumes.
  readonly property real openPanelIndicatorWidth: showPercentage && !button.vertical ? button.paintedContentWidth : 0
  readonly property bool batteryPresent: {
    var device = UPower.displayDevice
    return !!(device && device.isPresent)
  }
  readonly property bool chargeLimitSupported: root.batteryInfo.limit_supported === "1"
  readonly property bool chargeLimitEnabled: root.activeChargeLimit === "on" || root.activeChargeLimit === "once"
  readonly property real chargeLimitFraction: Model.chargeLimitFraction(root.batteryInfo)
  readonly property string chargeLimitLabel: Model.chargeLimitLabel(root.batteryInfo, Commons.I18n.t, Commons.I18n.formatNumber)
  readonly property bool showTopUpButton: root.chargeLimitSupported && root.chargeLimitEnabled
  readonly property bool toppingUpOnce: root.chargeLimitSupported && root.activeChargeLimit === "once"
  readonly property string sleepShort: Model.formatSleepShort(root.batteryInfo, Commons.I18n.formatNumber)
  readonly property string sleepTooltip: Model.formatSleepTooltip(root.batteryInfo, Commons.I18n.formatNumber)
  readonly property string standbyRemaining: Model.formatStandbyRemaining(root.batteryInfo, Commons.I18n.t, Commons.I18n.formatNumber)
  readonly property bool sleepLowS0ix: Model.isLowS0ix(root.batteryInfo)

  function upowerStates() {
    return {
      Charging: UPowerDeviceState.Charging,
      Discharging: UPowerDeviceState.Discharging,
      FullyCharged: UPowerDeviceState.FullyCharged,
      PendingCharge: UPowerDeviceState.PendingCharge
    }
  }

  function moveCursor(dx, dy) {
    var next = Model.moveFocus(
      focusRow,
      profileIndex,
      dx,
      dy,
      chargeLimitSupported,
      showTopUpButton,
      profiles.length
    )
    focusRow = next.focusRow
    profileIndex = next.profileIndex
  }

  function activateCursor() {
    if (focusRow === "limit" && chargeLimitSupported) {
      toggleChargeLimit()
      return
    }
    if (focusRow === "topup" && showTopUpButton) {
      toggleTopUpOnce()
      return
    }
    if (profileIndex < 0 || profileIndex >= profiles.length) return
    setProfile(profiles[profileIndex])
  }

  function batteryIcon() {
    var device = UPower.displayDevice
    return Model.batteryIcon(device, root.discharging, upowerStates(), root.chargeRateFresh, root.activeChargeLimit)
  }

  function modeLabel() {
    var device = UPower.displayDevice
    return Model.modeLabel(device, root.discharging, upowerStates(), Commons.I18n.t, root.chargeRateFresh, root.activeChargeLimit)
  }

  function profileIcon(name) {
    return Model.profileIcon(name)
  }

  readonly property bool fullyCharged: {
    var device = UPower.displayDevice
    return device && device.isPresent && device.state === UPowerDeviceState.FullyCharged && !root.chargeThresholdActive
  }
  readonly property bool discharging: {
    var device = UPower.displayDevice
    return !!(device && device.isPresent && UPower.onBattery)
  }
  // False from the moment external power arrives until the battery has had
  // time to report a charge rate measured with it. Some batteries refresh
  // the rate only every half minute, and until then it reads 0 W.
  property bool chargeRateFresh: true
  onDischargingChanged: {
    chargeRateFresh = discharging
    if (discharging) chargeRateSettle.stop()
    else chargeRateSettle.restart()
  }
  Timer {
    id: chargeRateSettle
    interval: 90000
    onTriggered: root.chargeRateFresh = true
  }
  readonly property bool chargeThresholdActive: {
    var device = UPower.displayDevice
    return Model.chargeThresholdActive(device, root.discharging, upowerStates(), root.chargeRateFresh, root.activeChargeLimit)
  }
  readonly property bool batteryFull: fullyCharged || (!root.discharging && batteryFraction >= 1)
  // The charger's rating and how its power is shared between battery and system.
  readonly property var chargerFlow: root.discharging ? null : Model.chargerFlow(root.batteryInfo)
  readonly property bool batteryFlowIdle: batteryFull || chargeThresholdActive

  // 0..1 charge level, used by the visual progress bar.
  readonly property real batteryFraction: {
    var d = UPower.displayDevice
    return Model.batteryFraction(d)
  }

  readonly property bool charging: {
    var d = UPower.displayDevice
    return d && d.isPresent && !UPower.onBattery && !root.batteryFlowIdle
  }

  readonly property color batteryFillColor: {
    return root.bar ? root.bar.foreground : Commons.Color.foreground
  }

  // Cute agent-flavored phrases shown in the hero status line, rotated on a
  // timer so the panel feels alive when current is flowing (either direction).
  readonly property var chargingPhrases: [
    Commons.I18n.t("power.chargingPhrase1"),
    Commons.I18n.t("power.chargingPhrase2"),
    Commons.I18n.t("power.chargingPhrase3"),
    Commons.I18n.t("power.chargingPhrase4"),
    Commons.I18n.t("power.chargingPhrase5"),
    Commons.I18n.t("power.chargingPhrase6"),
    Commons.I18n.t("power.chargingPhrase7"),
    Commons.I18n.t("power.chargingPhrase8"),
    Commons.I18n.t("power.chargingPhrase9")
  ]
  readonly property var onBatteryPhrases: [
    Commons.I18n.t("power.dischargingPhrase1"),
    Commons.I18n.t("power.dischargingPhrase2"),
    Commons.I18n.t("power.dischargingPhrase3"),
    Commons.I18n.t("power.dischargingPhrase4"),
    Commons.I18n.t("power.dischargingPhrase5"),
    Commons.I18n.t("power.dischargingPhrase6"),
    Commons.I18n.t("power.dischargingPhrase7"),
    Commons.I18n.t("power.dischargingPhrase8"),
    Commons.I18n.t("power.dischargingPhrase9")
  ]
  property int phraseIndex: 0

  // Whichever list is "active" given the current power state.
  readonly property var activePhrases: {
    if (fullyCharged) return []
    if (charging) return chargingPhrases
    if (discharging) return onBatteryPhrases
    return []
  }
  readonly property bool rotatingPhrases: activePhrases.length > 0

  // The battery script's readings in the current language's digits; the
  // time field already comes translated, so it is shown as it arrives.
  function reading(raw) {
    return Model.localizeReading(raw, Commons.I18n.formatNumber)
  }

  readonly property string heroStatusText: {
    if (chargeThresholdActive && batteryInfo.threshold)
      return Commons.I18n.t("power.holdingAt").arg(root.reading(batteryInfo.threshold))
    if (fullyCharged) return Commons.I18n.t("power.fullyCharged")
    if (rotatingPhrases) return activePhrases[phraseIndex % activePhrases.length]
    return modeLabel()
  }

  // The battery history chart, rebuilt from the battery service's tallies
  // only while the panel is open.
  property var usage: Model.usageChart(null, 0)

  function usageDuration(seconds) {
    var minutes = Math.round(seconds / 60)
    var h = Commons.I18n.formatNumber(Math.floor(minutes / 60))
    var m = Commons.I18n.formatNumber(minutes % 60)
    if (minutes < 60) return Commons.I18n.t("power.durationMinutes").arg(m)
    if (minutes % 60 === 0) return Commons.I18n.t("power.durationHours").arg(h)
    return Commons.I18n.t("power.durationHoursMinutes").arg(h).arg(m)
  }

  function usageTime(seconds) {
    return Qt.locale(Commons.I18n.formatLocale).toString(new Date(seconds * 1000), "HH:mm")
  }

  function profileName(profile) {
    switch (profile) {
      case PowerProfile.PowerSaver: return "power-saver"
      case PowerProfile.Performance: return "performance"
      default: return "balanced"
    }
  }

  property string deferredProfile: ""

  function syncActiveProfile(name, force) {
    if (!name) return
    if (!force && actionProc.running) {
      deferredProfile = name
      return
    }
    activeProfile = name
    if (opened && !cursorActive) {
      var idx = profiles.indexOf(activeProfile)
      if (idx >= 0) profileIndex = idx
    }
  }

  property bool batteryRefreshPending: false

  function refreshBatteryInfo() {
    if (!batteryPresent) return
    if (batteryProc.running) {
      batteryRefreshPending = true
      return
    }
    batteryRefreshPending = false
    batteryProc.running = true
  }

  function refresh() {
    if (!batteryPresent) return

    refreshBatteryInfo()
    usage = Model.usageChart(batteryService ? batteryService.usage : null, Math.floor(Date.now() / 1000))
    if (profiles.length === 0 && !profilesProc.running) profilesProc.running = true
  }

  function updateBatteryInfo(raw) {
    var next = Model.parseKeyValue(raw)
    // Keep last known good data if a refresh briefly returns nothing — happens
    // around AC plug/unplug events. Avoids the section collapsing mid-transition.
    if (Object.keys(next).length === 0) return
    batteryInfo = next
    if (!limitProc.running && next.limit_state) {
      activeChargeLimit = next.limit_state
    }
    if (next.limit_supported !== "1" && focusRow !== "profile") {
      focusRow = "profile"
    } else if (focusRow === "topup" && !chargeLimitEnabled) {
      focusRow = "limit"
    }
  }

  function updateProfiles(raw) {
    var parsed = Model.parseProfiles(raw, profileIndex)
    // Same guard as battery: preserve the last known profile list across
    // transient empty payloads so the buttons don't blink out.
    if (parsed.profiles.length === 0) return
    profiles = parsed.profiles
    activeProfile = parsed.activeProfile
    profileIndex = parsed.profileIndex
    if (opened && !cursorActive) {
      var idx = profiles.indexOf(activeProfile)
      if (idx >= 0) profileIndex = idx
    }
  }

  function setProfile(profile) {
    if (!profile || actionProc.running) return
    // Reflect the chosen profile immediately; on failure or daemon change, the
    // exit/reactive handlers reconcile back to the true active profile.
    deferredProfile = ""
    activeProfile = profile
    var idx = profiles.indexOf(profile)
    if (idx >= 0) profileIndex = idx
    actionProc.command = ["omarchy-powerprofiles-set", root.discharging ? "battery" : "ac", profile]
    actionProc.running = true
  }

  function setChargeLimit(mode) {
    if (!mode || limitProc.running || !chargeLimitSupported) return
    chargeLimitError = ""
    activeChargeLimit = mode
    if (mode === "off" && focusRow === "topup") focusRow = "limit"
    limitProc.command = ["omarchy-battery-limit", mode]
    limitProc.running = true
  }

  function toggleChargeLimit() {
    setChargeLimit(chargeLimitEnabled ? "off" : "on")
  }

  function toggleTopUpOnce() {
    setChargeLimit(toppingUpOnce ? "on" : "once")
  }

  function togglePercentage() {
    root.settings = Object.assign({}, root.settings, { showPercentage: !root.showPercentage })
    if (root.bar && root.bar.shell) root.bar.shell.updateEntryInline(root.moduleName, root.settings)
  }

  ShellIpc {
    target: "omarchy.power"

    function open() { root.open() }
    function close() { root.close() }
    function show() { root.open() }
    function hide() { root.close() }
    function toggle() { root.toggle() }
    function togglePercentage() { root.togglePercentage() }
  }

  onOpenedChanged: {
    if (opened) {
      if (!batteryPresent) {
        // Deferred: closing here writes the very property whose change
        // is being notified, which QML reports as a binding loop for
        // Panel.opened on every open attempt without a battery.
        Qt.callLater(function() { root.close() })
        return
      }

      if (batteryService && batteryService.activePowerProfile)
        syncActiveProfile(batteryService.activePowerProfile)
      chargeLimitError = ""
      refresh()
      var idx = profiles.indexOf(activeProfile)
      profileIndex = idx >= 0 ? idx : 0
      focusRow = "profile"
      cursorActive = false
    }
  }

  onBatteryPresentChanged: if (!batteryPresent) close()

  readonly property bool panelAvailable: batteryPresent
  visible: panelAvailable
  implicitWidth: batteryPresent ? button.implicitWidth : 0
  implicitHeight: batteryPresent ? button.implicitHeight : 0

  // Quickshell's PowerProfiles singleton constructs a synchronous QDBusInterface
  // that blocks the shell main thread until power-profiles-daemon starts (which
  // waits for multi-user.target). Defer touching PowerProfiles until startup
  // finishes so the bar never stalls on slow background services during login.
  Loader {
    active: !(bar && bar.shell && bar.shell.startupDeferring)
    sourceComponent: Connections {
      target: PowerProfiles
      function onProfileChanged() { root.syncActiveProfile(root.profileName(PowerProfiles.profile)) }
    }
  }

  Connections {
    target: root.batteryService
    function onActivePowerProfileChanged() {
      if (root.batteryService) root.syncActiveProfile(root.batteryService.activePowerProfile)
    }
    function onChargeLimitSignalsChanged() {
      if (root.opened) root.refresh()
      else root.refreshBatteryInfo()
    }
  }

  Process {
    id: batteryProc
    command: ["omarchy-battery-status", "--shell"]
    stdout: StdioCollector { waitForEnd: true; onStreamFinished: root.updateBatteryInfo(text) }
    onExited: {
      if (root.batteryRefreshPending) Qt.callLater(root.refreshBatteryInfo)
    }
  }

  Process {
    id: profilesProc
    command: ["omarchy-powerprofiles-list", "--active-state"]
    stdout: StdioCollector { waitForEnd: true; onStreamFinished: root.updateProfiles(text) }
  }

  Process {
    id: actionProc
    onExited: function(exitCode) {
      var deferred = root.deferredProfile
      root.deferredProfile = ""
      if (exitCode !== 0) {
        if (root.batteryService && root.batteryService.activePowerProfile)
          root.syncActiveProfile(root.batteryService.activePowerProfile, true)
        if (!profilesProc.running) profilesProc.running = true
      } else {
        if (deferred !== "") root.syncActiveProfile(deferred, true)
        if (root.batteryService) root.batteryService.refreshPowerProfile()
        else if (!profilesProc.running) profilesProc.running = true
      }
    }
  }

  Process {
    id: limitProc
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        root.chargeLimitError = Commons.I18n.t("power.chargeLimitFailed")
      } else {
        root.chargeLimitError = ""
      }
      root.refreshBatteryInfo()
    }
  }

  Timer { interval: 5000; running: root.opened; repeat: true; onTriggered: root.refresh() }

  // Rotate the status phrase while the panel is open and we're in a
  // rotating state (charging or on battery). The text swap is wrapped in a
  // fade so the changeover reads as one organism rather than a hard cut.
  Timer {
    id: phraseTimer
    interval: 2800
    running: root.opened && root.rotatingPhrases
    repeat: true
    triggeredOnStart: false
    onTriggered: phraseSwap.restart()
  }

  SequentialAnimation {
    id: phraseSwap
    PropertyAnimation {
      target: panel.loadedContent ? panel.loadedContent.heroStatus : null; property: "opacity"
      to: 0.0; duration: Style.duration(150); easing.type: Easing.OutCubic
    }
    ScriptAction {
      script: {
        var n = root.activePhrases.length
        if (n > 0) root.phraseIndex = (root.phraseIndex + 1) % n
      }
    }
    PropertyAnimation {
      target: panel.loadedContent ? panel.loadedContent.heroStatus : null; property: "opacity"
      to: 1.0; duration: Style.duration(200); easing.type: Easing.OutCubic
    }
  }

  // If we leave a rotating state mid-swap, halt the animation and snap back
  // to full opacity so "FULLY CHARGED" is legible immediately rather than
  // appearing dimmed.
  Connections {
    target: root
    function onRotatingPhrasesChanged() {
      if (!root.rotatingPhrases) {
        phraseSwap.stop()
        if (panel.loadedContent) panel.loadedContent.heroStatus.opacity = 1.0
      }
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.batteryIcon()
    labelText: root.showPercentage && !vertical ? Commons.I18n.formatNumber(Math.round(root.batteryFraction * 100)) + "%" : ""
    tooltipText: ""
    onPressed: function(b) {
      if (!root.batteryPresent) return
      if (b === Qt.RightButton) root.togglePercentage()
      else root.toggle()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened && root.batteryPresent
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(380))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias heroStatus: heroStatus
      anchors.fill: parent
      implicitHeight: column.implicitHeight
      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) { root.cursorActive = true; return }
        root.moveCursor(dx, dy)
      }
      onActivateRequested: if (root.cursorActive) root.activateCursor()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }

      Column {
        id: column
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: Style.space(14)

        // ---------- Hero: battery icon · title/status · percentage ----------
        Item {
          width: parent.width
          implicitHeight: Math.max(heroIcon.implicitHeight, heroLabels.implicitHeight, heroPercent.implicitHeight)

          Text {
            id: heroIcon
            textFormat: Text.PlainText
            text: root.batteryIcon()
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.display
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter

            Behavior on color { ColorAnimation { duration: Style.duration(200) } }
          }

          Column {
            id: heroLabels
            anchors.left: heroIcon.right
            anchors.leftMargin: Style.heroTitleInset(heroIcon.width)
            anchors.right: heroPercent.left
            anchors.rightMargin: Style.space(10)
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.space(2)

            Text {
              text: Commons.I18n.t("power.battery")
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

          Text {
            id: heroPercent
            textFormat: Text.PlainText
            text: root.reading(root.batteryInfo.percentage)
              || (root.batteryPresent ? Commons.I18n.formatNumber(Math.round(root.batteryFraction * 100)) + "%" : "—")
            color: root.bar.foreground
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.displayLarge
            font.bold: true
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter

            Behavior on color { ColorAnimation { duration: Style.duration(200) } }
          }
        }

        // ---------- Battery progress bar (+ optional charge limit tick) ----------
        Item {
          width: parent.width
          implicitHeight: Style.space(12)

          Rectangle {
            id: barTrack
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            height: Style.space(8)
            radius: height / 2
            color: Qt.rgba(root.bar.foreground.r, root.bar.foreground.g, root.bar.foreground.b, 0.12)
          }

          Rectangle {
            id: barFill
            anchors.left: barTrack.left
            anchors.verticalCenter: barTrack.verticalCenter
            height: barTrack.height
            radius: barTrack.radius
            color: root.batteryFillColor
            width: Math.max(barTrack.height, barTrack.width * root.batteryFraction)

            Behavior on width { NumberAnimation { duration: Style.duration(320); easing.type: Easing.OutCubic } }
            Behavior on color { ColorAnimation { duration: Style.duration(220) } }

            // Subtle pulse while charging — visible signal that energy is flowing in.
            SequentialAnimation on opacity {
              running: root.charging && !root.fullyCharged && root.opened && !Style.reduceMotion
              loops: Animation.Infinite
              alwaysRunToEnd: true
              NumberAnimation { from: 1.0; to: 0.55; duration: Style.duration(950); easing.type: Easing.InOutSine }
              NumberAnimation { from: 0.55; to: 1.0; duration: Style.duration(950); easing.type: Easing.InOutSine }
            }
          }

          // Mark the charge limit stop directly on the bar when actively enforcing it.
          Rectangle {
            visible: opacity > 0
            width: Math.max(2, Style.space(2))
            height: barTrack.height + Style.space(4)
            radius: 1
            x: Math.round(barTrack.width * (LayoutMirroring.enabled ? 1 - root.chargeLimitFraction : root.chargeLimitFraction)) - width / 2
            anchors.verticalCenter: barTrack.verticalCenter
            color: root.bar.foreground
            opacity: root.chargeLimitFraction > 0 && root.activeChargeLimit === "on" ? 0.65 : 0

            Behavior on opacity { NumberAnimation { duration: Style.duration(160) } }
          }
        }

        // ---------- Stats ----------
        // Visibility is intentionally only gated by "we've ever loaded data" so
        // the section never collapses mid-transition. fullyCharged is *not* part
        // of the condition: UPower briefly reports FullyCharged on plug-in when
        // the battery sits above the charge-control start threshold, and we
        // refuse to flicker the whole panel for that ~1s window.
        Row {
          visible: root.batteryInfo.percentage !== undefined
          width: parent.width
          spacing: Style.space(20)

          Column {
            width: (parent.width - parent.spacing) / 2
            spacing: Style.spacing.labelGap
            InfoPair { label: Commons.I18n.t("power.batterySize"); value: root.reading(root.batteryInfo.size) }
            InfoPair {
              visible: !!root.batteryInfo.health
              label: Commons.I18n.t("power.batteryHealth")
              value: root.reading(root.batteryInfo.health)
            }
          }

          Column {
            width: (parent.width - parent.spacing) / 2
            spacing: Style.spacing.labelGap
            InfoPair {
              label: root.chargeThresholdActive ? Commons.I18n.t("power.chargeLimit") : (root.discharging ? Commons.I18n.t("power.timeLeft") : Commons.I18n.t("power.timeToFull"))
              value: root.chargeThresholdActive ? (root.reading(root.batteryInfo.threshold) || "-") : (root.batteryFlowIdle ? "-" : (root.batteryInfo.time || "—"))
            }
            InfoPair {
              label: root.chargeThresholdActive ? Commons.I18n.t("power.batteryState") : (root.discharging ? Commons.I18n.t("power.discharging") : Commons.I18n.t("power.charging"))
              value: root.chargeThresholdActive ? Commons.I18n.t("power.holding") : (root.batteryFull ? "-" : root.reading(root.batteryInfo.rate))
            }
          }
        }

        // ---------- Charger: its rating, and how its power is shared ----------
        // One bar is the charger's whole rating: the solid part flows into the
        // battery, the softer part is what the system takes, the track is what
        // is left. Without a sensor for the draw only the battery's part shows.
        PanelSeparator {
          visible: chargerSection.visible
          foreground: root.bar.foreground
        }

        Column {
          id: chargerSection
          readonly property var flow: root.chargerFlow
          readonly property bool maxed: flow !== null && flow.maxed
          visible: flow !== null
          width: parent.width
          spacing: Style.space(10)

          Item {
            width: parent.width
            implicitHeight: Math.max(chargerHeader.implicitHeight, chargerRating.implicitHeight)

            PanelSectionHeader {
              id: chargerHeader
              text: Commons.I18n.t("power.charger")
              foreground: root.bar.foreground
              fontFamily: root.bar.fontFamily
              anchors.left: parent.left
              anchors.verticalCenter: parent.verticalCenter
            }

            InfoValue {
              id: chargerRating
              anchors.right: parent.right
              anchors.verticalCenter: parent.verticalCenter
              color: chargerSection.maxed ? Commons.Color.warning : root.bar.foreground
              text: {
                var flow = chargerSection.flow
                if (!flow) return ""
                if (flow.draw < 0) return root.reading(root.batteryInfo.charger)
                return Commons.I18n.t("power.chargerUse").arg(root.reading(Model.wattsReading(flow.draw))).arg(root.reading(root.batteryInfo.charger))
              }

              Behavior on color { ColorAnimation { duration: Style.duration(220) } }
            }
          }

          Item {
            width: parent.width
            implicitHeight: Style.space(6)

            Rectangle {
              id: chargerTrack
              anchors.fill: parent
              radius: height / 2
              color: Qt.rgba(root.bar.foreground.r, root.bar.foreground.g, root.bar.foreground.b, 0.12)
            }

            // The system's part spans both shares and the battery's covers its
            // start, so the two meet without a seam.
            Rectangle {
              readonly property real fraction: chargerSection.flow ? Math.min(1, chargerSection.flow.batteryFraction + chargerSection.flow.systemFraction) : 0
              visible: chargerSection.flow !== null && chargerSection.flow.systemFraction > 0
              anchors.left: chargerTrack.left
              anchors.verticalCenter: chargerTrack.verticalCenter
              height: chargerTrack.height
              radius: chargerTrack.radius
              width: Math.max(chargerTrack.height, chargerTrack.width * fraction)
              color: chargerSection.maxed
                ? Qt.rgba(Commons.Color.warning.r, Commons.Color.warning.g, Commons.Color.warning.b, 0.75)
                : Qt.rgba(root.bar.foreground.r, root.bar.foreground.g, root.bar.foreground.b, 0.38)

              Behavior on width { NumberAnimation { duration: Style.duration(250); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
              Behavior on color { ColorAnimation { duration: Style.duration(220) } }
            }

            Rectangle {
              visible: chargerSection.flow !== null && chargerSection.flow.batteryFraction > 0
              anchors.left: chargerTrack.left
              anchors.verticalCenter: chargerTrack.verticalCenter
              height: chargerTrack.height
              radius: chargerTrack.radius
              width: chargerSection.flow ? Math.max(chargerTrack.height, chargerTrack.width * chargerSection.flow.batteryFraction) : 0
              color: root.batteryFillColor

              Behavior on width { NumberAnimation { duration: Style.duration(250); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
            }
          }

          Row {
            width: parent.width
            spacing: Style.space(20)

            InfoPair {
              width: (parent.width - parent.spacing) / 2
              readonly property bool draining: chargerSection.flow !== null && chargerSection.flow.drain > 0
              label: draining ? Commons.I18n.t("power.chargerFromBattery") : Commons.I18n.t("power.chargerToBattery")
              value: draining ? root.reading(Model.wattsReading(chargerSection.flow.drain))
                : chargerSection.flow && chargerSection.flow.battery > 0 ? root.reading(Model.wattsReading(chargerSection.flow.battery)) : "-"
            }

            InfoPair {
              width: (parent.width - parent.spacing) / 2
              label: Commons.I18n.t("power.chargerToSystem")
              value: chargerSection.flow && chargerSection.flow.system >= 0 ? root.reading(Model.wattsReading(chargerSection.flow.system)) : "—"
            }
          }

          Row {
            visible: chargerSection.maxed
            width: parent.width
            spacing: Style.space(6)

            Text {
              id: chargerWarnIcon
              text: "󰀦"
              textFormat: Text.PlainText
              color: Commons.Color.warning
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.caption
              anchors.verticalCenter: parent.verticalCenter
            }

            Text {
              text: chargerSection.flow && chargerSection.flow.drain > 0 ? Commons.I18n.t("power.chargerShort") : Commons.I18n.t("power.chargerMaxed")
              textFormat: Text.PlainText
              color: Commons.Color.warning
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.caption
              wrapMode: Text.WordWrap
              width: parent.width - chargerWarnIcon.implicitWidth - parent.spacing
              anchors.verticalCenter: parent.verticalCenter
            }
          }
        }

        // ---------- Last 24 hours: level, external power, screen-on time ----------
        PanelSeparator {
          foreground: root.bar.foreground
        }

        Column {
          id: usageSection
          width: parent.width
          spacing: Style.space(10)

          readonly property int hoveredIndex: chartMouse.containsMouse
            ? Math.max(0, Math.min(23, Math.floor(chartMouse.mouseX / usageChart.slot))) : -1
          readonly property var hovered: hoveredIndex >= 0 ? root.usage.columns[hoveredIndex] : null

          PanelSectionHeader {
            text: Commons.I18n.t("power.batteryHistory")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
          }

          // One column per hour, oldest first in every language: the level as
          // a bar (dimmed where it is only the line between two readings) over
          // a strip for the part of the hour on external power.
          Item {
            id: usageChart
            width: parent.width
            implicitHeight: levelHeight + Style.space(3) + stripHeight

            readonly property real slot: width / 24
            readonly property int levelHeight: Style.space(36)
            readonly property int stripHeight: Style.space(3)

            Repeater {
              model: root.usage.columns

              Item {
                id: hourColumn
                required property var modelData
                required property int index

                x: Math.round(index * usageChart.slot)
                width: Math.round((index + 1) * usageChart.slot) - x - 1
                height: usageChart.implicitHeight

                Rectangle {
                  visible: usageSection.hoveredIndex === hourColumn.index
                  x: -1
                  y: -Style.space(2)
                  width: parent.width + 2
                  height: parent.height + Style.space(4)
                  radius: Style.space(2)
                  color: Qt.rgba(root.bar.foreground.r, root.bar.foreground.g, root.bar.foreground.b, 0.14)
                }

                Rectangle {
                  visible: hourColumn.modelData.level >= 0
                  width: parent.width
                  height: Math.max(1, Math.round(usageChart.levelHeight * hourColumn.modelData.level / 100))
                  y: usageChart.levelHeight - height
                  radius: 1
                  color: root.bar.foreground
                  opacity: hourColumn.modelData.measured ? 0.9 : 0.3
                }

                Rectangle {
                  y: usageChart.implicitHeight - height
                  width: parent.width
                  height: usageChart.stripHeight
                  color: Qt.rgba(root.bar.foreground.r, root.bar.foreground.g, root.bar.foreground.b, 0.12)

                  Rectangle {
                    width: Math.round(parent.width * hourColumn.modelData.plugged / 3600)
                    height: parent.height
                    color: Style.selectedStateColor(root.bar.foreground, Commons.Color.accent)
                  }
                }
              }
            }

            MouseArea {
              id: chartMouse
              anchors.fill: parent
              hoverEnabled: true
            }

            // Follows the hovered hour: its time and the level's change over it.
            PanelToolTip {
              visible: usageSection.hovered !== null
              delay: 0
              fontFamily: root.bar.fontFamily
              x: Math.max(0, Math.min(usageChart.width - width, (usageSection.hoveredIndex + 0.5) * usageChart.slot - width / 2))
              y: -height - Style.space(6)
              text: {
                var hour = usageSection.hovered
                if (!hour) return ""
                var from = root.usageTime(hour.start)
                var to = root.usageTime(hour.start + 3600)
                // A single-digit change keeps a decimal, unless that decimal is zero.
                var change = Math.abs(hour.change) < 9.95 ? Math.round(hour.change * 10) / 10 : Math.round(hour.change)
                if (hour.level < 0 || change === 0) return Commons.I18n.t("power.usageHourEmpty").arg(from).arg(to)
                return (change > 0 ? Commons.I18n.t("power.usageHourGained") : Commons.I18n.t("power.usageHourUsed"))
                  .arg(from).arg(to).arg(Commons.I18n.formatNumber(Math.abs(change), change % 1 === 0 ? 0 : 1) + "%")
              }
            }
          }

          Row {
            width: parent.width
            spacing: Style.space(20)

            Column {
              width: (parent.width - parent.spacing) / 2
              spacing: Style.spacing.labelGap

              InfoPair {
                label: Commons.I18n.t("power.screenOn")
                value: root.usageDuration(root.usage.screen)
              }

              Item {
                width: parent.width
                implicitHeight: sleepPair.implicitHeight

                InfoPair {
                  id: sleepPair
                  label: Commons.I18n.t("power.deepSleep")
                  value: root.sleepShort || "—"
                  valueColor: root.sleepLowS0ix ? Commons.Color.warning : root.bar.foreground
                }

                MouseArea {
                  id: sleepMouse
                  anchors.fill: parent
                  hoverEnabled: true
                }

                PanelToolTip {
                  visible: root.sleepTooltip !== "" && sleepMouse.containsMouse
                  text: root.sleepTooltip
                  fontFamily: root.bar.fontFamily
                }
              }
            }

            Column {
              width: (parent.width - parent.spacing) / 2
              spacing: Style.spacing.labelGap

              InfoPair {
                label: Commons.I18n.t("power.batteryUsed")
                value: Commons.I18n.formatNumber(Math.round(root.usage.used)) + "%"
              }

              InfoPair {
                label: Commons.I18n.t("power.standby")
                value: root.standbyRemaining || "—"
              }
            }
          }

          Row {
            visible: root.sleepLowS0ix
            width: parent.width
            spacing: Style.space(6)

            Text {
              id: s0ixWarnIcon
              text: "󰀦"
              textFormat: Text.PlainText
              color: Commons.Color.warning
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.caption
              anchors.verticalCenter: parent.verticalCenter
            }

            Text {
              text: Commons.I18n.t("power.shallowSleep").arg(root.reading(root.batteryInfo.sleep_s0ix))
              textFormat: Text.PlainText
              color: Commons.Color.warning
              font.family: root.bar.fontFamily
              font.pixelSize: Style.font.caption
              elide: Text.ElideRight
              width: parent.width - s0ixWarnIcon.implicitWidth - parent.spacing
              anchors.verticalCenter: parent.verticalCenter
            }
          }
        }

        // ---------- Battery saver: charge limit toggle (+ contextual one-time top-up) ----------
        PanelSeparator {
          visible: root.chargeLimitSupported
          foreground: root.bar.foreground
        }

        Column {
          visible: root.chargeLimitSupported
          width: parent.width
          spacing: Style.space(10)

          PanelSectionHeader {
            text: Commons.I18n.t("power.batterySaver")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
          }

          // The two switches sit as close as the battery stats lines above.
          Column {
            width: parent.width
            spacing: Style.spacing.labelGap

            Item {
              width: parent.width
              implicitHeight: limitLabel.implicitHeight

              InfoLabel {
                id: limitLabel
                text: root.chargeLimitLabel
                elide: Text.ElideRight
                anchors.left: parent.left
                anchors.right: limitSwitch.left
                anchors.rightMargin: Style.space(8)
              }

              ToggleSwitch {
                id: limitSwitch
                checked: root.chargeLimitEnabled
                busy: limitProc.running
                trackHeight: Math.round(limitLabel.font.pixelSize * 1.2)
                cursorPad: Style.space(3)
                hasCursor: root.cursorActive && root.focusRow === "limit"
                foreground: root.bar.foreground
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                onHovered: function(h) {
                  if (h) {
                    root.cursorActive = true
                    root.focusRow = "limit"
                  }
                }
                onToggled: root.toggleChargeLimit()
              }
            }

            // Collapsing container matching the Wi-Fi band pills so toggling the
            // charge limit smoothly slides the section below instead of snapping.
            Item {
              id: topUpClip
              width: parent.width
              // Clip only while collapsing/expanding so topUpSwitch's outer cursor
              // ring isn't trimmed along the right/vertical edges at rest.
              clip: height < topUpRow.implicitHeight
              visible: height > 0
              height: root.showTopUpButton ? topUpRow.implicitHeight : 0
              opacity: root.showTopUpButton ? 1 : 0

              Behavior on height {
                NumberAnimation { duration: Style.duration(140); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
              }
              Behavior on opacity {
                NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic }
              }

              Item {
                id: topUpRow
                width: parent.width
                implicitHeight: topUpLabel.implicitHeight

                InfoLabel {
                  id: topUpLabel
                  text: Commons.I18n.t("power.topUpOnce")
                  font.italic: true
                  elide: Text.ElideRight
                  anchors.left: parent.left
                  anchors.right: topUpSwitch.left
                  anchors.rightMargin: Style.space(8)
                  anchors.verticalCenter: parent.verticalCenter
                }

                ToggleSwitch {
                  id: topUpSwitch
                  checked: root.toppingUpOnce
                  busy: limitProc.running
                  interactive: false
                  cursorRing: true
                  trackHeight: Math.round(limitLabel.font.pixelSize * 1.2)
                  cursorPad: Style.space(3)
                  hasCursor: root.cursorActive && root.focusRow === "topup"
                  foreground: root.bar.foreground
                  anchors.right: parent.right
                  anchors.verticalCenter: parent.verticalCenter
                }

                MouseArea {
                  anchors.fill: parent
                  hoverEnabled: true
                  cursorShape: Qt.PointingHandCursor
                  onContainsMouseChanged: {
                    if (containsMouse) {
                      root.cursorActive = true
                      root.focusRow = "topup"
                    }
                  }
                  onClicked: root.toggleTopUpOnce()
                }
              }
            }
          }

          Text {
            visible: root.chargeLimitError !== ""
            text: root.chargeLimitError
            textFormat: Text.PlainText
            color: Commons.Color.urgent
            font.family: root.bar.fontFamily
            font.pixelSize: Style.font.caption
            elide: Text.ElideRight
            width: parent.width
          }
        }

        // ---------- Power profile picker ----------
        PanelSeparator {
          foreground: root.bar.foreground
        }

        Column {
          width: parent.width
          spacing: Style.space(10)

          PanelSectionHeader {
            text: Commons.I18n.t("power.powerProfile")
            foreground: root.bar.foreground
            fontFamily: root.bar.fontFamily
          }

          Row {
            id: profileRow
            width: parent.width
            spacing: Style.space(6)

            readonly property real cellWidth: root.profiles.length > 0
              ? (width - spacing * (root.profiles.length - 1)) / root.profiles.length
              : 0

            Repeater {
              model: root.profiles
              Button {
                required property var modelData
                required property int index
                width: profileRow.cellWidth
                iconText: root.profileIcon(String(modelData))
                iconSize: Style.font.title
                text: Model.profileLabel(modelData, Commons.I18n.t)
                fontSize: Style.font.bodySmall
                foreground: root.bar.foreground
                fontFamily: root.bar.fontFamily
                horizontalPadding: Style.spacing.controlPaddingX
                verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
                bordered: true
                active: root.activeProfile === modelData
                hasCursor: root.cursorActive && root.focusRow === "profile" && root.profileIndex === index
                onClicked: root.setProfile(modelData)
                onHovered: function(h) {
                  if (h) {
                    root.cursorActive = true
                    root.focusRow = "profile"
                    root.profileIndex = index
                  }
                }
              }
            }
          }
        }
      }
    }
  }

  component InfoPair: Item {
    property string label: ""
    property string value: ""
    property color valueColor: root.bar.foreground

    width: parent.width
    implicitHeight: Math.max(pairLabel.implicitHeight, pairValue.implicitHeight)

    InfoLabel {
      id: pairLabel
      text: parent.label
      elide: Text.ElideRight
      anchors.left: parent.left
      anchors.right: pairValue.left
      anchors.rightMargin: Style.space(8)
      anchors.verticalCenter: parent.verticalCenter
    }

    InfoValue {
      id: pairValue
      text: parent.value
      color: parent.valueColor
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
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
