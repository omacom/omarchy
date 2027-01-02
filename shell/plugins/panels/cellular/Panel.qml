import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

Panel {
  id: root
  moduleName: "omarchy.cellular"
  ipcTarget: "omarchy.cellular"
  manageIpc: false

  // The shell's one ModemManager watcher. Every monitor's widget reads the
  // same state, and holding it is what starts the watcher.
  readonly property var cellular: bar?.shell?.firstPartyServiceFor("omarchy.cellular") ?? null
  property var heldService: null
  property bool countedOpen: false

  readonly property var view: cellular ? cellular.view : null
  readonly property var status: cellular ? cellular.status : null
  readonly property var bearer: status ? status.bearer : null
  readonly property var rf: cellular ? cellular.rf : null
  readonly property var cellLocation: cellular ? cellular.cellLocation : null
  readonly property var modeOptions: cellular ? cellular.modeOptions : []
  readonly property string currentModeId: cellular ? cellular.currentModeId : ""
  readonly property string pendingMode: cellular ? cellular.pendingMode : ""
  readonly property string effectiveModeId: pendingMode !== "" ? pendingMode : currentModeId
  readonly property bool available: !!cellular && cellular.available
  readonly property bool alarm: !!view && view.visual === "alarm"
  readonly property bool hasLink: !!view && (view.kind === "connected" || view.kind === "registered")
  readonly property bool canSwitchMode: !!status && status.present && modeOptions.length >= 2
    && !alarm && view && view.kind !== "disabled" && view.kind !== "no-modem"
  // The switch stays put while the link changes state, showing where it is
  // headed, so the hero does not reflow through connecting/disconnecting.
  readonly property bool dataBusy: !!cellular && (cellular.pendingAction !== "" || (!!view && view.transition !== ""))
  readonly property bool dataOn: {
    if (cellular && cellular.pendingAction !== "") return cellular.pendingAction === "connect"
    if (view && view.transition !== "") return view.transition === "connecting"
    return !!view && view.connected
  }
  readonly property bool canToggleData: hasLink

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.55)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family

  readonly property string ipv4Text: Model.formatAddress(bearer)
  readonly property string ipv6Text: Model.formatIpv6Address(bearer)
  readonly property string dnsText: bearer && bearer.dns && bearer.dns.length > 0 ? bearer.dns.join(", ") : ""
  readonly property string mtuText: bearer && bearer.mtu ? bearer.mtu : ""
  readonly property string linkSpeedText: Model.formatLinkCapacity(bearer, Commons.I18n.formatNumber)
  readonly property string rfNrText: rf && rf.nr ? Model.formatRfMetrics(rf.nr, Commons.I18n.formatNumber) : ""
  readonly property string rfLteText: rf && rf.lte ? Model.formatRfMetrics(rf.lte, Commons.I18n.formatNumber) : ""
  readonly property string rfUmtsText: !rfNrText && !rfLteText && rf && rf.umts ? Model.formatRfMetrics(rf.umts, Commons.I18n.formatNumber) : ""
  readonly property string cellLocationText: Model.formatCellLocation(cellLocation)
  readonly property string plmnText: Model.formatPlmn(status, cellLocation)

  readonly property string heroMeta: {
    if (!view) return ""
    if (view.roaming) return view.statusText + " · " + Commons.I18n.t("cellular.roaming")
    return view.statusText
  }
  readonly property string stateDetail: {
    if (!view) return ""
    if (view.kind === "sim-missing") return Commons.I18n.t("cellular.simMissingDetail")
    // The unlock commands are technical tokens and stay as written.
    if (view.kind === "pin-locked") return Commons.I18n.t("cellular.simLockedDetail").arg("mmcli -i any --pin=…")
    if (view.kind === "puk-locked") return Commons.I18n.t("cellular.simPukLockedDetail").arg("mmcli -i any --puk=… --pin=…")
    if (view.kind === "sim-locked") return Commons.I18n.t("cellular.simOtherLockedDetail").arg("mmcli -m any")
    if (view.kind === "failed") return Commons.I18n.t("cellular.modemFailedDetail")
    if (view.kind === "disabled") return Commons.I18n.t("cellular.modemOffDetail")
    if (view.kind === "no-modem") return Commons.I18n.t("cellular.noModemDetail")
    return ""
  }

  // Keyboard cursor walks the hero controls (refresh, mobile data switch)
  // and, when supported by the modem, the network mode pills below.
  property bool cursorActive: false
  property string focusSection: "header"
  property int headerIndex: 0
  property int modeIndex: 0
  readonly property int headerCount: canToggleData ? 2 : 1
  readonly property bool refreshHasCursor: cursorActive && focusSection === "header" && headerIndex === 0
  readonly property bool switchHasCursor: cursorActive && focusSection === "header" && headerIndex === 1 && canToggleData

  function syncHold() {
    if (heldService === cellular) return
    if (heldService) {
      if (countedOpen) heldService.panelClosed()
      heldService.release()
    }
    countedOpen = false
    heldService = cellular
    if (heldService) heldService.acquire()
    syncOpen()
  }

  function syncOpen() {
    var shouldCount = opened && !!heldService
    if (shouldCount === countedOpen) return
    countedOpen = shouldCount
    if (shouldCount) heldService.panelOpened()
    else if (heldService) heldService.panelClosed()
  }

  function refresh() {
    if (cellular) cellular.refresh()
  }

  function toggleData() {
    if (cellular && canToggleData) cellular.toggleData()
  }

  function setMode(modeId) {
    if (cellular && canSwitchMode) cellular.setMode(modeId)
  }

  function copyToClipboard(value) {
    if (!value) return
    Quickshell.execDetached(["bash", "-c", "printf %s " + Util.shellQuote(value) + " | wl-copy"])
  }

  function moveHeader(delta) {
    headerIndex = Math.max(0, Math.min(headerCount - 1, headerIndex + delta))
  }

  function moveMode(delta) {
    if (modeOptions.length === 0) {
      modeIndex = 0
      return
    }
    modeIndex = Math.max(0, Math.min(modeOptions.length - 1, modeIndex + delta))
  }

  function moveCursor(dx, dy) {
    if (!cursorActive) {
      cursorActive = true
      return
    }
    if (dy !== 0 && canSwitchMode) {
      if (dy > 0 && focusSection === "header") {
        focusSection = "mode"
        moveMode(0)
      } else if (dy < 0 && focusSection === "mode") {
        focusSection = "header"
        moveHeader(0)
      }
      return
    }
    if (dx !== 0) {
      if (focusSection === "mode" && canSwitchMode) moveMode(dx)
      else moveHeader(dx)
    }
  }

  function activateCursor() {
    if (focusSection === "mode" && canSwitchMode) {
      if (modeIndex >= 0 && modeIndex < modeOptions.length) setMode(modeOptions[modeIndex].id)
      return
    }
    if (headerIndex === 0) refresh()
    else toggleData()
  }

  function setHeaderCursor(index) {
    cursorActive = true
    focusSection = "header"
    headerIndex = index
  }

  function setModeCursor(index) {
    cursorActive = true
    focusSection = "mode"
    modeIndex = index
  }

  function formatBytes(bytes) {
    return bytes < 0 ? "--" : Model.formatBytes(bytes, Commons.I18n.formatNumber)
  }

  // IPC answers stay English; the panel translates at display.
  function statusJson() {
    if (!view || !status) return JSON.stringify({ state: "unavailable" })
    return JSON.stringify({
      state: view.kind,
      operator: status.operatorName,
      technology: view.tech,
      signal: status.signal,
      roaming: view.roaming,
      connected: view.connected,
      iface: cellular.iface,
      mode: currentModeId
    })
  }

  visible: available
  implicitWidth: available ? button.implicitWidth : 0
  implicitHeight: available ? button.implicitHeight : 0

  onCellularChanged: syncHold()
  onOpenedChanged: {
    syncOpen()
    if (opened) {
      cursorActive = false
      focusSection = "header"
      headerIndex = 0
      modeIndex = 0
      Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
    }
  }
  onAvailableChanged: if (!available && opened) close()
  onHeaderCountChanged: moveHeader(0)
  onCanSwitchModeChanged: if (!canSwitchMode && focusSection === "mode") focusSection = "header"
  onModeOptionsChanged: moveMode(0)
  Component.onCompleted: syncHold()
  Component.onDestruction: {
    if (!heldService) return
    if (countedOpen) heldService.panelClosed()
    heldService.release()
  }

  ShellIpc {
    target: root.ipcTarget
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
    function refresh(): string { root.refresh(); return "ok" }
    function dataOn(): string { if (root.cellular) root.cellular.setData(true); return "ok" }
    function dataOff(): string { if (root.cellular) root.cellular.setData(false); return "ok" }
    function status(): string { return root.statusJson() }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    active: root.alarm
    dimmed: !!root.view && root.view.visual === "dimmed"
    tooltipText: root.view ? root.view.tooltip : ""
    iconComponent: Component {
      Item {
        CellularIcon {
          x: (parent.width - width) / 2
          y: (parent.height - height) / 2
          iconSize: button.iconSize
          color: root.alarm ? root.urgent : root.barForeground
          level: root.view ? root.view.level : 0
          crossed: !!root.view && root.view.crossed
          badge: root.view ? root.view.badge : ""
        }
      }
    }
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.MiddleButton) root.refresh()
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
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      onMoveRequested: function(dx, dy) { root.moveCursor(dx, dy) }
      onActivateRequested: if (root.cursorActive) root.activateCursor()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t === "r" || t === "R") root.refresh()
        else if (t === "t" || t === "T") root.toggleData()
        else if (t === "c" || t === "C") root.copyToClipboard(root.bearer ? (root.bearer.ipv4 || root.bearer.ipv6) : "")
      }

      Column {
        id: column
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: Style.space(12)

        Item {
          id: header
          width: parent.width
          implicitHeight: hero.implicitHeight
          // Exposed for the hero's trailingControl, which reaches panel state
          // through `header` rather than through ids of this file.
          readonly property bool refreshCursor: root.refreshHasCursor
          readonly property bool switchCursor: root.switchHasCursor
          readonly property bool switchVisible: root.canToggleData
          readonly property bool switchChecked: root.dataOn
          readonly property bool switchBusy: root.dataBusy
          readonly property string switchHint: root.dataOn ? Commons.I18n.t("cellular.disconnectData") : Commons.I18n.t("cellular.connectData")
          function cursorTo(index) { root.setHeaderCursor(index) }
          function refresh() { root.refresh() }
          function toggleData() { root.toggleData() }

          PanelHero {
            id: hero
            width: parent.width
            title: root.view ? root.view.title : ""
            detail: root.view && root.hasLink ? root.view.tech : ""
            meta: root.heroMeta
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconOpacity: root.view && root.view.visual === "dimmed" ? 0.6 : 1.0
            iconComponent: Component {
              CellularIcon {
                iconSize: Style.font.display
                color: root.alarm ? root.urgent : root.foreground
                level: root.view ? root.view.level : 0
                crossed: !!root.view && root.view.crossed
                badge: root.view ? root.view.badge : ""
              }
            }

            trailingControl: Component {
              Row {
                spacing: Style.space(8)

                PanelActionButton {
                  anchors.verticalCenter: parent.verticalCenter
                  iconText: "󰑐"
                  tooltipText: Commons.I18n.t("cellular.refresh")
                  foreground: hero.foreground
                  fontFamily: hero.fontFamily
                  fontSize: Style.font.subtitle * 1.5
                  hasCursor: header.refreshCursor
                  onHovered: function(on) { if (on) header.cursorTo(0) }
                  onClicked: header.refresh()
                }

                ToggleSwitch {
                  id: dataSwitch
                  anchors.verticalCenter: parent.verticalCenter
                  visible: header.switchVisible
                  checked: header.switchChecked
                  busy: header.switchBusy
                  hasCursor: header.switchCursor
                  foreground: hero.foreground
                  onHovered: function(on) { if (on) header.cursorTo(1) }
                  onToggled: header.toggleData()

                  PanelToolTip {
                    visible: dataSwitch.containsMouse
                    text: header.switchHint
                    fontFamily: hero.fontFamily
                  }
                }
              }
            }
          }
        }

        Text {
          textFormat: Text.PlainText
          visible: text !== ""
          width: parent.width
          text: root.cellular ? Model.actionErrorText(root.cellular.actionError, Commons.I18n.t, root.cellular.actionErrorKind) : ""
          color: root.urgent
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          wrapMode: Text.WordWrap
        }

        Text {
          textFormat: Text.PlainText
          visible: text !== ""
          width: parent.width
          text: root.stateDetail
          color: root.alarm ? root.urgent : root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          wrapMode: Text.WordWrap
        }

        // Link at a glance: what the radio sees, then what data has moved.
        GridLayout {
          visible: !!root.status && root.status.present && root.view.kind !== "no-modem"
          width: parent.width
          columns: 4
          columnSpacing: Style.space(20)
          rowSpacing: Style.spacing.labelGap

          InfoLabel { text: Commons.I18n.t("cellular.signal") }
          DetailValue {
            text: root.status && root.status.signal >= 0
              ? Commons.I18n.t("cellular.percent").arg(Commons.I18n.formatNumber(root.status.signal)) : "--"
          }
          InfoLabel { text: Commons.I18n.t("cellular.technology") }
          DetailValue { text: root.view && root.view.tech !== "" ? root.view.tech : "--" }

          InfoLabel { text: Commons.I18n.t("cellular.registration") }
          DetailValue { text: root.status ? Model.registrationLabel(root.status.registration, Commons.I18n.t) : "--" }
          InfoLabel { text: Commons.I18n.t("cellular.roaming") }
          DetailValue {
            text: !root.status || root.status.registration === "" ? "--"
              : (root.view.roaming ? Commons.I18n.t("cellular.yes") : Commons.I18n.t("cellular.no"))
          }

          InfoLabel { text: Commons.I18n.t("cellular.totalReceived") }
          DetailValue { text: root.formatBytes(root.cellular ? root.cellular.rxBytes : -1) }
          InfoLabel { text: Commons.I18n.t("cellular.totalSent") }
          DetailValue { text: root.formatBytes(root.cellular ? root.cellular.txBytes : -1) }
        }

        // Network mode pills when the modem advertises multiple presets.
        Column {
          visible: root.canSwitchMode
          width: parent.width
          spacing: Style.space(6)

          InfoLabel { text: Commons.I18n.t("cellular.networkMode") }

          Row {
            id: modeRow
            width: parent.width
            spacing: Style.space(6)

            readonly property int count: Math.max(1, root.modeOptions.length)
            readonly property real cellWidth: (width - spacing * (count - 1)) / count

            Repeater {
              model: root.modeOptions

              delegate: Item {
                required property var modelData
                required property int index
                width: modeRow.cellWidth
                height: modePill.implicitHeight

                ModePill {
                  id: modePill
                  modeId: modelData.id
                  label: modelData.label
                  slot: index
                  width: parent.width
                }
              }
            }
          }
        }

        PanelSeparator {
          visible: details.visible
          foreground: root.foreground
        }

        // Longer values get a row each.
        GridLayout {
          id: details
          visible: !!root.status && root.status.present
          width: parent.width
          columns: 2
          columnSpacing: Style.space(20)
          rowSpacing: Style.spacing.labelGap

          InfoLabel {
            visible: root.rfNrText !== ""
            text: Commons.I18n.t("cellular.rfNr")
          }
          DetailValue {
            visible: root.rfNrText !== ""
            text: root.rfNrText
          }

          InfoLabel {
            visible: root.rfLteText !== ""
            text: Commons.I18n.t("cellular.rfLte")
          }
          DetailValue {
            visible: root.rfLteText !== ""
            text: root.rfLteText
          }

          InfoLabel {
            visible: root.rfUmtsText !== ""
            text: Commons.I18n.t("cellular.rfUmts")
          }
          DetailValue {
            visible: root.rfUmtsText !== ""
            text: root.rfUmtsText
          }

          InfoLabel { text: Commons.I18n.t("cellular.apn") }
          DetailValue { text: root.status && root.status.apn !== "" ? root.status.apn : "--" }

          InfoLabel { text: Commons.I18n.t("cellular.ipAddress") }
          DetailValue {
            text: root.ipv4Text || "--"
            copyable: !!root.bearer && root.bearer.ipv4 !== ""
            copyValue: root.bearer ? root.bearer.ipv4 : ""
            tooltipText: Commons.I18n.t("cellular.copyIp")
          }

          InfoLabel {
            visible: root.ipv6Text !== ""
            text: Commons.I18n.t("cellular.ipv6Address")
          }
          DetailValue {
            visible: root.ipv6Text !== ""
            text: root.ipv6Text
            copyable: !!root.bearer && root.bearer.ipv6 !== ""
            copyValue: root.bearer ? root.bearer.ipv6 : ""
            tooltipText: Commons.I18n.t("cellular.copyIpv6")
          }

          InfoLabel {
            visible: root.dnsText !== ""
            text: Commons.I18n.t("cellular.dns")
          }
          DetailValue {
            visible: root.dnsText !== ""
            text: root.dnsText
            copyable: root.dnsText !== ""
            copyValue: root.dnsText
            tooltipText: Commons.I18n.t("cellular.copyDns")
          }

          InfoLabel {
            visible: root.mtuText !== ""
            text: Commons.I18n.t("cellular.mtu")
          }
          DetailValue {
            visible: root.mtuText !== ""
            text: root.mtuText
          }

          InfoLabel {
            visible: root.linkSpeedText !== ""
            text: Commons.I18n.t("cellular.linkSpeed")
          }
          DetailValue {
            visible: root.linkSpeedText !== ""
            text: root.linkSpeedText
          }

          InfoLabel { text: Commons.I18n.t("cellular.bearer") }
          DetailValue {
            text: {
              if (!root.bearer) return "--"
              if (!root.bearer.connected) return Commons.I18n.t("cellular.bearerDown")
              var uptime = Model.formatUptime(root.bearer.startDate, root.cellular.nowSeconds, Commons.I18n.t, Commons.I18n.formatNumber, root.bearer.duration)
              return uptime !== "" ? Commons.I18n.t("cellular.bearerUp").arg(uptime) : Commons.I18n.t("cellular.connected")
            }
          }

          InfoLabel { text: Commons.I18n.t("cellular.interface") }
          DetailValue { text: root.cellular && root.cellular.iface !== "" ? root.cellular.iface : "--" }

          InfoLabel { text: Commons.I18n.t("cellular.networkCode") }
          DetailValue { text: root.plmnText !== "" ? root.plmnText : "--" }

          InfoLabel {
            visible: root.cellLocationText !== ""
            text: Commons.I18n.t("cellular.cell")
          }
          DetailValue {
            visible: root.cellLocationText !== ""
            text: root.cellLocationText
          }

          InfoLabel { text: Commons.I18n.t("cellular.modem") }
          DetailValue { text: root.status && root.status.model !== "" ? root.status.model : "--" }
        }
      }
    }
  }

  component ModePill: Button {
    id: pill
    required property string modeId
    required property string label
    required property int slot

    text: label
    fontSize: Style.font.bodySmall
    foreground: root.foreground
    fontFamily: root.fontFamily
    horizontalPadding: Style.spacing.controlPaddingX
    verticalPadding: Style.spacing.controlPaddingY + Style.space(2)
    bordered: true

    active: root.currentModeId === modeId
    selected: root.effectiveModeId === modeId
    hasCursor: root.cursorActive && root.focusSection === "mode" && root.modeIndex === slot

    onClicked: root.setMode(modeId)
    onHovered: function(isHovered) {
      if (isHovered) root.setModeCursor(pill.slot)
    }
  }

  component DetailValue: InfoValue {
    id: detailValue
    property bool copyable: false
    property string copyValue: text
    property string tooltipText: ""

    Layout.fillWidth: true
    horizontalAlignment: Text.AlignRight
    elide: Text.ElideRight

    MouseArea {
      id: valueMouse
      anchors.fill: parent
      enabled: detailValue.copyable && detailValue.copyValue !== ""
      hoverEnabled: enabled
      cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
      onClicked: root.copyToClipboard(detailValue.copyValue)
    }

    PanelToolTip {
      visible: valueMouse.enabled && valueMouse.containsMouse && detailValue.tooltipText !== ""
      text: detailValue.tooltipText
      fontFamily: root.fontFamily
    }
  }

  component InfoLabel: Text {
    textFormat: Text.PlainText
    color: root.foreground
    opacity: 0.6
    font.family: root.fontFamily
    font.pixelSize: Style.font.bodySmall
  }

  component InfoValue: Text {
    textFormat: Text.PlainText
    color: root.foreground
    font.family: root.fontFamily
    font.pixelSize: Style.font.bodySmall
  }
}
