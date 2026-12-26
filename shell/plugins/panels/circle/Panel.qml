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

  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property Item hostField: panel.loadedContent ? panel.loadedContent.hostField : null

  // Keyboard navigation state
  // focusSection: "leave" | "peers" | "services" | "reach" | "desk" | "addTrigger" | "candidates" | "hostInput"
  property string focusSection: "peers"
  property int serviceIndex: 0
  property int peerIndex: 0
  property int candidateIndex: 0
  property bool cursorActive: false
  property string armedRemoveKey: ""
  property bool leaveArmed: false
  property string peerStopName: "copy"
  readonly property string peerStop: {
    var stops = peerStops(selectedPeer())
    return stops.indexOf(peerStopName) >= 0 ? peerStopName : "copy"
  }
  // The one copy menu, for whichever machine it was opened from.
  readonly property Item peerList: panel.loadedContent ? panel.loadedContent.peerList : null
  readonly property var peerMenu: panel.loadedContent ? panel.loadedContent.peerMenu : null
  property var menuPeer: null
  property int menuIndex: 0
  readonly property var menuOptions: Model.peerMenuOptions(menuPeer)
  property string hostDraft: ""
  readonly property var reach: panel.loadedContent ? panel.loadedContent.reach : null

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

  function disarmRemove() {
    armedRemoveKey = ""
    leaveArmed = false
    removeArmTimer.stop()
  }

  function armOrRemove(peer) {
    if (!peer || peer.hostKey === "") return
    if (armedRemoveKey === peer.hostKey) {
      disarmRemove()
      circle.removePeer(peer)
    } else {
      armedRemoveKey = peer.hostKey
      removeArmTimer.restart()
    }
  }

  function armOrLeave() {
    if (circle.changing) return
    var armed = leaveArmed
    disarmRemove()
    if (armed) {
      circle.leave()
    } else {
      leaveArmed = true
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

  // A machine's buttons, left to right.
  function peerStops(peer) {
    var stops = circle.actionsForPeer(peer).map(function(action) { return "plugin:" + action.id })
    if (Model.canOpen(peer)) stops.push("screen", "files", "terminal")
    stops.push("copy")
    return stops
  }

  function setPeerCursor(index, stop) {
    cursorActive = true
    focusSection = "peers"
    peerIndex = index
    peerStopName = stop || "copy"
  }

  function activatePeerStop(peer, stop) {
    if (!peer) return
    if (stop === "copy") {
      openCopyMenuFor(peer, peerList ? peerList.itemAtIndex(peerIndex) : null)
      return
    }
    // What opens takes over from here, so get the panel out of the way.
    if (stop.indexOf("plugin:") === 0) {
      var action = circle.actionsForPeer(peer).find(function(plugin) { return "plugin:" + plugin.id === stop })
      if (circle.runPluginAction(action, peer)) close()
    } else if (Model.canOpen(peer)) {
      circle.openPeer(peer, stop)
      close()
    }
  }

  function openCopyMenuFor(peer, row) {
    if (!peer || !peerList || !peerMenu) return
    disarmRemove()
    menuPeer = peer
    menuIndex = 0
    var anchor = row || peerList
    var point = anchor.mapToItem(peerList, 0, anchor.height)
    // Opens toward the row, from whichever end its copy button sits at.
    var x = peerList.LayoutMirroring.enabled ? point.x : point.x + anchor.width - peerMenu.width
    peerMenu.x = Math.max(0, Math.min(peerList.width - peerMenu.width, x))
    peerMenu.y = point.y + Style.space(4)
    peerMenu.open()
  }

  function moveMenuCursor(delta) {
    menuIndex = Math.max(0, Math.min(menuOptions.length - 1, menuIndex + delta))
  }

  function chooseMenuOption(option) {
    var peer = menuPeer
    if (peerMenu) peerMenu.close()
    if (!option || !peer) return
    if (option.kind === "remove") armOrRemove(peer)
    else circle.copyText(option.label)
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
    if (armedRemoveKey !== "" || leaveArmed) {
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

  // Where the cursor starts once a key moves it.
  function resetCursor() {
    cursorActive = false
    focusSection = circle.peers.length > 0 ? "peers" : "addTrigger"
    peerIndex = 0
    peerStopName = "copy"
  }

  function sectionsList() {
    var list = []
    if (circle.peers.length > 0) {
      list.push("leave")
      list.push("peers")
      if (circle.servicePluginList.length > 0) list.push("services")
    }
    if (reach && reach.visible) {
      list.push("reach")
      if (reach.arranging && reach.tiles.length > 1) list.push("desk")
    }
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
    if (dx !== 0 && focusSection === "peers") {
      var stops = peerStops(selectedPeer())
      peerStopName = stops[Math.max(0, Math.min(stops.length - 1, stops.indexOf(peerStop) + dx))]
    }
    if (dx !== 0 && focusSection === "desk") reach.moveCursor(dx)
    if (dy === 0) return
    peerStopName = "copy"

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
    if (!cursorActive) return
    if (focusSection === "leave") {
      armOrLeave()
    } else if (focusSection === "services") {
      var svc = selectedServicePlugin()
      if (circle.openPluginService(svc)) root.close()
    } else if (focusSection === "peers") {
      var peer = selectedPeer()
      if (peer && armedRemoveKey === peer.hostKey) armOrRemove(peer)
      else activatePeerStop(peer, peerStop)
    } else if (focusSection === "reach" || focusSection === "desk") {
      reach.activateCursor()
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
      resetCursor()
      circle.lastError = ""
      circle.refresh(false)
      disarmRemove()
      if (panelFlick) panelFlick.contentY = 0
      Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
    } else {
      disarmRemove()
      if (peerMenu) peerMenu.close()
      if (circle.addPhase !== "idle") {
        circle.closeAddPicker()
      }
    }
  }

  Timer {
    id: removeArmTimer
    interval: 3000
    repeat: false
    onTriggered: root.disarmRemove()
  }

  Service {
    id: circle
    watching: root.opened
    property string slugToFocus: ""
    // The new machine shows up in the list a moment after the picker closes.
    function focusAdded() {
      for (var i = 0; i < peers.length; i++) {
        if (slugToFocus !== "" && peers[i].name === slugToFocus) {
          slugToFocus = ""
          root.peerIndex = i
          root.focusSection = "peers"
          root.cursorActive = true
        }
      }
    }
    onPeersChanged: {
      focusAdded()
      root.peerIndex = Math.max(0, Math.min(root.peerIndex, peers.length - 1))
      if (!root.isAddOpen && (!root.cursorActive || (peers.length === 0 && (root.focusSection === "peers" || root.focusSection === "leave")))) root.resetCursor()
    }
    onCandidatesChanged: root.candidateIndex = Math.max(0, Math.min(root.candidateIndex, candidates.length - 1))
    onTerminalOpened: root.close()
    onAddPhaseChanged: {
      slugToFocus = addPhase === "idle" ? justAddedSlug : ""
      if (slugToFocus !== "") {
        focusAdded()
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
      property alias peerList: peerList
      property alias peerMenu: peerMenu
      property alias reach: reach
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      blocked: hostField.activeFocus
      reorderableSideways: root.cursorActive && root.focusSection === "desk"
      // The desk's left and right stay put in a right-to-left language.
      function physical(dx) { return LayoutMirroring.enabled ? -dx : dx }

      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) {
          root.cursorActive = true
          return
        }
        root.moveCursor(root.focusSection === "desk" ? physical(dx) : dx, dy)
      }
      onReorderSidewaysRequested: function(dx) { reach.nudgeCursor(physical(dx)) }
      onDeleteRequested: if (root.cursorActive && root.focusSection === "desk") reach.leaveOutCursor()
      onActivateRequested: root.activateCursor()
      onCloseRequested: root.handleEscape()
      onTabRequested: function(direction) {
        root.switchPanel(direction)
      }
      onTextKey: function(t) {
        if ((t === "a" || t === "A") && circle.addPhase === "idle") {
          root.openAddFlow()
        } else if (root.focusSection === "peers" && root.selectedPeer()) {
          var peer = root.selectedPeer()
          var lower = t.toLowerCase()
          var opens = { o: "terminal", g: "screen", f: "files" }
          if (lower === "c") {
            circle.copyText(peer.address || peer.name)
            return
          }
          if (lower === "n") {
            circle.copyText(peer.name)
            return
          }
          if (lower === "d") {
            root.armOrRemove(peer)
            return
          }
          if (opens[lower]) {
            root.activatePeerStop(peer, opens[lower])
            return
          }
          var actions = circle.actionsForPeer(peer)
          for (var i = 0; i < actions.length; i++) {
            if (actions[i].shortcut && actions[i].shortcut === lower) {
              root.activatePeerStop(peer, "plugin:" + actions[i].id)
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
        // Adding happens at the bottom, and the list there grows as machines are found.
        onContentHeightChanged: if (root.isAddOpen) contentY = Math.max(0, contentHeight - height)

        Column {
          id: column
          width: panelFlick.width
          spacing: Style.space(12)

          // 1. Hero — pure Circle Core: ring icon, this machine's name, and machine count.
          PanelHero {
            id: hero
            width: parent.width
            title: circle.selfName || Commons.I18n.t("circle.title")
            meta: Model.heroMetaText(circle.peers, Commons.I18n.t, Commons.I18n.tn, Commons.I18n.formatNumber)
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconOpacity: root.barActive ? 1.0 : 0.6

            iconComponent: Component {
              CircleIcon {
                iconSize: Style.font.display
                color: root.heroIconColor
                errorColor: root.urgent
                active: root.barActive
                syncing: root.opened && circle.anyServiceBusy
                error: circle.anyServiceError
              }
            }

            trailingControl: Component {
              Item {
                visible: circle.peers.length > 0
                implicitWidth: root.leaveArmed ? leaveConfirm.implicitWidth : leaveButton.implicitWidth
                implicitHeight: Math.max(leaveConfirm.implicitHeight, leaveButton.implicitHeight)

                PanelActionButton {
                  id: leaveButton
                  anchors.centerIn: parent
                  visible: !root.leaveArmed
                  iconText: "󰍃"
                  tooltipText: Commons.I18n.t("circle.leave")
                  foreground: root.dim
                  hoverColor: root.urgent
                  hasCursor: root.cursorActive && root.focusSection === "leave"
                  fontFamily: root.fontFamily
                  enabled: !circle.changing
                  onClicked: root.armOrLeave()
                }

                Button {
                  id: leaveConfirm
                  anchors.centerIn: parent
                  visible: root.leaveArmed
                  text: Commons.I18n.t("circle.leaveConfirm")
                  bordered: true
                  foreground: root.urgent
                  accent: root.urgent
                  fontFamily: root.fontFamily
                  fontSize: Style.font.caption
                  horizontalPadding: Style.space(8)
                  verticalPadding: Style.space(3)
                  onClicked: root.armOrLeave()
                }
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

          // 2. Machines section
          Column {
            visible: circle.peers.length > 0 || !root.isAddOpen
            width: parent.width
            spacing: Style.space(8)

            // Empty state when no machines are in Circle yet
            Column {
              visible: circle.peers.length === 0 && circle.addPhase === "idle"
              width: parent.width
              spacing: Style.space(14)

              Text {
                textFormat: Text.PlainText
                width: parent.width
                text: Commons.I18n.t("circle.about")
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.body
                wrapMode: Text.WordWrap
              }

              Column {
                width: parent.width
                spacing: Style.space(8)

                AboutRow { iconText: "󰢹"; text: Commons.I18n.t("circle.aboutScreen") }
                AboutRow { iconText: "󰍽"; text: Commons.I18n.t("circle.aboutReach") }
                AboutRow { iconText: "󰉋"; text: Commons.I18n.t("circle.aboutFiles") }
                AboutRow { iconText: "󰒊"; text: Commons.I18n.t("circle.aboutDrop") }
                AboutRow { iconText: "󰓦"; text: Commons.I18n.t("circle.aboutSync") }
                AboutRow { iconText: "󰞷"; text: Commons.I18n.t("circle.aboutTerminal") }
                AboutRow { iconText: "󰖟"; text: Commons.I18n.t("circle.aboutNetwork") }
              }

              Button {
                width: parent.width
                text: Commons.I18n.t("circle.addMachine")
                iconText: "+"
                bordered: true
                active: true
                verticalPadding: Style.space(9)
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
              height: Math.min(contentHeight, Style.space(300))
              clip: true
              spacing: Style.space(6)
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

            PanelSeparator {
              visible: services.visible
              foreground: root.foreground
            }

            Column {
              id: services
              visible: circle.servicePluginList.length > 0 && circle.peers.length > 0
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

            PanelSeparator {
              visible: reach.visible
              foreground: root.foreground
            }

            Reach {
              id: reach
              visible: offered && circle.peers.length > 0 && !root.isAddOpen
              width: parent.width
              opened: root.opened
              cursorSection: root.cursorActive ? root.focusSection : ""
              foreground: root.foreground
              dim: root.dim
              urgent: root.urgent
              fontFamily: root.fontFamily
              onHovered: function(section) {
                root.cursorActive = true
                root.focusSection = section
              }
              // Gone when the last machine close by leaves, so don't leave the cursor on it.
              onVisibleChanged: if (!visible && (root.focusSection === "reach" || root.focusSection === "desk")) root.resetCursor()
            }

            PanelSeparator {
              visible: addTriggerRow.visible && (services.visible || reach.visible)
              foreground: root.foreground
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
                spacing: Style.space(8)

                Text {
                  textFormat: Text.PlainText
                  text: "+"
                  color: addTriggerRow.hasCursor ? root.foreground : root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                  font.bold: true
                  horizontalAlignment: Text.AlignHCenter
                  Layout.preferredWidth: Style.space(16)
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
                  root.cursorActive = true
                  root.focusSection = "addTrigger"
                }
                onClicked: root.openAddFlow()
              }
            }
          }

          // 3. Inline Add Machine picker (one-click Tailscale + Avahi .local + SSH host input)
          PanelSeparator {
            visible: root.isAddOpen && circle.peers.length > 0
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
                  } else if (event.key === Qt.Key_Up) {
                    root.focusSection = "hostInput"
                    keyCatcher.forceActiveFocus()
                    root.moveCursor(0, -1)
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
                visible: circle.addError !== "" && (circle.addTargetSource === "ssh" || !circle.candidates.some(candidate => candidate.target === circle.addTarget))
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

      Popup {
        id: peerMenu
        parent: peerList
        width: Style.space(280)
        padding: 0
        // Clicking outside closes the menu without reaching the row underneath.
        modal: true
        dim: false
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        onOpened: Qt.callLater(function() { peerMenuContent.forceActiveFocus() })
        onClosed: if (root.opened) Qt.callLater(function() { keyCatcher.forceActiveFocus() })

        function handleKey(event) {
          event.accepted = true
          if (event.key === Qt.Key_Escape) close()
          else if (event.key === Qt.Key_Down || event.text === "j") root.moveMenuCursor(1)
          else if (event.key === Qt.Key_Up || event.text === "k") root.moveMenuCursor(-1)
          else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Space) root.chooseMenuOption(root.menuOptions[root.menuIndex])
          else event.accepted = false
        }

        background: BorderSurface {
          color: Commons.Color.background
          borderSpec: Border.flat(root.dim, 1)
          radius: Style.cornerRadius
        }

        contentItem: Column {
          id: peerMenuContent
          focus: true
          Keys.priority: Keys.BeforeItem
          Keys.onPressed: function(event) { peerMenu.handleKey(event) }

          Repeater {
            model: root.menuOptions

            PeerMenuChoice {
              required property var modelData
              required property int index
              readonly property bool removes: modelData.kind === "remove"
              width: parent ? parent.width : 0
              label: removes ? Commons.I18n.t("circle.removeMachine") : modelData.label
              iconText: removes ? "󰆴" : "󰆏"
              textColor: removes ? root.urgent : root.foreground
              selected: root.menuIndex === index
              onHovered: root.menuIndex = index
              onChosen: root.chooseMenuOption(modelData)
            }
          }
        }
      }
    }
  }

  component AboutRow: RowLayout {
    property alias iconText: aboutIcon.text
    property alias text: aboutText.text
    width: parent.width
    spacing: Style.space(8)

    Text {
      id: aboutIcon
      textFormat: Text.PlainText
      Layout.leftMargin: Style.space(10)
      Layout.alignment: Qt.AlignTop
      Layout.preferredWidth: Style.space(16)
      horizontalAlignment: Text.AlignHCenter
      color: Commons.Color.accent
      font.family: root.fontFamily
      font.pixelSize: Style.font.icon
    }

    Text {
      id: aboutText
      textFormat: Text.PlainText
      Layout.fillWidth: true
      color: root.foreground
      font.family: root.fontFamily
      font.pixelSize: Style.font.body
      wrapMode: Text.WordWrap
    }
  }

  component PluginServiceRow: CursorSurface {
    id: svcRow
    property var plugin: null
    property int rowIndex: 0

    readonly property var st: plugin ? circle.serviceState(plugin.id) : ({ enabled: false, active: false, busy: false, error: false, summary: "" })
    readonly property bool canOpen: Boolean(plugin && plugin.service && plugin.service.openCommand && plugin.service.openCommand.length > 0 && st.enabled)

    hasCursor: root.cursorActive && root.focusSection === "services" && root.serviceIndex === rowIndex
    foreground: root.foreground
    fill: root.hoverFill
    implicitHeight: Style.space(38)

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: svcRow.canOpen ? Qt.PointingHandCursor : Qt.ArrowCursor
      onEntered: {
        root.cursorActive = true
        root.focusSection = "services"
        root.serviceIndex = svcRow.rowIndex
      }
      onClicked: {
        if (svcRow.canOpen && circle.openPluginService(svcRow.plugin)) root.close()
      }
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(8)

      Text {
        textFormat: Text.PlainText
        text: plugin ? plugin.icon : ""
        color: svcRow.st.error ? root.urgent : (svcRow.st.enabled ? Commons.Color.accent : root.dim)
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        horizontalAlignment: Text.AlignHCenter
        Layout.preferredWidth: Style.space(16)
        Layout.alignment: Qt.AlignVCenter
      }

      Text {
        textFormat: Text.PlainText
        text: plugin ? plugin.name : ""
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
    }
  }

  // Laid out like the Tailscale panel's machines.
  component CirclePeerRow: CursorSurface {
    id: peerRow
    property var peer: null
    property int rowIndex: 0

    readonly property bool isArmed: peer && peer.hostKey !== "" && root.armedRemoveKey === peer.hostKey
    readonly property bool canOpen: Model.canOpen(peer)
    readonly property var usage: peer ? circle.usage[peer.name] : null
    // The pointer or the keyboard, whichever moved last, is on this machine.
    readonly property bool engaged: root.cursorActive && root.focusSection === "peers" && root.peerIndex === rowIndex

    // Only the machine's buttons are stops, so the row itself is never lit.
    hasCursor: false
    current: peer && circle.justAddedSlug === peer.name
    foreground: root.foreground
    currentFill: root.selectedFill
    // Room for both lines from the start, so the list stays put as machines answer.
    implicitHeight: Math.max(peerName.implicitHeight + peerNote.implicitHeight, copyButton.implicitHeight) + Style.spacing.rowPaddingX

    // The open menu takes the pointer, but still belongs to this machine.
    HoverHandler {
      onHoveredChanged: if (!hovered && peerRow.engaged && !root.peerMenu.visible) root.cursorActive = false
    }

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onContainsMouseChanged: if (containsMouse) root.setPeerCursor(peerRow.rowIndex)
      onClicked: {
        root.setPeerCursor(peerRow.rowIndex)
        root.openCopyMenuFor(peerRow.peer, peerRow)
      }
    }

    RowLayout {
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(8)

      Text {
        textFormat: Text.PlainText
        text: "󰍹"
        color: peerRow.canOpen ? root.foreground : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        horizontalAlignment: Text.AlignHCenter
        Layout.preferredWidth: Style.space(16)
        Layout.alignment: Qt.AlignVCenter
      }

      Column {
        Layout.fillWidth: true

        Text {
          id: peerName
          width: parent.width
          textFormat: Text.PlainText
          text: peerRow.peer ? peerRow.peer.name : ""
          color: peerRow.canOpen ? root.foreground : root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          elide: Text.ElideRight
        }

        // How busy it is, or what's in the way of reaching it.
        Text {
          id: peerNote
          width: parent.width
          visible: text !== ""
          textFormat: Text.PlainText
          text: Model.usageText(peerRow.usage, Commons.I18n.t, Commons.I18n.formatNumber) || Model.peerProblem(peerRow.peer, Commons.I18n.t)
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
        }
      }

      // Copy is always there. The rest come out to its left while the machine is engaged.
      Row {
        visible: !peerRow.isArmed
        spacing: Style.space(2)
        Layout.alignment: Qt.AlignVCenter

        Repeater {
          model: circle.actionsForPeer(peerRow.peer)

          PeerButton {
            required property var modelData
            visible: peerRow.engaged
            peer: peerRow.peer
            rowIndex: peerRow.rowIndex
            stop: "plugin:" + modelData.id
            iconText: modelData.icon
            tooltipText: modelData.name
          }
        }

        PeerButton {
          visible: peerRow.engaged && peerRow.canOpen
          peer: peerRow.peer
          rowIndex: peerRow.rowIndex
          stop: "screen"
          iconText: "󰢹"
          tooltipText: Commons.I18n.t("circle.openScreen")
        }

        PeerButton {
          visible: peerRow.engaged && peerRow.canOpen
          peer: peerRow.peer
          rowIndex: peerRow.rowIndex
          stop: "files"
          iconText: "󰉋"
          tooltipText: Commons.I18n.t("circle.openFiles")
        }

        PeerButton {
          visible: peerRow.engaged && peerRow.canOpen
          peer: peerRow.peer
          rowIndex: peerRow.rowIndex
          stop: "terminal"
          iconText: "󰞷"
          tooltipText: Commons.I18n.t("tailscale.openSsh")
        }

        PeerButton {
          id: copyButton
          peer: peerRow.peer
          rowIndex: peerRow.rowIndex
          stop: "copy"
          iconText: "󰆏"
          tooltipText: Commons.I18n.t("network.copyToClipboard")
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

  component PeerButton: PanelActionButton {
    property var peer: null
    property int rowIndex: 0
    property string stop: ""

    foreground: root.foreground
    fontFamily: root.fontFamily
    hasCursor: root.cursorActive && root.focusSection === "peers" && root.peerIndex === rowIndex && root.peerStop === stop
    anchors.verticalCenter: parent ? parent.verticalCenter : undefined
    onHovered: function(on) { if (on) root.setPeerCursor(rowIndex, stop) }
    onClicked: root.activatePeerStop(peer, stop)
  }

  component PeerMenuChoice: CursorSurface {
    id: menuChoice
    signal chosen()
    signal hovered()
    property string label: ""
    property string iconText: "󰆏"
    property color textColor: root.foreground
    property bool selected: false

    foreground: root.foreground
    hasCursor: selected
    implicitHeight: Style.space(48)
    radius: 0

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onEntered: menuChoice.hovered()
      onClicked: menuChoice.chosen()
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(12)
      anchors.rightMargin: Style.space(12)
      spacing: Style.space(10)

      Text {
        textFormat: Text.PlainText
        Layout.fillWidth: true
        text: menuChoice.label
        color: menuChoice.textColor
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        elide: Text.ElideRight
      }

      Text {
        textFormat: Text.PlainText
        text: menuChoice.iconText
        color: menuChoice.textColor
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        Layout.alignment: Qt.AlignVCenter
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
            : (candRow.isThisError ? circle.addError : (candidate ? (candidate.subtitle || candidate.ip) + (candidate.reach === "local" ? " · " + I18n.t("circle.lanOnly") : "") : ""))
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
