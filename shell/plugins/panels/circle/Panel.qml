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
  moduleName: "omarchy.circle"
  ipcTarget: "omarchy.circle"
  manageIpc: false

  // Optional deterministic visual preview state for `omarchy agent look plugin`:
  // "" (live) | "empty" | "everyday" | "picker" | "confirm" | "changed"
  property string previewState: ""

  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property Item hostField: panel.loadedContent ? panel.loadedContent.hostField : null
  readonly property alias panelContent: panel.content

  // Keyboard navigation state
  // focusSection: "header" | "folder" | "peers" | "addTrigger" | "candidates" | "hostInput" | "confirm"
  property string focusSection: "peers"
  property int peerIndex: 0
  property int candidateIndex: 0
  property int confirmButtonIndex: 0 // 0 = Cancel (safe default), 1 = Trust & Add
  property bool cursorActive: false
  property string armedRemoveSlug: ""
  property string hostDraft: ""

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.alpha(foreground, 0.58)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property color hoverFill: bar ? Style.hoverFillFor(bar.foreground, Commons.Color.accent) : Style.hoverFillFor(foreground, Commons.Color.accent)
  readonly property color selectedFill: bar ? Style.selectedFillFor(bar.foreground, Commons.Color.accent) : Style.selectedFillFor(foreground, Commons.Color.accent)
  readonly property bool barActive: circle.syncEnabled || circle.peers.length > 0
  readonly property color barIconColor: barActive ? barForeground : Qt.darker(barForeground, 1.55)
  readonly property color heroIconColor: circle.syncEnabled ? foreground : dim
  readonly property bool headerHasCursor: cursorActive && focusSection === "header"
  readonly property bool isAddOpen: circle.addPhase !== "idle"
  readonly property bool isProbing: circle.addPhase === "probing" || circle.addPhase === "adding"
  readonly property string toggleHint: circle.syncEnabled ? Commons.I18n.t("circle.turnOffSharing") : Commons.I18n.t("circle.turnOnSharing")

  onPreviewStateChanged: applyPreviewState()

  function applyPreviewState() {
    if (previewState === "") return
    circle._inPreviewMode = true
    circle.loaded = true
    circle.selfName = "dhh-dell-xps13"
    circle.syncFolder = "/home/dhh/Circle"
    circle.actionStatus = ""
    circle.lastError = ""
    circle.addError = ""
    circle.addPendingHost = null
    circle.justAddedSlug = ""
    armedRemoveSlug = ""

    if (previewState === "empty") {
      circle.syncEnabled = false
      circle.syncRunning = false
      circle.syncState = "off"
      circle.peers = []
      circle.candidates = []
      circle.addPhase = "idle"
    } else if (previewState === "everyday") {
      circle.syncEnabled = true
      circle.syncRunning = true
      circle.syncState = "idle"
      circle.syncNeedItems = 0
      circle.syncLocalFiles = 42
      circle.peers = [
        { name: "nyc-a2", via: "tailscale", address: "100.121.105.104", cores: 32, online: true, attention: false, hasSync: true, syncPaired: true, syncConnected: true, state: "online" },
        { name: "cph-spark1", via: "tailscale", address: "100.90.162.80", cores: 20, online: true, attention: false, hasSync: true, syncPaired: true, syncConnected: true, state: "online" },
        { name: "studio-desk", via: "tailscale", address: "100.100.89.98", cores: 24, online: false, attention: false, hasSync: false, syncPaired: false, syncConnected: false, state: "offline" }
      ]
      circle.candidates = []
      circle.addPhase = "idle"
    } else if (previewState === "picker") {
      circle.syncEnabled = true
      circle.syncRunning = true
      circle.syncState = "idle"
      circle.peers = [
        { name: "nyc-a2", via: "tailscale", address: "100.121.105.104", cores: 32, online: true, attention: false, hasSync: true, syncPaired: true, syncConnected: true, state: "online" }
      ]
      circle.candidates = [
        { name: "cph-spark1", hostName: "cph-spark1", dnsName: "cph-spark1.tail32f559.ts.net", ip: "100.90.162.80", target: "cph-spark1" },
        { name: "cph-fd-64", hostName: "cph-fd-64", dnsName: "cph-fd-64.tail32f559.ts.net", ip: "100.100.89.98", target: "cph-fd-64" },
        { name: "mbu-ser9", hostName: "mbu-ser9", dnsName: "mbu-ser9.tail32f559.ts.net", ip: "100.74.71.91", target: "mbu-ser9" }
      ]
      circle.addPhase = "picker"
    } else if (previewState === "confirm" || previewState === "changed") {
      circle.syncEnabled = true
      circle.syncRunning = true
      circle.syncState = "idle"
      circle.peers = [
        { name: "nyc-a2", via: "tailscale", address: "100.121.105.104", cores: 32, online: true, attention: false, hasSync: true, syncPaired: true, syncConnected: true, state: "online" }
      ]
      circle.candidates = []
      circle.addTarget = "dhh@beelink"
      circle.addPendingHost = {
        slug: "beelink",
        via: "ssh",
        address: "beelink",
        ssh_user: "dhh",
        ssh_port: 22,
        fingerprint: "SHA256:mVx7Qk2f9LrT0aB3nUeYh1cZp8sWd4Gj6KoXi5RtN",
        key_type: "ED25519",
        trusted: false,
        changed: previewState === "changed"
      }
      circle.addPhase = "confirm"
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
    confirmButtonIndex = 0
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
    if (circle.addPhase === "probing" || circle.addPhase === "adding") {
      circle.cancelProbe()
      return
    }
    if (circle.addPhase === "confirm") {
      circle.addPendingHost = null
      circle.addPhase = "picker"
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
    var list = ["header"]
    if (circle.syncEnabled) list.push("folder")
    if (circle.peers.length > 0) list.push("peers")
    if (circle.addPhase === "idle") {
      list.push("addTrigger")
    } else if (circle.addPhase === "picker") {
      if (circle.candidates.length > 0) list.push("candidates")
      list.push("hostInput")
    } else if (circle.addPhase === "confirm") {
      list.push("confirm")
    }
    return list
  }

  function moveCursor(dx, dy) {
    cursorActive = true
    disarmRemove()
    if (circle.addPhase === "confirm") {
      if (dx !== 0 && circle.addPendingHost && !circle.addPendingHost.changed) {
        confirmButtonIndex = (confirmButtonIndex + 1) % 2
      }
      return
    }
    if (dy === 0) return

    if (focusSection === "peers") {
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
    var idx = order.indexOf(focusSection)
    if (idx < 0) idx = 0
    var nextIdx = Math.max(0, Math.min(order.length - 1, idx + dy))
    focusSection = order[nextIdx]
    if (focusSection === "peers") peerIndex = dy > 0 ? 0 : Math.max(0, circle.peers.length - 1)
    if (focusSection === "candidates") candidateIndex = dy > 0 ? 0 : Math.max(0, circle.candidates.length - 1)
    if (focusSection === "hostInput") {
      Qt.callLater(function() { if (root.hostField) root.hostField.forceActiveFocus() })
    }
  }

  function activateCursor() {
    if (focusSection === "header") {
      circle.toggleSync()
    } else if (focusSection === "folder") {
      circle.openFolder()
    } else if (focusSection === "peers") {
      var peer = selectedPeer()
      if (peer && armedRemoveSlug === peer.name) armOrRemove(peer)
    } else if (focusSection === "addTrigger") {
      openAddFlow()
    } else if (focusSection === "candidates") {
      var cand = selectedCandidate()
      if (cand) circle.beginAddHost(cand.target, "tailscale")
    } else if (focusSection === "hostInput") {
      if (hostDraft.trim() !== "") circle.beginAddHost(hostDraft.trim(), "ssh")
    } else if (focusSection === "confirm") {
      if (confirmButtonIndex === 1 && circle.addPendingHost && !circle.addPendingHost.changed) {
        circle.confirmAddPendingHost()
      } else {
        handleEscape()
      }
    }
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  onOpenedChanged: {
    if (opened) {
      cursorActive = false
      disarmRemove()
      if (previewState === "") {
        circle.refresh(circle.addPhase !== "idle")
      }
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
      if (addPhase === "confirm") {
        root.confirmButtonIndex = 0
        root.focusSection = "confirm"
        root.cursorActive = true
        if (panel.loadedContent) panel.loadedContent.forceActiveFocus()
      } else if (addPhase === "idle" && justAddedSlug !== "") {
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
          syncing: circle.syncing
          error: circle.syncError
        }
      }
    }
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.RightButton) circle.toggleSync()
      else if (buttonCode === Qt.MiddleButton) circle.refresh(root.isAddOpen)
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
        if (circle.addPhase === "confirm" && circle.addPendingHost && !circle.addPendingHost.changed) {
          root.confirmButtonIndex = (root.confirmButtonIndex + 1) % 2
          root.cursorActive = true
        } else {
          root.switchPanel(direction)
        }
      }
      onTextKey: function(t) {
        if (circle.addPhase === "confirm") {
          if ((t === "t" || t === "T") && circle.addPendingHost && !circle.addPendingHost.changed) {
            circle.confirmAddPendingHost()
          }
          return
        }
        if ((t === "a" || t === "A") && circle.addPhase === "idle") {
          root.openAddFlow()
        } else if (root.focusSection === "peers" && root.selectedPeer()) {
          if (t === "s" || t === "S") circle.togglePeerSync(root.selectedPeer())
          else if (t === "c") circle.copyPeer(root.selectedPeer(), false)
          else if (t === "C") circle.copyPeer(root.selectedPeer(), true)
          else if (t === "d" || t === "D") root.armOrRemove(root.selectedPeer())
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

          // 1. Hero — Circle ring icon, this machine's name, status meta, and ~/Circle file sharing toggle.
          Item {
            id: header
            width: parent.width
            implicitHeight: hero.implicitHeight
            readonly property bool ringVisible: root.headerHasCursor
            function focusHero() {
              root.cursorActive = true
              root.focusSection = "header"
            }

            PanelHero {
              id: hero
              width: parent.width
              title: circle.selfName || Commons.I18n.t("circle.title")
              meta: Model.heroMetaText(
                circle.peers.length,
                circle.onlinePeerCount,
                circle.syncEnabled,
                circle.syncRunning,
                circle.syncState,
                circle.syncError,
                Commons.I18n.t
              )
              foreground: root.foreground
              fontFamily: root.fontFamily
              iconOpacity: circle.syncEnabled || circle.peers.length > 0 ? 1.0 : 0.6

              iconComponent: Component {
                CircleIcon {
                  iconSize: Style.font.display
                  color: root.heroIconColor
                  errorColor: root.urgent
                  active: circle.syncEnabled || circle.peers.length > 0
                  syncing: circle.syncing
                  error: circle.syncError
                }
              }

              trailingControl: Component {
                ToggleSwitch {
                  id: syncSwitch
                  checked: circle.syncEnabled
                  busy: circle.busy
                  hasCursor: header.ringVisible
                  foreground: hero.foreground
                  onHovered: function(on) { if (on) header.focusHero() }
                  onToggled: circle.toggleSync()

                  PanelToolTip {
                    visible: syncSwitch.containsMouse
                    text: root.toggleHint
                    fontFamily: hero.fontFamily
                  }
                }
              }
            }
          }

          // 2. ~/Circle folder row — visible only when file sharing is turned on.
          CursorSurface {
            id: folderRow
            visible: circle.syncEnabled
            width: parent.width
            implicitHeight: visible ? Style.space(36) : 0
            foreground: root.foreground
            fill: root.hoverFill
            hasCursor: root.cursorActive && root.focusSection === "folder"

            RowLayout {
              anchors.fill: parent
              anchors.leftMargin: Style.space(10)
              anchors.rightMargin: Style.space(10)
              spacing: Style.space(8)

              Text {
                textFormat: Text.PlainText
                text: "󰉋"
                color: Commons.Color.accent
                font.family: root.fontFamily
                font.pixelSize: Style.font.icon
                Layout.alignment: Qt.AlignVCenter
              }

              Text {
                textFormat: Text.PlainText
                text: "~/Circle" // i18n: ignore
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.body
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
              }

              Text {
                textFormat: Text.PlainText
                text: Model.folderStatusText(
                  circle.syncRunning,
                  circle.syncState,
                  circle.syncNeedItems,
                  circle.syncLocalFiles,
                  Commons.I18n.t
                )
                color: circle.syncError ? root.urgent : root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                Layout.alignment: Qt.AlignVCenter
              }
            }

            MouseArea {
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onEntered: {
                root.cursorActive = true
                root.focusSection = "folder"
              }
              onClicked: circle.openFolder()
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
              boundsBehavior: Flickable.StopAtBounds
              flickableDirection: Flickable.VerticalFlick
              interactive: contentHeight > height
              ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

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
                  root.cursorActive = true
                  root.focusSection = "addTrigger"
                }
                onClicked: root.openAddFlow()
              }
            }
          }

          // 4. Inline Add Machine flow (picker / probing / confirm / adding)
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
                text: "esc"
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

            // State A: Picker / Probing / Adding
            Column {
              visible: circle.addPhase === "picker" || circle.addPhase === "probing" || circle.addPhase === "adding"
              width: parent.width
              spacing: Style.space(8)

              ListView {
                id: candidateList
                visible: circle.candidates.length > 0
                width: parent.width
                height: Math.min(contentHeight, Style.space(172))
                clip: true
                spacing: Style.space(4)
                model: circle.candidates
                boundsBehavior: Flickable.StopAtBounds
                flickableDirection: Flickable.VerticalFlick
                interactive: contentHeight > height
                ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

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
                text: Commons.I18n.t("circle.noTailscaleCandidates")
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
                readOnly: root.isProbing
                hasCursor: root.cursorActive && root.focusSection === "hostInput"
                onTextChanged: {
                  root.hostDraft = text
                  if (circle.addError !== "") circle.addError = ""
                }
                onAccepted: {
                  if (!root.isProbing && text.trim() !== "") {
                    circle.beginAddHost(text.trim(), "ssh")
                  }
                }
                Keys.onPressed: function(event) {
                  if (event.key === Qt.Key_Escape) {
                    if (root.isProbing) circle.cancelProbe()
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
                visible: root.isProbing && circle.addTargetSource === "ssh"
                width: parent.width
                text: circle.addPhase === "adding"
                  ? Commons.I18n.t("circle.addingHost").arg(circle.addTarget)
                  : Commons.I18n.t("circle.probingHost").arg(circle.addTarget)
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                elide: Text.ElideRight
              }

              Text {
                textFormat: Text.PlainText
                visible: circle.addError !== "" && circle.addTargetSource !== "tailscale"
                width: parent.width
                text: circle.addError
                color: root.urgent
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                wrapMode: Text.WordWrap
              }
            }

            // State B: Inline SSH host-key fingerprint confirmation
            Column {
              visible: circle.addPhase === "confirm" && circle.addPendingHost !== null
              width: parent.width
              spacing: Style.space(8)

              readonly property bool keyChanged: Boolean(circle.addPendingHost && circle.addPendingHost.changed === true)
              readonly property string targetLabel: {
                if (!circle.addPendingHost) return circle.addTarget
                var u = circle.addPendingHost.ssh_user ? String(circle.addPendingHost.ssh_user) + "@" : ""
                return u + String(circle.addPendingHost.slug || circle.addTarget)
              }

              RowLayout {
                width: parent.width
                spacing: Style.space(6)

                Text {
                  textFormat: Text.PlainText
                  text: parent.parent.keyChanged
                    ? Commons.I18n.t("circle.hostKeyChanged")
                    : Commons.I18n.t("circle.newHost")
                  color: parent.parent.keyChanged ? root.urgent : root.dim
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.caption
                  font.bold: parent.parent.keyChanged
                }

                Text {
                  textFormat: Text.PlainText
                  text: parent.parent.targetLabel
                  color: root.foreground
                  font.family: root.fontFamily
                  font.pixelSize: Style.font.body
                  font.bold: true
                  elide: Text.ElideRight
                  Layout.fillWidth: true
                }
              }

              Text {
                textFormat: Text.PlainText
                width: parent.width
                text: Commons.I18n.t("circle.keyFingerprintLabel").arg(circle.addPendingHost ? String(circle.addPendingHost.key_type || "SSH") : "SSH")
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
              }

              BorderSurface {
                width: parent.width
                implicitHeight: fpText.implicitHeight + Style.space(16)
                color: root.hoverFill
                radius: Style.cornerRadius
                borderSpec: Border.controlSpec("normal", root.foreground, Commons.Color.accent)

                Text {
                  id: fpText
                  anchors.left: parent.left
                  anchors.right: parent.right
                  anchors.verticalCenter: parent.verticalCenter
                  anchors.margins: Style.space(8)
                  textFormat: Text.PlainText
                  text: Model.wrapFingerprint(circle.addPendingHost ? circle.addPendingHost.fingerprint : "")
                  color: root.foreground
                  font.family: Style.font.family
                  font.pixelSize: Style.font.caption
                  wrapMode: Text.NoWrap
                }

                MouseArea {
                  id: fpMouse
                  anchors.fill: parent
                  hoverEnabled: true
                  cursorShape: Qt.PointingHandCursor
                  onClicked: {
                    if (circle.addPendingHost && circle.addPendingHost.fingerprint) {
                      circle.copyText(circle.addPendingHost.fingerprint, Commons.I18n.t("circle.fingerprintCopiedLabel"))
                    }
                  }
                }

                PanelToolTip {
                  visible: fpMouse.containsMouse
                  text: Commons.I18n.t("circle.copyFingerprint")
                  fontFamily: root.fontFamily
                }
              }

              Text {
                textFormat: Text.PlainText
                visible: parent.keyChanged
                width: parent.width
                text: Commons.I18n.t("circle.hostKeyChangedHint")
                color: root.urgent
                font.family: root.fontFamily
                font.pixelSize: Style.font.caption
                wrapMode: Text.WordWrap
              }

              RowLayout {
                width: parent.width
                spacing: Style.space(8)

                Button {
                  text: Commons.I18n.t("circle.cancel")
                  bordered: true
                  hasCursor: root.cursorActive && root.focusSection === "confirm" && root.confirmButtonIndex === 0
                  foreground: root.foreground
                  fontFamily: root.fontFamily
                  onHovered: function(on) {
                    if (on) {
                      root.cursorActive = true
                      root.focusSection = "confirm"
                      root.confirmButtonIndex = 0
                    }
                  }
                  onClicked: root.handleEscape()
                }

                Item { Layout.fillWidth: true }

                Button {
                  visible: !parent.parent.keyChanged
                  text: Commons.I18n.t("circle.trustAndAdd")
                  selected: true
                  bordered: true
                  hasCursor: root.cursorActive && root.focusSection === "confirm" && root.confirmButtonIndex === 1
                  foreground: root.foreground
                  accent: Commons.Color.accent
                  fontFamily: root.fontFamily
                  onHovered: function(on) {
                    if (on) {
                      root.cursorActive = true
                      root.focusSection = "confirm"
                      root.confirmButtonIndex = 1
                    }
                  }
                  onClicked: circle.confirmAddPendingHost()
                }
              }
            }
          }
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

      // 8px status dot: filled accent = online, hollow = excluded from sync, dim = offline, urgent = attention.
      Rectangle {
        width: Style.space(8)
        height: width
        radius: width / 2
        Layout.alignment: Qt.AlignVCenter
        color: {
          if (!peer) return root.dim
          if (peer.attention) return root.urgent
          if (!peer.hasSync) return "transparent"
          if (peer.online) return Commons.Color.accent
          return root.dim
        }
        opacity: peer && !peer.online && !peer.attention && peer.hasSync ? 0.4 : 1.0
        border.width: peer && !peer.hasSync && !peer.attention ? 1.5 : 0
        border.color: peer && peer.online ? Commons.Color.accent : root.dim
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
        text: Model.peerMetaText(peer, circle.syncEnabled, circle.syncState, Commons.I18n.t)
        color: peer && peer.attention ? root.urgent : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.caption
        elide: Text.ElideRight
        Layout.maximumWidth: Style.space(175)
        Layout.alignment: Qt.AlignVCenter
      }

      // Hover / selected inline action buttons
      Row {
        visible: peerRow.isHot && !peerRow.isArmed
        spacing: Style.space(4)
        Layout.alignment: Qt.AlignVCenter

        PanelActionButton {
          iconText: peer && peer.hasSync ? "󰓦" : "󰓨"
          tooltipText: peer && peer.hasSync
            ? Commons.I18n.t("circle.excludeFromSync")
            : Commons.I18n.t("circle.includeInSync")
          foreground: peer && peer.hasSync ? Commons.Color.accent : root.dim
          fontFamily: root.fontFamily
          enabled: !circle.busy
          onClicked: circle.togglePeerSync(peerRow.peer)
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

    readonly property bool isThisProbing: root.isProbing && candidate && circle.addTarget === candidate.target
    readonly property bool isThisError: !root.isProbing && circle.addError !== "" && circle.addTargetSource === "tailscale" && candidate && circle.addTarget === candidate.target
    readonly property bool dimmedByOther: root.isProbing && !isThisProbing

    hasCursor: root.cursorActive && root.focusSection === "candidates" && root.candidateIndex === rowIndex
    foreground: root.foreground
    fill: root.hoverFill
    implicitHeight: Style.space(44)
    opacity: dimmedByOther ? 0.5 : 1.0
    enabled: !dimmedByOther

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: root.isProbing ? Qt.ArrowCursor : Qt.PointingHandCursor
      onEntered: {
        root.cursorActive = true
        root.focusSection = "candidates"
        root.candidateIndex = candRow.rowIndex
      }
      onClicked: {
        if (!root.isProbing && candRow.candidate) {
          circle.beginAddHost(candRow.candidate.target, "tailscale")
        }
      }
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(8)
      spacing: Style.space(10)

      Rectangle {
        width: Style.space(8)
        height: width
        radius: width / 2
        color: Commons.Color.accent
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
          text: candRow.isThisProbing
            ? (circle.addPhase === "adding" ? Commons.I18n.t("circle.adding") : Commons.I18n.t("circle.probing"))
            : (candRow.isThisError ? circle.addError : (candidate ? candidate.ip : ""))
          color: candRow.isThisError ? root.urgent : root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
          Layout.fillWidth: true
        }
      }

      Button {
        text: candRow.isThisProbing
          ? "…"
          : (candRow.isThisError ? Commons.I18n.t("circle.retry") : Commons.I18n.t("circle.addAction"))
        bordered: true
        enabled: !root.isProbing
        foreground: root.foreground
        fontFamily: root.fontFamily
        fontSize: Style.font.caption
        horizontalPadding: Style.space(8)
        verticalPadding: Style.space(3)
        Layout.alignment: Qt.AlignVCenter
        onClicked: {
          if (candRow.candidate) circle.beginAddHost(candRow.candidate.target, "tailscale")
        }
      }
    }
  }
}
