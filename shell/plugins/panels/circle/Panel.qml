import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

Panel {
  id: root
  moduleName: "omarchy.circle"
  ipcTarget: "omarchy.circle"
  manageIpc: false

  // Optional deterministic visual preview state for `omarchy agent look plugin`:
  // "" (live) | "empty" | "everyday" | "hover" | "picker"
  property string previewState: ""

  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property Item hostField: panel.loadedContent ? panel.loadedContent.hostField : null
  readonly property alias panelContent: panel.content

  // Keyboard navigation state
  // focusSection: "services" | "peers" | "addTrigger" | "candidates" | "hostInput"
  property string focusSection: "peers"
  property int serviceIndex: 0
  property int peerIndex: 0
  property int candidateIndex: 0
  property bool cursorActive: false
  property string armedRemoveSlug: ""
  property string hostDraft: ""

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.alpha(foreground, 0.58)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property color hoverFill: bar ? Style.hoverFillFor(bar.foreground, Commons.Color.accent) : Style.hoverFillFor(foreground, Commons.Color.accent)
  readonly property color selectedFill: bar ? Style.selectedFillFor(bar.foreground, Commons.Color.accent) : Style.selectedFillFor(foreground, Commons.Color.accent)
  readonly property bool barActive: circle.anyServiceActive || circle.peers.length > 0
  readonly property color barIconColor: barActive ? barForeground : Qt.darker(barForeground, 1.55)
  readonly property color heroIconColor: barActive ? foreground : dim
  readonly property bool isAddOpen: circle.addPhase !== "idle"
  readonly property bool isAdding: circle.addPhase === "adding"
  readonly property string toggleHint: Commons.I18n.t("circle.refreshTooltip")

  onPreviewStateChanged: applyPreviewState()

  function applyPreviewState() {
    if (previewState === "") return
    circle._inPreviewMode = true
    circle.loaded = true
    circle.selfName = "dhh-dell-xps13"
    circle.actionStatus = ""
    circle.lastError = ""
    circle.addError = ""
    circle.justAddedSlug = ""
    circle.plugins = [
      {
        id: "sync",
        name: "~/Circle",
        icon: "󰉋",
        scope: "sync",
        available: true,
        order: 5,
        command: [],
        service: {
          label: "~/Circle", // i18n: ignore
          icon: "󰉋",
          statusCommand: ["omarchy-circle-sync", "status", "--json"],
          enableCommand: ["omarchy-circle-sync", "on"],
          disableCommand: ["omarchy-circle-sync", "off"],
          openCommand: ["omarchy-circle-sync", "open"],
          enableTooltip: "Turn on ~/Circle file sharing", // i18n: ignore
          disableTooltip: "Turn off ~/Circle file sharing" // i18n: ignore
        },
        peerToggle: {
          scope: "sync",
          activeIcon: "󰓦",
          inactiveIcon: "󰓨",
          enableTooltip: "Include in ~/Circle sync", // i18n: ignore
          disableTooltip: "Exclude from ~/Circle sync", // i18n: ignore
          shortcut: "s"
        }
      },
      {
        id: "drop",
        name: "Send files",
        icon: "󰒊",
        scope: "drop",
        onlineOnly: true,
        available: true,
        order: 10,
        shortcut: "f",
        command: ["omarchy-circle-drop", "%peer%"],
        service: null,
        peerToggle: null
      }
    ]
    armedRemoveSlug = ""

    if (previewState === "empty") {
      circle.serviceStates = {
        sync: { enabled: false, active: false, busy: false, error: false, summary: "off", peers: [] }
      }
      circle.peers = []
      circle.candidates = []
      circle.addPhase = "idle"
    } else if (previewState === "everyday" || previewState === "hover") {
      circle.serviceStates = {
        sync: { enabled: true, active: true, busy: false, error: false, summary: "up to date", peers: [] }
      }
      circle.peers = [
        { name: "nyc-a2", via: "tailscale", reach: "anywhere", address: "100.121.105.104", cores: 32, online: true, attention: false, outbound: ["build", "drop", "sync"], pluginStatus: "synced", state: "online" },
        { name: "cph-spark1", via: "tailscale", reach: "anywhere", address: "100.90.162.80", cores: 20, online: true, attention: false, outbound: ["drop", "sync"], pluginStatus: "synced", state: "online" },
        { name: "studio-desk", via: "lan", reach: "local", address: "studio-desk.local", cores: 24, online: false, attention: false, outbound: ["drop", "sync"], pluginStatus: "", state: "offline" }
      ]
      circle.candidates = []
      circle.addPhase = "idle"
      if (previewState === "hover") {
        focusSection = "peers"
        peerIndex = 0
        cursorActive = true
      }
    } else if (previewState === "picker") {
      circle.serviceStates = {
        sync: { enabled: true, active: true, busy: false, error: false, summary: "up to date", peers: [] }
      }
      circle.peers = [
        { name: "nyc-a2", via: "tailscale", reach: "anywhere", address: "100.121.105.104", cores: 32, online: true, attention: false, outbound: ["build", "drop", "sync"], pluginStatus: "synced", state: "online" }
      ]
      circle.candidates = [
        { name: "cph-spark1", hostName: "cph-spark1", target: "cph-spark1", ip: "100.90.162.80", subtitle: "100.90.162.80", via: "tailscale", reach: "anywhere" },
        { name: "cph-fd-64", hostName: "cph-fd-64", target: "cph-fd-64", ip: "100.100.89.98", subtitle: "100.100.89.98", via: "tailscale", reach: "anywhere" },
        { name: "studio-desk", hostName: "studio-desk.local", target: "studio-desk.local", ip: "192.168.1.40", subtitle: "studio-desk.local · LAN only", via: "lan", reach: "local" }
      ]
      circle.addPhase = "picker"
    }
    Qt.callLater(function() { root.open() })
  }

  function disarmRemove() {
    armedRemoveSlug = ""
    removeArmTimer.stop()
  }

  function armOrRemove(peer) {
    if (!peer) return
    if (armedRemoveSlug === peer.name) {
      disarmRemove()
      circle.removePeer(peer)
    } else {
      armedRemoveSlug = peer.name
      removeArmTimer.restart()
    }
  }

  function selectedServicePlugin() {
    var list = circle.servicePluginList
    if (list.length === 0) return null
    return list[Math.max(0, Math.min(serviceIndex, list.length - 1))]
  }

  function selectedPeer() {
    if (circle.peers.length === 0) return null
    return circle.peers[Math.max(0, Math.min(peerIndex, circle.peers.length - 1))]
  }

  function selectedCandidate() {
    if (circle.candidates.length === 0) return null
    return circle.candidates[Math.max(0, Math.min(candidateIndex, circle.candidates.length - 1))]
  }

  function openAddFlow() {
    disarmRemove()
    hostDraft = ""
    candidateIndex = 0
    circle.openAddPicker()
    if (circle.candidates.length > 0) {
      focusSection = "candidates"
      cursorActive = true
    } else {
      focusSection = "hostInput"
      Qt.callLater(function() { if (root.hostField) root.hostField.forceActiveFocus() })
    }
  }

  function handleEscape() {
    if (armedRemoveSlug !== "") {
      disarmRemove()
      return
    }
    if (circle.addPhase === "adding") {
      circle.cancelAdd()
      return
    }
    if (circle.addPhase === "picker") {
      circle.closeAddPicker()
      focusSection = circle.peers.length > 0 ? "peers" : "addTrigger"
      if (panel.loadedContent) panel.loadedContent.forceActiveFocus()
      return
    }
    root.close()
  }

  function sectionsList() {
    var list = []
    if (circle.servicePluginList.length > 0) list.push("services")
    if (circle.peers.length > 0) list.push("peers")
    if (circle.addPhase === "idle") {
      list.push("addTrigger")
    } else if (circle.addPhase === "picker") {
      if (circle.candidates.length > 0) list.push("candidates")
      list.push("hostInput")
    }
    return list
  }

  function moveCursor(dx, dy) {
    cursorActive = true
    disarmRemove()
    if (dy === 0) return

    if (focusSection === "services") {
      var nextSvc = serviceIndex + dy
      if (nextSvc >= 0 && nextSvc < circle.servicePluginList.length) {
        serviceIndex = nextSvc
        return
      }
    } else if (focusSection === "peers") {
      var nextPeer = peerIndex + dy
      if (nextPeer >= 0 && nextPeer < circle.peers.length) {
        peerIndex = nextPeer
        return
      }
    } else if (focusSection === "candidates") {
      var nextCand = candidateIndex + dy
      if (nextCand >= 0 && nextCand < circle.candidates.length) {
        candidateIndex = nextCand
        return
      }
    }

    var order = sectionsList()
    if (order.length === 0) return
    var idx = order.indexOf(focusSection)
    if (idx < 0) idx = 0
    var nextIdx = Math.max(0, Math.min(order.length - 1, idx + dy))
    focusSection = order[nextIdx]
    if (focusSection === "services") serviceIndex = dy > 0 ? 0 : Math.max(0, circle.servicePluginList.length - 1)
    if (focusSection === "peers") peerIndex = dy > 0 ? 0 : Math.max(0, circle.peers.length - 1)
    if (focusSection === "candidates") candidateIndex = dy > 0 ? 0 : Math.max(0, circle.candidates.length - 1)
    if (focusSection === "hostInput") {
      Qt.callLater(function() { if (root.hostField) root.hostField.forceActiveFocus() })
    }
  }

  function activateCursor() {
    if (focusSection === "services") {
      var svc = selectedServicePlugin()
      if (!svc) return
      if (svc.service && svc.service.enableCommand && svc.service.enableCommand.length > 0) {
        circle.togglePluginService(svc)
      } else if (svc.service && svc.service.openCommand && svc.service.openCommand.length > 0) {
        circle.openPluginService(svc)
      }
    } else if (focusSection === "peers") {
      var peer = selectedPeer()
      if (peer && armedRemoveSlug === peer.name) armOrRemove(peer)
    } else if (focusSection === "addTrigger") {
      openAddFlow()
    } else if (focusSection === "candidates") {
      var cand = selectedCandidate()
      if (cand) circle.beginAddHost(cand.target, cand.via || "tailscale")
    } else if (focusSection === "hostInput") {
      if (hostDraft.trim() !== "") circle.beginAddHost(hostDraft.trim(), "ssh")
    }
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  onOpenedChanged: {
    if (opened) {
      if (previewState === "") {
        cursorActive = false
        circle.refresh(circle.addPhase !== "idle")
      }
      disarmRemove()
      if (panelFlick) panelFlick.contentY = 0
      Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
    } else {
      disarmRemove()
      if (previewState === "" && circle.addPhase !== "idle") {
        circle.closeAddPicker()
      }
    }
  }

  Component.onCompleted: {
    if (previewState !== "") applyPreviewState()
  }

  Timer {
    id: removeArmTimer
    interval: 3000
    repeat: false
    onTriggered: root.armedRemoveSlug = ""
  }

  Service {
    id: circle
    onAddPhaseChanged: {
      if (addPhase === "idle" && justAddedSlug !== "") {
        for (var i = 0; i < peers.length; i++) {
          if (peers[i].name === justAddedSlug) {
            root.peerIndex = i
            root.focusSection = "peers"
            root.cursorActive = true
            break
          }
        }
        if (panel.loadedContent) panel.loadedContent.forceActiveFocus()
      }
    }
  }

  ShellIpc {
    target: root.ipcTarget
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
    function refresh(): string { circle.refresh(root.isAddOpen); return "ok" }
    function status(): string { return circle.statusText }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    iconComponent: Component {
      Item {
        CircleIcon {
          x: (parent.width - width) / 2
          y: (parent.height - height) / 2
          iconSize: button.iconSize
          color: root.barIconColor
          errorColor: root.urgent
          active: root.barActive
          syncing: circle.anyServiceBusy
          error: circle.anyServiceError
        }
      }
    }
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.MiddleButton) circle.refresh(root.isAddOpen)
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
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight, Style.space(560))

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias panelFlick: panelFlick
      property alias hostField: hostField
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      blocked: hostField.activeFocus

      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) {
          root.cursorActive = true
          return
        }
        root.moveCursor(dx, dy)
      }
      onActivateRequested: root.activateCursor()
      onCloseRequested: root.handleEscape()
      onTabRequested: function(direction) {
        root.switchPanel(direction)
      }
      onTextKey: function(t) {
        if ((t === "a" || t === "A") && circle.addPhase === "idle") {
          root.openAddFlow()
        } else if (root.focusSection === "services" && (t === "o" || t === "O")) {
          var svc = root.selectedServicePlugin()
          if (svc && circle.serviceState(svc.id).enabled) circle.openPluginService(svc)
        } else if (root.focusSection === "peers" && root.selectedPeer()) {
          var peer = root.selectedPeer()
          if (t === "c") {
            circle.copyPeer(peer, false)
            return
          }
          if (t === "C") {
            circle.copyPeer(peer, true)
            return
          }
          if (t === "d" || t === "D") {
            root.armOrRemove(peer)
            return
          }
          var lower = t.toLowerCase()
          var toggles = circle.peerTogglesForPeer(peer)
          for (var j = 0; j < toggles.length; j++) {
            if (toggles[j].peerToggle.shortcut && toggles[j].peerToggle.shortcut === lower) {
              circle.togglePluginPeerScope(toggles[j], peer)
              return
            }
          }
          var actions = circle.actionsForPeer(peer)
          for (var i = 0; i < actions.length; i++) {
            if (actions[i].shortcut && actions[i].shortcut === lower) {
              if (circle.runPluginAction(actions[i], peer)) root.close()
              return
            }
          }
        }
      }

      Flickable {
        id: panelFlick
        anchors.fill: parent
        contentWidth: width
        contentHeight: column.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        Column {
          id: column
          width: panelFlick.width
          spacing: Style.space(12)

          // 1. Hero — pure Circle Core: ring icon, this machine's name, and machine count.
          PanelHero {
            id: hero
            width: parent.width
            title: circle.selfName || Commons.I18n.t("circle.title")
            meta: Model.heroMetaText(circle.peers.length, circle.onlinePeerCount, Commons.I18n.t)
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconOpacity: root.barActive ? 1.0 : 0.6

            iconComponent: Component {
              CircleIcon {
                iconSize: Style.font.display
                color: root.heroIconColor
                errorColor: root.urgent
                active: root.barActive
                syncing: circle.anyServiceBusy
                error: circle.anyServiceError
              }
            }
          }

          // 2. Plugin service rows (e.g. ~/Circle sync, future Build / Reach / Models)
          Column {
            visible: circle.servicePluginList.length > 0
            width: parent.width
            spacing: Style.space(4)

            Repeater {
              model: circle.servicePluginList

              PluginServiceRow {
                required property var modelData
                required property int index
                width: parent.width
                plugin: modelData
                rowIndex: index
              }
            }
          }

          // Transient status or error banner
          Text {
            textFormat: Text.PlainText
            visible: circle.actionStatus !== "" || circle.lastError !== ""
            width: parent.width
            text: circle.actionStatus !== "" ? circle.actionStatus : circle.lastError
            color: circle.lastError !== "" && circle.actionStatus === "" ? root.urgent : root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            wrapMode: Text.WordWrap
          }

          PanelSeparator {
            foreground: root.foreground
          }

          // 3. Machines section
          Column {
            width: parent.width
            spacing: Style.space(8)

            RowLayout {
              width: parent.width

              PanelSectionHeader {
                text: Commons.I18n.t("circle.machines")
                foreground: root.foreground
                fontFamily: root.fontFamily
                Layout.fillWidth: true
              }

              Text {
                textFormat: Text.PlainText
                visible: circle.peers.length > 0
                text: Commons.I18n.formatNumber(circle.peers.length)
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                font.bold: true
              }
            }

            // Empty state when no machines are in Circle yet
            Column {
              visible: circle.peers.length === 0 && circle.addPhase === "idle"
              width: parent.width
              spacing: Style.space(12)

              Column {
                width: parent.width
                topPadding: Style.space(10)
                bottomPadding: Style.space(4)
                spacing: Style.space(4)

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  horizontalAlignment: Text.AlignHCenter
                  text: Commons.I18n.t("circle.emptyTitle")
                  color: root.foreground
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                }

                Text {
                  textFormat: Text.PlainText
                  width: parent.width
                  horizontalAlignment: Text.AlignHCenter
                  text: Commons.I18n.t("circle.emptySubtitle")
                  color: root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.caption
                }
              }

              Button {
                width: parent.width
                text: Commons.I18n.t("circle.addMachine")
                iconText: "+"
                bordered: true
                hasCursor: root.cursorActive && root.focusSection === "addTrigger"
                foreground: root.foreground
                fontFamily: root.fontFamily
                onHovered: function(on) {
                  if (on) {
                    root.cursorActive = true
                    root.focusSection = "addTrigger"
                  }
                }
                onClicked: root.openAddFlow()
              }
            }

            // Circle machine list (scrolls cleanly when > 4 machines)
            ListView {
              id: peerList
              visible: circle.peers.length > 0
              width: parent.width
              height: Math.min(contentHeight, Style.space(220))
              clip: true
              spacing: Style.space(4)
              model: circle.peers
              readonly property int cursorRow: root.cursorActive && root.focusSection === "peers" ? root.peerIndex : -1
              boundsBehavior: Flickable.StopAtBounds
              flickableDirection: Flickable.VerticalFlick
              interactive: contentHeight > height
              ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }
              onCursorRowChanged: scrollToCursor()
              onModelChanged: Qt.callLater(scrollToCursor)

              function scrollToCursor() {
                if (cursorRow >= 0 && cursorRow < count) {
                  positionViewAtIndex(cursorRow, ListView.Contain)
                }
              }

              delegate: CirclePeerRow {
                required property var modelData
                required property int index
                width: peerList.width
                peer: modelData
                rowIndex: index
              }
            }

            // Compact "+ Add machine" trigger row at the bottom of the machine list
            CursorSurface {
              id: addTriggerRow
              visible: circle.peers.length > 0 && circle.addPhase === "idle"
              width: parent.width
              implicitHeight: Style.space(38)
              foreground: root.foreground
              fill: root.hoverFill
              hasCursor: root.cursorActive && root.focusSection === "addTrigger"

              RowLayout {
                anchors.fill: parent
                anchors.leftMargin: Style.space(10)
                anchors.rightMargin: Style.space(10)
                spacing: Style.space(10)

                Text {
                  textFormat: Text.PlainText
                  text: "+"
                  color: addTriggerRow.hasCursor ? root.foreground : root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                  font.bold: true
                  horizontalAlignment: Text.AlignHCenter
                  Layout.preferredWidth: Style.space(10)
                }

                Text {
                  textFormat: Text.PlainText
                  text: Commons.I18n.t("circle.addMachine")
                  color: addTriggerRow.hasCursor ? root.foreground : root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                  Layout.fillWidth: true
                }
              }

              MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: {
                  if (root.previewState !== "") return
                  root.cursorActive = true
                  root.focusSection = "addTrigger"
                }
                onClicked: root.openAddFlow()
              }
            }
          }

          // 4. Inline Add Machine picker (one-click Tailscale + Avahi .local + SSH host input)
          PanelSeparator {
            visible: root.isAddOpen
            foreground: root.foreground
          }

          Column {
            visible: root.isAddOpen
            width: parent.width
            spacing: Style.space(8)

            RowLayout {
              width: parent.width

              PanelSectionHeader {
                text: Commons.I18n.t("circle.addMachineHeader")
                foreground: root.foreground
                fontFamily: root.fontFamily
                Layout.fillWidth: true
              }

              Text {
                textFormat: Text.PlainText
                text: "esc" // i18n: ignore
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption

                MouseArea {
                  anchors.fill: parent
                  cursorShape: Qt.PointingHandCursor
                  onClicked: root.handleEscape()
                }
              }
            }

            Column {
              width: parent.width
              spacing: Style.space(8)

              ListView {
                id: candidateList
                visible: circle.candidates.length > 0
                width: parent.width
                height: Math.min(contentHeight, Style.space(188))
                clip: true
                spacing: Style.space(4)
                model: circle.candidates
                readonly property int cursorRow: root.cursorActive && root.focusSection === "candidates" ? root.candidateIndex : -1
                boundsBehavior: Flickable.StopAtBounds
                flickableDirection: Flickable.VerticalFlick
                interactive: contentHeight > height
                ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }
                onCursorRowChanged: scrollToCursor()
                onModelChanged: Qt.callLater(scrollToCursor)

                function scrollToCursor() {
                  if (cursorRow >= 0 && cursorRow < count) {
                    positionViewAtIndex(cursorRow, ListView.Contain)
                  }
                }

                delegate: CandidateRow {
                  required property var modelData
                  required property int index
                  width: candidateList.width
                  candidate: modelData
                  rowIndex: index
                }
              }

              Text {
                textFormat: Text.PlainText
                visible: circle.candidates.length === 0
                width: parent.width
                text: Commons.I18n.t("circle.noCandidates")
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
              }

              TextField {
                id: hostField
                width: parent.width
                foreground: root.foreground
                placeholderText: Commons.I18n.t("circle.hostPlaceholder")
                text: root.hostDraft
                readOnly: root.isAdding
                hasCursor: root.cursorActive && root.focusSection === "hostInput"
                onTextChanged: {
                  root.hostDraft = text
                  if (circle.addError !== "") circle.addError = ""
                }
                onAccepted: {
                  if (!root.isAdding && text.trim() !== "") {
                    circle.beginAddHost(text.trim(), "ssh")
                  }
                }
                Keys.onPressed: function(event) {
                  if (event.key === Qt.Key_Escape) {
                    if (root.isAdding) circle.cancelAdd()
                    else root.handleEscape()
                    event.accepted = true
                  } else if (event.key === Qt.Key_Up && circle.candidates.length > 0) {
                    root.focusSection = "candidates"
                    root.candidateIndex = circle.candidates.length - 1
                    root.cursorActive = true
                    keyCatcher.forceActiveFocus()
                    event.accepted = true
                  }
                }
              }

              Text {
                textFormat: Text.PlainText
                visible: root.isAdding && circle.addTargetSource === "ssh"
                width: parent.width
                text: Commons.I18n.t("circle.addingHost").arg(circle.addTarget)
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                elide: Text.ElideRight
              }

              Text {
                textFormat: Text.PlainText
                visible: circle.addError !== "" && circle.addTargetSource !== "tailscale" && circle.addTargetSource !== "lan"
                width: parent.width
                text: circle.addError
                color: root.urgent
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                wrapMode: Text.WordWrap
              }
            }
          }
        }
      }
    }
  }

  component PluginServiceRow: CursorSurface {
    id: svcRow
    property var plugin: null
    property int rowIndex: 0

    readonly property var st: plugin ? circle.serviceState(plugin.id) : ({ enabled: false, active: false, busy: false, error: false, summary: "off" })
    readonly property bool canOpen: Boolean(plugin && plugin.service && plugin.service.openCommand && plugin.service.openCommand.length > 0 && st.enabled)
    readonly property bool hasToggle: Boolean(plugin && plugin.service && plugin.service.enableCommand && plugin.service.enableCommand.length > 0)

    hasCursor: root.cursorActive && root.focusSection === "services" && root.serviceIndex === rowIndex
    foreground: root.foreground
    fill: root.hoverFill
    implicitHeight: Style.space(38)

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: svcRow.canOpen ? Qt.PointingHandCursor : Qt.ArrowCursor
      onEntered: {
        if (root.previewState !== "") return
        root.cursorActive = true
        root.focusSection = "services"
        root.serviceIndex = svcRow.rowIndex
      }
      onClicked: {
        if (svcRow.canOpen) circle.openPluginService(svcRow.plugin)
      }
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(8)

      Text {
        textFormat: Text.PlainText
        text: plugin && plugin.service ? plugin.service.icon : ""
        color: svcRow.st.error ? root.urgent : (svcRow.st.enabled ? Commons.Color.accent : root.dim)
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        Layout.alignment: Qt.AlignVCenter
      }

      Text {
        textFormat: Text.PlainText
        text: plugin && plugin.service ? plugin.service.label : ""
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        elide: Text.ElideRight
        Layout.fillWidth: true
        Layout.alignment: Qt.AlignVCenter
      }

      Text {
        textFormat: Text.PlainText
        text: svcRow.st.summary || ""
        color: svcRow.st.error ? root.urgent : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        Layout.alignment: Qt.AlignVCenter
      }

      ToggleSwitch {
        id: svcSwitch
        visible: svcRow.hasToggle
        checked: svcRow.st.enabled === true
        busy: circle.busy
        foreground: root.foreground
        Layout.alignment: Qt.AlignVCenter
        onToggled: circle.togglePluginService(svcRow.plugin)

        PanelToolTip {
          visible: svcSwitch.containsMouse && plugin && plugin.service
          text: svcRow.st.enabled
            ? (plugin && plugin.service ? plugin.service.disableTooltip : "")
            : (plugin && plugin.service ? plugin.service.enableTooltip : "")
          fontFamily: root.fontFamily
        }
      }
    }
  }

  component CirclePeerRow: CursorSurface {
    id: peerRow
    property var peer: null
    property int rowIndex: 0

    readonly property bool isArmed: peer && root.armedRemoveSlug === peer.name
    readonly property bool isHot: hasCursor || rowMouse.containsMouse || isArmed
    readonly property bool isJustAdded: peer && circle.justAddedSlug === peer.name

    hasCursor: root.cursorActive && root.focusSection === "peers" && root.peerIndex === rowIndex
    current: isJustAdded
    foreground: root.foreground
    fill: root.hoverFill
    currentFill: root.selectedFill
    implicitHeight: Style.space(40)

    MouseArea {
      id: rowMouse
      anchors.fill: parent
      hoverEnabled: true
      onEntered: {
        if (root.previewState !== "") return
        root.cursorActive = true
        root.focusSection = "peers"
        root.peerIndex = peerRow.rowIndex
      }
      onExited: {
        if (peerRow.isArmed) root.disarmRemove()
      }
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(10)

      // 8px status dot: filled accent = online, dim = offline, urgent = attention.
      Rectangle {
        implicitWidth: Style.space(8)
        implicitHeight: implicitWidth
        radius: width / 2
        Layout.alignment: Qt.AlignVCenter
        color: {
          if (!peer) return root.dim
          if (peer.attention) return root.urgent
          if (peer.online) return Commons.Color.accent
          return root.dim
        }
        opacity: peer && !peer.online && !peer.attention ? 0.4 : 1.0
      }

      Text {
        textFormat: Text.PlainText
        text: peer ? peer.name : ""
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        elide: Text.ElideRight
        Layout.fillWidth: true
        Layout.alignment: Qt.AlignVCenter
      }

      // Idle meta right-aligned
      Text {
        textFormat: Text.PlainText
        visible: !peerRow.isHot
        text: Model.peerMetaText(peer, Commons.I18n.t)
        color: peer && peer.attention ? root.urgent : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        elide: Text.ElideRight
        Layout.maximumWidth: Style.space(175)
        Layout.alignment: Qt.AlignVCenter
      }

      // Hover / selected inline buttons: plugin actions + plugin scope toggles + core Copy & Remove
      Row {
        visible: peerRow.isHot && !peerRow.isArmed
        spacing: Style.space(4)
        Layout.alignment: Qt.AlignVCenter

        Repeater {
          model: circle.actionsForPeer(peerRow.peer)

          PanelActionButton {
            required property var modelData
            iconText: modelData.icon
            tooltipText: modelData.name
            foreground: root.foreground
            fontFamily: root.fontFamily
            enabled: !circle.busy
            onClicked: {
              if (circle.runPluginAction(modelData, peerRow.peer)) root.close()
            }
          }
        }

        Repeater {
          model: circle.peerTogglesForPeer(peerRow.peer)

          PanelActionButton {
            required property var modelData
            readonly property bool active: Model.peerHasScope(peerRow.peer, modelData.peerToggle.scope)
            iconText: active ? modelData.peerToggle.activeIcon : modelData.peerToggle.inactiveIcon
            tooltipText: active ? modelData.peerToggle.disableTooltip : modelData.peerToggle.enableTooltip
            foreground: active ? Commons.Color.accent : root.dim
            fontFamily: root.fontFamily
            enabled: !circle.busy
            onClicked: circle.togglePluginPeerScope(modelData, peerRow.peer)
          }
        }

        PanelActionButton {
          iconText: "󰆏"
          tooltipText: Commons.I18n.t("circle.copyAddress")
          foreground: root.foreground
          fontFamily: root.fontFamily
          onClicked: circle.copyPeer(peerRow.peer, false)
        }

        PanelActionButton {
          iconText: "󰆴"
          tooltipText: Commons.I18n.t("circle.removeMachine")
          foreground: root.dim
          hoverColor: root.urgent
          fontFamily: root.fontFamily
          enabled: !circle.busy
          onClicked: root.armOrRemove(peerRow.peer)
        }
      }

      // Two-click destructive confirmation button
      Button {
        visible: peerRow.isArmed
        text: Commons.I18n.t("circle.removeConfirm")
        bordered: true
        foreground: root.urgent
        accent: root.urgent
        fontFamily: root.fontFamily
        fontSize: Style.font.caption
        horizontalPadding: Style.space(8)
        verticalPadding: Style.space(3)
        Layout.alignment: Qt.AlignVCenter
        onClicked: root.armOrRemove(peerRow.peer)
      }
    }
  }

  component CandidateRow: CursorSurface {
    id: candRow
    property var candidate: null
    property int rowIndex: 0

    readonly property bool isThisAdding: root.isAdding && candidate && circle.addTarget === candidate.target
    readonly property bool isThisError: !root.isAdding && circle.addError !== "" && (circle.addTargetSource === "tailscale" || circle.addTargetSource === "lan") && candidate && circle.addTarget === candidate.target
    readonly property bool dimmedByOther: root.isAdding && !isThisAdding

    hasCursor: root.cursorActive && root.focusSection === "candidates" && root.candidateIndex === rowIndex
    foreground: root.foreground
    fill: root.hoverFill
    implicitHeight: Style.space(44)
    opacity: dimmedByOther ? 0.5 : 1.0
    enabled: !dimmedByOther

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: root.isAdding ? Qt.ArrowCursor : Qt.PointingHandCursor
      onEntered: {
        if (root.previewState !== "") return
        root.cursorActive = true
        root.focusSection = "candidates"
        root.candidateIndex = candRow.rowIndex
      }
      onClicked: {
        if (!root.isAdding && candRow.candidate) {
          circle.beginAddHost(candRow.candidate.target, candRow.candidate.via || "tailscale")
        }
      }
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(10)

      Rectangle {
        implicitWidth: Style.space(8)
        implicitHeight: implicitWidth
        radius: width / 2
        color: candidate && candidate.reach === "local" ? "transparent" : Commons.Color.accent
        border.width: candidate && candidate.reach === "local" ? 1.5 : 0
        border.color: Commons.Color.accent
        Layout.alignment: Qt.AlignVCenter
      }

      ColumnLayout {
        Layout.fillWidth: true
        spacing: Style.space(1)
        Layout.alignment: Qt.AlignVCenter

        Text {
          textFormat: Text.PlainText
          text: candidate ? candidate.name : ""
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          elide: Text.ElideRight
          Layout.fillWidth: true
        }

        Text {
          textFormat: Text.PlainText
          text: candRow.isThisAdding
            ? Commons.I18n.t("circle.adding")
            : (candRow.isThisError ? circle.addError : (candidate ? (candidate.subtitle || candidate.ip) : ""))
          color: candRow.isThisError ? root.urgent : root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
          Layout.fillWidth: true
        }
      }

      Button {
        text: candRow.isThisAdding
          ? "…"
          : (candRow.isThisError ? Commons.I18n.t("circle.retry") : Commons.I18n.t("circle.addAction"))
        bordered: true
        enabled: !root.isAdding
        foreground: root.foreground
        fontFamily: root.fontFamily
        fontSize: Style.font.caption
        horizontalPadding: Style.space(8)
        verticalPadding: Style.space(3)
        Layout.alignment: Qt.AlignVCenter
        onClicked: {
          if (candRow.candidate) circle.beginAddHost(candRow.candidate.target, candRow.candidate.via || "tailscale")
        }
      }
    }
  }
}
