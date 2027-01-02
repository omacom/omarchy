import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.indicators"

  readonly property var defaultIndicatorEntries: [ "PasswordlessSudo", "PasswordlessLogin", "ScreenRecording", "Dictation", "RemoteSession", "Reminder", "NightLight", "Dnd", "StayAwake" ]
  readonly property var indicatorEntries: indicatorEntriesFromSettings(settings)
  property var configuredEntries: []
  property string configuredEntriesJson: ""
  property var activeIndicatorIds: []
  property var indicatorActiveStates: ({})
  property var indicatorRevealableStates: ({})
  property var indicatorWidths: ({})
  property var indicatorHeights: ({})
  property bool indicatorAreaHovered: false
  property var hoveredIndicatorItems: []
  readonly property bool indicatorItemHovered: hoveredIndicatorItems.length > 0
  // Held a moment after the pointer leaves, so crossing between icons, or a
  // frame where the widget moves under a still pointer, doesn't flicker them.
  property bool hoverRevealHeld: false
  readonly property bool alwaysShowIndicators: setting("alwaysShow", false) === true
  // Always-show and tray-drawer widgets never collapse inactive icons, so they
  // stay in a fixed canonical order and toggle in place without shuffling.
  readonly property bool fixedOrderMode: alwaysShowIndicators || inTraySection
  readonly property bool revealInactiveIndicators: fixedOrderMode || hoverRevealHeld
  // The active block sits against the widget's fixed edge, and everything that
  // grows the widget (revealed inactive icons, newly active ones) goes on its
  // far side, so the icons already showing keep their click targets. A
  // centered widget grows both ways and keeps the end-fixed arrangement.
  readonly property bool fixedAtStart: fixedEdge === "start"

  // While hovered in auto-hide mode, freeze slot order and membership so
  // clicking an indicator updates it in place instead of jumping out from
  // under the pointer. The new active/inactive partition is committed when
  // hover ends and the inactive icons collapse.
  property bool layoutFrozen: false
  property var displayOrder: []
  property var frozenVisibleIds: ({})
  property var frozenPreActiveIds: []
  property real frozenInactiveExtent: 0

  // Computed synchronously by recomputeLayout() so implicit size and click
  // targets update on the same turn without waiting for a Row/Column polish.
  property var slotVisibleMap: ({})
  property var slotOffsetMap: ({})
  property real visibleExtent: 0
  property real visibleCrossExtent: 0
  property real hiddenRevealableExtent: 0
  property int layoutRevision: 0

  // Smooth 140ms unhover collapse: hold the widget extent steady during the
  // fade/glide so GridLayout doesn't ceil-jitter the anchored icons, fade
  // inactive icons out in place, and glide newly active icons toward the fixed
  // edge before shrinking to the compacted width on finish.
  property bool collapsing: false
  property real collapseProgress: 0
  property real collapseStartExtent: 0
  property var collapseVisibleMap: ({})
  property var collapseStartDists: ({})
  property var collapseEndDists: ({})
  readonly property real effectiveExtent: collapsing ? collapseStartExtent : visibleExtent

  signal refreshRequested()

  function entryId(entry) {
    if (typeof entry === "string") return entry
    if (Util.isPlainObject(entry)) {
      var id = entry["id"]
      if (id !== undefined && id !== null && String(id) !== "") return String(id)
    }
    return ""
  }

  function entrySettings(entry) {
    if (!Util.isPlainObject(entry)) return {}
    var copy = {}
    for (var key in entry) {
      if (key === "id") continue
      copy[key] = entry[key]
    }
    return copy
  }

  function indicatorEntriesFromSettings(settings) {
    var source = defaultIndicatorEntries
    if (settings.items && typeof settings.items.length === "number" && settings.items.length > 0) source = settings.items
    else if (settings.indicators && typeof settings.indicators.length === "number" && settings.indicators.length > 0) source = settings.indicators

    var result = []
    var seen = {}
    for (var i = 0; i < source.length; i++) {
      var item = source[i]
      if (typeof item !== "string" && item !== null && typeof item === "object") {
        try {
          item = JSON.parse(JSON.stringify(item))
        } catch (error) {
        }
      }
      var id = entryId(item)
      if (id !== "" && !seen[id]) {
        seen[id] = true
        result.push(item)
      }
    }
    return result
  }

  function setIndicatorAreaHovered(hovered) {
    indicatorAreaHovered = hovered
    syncHoverReveal()
  }

  function setIndicatorItemHovered(hovered, item) {
    var had = hoveredIndicatorItems.indexOf(item) !== -1
    if (hovered === had) return
    var items = hoveredIndicatorItems.filter(function(hoveredItem) { return hoveredItem !== item })
    if (hovered) items.push(item)
    hoveredIndicatorItems = items
    syncHoverReveal()
  }

  function syncHoverReveal() {
    if (indicatorAreaHovered || indicatorItemHovered) {
      indicatorHideTimer.stop()
      hoverRevealHeld = true
    } else {
      indicatorHideTimer.restart()
    }
  }

  function hasIndicatorId(id) {
    for (var i = 0; i < configuredEntries.length; i++) {
      if (entryId(configuredEntries[i]) === id) return true
    }
    return false
  }

  function isActive(id) {
    return indicatorActiveStates[id] === true
  }

  function isRevealable(id) {
    return indicatorRevealableStates[id] === true
  }

  function indicatorAlongExtent(id) {
    return Number((vertical ? indicatorHeights[id] : indicatorWidths[id]) || 0)
  }

  function indicatorCrossExtent(id) {
    return Number((vertical ? indicatorWidths[id] : indicatorHeights[id]) || 0)
  }

  function isSlotVisible(id, revision) {
    void revision
    return slotVisibleMap[id] === true
  }

  function slotOffset(id, revision) {
    void revision
    return Number(slotOffsetMap[id] || 0)
  }

  function copyMap(source) {
    var copy = {}
    for (var key in source) copy[key] = source[key]
    return copy
  }

  function orderedActiveIds(states, preferredOrder) {
    var ids = []
    for (var i = 0; i < preferredOrder.length; i++) {
      var id = preferredOrder[i]
      if (ids.indexOf(id) === -1 && hasIndicatorId(id) && states[id] === true) ids.push(id)
    }
    return ids
  }

  function desiredIndicatorOrder() {
    var canonical = []
    for (var i = 0; i < configuredEntries.length; i++) {
      var id = entryId(configuredEntries[i])
      if (id !== "") canonical.push(id)
    }

    if (fixedOrderMode) {
      return fixedAtStart ? canonical.slice().reverse() : canonical
    }

    var active = orderedActiveIds(indicatorActiveStates, activeIndicatorIds)
    for (var a = 0; a < canonical.length; a++) {
      var candidate = canonical[a]
      if (isActive(candidate) && active.indexOf(candidate) === -1) {
        if (fixedAtStart) active.push(candidate)
        else active.unshift(candidate)
      }
    }

    var inactiveRevealable = []
    var inactiveHidden = []
    for (var j = 0; j < canonical.length; j++) {
      var itemId = canonical[j]
      if (active.indexOf(itemId) !== -1) continue
      if (isRevealable(itemId)) inactiveRevealable.push(itemId)
      else inactiveHidden.push(itemId)
    }

    if (fixedAtStart) {
      return active.concat(inactiveRevealable.slice().reverse(), inactiveHidden.slice().reverse())
    }
    return inactiveHidden.concat(inactiveRevealable, active)
  }

  function computeHiddenRevealableExtent() {
    var total = 0
    for (var i = 0; i < configuredEntries.length; i++) {
      var id = entryId(configuredEntries[i])
      if (!isActive(id) && isRevealable(id)) {
        total += indicatorAlongExtent(id)
      }
    }
    return total
  }

  function recomputeLayout() {
    var order = layoutFrozen ? displayOrder : desiredIndicatorOrder()
    if (!layoutFrozen) displayOrder = order

    var nextVisible = {}
    var nextOffsets = {}
    var offset = 0
    var maxCross = 0

    for (var i = 0; i < order.length; i++) {
      var id = order[i]
      var shown = fixedOrderMode
        ? (isRevealable(id) || isActive(id))
        : (layoutFrozen ? (frozenVisibleIds[id] === true || isActive(id)) : isActive(id))
      nextVisible[id] = shown
      nextOffsets[id] = offset
      if (shown) {
        offset += indicatorAlongExtent(id)
        var cross = indicatorCrossExtent(id)
        if (cross > maxCross) maxCross = cross
      }
    }

    slotVisibleMap = nextVisible
    slotOffsetMap = nextOffsets
    visibleExtent = offset
    visibleCrossExtent = maxCross
    hiddenRevealableExtent = computeHiddenRevealableExtent()
    layoutRevision++
  }

  function syncConfiguredEntries() {
    var entries = indicatorEntries
    var json = JSON.stringify(entries)
    if (json !== configuredEntriesJson) {
      configuredEntriesJson = json
      configuredEntries = entries
      activeIndicatorIds = orderedActiveIds(indicatorActiveStates, activeIndicatorIds)
      if (layoutFrozen) {
        displayOrder = desiredIndicatorOrder()
        var visible = {}
        for (var i = 0; i < configuredEntries.length; i++) {
          var id = entryId(configuredEntries[i])
          if (isActive(id) || isRevealable(id)) visible[id] = true
        }
        frozenVisibleIds = visible
      }
      recomputeLayout()
    }
  }

  function cancelCollapse() {
    if (!collapsing && !collapseAnim.running) return
    collapseAnim.stop()
    collapsing = false
    collapseProgress = 0
    collapseVisibleMap = ({})
    collapseStartDists = ({})
    collapseEndDists = ({})
  }

  function animatedSlotOffset(id, progress) {
    var startDist = collapseStartDists[id]
    if (startDist === undefined) return slotOffset(id, layoutRevision)
    var endDist = collapseEndDists[id]
    if (endDist === undefined) endDist = startDist
    var dist = startDist + (endDist - startDist) * progress
    return fixedAtStart ? dist : (effectiveExtent - dist)
  }

  function freezeLayout() {
    cancelCollapse()
    if (layoutFrozen || fixedOrderMode) return

    displayOrder = desiredIndicatorOrder()
    frozenPreActiveIds = activeIndicatorIds.slice()

    var visible = {}
    for (var i = 0; i < configuredEntries.length; i++) {
      var id = entryId(configuredEntries[i])
      if (isActive(id) || isRevealable(id)) visible[id] = true
    }
    frozenVisibleIds = visible
    frozenInactiveExtent = computeHiddenRevealableExtent()
    layoutFrozen = true
    recomputeLayout()
  }

  function unfreezeAndCommitLayout() {
    if (!layoutFrozen) return

    var prevExtent = visibleExtent
    var prevOffsets = slotOffsetMap
    var prevVisible = slotVisibleMap

    var kept = orderedActiveIds(indicatorActiveStates, frozenPreActiveIds)
    var newlyActive = []
    for (var i = 0; i < displayOrder.length; i++) {
      var id = displayOrder[i]
      if (hasIndicatorId(id) && isActive(id) && kept.indexOf(id) === -1) newlyActive.push(id)
    }
    // Keep pre-existing active indicators anchored to the fixed edge and place
    // newly activated ones on the far side in the exact visual order they held.
    activeIndicatorIds = fixedAtStart ? kept.concat(newlyActive) : newlyActive.concat(kept)

    layoutFrozen = false
    frozenVisibleIds = ({})
    frozenPreActiveIds = []
    frozenInactiveExtent = 0
    recomputeLayout()

    var duration = Style.duration(140)
    if (duration <= 0 || fixedOrderMode) return

    var startDists = {}
    var endDists = {}
    var visMap = {}
    var anyChange = prevExtent !== visibleExtent
    for (var j = 0; j < configuredEntries.length; j++) {
      var itemId = entryId(configuredEntries[j])
      var wasVis = prevVisible[itemId] === true
      var nowVis = slotVisibleMap[itemId] === true
      if (!wasVis && !nowVis) continue
      visMap[itemId] = true
      var startOff = Number(prevOffsets[itemId] || 0)
      var endOff = Number(slotOffsetMap[itemId] || 0)
      var startDist = fixedAtStart ? startOff : (prevExtent - startOff)
      var endDist = nowVis ? (fixedAtStart ? endOff : (visibleExtent - endOff)) : startDist
      startDists[itemId] = startDist
      endDists[itemId] = endDist
      if (wasVis !== nowVis || startDist !== endDist) anyChange = true
    }

    if (!anyChange) return

    collapseAnim.stop()
    collapseStartExtent = prevExtent
    collapseVisibleMap = visMap
    collapseStartDists = startDists
    collapseEndDists = endDists
    collapseProgress = 0
    collapsing = true
    collapseAnim.restart()
  }

  function setIndicatorMeta(id, revealable, natWidth, natHeight) {
    if (id === "") return

    var revealChanged = indicatorRevealableStates[id] !== revealable
    var widthWasUnset = indicatorWidths[id] === undefined
    var widthChanged = indicatorWidths[id] !== natWidth
    var heightChanged = indicatorHeights[id] !== natHeight
    if (!revealChanged && !widthChanged && !heightChanged) return

    if (revealChanged) {
      var nextReveal = copyMap(indicatorRevealableStates)
      nextReveal[id] = revealable
      indicatorRevealableStates = nextReveal
    }
    if (widthChanged) {
      var nextWidths = copyMap(indicatorWidths)
      nextWidths[id] = natWidth
      indicatorWidths = nextWidths
    }
    if (heightChanged) {
      var nextHeights = copyMap(indicatorHeights)
      nextHeights[id] = natHeight
      indicatorHeights = nextHeights
    }

    if (layoutFrozen) {
      if (revealable && !frozenVisibleIds[id]) {
        var nextFrozen = copyMap(frozenVisibleIds)
        nextFrozen[id] = true
        frozenVisibleIds = nextFrozen
      }
      if (widthWasUnset || revealChanged) {
        frozenInactiveExtent = computeHiddenRevealableExtent()
      }
    }

    recomputeLayout()
  }

  function setIndicatorActive(entry, active) {
    var id = entryId(entry)
    if (id === "") return

    var wasActive = indicatorActiveStates[id] === true
    if (wasActive === active) return
    if (collapsing) cancelCollapse()

    var states = copyMap(indicatorActiveStates)
    if (active) states[id] = true
    else delete states[id]
    indicatorActiveStates = states

    if (!layoutFrozen) {
      var ids = orderedActiveIds(states, activeIndicatorIds)
      // Newcomers go on the side of the active block away from the fixed edge.
      // The other side would shove everything already showing sideways.
      if (active && ids.indexOf(id) === -1 && hasIndicatorId(id)) {
        if (fixedAtStart) ids.push(id)
        else ids.unshift(id)
      }
      activeIndicatorIds = ids
    } else if (active && !frozenVisibleIds[id] && hasIndicatorId(id)) {
      // An active-only icon arriving mid-hover goes beyond all existing slots
      // on the non-fixed edge and joins frozenVisibleIds so neither its arrival
      // nor a subsequent deactivation during the same hover shifts click targets.
      var nextOrder = displayOrder.filter(function(itemId) { return itemId !== id })
      if (fixedAtStart) nextOrder.push(id)
      else nextOrder.unshift(id)
      displayOrder = nextOrder

      var nextFrozen = copyMap(frozenVisibleIds)
      nextFrozen[id] = true
      frozenVisibleIds = nextFrozen
    }

    recomputeLayout()
  }

  function refresh() { root.refreshRequested() }

  onHoverRevealHeldChanged: {
    if (hoverRevealHeld) {
      if (!fixedOrderMode) freezeLayout()
    } else {
      unfreezeAndCommitLayout()
    }
  }

  onFixedOrderModeChanged: {
    cancelCollapse()
    if (fixedOrderMode) {
      if (layoutFrozen) unfreezeAndCommitLayout()
      else recomputeLayout()
    } else {
      if (hoverRevealHeld) freezeLayout()
      else recomputeLayout()
    }
  }

  onFixedAtStartChanged: {
    cancelCollapse()
    if (layoutFrozen) displayOrder = displayOrder.slice().reverse()
    recomputeLayout()
  }

  onVerticalChanged: {
    cancelCollapse()
    recomputeLayout()
  }
  onIndicatorEntriesChanged: {
    cancelCollapse()
    syncConfiguredEntries()
  }

  implicitWidth: root.vertical ? Math.max(visibleCrossExtent, root.barSize) : effectiveExtent
  implicitHeight: root.vertical ? effectiveExtent : Math.max(visibleCrossExtent, root.barSize)

  ShellIpc {
    target: "omarchy.indicators"

    function refresh(): void {
      root.broadcast("refresh")
    }
  }

  Timer {
    id: indicatorHideTimer
    interval: 120
    onTriggered: if (!root.indicatorAreaHovered && !root.indicatorItemHovered) root.hoverRevealHeld = false
  }

  NumberAnimation {
    id: collapseAnim
    target: root
    property: "collapseProgress"
    from: 0
    to: 1
    duration: Style.duration(140)
    easing.type: Easing.Bezier
    easing.bezierCurve: Style.easeOut
    onFinished: {
      root.collapsing = false
      root.collapseProgress = 0
      root.collapseVisibleMap = ({})
      root.collapseStartDists = ({})
      root.collapseEndDists = ({})
    }
  }

  Component.onCompleted: {
    syncConfiguredEntries()
    if (hoverRevealHeld && !fixedOrderMode) freezeLayout()
    root.refreshRequested()
  }

  // Where the hidden icons would show: hovering there reveals them, and the
  // rest of the bar leaves them hidden. Hidden, they take no room, so the zone
  // reaches past the widget on the side they grow toward. Revealed, it keeps
  // half that reach: in the centered box the widget slides half its growth
  // back the other way as the box re-centers, and a zone that stopped at the
  // widget's edge would lose the pointer that opened it, closing and
  // reopening in a loop. Below the icons so their mouse areas receive hover;
  // the icons themselves keep the inactive block revealed while hovered.
  Item {
    objectName: "hiddenBlockZone"
    z: -1

    readonly property real inactiveLength: root.fixedOrderMode
      ? 0
      : (root.layoutFrozen ? root.frozenInactiveExtent : root.hiddenRevealableExtent)
    readonly property real reach: inactiveLength * ((root.revealInactiveIndicators || root.collapsing) ? 0.5 : 1)
    readonly property real alongStart: root.fixedAtStart ? 0 : -reach
    readonly property real alongLength: (root.vertical ? root.implicitHeight : root.implicitWidth) + reach

    x: root.vertical ? 0 : alongStart
    y: root.vertical ? alongStart : 0
    width: root.vertical ? root.implicitWidth : alongLength
    height: root.vertical ? alongLength : root.implicitHeight

    HoverHandler {
      onHoveredChanged: root.setIndicatorAreaHovered(hovered)
    }
  }

  Item {
    id: indicatorTrack
    anchors.fill: parent

    Repeater {
      model: root.configuredEntries

      IndicatorLoader {
        required property var modelData
        indicatorsModule: root
        entry: modelData
      }
    }
  }

  component IndicatorLoader: Item {
    id: indicatorSlot

    required property var entry
    property var indicatorsModule: null
    readonly property string indicatorId: root.entryId(entry)
    readonly property var indicatorSettings: root.entrySettings(entry)
    readonly property var barRef: root.bar
    readonly property bool slotShown: root.collapsing
      ? (root.collapseVisibleMap[indicatorId] === true)
      : root.isSlotVisible(indicatorId, root.layoutRevision)
    readonly property real naturalWidth: indicatorSource.item ? indicatorSource.item.implicitWidth : 0
    readonly property real naturalHeight: indicatorSource.item ? indicatorSource.item.implicitHeight : 0

    visible: slotShown
    z: root.isActive(indicatorId) ? 1 : 0
    x: root.vertical
      ? (root.width - width) / 2
      : (root.collapsing ? root.animatedSlotOffset(indicatorId, root.collapseProgress) : root.slotOffset(indicatorId, root.layoutRevision))
    y: root.vertical
      ? (root.collapsing ? root.animatedSlotOffset(indicatorId, root.collapseProgress) : root.slotOffset(indicatorId, root.layoutRevision))
      : (root.height - height) / 2
    implicitWidth: slotShown ? naturalWidth : 0
    implicitHeight: slotShown ? naturalHeight : 0
    width: implicitWidth
    height: implicitHeight

    onEntryChanged: {
      injectProps()
      syncMeta()
      syncActiveState()
    }
    onIndicatorSettingsChanged: injectProps()
    onIndicatorsModuleChanged: {
      injectProps()
      syncMeta()
      syncActiveState()
    }
    onBarRefChanged: injectProps()
    onNaturalWidthChanged: syncMeta()
    onNaturalHeightChanged: syncMeta()
    onSlotShownChanged: {
      if (!slotShown && indicatorSource.item) root.setIndicatorItemHovered(false, indicatorSource.item)
    }
    Component.onDestruction: {
      if (indicatorSource.item) root.setIndicatorItemHovered(false, indicatorSource.item)
    }

    Loader {
      id: indicatorSource

      anchors.fill: parent
      asynchronous: !!(root.bar && root.bar.shell && root.bar.shell.startupDeferring)
      source: /^[A-Za-z0-9_-]+$/.test(indicatorSlot.indicatorId)
        ? Qt.resolvedUrl("../indicators/" + indicatorSlot.indicatorId + ".qml")
        : ""
      onLoaded: {
        indicatorSlot.injectProps()
        indicatorSlot.syncMeta()
        indicatorSlot.syncActiveState()
      }
      onStatusChanged: if (status === Loader.Error) console.warn("Indicator loader error", indicatorSlot.indicatorId, source)
    }

    Connections {
      target: indicatorSource.item
      ignoreUnknownSignals: true
      function onActiveChanged() { indicatorSlot.syncActiveState() }
      function onRevealWhenInactiveChanged() { indicatorSlot.syncMeta() }
      function onInteractiveChanged() {
        if (indicatorSource.item && !indicatorSource.item.interactive)
          root.setIndicatorItemHovered(false, indicatorSource.item)
      }
    }

    function injectProps() {
      var target = indicatorSource.item
      if (!target) return
      if ("bar" in target) target.bar = root.bar
      if ("moduleName" in target) target.moduleName = indicatorId
      if ("settings" in target) target.settings = indicatorSettings
      if ("indicatorBlock" in target) target.indicatorBlock = "unified"
      if ("indicatorHost" in target) target.indicatorHost = root
      if ("activeOverride" in target) target.activeOverride = null
    }

    function syncMeta() {
      if (!indicatorSource.item) return
      var revealable = indicatorSource.item.revealWhenInactive !== false
      root.setIndicatorMeta(indicatorId, revealable, naturalWidth, naturalHeight)
    }

    function syncActiveState() {
      if (!indicatorsModule || !indicatorsModule.setIndicatorActive) return
      var active = !!indicatorSource.item && indicatorSource.item.active === true
      indicatorsModule.setIndicatorActive(entry, active)
    }
  }
}
