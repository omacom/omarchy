import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model
import "Store.js" as Store

Panel {
  id: root
  moduleName: "omarchy.devices"
  ipcTarget: "omarchy.devices"
  manageIpc: false

  readonly property int panelWidth: Style.space(390)
  readonly property int refreshBtnSize: Style.spacing.controlHeight
  readonly property string backendCmd: "omarchy-device-hub"

  readonly property color fg: root.bar ? root.bar.foreground : Commons.Color.foreground
  readonly property color accent: Commons.Color.accent
  readonly property string fontFamily: root.bar ? root.bar.fontFamily : Style.font.family

  function tr(key) {
    return Commons.I18n.t(key)
  }

  function summaryDisplayText() {
    if (!root.summary) return Commons.I18n.t("devices.noDevices")
    var conn = Number(root.summary.connected || 0)
    var paired = Number(root.summary.paired || 0)
    var parts = [Commons.I18n.t("devices.activeCount").replace("%1", conn)]
    if (paired > conn) parts.push(Commons.I18n.t("devices.totalCount").replace("%1", paired))
    if (root.summary.lowBatteryCount > 0) parts.push(Commons.I18n.t("devices.lowCount").replace("%1", root.summary.lowBatteryCount))
    return parts.join(" · ")
  }

  function barTooltipText() {
    if (!root.devices || root.devices.length === 0) return Commons.I18n.t("devices.title")
    var lines = []
    for (var i = 0; i < root.devices.length; i++) {
      var d = root.devices[i]
      if (!d || d.state === "offline") continue
      var label = d.shortName || d.name
      if (d.battery && d.battery.percent !== null && d.battery.percent !== undefined) {
        label += " · " + d.battery.percent + "%"
      } else if (d.state === "asleep") {
        label += " · " + Commons.I18n.t("devices.asleep")
      }
      lines.push(label)
    }
    if (lines.length === 0) {
      return Commons.I18n.t("devices.title") + " · " + Commons.I18n.t("devices.pairedCount").replace("%1", root.devices.length)
    }
    return lines.join("\n")
  }

  // Shared with every monitor through Store.js; never written directly.
  property var summary: ({ connected: 0, paired: 0, lowBatteryCount: 0, lowestBattery: null })
  property var devices: []
  property bool loading: false
  property bool busyAction: false
  property string lastError: ""

  property string selectedDeviceId: ""
  property string previousSelectedId: ""
  property bool offlineExpanded: false
  property string copiedNoticeId: ""

  // Row layout. These lists only change when membership or structure changes,
  // so a value update (battery tick, optimistic toggle) never rebuilds a row,
  // closes a dropdown, or interrupts a slider drag.
  property var activeIds: []
  property var offlineIds: []
  property var sections: []
  property string activeSig: ""
  property string offlineSig: ""
  property string sectionSig: ""

  // Keyboard cursor
  property bool cursorActive: false
  property string cursorKey: ""
  property var rowItems: ({})

  // Open dropdowns by row key. A destroyed dropdown always clears its own key,
  // so the panel can never be left thinking a popup owns the keyboard.
  property var openDropdowns: ({})
  property int openDropdownCount: 0
  readonly property bool anyDropdownOpen: openDropdownCount > 0

  // Two-step confirm for irreversible actions
  property string armedKey: ""

  // In-panel hint bubble
  property string activeHintText: ""
  property real activeHintX: 0
  property real activeHintY: 0
  property bool activeHintShown: false

  // Serial of the backend job currently running on this (leader) widget
  property int runningSerial: -1

  readonly property var selectedDevice: Model.findDeviceById(root.devices, root.selectedDeviceId)
  readonly property bool hasLowBattery: Number(root.summary.lowBatteryCount || 0) > 0
  readonly property bool rtl: LayoutMirroring.enabled

  readonly property var cursorKeys: {
    var keys = []
    if (root.selectedDevice) {
      var ids = Model.cursorControlIds(root.selectedDevice)
      for (var i = 0; i < ids.length; i++) keys.push("ctl:" + ids[i])
      return keys
    }
    for (var a = 0; a < root.activeIds.length; a++) keys.push("dev:" + root.activeIds[a])
    if (root.offlineIds.length > 0) keys.push("offline-toggle")
    if (root.offlineExpanded) {
      for (var o = 0; o < root.offlineIds.length; o++) keys.push("dev:" + root.offlineIds[o])
    }
    return keys
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  // ---- Store plumbing --------------------------------------------------------

  function syncFromStore(s) {
    if (root.devices !== s.devices) {
      root.devices = s.devices
      root.hideHint()
    }
    if (root.summary !== s.summary) root.summary = s.summary
    root.loading = s.loading
    root.busyAction = s.busy
    root.lastError = s.error
    root.updateStructure()
    if (root.selectedDeviceId !== "" && !Model.findDeviceById(root.devices, root.selectedDeviceId)) {
      root.selectedDeviceId = ""
    }
  }

  function updateStructure() {
    var g = Model.groupDevices(root.devices)
    var a = g.active.join("\n")
    if (a !== root.activeSig) {
      root.activeSig = a
      root.activeIds = g.active
    }
    var o = g.offline.join("\n")
    if (o !== root.offlineSig) {
      root.offlineSig = o
      root.offlineIds = g.offline
    }
    var dev = Model.findDeviceById(root.devices, root.selectedDeviceId)
    var secs = Model.sectionStructure(dev ? dev.controls : [])
    var sig = root.selectedDeviceId + "|" + Model.structureSignature(secs)
    if (sig !== root.sectionSig) {
      root.sectionSig = sig
      root.sections = secs
    }
  }

  // Leader only: Store calls this to run one backend job at a time.
  function execJob(job) {
    var proc = job.kind === "scan" ? scanProc : (job.kind === "detail" ? detailProc : opProc)
    proc.outBuf = ""
    proc.errBuf = ""
    proc.jobSerial = job.serial
    proc.command = [root.backendCmd].concat(job.args)
    root.runningSerial = job.serial
    watchdog.restart()
    proc.running = true
  }

  function refresh() {
    Store.requestScan(root)
  }

  function setControl(ctrlId, value) {
    if (root.selectedDeviceId === "") return
    Store.setControl(root.selectedDeviceId, ctrlId, value, root)
  }

  function runAction(actionId) {
    if (root.selectedDeviceId === "") return
    Store.runAction(root.selectedDeviceId, actionId, root)
  }

  function copyCommand(noticeId, cmdText) {
    var text = String(cmdText)
    var done = false
    try {
      if (typeof Quickshell.clipboardText === "string") {
        Quickshell.clipboardText = text
        done = true
      }
    } catch (e) {
      done = false
    }
    // argv only, never a shell string
    if (!done) Quickshell.execDetached(["wl-copy", "--", text])
    root.copiedNoticeId = noticeId
    copiedResetTimer.restart()
  }

  // ---- Hint bubble -----------------------------------------------------------

  function showHint(item, text) {
    if (!text || !item || !panel.loadedContent) return
    var pos = item.mapToItem(panel.loadedContent, item.width / 2, item.height / 2)
    root.activeHintText = text
    root.activeHintX = pos.x
    root.activeHintY = pos.y
    hintDelayTimer.restart()
  }

  function hideHint() {
    hintDelayTimer.stop()
    root.activeHintShown = false
    root.activeHintText = ""
  }

  // Keyboard cursor on a row with a hint shows that hint.
  function syncKeyboardHint() {
    root.hideHint()
    if (!root.cursorActive) return
    var row = root.rowItems[root.cursorKey]
    if (row && row.hintText && row.hintAnchor) root.showHint(row.hintAnchor, row.hintText)
  }

  // ---- Rows, dropdowns, confirm ---------------------------------------------

  function registerRow(key, item) {
    root.rowItems[key] = item
  }

  function unregisterRow(key, item) {
    if (root.rowItems[key] === item) delete root.rowItems[key]
  }

  function setDropdownOpen(key, open) {
    var had = root.openDropdowns[key] === true
    if (open === had) return
    if (open) root.openDropdowns[key] = true
    else delete root.openDropdowns[key]
    root.openDropdownCount = Object.keys(root.openDropdowns).length
  }

  function arm(key) {
    root.armedKey = key
    armTimer.restart()
  }

  function disarm() {
    root.armedKey = ""
    armTimer.stop()
  }

  // ---- Keyboard cursor -------------------------------------------------------

  function setCursor(key) {
    if (root.anyDropdownOpen) return
    root.cursorActive = true
    root.cursorKey = key
  }

  function ensureCursorVisible(item) {
    var lc = panel.loadedContent
    if (!item || !lc) return
    var flick = lc.outerScroll
    var col = lc.contentColumn
    var maxY = Math.max(0, flick.contentHeight - flick.height)
    if (maxY <= 0) return
    var margin = Style.space(6)
    var top = item.mapToItem(col, 0, 0).y
    var bottom = top + item.height
    if (top < flick.contentY + margin) flick.contentY = Math.max(0, Math.min(maxY, top - margin))
    else if (bottom > flick.contentY + flick.height - margin)
      flick.contentY = Math.max(0, Math.min(maxY, bottom + margin - flick.height))
  }

  function scrollToTop() {
    var lc = panel.loadedContent
    if (lc) lc.outerScroll.contentY = 0
  }

  function moveCursor(dy) {
    var keys = root.cursorKeys
    if (keys.length === 0) return
    var i = keys.indexOf(root.cursorKey)
    var next = i < 0 ? (dy > 0 ? 0 : keys.length - 1) : Math.max(0, Math.min(keys.length - 1, i + dy))
    root.cursorKey = keys[next]
    if (next === 0) root.scrollToTop()
    else root.ensureCursorVisible(root.rowItems[root.cursorKey])
    root.syncKeyboardHint()
  }

  function adjustCursor(dx) {
    var key = root.cursorKey
    if (key === "offline-toggle") {
      root.offlineExpanded = dx > 0
    } else if (key.indexOf("dev:") === 0) {
      if (dx > 0) root.selectedDeviceId = key.slice(4)
    } else {
      var row = root.rowItems[key]
      if (row && row.enabled) row.adjust(dx)
    }
    root.syncKeyboardHint()
  }

  function activateCursor() {
    var key = root.cursorKey
    if (key === "offline-toggle") {
      root.offlineExpanded = !root.offlineExpanded
    } else if (key.indexOf("dev:") === 0) {
      root.selectedDeviceId = key.slice(4)
    } else {
      var row = root.rowItems[key]
      if (row && row.enabled) row.activate()
    }
    root.syncKeyboardHint()
  }

  function handleMove(dx, dy) {
    if (!root.cursorActive) {
      root.cursorActive = true
      if (root.cursorKeys.indexOf(root.cursorKey) < 0 && root.cursorKeys.length > 0) root.cursorKey = root.cursorKeys[0]
      root.syncKeyboardHint()
      return
    }
    if (dy !== 0) root.moveCursor(dy)
    else if (dx !== 0) root.adjustCursor(dx)
  }

  // Esc: cancel a pending confirm, then detail -> overview, then close.
  function stepBack() {
    if (root.armedKey !== "") {
      root.disarm()
    } else if (root.selectedDeviceId !== "") {
      root.selectedDeviceId = ""
    } else {
      root.close()
    }
  }

  onCursorKeyChanged: root.disarm()

  onSelectedDeviceIdChanged: {
    var prev = root.previousSelectedId
    root.previousSelectedId = root.selectedDeviceId
    root.hideHint()
    root.disarm()
    root.updateStructure()
    root.scrollToTop()
    if (root.selectedDeviceId !== "") {
      Store.requestDetail(root.selectedDeviceId, root)
      root.cursorKey = ""
      if (root.cursorActive) Qt.callLater(function() {
        if (root.cursorKeys.length > 0) root.cursorKey = root.cursorKeys[0]
      })
    } else if (prev !== "") {
      root.cursorKey = "dev:" + prev
    }
  }

  onOpenedChanged: {
    root.hideHint()
    root.disarm()
    root.cursorActive = false
    if (root.opened) {
      root.cursorKey = ""
      Store.requestScan(root)
      if (root.selectedDeviceId !== "") Store.requestDetail(root.selectedDeviceId, root)
    } else {
      root.openDropdowns = ({})
      root.openDropdownCount = 0
    }
  }

  // No scan here: state is fetched when the panel opens (or on `refresh`),
  // never per monitor at startup and never on a timer.
  Component.onCompleted: Store.register(root)
  Component.onDestruction: Store.unregister(root)

  ShellIpc {
    target: root.ipcTarget
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
    function refresh(): string { root.refresh(); return "ok" }
  }

  Timer {
    id: copiedResetTimer
    interval: 1600
    repeat: false
    onTriggered: root.copiedNoticeId = ""
  }

  Timer {
    id: armTimer
    interval: 4000
    repeat: false
    onTriggered: root.armedKey = ""
  }

  Timer {
    id: hintDelayTimer
    interval: 120
    repeat: false
    onTriggered: {
      if (root.activeHintText !== "") root.activeHintShown = true
    }
  }

  // A hung backend must never wedge the shared queue.
  Timer {
    id: watchdog
    interval: 60000
    repeat: false
    onTriggered: {
      scanProc.running = false
      detailProc.running = false
      opProc.running = false
      Store.finishJob(root.runningSerial, "", Commons.I18n.t("devices.errorTimeout"), -1)
    }
  }

  component JobProcess: Process {
    id: jp
    property string outBuf: ""
    property string errBuf: ""
    property int jobSerial: -1
    stdout: SplitParser {
      onRead: function(line) { jp.outBuf += line }
    }
    stderr: SplitParser {
      onRead: function(line) { jp.errBuf += line + "\n" }
    }
    onExited: function(exitCode, exitStatus) {
      if (jp.jobSerial === root.runningSerial) watchdog.stop()
      Store.finishJob(jp.jobSerial, jp.outBuf, jp.errBuf, exitCode)
    }
  }

  // Strictly serialized by Store: at most one of these runs at a time.
  JobProcess { id: scanProc }
  JobProcess { id: detailProc }
  JobProcess { id: opProc }

  // Bar button with subtle low-battery dot when any device is <= 20%
  Item {
    id: buttonWrap
    implicitWidth: button.implicitWidth
    implicitHeight: button.implicitHeight

    BarIconButton {
      id: button
      anchors.fill: parent
      bar: root.bar
      text: "󰾰"
      tooltipText: root.barTooltipText()
      onPressed: function(b) {
        if (b === Qt.LeftButton) root.toggle()
        else if (b === Qt.RightButton) root.refresh()
      }
    }

    Rectangle {
      visible: root.hasLowBattery
      width: Math.max(5, Math.round(Style.space(6)))
      height: width
      radius: width / 2
      color: Commons.Color.urgent
      anchors.top: parent.top
      anchors.right: parent.right
      anchors.topMargin: Style.space(5)
      anchors.rightMargin: Style.space(4)
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(root.panelWidth)
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias outerScroll: outerScroll
      property alias contentColumn: contentColumn
      anchors.fill: parent
      blocked: root.anyDropdownOpen
      implicitHeight: headerBar.implicitHeight + Style.space(10) + outerScroll.height

      onMoveRequested: function(dx, dy) { root.handleMove(dx, dy) }
      onActivateRequested: {
        if (!root.cursorActive) root.handleMove(0, 0)
        else root.activateCursor()
      }
      onCloseRequested: root.stepBack()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t === "r" || t === "R") root.refresh()
      }

      // Fixed top-right refresh button shared by both overview & detail views
      Item {
        id: headerBar
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        implicitHeight: Math.max(root.refreshBtnSize, root.selectedDevice === null ? overviewHero.implicitHeight : backBtn.implicitHeight)
        height: implicitHeight

        // Overview hero (left of the fixed refresh button)
        PanelHero {
          id: overviewHero
          visible: root.selectedDevice === null
          anchors.left: parent.left
          anchors.right: refreshBtn.left
          anchors.rightMargin: Style.space(8)
          anchors.verticalCenter: parent.verticalCenter
          foreground: root.fg
          fontFamily: root.fontFamily
          title: Commons.I18n.t("devices.title")
          meta: root.loading && root.devices.length === 0 ? Commons.I18n.t("devices.scanning") : root.summaryDisplayText()
          iconComponent: Text {
            textFormat: Text.PlainText
            text: "󰾰"
            color: root.hasLowBattery ? Commons.Color.urgent : root.fg
            font.family: root.fontFamily
            font.pixelSize: Style.font.display
          }
        }

        // Detail back button (left of the fixed refresh button)
        Button {
          id: backBtn
          visible: root.selectedDevice !== null
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
          text: (root.rtl ? "\u203a" : "\u2039") + " " + Commons.I18n.t("devices.back")
          fontSize: Style.font.bodySmall
          foreground: root.fg
          fontFamily: root.fontFamily
          bordered: true
          onClicked: root.selectedDeviceId = ""
        }

        // Constant-size, constant-position refresh button
        Button {
          id: refreshBtn
          anchors.right: parent.right
          anchors.top: parent.top
          width: root.refreshBtnSize
          height: root.refreshBtnSize
          horizontalPadding: 0
          verticalPadding: 0
          iconText: "󰑐"
          text: ""
          iconSize: Style.font.bodySmall
          iconSpinning: root.loading || root.busyAction
          foreground: root.fg
          fontFamily: root.fontFamily
          bordered: true
          enabled: !root.loading && !root.busyAction
          tooltipText: Commons.I18n.t("devices.refresh")
          onClicked: root.refresh()
        }
      }

      Flickable {
        id: outerScroll
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: headerBar.bottom
        anchors.topMargin: Style.space(10)
        readonly property real maxScrollHeight: Math.max(
          Style.space(180),
          (panel.availableCardHeight > 0 ? panel.availableCardHeight : Style.space(900))
            - panel.verticalContentInset
            - headerBar.height
            - Style.space(12)
        )
        implicitHeight: Math.min(contentColumn.implicitHeight, maxScrollHeight)
        height: implicitHeight
        contentWidth: width
        contentHeight: contentColumn.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds

        onContentYChanged: root.hideHint()

        ScrollBar.vertical: ScrollBar {
          policy: outerScroll.contentHeight > outerScroll.height ? ScrollBar.AsNeeded : ScrollBar.AlwaysOff
        }

        Column {
          id: contentColumn
          width: outerScroll.width
          spacing: Style.space(10)

          // ---------------- OVERVIEW ----------------
          Column {
            id: overviewView
            visible: root.selectedDevice === null
            width: parent.width
            spacing: Style.space(10)

            PanelSeparator {
              width: parent.width
              foreground: root.fg
            }

            ErrorBanner {}

            // Empty state
            Text {
              visible: !root.loading && root.devices.length === 0
              width: parent.width
              text: Commons.I18n.t("devices.empty")
              textFormat: Text.PlainText
              color: root.fg
              opacity: 0.65
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
              horizontalAlignment: Text.AlignHCenter
              topPadding: Style.space(16)
              bottomPadding: Style.space(16)
            }

            // Active (connected / asleep) devices
            PanelSectionHeader {
              visible: root.activeIds.length > 0
              width: parent.width
              text: Commons.I18n.t("devices.active")
              foreground: root.fg
              fontFamily: root.fontFamily
            }

            Repeater {
              model: root.activeIds
              delegate: DeviceCard {
                width: overviewView.width
                deviceId: modelData
                onActivated: root.selectedDeviceId = modelData
              }
            }

            // Paired / Offline collapsible section
            CursorSurface {
              id: offlineHeader
              visible: root.offlineIds.length > 0
              width: parent.width
              height: Math.max(offlineHeaderText.implicitHeight, offlineToggleLabel.implicitHeight) + Style.space(6)
              foreground: root.fg
              accent: root.accent
              hasCursor: root.cursorActive && root.cursorKey === "offline-toggle"

              function activate() { root.offlineExpanded = !root.offlineExpanded }
              function adjust(dx) { root.offlineExpanded = dx > 0 }
              Component.onCompleted: root.registerRow("offline-toggle", offlineHeader)
              Component.onDestruction: root.unregisterRow("offline-toggle", offlineHeader)

              PanelSectionHeader {
                id: offlineHeaderText
                anchors.left: parent.left
                anchors.right: offlineToggleLabel.left
                anchors.rightMargin: Style.space(8)
                anchors.verticalCenter: parent.verticalCenter
                text: Commons.I18n.t("devices.offlineHeading").replace("%1", root.offlineIds.length)
                foreground: root.fg
                fontFamily: root.fontFamily
              }

              Text {
                id: offlineToggleLabel
                anchors.right: parent.right
                anchors.rightMargin: Style.space(4)
                anchors.verticalCenter: parent.verticalCenter
                text: root.offlineExpanded ? Commons.I18n.t("devices.hide") : Commons.I18n.t("devices.show")
                textFormat: Text.PlainText
                color: root.fg
                opacity: offlineHeader.hasCursor ? 0.95 : 0.6
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
              }

              MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onContainsMouseChanged: if (containsMouse) root.setCursor("offline-toggle")
                onClicked: offlineHeader.activate()
              }
            }

            Repeater {
              model: root.offlineExpanded ? root.offlineIds : []
              delegate: DeviceCard {
                width: overviewView.width
                deviceId: modelData
                dimmed: true
                onActivated: root.selectedDeviceId = modelData
              }
            }
          }

          // ---------------- DETAIL VIEW ----------------
          Column {
            id: detailView
            visible: root.selectedDevice !== null
            width: parent.width
            spacing: Style.space(10)

            readonly property var dev: root.selectedDevice

            PanelHero {
              width: parent.width
              foreground: root.fg
              fontFamily: root.fontFamily
              title: detailView.dev ? (detailView.dev.shortName || detailView.dev.name) : ""
              meta: detailView.dev ? (detailView.dev.meta || "") : ""
              iconComponent: Text {
                textFormat: Text.PlainText
                text: detailView.dev ? Model.deviceIcon(detailView.dev.kind) : "󰂯"
                color: detailView.dev && detailView.dev.battery && detailView.dev.battery.percent !== null && detailView.dev.battery.percent <= 20
                  ? Commons.Color.urgent
                  : root.fg
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
              }
              trailingControl: Item {
                visible: detailView.dev !== null && detailView.dev.battery && detailView.dev.battery.percent !== null
                implicitWidth: batHeroRow.implicitWidth
                implicitHeight: batHeroRow.implicitHeight
                Row {
                  id: batHeroRow
                  spacing: Style.space(4)
                  Text {
                    textFormat: Text.PlainText
                    text: detailView.dev && detailView.dev.battery ? Model.batteryIcon(detailView.dev.battery.percent, detailView.dev.battery.status) : ""
                    color: detailView.dev && detailView.dev.battery && detailView.dev.battery.percent <= 20 ? Commons.Color.urgent : root.fg
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.subtitle
                    anchors.verticalCenter: parent.verticalCenter
                  }
                  Text {
                    textFormat: Text.PlainText
                    text: detailView.dev && detailView.dev.battery && detailView.dev.battery.percent !== null ? (detailView.dev.battery.percent + "%") : ""
                    color: detailView.dev && detailView.dev.battery && detailView.dev.battery.percent <= 20 ? Commons.Color.urgent : root.fg
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.subtitle
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                  }
                }
              }
            }

            // Battery parts (e.g. Left / Right / Case for earbuds)
            Row {
              visible: detailView.dev !== null && detailView.dev.battery && detailView.dev.battery.parts && detailView.dev.battery.parts.length > 0
              width: parent.width
              spacing: Style.space(8)
              Repeater {
                model: detailView.dev && detailView.dev.battery && detailView.dev.battery.parts ? detailView.dev.battery.parts : []
                delegate: BorderSurface {
                  width: Math.max(Style.space(76), partText.implicitWidth + Style.space(16))
                  height: partText.implicitHeight + Style.space(8)
                  radius: Style.cornerRadius
                  color: Util.alpha(root.fg, 0.05)
                  borderSpec: Border.flat(Util.alpha(root.fg, 0.14), Style.normalBorderWidth)
                  Text {
                    id: partText
                    anchors.centerIn: parent
                    textFormat: Text.PlainText
                    text: modelData.label + ": " + modelData.percent + "%"
                    color: modelData.percent <= 20 ? Commons.Color.urgent : root.fg
                    font.family: root.fontFamily
                    font.pixelSize: Style.font.caption
                  }
                }
              }
            }

            PanelSeparator {
              width: parent.width
              foreground: root.fg
            }

            ErrorBanner {}

            // Dynamic sections: one clean card per section, hairline dividers between rows
            Repeater {
              model: root.sections
              delegate: Column {
                id: sectionBlock
                width: detailView.width
                spacing: Style.space(5)
                topPadding: index > 0 ? Style.space(4) : 0

                readonly property var sectionItems: modelData.items || []

                PanelSectionHeader {
                  width: parent.width
                  text: modelData.title
                  foreground: root.fg
                  fontFamily: root.fontFamily
                }

                BorderSurface {
                  id: sectionCard
                  width: parent.width
                  height: sectionRows.implicitHeight
                  radius: Style.cornerRadius
                  color: Util.alpha(root.fg, 0.03)
                  borderSpec: Border.flat(Util.alpha(root.fg, 0.11), Style.normalBorderWidth)

                  Column {
                    id: sectionRows
                    width: parent.width

                    Repeater {
                      model: sectionBlock.sectionItems
                      delegate: Item {
                        id: rowWrap
                        // Stub = { id, type }. The live control is looked up by id,
                        // so the row exists with real data from its first frame.
                        readonly property string ctrlId: modelData.id
                        readonly property var ctrl: Model.findControl(root.selectedDevice, rowWrap.ctrlId)
                        width: sectionRows.width
                        implicitHeight: rowLoader.implicitHeight + (rowDivider.visible ? 1 : 0)

                        Component { id: toggleComp; ToggleRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }
                        Component { id: segmentedComp; SegmentedRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }
                        Component { id: selectComp; SelectRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }
                        Component { id: sliderComp; SliderRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }
                        Component { id: actionComp; ActionRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }
                        Component { id: noticeComp; NoticeRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }
                        Component { id: infoComp; InfoRow { ctrlId: rowWrap.ctrlId; ctrl: rowWrap.ctrl } }

                        Loader {
                          id: rowLoader
                          width: rowWrap.width
                          sourceComponent: {
                            var t = modelData.type
                            if (t === "toggle") return toggleComp
                            if (t === "segmented") return segmentedComp
                            if (t === "select") return selectComp
                            if (t === "slider") return sliderComp
                            if (t === "action") return actionComp
                            if (t === "notice") return noticeComp
                            return infoComp
                          }
                        }

                        Rectangle {
                          id: rowDivider
                          visible: index < sectionBlock.sectionItems.length - 1
                          anchors.left: parent.left
                          anchors.right: parent.right
                          anchors.bottom: parent.bottom
                          anchors.leftMargin: Style.space(10)
                          anchors.rightMargin: Style.space(10)
                          height: 1
                          color: Util.alpha(root.fg, 0.08)
                        }
                      }
                    }
                  }
                }
              }
            }

            // Device info section
            Column {
              visible: detailView.dev !== null && detailView.dev.info && detailView.dev.info.length > 0
              width: parent.width
              spacing: Style.space(5)
              topPadding: Style.space(4)

              PanelSectionHeader {
                width: parent.width
                text: Commons.I18n.t("devices.info")
                foreground: root.fg
                fontFamily: root.fontFamily
              }

              BorderSurface {
                width: parent.width
                height: infoCol.implicitHeight + Style.space(16)
                radius: Style.cornerRadius
                color: Util.alpha(root.fg, 0.03)
                borderSpec: Border.flat(Util.alpha(root.fg, 0.11), Style.normalBorderWidth)

                Column {
                  id: infoCol
                  anchors.left: parent.left
                  anchors.right: parent.right
                  anchors.top: parent.top
                  anchors.leftMargin: Style.space(10)
                  anchors.rightMargin: Style.space(10)
                  anchors.topMargin: Style.space(8)
                  spacing: Style.space(6)

                  Repeater {
                    model: detailView.dev && detailView.dev.info ? detailView.dev.info : []
                    delegate: Row {
                      width: infoCol.width
                      Text {
                        width: Style.space(120)
                        textFormat: Text.PlainText
                        text: modelData.label
                        color: root.fg
                        opacity: 0.56
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.caption
                        elide: Text.ElideRight
                      }
                      Text {
                        width: infoCol.width - Style.space(120)
                        textFormat: Text.PlainText
                        text: modelData.value
                        color: root.fg
                        font.family: root.fontFamily
                        font.pixelSize: Style.font.caption
                        horizontalAlignment: Text.AlignRight
                        elide: Text.ElideMiddle
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }

      // Single in-panel floating hint bubble, always 6px from the ? badge
      BorderSurface {
        id: hintBubble
        z: 100
        visible: root.activeHintShown && root.activeHintText !== ""
        readonly property var borderSpecLocal: Border.localOrSurfaceSpec(
          "tooltip", "border", Commons.Color.tooltip.border, Commons.Color.tooltip.border, Style.normalBorderWidth
        )
        readonly property real padX: Style.spacing.controlPaddingX
        readonly property real padY: Style.spacing.controlPaddingY
        readonly property real maxBubbleW: Math.max(Style.space(120), Math.min(Style.space(260), keyCatcher.width - Style.space(12)))
        width: Math.min(hintTextProbe.implicitWidth + padX * 2 + Border.left(borderSpecLocal) + Border.right(borderSpecLocal), maxBubbleW)
        height: hintBubbleText.implicitHeight + padY * 2 + Border.top(borderSpecLocal) + Border.bottom(borderSpecLocal)
        radius: Style.cornerRadius
        color: Commons.Color.tooltip.background
        borderSpec: borderSpecLocal

        // Directly above the ? badge, flipping below near the top edge, and
        // clamped horizontally inside the panel.
        readonly property real desiredX: root.activeHintX - width / 2
        x: Math.max(Style.space(4), Math.min(desiredX, keyCatcher.width - width - Style.space(4)))
        readonly property real aboveY: root.activeHintY - Style.space(14) - height
        readonly property real belowY: root.activeHintY + Style.space(14)
        y: aboveY >= Style.space(4) ? aboveY : Math.min(belowY, keyCatcher.height - height - Style.space(4))

        Text {
          id: hintTextProbe
          visible: false
          textFormat: Text.PlainText
          text: root.activeHintText
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
        }

        Text {
          id: hintBubbleText
          anchors.fill: parent
          anchors.leftMargin: hintBubble.padX + Border.left(hintBubble.borderSpecLocal)
          anchors.rightMargin: hintBubble.padX + Border.right(hintBubble.borderSpecLocal)
          anchors.topMargin: hintBubble.padY + Border.top(hintBubble.borderSpecLocal)
          anchors.bottomMargin: hintBubble.padY + Border.bottom(hintBubble.borderSpecLocal)
          textFormat: Text.PlainText
          text: root.activeHintText
          color: Commons.Color.tooltip.text
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          wrapMode: Text.WordWrap
        }
      }
    }
  }

  // ---------------- ERROR BANNER ----------------
  component ErrorBanner: BorderSurface {
    visible: root.lastError !== ""
    width: parent ? parent.width : 0
    height: errText.implicitHeight + Style.space(12)
    radius: Style.cornerRadius
    color: Util.alpha(Commons.Color.urgent, 0.12)
    borderSpec: Border.flat(Util.alpha(Commons.Color.urgent, 0.5), Style.normalBorderWidth)

    Text {
      id: errText
      anchors.fill: parent
      anchors.margins: Style.space(6)
      text: root.lastError
      textFormat: Text.PlainText
      color: Commons.Color.urgent
      font.family: root.fontFamily
      font.pixelSize: Style.font.caption
      wrapMode: Text.WordWrap
      maximumLineCount: 3
      elide: Text.ElideRight
    }

    // Click to dismiss
    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: Store.clearError()
    }
  }

  // ---------------- REUSABLE DEVICE CARD ----------------
  component DeviceCard: BorderSurface {
    id: card
    property string deviceId: ""
    readonly property var device: Model.findDeviceById(root.devices, card.deviceId)
    readonly property string rowKey: "dev:" + card.deviceId
    readonly property bool hasCursor: root.cursorActive && root.cursorKey === card.rowKey
    property bool dimmed: false
    signal activated()

    function activate() { card.activated() }
    function adjust(dx) { if (dx > 0) card.activated() }
    Component.onCompleted: root.registerRow(card.rowKey, card)
    Component.onDestruction: root.unregisterRow(card.rowKey, card)

    height: cardRow.implicitHeight + Style.space(16)
    radius: Style.cornerRadius
    opacity: dimmed && !hasCursor ? 0.62 : 1.0
    color: hasCursor ? Util.alpha(root.fg, 0.09) : Util.alpha(root.fg, 0.04)
    borderSpec: Border.flat(
      hasCursor ? Util.alpha(root.fg, 0.30) : Util.alpha(root.fg, 0.12),
      Style.normalBorderWidth
    )

    Behavior on opacity { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic } }

    Row {
      id: cardRow
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(10)

      Text {
        textFormat: Text.PlainText
        text: card.device ? Model.deviceIcon(card.device.kind) : "󰂯"
        color: root.fg
        font.family: root.fontFamily
        font.pixelSize: Style.font.title
        width: Style.space(22)
        horizontalAlignment: Text.AlignHCenter
        anchors.verticalCenter: parent.verticalCenter
      }

      Column {
        width: cardRow.width - Style.space(22) - rightMeta.width - Style.space(20)
        spacing: Style.space(2)
        anchors.verticalCenter: parent.verticalCenter

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: card.device ? (card.device.shortName || card.device.name) : ""
          color: root.fg
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          font.bold: true
          elide: Text.ElideRight
        }

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: card.device ? (card.device.meta || "") : ""
          color: root.fg
          opacity: 0.62
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
        }
      }

      Row {
        id: rightMeta
        spacing: Style.space(6)
        anchors.verticalCenter: parent.verticalCenter

        readonly property var dev: card.device
        readonly property bool hasPct: dev !== null && dev.battery && dev.battery.percent !== null && dev.battery.percent !== undefined
        readonly property bool hasLevel: !hasPct && dev !== null && dev.battery && dev.battery.level && String(dev.battery.level).toLowerCase() !== "unknown"
        readonly property bool isLow: hasPct && dev.battery.percent <= 20

        Text {
          visible: rightMeta.hasPct || rightMeta.hasLevel
          textFormat: Text.PlainText
          text: rightMeta.hasPct ? (rightMeta.dev.battery.percent + "%") : (rightMeta.hasLevel ? rightMeta.dev.battery.level : "")
          color: rightMeta.isLow ? Commons.Color.urgent : root.fg
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          font.bold: rightMeta.isLow
          opacity: rightMeta.hasLevel ? 0.72 : 1.0
          anchors.verticalCenter: parent.verticalCenter
        }

        Text {
          textFormat: Text.PlainText
          text: root.rtl ? "\u2039" : "\u203a"
          color: root.fg
          opacity: 0.45
          font.family: root.fontFamily
          font.pixelSize: Style.font.subtitle
          anchors.verticalCenter: parent.verticalCenter
        }
      }
    }

    HoverHandler {
      enabled: card.enabled
      onHoveredChanged: if (hovered) root.setCursor(card.rowKey)
    }

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: card.activated()
    }
  }

  // ---------------- SUBTLE HOVER HINT ----------------
  component InfoHint: Item {
    id: hintRoot
    property string hintText: ""
    visible: hintText !== ""
    implicitWidth: Style.space(16)
    implicitHeight: Style.space(16)
    width: implicitWidth
    height: implicitHeight

    readonly property bool hot: hintMouse.containsMouse && hintRoot.enabled

    Rectangle {
      anchors.centerIn: parent
      width: Style.space(14)
      height: Style.space(14)
      radius: width / 2
      color: hintRoot.hot ? Util.alpha(root.fg, 0.16) : "transparent"
      border.width: 1
      border.color: hintRoot.hot ? Util.alpha(root.fg, 0.55) : Util.alpha(root.fg, 0.28)

      Text {
        anchors.centerIn: parent
        textFormat: Text.PlainText
        text: "?"
        color: root.fg
        opacity: hintRoot.hot ? 0.95 : 0.58
        font.family: root.fontFamily
        font.pixelSize: Math.max(9, Style.font.caption - 2)
        font.bold: true
      }
    }

    MouseArea {
      id: hintMouse
      anchors.fill: parent
      anchors.margins: -Style.space(3)
      hoverEnabled: true
      acceptedButtons: Qt.NoButton
      cursorShape: Qt.WhatsThisCursor
      onContainsMouseChanged: {
        if (containsMouse) root.showHint(hintRoot, hintRoot.hintText)
        else root.hideHint()
      }
    }

    // A badge destroyed under the pointer never sees containsMouse go false.
    Component.onDestruction: if (hintMouse.containsMouse) root.hideHint()
  }

  // ---------------- UNIFORM MINIMAL CONTROL TEMPLATES ----------------
  component ControlLabel: Row {
    id: clRoot
    property string labelText: ""
    property string hintText: ""
    property alias hintItem: clHint
    spacing: Style.space(5)
    readonly property real maxLabelW: Math.max(0, width - (clHint.visible ? clHint.width + spacing : 0))

    Text {
      width: clRoot.width > 0 ? Math.min(implicitWidth, clRoot.maxLabelW) : implicitWidth
      textFormat: Text.PlainText
      text: clRoot.labelText
      color: root.fg
      opacity: 0.88
      font.family: root.fontFamily
      font.pixelSize: Style.font.bodySmall
      anchors.verticalCenter: parent.verticalCenter
      elide: Text.ElideRight
    }

    InfoHint {
      id: clHint
      hintText: clRoot.hintText
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  // Shared base for every control row: the live control (by id), the keyboard
  // cursor chrome, hover-to-cursor, and registration so the panel can drive
  // adjust() / activate() from the keyboard.
  component RowBase: Item {
    id: rb
    property string ctrlId: ""
    property var ctrl: null
    property Item hintAnchor: null
    property bool cursorable: true
    readonly property string rowKey: "ctl:" + rb.ctrlId
    readonly property bool hasCursor: root.cursorActive && root.cursorKey === rb.rowKey
    readonly property string hintText: rb.ctrl && rb.ctrl.hint ? String(rb.ctrl.hint) : ""

    enabled: rb.ctrl !== null && rb.ctrl.enabled !== false
    opacity: enabled ? 1.0 : 0.45

    function activate() {}
    function adjust(dx) {}

    Component.onCompleted: root.registerRow(rb.rowKey, rb)
    Component.onDestruction: root.unregisterRow(rb.rowKey, rb)

    CursorSurface {
      anchors.fill: parent
      z: -1
      hasCursor: rb.hasCursor
      foreground: root.fg
      accent: root.accent
    }

    HoverHandler {
      enabled: rb.enabled && rb.cursorable
      onHoveredChanged: if (hovered) root.setCursor(rb.rowKey)
    }
  }

  component ToggleRow: RowBase {
    id: tRow
    hintAnchor: tLabel.hintItem
    implicitHeight: Math.max(Style.space(38), tInner.implicitHeight + Style.space(16))

    function activate() {
      if (tRow.ctrl) root.setControl(tRow.ctrlId, !Boolean(tRow.ctrl.value))
    }
    function adjust(dx) {
      if (tRow.ctrl) root.setControl(tRow.ctrlId, dx > 0)
    }

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: tRow.activate()
    }

    Row {
      id: tInner
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)

      ControlLabel {
        id: tLabel
        width: tInner.width - tSwitch.width - Style.space(8)
        labelText: tRow.ctrl ? tRow.ctrl.label : ""
        hintText: tRow.hintText
        anchors.verticalCenter: parent.verticalCenter
      }

      ToggleSwitch {
        id: tSwitch
        checked: tRow.ctrl ? Boolean(tRow.ctrl.value) : false
        foreground: root.fg
        accent: root.accent
        interactive: false
        anchors.verticalCenter: parent.verticalCenter
      }
    }
  }

  component SegmentedRow: RowBase {
    id: sRow
    readonly property var opts: sRow.ctrl && sRow.ctrl.options ? sRow.ctrl.options : []
    readonly property int selectedIndex: sRow.ctrl ? Model.optionIndex(sRow.opts, sRow.ctrl.value) : -1
    hintAnchor: sLabel.hintItem
    implicitHeight: sCol.implicitHeight + Style.space(18)

    function pick(i) {
      if (!sRow.ctrl || i < 0 || i >= sRow.opts.length || i === sRow.selectedIndex) return
      root.setControl(sRow.ctrlId, Model.optionValue(sRow.opts[i]))
    }
    function adjust(dx) {
      if (sRow.opts.length === 0) return
      sRow.pick(Math.max(0, Math.min(sRow.opts.length - 1, (sRow.selectedIndex < 0 ? 0 : sRow.selectedIndex) + dx)))
    }
    function activate() {
      if (sRow.opts.length === 0) return
      sRow.pick((sRow.selectedIndex + 1) % sRow.opts.length)
    }

    Column {
      id: sCol
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(7)

      ControlLabel {
        id: sLabel
        width: sCol.width
        labelText: sRow.ctrl ? sRow.ctrl.label : ""
        hintText: sRow.hintText
      }

      // Full-width equal-segment pill bar (flush left & right edges)
      BorderSurface {
        id: segTrack
        width: sCol.width
        height: Style.spacing.controlHeight - Style.space(2)
        radius: Style.cornerRadius
        color: Util.alpha(root.fg, 0.04)
        borderSpec: Border.flat(Util.alpha(root.fg, 0.14), Style.normalBorderWidth)

        Row {
          anchors.fill: parent
          anchors.margins: Style.space(2)
          spacing: Style.space(2)

          Repeater {
            model: sRow.opts
            delegate: Item {
              id: segBtn
              readonly property string optLbl: Model.optionLabel(modelData)
              readonly property bool isSelected: index === sRow.selectedIndex
              readonly property bool isHot: segMouse.containsMouse && segBtn.enabled
              readonly property int segCount: Math.max(1, sRow.opts.length)
              width: (segTrack.width - Style.space(4) - (segCount - 1) * Style.space(2)) / segCount
              height: segTrack.height - Style.space(4)

              Rectangle {
                anchors.fill: parent
                radius: Math.max(0, Style.cornerRadius - Style.space(2))
                color: segBtn.isSelected
                  ? Util.alpha(root.fg, 0.16)
                  : (segBtn.isHot ? Util.alpha(root.fg, 0.08) : "transparent")
                border.width: segBtn.isSelected ? 1 : 0
                border.color: Util.alpha(root.fg, 0.30)
              }

              Text {
                anchors.centerIn: parent
                textFormat: Text.PlainText
                text: segBtn.optLbl
                color: root.fg
                opacity: segBtn.isSelected ? 1.0 : (segBtn.isHot ? 0.90 : 0.62)
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                font.bold: segBtn.isSelected
                elide: Text.ElideRight
              }

              MouseArea {
                id: segMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: sRow.pick(index)
              }
            }
          }
        }
      }
    }
  }

  component SelectRow: RowBase {
    id: selRow
    readonly property var opts: selRow.ctrl && selRow.ctrl.options ? selRow.ctrl.options : []
    hintAnchor: selLabel.hintItem
    implicitHeight: Math.max(Style.space(42), Style.spacing.controlHeight + Style.space(12))

    function pick(i) {
      if (!selRow.ctrl || i < 0 || i >= selRow.opts.length) return
      var v = Model.optionValue(selRow.opts[i])
      if (String(v) === String(selRow.ctrl.value)) return
      root.setControl(selRow.ctrlId, v)
    }
    function adjust(dx) {
      if (selRow.opts.length === 0) return
      var cur = selRow.ctrl ? Model.optionIndex(selRow.opts, selRow.ctrl.value) : 0
      selRow.pick(Math.max(0, Math.min(selRow.opts.length - 1, (cur < 0 ? 0 : cur) + dx)))
    }
    function activate() { dd.toggle() }

    Row {
      id: selInner
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(10)

      ControlLabel {
        id: selLabel
        width: selInner.width - dd.width - Style.space(10)
        labelText: selRow.ctrl ? selRow.ctrl.label : ""
        hintText: selRow.hintText
        anchors.verticalCenter: parent.verticalCenter
      }

      Dropdown {
        id: dd
        showLabel: false
        width: Style.space(152)
        rowHeight: Style.spacing.controlHeight - Style.space(2)
        options: selRow.opts
        value: selRow.ctrl ? String(selRow.ctrl.value) : ""
        foreground: root.fg
        fontFamily: root.fontFamily
        hasCursor: selRow.hasCursor
        anchors.verticalCenter: parent.verticalCenter
        onPopupOpenChanged: root.setDropdownOpen(selRow.rowKey, popupOpen)
        // A dropdown destroyed while open must release the keyboard.
        Component.onDestruction: root.setDropdownOpen(selRow.rowKey, false)
        onChanged: function(val) {
          var i = Model.optionIndex(selRow.opts, val)
          if (i >= 0) selRow.pick(i)
        }
      }
    }
  }

  component SliderRow: RowBase {
    id: slRow
    readonly property real minV: slRow.ctrl && slRow.ctrl.min !== undefined && slRow.ctrl.min !== null ? Number(slRow.ctrl.min) : 0
    readonly property real maxV: slRow.ctrl && slRow.ctrl.max !== undefined && slRow.ctrl.max !== null ? Number(slRow.ctrl.max) : 100
    readonly property real stepV: slRow.ctrl && slRow.ctrl.step ? Number(slRow.ctrl.step) : 1
    hintAnchor: slLabel.hintItem
    implicitHeight: slCol.implicitHeight + Style.space(16)

    function adjust(dx) {
      if (!slRow.ctrl) return
      var next = Number(slRow.ctrl.value || 0) + dx * slRow.stepV
      root.setControl(slRow.ctrlId, Math.round(Math.max(slRow.minV, Math.min(slRow.maxV, next))))
    }

    Column {
      id: slCol
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(4)

      Row {
        width: slCol.width
        ControlLabel {
          id: slLabel
          width: parent.width - valText.implicitWidth - Style.space(8)
          labelText: slRow.ctrl ? slRow.ctrl.label : ""
          hintText: slRow.hintText
          anchors.verticalCenter: parent.verticalCenter
        }
        Text {
          id: valText
          textFormat: Text.PlainText
          text: slRow.ctrl ? (Math.round(sliderItem.liveValue) + (slRow.ctrl.unit || "")) : ""
          color: root.fg
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          font.bold: true
          anchors.verticalCenter: parent.verticalCenter
        }
      }

      PanelSlider {
        id: sliderItem
        width: slCol.width
        bar: root.bar
        minimum: slRow.minV
        maximum: slRow.maxV
        step: slRow.stepV
        integer: true
        value: slRow.ctrl ? Number(slRow.ctrl.value || 0) : 0
        onReleased: function(v) { root.setControl(slRow.ctrlId, Math.round(v)) }
      }
    }
  }

  component ActionRow: RowBase {
    id: aRow
    readonly property bool isDanger: aRow.ctrl !== null && aRow.ctrl.style === "danger"
    readonly property bool needsConfirm: aRow.isDanger || (aRow.ctrl !== null && aRow.ctrl.actionId === "bt_forget")
    readonly property bool armed: root.armedKey === aRow.rowKey
    readonly property string confirmText: (aRow.ctrl !== null && aRow.ctrl.actionId === "bt_forget")
      ? Commons.I18n.t("devices.confirmForget") : Commons.I18n.t("devices.confirmAction")
    implicitHeight: Math.max(Style.space(38), aLabel.implicitHeight + Style.space(18))

    function activate() {
      if (!aRow.ctrl) return
      if (aRow.needsConfirm && !aRow.armed) {
        root.arm(aRow.rowKey)
        return
      }
      root.disarm()
      root.runAction(aRow.ctrl.actionId)
    }

    Text {
      id: aLabel
      anchors.centerIn: parent
      textFormat: Text.PlainText
      text: aRow.armed ? aRow.confirmText : (aRow.ctrl ? aRow.ctrl.label : "")
      color: aRow.isDanger ? Commons.Color.urgent : root.fg
      font.family: root.fontFamily
      font.pixelSize: Style.font.bodySmall
      font.bold: aRow.isDanger
    }

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: aRow.activate()
    }

    // Cancel sits above the row click and only exists while armed.
    Text {
      visible: aRow.armed
      anchors.right: parent.right
      anchors.rightMargin: Style.space(12)
      anchors.verticalCenter: parent.verticalCenter
      textFormat: Text.PlainText
      text: Commons.I18n.t("devices.cancel")
      color: root.fg
      opacity: cancelMouse.containsMouse ? 0.95 : 0.6
      font.family: root.fontFamily
      font.pixelSize: Style.font.caption

      MouseArea {
        id: cancelMouse
        anchors.fill: parent
        anchors.margins: -Style.space(6)
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.disarm()
      }
    }
  }

  component InfoRow: RowBase {
    id: iRow
    cursorable: false
    implicitHeight: iInner.implicitHeight + Style.space(14)

    Row {
      id: iInner
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)

      Text {
        width: Style.space(110)
        textFormat: Text.PlainText
        text: iRow.ctrl ? iRow.ctrl.label : ""
        color: root.fg
        opacity: 0.56
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        elide: Text.ElideRight
      }
      Text {
        width: iInner.width - Style.space(110)
        textFormat: Text.PlainText
        text: iRow.ctrl ? String(iRow.ctrl.value) : ""
        color: root.fg
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        horizontalAlignment: Text.AlignRight
        elide: Text.ElideRight
      }
    }
  }

  component NoticeRow: RowBase {
    id: nRow
    readonly property bool isCmd: nRow.ctrl !== null && Model.isCommandNotice(nRow.ctrl)
    cursorable: nRow.isCmd
    implicitHeight: noticeCol.implicitHeight + Style.space(16)

    function activate() {
      if (nRow.isCmd) root.copyCommand(nRow.ctrlId, nRow.ctrl.description)
    }

    Column {
      id: noticeCol
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(3)

      Row {
        width: noticeCol.width
        Text {
          width: parent.width - copyBadge.implicitWidth
          textFormat: Text.PlainText
          text: nRow.ctrl ? nRow.ctrl.label : ""
          color: root.fg
          opacity: 0.85
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          font.bold: true
          elide: Text.ElideRight
        }
        Text {
          id: copyBadge
          visible: nRow.isCmd
          textFormat: Text.PlainText
          text: root.copiedNoticeId === nRow.ctrlId ? Commons.I18n.t("devices.copied") : Commons.I18n.t("devices.copy")
          color: root.accent
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
        }
      }

      Text {
        visible: nRow.ctrl !== null && nRow.ctrl.description && nRow.ctrl.description !== ""
        width: parent.width
        textFormat: Text.PlainText
        text: nRow.ctrl && nRow.ctrl.description ? nRow.ctrl.description : ""
        color: root.fg
        opacity: 0.58
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        wrapMode: Text.WordWrap
      }
    }

    MouseArea {
      anchors.fill: parent
      enabled: nRow.isCmd
      cursorShape: nRow.isCmd ? Qt.PointingHandCursor : Qt.ArrowCursor
      onClicked: nRow.activate()
    }
  }
}
