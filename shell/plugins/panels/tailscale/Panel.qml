import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Panel {
  id: root
  moduleName: "omarchy.tailscale"
  ipcTarget: "omarchy.tailscale"
  manageIpc: false

  // Items inside the panel's lazily built content, null until it first
  // opens. Code inside the content reaches its own ids directly.
  readonly property Item hero: panel.loadedContent ? panel.loadedContent.hero : null
  readonly property Item accountFlick: panel.loadedContent ? panel.loadedContent.accountFlick : null
  readonly property var accountRepeater: panel.loadedContent ? panel.loadedContent.accountRepeater : null
  readonly property var exitNodeList: panel.loadedContent ? panel.loadedContent.exitNodeList : null
  readonly property Item mullvadSearch: panel.loadedContent ? panel.loadedContent.mullvadSearch : null
  readonly property var mullvadRegionList: panel.loadedContent ? panel.loadedContent.mullvadRegionList : null
  readonly property Item peerSearch: panel.loadedContent ? panel.loadedContent.peerSearch : null
  readonly property Item peerList: panel.loadedContent ? panel.loadedContent.peerList : null
  readonly property var sharedCopyPopup: panel.loadedContent ? panel.loadedContent.sharedCopyPopup : null

  property string focusSection: "header"
  property int headerIndex: 0
  property int accountIndex: 0
  property int peerIndex: 0
  property int exitNodeIndex: 0
  property int mullvadRegionIndex: 0
  property bool cursorActive: false
  // Where along its line the cursor is, as in the agent panel: up and down
  // change lines, left and right step through the line's stops, and only the
  // stop the cursor is on is lit.
  property string keyStopName: "row"
  property bool copyMenuOpen: false
  property bool mullvadPickerOpen: false
  property string mullvadQuery: ""
  // The connection currently showing its inline rename field, by profile id.
  property string editingAccountId: ""
  // The draft lives at panel level so a row rebuilt by an accounts refresh
  // can put the same text back into its replacement's editor.
  property string editingDraft: ""

  function accountIdExists(id) {
    for (var i = 0; i < tailscale.accounts.length; i++) {
      if (String(tailscale.accounts[i].id || "") === String(id || "")) return true
    }
    return false
  }
  property int phraseIndex: 0
  readonly property var activePhrases: [
    Commons.I18n.t("tailscale.phrase1"),
    Commons.I18n.t("tailscale.phrase2"),
    Commons.I18n.t("tailscale.phrase3"),
    Commons.I18n.t("tailscale.phrase4"),
    Commons.I18n.t("tailscale.phrase5"),
    Commons.I18n.t("tailscale.phrase6"),
    Commons.I18n.t("tailscale.phrase7"),
    Commons.I18n.t("tailscale.phrase8"),
    Commons.I18n.t("tailscale.phrase9"),
    Commons.I18n.t("tailscale.phrase10")
  ]
  readonly property string heroPhraseText: activePhrases[phraseIndex % activePhrases.length]

  readonly property color foreground: bar ? bar.foreground : Commons.Color.foreground
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.55)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property bool showConnections: tailscale.installed
  readonly property bool showAccounts: tailscale.connections.length > 0
  readonly property bool showPeers: tailscale.machinesShown && !mullvadPickerOpen && filteredPeers.length > 0
  readonly property var recentMullvadRegions: settings.recentMullvadRegions instanceof Array ? settings.recentMullvadRegions : (settings.recentMullvadCountries instanceof Array ? settings.recentMullvadCountries : [])
  readonly property var recentMullvadExitNodes: recentMullvadNodes()
  readonly property var exitNodes: displayExitNodes()
  readonly property bool showExitNodes: tailscale.active && (exitNodes.length > 0 || tailscale.mullvadRegions.length > 0)
  readonly property var filteredMullvadRegions: filteredMullvadRegionNodes()
  // Only claim the header cursor when the switch is actually on screen —
  // "header" stays navigable, but an absent CLI leaves nothing to highlight.
  readonly property bool headerHasCursor: cursorActive && focusSection === "header" && tailscale.installed
  readonly property color iconColor: tailscale.active ? foreground : dim
  readonly property string toggleHint: tailscale.active ? Commons.I18n.t("tailscale.turnOff") : (tailscale.needsLogin ? Commons.I18n.t("tailscale.authorizeDevice") : Commons.I18n.t("tailscale.turnOn"))
  readonly property color barIconColor: tailscale.active ? barForeground : Qt.darker(barForeground, 1.55)
  readonly property color hoverFill: bar ? Style.hoverFillFor(bar.foreground, Commons.Color.accent) : "transparent"
  readonly property color selectedFill: bar ? Style.selectedFillFor(bar.foreground, Commons.Color.accent) : "transparent"

  // Large tailnets: the machine list renders through a virtualized
  // ListView over this filtered view instead of one eager row per peer.
  property string peerQuery: ""
  // The search field stays out of the way until / or the header's button.
  property bool searchOpen: false

  function openSearch() {
    searchOpen = true
    Qt.callLater(function() { if (peerSearch) peerSearch.forceActiveFocus() })
  }

  function toggleSearch() {
    if (!searchOpen) {
      openSearch()
      return
    }
    searchOpen = false
    if (panel.loadedContent) panel.loadedContent.forceActiveFocus()
  }
  readonly property var filteredPeers: {
    var query = peerQuery.trim().toLowerCase()
    if (query === "") return tailscale.machines
    var result = []
    for (var i = 0; i < tailscale.machines.length; i++) {
      var p = tailscale.machines[i]
      var ip = p.TailscaleIPs && p.TailscaleIPs.length > 0 ? String(p.TailscaleIPs[0]) : ""
      var hay = (String(p.DisplayName || "") + " " + String(p.DNSName || "") + " " + ip).toLowerCase()
      if (hay.indexOf(query) !== -1) result.push(p)
    }
    return result
  }

  // One shared copy menu for whichever row summoned it, instead of a Popup
  // instantiated inside every machine row.
  property var copyPeer: null
  property int copyIndex: 0
  readonly property var copyOptions: copyOptionsFor(copyPeer)

  function copyOptionsFor(peer) {
    var options = []
    if (!peer) return options
    // A bridged machine is reached by its ssh name, and in the browser by its
    // name in the tailnet's own domain, when it has one, or its ts.net name.
    if (peer.Bridge) {
      var names = [peer.HostName, peer.DNSName, peer.WebName, peer.TailnetName]
      for (var i = 0; i < names.length; i++)
        if (names[i]) options.push({ kind: "text", label: String(names[i]) })
      return options
    }
    var name = String(peer.DisplayName || peer.HostName || "")
    var dns = String(peer.DNSName || "")
    var ipv6 = peer.TailscaleIPv6 && peer.TailscaleIPv6.length > 0 ? String(peer.TailscaleIPv6[0] || "") : ""
    var ip = peer.TailscaleIPs && peer.TailscaleIPs.length > 0 ? String(peer.TailscaleIPs[0]) : ""
    if (name !== "") options.push({ kind: "name", label: name })
    if (dns !== "") options.push({ kind: "dns", label: dns })
    if (ipv6 !== "") options.push({ kind: "ipv6", label: ipv6 })
    if (ip !== "") options.push({ kind: "ip", label: ip })
    return options
  }

  function clampCopyIndex() {
    copyIndex = Math.max(0, Math.min(copyIndex, copyOptions.length - 1))
  }

  function moveCopyCursor(delta) {
    if (copyOptions.length === 0) return
    copyIndex = Math.max(0, Math.min(copyOptions.length - 1, copyIndex + delta))
  }

  function copyOption(option) {
    var peer = copyPeer
    var kind = option ? String(option.kind || "") : ""
    if (peer) {
      if (kind === "text") tailscale.copyToClipboard(option.label, option.label)
      else if (kind === "name") tailscale.copyPeerName(peer)
      else if (kind === "dns") tailscale.copyPeerDnsName(peer)
      else if (kind === "ipv6") {
        var ipv6 = peer.TailscaleIPv6 && peer.TailscaleIPv6.length > 0 ? String(peer.TailscaleIPv6[0] || "") : ""
        tailscale.copyToClipboard(ipv6, String(peer.DisplayName || peer.HostName || "") + " IPv6")
      } else if (kind === "ip") tailscale.copyPeerIp(peer)
    }
    if (sharedCopyPopup) sharedCopyPopup.close()
  }

  function copyCurrentOption() {
    // No highlighted choice after a pointer leave: Enter waits for the
    // keyboard cursor to pick one.
    if (copyIndex < 0) return
    clampCopyIndex()
    if (copyOptions.length === 0) return
    copyOption(copyOptions[copyIndex])
  }

  function openCopyMenuFor(peer, row) {
    if (!peer || !peerList || !sharedCopyPopup || copyOptionsFor(peer).length === 0) return
    // The popup is shared across rows, so a cursor position left over from
    // another machine's menu must not carry into this one.
    if (!copyPeer || String(copyPeer.id || "") !== String(peer.id || "")) copyIndex = 0
    copyPeer = peer
    clampCopyIndex()
    var anchor = row || peerList
    var point = anchor.mapToItem(peerList, 0, anchor.height)
    // Opens toward the row, from whichever end its copy button sits at.
    var x = peerList.LayoutMirroring.enabled ? point.x : point.x + anchor.width - sharedCopyPopup.width
    sharedCopyPopup.x = Math.max(0, Math.min(peerList.width - sharedCopyPopup.width, x))
    sharedCopyPopup.y = point.y + Style.space(4)
    sharedCopyPopup.open()
  }

  function selectedPeer() {
    if (filteredPeers.length === 0) return null
    return filteredPeers[Math.max(0, Math.min(peerIndex, filteredPeers.length - 1))]
  }

  function selectedExitNode() {
    if (exitNodes.length === 0) return null
    return exitNodes[Math.max(0, Math.min(exitNodeIndex, exitNodes.length - 1))]
  }

  function selectedMullvadRegion() {
    if (filteredMullvadRegions.length === 0) return null
    return filteredMullvadRegions[Math.max(0, Math.min(mullvadRegionIndex, filteredMullvadRegions.length - 1))]
  }

  function displayExitNodes() {
    var nodes = []
    for (var i = 0; i < tailscale.tailnetExitNodes.length; i++) nodes.push(tailscale.tailnetExitNodes[i])
    for (var j = 0; j < recentMullvadExitNodes.length; j++) nodes.push(recentMullvadExitNodes[j])
    if (tailscale.mullvadRegions.length > 0) nodes.push({ id: "mullvad:add", AddMullvad: true, DisplayName: Commons.I18n.t("tailscale.chooseMullvadRegion") })
    return nodes
  }

  function recentMullvadNodes() {
    var nodes = []
    var seen = {}
    for (var a = 0; a < tailscale.mullvadRegions.length && nodes.length < 5; a++) {
      var active = tailscale.mullvadRegions[a]
      var activeKey = mullvadRegionKey(active)
      if (active.ExitNode === true && activeKey !== "" && !seen[activeKey]) {
        nodes.push(active)
        seen[activeKey] = true
      }
    }
    for (var i = 0; i < recentMullvadRegions.length && nodes.length < 5; i++) {
      var region = String(recentMullvadRegions[i] || "")
      if (region === "" || seen[region]) continue
      var node = mullvadRegionNode(region)
      if (node) {
        nodes.push(node)
        seen[region] = true
      }
    }
    return nodes
  }

  function mullvadRegionKey(node) {
    if (!node) return ""
    var country = String(node.Country || "")
    var city = String(node.City || "")
    if (country === "" || city === "") return ""
    return country + "\n" + city
  }

  function mullvadRegionNode(region) {
    for (var i = 0; i < tailscale.mullvadRegions.length; i++) {
      var node = tailscale.mullvadRegions[i]
      if (mullvadRegionKey(node) === String(region || "")) return node
      if (String(node.Country || "") === String(region || "")) return node
    }
    return null
  }

  function filteredMullvadRegionNodes() {
    var query = String(mullvadQuery || "").trim().toLowerCase()
    var result = []
    for (var i = 0; i < tailscale.mullvadRegions.length; i++) {
      var node = tailscale.mullvadRegions[i]
      var label = (String(node.City || "") + " " + String(node.Country || "")).toLowerCase()
      if (query === "" || label.indexOf(query) !== -1) result.push(node)
    }
    return result
  }

  function mullvadRegionTitle(peer) {
    if (!peer) return Commons.I18n.t("tailscale.unknown")
    var city = String(peer.City || "").trim()
    var country = String(peer.Country || "").trim()
    if (city === "" || city === "Any") return country || String(peer.DisplayName || Commons.I18n.t("tailscale.unknown"))
    return city
  }

  function mullvadRegionSubtitle(peer) {
    if (!peer) return ""
    return String(peer.Country || "").trim()
  }

  function persistRecentMullvad(region) {
    var name = String(region || "")
    if (name === "") return
    var next = [name]
    for (var i = 0; i < recentMullvadRegions.length && next.length < 5; i++) {
      var existing = String(recentMullvadRegions[i] || "")
      if (existing !== "" && existing !== name && next.indexOf(existing) === -1) next.push(existing)
    }
    if (!root.bar || !root.bar.shell || typeof root.bar.shell.updateEntryInline !== "function") return
    var entry = { id: root.moduleName }
    for (var key in settings) if (key !== "id") entry[key] = settings[key]
    entry.recentMullvadRegions = next
    root.bar.shell.updateEntryInline(root.moduleName, entry)
  }

  function chooseExitNode(peer) {
    if (!peer) return
    if (peer.AddMullvad === true) {
      mullvadPickerOpen = !mullvadPickerOpen
      mullvadRegionIndex = 0
      if (mullvadPickerOpen) Qt.callLater(function() { if (mullvadSearch) mullvadSearch.forceActiveFocus() })
      return
    }
    if (peer.Mullvad === true) persistRecentMullvad(mullvadRegionKey(peer))
    tailscale.setExitNode(peer)
    mullvadPickerOpen = false
  }

  function selectedAccount() {
    if (tailscale.connections.length === 0) return null
    return tailscale.connections[Math.max(0, Math.min(accountIndex, tailscale.connections.length - 1))]
  }

  function navSections() {
    var sections = []
    if (tailscale.installed) sections.push("header")
    if (showConnections) sections.push("addAccount")
    if (tailscale.accountsAccessDenied) sections.push("auth")
    if (showAccounts) sections.push("accounts")
    if (showExitNodes) sections.push("exitNodes")
    if (showSearchToggle) sections.push("search")
    if (showPeers) sections.push("peers")
    return sections
  }

  readonly property bool showSearchToggle: tailscale.installed && tailscale.machinesShown && !mullvadPickerOpen && tailscale.machines.length > 0

  // Bridging the tailnet Tailscale is already on would do nothing.
  function bridgeButtonShown(account) {
    return !!account && String(account.tailnet || "") !== "" && (account.selected !== true || tailscale.bridgeFor(account) !== null)
  }

  // A line's stops, left to right. A connection is the row itself (switch to
  // it), then its buttons; a bridge-only row has only its stop-bridging button;
  // a machine is just its buttons.
  function lineStops(section, index) {
    if (section === "addAccount") return ["addBridge", "addAccount"]
    if (section === "accounts") {
      var account = tailscale.connections[index]
      if (account && account.bridgeOnly === true) return ["bridge"]
      var stops = ["row"]
      if (bridgeButtonShown(account)) stops.push("bridge")
      stops.push("rename")
      return stops
    }
    if (section === "peers") return tailscale.canSendFiles(filteredPeers[index]) ? ["send", "copy"] : ["copy"]
    return ["row"]
  }

  // Arriving on a line lands on what Enter did before there were stops:
  // switching to a connection, the copy menu for a machine.
  function landingStop(section) {
    if (section === "addAccount") return "addAccount"
    return section === "peers" ? "copy" : "row"
  }

  function lineIndex(section) {
    return section === "accounts" ? accountIndex : (section === "peers" ? peerIndex : 0)
  }

  readonly property string keyStop: {
    var stops = lineStops(focusSection, lineIndex(focusSection))
    return stops.indexOf(keyStopName) >= 0 ? keyStopName : stops[0]
  }

  function hasStop(section, index, stop) {
    return cursorActive && focusSection === section && lineIndex(section) === index && keyStop === stop
  }

  function ensureCursor() {
    if (headerIndex < 0) headerIndex = 0
    if (headerIndex > 0) headerIndex = 0
    if (accountIndex >= tailscale.connections.length) accountIndex = Math.max(0, tailscale.connections.length - 1)
    if (peerIndex >= filteredPeers.length) peerIndex = Math.max(0, filteredPeers.length - 1)
    if (exitNodeIndex >= exitNodes.length) exitNodeIndex = Math.max(0, exitNodes.length - 1)
    if (mullvadRegionIndex >= filteredMullvadRegions.length) mullvadRegionIndex = Math.max(0, filteredMullvadRegions.length - 1)
    var sections = navSections()
    if (sections.indexOf(focusSection) === -1) focusSection = sections.length > 0 ? sections[0] : "header"
  }

  function moveCursor(dx, dy) {
    cursorActive = true
    ensureCursor()
    if (dx !== 0 && dy === 0) {
      var stops = lineStops(focusSection, lineIndex(focusSection))
      keyStopName = stops[Math.max(0, Math.min(stops.indexOf(keyStop) + dx, stops.length - 1))]
      return
    }
    if (dy !== 0) {
      var sections = navSections()
      var si = sections.indexOf(focusSection)
      if (dy < 0) {
        if (focusSection === "accounts" && accountIndex > 0) accountIndex--
        else if (focusSection === "exitNodes" && exitNodeIndex > 0) exitNodeIndex--
        else if (focusSection === "peers" && peerIndex > 0) peerIndex--
        else if (si > 0) {
          focusSection = sections[si - 1]
          if (focusSection === "accounts") accountIndex = Math.max(0, tailscale.connections.length - 1)
          else if (focusSection === "exitNodes") exitNodeIndex = Math.max(0, exitNodes.length - 1)
          else if (focusSection === "peers") peerIndex = Math.max(0, filteredPeers.length - 1)
        }
      } else {
        if (focusSection === "accounts" && accountIndex < tailscale.connections.length - 1) accountIndex++
        else if (focusSection === "exitNodes" && exitNodeIndex < exitNodes.length - 1) exitNodeIndex++
        else if (focusSection === "peers" && peerIndex < filteredPeers.length - 1) peerIndex++
        else if (si !== -1 && si < sections.length - 1) {
          focusSection = sections[si + 1]
          if (focusSection === "accounts") accountIndex = 0
          else if (focusSection === "exitNodes") exitNodeIndex = 0
          else if (focusSection === "peers") peerIndex = 0
        }
      }
      keyStopName = landingStop(focusSection)
    }
    ensureCursor()
    scrollCursorIntoView()
  }

  function activateCursor() {
    ensureCursor()
    if (focusSection === "header") {
      tailscale.toggleTailscale()
    } else if (focusSection === "addAccount") {
      if (keyStop === "addBridge") tailscale.addBridge()
      else tailscale.addAccount()
    } else if (focusSection === "auth") {
      tailscale.authorizeTailscaleOperator()
    } else if (focusSection === "accounts") {
      var account = selectedAccount()
      if (keyStop === "bridge") tailscale.toggleBridge(account)
      else if (keyStop === "rename") beginAccountRenameAt(accountIndex)
      else if (account && !account.bridgeOnly) tailscale.switchAccount(account.id)
    } else if (focusSection === "search") {
      toggleSearch()
    } else if (focusSection === "peers") {
      if (keyStop === "send") sendPeerFile(selectedPeer())
      else openSelectedPeerCopyMenu()
    } else if (focusSection === "exitNodes") {
      chooseExitNode(selectedExitNode())
    }
  }

  function moveMullvadRegionCursor(delta) {
    if (filteredMullvadRegions.length === 0) return
    cursorActive = true
    mullvadRegionIndex = Math.max(0, Math.min(filteredMullvadRegions.length - 1, mullvadRegionIndex + delta))
    scrollMullvadRegionCursorIntoView()
  }

  function activateMullvadRegionCursor() {
    // No highlighted region after a pointer leave: Enter waits for the
    // keyboard cursor to pick one.
    if (mullvadRegionIndex < 0) return
    var region = selectedMullvadRegion()
    if (region) chooseExitNode(region)
  }

  function scrollCursorIntoView() {
    if (focusSection === "peers" && peerList && filteredPeers.length > 0) {
      peerList.positionViewAtIndex(Math.max(0, Math.min(peerIndex, filteredPeers.length - 1)), ListView.Contain)
      peerList.rememberPosition()
    } else if (focusSection === "exitNodes" && exitNodeList && exitNodes.length > 0) {
      exitNodeList.positionViewAtIndex(Math.max(0, Math.min(exitNodeIndex, exitNodes.length - 1)), ListView.Contain)
    } else if (focusSection === "accounts" && accountFlick && accountRepeater && accountIndex >= 0 && accountIndex < accountRepeater.count) {
      var row = accountRepeater.itemAt(accountIndex)
      if (row) {
        if (row.y < accountFlick.contentY) accountFlick.contentY = row.y
        else if (row.y + row.height > accountFlick.contentY + accountFlick.height) accountFlick.contentY = row.y + row.height - accountFlick.height
      }
    }
  }

  function scrollMullvadRegionCursorIntoView() {
    if (mullvadRegionIndex >= 0 && mullvadRegionList && filteredMullvadRegions.length > 0) {
      mullvadRegionList.positionViewAtIndex(Math.min(mullvadRegionIndex, filteredMullvadRegions.length - 1), ListView.Contain)
    }
  }

  function setPeerCursor(index, stop) {
    cursorActive = true
    focusSection = "peers"
    peerIndex = index
    keyStopName = stop || landingStop("peers")
    scrollCursorIntoView()
  }

  // The file picker takes over from here, so get the panel out of the way.
  function sendPeerFile(peer) {
    if (!tailscale.canSendFiles(peer)) return
    tailscale.sendFile(peer)
    close()
  }

  function openSelectedPeerCopyMenu() {
    if (filteredPeers.length === 0 || !peerList) return
    ensureCursor()
    peerList.positionViewAtIndex(peerIndex, ListView.Contain)
    peerList.rememberPosition()
    openCopyMenuFor(selectedPeer(), peerList.itemAtIndex(peerIndex))
  }

  function setExitNodeCursor(index) {
    cursorActive = true
    focusSection = "exitNodes"
    exitNodeIndex = index
    scrollCursorIntoView()
  }

  function setAccountCursor(index, stop) {
    cursorActive = true
    focusSection = "accounts"
    accountIndex = index
    keyStopName = stop || "row"
  }

  function setSearchCursor() {
    cursorActive = true
    focusSection = "search"
    keyStopName = "row"
  }

  function beginAccountRenameAt(index) {
    var row = accountRepeater ? accountRepeater.itemAt(index) : null
    if (row) row.beginRename()
  }

  function setAddAccountCursor(stop) {
    cursorActive = true
    focusSection = "addAccount"
    keyStopName = stop || "addAccount"
  }

  function setAuthCursor() {
    cursorActive = true
    focusSection = "auth"
  }

  function setHeaderCursor() {
    cursorActive = true
    focusSection = "header"
    headerIndex = 0
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  onOpenedChanged: if (opened) {
    cursorActive = false
    focusSection = "header"
    if (peerList) {
      peerList.rememberedY = 0
      peerList.positionViewAtBeginning()
    }
    tailscale.refresh(false, true)
    Qt.callLater(function() { if (panel.loadedContent) panel.loadedContent.forceActiveFocus() })
  } else {
    // An unfinished rename or picker must not survive the panel: reopening
    // would land on a surprise input box instead of the list.
    editingAccountId = ""
    mullvadPickerOpen = false
    mullvadQuery = ""
    searchOpen = false
    if (peerSearch && peerSearch.text !== "") {
      // A query must not survive the panel: reopening to a silently filtered
      // list looks like machines are missing.
      peerSearch.text = ""
    }
  }
  onAccountIndexChanged: scrollCursorIntoView()
  onPeerIndexChanged: scrollCursorIntoView()
  onExitNodeIndexChanged: scrollCursorIntoView()
  onMullvadRegionIndexChanged: if (mullvadPickerOpen) scrollMullvadRegionCursorIntoView()
  onShowConnectionsChanged: ensureCursor()
  onShowPeersChanged: ensureCursor()
  onFilteredPeersChanged: ensureCursor()
  onShowExitNodesChanged: ensureCursor()
  onFilteredMullvadRegionsChanged: ensureCursor()

  Service {
    id: tailscale
    settings: root.settings
    peersWanted: root.opened
  }

  Connections {
    id: serviceEvents
    target: tailscale
    property string lastAccountId: ""
    function onPeersChanged() { root.ensureCursor() }
    function onBridgesChanged() { root.ensureCursor() }
    function onAccountsChanged() {
      root.ensureCursor()
      // A refresh that removed the connection being renamed closes the
      // editor; one that kept it lets the rebuilt row restore the draft.
      if (root.editingAccountId !== "" && !root.accountIdExists(root.editingAccountId)) {
        root.editingAccountId = ""
        root.editingDraft = ""
      }
    }
    function onAccountsAccessDeniedChanged() { root.ensureCursor() }
    function onSelectedAccountIdChanged() {
      // A remembered scroll position belongs to the tailnet it was scrolled
      // in; restoring it midway into another account's machine list would
      // land the user somewhere they have never been.
      var next = tailscale.selectedAccountId
      // A failed account poll publishes an empty id for the tailnet the user
      // is still on, so compare against the last one actually seen.
      if (next === "" || next === serviceEvents.lastAccountId) return
      serviceEvents.lastAccountId = next
      root.peerIndex = 0
      if (!root.peerList) return
      root.peerList.rememberedY = 0
      root.peerList.positionViewAtBeginning()
    }
  }

  ShellIpc {
    target: root.ipcTarget
    function open(): void { root.open() }
    function close(): void { root.close() }
    function show(): void { root.open() }
    function hide(): void { root.close() }
    function toggle(): void { root.toggle() }
    function refresh(): string { tailscale.refresh(false, true); return "ok" }
    function up(): string { tailscale.loginOrUp(); return "ok" }
    function down(): string { tailscale.down(); return "ok" }
    function toggleTailscale(): string { tailscale.toggleTailscale(); return "ok" }
    function status(): string { return tailscale.statusText }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    iconComponent: Component {
      Item {
        TailscaleIcon {
          x: (parent.width - width) / 2
          y: (parent.height - height) / 2
          iconSize: button.iconSize
          color: root.barIconColor
          badgeColor: root.urgent
          crossed: !tailscale.active && !tailscale.needsLogin
          warning: tailscale.needsLogin
        }
      }
    }
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.RightButton) tailscale.toggleTailscale()
      else if (buttonCode === Qt.MiddleButton) tailscale.refresh(false, true)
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
      property alias hero: hero
      property alias accountFlick: accountFlick
      property alias accountRepeater: accountRepeater
      property alias exitNodeList: exitNodeList
      property alias mullvadSearch: mullvadSearch
      property alias mullvadRegionList: mullvadRegionList
      property alias peerSearch: peerSearch
      property alias peerList: peerList
      property alias sharedCopyPopup: sharedCopyPopup
      implicitHeight: column.implicitHeight
      anchors.fill: parent
      blocked: root.copyMenuOpen
      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) { root.cursorActive = true; return }
        root.moveCursor(dx, dy)
      }
      onActivateRequested: if (root.cursorActive) root.activateCursor()
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if (t === "t" || t === "T") tailscale.toggleTailscale()
        else if (t === "a" || t === "A") tailscale.addAccount()
        else if (t === "c" || t === "C") tailscale.copyPeerIp(root.selectedPeer())
        else if (t === "n" || t === "N") tailscale.copyPeerName(root.selectedPeer())
        else if (t === "d" || t === "D") tailscale.copyPeerDnsName(root.selectedPeer())
        else if (t === "s" || t === "S") root.sendPeerFile(root.selectedPeer())
        else if (t === "/" && tailscale.machines.length > 0) root.openSearch()
        else if ((t === "r" || t === "R") && root.focusSection === "accounts") root.beginAccountRenameAt(root.accountIndex)
        else if (t === "b" || t === "B") {
          if (root.focusSection === "accounts" && root.bridgeButtonShown(root.selectedAccount())) tailscale.toggleBridge(root.selectedAccount())
          else tailscale.addBridge()
        }
      }

      ColumnLayout {
        id: column
        anchors.fill: parent
        spacing: Style.space(12)

        Item {
          id: header
          Layout.fillWidth: true
          implicitHeight: hero.implicitHeight
          // Exposed for the hero's trailingControl, whose `root` resolves to
          // PanelHero (not this Panel) — reach panel state via `header`.
          readonly property bool ringVisible: root.headerHasCursor
          function focusHero() { root.setHeaderCursor() }
          function releaseHero() { root.cursorActive = false }

          PanelHero {
            id: hero
            width: parent.width
            title: tailscale.installed ? (tailscale.selfName || "Tailscale") : "Tailscale"
            meta: tailscale.active ? root.heroPhraseText : Commons.I18n.t("tailscale.disconnectedMeta")
            foreground: root.foreground
            fontFamily: root.fontFamily
            iconOpacity: tailscale.active ? 1.0 : 0.5
            // Status only — the switch owns toggling, mouse and keyboard alike.
            iconComponent: Component {
              TailscaleIcon {
                iconSize: Style.font.display
                color: root.iconColor
                badgeColor: root.urgent
                crossed: !tailscale.active && !tailscale.needsLogin
                warning: tailscale.needsLogin
              }
            }

            // Compact on/off switch on the trailing edge of the hero, and the
            // header's only cursor target. The service already flips `active`
            // optimistically, so the knob throws the instant you click it.
            trailingControl: Component {
              ToggleSwitch {
                id: powerSwitch
                visible: tailscale.installed
                checked: tailscale.active
                busy: tailscale.busy
                hasCursor: header.ringVisible
                foreground: hero.foreground
                onHovered: function(on) {
                  Cursor.applyHover(on, powerSwitch.hasCursor, function() {
                    header.focusHero()
                  }, function() { header.releaseHero() })
                }
                onToggled: tailscale.toggleTailscale()

                PanelToolTip {
                  visible: powerSwitch.containsMouse
                  text: root.toggleHint
                  fontFamily: hero.fontFamily
                }
              }
            }
          }
        }

        Text {
          textFormat: Text.PlainText
          visible: tailscale.actionStatus !== "" || tailscale.lastError !== ""
          Layout.fillWidth: true
          text: tailscale.actionStatus !== "" ? tailscale.actionStatus : tailscale.lastError
          color: tailscale.lastError !== "" && tailscale.actionStatus === "" ? root.urgent : root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          wrapMode: Text.WordWrap
        }

        CursorSurface {
          visible: !tailscale.installed
          Layout.fillWidth: true
          implicitHeight: missingText.implicitHeight + Style.spacing.rowPaddingX
          foreground: root.foreground

          Text {
            id: missingText
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: Style.space(12)
            text: Commons.I18n.t("tailscale.notInstalled")
            textFormat: Text.PlainText
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.body
            wrapMode: Text.WordWrap
          }
        }

        PanelSeparator {
          visible: root.showConnections
          Layout.fillWidth: true
          foreground: root.foreground
        }

        Column {
          visible: root.showConnections
          Layout.fillWidth: true
          spacing: Style.space(10)

          Item {
            width: parent.width
            implicitHeight: Math.max(connectionsHeader.implicitHeight, addAccountButton.implicitHeight)

            PanelSectionHeader {
              id: connectionsHeader
              text: Commons.I18n.t("tailscale.connections")
              foreground: root.foreground
              fontFamily: root.fontFamily
              anchors.left: parent.left
              anchors.verticalCenter: parent.verticalCenter
            }

            Row {
              anchors.right: parent.right
              anchors.rightMargin: Style.space(6)
              anchors.verticalCenter: parent.verticalCenter
              spacing: Style.space(6)

              PanelActionButton {
                id: addBridgeButton
                iconText: "󰌘"
                tooltipText: Commons.I18n.t("tailscale.addBridge")
                foreground: root.foreground
                fontFamily: root.fontFamily
                outlined: true
                hasCursor: root.hasStop("addAccount", 0, "addBridge")
                enabled: !tailscale.addingBridge && tailscale.bridgePendingTailnet === ""
                onHovered: function(on) {
                  Cursor.applyHover(on, addBridgeButton.hasCursor, function() {
                    root.setAddAccountCursor("addBridge")
                  }, function() { root.cursorActive = false })
                }
                onClicked: tailscale.addBridge()
              }

              PanelActionButton {
                id: addAccountButton
                iconText: "󰐕"
                tooltipText: Commons.I18n.t("tailscale.addAccount")
                foreground: root.foreground
                fontFamily: root.fontFamily
                outlined: true
                hasCursor: root.hasStop("addAccount", 0, "addAccount")
                enabled: !tailscale.accountActionBusy
                onHovered: function(on) {
                  Cursor.applyHover(on, addAccountButton.hasCursor, function() {
                    root.setAddAccountCursor("addAccount")
                  }, function() { root.cursorActive = false })
                }
                onClicked: tailscale.addAccount()
              }
            }
          }

          Flickable {
            id: accountFlick
            visible: tailscale.accountsAccessDenied || tailscale.connections.length > 0
            width: parent.width
            height: Math.min(contentHeight, Style.space(160))
            contentWidth: width
            contentHeight: accountColumn.implicitHeight
            clip: true
            boundsBehavior: Flickable.StopAtBounds
            flickableDirection: Flickable.VerticalFlick
            interactive: contentHeight > height
            ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

            Column {
              id: accountColumn
              width: parent.width
              spacing: Style.space(6)

              AuthRow {
                visible: tailscale.accountsAccessDenied
                width: parent.width
              }

              Repeater {
                id: accountRepeater
                model: tailscale.connections
                AccountRow {
                  required property var modelData
                  required property int index
                  width: parent.width
                  account: modelData
                  rowIndex: index
                }
              }
            }
          }
        }

        PanelSeparator {
          visible: root.showExitNodes
          Layout.fillWidth: true
          foreground: root.foreground
        }

        ColumnLayout {
          visible: root.showExitNodes
          Layout.fillWidth: true
          Layout.fillHeight: root.mullvadPickerOpen
          spacing: Style.space(10)

          PanelSectionHeader {
            text: Commons.I18n.t("tailscale.exitNodes")
            foreground: root.foreground
            fontFamily: root.fontFamily
          }

          ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: root.mullvadPickerOpen
            spacing: Style.space(6)

            ListView {
              id: exitNodeList
              Layout.fillWidth: true
              Layout.preferredHeight: Math.min(contentHeight, Style.space(180))
              Layout.maximumHeight: Math.min(contentHeight, Style.space(180))
              clip: true
              spacing: Style.space(6)
              model: root.exitNodes
              boundsBehavior: Flickable.StopAtBounds
              flickableDirection: Flickable.VerticalFlick
              interactive: contentHeight > height
              ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

              delegate: ExitNodeRow {
                required property var modelData
                required property int index
                width: exitNodeList.width
                peer: modelData
                rowIndex: index
              }
            }

            ColumnLayout {
              visible: root.mullvadPickerOpen
              Layout.fillWidth: true
              Layout.fillHeight: true
              spacing: Style.space(6)

              TextField {
                id: mullvadSearch
                Layout.fillWidth: true
                foreground: root.foreground
                placeholderText: Commons.I18n.t("tailscale.searchRegions")
                text: root.mullvadQuery
                onTextChanged: {
                  root.mullvadQuery = text
                  root.mullvadRegionIndex = 0
                }
                onAccepted: {
                  root.activateMullvadRegionCursor()
                }
                Keys.onPressed: function(event) {
                  if (event.key === Qt.Key_Down) {
                    root.moveMullvadRegionCursor(1)
                    event.accepted = true
                    return
                  }
                  if (event.key === Qt.Key_Up) {
                    root.moveMullvadRegionCursor(-1)
                    event.accepted = true
                    return
                  }
                  if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                    root.activateMullvadRegionCursor()
                    event.accepted = true
                    return
                  }
                  if (event.key === Qt.Key_Escape) {
                    root.mullvadPickerOpen = false
                    keyCatcher.forceActiveFocus()
                    event.accepted = true
                  }
                }
              }

              Text {
                visible: root.filteredMullvadRegions.length === 0
                Layout.fillWidth: true
                text: Commons.I18n.t("tailscale.noRegions")
                textFormat: Text.PlainText
                color: root.dim
                font.family: root.fontFamily
                font.pixelSize: Style.font.bodySmall
                horizontalAlignment: Text.AlignHCenter
              }

              ListView {
                id: mullvadRegionList
                visible: root.filteredMullvadRegions.length > 0
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredHeight: Math.min(contentHeight, Style.space(260))
                Layout.maximumHeight: Math.min(contentHeight, Style.space(260))
                clip: true
                spacing: Style.space(6)
                model: root.filteredMullvadRegions
                boundsBehavior: Flickable.StopAtBounds
                flickableDirection: Flickable.VerticalFlick
                interactive: contentHeight > height
                ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

                delegate: MullvadRegionRow {
                  required property var modelData
                  required property int index
                  width: mullvadRegionList.width
                  peer: modelData
                  rowIndex: index
                }
              }
            }
          }
        }

        PanelSeparator {
          visible: tailscale.installed && tailscale.machinesShown && !root.mullvadPickerOpen
          Layout.fillWidth: true
          foreground: root.foreground
        }

        ColumnLayout {
          visible: tailscale.installed && tailscale.machinesShown && !root.mullvadPickerOpen
          Layout.fillWidth: true
          Layout.fillHeight: root.showPeers
          spacing: Style.space(10)

          Item {
            Layout.fillWidth: true
            implicitHeight: Math.max(machinesHeader.implicitHeight, searchToggle.implicitHeight)

            PanelSectionHeader {
              id: machinesHeader
              anchors.left: parent.left
              anchors.verticalCenter: parent.verticalCenter
              text: {
                if (tailscale.machines.length === 0) return Commons.I18n.t("tailscale.machines")
                var total = Commons.I18n.formatNumber(tailscale.machines.length)
                if (root.peerQuery.trim() === "") return Commons.I18n.t("tailscale.machinesCount").arg(total)
                return Commons.I18n.t("tailscale.machinesFiltered").arg(Commons.I18n.formatNumber(root.filteredPeers.length)).arg(total)
              }
              foreground: root.foreground
              fontFamily: root.fontFamily
            }

            PanelActionButton {
              id: searchToggle
              visible: tailscale.machines.length > 0
              anchors.right: parent.right
              anchors.rightMargin: Style.space(6)
              anchors.verticalCenter: parent.verticalCenter
              iconText: "󰍉"
              tooltipText: Commons.I18n.t("tailscale.searchMachines")
              foreground: root.foreground
              fontFamily: root.fontFamily
              outlined: true
              hasCursor: root.cursorActive && root.focusSection === "search"
              onHovered: function(on) {
                Cursor.applyHover(on, searchToggle.hasCursor, function() {
                  root.setSearchCursor()
                }, function() { root.cursorActive = false })
              }
              onClicked: root.toggleSearch()
            }
          }

          TextField {
            id: peerSearch
            visible: root.searchOpen
            Layout.fillWidth: true
            foreground: root.foreground
            placeholderText: Commons.I18n.t("tailscale.searchMachines")
            // The field can disappear (account switch to a small tailnet)
            // while a query is typed; a filter with no visible box and no
            // `/` shortcut to clear it would look like missing machines.
            onVisibleChanged: if (!visible && text !== "") text = ""
            onTextChanged: {
              root.peerQuery = text
              root.peerIndex = 0
              peerList.rememberedY = 0
              peerList.positionViewAtBeginning()
            }
            onAccepted: {
              root.setPeerCursor(0)
              keyCatcher.forceActiveFocus()
            }
            Keys.onPressed: function(event) {
              if (event.key === Qt.Key_Down) {
                root.setPeerCursor(0)
                keyCatcher.forceActiveFocus()
                event.accepted = true
                return
              }
              if (event.key === Qt.Key_Up) {
                // Unhandled Up propagates past the field and moves the
                // panel's section cursor out from under the query.
                keyCatcher.forceActiveFocus()
                event.accepted = true
                return
              }
              if (event.key === Qt.Key_Escape) {
                if (peerSearch.text !== "") peerSearch.text = ""
                else root.toggleSearch()
                event.accepted = true
              }
            }
          }

          Text {
            // Only claim an empty tailnet once a full peer fetch has
            // answered; before that the panel is simply still loading.
            visible: tailscale.installed && tailscale.machinesShown && tailscale.peersLoaded && tailscale.machines.length === 0
            Layout.fillWidth: true
            text: Commons.I18n.t("tailscale.noMachines")
            textFormat: Text.PlainText
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.body
            horizontalAlignment: Text.AlignHCenter
          }

          Text {
            visible: tailscale.installed && tailscale.machinesShown && !tailscale.peersLoaded && tailscale.machines.length === 0
            Layout.fillWidth: true
            text: Commons.I18n.t("tailscale.loadingMachines")
            textFormat: Text.PlainText
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.body
            horizontalAlignment: Text.AlignHCenter
          }

          Text {
            visible: tailscale.machines.length > 0 && root.filteredPeers.length === 0
            Layout.fillWidth: true
            text: Commons.I18n.t("tailscale.noMatchingMachines")
            textFormat: Text.PlainText
            color: root.dim
            font.family: root.fontFamily
            font.pixelSize: Style.font.bodySmall
            horizontalAlignment: Text.AlignHCenter
          }

          // Virtualized: only the visible slice of the tailnet exists as
          // delegates, and rows are pooled instead of destroyed on refresh.
          ListView {
            id: peerList
            visible: root.showPeers
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredHeight: Math.min(contentHeight, Style.space(300))
            Layout.maximumHeight: Math.min(contentHeight, Style.space(300))
            clip: true
            spacing: Style.space(6)
            model: root.filteredPeers
            reuseItems: true
            boundsBehavior: Flickable.StopAtBounds
            flickableDirection: Flickable.VerticalFlick
            interactive: contentHeight > height
            // Qt resets contentY whenever a JS-array model is reassigned,
            // and any poll where a peer changed publishes a new array — so
            // without this a background refresh scrolls the list to the top
            // under the user's finger. Remember the position the user (or
            // keyboard cursor) chose and put it back; filter changes and
            // panel opens reset it explicitly instead.
            property real rememberedY: 0
            function rememberPosition() { rememberedY = contentY }
            onContentYChanged: if (moving || dragging) rememberedY = contentY
            onModelChanged: contentY = Math.max(0, Math.min(rememberedY, Math.max(0, contentHeight - height)))
            ScrollBar.vertical: ScrollBar {
              policy: ScrollBar.AsNeeded
              onPressedChanged: if (!pressed) peerList.rememberPosition()
            }

            delegate: PeerRow {
              required property var modelData
              required property int index
              width: peerList.width
              peer: modelData
              rowIndex: index
            }
          }
        }
      }

      Popup {
        id: sharedCopyPopup
        parent: peerList
        width: Style.space(280)
        padding: 0
        // Modal so clicking outside closes the menu without passing
        // through to a peer row underneath and reopening it.
        modal: true
        dim: false
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        function handleKey(event) {
          if (event.key === Qt.Key_Escape) {
            close()
            event.accepted = true
            return
          }
          if (event.key === Qt.Key_Down || event.text === "j") {
            root.moveCopyCursor(1)
            event.accepted = true
            return
          }
          if (event.key === Qt.Key_Up || event.text === "k") {
            root.moveCopyCursor(-1)
            event.accepted = true
            return
          }
          if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Space) {
            root.copyCurrentOption()
            event.accepted = true
          }
        }
        onOpenedChanged: {
          root.copyMenuOpen = opened
          if (opened) {
            root.clampCopyIndex()
            Qt.callLater(function() { sharedCopyContent.forceActiveFocus() })
          } else if (root.opened) {
            Qt.callLater(function() { keyCatcher.forceActiveFocus() })
          }
        }
        background: BorderSurface {
          color: Commons.Color.background
          borderSpec: Border.flat(root.dim, 1)
          radius: Style.cornerRadius
        }

        contentItem: Column {
          id: sharedCopyContent
          width: parent.width
          focus: true
          Keys.priority: Keys.BeforeItem
          Keys.onPressed: function(event) { sharedCopyPopup.handleKey(event) }

          Repeater {
            model: root.copyOptions
            CopyChoice {
              required property var modelData
              required property int index
              width: parent.width
              label: String(modelData.label || "")
              selected: root.copyIndex === index
              onHovered: function(isHovered) {
                Cursor.applyHover(isHovered, selected, function() {
                  root.copyIndex = index
                }, function() { root.copyIndex = -1 })
              }
              onChosen: root.copyOption(modelData)
            }
          }
        }
      }
    }
  }

  Timer {
    id: phraseTimer
    interval: 2800
    running: root.opened && tailscale.active
    repeat: true
    onTriggered: phraseSwap.restart()
  }

  SequentialAnimation {
    id: phraseSwap
    PropertyAnimation {
      target: hero; property: "metaOpacity"
      to: 0.0; duration: Style.duration(150); easing.type: Easing.OutCubic
    }
    ScriptAction {
      script: root.phraseIndex = (root.phraseIndex + 1) % root.activePhrases.length
    }
    PropertyAnimation {
      target: hero; property: "metaOpacity"
      to: 1.0; duration: Style.duration(200); easing.type: Easing.OutCubic
    }
  }

  component AuthRow: CursorSurface {
    id: authRow

    hasCursor: root.cursorActive && root.focusSection === "auth"
    hoverEnabled: !tailscale.busy
    onHovered: function(isHovered) {
      Cursor.applyHover(isHovered, authRow.hasCursor, function() {
        root.setAuthCursor()
      }, function() { root.cursorActive = false })
    }
    foreground: root.foreground

    implicitHeight: row.implicitHeight + Style.spacing.rowPaddingX

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: tailscale.busy ? Qt.ArrowCursor : Qt.PointingHandCursor
      enabled: !tailscale.busy
      onClicked: tailscale.authorizeTailscaleOperator()
    }

    RowLayout {
      id: row
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(10)
      anchors.rightMargin: Style.space(10)
      spacing: Style.space(8)

      Text {
        text: "󰒃"
        color: root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.heading
        Layout.alignment: Qt.AlignVCenter
      }

      ColumnLayout {
        Layout.fillWidth: true
        spacing: Style.space(1)

        Text {
          Layout.fillWidth: true
          text: Commons.I18n.t("tailscale.authorizeOperator")
          textFormat: Text.PlainText
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          elide: Text.ElideRight
        }

        Text {
          Layout.fillWidth: true
          text: Commons.I18n.t("tailscale.authorizeHelp")
          textFormat: Text.PlainText
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
        }
      }

    }
  }

  component AccountRow: CursorSurface {
    id: accountRow
    property var account: null
    property int rowIndex: 0
    readonly property bool selectedAccount: account && account.selected === true
    readonly property bool bridgeOnly: account && account.bridgeOnly === true
    readonly property bool switchingAccount: account && !bridgeOnly && tailscale.switchingAccountId === String(account.id || "")
    readonly property bool renaming: account && !bridgeOnly && root.editingAccountId === String(account.id || "")
    readonly property bool renameInFlight: account && !bridgeOnly && tailscale.renamingAccountId === String(account.id || "")
    readonly property string accountText: account ? tailscale.accountLabel(account) : Commons.I18n.t("tailscale.account")
    readonly property var bridge: tailscale.bridgeFor(account)
    readonly property bool bridgePending: account && tailscale.bridgePendingTailnet === String(account.tailnet || "")
    readonly property string bridgeText: {
      if (bridge && bridge.state === "Running") return ""
      if (bridge && bridge.state === "NeedsLogin") return Commons.I18n.t("tailscale.bridgeNeedsSignIn")
      if (bridge || bridgePending) return Commons.I18n.t("tailscale.bridgeConnecting")
      return ""
    }

    // The cursor is somewhere on this line; the row itself is lit only when
    // it's on the row rather than one of its buttons.
    readonly property bool cursorHere: root.cursorActive && root.focusSection === "accounts" && root.accountIndex === rowIndex
    hasCursor: root.hasStop("accounts", rowIndex, "row")
    onHovered: function(isHovered) {
      Cursor.applyHover(isHovered, root.hasStop("accounts", accountRow.rowIndex, accountRow.bridgeOnly ? "bridge" : "row"), function() {
        if (bridgeButton.containsMouse || renameButton.containsMouse) return
        root.setAccountCursor(accountRow.rowIndex, accountRow.bridgeOnly ? "bridge" : "row")
      }, function() { root.cursorActive = false })
    }
    current: selectedAccount
    foreground: root.foreground
    fill: root.hoverFill
    currentFill: root.selectedFill

    implicitHeight: accountInner.implicitHeight + Style.spacing.xl

    // Enter renames, Escape or clicking away leaves the name as it was —
    // the same contract as the agent panel's account rename.
    function beginRename() {
      if (!account || bridgeOnly || switchingAccount || renameInFlight) return
      root.editingAccountId = String(account.id || "")
      // Seed the draft with the current label: if the field already shows
      // that text, no textChanged fires and a rebuilt row would otherwise
      // restore an empty editor.
      root.editingDraft = accountText
      renameField.text = accountText
      renameField.forceActiveFocus()
      renameField.selectAll()
    }

    function finishRename(save) {
      if (!account || !renaming) return
      var value = renameField.text.trim()
      root.editingAccountId = ""
      root.editingDraft = ""
      keyCatcher.forceActiveFocus()
      if (save && value !== "" && value !== accountText) tailscale.renameAccount(account.id, value)
    }

    // A delegate rebuilt by an accounts refresh mid-edit comes back with an
    // empty, unfocused editor; put the panel-level draft back into it, even
    // when the user had cleared the field on purpose.
    Component.onCompleted: {
      if (!accountRow.renaming) return
      renameField.text = root.editingDraft
      Qt.callLater(function() {
        if (!accountRow.renaming) return
        renameField.forceActiveFocus()
        renameField.selectAll()
      })
    }

    // Declared before the row content so the pen button stacks above it and
    // keeps its own clicks — a full-row MouseArea on top would swallow them.
    MouseArea {
      id: accountMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: accountRow.bridgeOnly ? Qt.ArrowCursor : Qt.PointingHandCursor
      onClicked: if (accountRow.account && !accountRow.bridgeOnly && !accountRow.renaming && tailscale.switchingAccountId === "" && tailscale.renamingAccountId === "") tailscale.switchAccount(accountRow.account.id)
    }

    RowLayout {
      id: accountInner
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(6)
      anchors.rightMargin: Style.space(6)
      spacing: Style.space(8)

      Text {
        id: accountGlyph
        textFormat: Text.PlainText
        // A bridged connection shows the bridge in place of the globe.
        text: accountRow.bridge ? "󰌘" : "\ueb01"
        color: accountRow.selectedAccount || accountRow.switchingAccount ? root.foreground : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        Layout.preferredWidth: Style.space(22)
        horizontalAlignment: Text.AlignHCenter
        Layout.alignment: Qt.AlignVCenter
        opacity: accountRow.switchingAccount || accountRow.renameInFlight ? 0.45 : 1.0

        SequentialAnimation on opacity {
          running: (accountRow.switchingAccount || accountRow.renameInFlight) && !Style.reduceMotion
          NumberAnimation { to: 1.0; duration: Style.duration(420); easing.type: Easing.InOutQuad }
          NumberAnimation { to: 0.45; duration: Style.duration(420); easing.type: Easing.InOutQuad }
          loops: Animation.Infinite
        }
      }

      TextField {
        id: renameField
        visible: accountRow.renaming
        Layout.fillWidth: true
        foreground: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        horizontalPadding: Style.space(4)
        verticalPadding: Style.space(1)
        onAccepted: accountRow.finishRename(true)
        onTextChanged: root.editingDraft = text
        onActiveFocusChanged: if (!activeFocus && accountRow.renaming) accountRow.finishRename(false)
        Keys.onEscapePressed: function(event) {
          accountRow.finishRename(false)
          event.accepted = true
        }
      }

      ColumnLayout {
        visible: !accountRow.renaming
        spacing: 0
        Layout.fillWidth: true
        Layout.alignment: Qt.AlignVCenter

        Text {
          id: nameLabel
          textFormat: Text.PlainText
          text: accountRow.accountText
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          font.bold: accountRow.selectedAccount
          elide: Text.ElideRight
          Layout.fillWidth: true
        }

        Text {
          visible: accountRow.bridgeText !== ""
          textFormat: Text.PlainText
          text: accountRow.bridgeText
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          elide: Text.ElideRight
          Layout.fillWidth: true
        }
      }

      // Keeps this tailnet reachable over ssh while Tailscale is on another.
      PanelActionButton {
        id: bridgeButton
        visible: !accountRow.renaming && root.bridgeButtonShown(accountRow.account)
        readonly property bool hot: accountMouse.containsMouse || accountRow.cursorHere
        opacity: hot ? 1.0 : 0.0
        Behavior on opacity { NumberAnimation { duration: Style.duration(120) } }
        // The bridge with a cross through it, to undo the one the row shows.
        iconText: accountRow.bridge ? "󰌙" : "󰌘"
        tooltipText: accountRow.bridge ? Commons.I18n.t("tailscale.stopBridging") : Commons.I18n.t("tailscale.bridge")
        foreground: root.foreground
        fontFamily: root.fontFamily
        enabled: hot && !accountRow.bridgePending
        hasCursor: root.hasStop("accounts", accountRow.rowIndex, "bridge")
        Layout.alignment: Qt.AlignVCenter
        onHovered: function(on) {
          Cursor.applyHover(on, bridgeButton.hasCursor, function() {
            root.setAccountCursor(accountRow.rowIndex, "bridge")
          }, function() {
            if (accountRow.pointerInside)
              root.setAccountCursor(accountRow.rowIndex, accountRow.bridgeOnly ? "bridge" : "row")
            else
              root.cursorActive = false
          })
        }
        onClicked: tailscale.toggleBridge(accountRow.account)
      }

      PanelActionButton {
        id: renameButton
        visible: !accountRow.renaming && !accountRow.bridgeOnly
        // Space is reserved even when hidden — revealing the pen on hover
        // must not squeeze the connection name sideways, and hiding it while
        // switching must not shrink the row and shift the panel.
        readonly property bool hot: !accountRow.switchingAccount && (accountMouse.containsMouse || accountRow.cursorHere)
        opacity: hot ? 1.0 : 0.0
        Behavior on opacity { NumberAnimation { duration: Style.duration(120) } }
        iconText: "󰏫"
        tooltipText: Commons.I18n.t("tailscale.renameConnection")
        foreground: root.foreground
        fontFamily: root.fontFamily
        // Disabled while invisible so clicks fall through to the row.
        enabled: hot && !tailscale.busy
        hasCursor: root.hasStop("accounts", accountRow.rowIndex, "rename")
        Layout.alignment: Qt.AlignVCenter
        onHovered: function(on) {
          Cursor.applyHover(on, renameButton.hasCursor, function() {
            root.setAccountCursor(accountRow.rowIndex, "rename")
          }, function() {
            if (accountRow.pointerInside)
              root.setAccountCursor(accountRow.rowIndex, "row")
            else
              root.cursorActive = false
          })
        }
        onClicked: accountRow.beginRename()
      }
    }
  }

  component PeerRow: CursorSurface {
    id: peerRow
    property var peer: null
    property int rowIndex: 0
    readonly property string peerName: peer ? String(peer.DisplayName || peer.HostName || Commons.I18n.t("tailscale.unknown")) : Commons.I18n.t("tailscale.unknown")
    readonly property string peerIp: peer && peer.TailscaleIPs && peer.TailscaleIPs.length > 0 ? String(peer.TailscaleIPs[0]) : ""
    readonly property string peerIpv6: {
      if (!peer || !peer.TailscaleIPv6 || peer.TailscaleIPv6.length === 0) return ""
      return String(peer.TailscaleIPv6[0] || "")
    }
    readonly property string peerDns: peer ? String(peer.DNSName || "") : ""
    // Only the machine's buttons are stops, so the row itself is never lit.
    hasCursor: false
    onHovered: function(isHovered) {
      Cursor.applyHover(isHovered, root.hasStop("peers", peerRow.rowIndex, "copy"), function() {
        if (sendButton.containsMouse || copyButton.containsMouse) return
        root.setPeerCursor(peerRow.rowIndex)
      }, function() { root.cursorActive = false })
    }
    foreground: root.foreground

    implicitHeight: Math.max(peerContent.implicitHeight, copyButton.implicitHeight) + Style.spacing.rowPaddingX

    function openCopyMenu() {
      root.openCopyMenuFor(peer, peerRow)
    }

    MouseArea {
      anchors.fill: parent
      acceptedButtons: Qt.LeftButton
      hoverEnabled: true
      cursorShape: copyButton.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
      onClicked: {
        root.setPeerCursor(peerRow.rowIndex)
        peerRow.openCopyMenu()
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
        // A machine reached through a bridge shows the bridge, like its connection.
        text: peer && peer.Bridge ? "󰌘" : tailscale.osIcon(peer ? peer.OS : "")
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        Layout.alignment: Qt.AlignVCenter
      }

      // A bridged machine's tailnet reads after its name, like a plan after
      // an agent's: alpha · 37s.dev.
      Item {
        Layout.fillWidth: true
        implicitHeight: peerContent.implicitHeight

        Text {
          id: peerContent
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
          width: Math.min(implicitWidth, parent.width)
          textFormat: Text.PlainText
          text: peerRow.peerName
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          elide: Text.ElideRight
        }

        Text {
          anchors.left: peerContent.right
          anchors.leftMargin: Style.space(8)
          anchors.baseline: peerContent.baseline
          width: Math.max(0, Math.min(implicitWidth, parent.width - x))
          visible: text !== "" && width > 0
          textFormat: Text.PlainText
          text: peerRow.peer && peerRow.peer.Bridge ? String(peerRow.peer.Bridge) : ""
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
        }
      }

      PanelActionButton {
        id: sendButton
        visible: tailscale.canSendFiles(peerRow.peer)
        iconText: "󰒊"
        tooltipText: Commons.I18n.t("tailscale.sendFiles")
        foreground: root.foreground
        fontFamily: root.fontFamily
        hasCursor: root.hasStop("peers", peerRow.rowIndex, "send")
        onHovered: function(on) {
          Cursor.applyHover(on, sendButton.hasCursor, function() {
            root.setPeerCursor(peerRow.rowIndex, "send")
          }, function() {
            if (peerRow.pointerInside)
              root.setPeerCursor(peerRow.rowIndex, "copy")
            else
              root.cursorActive = false
          })
        }
        Layout.alignment: Qt.AlignVCenter
        onClicked: root.sendPeerFile(peerRow.peer)
      }

      PanelActionButton {
        id: copyButton
        iconText: "󰆏"
        tooltipText: Commons.I18n.t("network.copyToClipboard")
        foreground: root.foreground
        fontFamily: root.fontFamily
        enabled: peerRow.peerIp !== "" || peerRow.peerName !== "" || peerRow.peerDns !== "" || peerRow.peerIpv6 !== ""
        hasCursor: root.hasStop("peers", peerRow.rowIndex, "copy")
        onHovered: function(on) {
          Cursor.applyHover(on, copyButton.hasCursor, function() {
            root.setPeerCursor(peerRow.rowIndex, "copy")
          }, function() {
            if (peerRow.pointerInside)
              root.setPeerCursor(peerRow.rowIndex, "copy")
            else
              root.cursorActive = false
          })
        }
        Layout.alignment: Qt.AlignVCenter
        onClicked: peerRow.openCopyMenu()
      }
    }
  }

  component CopyChoice: CursorSurface {
    id: copyChoice
    signal chosen()
    property string label: ""
    property bool selected: false

    visible: enabled
    hoverEnabled: root.copyMenuOpen
    foreground: root.foreground
    hasCursor: selected
    implicitHeight: Style.space(48)
    radius: 0

    MouseArea {
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: copyChoice.chosen()
    }

    RowLayout {
      anchors.fill: parent
      anchors.leftMargin: Style.space(12)
      anchors.rightMargin: Style.space(12)
      spacing: Style.space(10)

      Text {
        textFormat: Text.PlainText
        Layout.fillWidth: true
        text: copyChoice.label
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        elide: Text.ElideRight
      }

      Text {
        text: "󰆏"
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.icon
        Layout.alignment: Qt.AlignVCenter
      }
    }
  }

  component ExitNodeRow: CursorSurface {
    id: exitNodeRow
    property var peer: null
    property int rowIndex: 0
    readonly property bool addMullvad: peer && peer.AddMullvad === true
    readonly property bool activeExitNode: peer && peer.ExitNode === true
    readonly property bool settingExitNode: peer && tailscale.settingExitNodeId === String(peer.id || "")
    readonly property string peerName: peer ? String(peer.DisplayName || peer.HostName || Commons.I18n.t("tailscale.unknown")) : Commons.I18n.t("tailscale.unknown")
    readonly property string actionTooltip: addMullvad ? "" : (activeExitNode ? Commons.I18n.t("tailscale.disconnect") : Commons.I18n.t("tailscale.connect"))

    hasCursor: root.cursorActive && root.focusSection === "exitNodes" && root.exitNodeIndex === rowIndex
    onHovered: function(isHovered) {
      Cursor.applyHover(isHovered, exitNodeRow.hasCursor, function() {
        root.setExitNodeCursor(exitNodeRow.rowIndex)
      }, function() { root.cursorActive = false })
    }
    current: activeExitNode || settingExitNode || (addMullvad && root.mullvadPickerOpen)
    foreground: root.foreground
    fill: root.hoverFill
    currentFill: root.selectedFill

    implicitHeight: exitNodeInner.implicitHeight + Style.spacing.xl

    Row {
      id: exitNodeInner
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(6)
      anchors.rightMargin: Style.space(6)
      spacing: Style.space(8)

      Text {
        id: exitNodeGlyph
        textFormat: Text.PlainText
        text: exitNodeRow.addMullvad ? "+" : (peer && peer.Mullvad === true ? "󰖂" : "󱇢")
        color: exitNodeRow.activeExitNode || exitNodeRow.settingExitNode || exitNodeRow.addMullvad ? root.foreground : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        width: Style.space(22)
        horizontalAlignment: Text.AlignHCenter
        anchors.verticalCenter: parent.verticalCenter

        NumberAnimation on rotation {
          running: exitNodeRow.settingExitNode && !Style.reduceMotion
          from: 0
          to: 360
          duration: Style.duration(900)
          loops: Animation.Infinite
        }

        onRotationChanged: if (!exitNodeRow.settingExitNode && rotation !== 0) rotation = 0
      }

      Text {
        textFormat: Text.PlainText
        text: exitNodeRow.peerName
        color: root.foreground
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        font.bold: exitNodeRow.activeExitNode
        elide: Text.ElideRight
        width: parent.width - Style.space(22) - Style.space(8)
        anchors.verticalCenter: parent.verticalCenter
      }
    }

    MouseArea {
      id: exitNodeMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: root.chooseExitNode(exitNodeRow.peer)
    }

    PanelToolTip {
      visible: exitNodeRow.actionTooltip !== "" && exitNodeMouse.containsMouse
      text: exitNodeRow.actionTooltip
      fontFamily: root.fontFamily
    }
  }

  component MullvadRegionRow: CursorSurface {
    id: regionRow

    property var peer: null
    property int rowIndex: 0
    hoverEnabled: root.mullvadPickerOpen
    readonly property string regionName: root.mullvadRegionTitle(peer)
    readonly property string regionDetail: root.mullvadRegionSubtitle(peer)
    readonly property bool activeExitNode: peer && peer.ExitNode === true
    readonly property bool settingExitNode: peer && tailscale.settingExitNodeId === String(peer.id || "")
    readonly property bool selectedRegion: root.mullvadPickerOpen && root.mullvadRegionIndex === rowIndex
    readonly property string actionTooltip: activeExitNode ? Commons.I18n.t("tailscale.disconnect") : Commons.I18n.t("tailscale.connect")

    onHovered: function(isHovered) {
      Cursor.applyHover(isHovered, regionRow.selectedRegion, function() {
        root.mullvadRegionIndex = regionRow.rowIndex
      }, function() { root.mullvadRegionIndex = -1 })
    }
    foreground: root.foreground
    fill: root.hoverFill
    currentFill: root.selectedFill
    current: activeExitNode || settingExitNode || selectedRegion
    implicitHeight: row.implicitHeight + Style.spacing.lg

    Row {
      id: row
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
      anchors.leftMargin: Style.space(6)
      anchors.rightMargin: Style.space(6)
      spacing: Style.space(8)

      Text {
        text: "󰖂"
        color: regionRow.current ? root.foreground : root.dim
        font.family: root.fontFamily
        font.pixelSize: Style.font.body
        width: Style.space(22)
        horizontalAlignment: Text.AlignHCenter
        anchors.verticalCenter: parent.verticalCenter
      }

      Column {
        width: parent.width - Style.space(30)
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(1)

        Text {
          textFormat: Text.PlainText
          width: parent.width
          text: regionRow.regionName
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.body
          font.bold: regionRow.activeExitNode
          elide: Text.ElideRight
        }

        Text {
          textFormat: Text.PlainText
          width: parent.width
          text: regionRow.regionDetail
          visible: text !== ""
          color: root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.caption
          elide: Text.ElideRight
        }
      }
    }

    MouseArea {
      id: regionMouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
      onClicked: root.chooseExitNode(regionRow.peer)
    }

    PanelToolTip {
      visible: regionMouse.containsMouse
      text: regionRow.actionTooltip
      fontFamily: root.fontFamily
    }
  }
}
