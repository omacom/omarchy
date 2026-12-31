import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

Panel {
  id: root
  moduleName: "omarchy.vm"
  ipcTarget: "omarchy.vm"
  manageIpc: false

  readonly property var omamox: Service
  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property var vmRepeater: panel.loadedContent ? panel.loadedContent.vmRepeater : null

  // Up and down change lines, left and right step through the line's stops,
  // and only the stop the cursor is on is lit.
  property string focusSection: "scratch"
  property int vmIndex: 0
  property string vmName: ""
  property string keyStopName: "screen"
  property bool cursorActive: false

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.5)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property bool active: omamox.daemonRunning && omamox.runningCount > 0
  readonly property var vmActions: ({
    screen: { glyph: "󰍹", label: Commons.I18n.t("vm.screen") },
    terminal: { glyph: "󰞷", label: Commons.I18n.t("vm.terminal") },
    stop: { glyph: "󰓛", label: Commons.I18n.t("vm.stop") },
    start: { glyph: "󰐊", label: Commons.I18n.t("vm.start") },
    resume: { glyph: "󰐊", label: Commons.I18n.t("vm.resume") }
  })
  readonly property string poolText: omamox.pool.ready > 0
    ? Commons.I18n.tn("vm.warm", omamox.pool.ready).arg(Commons.I18n.formatNumber(omamox.pool.ready))
    : (omamox.pool.warming > 0 ? Commons.I18n.t("vm.warming") : "")

  function navSections() {
    var sections = ["header", "scratch"]
    if (omamox.vms.length > 0) sections.push("vms")
    return sections
  }

  function lineStops(section, index) {
    if (section === "header") return ["open", "new"]
    if (section === "scratch") return ["screen", "terminal"]
    if (section === "vms") {
      var vm = omamox.vms[index]
      if (vm && vm.state === "paused") return ["resume"]
      return vm && vm.running ? ["screen", "terminal", "stop"] : ["start"]
    }
    return ["row"]
  }

  readonly property string keyStop: {
    var stops = lineStops(focusSection, vmIndex)
    return stops.indexOf(keyStopName) >= 0 ? keyStopName : stops[0]
  }

  function hasStop(section, stop) {
    return cursorActive && focusSection === section && keyStop === stop
  }

  function hasVmStop(index, stop) {
    return vmIndex === index && hasStop("vms", stop)
  }

  function ensureCursor() {
    if (vmName !== "") {
      var found = -1
      for (var i = 0; i < omamox.vms.length; i++) {
        if (omamox.vms[i] && omamox.vms[i].name === vmName) {
          found = i
          break
        }
      }
      if (found >= 0) {
        vmIndex = found
      } else {
        vmIndex = Math.max(0, Math.min(vmIndex, omamox.vms.length - 1))
        vmName = omamox.vms[vmIndex] ? omamox.vms[vmIndex].name : ""
        if (focusSection === "vms") keyStopName = lineStops("vms", vmIndex)[0]
      }
    } else {
      vmIndex = Math.max(0, Math.min(vmIndex, omamox.vms.length - 1))
      vmName = omamox.vms[vmIndex] ? omamox.vms[vmIndex].name : ""
    }
    if (navSections().indexOf(focusSection) === -1) focusSection = "scratch"
  }

  function moveCursor(dx, dy) {
    ensureCursor()
    if (dx !== 0) {
      var stops = lineStops(focusSection, vmIndex)
      keyStopName = stops[Math.max(0, Math.min(stops.length - 1, stops.indexOf(keyStop) + dx))]
      return
    }
    var sections = navSections()
    var si = sections.indexOf(focusSection)
    if (focusSection === "vms" && vmIndex + dy >= 0 && vmIndex + dy < omamox.vms.length) {
      vmIndex += dy
      vmName = omamox.vms[vmIndex] ? omamox.vms[vmIndex].name : ""
    } else if (si + dy >= 0 && si + dy < sections.length) {
      focusSection = sections[si + dy]
      if (focusSection === "vms") {
        vmIndex = dy > 0 ? 0 : omamox.vms.length - 1
        vmName = omamox.vms[vmIndex] ? omamox.vms[vmIndex].name : ""
      }
    }
    keyStopName = lineStops(focusSection, vmIndex)[0]
    scrollCursorIntoView()
  }

  function setCursor(section, stop, index) {
    cursorActive = true
    focusSection = section
    if (section === "vms") {
      vmIndex = index
      vmName = omamox.vms[vmIndex] ? omamox.vms[vmIndex].name : ""
    }
    keyStopName = stop || lineStops(section, vmIndex)[0]
  }

  function scrollCursorIntoView() {
    if (!panelFlick) return
    var item = focusSection === "vms" && vmRepeater ? vmRepeater.itemAt(vmIndex) : null
    if (!item) {
      if (focusSection === "header") panelFlick.contentY = 0
      return
    }
    var margin = Style.space(6)
    var top = item.mapToItem(panelFlick.contentItem, 0, 0).y
    var bottom = top + item.height
    if (top < panelFlick.contentY + margin) panelFlick.contentY = Math.max(0, top - margin)
    else if (bottom > panelFlick.contentY + panelFlick.height - margin)
      panelFlick.contentY = Math.min(panelFlick.contentHeight, bottom + margin) - panelFlick.height
  }

  function triggerScratchScreen() {
    if (omamox.needsBaseImage) {
      if (omamox.openTemplates()) root.close()
      return
    }
    if (omamox.launchScratchGliff()) root.close()
  }

  function triggerScratchTerminal() {
    if (omamox.needsBaseImage) {
      if (omamox.openTemplates()) root.close()
      return
    }
    if (omamox.launchScratchTerminal()) root.close()
  }

  function triggerOpenScreen(vmName) {
    if (omamox.openScreen(vmName)) root.close()
  }

  function triggerOpenTerminal(vmName) {
    if (omamox.openTerminal(vmName)) root.close()
  }

  function triggerNewVm() {
    if (omamox.openApp(["--new"])) root.close()
  }

  function triggerOpenApp() {
    if (omamox.openApp([])) root.close()
  }

  function activateVm(vm, stop) {
    if (!vm || vm.busyState || omamox.pendingVmName === vm.name) return
    if (vm.state === "paused") omamox.resumeVM(vm.name)
    else if (!vm.running) omamox.startVM(vm.name)
    else if (stop === "terminal") triggerOpenTerminal(vm.name)
    else if (stop === "stop") omamox.stopVM(vm.name)
    else triggerOpenScreen(vm.name)
  }

  function activateCursor() {
    ensureCursor()
    if (focusSection === "header") {
      if (keyStop === "new") triggerNewVm()
      else triggerOpenApp()
    } else if (focusSection === "scratch") {
      if (keyStop === "terminal") triggerScratchTerminal()
      else triggerScratchScreen()
    } else {
      activateVm(omamox.vms[vmIndex], keyStop)
    }
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  onOpenedChanged: if (opened) {
    omamox.panel = root
    cursorActive = false
    focusSection = "scratch"
    keyStopName = "screen"
    if (panelFlick) panelFlick.contentY = 0
    Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
  }

  Connections {
    target: omamox
    function onVmsChanged() { root.ensureCursor() }
  }

  ShellIpc {
    target: root.ipcTarget
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
    function refresh(): string { omamox.refresh(true); return "ok" }
    function scratchScreen(): string { return omamox.launchScratchGliff() ? "ok" : "unavailable" }
    function scratchControl(): string { return omamox.launchScratchGliff() ? "ok" : "unavailable" }
    function scratchGliff(): string { return omamox.launchScratchGliff() ? "ok" : "unavailable" }
    function scratchTerminal(): string { return omamox.launchScratchTerminal() ? "ok" : "unavailable" }
    function openApp(): string { return omamox.openApp([]) ? "ok" : "unavailable" }
    function newVm(): string { return omamox.openApp(["--new"]) ? "ok" : "unavailable" }
    function status(): string { return omamox.statusText }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    iconComponent: Component {
      Item {
        OmamoxIcon {
          x: (parent.width - width) / 2
          y: (parent.height - height) / 2
          size: button.iconSize
          color: root.barForeground
          opacity: root.active ? 1.0 : 0.5
        }
      }
    }
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.RightButton) omamox.refresh(true)
      else if (buttonCode === Qt.MiddleButton) root.triggerOpenApp()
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
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight, Style.space(580))

    content: PanelKeyCatcher {
      property alias panelFlick: panelFlick
      property alias vmRepeater: vmRepeater
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      onMoveRequested: function(dx, dy) {
        if (root.cursorActive) root.moveCursor(dx, dy)
        else root.cursorActive = true
      }
      onActivateRequested: if (root.cursorActive) root.activateCursor()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        var key = t.toLowerCase()
        if (key === "r") omamox.refresh(true)
        else if (key === "s") root.triggerScratchScreen()
        else if (key === "t") root.triggerScratchTerminal()
        else if (key === "n") root.triggerNewVm()
        else if (key === "o") root.triggerOpenApp()
      }

      Flickable {
        id: panelFlick
        anchors.fill: parent
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        interactive: contentHeight > height
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        Column {
          id: column
          width: panelFlick.width
          spacing: Style.space(12)

          PanelHero {
            title: Commons.I18n.t("vm.title")
            meta: Model.headerMeta(
              omamox.installed,
              omamox.checkedInstall,
              omamox.daemonRunning,
              omamox.runningCount,
              omamox.vms.length,
              omamox.host,
              Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber
            )
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconOpacity: root.active ? 1.0 : 0.5
            iconComponent: Component {
              OmamoxIcon {
                size: Style.font.display
                color: root.foreground
              }
            }
            trailingControl: Component {
              Row {
                spacing: Style.space(8)

                HeroAction {
                  iconText: "󰏌"
                  tooltipText: Commons.I18n.t("vm.openApp")
                  stop: "open"
                  onClicked: root.triggerOpenApp()
                }

                HeroAction {
                  iconText: "󰐕"
                  tooltipText: Commons.I18n.t("vm.newVm")
                  stop: "new"
                  onClicked: root.triggerNewVm()
                }
              }
            }
          }

          PanelSeparator {
            foreground: root.foreground
          }

          Column {
            width: parent.width
            spacing: Style.space(4)

            Item {
              width: parent.width
              implicitHeight: scratchHeader.implicitHeight

              PanelSectionHeader {
                id: scratchHeader
                text: Commons.I18n.t("vm.scratchTiny")
                foreground: root.foreground
                fontFamily: root.fontFamily
                bottomPadding: Style.space(6)
              }

              // The warm pool is what makes a scratch launch instant.
              PanelSectionHeader {
                anchors.right: parent.right
                text: root.poolText
                foreground: root.foreground
                fontFamily: root.fontFamily
                font.bold: false
              }
            }

            RowLayout {
              width: parent.width
              spacing: Style.space(6)

              ScratchTile {
                glyph: "󰍹"
                title: Commons.I18n.t("vm.screen")
                subtitle: Model.scratchHint(omamox.installed, omamox.daemonRunning, omamox.hasBaseImage, Commons.I18n.t("vm.goneWhenClosed"), Commons.I18n.t)
                available: omamox.canLaunchScratch || omamox.needsBaseImage
                hasCursor: root.hasStop("scratch", "screen")
                onEntered: root.setCursor("scratch", "screen")
                onTriggered: root.triggerScratchScreen()
              }

              ScratchTile {
                glyph: "󰞷"
                title: Commons.I18n.t("vm.terminal")
                subtitle: Model.scratchHint(omamox.installed, omamox.daemonRunning, omamox.hasBaseImage, Commons.I18n.t("vm.goneOnExit"), Commons.I18n.t)
                available: omamox.canLaunchScratch || omamox.needsBaseImage
                hasCursor: root.hasStop("scratch", "terminal")
                onEntered: root.setCursor("scratch", "terminal")
                onTriggered: root.triggerScratchTerminal()
              }
            }
          }

          PanelSeparator {
            visible: omamox.daemonRunning
            foreground: root.foreground
          }

          Column {
            visible: omamox.daemonRunning
            width: parent.width
            spacing: Style.space(4)

            PanelSectionHeader {
              text: Commons.I18n.t("vm.instances")
              foreground: root.foreground
              fontFamily: root.fontFamily
              bottomPadding: Style.space(6)
            }

            Label {
              visible: omamox.vms.length === 0
              width: parent.width
              text: Commons.I18n.t("vm.noInstances")
              color: root.dim
              font.pixelSize: Style.font.bodySmall
            }

            Repeater {
              id: vmRepeater
              // Memory use makes the list anew with every poll. Keyed by name,
              // its rows stay, and so does the cursor.
              model: ScriptModel {
                objectProp: "name"
                values: omamox.vms
              }

              PanelRow {
                id: vmRow
                required property var modelData
                required property int index
                readonly property bool pending: modelData.busyState || omamox.pendingVmName === modelData.name
                readonly property bool lit: root.cursorActive && root.focusSection === "vms" && root.vmIndex === index

                dotColor: modelData.running ? root.foreground
                  : (pending || modelData.state === "paused" ? Commons.Color.warning
                  : (modelData.state === "error" ? root.urgent : Util.alpha(root.foreground, 0.3)))
                title: modelData.name
                titleColor: modelData.running ? root.foreground : root.dim
                subtitle: Model.vmSubtitle(modelData, Commons.I18n.t, Commons.I18n.formatNumber)
                available: !pending
                hasCursor: lit
                onEntered: root.setCursor("vms", "", index)
                onTriggered: root.activateVm(modelData, "")

                Repeater {
                  model: ScriptModel { values: root.lineStops("vms", vmRow.index) }

                  PanelActionButton {
                    required property string modelData
                    iconText: root.vmActions[modelData].glyph
                    tooltipText: root.vmActions[modelData].label
                    foreground: root.foreground
                    hoverColor: modelData === "stop" ? root.urgent : root.foreground
                    fontFamily: root.fontFamily
                    enabled: vmRow.available && (!omamox.actionBusy || modelData === "screen" || modelData === "terminal")
                    hasCursor: root.hasVmStop(vmRow.index, modelData)
                    onHovered: function(on) { if (on) root.setCursor("vms", modelData, vmRow.index) }
                    onClicked: root.activateVm(vmRow.modelData, modelData)
                  }
                }
              }
            }
          }

          Label {
            visible: text !== ""
            width: parent.width
            text: omamox.actionStatus || omamox.actionError || omamox.lastError
            color: omamox.actionStatus === "" ? root.urgent : root.dim
            font.pixelSize: Style.font.bodySmall
            wrapMode: Text.WordWrap
          }
        }
      }
    }
  }

  component Label: Text {
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.body
    elide: Text.ElideRight
  }

  component HeroAction: PanelActionButton {
    property string stop: ""
    foreground: root.foreground
    fontFamily: root.fontFamily
    fontSize: Style.font.subtitle * 1.5
    enabled: omamox.canOpenApp
    hasCursor: root.hasStop("header", stop)
    onHovered: function(on) { if (on) root.setCursor("header", stop) }
  }

  // Side-by-side borderless tile for the two disposable Scratch Tiny actions.
  component ScratchTile: CursorSurface {
    id: tile
    property string glyph: ""
    property string title: ""
    property string subtitle: ""
    property bool available: true
    signal entered()
    signal triggered()

    Layout.fillWidth: true
    Layout.preferredWidth: 1
    implicitHeight: tileContent.implicitHeight + Style.space(20)
    foreground: root.foreground
    opacity: available ? 1.0 : 0.5

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: tile.available ? Qt.PointingHandCursor : Qt.ArrowCursor
      onEntered: tile.entered()
      onClicked: if (tile.available) tile.triggered()
    }

    Column {
      id: tileContent
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(4)

      Label {
        anchors.horizontalCenter: parent.horizontalCenter
        text: tile.glyph
        font.pixelSize: Math.round(Style.font.display * 1.2)
      }

      Label {
        width: parent.width
        horizontalAlignment: Text.AlignHCenter
        text: tile.title
      }

      Label {
        width: parent.width
        horizontalAlignment: Text.AlignHCenter
        text: tile.subtitle
        wrapMode: Text.Wrap
        elide: Text.ElideNone
        color: root.dim
        font.pixelSize: Style.font.caption
      }
    }
  }

  // A borderless two-line row: a leading glyph (or a status dot when there is
  // none), a title over dim metadata, and trailing actions that appear only
  // while the cursor is on the row.
  component PanelRow: CursorSurface {
    id: row
    property string glyph: ""
    property color dotColor: root.foreground
    property string title: ""
    property color titleColor: root.foreground
    property string subtitle: ""
    property bool available: true
    default property alias actions: actionRow.data
    signal entered()
    signal triggered()

    width: parent ? parent.width : implicitWidth
    implicitHeight: rowContent.implicitHeight + Style.spacing.rowPaddingX
    foreground: root.foreground
    opacity: available ? 1.0 : 0.5

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: row.available ? Qt.PointingHandCursor : Qt.ArrowCursor
      onEntered: row.entered()
      onClicked: if (row.available) row.triggered()
    }

    RowLayout {
      id: rowContent
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(10)

      Item {
        implicitWidth: Style.font.heading
        implicitHeight: Style.font.heading

        Label {
          anchors.centerIn: parent
          visible: row.glyph !== ""
          text: row.glyph
          font.pixelSize: Style.font.heading
        }

        Rectangle {
          anchors.centerIn: parent
          visible: row.glyph === ""
          width: Style.space(7)
          height: width
          radius: width / 2
          color: row.dotColor
        }
      }

      Column {
        Layout.fillWidth: true
        spacing: Style.space(1)

        Label {
          width: parent.width
          text: row.title
          color: row.titleColor
        }

        Label {
          width: parent.width
          text: row.subtitle
          color: root.dim
          font.pixelSize: Style.font.caption
        }
      }

      Row {
        id: actionRow
        visible: row.hasCursor
        spacing: Style.space(2)
      }
    }
  }
}
