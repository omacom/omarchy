// The notification daemon: Quickshell's NotificationServer owns
// org.freedesktop.Notifications. docs/notifications.md describes the system.
//
// The engine began as Omapager, Copyright (c) 2026 Neil Jagdish Patel, under
// the MIT License (https://github.com/omacom/omapager).

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import qs.Commons

import "Store.js" as Store
import "Security.js" as Security
import "Layout.js" as Layout
import "Markup.js" as Markup
import "Delivery.js" as Delivery

Item {
  id: service

  // Injected by omarchy-shell (the first-party service loader).
  property var shell: null

  // ------------------------------------------------------------- displays
  //
  // A new deck lands on the focused output and stays there until it empties.
  property string deckDisplayName: ""
  readonly property var displayNames: Quickshell.screens.map(function(screen) { return screen.name })
  readonly property string focusedDisplayName: {
    var name = Hyprland.focusedMonitor ? Hyprland.focusedMonitor.name : ""
    return displayNames.indexOf(name) >= 0 ? name : (displayNames[0] || "")
  }
  readonly property string targetDisplayName: displayNames.indexOf(deckDisplayName) >= 0 ? deckDisplayName : focusedDisplayName
  onDisplayNamesChanged: {
    if (deckDisplayName && displayNames.indexOf(deckDisplayName) < 0)
      deckDisplayName = focusedDisplayName
  }
  function pinDeckDisplay() {
    if (toasts.count === 0) deckDisplayName = focusedDisplayName
  }

  function showsOn(name) {
    return name === targetDisplayName
  }

  // ------------------------------------------------------------- quiet
  //
  property bool doNotDisturb: false
  function setDoNotDisturb(value) {
    var on = !!value
    if (on === doNotDisturb) return
    doNotDisturb = on
    saveQuiet()
  }

  // Persisted: nothing on screen says the desktop is quiet, so a reload must not lift it.
  function saveQuiet() { saveSoon("quiet") }

  readonly property int gap: Style.space(6)

  // ------------------------------------------------------------- the bar
  //
  // The deck hangs in the corner shell.json's notifications.position names, the
  // top right unless set, and clears the bar when that is on an edge it touches.
  readonly property string corner: String(shell?.shellConfig?.notifications?.position || "top-right")
  readonly property bool onLeft: corner.endsWith("-left")
  readonly property bool atBottom: corner.startsWith("bottom")
  readonly property var barRef: shell && shell.bar ? shell.bar : null
  readonly property string barPosition: barRef ? String(barRef.position || "top") : "top"
  readonly property bool barVertical: barPosition === "left" || barPosition === "right"
  readonly property int defaultBarSize: barVertical ? Style.bar.sizeVertical : Style.bar.sizeHorizontal
  function marginsFor(screenName) {
    return Delivery.deckMargins(barPosition, Delivery.barThickness(barRef, screenName, defaultBarSize), Style.gapsOut)
  }
  readonly property int notificationWidth: Style.space(380)
  readonly property int maxNotificationWidth: Style.space(560)

  // ---------------------------------------------------- fullscreen windows
  //
  // Hyprland refuses direct scanout while any overlay-layer surface exists on
  // a monitor, so an idle canvas makes fullscreen games composite each frame.
  // It steps aside under a fullscreen window. Ordinary notifications are
  // silenced there (`quietReason`), so it maps only for cards that get
  // through quiet.
  // Bumped after Hyprland's window snapshot refreshes, so fullscreenOn() re-evaluates.
  property int hyprRevision: 0

  // Per output, for `probe`: is the canvas mapped, stepping aside, showing cards?
  function surfaceStates() {
    var out = []
    var list = surfaceVariants.instances
    for (var i = 0; i < list.length; i++) {
      var s = list[i]
      out.push({ display: s.modelData ? String(s.modelData.name) : "", mapped: s.visible === true,
                 stepAside: s.stepAside === true, showing: s.showingNotifications === true })
    }
    return out
  }

  function fullscreenOn(name) {
    var revision = hyprRevision
    if (!name) return false
    var screen = null
    for (var s = 0; s < Quickshell.screens.length; s++)
      if (String(Quickshell.screens[s].name) === name) screen = Quickshell.screens[s]
    var monitor = screen ? Hyprland.monitorFor(screen) : null
    if (!monitor) return false
    // A special workspace covers the active workspace beneath it, so check
    // only the visible workspace's windows (mirroring BarModel.fullscreenOn).
    var special = monitor.lastIpcObject ? monitor.lastIpcObject.specialWorkspace : null
    var specialName = special && special.name ? String(special.name) : ""
    if (specialName) {
      var all = Hyprland.toplevels ? Hyprland.toplevels.values : []
      for (var t = 0; t < all.length; t++) {
        var toplevel = all[t]
        if (!toplevel || !toplevel.workspace || toplevel.workspace.name !== specialName) continue
        var topIpc = toplevel.lastIpcObject || {}
        if ((Number(topIpc.fullscreen) & 2) !== 0) return true
      }
      return false
    }
    var workspace = monitor.activeWorkspace
    if (!workspace || !workspace.hasFullscreen) return false
    var windows = workspace.toplevels ? workspace.toplevels.values : []
    for (var i = 0; i < windows.length; i++) {
      var ipc = windows[i].lastIpcObject || {}
      // A workspace also reports maximized windows as fullscreen. Only a real
      // fullscreen (mode bit 2) can be scanned out.
      if ((Number(ipc.fullscreen) & 2) !== 0) return true
    }
    return false
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      switch (event.name) {
      case "urgent":
        service.raiseUrgent(String(event.data || ""))
        break
      case "fullscreen": case "openwindow": case "closewindow": case "movewindowv2":
      case "activewindowv2": case "workspacev2": case "focusedmonv2": case "changefloatingmode":
      case "activespecial": case "activespecialv2":
        hyprRefresh.restart()
      }
    }
  }
  // Debounce a fullscreen burst, then let the IPC answer land before re-reading.
  Timer {
    id: hyprRefresh
    interval: 100
    onTriggered: { Hyprland.refreshMonitors(); Hyprland.refreshWorkspaces(); Hyprland.refreshToplevels(); hyprSettle.restart() }
  }
  Timer {
    id: hyprSettle
    interval: 250
    onTriggered: service.hyprRevision++
  }

  // ------------------------------------------------------------- lifetime
  readonly property int lowDuration: 5000
  readonly property int normalDuration: 16000
  readonly property int maxDuration: 30000

  // Critical and sticky wait for you. Low is brief only for Omarchy's own
  // confirmations: other apps send news as low too, so theirs stay as long as
  // normal. A sender can ask for longer, up to 30s.
  function durationFor(row) {
    if (row.sticky || row.urgency === NotificationUrgency.Critical) return 0
    var brief = row.urgency === NotificationUrgency.Low && row.app === "omarchy-action"
    return Math.min(maxDuration, Math.max(brief ? lowDuration : normalDuration, row.expireTimeout))
  }

  // ------------------------------------------------------------- state
  //
  // Live Notification objects stay in a JS map, never the model: a QObject in a
  // ListModel role dangles once the server destroys it and crashes the next read.
  property var refs: ({})
  // Senders of cards that left the screen unread, by history key: kept open
  // so a click on the replayed card still reaches them.
  property var parked: ({})
  property int refsRevision: 0
  property int keySeed: 0

  ListModel {
    id: toasts
    onCountChanged: {
      if (count === 0) service.deckDisplayName = ""
      if (service.keyboardMode) Qt.callLater(function() { service.keepSelection(0) })
    }
  }

  // ------------------------------------------------------ live capacity
  //
  // One reservation per row across held, deferred and visible states. Callbacks
  // compare reservation identity, so a closed row cannot come back on key reuse.
  readonly property int maxLiveNotifications: 100
  property var liveKeys: Object.create(null)

  function liveCount() { return Object.keys(liveKeys).length }

  function reserveLive(key) {
    if (!key) return false
    if (liveKeys[key]) return true
    if (liveCount() >= maxLiveNotifications) return false
    liveKeys[key] = { originalId: 0, row: null, scheduled: false, held: false }
    return true
  }

  function releaseLive(key) {
    if (!liveKeys[key]) return
    delete liveKeys[key]
    held = held.filter(function(heldKey) { return heldKey !== key })
  }

  // One clock the cards' relative times hang off, rather than a timer per card.
  // It stops with no cards on screen or while the session is locked, and
  // catches up as soon as cards are visible again.
  property double nowTick: Date.now()
  Timer {
    interval: 20000
    repeat: true
    triggeredOnStart: true
    running: toasts.count > 0 && !(service.shell && service.shell.sessionLocked)
    onTriggered: service.nowTick = Date.now()
  }

  // ------------------------------------------------------------- the deck
  //
  // Expansion follows the pointer, with a grace period for crossing gaps.
  property bool pointerIn: false
  property bool expanded: false
  property string openDeck: ""
  property string hoverKey: ""     // the card under the pointer, when open
  property real hoverX: -1         // where it is, in the deck's coordinates
  property real hoverY: -1

  property var heights: ({})       // key -> measured card height
  property var widths: ({})        // key -> measured card width
  property int layoutRevision: 0
  // Cards that arrived since the deck last opened or closed. Once still, they
  // settle into their measured height at once (a late icon, a re-wrap) instead
  // of growing; while they are still dropping in, the move takes it up.
  property var fresh: ({})
  onExpandedChanged: fresh = ({})
  property string arriving: ""

  Timer {
    id: collapseGrace
    interval: 120
    onTriggered: {
      // The keyboard holds the deck open while the pointer passes through.
      if (service.keyboardMode) return
      service.commit(function() { service.expanded = false; service.openDeck = "" })
      service.releaseHeld()
    }
  }

  // New cards wait while the deck is held open, so nothing moves mid-read.
  property var held: []

  function holding() { return (pointerIn || keyboardMode) && expanded }

  function releaseHeld() {
    if (!held.length) return
    var queue = held
    held = []
    for (var i = 0; i < queue.length; i++) {
      var pending = liveKeys[queue[i]]
      if (!pending || !pending.row) continue
      pending.held = false
      service.showRow(pending.row)
    }
  }

  // Nothing waits forever: a pointer parked over the deck must not silence
  // the machine.
  Timer {
    id: heldTooLong
    interval: 30000
    running: service.held.length > 0
    onTriggered: service.releaseHeld()
  }

  function pointerEntered(deckKey) {
    collapseGrace.stop()
    if (expanded && (deckKey === undefined || openDeck === deckKey)) return
    commit(function() {
      service.expanded = true
      if (deckKey !== undefined) service.openDeck = deckKey
    })
  }
  function pointerLeft() { collapseGrace.restart() }

  // The deck stays open briefly after pointer exit. Keep the front buttons
  // in place through that grace period so the bottom edge cannot retreat.
  function showActions(front, deckOpen, hovered) {
    return deckOpen && (pointerIn || keyboardMode) ? hovered : front
  }

  // ------------------------------------------------------------- keyboard
  //
  // Notifications never take the keyboard on their own: a card grabbing focus
  // as it arrived would swallow whatever you were typing. A keybinding starts
  // this instead. The newest card is selected and its deck opened; arrows move
  // between cards, number keys press a button, Enter clicks the card, Delete
  // dismisses it, and Escape, any choice, or a few idle seconds give the
  // keyboard back.
  property bool keyboardMode: false
  property string keyboardKey: ""
  // Cards that fit only until selection showed their buttons, skipped for the
  // rest of this session so Down does not keep landing on them.
  property var keyboardRejected: ({})

  Timer { id: keyboardIdle; interval: 10000; onTriggered: service.stopKeyboard() }

  // Cards in the order they stand: deck by deck, front to back.
  function keyboardOrder() {
    var out = [], decks = layout.decks
    for (var i = 0; i < decks.length; i++)
      for (var j = 0; j < decks[i].rows.length; j++) out.push(String(decks[i].rows[j].key))
    return out
  }

  function selectCard(key) {
    var at = rowIndexFor(key)
    if (at < 0) return false
    keyboardKey = key
    hoverKey = key
    pointerEntered(Layout.groupKeyFor(toasts.get(at)))
    return true
  }

  function startKeyboard(key) {
    var order = keyboardOrder()
    if (!order.length) return false
    keyboardMode = true
    keyboardRejected = ({})
    selectCard(order.indexOf(key) >= 0 ? key : order[0])
    keyboardIdle.restart()
    return true
  }

  function stopKeyboard() {
    if (!keyboardMode) return
    keyboardIdle.stop()
    keyboardMode = false
    keyboardKey = ""
    // With the pointer over the deck, hover stays where the pointer put it.
    if (!pointerIn) {
      hoverKey = ""
      collapseGrace.restart()
    }
  }

  // The selected card went away: select the one that took its place, or the
  // nearest one above it on screen, or stop.
  function keepSelection(fromIndex) {
    if (!keyboardMode || rowIndexFor(keyboardKey) >= 0 && !leaving[keyboardKey]) return
    var order = keyboardOrder()
    for (var i = Math.min(Math.max(0, fromIndex), order.length - 1); i >= 0; i--) {
      if (!keyboardRejected[order[i]] && reachable(order[i])) { selectCard(order[i]); return }
    }
    stopKeyboard()
  }

  // The deck does not scroll, so a card that would open below the bottom of
  // the screen is out of reach, for the keyboard as for the pointer.
  function reachable(key) {
    var at = rowIndexFor(key)
    if (at < 0) return false
    var place = layoutWith(true, Layout.groupKeyFor(toasts.get(at))).placements[key]
    if (!place || place.hidden) return false
    var screen = null
    for (var s = 0; s < Quickshell.screens.length; s++)
      if (String(Quickshell.screens[s].name) === targetDisplayName) screen = Quickshell.screens[s]
    if (!screen) return true
    var room = screen.height - (atBottom ? marginsFor(targetDisplayName).bottom : marginsFor(targetDisplayName).top) - gap
    return place.y + (place.height || Style.space(58)) <= room
  }

  // Past cards that do not fit: the rest of a long deck can be out of reach
  // while the next deck, opened in its place, is not.
  function moveSelection(step) {
    var order = keyboardOrder()
    for (var next = order.indexOf(keyboardKey) + step; next >= 0 && next < order.length; next += step) {
      if (!keyboardRejected[order[next]] && reachable(order[next])) { selectCard(order[next]); return }
    }
  }

  // Selecting a card shows its buttons and opening its deck can open its body,
  // so it grows after reachable() said yes. Once it has, step back if it no
  // longer fits.
  function keepSelectionInReach() {
    if (!keyboardMode || reachable(keyboardKey)) return
    keyboardRejected[keyboardKey] = true
    var order = keyboardOrder()
    for (var i = order.indexOf(keyboardKey) - 1; i >= 0; i--) {
      if (!keyboardRejected[order[i]] && reachable(order[i])) { selectCard(order[i]); return }
    }
  }

  // The card's buttons in Delivery.deeds' order, which the card draws and
  // numbers in the same order.
  function deedsFor(key) {
    var at = rowIndexFor(key)
    return at < 0 ? [] : Delivery.deeds(toasts.get(at), actionsOf(key, refsRevision))
  }

  function runDeed(key, index) {
    var deed = deedsFor(key)[index]
    if (!deed) return false
    if (deed.kind === "code") copyCode(deed.value, key)
    else if (deed.kind === "exec") runExecAction(key, Number(deed.value))
    else invokeAction(key, String(deed.value))
    return true
  }

  // True when the key was ours.
  function keyboardPressed(key, text) {
    if (!keyboardMode) return false
    keyboardIdle.restart()
    var selected = keyboardKey
    if (key === Qt.Key_Escape) {
      stopKeyboard()
    } else if (key === Qt.Key_Down || key === Qt.Key_J || key === Qt.Key_Tab) {
      moveSelection(1)
    } else if (key === Qt.Key_Up || key === Qt.Key_K || key === Qt.Key_Backtab) {
      moveSelection(-1)
    } else if (key === Qt.Key_Return || key === Qt.Key_Enter) {
      stopKeyboard()
      activate(selected)
    } else if (key === Qt.Key_Delete || key === Qt.Key_Backspace) {
      var at = keyboardOrder().indexOf(selected)
      closeToast(selected, "dismissed")
      keepSelection(at)
    } else if (/^[1-9]$/.test(text)) {
      if (Number(text) <= deedsFor(selected).length) {
        stopKeyboard()
        runDeed(selected, Number(text) - 1)
      }
    } else {
      return false
    }
    return true
  }

  // Card sizes can change while placements or its inputs (toasts, expanded,
  // sole, hovered) are notifying: a new front card shows its buttons, a sole
  // card opens its body, or a single-line card expands for the close mark.
  // Applying sizes synchronously there reads placements in snapshot() and
  // bumps layoutRevision inside an active update (a binding loop). Defer
  // non-arriving updates to the next tick, preserving keyboard dismissal jumps.
  property var pendingSizes: ({})
  property bool jumpedSinceMove: false

  function queueSize(key, w, h) {
    if (key === arriving) {
      if (Math.abs((widths[key] || 0) - w) >= 0.5) widths[key] = w
      if (Math.abs((heights[key] || 0) - h) >= 0.5) heights[key] = h
      return
    }
    pendingSizes[key] = { width: w, height: h }
    Qt.callLater(flushSizes)
  }

  function flushSizes() {
    var queued = pendingSizes, instant = jumpedSinceMove
    pendingSizes = {}
    var entries = []
    for (var key in queued) {
      if (!liveKeys[key]) continue
      // A sender can revive a leaving card without changing its size again.
      if (leaving[key]) pendingSizes[key] = queued[key]
      else entries.push({ key: key, w: queued[key].width, h: queued[key].height })
    }
    applySizes(entries, instant)
    jumpedSinceMove = false
  }

  function applySizes(entries, instant) {
    var updates = [], allFresh = true, checkKeyboard = false
    for (var i = 0; i < entries.length; i++) {
      var e = entries[i], key = e.key
      var dw = Math.abs((widths[key] || 0) - e.w) >= 0.5
      var dh = Math.abs((heights[key] || 0) - e.h) >= 0.5
      if (!dw && !dh) continue
      updates.push({ key: key, w: e.w, h: e.h, dw: dw, dh: dh })
      if (!fresh[key]) allFresh = false
      if (dh && key === keyboardKey) checkKeyboard = true
    }
    if (!updates.length) return
    if (instant || (!expanded && !sceneRun.running && allFresh)) {
      for (var j = 0; j < updates.length; j++) {
        if (updates[j].dw) widths[updates[j].key] = updates[j].w
        if (updates[j].dh) heights[updates[j].key] = updates[j].h
      }
      land()
    } else {
      commit(function() {
        for (var k = 0; k < updates.length; k++) {
          if (updates[k].dw) service.widths[updates[k].key] = updates[k].w
          if (updates[k].dh) service.heights[updates[k].key] = updates[k].h
        }
      })
    }
    if (checkKeyboard) keepSelectionInReach()
  }

  // ------------------------------------------------------- the scene clock
  //
  // One clock for the whole deck: each card interpolates from `was` to its
  // placement by t. A Behavior per card would restart on every retarget.
  // Style's strong ease-out, with no overshoot: the cards answer at once and settle
  // without a bounce. Whatever leaves (a card, an open deck) goes quicker than
  // it came, since nobody is waiting on it.
  readonly property var sceneCurve: Style.easeOut
  readonly property int arriveDuration: 250
  readonly property int leaveDuration: 200
  property int sceneDuration: arriveDuration
  // How far a card drops in from, and rises by on its way out.
  readonly property real travel: Style.space(24)

  property real t: 1                 // 0..1, eased, shared by every card
  property var was: ({})             // where each card was when the target moved
  property real deckWas: 0
  // Set while a change lands without the clock, so the cards' text jumps too.
  property bool jumping: false

  NumberAnimation {
    id: sceneRun
    target: service; property: "t"; from: 0; to: 1
    duration: Math.max(1, Style.duration(service.sceneDuration))
    easing.type: Easing.Bezier
    easing.bezierCurve: service.sceneCurve
    onFinished: {
      service.finishLeaving()
      service.settled()
    }
  }

  function at(key, what) {
    var target = placements[key]
    if (!target) return 0
    var to = target[what]
    if (t >= 1) return to
    var from = was[key]
    if (!from || from[what] === undefined) return to
    return from[what] + (to - from[what]) * t
  }

  readonly property real deckHeight: t >= 1 ? layout.height
                                            : deckWas + (layout.height - deckWas) * t

  // Taken *before* a change: afterwards the layout binding already points at
  // the new target, so "was" and "to" would match and nothing would move.
  function snapshot() {
    var snap = {}
    for (var key in placements)
      snap[key] = { y: at(key, "y"), scale: at(key, "scale"),
                    opacity: at(key, "opacity"), height: at(key, "height"),
                    width: at(key, "width") }
    return snap
  }

  // Snapshot, change, then one move for everything from the same instant.
  function commit(change) {
    var snap = snapshot(), deckNow = deckHeight
    change()
    retarget(snap, deckNow, expanded ? arriveDuration : leaveDuration)
  }

  function retarget(snap, deckNow, duration) {
    if (!snap) { snap = snapshot(); deckNow = deckHeight }
    deckWas = deckNow
    was = snap
    sceneDuration = duration || arriveDuration
    jumpedSinceMove = false
    layoutRevision += 1
    t = 0
    sceneRun.restart()
  }

  // Keyboard dismissals skip the clock: everything jumps to its place.
  function land() {
    sceneRun.stop()
    jumpedSinceMove = true
    jumping = true
    layoutRevision += 1
    t = 1
    jumping = false
    Qt.callLater(landed)
  }

  // Cards come to rest when the clock finishes or a jump has been drawn.
  signal settled()
  // A move started after the jump settles on its own finish instead. Queued
  // sizes flush here too so a jump with no pending sizes clears the flag.
  function landed() {
    flushSizes()
    if (t >= 1) settled()
  }

  readonly property var layout: { const _ = layoutRevision; return layoutWith(expanded, openDeck) }

  // The deck as it would stand with this deck open; the keyboard asks before
  // it moves.
  function layoutWith(isExpanded, deckKey) {
    var rows = []
    for (var i = 0; i < toasts.count; i++) {
      var row = toasts.get(i)
      if (!leaving[row.key]) rows.push(row)   // a card on its way out takes no space
    }
    return Layout.compute(rows, {
      expanded: isExpanded,
      openDeck: deckKey,
      gap: gap,
      deckGap: Style.space(11),
      heightOf: function(key) { return service.heights[key] || Style.space(58) },
      widthOf: function(key) { return (service.widths && service.widths[key]) || service.notificationWidth }
    })
  }

  // A leaving card takes no room in the layout but keeps a placement of its
  // own, rising out of where it was while the others close over it.
  // Copied, not borrowed: writing it into layout.placements would mutate this
  // binding's own input while reading it.
  property var departures: ({})
  readonly property var placements: {
    var out = {}
    var base = layout.placements
    for (var k in base) out[k] = base[k]
    for (var key in leaving) if (departures[key]) out[key] = departures[key]
    return out
  }

  // Our own identity: the sender's id is reused by replaces_id.
  function nextKey() {
    var key
    do {
      keySeed += 1
      key = "n" + Date.now().toString(36) + keySeed.toString(36)
    } while (liveKeys[key])
    return key
  }

  function rowIndexFor(key) {
    for (var i = 0; i < toasts.count; i++)
      if (toasts.get(i).key === key) return i
    return -1
  }

  // id 0 means "a new notification", not "replace the one with id 0".
  function keyForOriginal(id) {
    if (!id) return ""
    for (var key in liveKeys)
      if (liveKeys[key].originalId === id && refs[key]) return key
    return ""
  }

  // The card a new notification repeats word for word (Store.isDuplicate),
  // shown or still waiting to be, offering the same buttons: Reply and Join
  // under the same words are two cards. One on its way out is left to go.
  function keyForDuplicate(row, notification) {
    var buttons = JSON.stringify(senderActions(notification))
    for (var key in liveKeys) {
      if (leaving[key]) continue
      var at = rowIndexFor(key)
      var shown = liveKeys[key].row || (at >= 0 ? toasts.get(at) : null)
      if (Store.isDuplicate(row, shown) && JSON.stringify(actionsOf(key)) === buttons) return key
    }
    return ""
  }

  // ------------------------------------------------------------- arrival
  function handleNotification(notification) {
    // Replacements reuse the same slot, including before its first insertion.
    var known = keyForOriginal(notification.id)
    if (Store.isOrphanedProgress(notification.hints, known)) {
      notification.tracked = false
      return
    }
    var row = Store.snapshot(notification, known, NotificationUrgency)
    // So does an identical copy under a new id: it takes over the card it
    // repeats, and the copy it supersedes is closed at its sender.
    var key = known || keyForDuplicate(row, notification) || nextKey()
    row.key = key
    // An unnamed sender's toast is grouped by its own key, known only now.
    row.groupKey = Markup.regroup(row)

    if (!reserveLive(key)) {
      notification.tracked = false
      return
    }
    liveKeys[key].originalId = notification.id || 0
    // Otherwise the object is destroyed when this handler returns.
    notification.tracked = true

    row.duration = durationFor(row)

    var previous = refs[key]
    refs[key] = notification
    refsRevision += 1
    if (previous !== notification) watchNotification(notification, key)
    if (previous && previous !== notification) {
      try { previous.tracked = false } catch (e) {}
    }

    deliver(key, row)
  }

  // A notification from the shell itself. It has no sender, so nothing crosses
  // D-Bus and no process starts; from here on it is a card like any other.
  function notify(summary, body, urgency) {
    var row = Store.normalise({ app: "omarchy-action", summary: summary, body: body, plainBody: true,
                                urgency: urgency, ts: Date.now() / 1000 })
    // A repeat within moments takes over the card it repeats, as a sender's would.
    var key = keyForDuplicate(row, null) || nextKey()
    if (!reserveLive(key)) return
    row.key = key
    row.groupKey = Markup.regroup(row)
    row.duration = durationFor(row)
    deliver(key, row)
  }

  function deliver(key, row) {
    // A replacement no longer waits for the picture of the card it took over.
    liveKeys[key].pictureEntry = null
    // Quiet (manual Do Not Disturb or a fullscreen window on the target display)
    // still records it (unless ephemeral), straight to history.
    var muted = Delivery.quietReason(row, doNotDisturb, fullscreenOn(targetDisplayName))
    if (muted) {
      if (!Delivery.isEphemeral(row)) {
        storeRecord(row, muted)
        // Drop any earlier live snapshot so closing a superseded visible card
        // cannot overwrite this newer update in history.
        storeDrop(key)
        keepPicture(row)
      }
      release(key, "expired")
      // A replacement for a card already on screen leaves that card as it was;
      // one still waiting to be shown is gone, and so is its saved row.
      if (rowIndexFor(key) < 0) {
        releaseLive(key)
        storeDrop(key)
      } else {
        liveKeys[key].row = null
      }
      return
    }

    storePut(row)

    // Only a new card waits while the deck is held; an update changes a card in place.
    if (service.holding() && service.rowIndexFor(key) < 0) {
      var pending = liveKeys[key]
      pending.row = row
      if (!pending.held) {
        pending.held = true
        service.held = service.held.concat([key])
      }
      return
    }

    service.showRow(row)
  }

  function watchNotification(notification, key) {
    var reservation = liveKeys[key]
    notification.closed.connect(function() {
      if (service.parked[key] === notification) delete service.parked[key]
      if (service.refs[key] !== notification) return
      delete service.refs[key]
      service.refsRevision += 1
      // Visible snapshots outlive their sender; pending rows must not appear
      // after the sender withdraws them.
      // One that stays for an answer goes with it: nobody hears its buttons now.
      if (service.rowIndexFor(key) < 0) service.finishClose(key, "closed")
      else if (notification.hints && notification.hints.resident === true) service.closeToast(key, "closed")
    })
    // NotificationServer emits onNotification only for new objects. A
    // replaces_id update mutates this QObject and emits its property signals,
    // so snapshot once after the whole update rather than once per field.
    var queued = false
    var refresh = function() {
      if (!queued) return
      queued = false
      if (reservation.refresh === refresh) reservation.refresh = null
      // An update to a parked notification is news: it arrives as a new card.
      if (service.parked[key] === notification) {
        delete service.parked[key]
        service.handleNotification(notification)
        return
      }
      if (service.liveKeys[key] !== reservation || service.refs[key] !== notification) return
      service.handleNotification(notification)
    }
    var schedule = function() {
      if (queued) return
      if (service.parked[key] !== notification
          && (service.liveKeys[key] !== reservation || service.refs[key] !== notification)) return
      queued = true
      reservation.refresh = refresh
      Qt.callLater(refresh)
    }
    var signals = [notification.summaryChanged, notification.bodyChanged,
                   notification.appNameChanged, notification.appIconChanged,
                   notification.imageChanged, notification.urgencyChanged,
                   notification.expireTimeoutChanged, notification.hintsChanged,
                   notification.actionsChanged]
    for (var i = 0; i < signals.length; i++) signals[i].connect(schedule)
  }

  // Qt.callLater: mutating the model while a Repeater is mid-incubation
  // crashes in QV4::Object::insertMember.
  function showRow(row) {
    var key = String(row.key || "")
    if (!reserveLive(key)) return
    var pending = liveKeys[key]
    pending.row = row
    pending.originalId = row.originalId || 0
    if (pending.held) {
      pending.held = false
      held = held.filter(function(heldKey) { return heldKey !== key })
    }
    if (pending.scheduled) return
    pending.scheduled = true
    Qt.callLater(function() {
      if (service.liveKeys[key] !== pending) return
      // This insertion may have been queued before a replaces_id update.
      // Consume that update first, including its quiet decision.
      if (pending.refresh) pending.refresh()
      pending.scheduled = false
      if (service.liveKeys[key] !== pending || pending.held || !pending.row) return
      var row = pending.row
      pending.row = null
      var at = service.rowIndexFor(key)
      var snap = service.snapshot(), deckNow = service.deckHeight
      if (at >= 0) {
        // A sender replacing a card on its way out gives it a fresh life:
        // it comes back, rather than leaving with the new words on it.
        if (service.leaving[key]) {
          service.unmarkLeaving(key)
          if (service.pendingSizes[key]) Qt.callLater(service.flushSizes)
        }
        Store.applyTo(toasts, at, row)      // an update, in place
        service.retarget(snap, deckNow)
      } else {
        service.pinDeckDisplay()
        // Before the insert: the delegate measures itself while it is built.
        service.fresh[key] = true
        service.arriving = key
        toasts.insert(0, row)
        service.arriving = ""
        // It drops in from just above where it lands, from under the bar for
        // the top card, and fades in on the way. Compute against current
        // measured sizes in case layout evaluated before Component.onCompleted.
        var landing = service.layoutWith(service.expanded, service.openDeck).placements[key]
        snap[key] = { y: (landing ? landing.y : 0) - service.travel,
                      scale: landing ? landing.scale : 1, opacity: 0,
                      height: landing ? landing.height : 0,
                      width: landing ? landing.width : service.notificationWidth }
        service.retarget(snap, deckNow, service.arriveDuration)
      }
    })
  }

  // Let go of the sender's object. Untracking tells it the notification
  // closed, which is when Chromium deletes the avatar it handed us.
  function release(key, reason) {
    var ref = refs[key]
    if (!ref) return
    // Clear identity before invoking the QObject: its close signal can run
    // synchronously and must not cancel a row or release a newer sender.
    delete refs[key]
    refsRevision += 1
    if (reason === "expired" && parkable(key, ref)) {
      parked[key] = ref
      // The sender stays open for clicks, but its file can still go on restart.
      if (picturePending(key) && !pictureHoldTimer.running) pictureHoldTimer.start()
      return
    }
    closeOnceDrawn(key, ref, function() {
      if (reason === "expired") ref.expire()
      else if (reason) ref.dismiss()
      else ref.tracked = false
    })
  }

  // Worth keeping open: a sender that answers a click, whose card history can
  // replay. A resident or progress card updates itself instead.
  function parkable(key, ref) {
    var row = Store.liveEntry(liveEntries, key) || Store.liveEntry(historyEntries, key)
    return !!row && !Delivery.isEphemeral(row)
      && (ref.actions || []).some(function(a) { return String(a.identifier) === "default" })
      && !(ref.hints && (ref.hints.resident === true || Store.progressOf(ref.hints) >= 0))
  }

  // Only what a replay can show stays open; the rest expires at its sender.
  function pruneParked() {
    var recent = historyEntries.slice(0, replayCount)
    Object.keys(parked).forEach(function(key) {
      if (Store.liveEntry(recent, key)) return
      if (service.pictureHolds.concat(stash.holds).some(function(hold) { return hold.key === key })) return
      var ref = service.parked[key]
      delete service.parked[key]
      service.closeOnceDrawn(key, ref, function() { ref.expire() })
    })
  }

  // A replayed card gets its sender back, if that is still open.
  function unpark(key) {
    var ref = parked[key]
    if (!ref) return
    delete parked[key]
    refs[key] = ref
    refsRevision += 1
    watchNotification(ref, key)
  }

  // ------------------------------------------------------------- departure
  //
  // A leaving row loses its layout room at once but keeps its model slot until
  // it has risen out of sight. Dismissed from the keyboard, it vanishes and
  // goes on the next tick instead: removing it from inside the delegate
  // handler that dismissed it would destroy that delegate mid-call.
  property var leaving: ({})

  function closeToast(key, reason, instant) { closeToasts([key], reason, instant) }

  // One move, or one jump, for the lot, however many cards leave together.
  function closeToasts(keys, reason, instant) {
    var next = {}, marked = false
    for (var k in leaving) next[k] = leaving[k]
    for (var i = 0; i < keys.length; i++) {
      var key = keys[i]
      if (next[key]) continue
      if (rowIndexFor(key) < 0) {
        finishClose(key, reason || "dismissed")
        continue
      }
      next[key] = reason || "dismissed"
      var ref = refs[key]
      if (ref && ref.hints && (ref.hints.resident === true || Store.progressOf(ref.hints) >= 0)) {
        // Tell the sender now, before a countdown or progress update can revive the departing card.
        liveKeys[key].row = null
        release(key, next[key])
      }
      marked = true
    }
    if (!marked) return
    if (instant) {
      jumping = true
      leaving = next
      jumping = false
      land()
      Qt.callLater(finishLeaving)
      return
    }
    var snap = snapshot(), deckNow = deckHeight
    var staying = 0
    for (var r = 0; r < toasts.count; r++) if (!next[toasts.get(r).key]) staying++
    var gone = {}
    for (var d in departures) gone[d] = departures[d]
    for (var j = 0; j < keys.length; j++) {
      var from = snap[keys[j]], place = placements[keys[j]]
      if (!next[keys[j]] || gone[keys[j]] || !from) continue
      // Under the cards closing in, so the one taking its place covers it on
      // the way up. Its text goes first, or it would read through them; the
      // last card keeps its words, with nothing to cover it.
      gone[keys[j]] = { y: from.y - travel, scale: from.scale, opacity: 0,
                        height: from.height, width: from.width,
                        z: 0, front: staying === 0, hidden: place ? place.hidden === true : true,
                        leaving: true, until: Date.now() + Style.duration(leaveDuration) }
    }
    departures = gone
    leaving = next
    retarget(snap, deckNow, leaveDuration)
    if (!departureDeadline.running) departureDeadline.start()
  }

  // A departure ends on its own clock, not the scene's: arrivals and updates
  // restart that, and a card updating every tick would otherwise keep every
  // closed card on screen, and counted against the limit, for good.
  Timer {
    id: departureDeadline
    interval: Math.max(1, Style.duration(service.leaveDuration))
    onTriggered: service.finishDeparted(Date.now())
  }

  function finishDeparted(now) {
    var keys = Object.keys(departures), waiting = false
    for (var i = 0; i < keys.length; i++) {
      if (departures[keys[i]].until <= now) finishClose(keys[i], leaving[keys[i]])
      else waiting = true
    }
    if (waiting) departureDeadline.restart()
  }

  function finishLeaving() {
    var keys = Object.keys(leaving)
    for (var i = 0; i < keys.length; i++) finishClose(keys[i], leaving[keys[i]])
  }

  function unmarkLeaving(key) {
    var rest = {}, stay = {}
    for (var k in leaving) if (k !== key) rest[k] = leaving[k]
    for (var g in departures) if (g !== key) stay[g] = departures[g]
    leaving = rest
    departures = stay
  }

  function finishClose(key, reason) {
    var at = rowIndexFor(key)
    delete pendingSizes[key]
    if (!liveKeys[key]) { unmarkLeaving(key); return }
    // Remove the row before unmarking leaving so layout never briefly sees
    // the closing card as live and front again.
    if (at >= 0) toasts.remove(at)
    unmarkLeaving(key)
    releaseLive(key)
    release(key, reason)
    delete heights[key]
    delete widths[key]
    delete fresh[key]
    // A placeholder (the empty-history notice) was never recorded.
    if (key.indexOf("placeholder") !== 0) storeClose(key, reason)
    layoutRevision += 1
  }

  // Over a snapshot of the keys, never over the model's count: closeToast marks
  // a row leaving rather than removing it, so a count loop never progresses.
  function clearAll(reason, instant) {
    var keys = Object.keys(liveKeys)
    closeToasts(keys, reason, instant)
    return keys.length
  }

  // The newest card still on screen, past any on their way out.
  function newestLive() {
    for (var i = 0; i < toasts.count; i++) {
      var key = String(toasts.get(i).key)
      if (!leaving[key]) return key
    }
    return ""
  }

  function dismissNewest(instant) {
    var key = newestLive()
    if (!key) return false
    closeToast(key, "dismissed", instant)
    return true
  }

  function dismissBySummary(summary) {
    var needle = String(summary || "")
    if (!needle) return false
    var seen = Object.create(null)
    var keys = []
    for (var i = 0; i < toasts.count; i++) {
      var row = toasts.get(i)
      if (String(row.summary || "").indexOf(needle) !== -1) {
        var key = String(row.key)
        seen[key] = true
        keys.push(key)
      }
    }
    for (var liveKey in liveKeys) {
      if (seen[liveKey]) continue
      var pending = liveKeys[liveKey]
      if (pending && pending.row && String(pending.row.summary || "").indexOf(needle) !== -1) {
        seen[liveKey] = true
        keys.push(liveKey)
      }
    }
    if (!keys.length) return false
    for (var m = 0; m < keys.length; m++)
      if (liveKeys[keys[m]]) liveKeys[keys[m]].row = null
    closeToasts(keys, "dismissed")
    return true
  }

  // The newest card, by what it offers, its click counting as one: with
  // nothing it is dismissed, with one thing that is done, and with more it
  // takes the keyboard so you can pick.
  function actOnNewest() {
    var key = newestLive()
    if (!key) return false
    var deeds = deedsFor(key).length
    var click = clickable(key)
    if (deeds + (click ? 1 : 0) > 1) startKeyboard(key)
    else if (click) activate(key, true)
    else if (deeds) runDeed(key, 0)
    else closeToast(key, "dismissed", true)
    return true
  }

  // Whether a click does something of the card's own: Omarchy's --exec
  // command, the sender's default action, the sender's own window, or a site
  // to go to. Focusing an app by its name alone does not count.
  function clickable(key) {
    var at = rowIndexFor(key)
    if (at < 0) return false
    var row = toasts.get(at)
    if (Security.parseExecArgv(row.execArgv)) return true
    var ref = refs[key]
    var actions = (ref && ref.actions) || []
    for (var i = 0; i < Math.min(actions.length, Security.MAX_ACTIONS); i++)
      if (String(actions[i].identifier) === "default") return true
    return !!(windowForPid(row.senderPid) || Markup.hostname(row.source) || String(row.link || ""))
  }

  // What the sender said can be done with this notification. A row restored
  // after a restart has no live sender, so it has none of these.
  function actionsOf(key, revision) { return senderActions(refs[key]) }

  function senderActions(ref) {
    var out = []
    if (!ref || !ref.actions) return out
    for (var i = 0; i < Math.min(ref.actions.length, Security.MAX_ACTIONS); i++) {
      var a = ref.actions[i]
      var identifier = String(a.identifier || "")
      if (identifier.length > Security.MAX_ACTION_ID || !identifier) continue
      if (identifier === "default") {
        // The card click already runs it.
        continue
      }
      var label = Security.bounded(String(a.text || identifier), Security.MAX_ACTION_LABEL)
      if (/^settings$/i.test(label) || /^settings$/i.test(identifier))
        continue
      out.push({ id: identifier, text: label })
    }
    return out
  }

  function invokeAction(key, identifier) {
    if (typeof identifier !== "string" || identifier.length > Security.MAX_ACTION_ID) return
    var ref = refs[key]
    var resident = ref && ref.hints && ref.hints.resident === true
    invokeSenderAction(key, identifier)
    if (!resident) closeToast(key, "activated")
  }

  // An --action button: its argv runs like the click command does.
  function runExecAction(key, index) {
    var at = rowIndexFor(key)
    var actions = Security.parseExecActions(at >= 0 ? toasts.get(at).execActions : "")
    if (!actions || index < 0 || index >= actions.length) return
    raiseUntil = 0
    Util.execArgv(actions[index].argv)
    closeToast(key, "activated")
  }

  function invokeSenderAction(key, identifier) {
    var ref = refs[key]
    if (!ref || !ref.actions) return false
    for (var i = 0; i < Math.min(ref.actions.length, Security.MAX_ACTIONS); i++) {
      if (String(ref.actions[i].identifier) === identifier) {
        // Read first: invoking closes the notification.
        var desktopEntry = ref.desktopEntry || ""
        try { ref.actions[i].invoke() } catch (e) { return false }
        // Copied: the row goes with its card, before the sender answers.
        var at = rowIndexFor(key)
        var row = at >= 0 ? toasts.get(at) : {}
        raiseFor = {
          pid: Number(row.senderPid || 0),
          source: String(row.source || ""),
          app: String(row.app || ""),
          desktopEntry: desktopEntry
        }
        raiseUntil = Date.now() + 3000
        return true
      }
    }
    return false
  }

  // The sender answers an action by raising its window, which Hyprland only
  // marks urgent: the click that asked for it landed here, so the sender has
  // no input of its own to show. That click is the consent, so a window of
  // the sender's going urgent right after an action is focused. Anyone else's
  // is left alone, and leaves the sender's still to come.
  property double raiseUntil: 0
  property var raiseFor: null

  function raiseUrgent(address) {
    if (Date.now() > raiseUntil || !raiseFor) return
    var want = "0x" + address
    var pid = raiseFor.pid
    var own = pid ? openWindows().filter(function(w) { return w.pid === pid }) : []
    if (!own.length) {
      own = windowsForSource(raiseFor.source).concat(windowsForSource(raiseFor.app))
      if (raiseFor.desktopEntry)
        own = own.concat(openWindows().filter(function(w) { return w.wmClass === raiseFor.desktopEntry }))
    }
    for (var i = 0; i < own.length; i++) {
      if (own[i].address !== want) continue
      raiseUntil = 0
      focusWindow(own[i])
      return
    }
  }

  // ------------------------------------------------------- source routing
  //
  // Which open window already shows the source: web apps carry their host in
  // the class (exact); a browser tab only in its title (cautious).

  // Whole words only: "slack" must not match "slackline".
  function wordIn(text, word) {
    var at = text.indexOf(word)
    while (at >= 0) {
      var before = at === 0 ? "" : text.charAt(at - 1)
      var after = text.charAt(at + word.length)
      if (!/[a-z0-9]/.test(before) && !/[a-z0-9]/.test(after)) return true
      at = text.indexOf(word, at + 1)
    }
    return false
  }

  function openWindows() {
    var list = Hyprland.toplevels ? Hyprland.toplevels.values : []
    var out = []
    for (var i = 0; i < list.length; i++) {
      var ipc = list[i].lastIpcObject
      var wmClass = String((ipc && ipc["class"]) || "")
      if (wmClass) out.push({ wmClass: wmClass,
                              title: String((ipc && ipc.title) || ""),
                              address: String((ipc && ipc.address) || ""),
                              pid: Number((ipc && ipc.pid) || 0),
                              // 0 is the window you are in, 1 the one before it.
                              focusOrder: Number(ipc && ipc.focusHistoryID !== undefined
                                                 ? ipc.focusHistoryID : 9999) })
    }
    return out
  }

  readonly property var browserClasses: /^(chrome|chromium|firefox|zen|brave|edge|vivaldi|helium)/

  // Every Chrome window title ends "- Google Chrome"; left on, a google.com
  // notification would match every Chrome window.
  readonly property var browserSuffix:
    /\s*[-–—|]\s*(google chrome|chromium|mozilla firefox|firefox|zen browser|brave origin|brave|microsoft edge|vivaldi|helium)\s*$/

  // Labels that name nobody: common subdomains and public suffixes.
  readonly property var genericLabels: ({ www: 1, app: 1, web: 1, my: 1, m: 1,
                                          mail: 1, com: 1, org: 1, net: 1,
                                          io: 1, co: 1, dev: 1, ai: 1, so: 1,
                                          site: 1, uk: 1 })

  // What to look for in a title, most telling first: "app.slack.com" gives
  // ["slack"], "news.ycombinator.com" gives ["news", "ycombinator"].
  function brandsOf(host) {
    var labels = String(host || "").toLowerCase().split(".")
    var out = []
    for (var i = 0; i < labels.length; i++) {
      if (labels[i].length >= 4 && !genericLabels[labels[i]]) { out.push(labels[i]); break }
    }
    var registered = labels.length >= 2 ? labels[labels.length - 2] : ""
    if (registered.length >= 4 && !genericLabels[registered] && out.indexOf(registered) < 0)
      out.push(registered)
    return out
  }

  // The sender process's own window: the one identity that is never a guess.
  function windowForPid(pid) {
    var want = Number(pid || 0)
    if (!want) return null
    var windows = openWindows()
    for (var i = 0; i < windows.length; i++)
      if (windows[i].pid === want) return windows[i]
    return null
  }

  // Of several windows that all match, the one you were in most recently.
  function mostRecent(candidates) {
    if (!candidates.length) return null
    var best = candidates[0]
    for (var i = 1; i < candidates.length; i++)
      if (candidates[i].focusOrder < best.focusOrder) best = candidates[i]
    return best
  }

  function windowForSource(source) { return mostRecent(windowsForSource(source)) }

  // Every window showing the source, by the most telling match there is.
  function windowsForSource(source) {
    var name = String(source || "").toLowerCase()
    if (!name) return []
    var windows = openWindows()
    var i

    var found = []
    if (name.indexOf(".") > 0) {
      for (i = 0; i < windows.length; i++)
        if (windows[i].wmClass.toLowerCase().indexOf(name) >= 0) found.push(windows[i])
      if (found.length) return found

      // A browser tab, then. Browsers only: "slack" in an editor's title is a filename.
      var brands = brandsOf(name)
      for (var b = 0; b < brands.length; b++) {
        found = []
        for (i = 0; i < windows.length; i++) {
          if (!browserClasses.test(windows[i].wmClass.toLowerCase())) continue
          var title = windows[i].title.toLowerCase().replace(browserSuffix, "")
          if (wordIn(title, brands[b])) found.push(windows[i])
        }
        if (found.length) return found
      }
      return []
    }

    // Not a host (an app name, say "Signal"): match whole web-app host
    // labels and native classes, never shorter than four characters.
    var slug = name.replace(/[^a-z0-9]+/g, "")
    if (slug.length < 4) return []
    // Several words also match a class ending in them: "Telegram Desktop" is
    // org.telegram.desktop, "Brave Browser" brave-browser.
    var words = name.split(/[^a-z0-9]+/).filter(function(w) { return w })
    var tail = words.length > 1 ? "." + words.join(".") : ""
    found = []
    for (i = 0; i < windows.length; i++) {
      var lower = windows[i].wmClass.toLowerCase()
      if (lower === slug) { found.push(windows[i]); continue }
      var dotted = "." + lower.replace(/[^a-z0-9]+/g, ".")
      if (tail && dotted.slice(-tail.length) === tail) { found.push(windows[i]); continue }
      if (lower.indexOf("chrome-") !== 0) continue
      var labels = lower.substring(7).split("__")[0].split(".")
      for (var l = 0; l < labels.length; l++)
        if (labels[l] === slug) { found.push(windows[i]); break }
    }
    return found
  }

  // By address, because a class is not an identity.
  function focusWindow(win) {
    if (!win) return
    if (!/^0x[0-9a-f]+$/i.test(String(win.address || ""))) return
    Hyprland.dispatch('hl.dsp.focus({window = hl.get_window("address:' + win.address + '")})')
  }

  // A click: Omarchy's own --exec command first, then the sender's default
  // action, then its window, then its site.
  function activate(key, instant) {
    // A newer choice outranks the answer still owed to an older one.
    raiseUntil = 0
    var at = rowIndexFor(key)
    var row = at >= 0 ? toasts.get(at) : null
    var argv = Security.parseExecArgv(row ? row.execArgv : "")
    if (argv) {
      // Detached through bash positional parameters, never a shell string, and
      // outliving the shell, which installer toasts restart on their first act.
      Util.execArgv(argv)
      closeToast(key, "activated", instant)
      return
    }

    var handled = invokeSenderAction(key, "default")
    if (!handled && row) {
      // Source first, link last: a Slack message quoting a link is still a
      // Slack notification, and that link is clickable in its text.
      var win = windowForPid(row.senderPid) || windowForSource(row.source)
      if (win) focusWindow(win)
      else if (Markup.hostname(row.source))
        Security.openExternalUrl("https://" + Markup.hostname(row.source) + "/")
      else if (String(row.link || "")) Security.openExternalUrl(String(row.link))
      else if (String(row.app || "")) Util.execArgv(["omarchy-hyprland-focus-app", String(row.app)])
    }
    closeToast(key, "activated", instant)
  }

  // -------------------------------------------------------------- codes
  //
  // Copying the code Detect.js found in a card.
  Process { id: clipProc; running: false }

  function runClip(args) {
    clipProc.running = false
    clipProc.command = args
    clipProc.running = true
  }

  // A code is kept out of clipboard history (--sensitive) and cleared after a
  // while, but only if it is still what is on the clipboard.
  property string secretHeld: ""

  function copySecret(text) {
    var value = String(text || "")
    if (!value || value.length > 64) return
    runClip(["wl-copy", "--sensitive", "--", value])
    secretHeld = value
    secretLife.restart()
  }

  Timer {
    id: secretLife
    interval: 60000
    onTriggered: clipReader.running = true
  }

  Process {
    id: clipReader
    running: false
    command: ["wl-paste", "--no-newline"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        if (String(text) === service.secretHeld && service.secretHeld)
          service.runClip(["wl-copy", "--clear"])
        service.secretHeld = ""
      }
    }
  }

  function copyCode(value, key) {
    var at = rowIndexFor(String(key || ""))
    var codes = at >= 0 ? String(toasts.get(at).codes) : ""
    if (at < 0 || codes.split(" ").indexOf(String(value)) < 0) return
    copySecret(value)
    // A copied code finishes its card unless it carried several, a moment
    // after the press so the button's tick is seen.
    if (codes.indexOf(" ") <= 0) codeTaken.keys = codeTaken.keys.concat([String(key)])
  }

  Timer {
    id: codeTaken
    property var keys: []
    interval: 900
    repeat: true
    running: keys.length > 0
    onTriggered: {
      var pending = keys
      keys = []
      for (var i = 0; i < pending.length; i++) service.closeToast(pending[i], "activated")
    }
  }

  // ------------------------------------------------------------- store
  //
  // State, not cache, in ~/.local/state/omarchy/notifications/: live.json (on
  // screen), history.json and quiet.json, formats in Store.js. Each file is
  // read once at startup and rewritten whole a moment after it changes, so a
  // burst of arrivals writes it once.
  readonly property string stateDir: Quickshell.env("HOME") + "/.local/state/omarchy/notifications"
  property bool storeReady: false
  property bool liveLoaded: false
  property bool historyLoaded: false
  property bool quietLoaded: false
  // Persisted rows: on screen oldest first, history newest first.
  property var liveEntries: []
  property var historyEntries: []
  property var unsaved: ({})
  property var storeReloads: ({})

  function storePut(row) {
    // The transient hint asks to by-pass persistence: such a card is not
    // restored after a restart or kept in history, and its sender sends it
    // again when it still applies. An update that turns a card transient takes
    // its stored row out.
    if (row.transient) {
      storeDrop(row.key)
      return
    }
    liveEntries = Store.putLive(liveEntries, Store.persistable(row))
    saveSoon("live")
    keepPicture(row)
  }

  // A row that closes moves from live to history.
  function storeClose(key, reason) {
    var entry = Store.liveEntry(liveEntries, key)
    if (!entry) return
    storeDrop(key)
    storeRecord(entry, reason)
  }

  function storeDrop(key) {
    if (!Store.liveEntry(liveEntries, key)) return
    liveEntries = Store.dropLive(liveEntries, key)
    saveSoon("live")
  }

  // ---------------------------------------------------- kept pictures
  //
  // The picture of each stored row, drawn small into images/<key>.png, so the
  // card has it after a restart and when history brings it back. One at a
  // time, by the `keeper` in one of the windows; a file goes once neither live
  // nor history has a row for it.
  readonly property string pictureDir: stateDir + "/images"
  property var pictureFiles: ({})
  property var pictureQueue: []
  property var pictureJob: null
  // A window that can draw: the deck's, else any not stepping aside.
  readonly property string pictureDisplay: toasts.count > 0 || !fullscreenOn(targetDisplayName) ? targetDisplayName
    : displayNames.filter(function(name) { return !service.fullscreenOn(name) })[0] || ""

  function storedEntry(key) { return Store.liveEntry(liveEntries, key) || Store.liveEntry(historyEntries, key) }

  // Called once the row is stored. An update replaces the picture, or its turn.
  function keepPicture(row) {
    var url = Store.pictureUrl(row)
    pictureQueue = pictureQueue.filter(function(job) { return job.key !== row.key })
    if (pictureJob && pictureJob.key === row.key) finishPicture(pictureJob, null)
    if (!url) return
    pictureQueue = pictureQueue.concat([{ key: row.key, url: url, path: Security.localImagePath(row.image) }])
    nextPicture()
  }

  function picturePending(key) {
    return (!!pictureJob && pictureJob.key === key) || pictureQueue.some(function(job) { return job.key === key })
  }

  function nextPicture() {
    if (pictureJob || !storeReady) return
    pictureQueue = pictureQueue.filter(function(job) { return !!service.storedEntry(job.key) })
    if (pictureQueue.length === 0) return
    var job = pictureQueue[0]
    pictureQueue = pictureQueue.slice(1)
    pictureJob = job
  }

  // `save` writes the file, and runs only while there is a row to own it.
  function finishPicture(job, save) {
    if (!job || pictureJob !== job) return
    var entry = storedEntry(job.key)
    var path = Store.pictureFile(pictureDir, job.key)
    if (save && entry && save(path)) {
      pictureFiles[job.key + ".png"] = true
      liveEntries = Store.markPictured(liveEntries, job.key)
      historyEntries = Store.markPictured(historyEntries, job.key)
      // Opening history can itself wake the keeper on a fullscreen display.
      // Fill in every copy of this entry, even one still waiting for insertion.
      for (var key in liveKeys) {
        var pending = liveKeys[key]
        if (pending.pictureEntry !== entry) continue
        pending.pictureEntry = null
        if (pending.row) pending.row.image = path
        else {
          var at = rowIndexFor(key)
          if (at >= 0) toasts.setProperty(at, "image", path)
        }
      }
      saveSoon("live")
      saveSoon("history")
    }
    pictureJob = null
    letGo(job.key)
    saveTimer.start()
    // Later, so the keeper lets go of this picture before it is given another.
    Qt.callLater(nextPicture)
  }

  // A sender deletes its picture once told its notification closed, so that
  // waits for the drawing. When no window draws in time (a fullscreen window
  // on the only display, or a display that is off), a picture file is copied
  // as it is, to be drawn later. In-memory pixels only live as long as the
  // notification, so that one stays open until they are drawn. It is parked
  // meanwhile: an update still arrives, and a replay gets its sender back.
  property var pictureHolds: []
  function closeOnceDrawn(key, ref, tell) {
    var close = function() { try { tell() } catch (e) {} }
    if (!picturePending(key) || !storedEntry(key)) { close(); return }
    parked[key] = ref
    pictureHolds = pictureHolds.concat([{ key: key, close: function() {
      if (service.parked[key] !== ref) return
      delete service.parked[key]
      close()
    } }])
    if (!pictureHoldTimer.running) pictureHoldTimer.start()
  }

  function letGo(key) {
    var due = pictureHolds.filter(function(hold) { return hold.key === key })
    pictureHolds = pictureHolds.filter(function(hold) { return hold.key !== key })
    due.forEach(function(hold) { hold.close() })
  }

  Timer { id: pictureHoldTimer; interval: 2000; onTriggered: service.stashPictures() }

  function stashPictures() {
    if (stash.running) { pictureHoldTimer.restart(); return }
    var pending = pictureQueue.concat(pictureJob ? [pictureJob] : [])
    var isPixels = function(hold) {
      return !!service.storedEntry(hold.key) && pending.some(function(job) { return job.key === hold.key && !job.path })
    }
    var holds = pictureHolds.filter(function(hold) { return !isPixels(hold) })
    pictureHolds = pictureHolds.filter(isPixels)
    var jobs = pending.filter(function(job) {
      return job.path && !job.copied && (service.parked[job.key] || holds.some(function(hold) { return hold.key === job.key }))
    })
    if (jobs.length === 0) { holds.forEach(function(hold) { hold.close() }); return }
    stash.holds = holds
    stash.jobs = jobs
    var pairs = []
    jobs.forEach(function(job) {
      service.pictureFiles[job.key + ".src"] = true
      pairs.push(job.path, job.key + ".src")
    })
    stash.command = ["bash", "-c", stash.script, "omarchy-notifications-pictures", pictureDir].concat(pairs)
    stash.running = true
  }

  function stashed(names) {
    stash.jobs.forEach(function(job) {
      if (names.indexOf(job.key + ".src") < 0) return
      job.url = Security.localImageUrl(service.pictureDir + "/" + job.key + ".src")
      job.copied = true
    })
    var holds = stash.holds
    stash.jobs = []
    stash.holds = []
    holds.forEach(function(hold) { hold.close() })
    saveTimer.start()
  }

  // Prints the name of each file it copied. The path is the sender's: it may
  // grow, or be something that never ends.
  Process {
    id: stash
    property var jobs: []
    property var holds: []
    readonly property string script:
      "umask 077\n" +
      "cd -- \"$1\" || exit 1\n" +
      "shift\n" +
      "limit=$((16 * 1024 * 1024))\n" +
      "while (($# >= 2)); do\n" +
      "  if [[ -f $1 ]] && timeout 5 head -c $((limit + 1)) -- \"$1\" >\"$2.tmp\" && (($(stat -c %s -- \"$2.tmp\") <= limit)); then\n" +
      "    mv -f -- \"$2.tmp\" \"$2\" && echo \"$2\"\n" +
      "  else\n" +
      "    rm -f -- \"$2.tmp\"\n" +
      "  fi\n" +
      "  shift 2\n" +
      "done\n"
    stdout: StdioCollector { id: stashedOutput; waitForEnd: true }
    onExited: service.stashed(stashedOutput.text.split("\n"))
  }

  // A file copied just before a restart still waits to be drawn, and its
  // sender's own is gone.
  function resumePictures() {
    if (!liveLoaded || !historyLoaded) return
    Object.keys(pictureFiles).forEach(function(name) {
      var key = name.replace(/\.src$/, "")
      if (key === name || !service.storedEntry(key) || service.picturePending(key)) return
      var path = service.pictureDir + "/" + name
      service.pictureQueue = service.pictureQueue.concat([{ key: key, url: Security.localImageUrl(path), path: path }])
    })
    nextPicture()
  }

  function sweepPictures() {
    if (!liveLoaded || !historyLoaded) return
    var stray = Object.keys(pictureFiles).filter(function(name) {
      var key = name.replace(/\..*$/, "")
      var entry = service.storedEntry(key)
      return !(entry && entry.pictured && name === key + ".png") && !service.picturePending(key)
    })
    if (stray.length === 0) return
    stray.forEach(function(name) { delete service.pictureFiles[name] })
    Quickshell.execDetached(["rm", "-f", "--"].concat(stray.map(function(name) { return service.pictureDir + "/" + name })))
  }

  // Straight to history: a row that closed, or one quiet kept off the screen.
  function storeRecord(row, reason) {
    var now = Date.now() / 1000
    historyEntries = Store.addHistory(historyEntries, Store.closedEntry(row, reason, now), now)
    pruneParked()
    saveSoon("history")
  }

  // History as of now: rows past their retention go, from disk too.
  function currentHistory() {
    var kept = Store.retain(historyEntries, Date.now() / 1000)
    if (kept.length !== historyEntries.length) {
      historyEntries = kept
      saveSoon("history")
    }
    return kept
  }

  function saveSoon(file) {
    unsaved[file] = true
    if (!saveTimer.running) saveTimer.start()
  }

  // Started, never restarted, so a flood still writes every quarter second.
  Timer {
    id: saveTimer
    interval: 250
    onTriggered: service.flushStore()
  }

  // A file is written only once it has been read, so startup never
  // overwrites what the last session left; its loader saves again.
  function flushStore(closing) {
    sweepPictures()
    if (unsaved.live && liveLoaded) flushFile("live", liveFile, Store.serialise(liveEntries), closing)
    if (unsaved.history && historyLoaded) flushFile("history", historyFile, Store.serialise(historyEntries), closing)
    if (unsaved.quiet && quietLoaded) flushFile("quiet", quietFile, Store.serialiseQuiet({ dnd: doNotDisturb }), closing)
  }

  function flushFile(file, view, contents, closing) {
    if (storeReloads[file] === "reading") return
    if (storeReloads[file] === "failed") {
      if (closing) return
      // FileView caches even failed writes and skips identical text until reloaded.
      storeReloads[file] = "reading"
      view.reload()
      return
    }
    delete unsaved[file]
    view.setText(contents)
  }

  function storeSaveFailed(file, error) {
    unsaved[file] = true
    storeReloads[file] = "failed"
    console.warn("Could not save notification " + file + " state (FileView error " + error + ")")
  }

  function storeRead(file, load, text) {
    if (storeReloads[file] === "reading") {
      storeResumed(file)
    } else {
      load(text)
    }
  }

  function storeResumed(file) {
    if (!storeReloads[file]) return
    // A newer write can finish in place of a reload. Defer the next write in either case.
    delete storeReloads[file]
    saveSoon(file)
  }

  function loadLive(text) {
    if (liveLoaded) return
    var stored = Store.parseLive(text)
    liveLoaded = true
    restoreRows(stored, false)
    // A row with no room to come back is not on screen to close later, and
    // anything that arrived while the file was being read is newer.
    liveEntries = Store.mergeLive(stored.filter(function(entry) { return !!service.liveKeys[entry.key] }), liveEntries)
    if (unsaved.live || Store.serialise(liveEntries) !== String(text)) saveSoon("live")
    resumePictures()
    // A flush also sweeps the pictures the last session left behind.
    saveTimer.start()
  }

  function loadHistory(text) {
    if (historyLoaded) return
    historyEntries = Store.retain(historyEntries.concat(Store.parseHistory(text)), Date.now() / 1000)
    historyLoaded = true
    if (unsaved.history || Store.serialise(historyEntries) !== String(text)) saveSoon("history")
    resumePictures()
    saveTimer.start()
  }

  function loadQuiet(text) {
    if (quietLoaded) return
    applyQuiet(Store.parseQuiet(text))
  }

  function applyQuiet(read) {
    if (quietLoaded) return
    if (read) {
      doNotDisturb = read.dnd
    }
    quietLoaded = true
    if (unsaved.quiet) saveSoon("quiet")
  }

  // The files exist before anything writes them, at 0600; an atomic write
  // keeps the mode of the file it replaces.
  FileView {
    id: liveFile
    path: service.storeReady ? service.stateDir + "/live.json" : ""
    atomicWrites: true
    printErrors: false
    onLoaded: service.storeRead("live", service.loadLive, text())
    onLoadFailed: service.storeRead("live", service.loadLive, "")
    onSaveFailed: function(error) { service.storeSaveFailed("live", error) }
    onSaved: service.storeResumed("live")
  }

  FileView {
    id: historyFile
    path: service.storeReady ? service.stateDir + "/history.json" : ""
    atomicWrites: true
    printErrors: false
    onLoaded: service.storeRead("history", service.loadHistory, text())
    onLoadFailed: service.storeRead("history", service.loadHistory, "")
    onSaveFailed: function(error) { service.storeSaveFailed("history", error) }
    onSaved: service.storeResumed("history")
  }

  FileView {
    id: quietFile
    path: service.storeReady ? service.stateDir + "/quiet.json" : ""
    atomicWrites: true
    printErrors: false
    onLoaded: service.storeRead("quiet", service.loadQuiet, text())
    onLoadFailed: service.storeRead("quiet", service.loadQuiet, "")
    onSaveFailed: function(error) { service.storeSaveFailed("quiet", error) }
    onSaved: service.storeResumed("quiet")
  }

  // Once at startup: the private directory and its files. Older layouts'
  // leftovers are removed by a migration.
  Process {
    id: storePrepare
    command: ["bash", "-c",
      "umask 077\n" +
      "dir=$1\n" +
      "mkdir -p -- \"$dir\" && chmod 700 -- \"$dir\" || exit 1\n" +
      "for name in live.json history.json quiet.json; do\n" +
      "  file=$dir/$name\n" +
      "  if [[ -L $file ]]; then rm -f -- \"$file\"; fi\n" +
      "  if [[ -f $file ]]; then chmod 600 -- \"$file\"; elif [[ ! -e $file ]]; then : >\"$file\"; fi\n" +
      "done\n" +
      "if [[ -L $dir/images ]]; then rm -f -- \"$dir/images\"; fi\n" +
      "mkdir -p -- \"$dir/images\" && chmod 700 -- \"$dir/images\" || exit 0\n" +
      "cd -- \"$dir/images\" && for name in *; do if [[ -e $name || -L $name ]]; then echo \"$name\"; fi; done\n",
      "omarchy-notifications-state", service.stateDir]
    stdout: StdioCollector { id: foundPicturesOutput; waitForEnd: true }
    onExited: function(code) {
      foundPicturesOutput.text.split("\n").forEach(function(name) { if (name) service.pictureFiles[name] = true })
      service.storeReady = code === 0
      service.nextPicture()
    }
  }

  Component.onCompleted: storePrepare.running = true
  // A reload or a clean exit inside the save delay still writes.
  Component.onDestruction: flushStore(true)

  function restoreRows(rows, replay) {
    // Restore is oldest first; history is newest first. Both insert at zero.
    for (var i = replay ? rows.length - 1 : 0;
         replay ? i >= 0 : i < rows.length; i += replay ? -1 : 1) {
      var row = Store.restored(rows[i], pictureDir)
      if (!row) continue
      if (liveKeys[row.key]) {
        // Startup must not overwrite a newer live arrival. Replaying the same
        // entry deliberately creates a separate card.
        if (!replay) continue
        row.key = nextKey()
        row.groupKey = Markup.regroup(row)
      }
      if (!reserveLive(row.key)) break
      // Replays can have different display keys but share the same stored entry.
      if (!row.image) liveKeys[row.key].pictureEntry = rows[i]
      if (replay) unpark(row.key)
      showRow(row)
    }
  }

  // ------------------------------------------------------------- server
  NotificationServer {
    id: server
    keepOnReload: false
    imageSupported: true
    actionsSupported: true
    bodyMarkupSupported: true
    bodyHyperlinksSupported: true
    persistenceSupported: true

    onNotification: function(notification) { service.handleNotification(notification) }
  }

  // ------------------------------------------------------------- history replay
  //
  // The last few come back as restored rows with a short grace, and with their
  // sender while it is still open.
  readonly property int replayCount: 6

  function replayHistory() {
    var rows = currentHistory().slice(0, replayCount)
    // Replaying nothing at all looks like a dead keybinding, so say so.
    if (rows.length === 0) showPlaceholder(I18n.t("notifications.noneRecent"))
    else restoreRows(rows, true)
  }

  function showPlaceholder(summary) {
    var key = "placeholder" + nextKey()
    if (!reserveLive(key)) return
    var row = Store.normalise({ key: key, app: "omarchy-action", summary: summary, glyph: "\u{f009a}",
                                urgency: NotificationUrgency.Low, ts: Date.now() / 1000 })
    row.duration = lowDuration
    row.restored = true
    showRow(row)
  }

  // ------------------------------------------------------------- IPC
  //
  // Keybindings run these handlers directly as global shortcuts, with no client to spawn.
  function runShortcut(method) {
    if (typeof ipcHandler[method] !== "function") return false
    ipcHandler[method]()
    return true
  }

  ShellIpc {
    id: ipcHandler
    target: "notifications"

    function ping(): string { return "ok" }

    function isDnd(): string { return service.doNotDisturb ? "on" : "off" }

    // What Util.notify calls: a card from the shell's own code.
    function notify(summary: string, body: string, urgency: string): void {
      var level = urgency === "critical" ? NotificationUrgency.Critical
                : urgency === "low" ? NotificationUrgency.Low : NotificationUrgency.Normal
      service.notify(summary, body, level)
    }

    function toggleDnd(): string {
      service.setDoNotDisturb(!service.doNotDisturb)
      return isDnd()
    }

    function setDnd(value: string): string {
      var v = String(value || "").toLowerCase()
      service.setDoNotDisturb(v === "true" || v === "1" || v === "on" || v === "yes")
      return isDnd()
    }

    // Dismiss, press the one button on, or focus the newest card on screen.
    // These are what the keybindings run, and a keypress is answered at once,
    // without motion.
    function act(): string { return service.actOnNewest() ? "ok" : "none" }

    // Dismiss the newest card on screen.
    function dismissOne(): string { return service.dismissNewest(true) ? "ok" : "none" }

    // Every card, every stack.
    function dismissAll(): string { service.clearAll("dismissed", true); return "ok" }

    // Click the newest card, as the pointer would.
    function invokeLast(): string {
      var key = service.newestLive()
      if (!key) return "none"
      service.activate(key, true)
      return "ok"
    }

    // Press button n (from 1) on the newest card.
    function invokeAction(n: int): string {
      var key = service.newestLive()
      if (!key) return "none"
      return service.runDeed(key, n - 1) ? "ok" : "none"
    }

    // Hand the keyboard to the notifications until Escape or a choice.
    function keyboard(): string {
      if (service.keyboardMode) { service.stopKeyboard(); return "off" }
      return service.startKeyboard() ? "on" : "none"
    }

    // Put the last few back on screen.
    function showHistory(): string { service.replayHistory(); return "ok" }

    // Two installs can have the same title while one waits for the other.
    function dismissId(notificationId: int): string {
      var key = service.keyForOriginal(notificationId)
      if (!key) return "none"
      service.closeToast(key, "dismissed")
      return "ok"
    }

    // Take cards off the screen by summary substring, used by the first-run
    // notifications once their action has been clicked.
    function dismiss(summary: string): string {
      return service.dismissBySummary(summary) ? "ok" : "none"
    }

    function count(): string { return String(toasts.count) }

    // Open the deck as hovering would, or close it again. A headless session
    // has no pointer.
    function expand(): string {
      if (service.expanded) {
        service.commit(function() {
          service.expanded = false; service.openDeck = ""; service.hoverKey = ""
        })
      } else if (toasts.count > 0) {
        var front = toasts.get(0)
        service.pointerEntered(Layout.groupKeyFor(front))
        service.hoverKey = String(front.key)
      } else {
        service.pointerEntered(undefined)
      }
      return service.expanded ? "expanded" : "collapsed"
    }


    // What the daemon thinks is true, for scripts to check.
    function probe(): string {
      return JSON.stringify({ toasts: toasts.count,
        doNotDisturb: service.doNotDisturb, expanded: service.expanded,
        keyboardMode: service.keyboardMode, keyboardKey: service.keyboardKey,
        displays: service.displayNames, focusedDisplay: service.focusedDisplayName,
        targetDisplay: service.targetDisplayName,
        notificationDisplays: service.displayNames.filter(function(name) { return service.showsOn(name) }),
        surfaces: service.surfaceStates() })
    }
  }

  // ------------------------------------------------------------- surface
  //
  // Keep idle layers mapped at 1x1 so remapping never disturbs focus or a
  // scrolling layout's viewport, while avoiding an empty full-height Glassy
  // blur strip every frame (using 1x1 instead of BackgroundEffect.blurRegion
  // keeps Hyprland layer rules such as a user's `blur = false` authoritative).
  // While any toast is live (including dismissal), hold a constant width and
  // full height so visible card buffers are never rescaled. An idle layer over
  // a fullscreen window unmaps to allow direct scanout.
  Variants {
    id: surfaceVariants
    model: Quickshell.screens

    PanelWindow {
      id: surface
      required property var modelData
      screen: modelData
      readonly property bool showingNotifications: service.showsOn(String(modelData.name))
      readonly property var margins: service.marginsFor(String(modelData.name))
      readonly property int maxCardWidth: Math.min(service.maxNotificationWidth,
          Math.max(service.notificationWidth, Math.round(screen.width * 0.6)))
      readonly property bool stepAside: service.fullscreenOn(String(modelData.name))
      readonly property bool hasSomethingToShow: showingNotifications && toasts.count > 0
      visible: !stepAside || hasSomethingToShow
      color: "transparent"

      WlrLayershell.namespace: "omarchy-notifications"
      // Below the boot cover, which is also an overlay, until it has gone.
      WlrLayershell.layer: service.shell && service.shell.bootIntro && service.shell.bootIntro.startupPending
        ? WlrLayer.Top : WlrLayer.Overlay
      readonly property bool takesKeyboard: service.keyboardMode && service.targetDisplayName === String(modelData.name)
      WlrLayershell.keyboardFocus: takesKeyboard ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
      exclusionMode: ExclusionMode.Ignore

      // Collapse idle layers to 1x1 (fully transparent) so Glassy blur never
      // processes an empty strip; hold constant width and full height while
      // any toast remains in `toasts`, including during dismissal.
      anchors { top: true; bottom: surface.hasSomethingToShow; right: !service.onLeft; left: service.onLeft }
      implicitWidth: surface.hasSomethingToShow ? clipper.width + Style.space(10) : 1
      implicitHeight: surface.hasSomethingToShow ? 0 : 1

      mask: Region { item: surface.showingNotifications ? deck : null }

      Item {
        focus: surface.takesKeyboard
        Keys.onPressed: function(event) {
          event.accepted = service.keyboardPressed(event.key, event.text)
        }
      }

      // Draws a card's picture small, out of sight, for the store to keep.
      Image {
        id: keeper
        readonly property var job: surface.visible && service.pictureDisplay === String(surface.modelData.name) ? service.pictureJob : null
        x: -10000
        source: job ? job.url : ""
        sourceSize: Qt.size(Store.PICTURE_SIZE, Store.PICTURE_SIZE)
        fillMode: Image.PreserveAspectFit
        asynchronous: true
        cache: false
        // Mapping the surface can reload the same image at a new scale while
        // a grab is in flight. The earlier grab can come back transparent.
        property int loadRevision: 0
        onStatusChanged: {
          var revision = ++loadRevision
          var asked = job
          if (!asked) return
          if (status === Image.Error) {
            service.finishPicture(asked, null)
          } else if (status === Image.Ready) {
            // sourceSize bounds the decoding but only the shorter side of the
            // result, and a grab is multiplied by the display's scale.
            var scale = Store.pictureScale(implicitWidth, implicitHeight, Screen.devicePixelRatio)
            var started = grabToImage(function(result) {
              if (revision !== keeper.loadRevision) return
              service.finishPicture(asked, function(path) { return result.saveToFile(path) })
            }, Qt.size(implicitWidth * scale, implicitHeight * scale))
            if (!started) service.finishPicture(asked, null)
          }
        }
      }

      Item {
        id: clipper
        visible: surface.showingNotifications
        x: service.onLeft ? 0 : parent.width - width
        y: service.atBottom ? parent.height - height - surface.margins.bottom + shadowSpec.bottom : surface.margins.top - shadowSpec.top
        // Reserve blur space without moving the visible cards or their input
        // mask. Shadows still clip at physical screen edges.
        readonly property var shadowSpec: Shadow.surfaceSpec("notifications")
        // Room for the arrival's scale animation, and the gap from the edge.
        readonly property int motionInset: Style.spacing.sm
        width: surface.maxCardWidth + motionInset + (service.onLeft ? surface.margins.left + shadowSpec.right : surface.margins.right + shadowSpec.left)
        height: deck.y + deck.height + (service.atBottom ? 0 : motionInset) + shadowSpec.bottom
        clip: true

        Item {
          id: deck
          x: service.onLeft ? surface.margins.left : parent.width - width - surface.margins.right
          y: clipper.shadowSpec.top
          width: service.layout.width
          height: service.deckHeight

          // One hover region over the whole deck, so crossing between cards does
          // not flicker it shut. It accepts no buttons; clicks reach the cards.
          MouseArea {
            id: hoverArea
            z: 5000
            // Match the input mask exactly. Hit testing uses deck coordinates.
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.NoButton
            propagateComposedEvents: true
            cursorShape: containsMouse && !service.keyboardMode && service.hoverKey !== "" ? Qt.PointingHandCursor : Qt.ArrowCursor

            // The cards cannot see hover under this region, so they are told.
            function hoverAt(x, y) {
              service.hoverX = x
              service.hoverY = y
              var places = service.placements
              var found = ""
              for (var key in places) {
                var pl = places[key]
                if (pl.hidden || pl.leaving) continue
                var h = pl.height || Style.space(58)
                var w = pl.width || service.notificationWidth
                var left = service.onLeft ? 0 : deck.width - w
                if (x >= left && x <= left + w && y >= pl.y && y <= pl.y + h) { found = key; break }
              }
              service.hoverKey = found
            }

            // Cards move under a still pointer after a dismissal: re-hit-test
            // once settled, or a second click invokes a stale card.
            Connections {
              target: service
              function onSettled() {
                Qt.callLater(function() {
                  if (hoverArea.containsMouse)
                    hoverArea.hoverAt(hoverArea.mouseX, hoverArea.mouseY)
                })
              }
            }

            onContainsMouseChanged: {
              service.pointerIn = containsMouse
              if (containsMouse) {
                service.pointerEntered(undefined)
                hoverAt(mouseX, mouseY)
              } else {
                service.hoverKey = ""
                service.pointerLeft()
              }
            }
            onPositionChanged: function(mouse) {
              hoverAt(mouse.x, mouse.y)

              // Which deck you are over decides which opens.
              var decks = service.layout.decks
              for (var i = 0; i < decks.length; i++) {
                var first = decks[i].rows[0]
                var place = service.layout.placements[first.key]
                if (!place) continue
                var top = place.y
                var bottom = top + (service.heights[first.key] || Style.space(58))
                var across = place.width || service.notificationWidth
                var left = service.onLeft ? 0 : deck.width - across
                if (mouse.x >= left - Style.space(6) && mouse.x <= left + across + Style.space(6) && mouse.y >= top - Style.space(6) && mouse.y <= bottom + Style.space(6)) {
                  // Opening another deck would hide the keyboard's card.
                  if (service.keyboardMode && decks[i].key !== service.openDeck) service.stopKeyboard()
                  service.pointerEntered(decks[i].key)
                  return
                }
              }
            }
          }

          Repeater {
            model: toasts

            Toast {
              id: toastCard
              required property var model
              row: model
              scene: service
              // Positioned explicitly rather than anchored right: Toast mirrors
              // its own subtree in RTL locales, which would flip anchors.right.
              x: service.onLeft ? 0 : deck.width - width
              baseWidth: service.notificationWidth
              maxWidth: surface.maxCardWidth
              place: service.placements[model.key]
                     || ({ y: 0, scale: 1, opacity: 0, z: 1, front: false, hidden: true })
              hovered: service.keyboardMode ? service.keyboardKey === model.key : service.hoverKey === model.key
              showActions: service.showActions(place.front, expanded, hovered)
              selected: service.keyboardMode && service.keyboardKey === model.key
              actions: service.actionsOf(model.key, service.refsRevision)
              hoverX: service.hoverX
              hoverY: service.hoverY
              // A click is the mouse taking over: it ends keyboard mode, which
              // would otherwise keep the keyboard from the app it opened.
              onActionInvoked: function(identifier) { service.stopKeyboard(); service.invokeAction(model.key, identifier) }
              onExecInvoked: function(index) { service.stopKeyboard(); service.runExecAction(model.key, index) }
              onCodeCopied: function(code) { service.stopKeyboard(); service.copyCode(code, model.key) }
              onLinkOpened: service.stopKeyboard()
              now: service.nowTick
              expanded: service.expanded
                        && service.openDeck === Layout.groupKeyFor(model)
              // Hover opens the body only when there is nothing else to open.
              sole: toasts.count === 1
              paused: service.expanded

              drawnWidth: service.at(model.key, "width") || targetWidth
              drawnHeight: service.at(model.key, "height")
              // A hidden output collapses child visibility; its measurements
              // must not overwrite the visible deck's sizes.
              onTargetWidthChanged: if (surface.showingNotifications) service.queueSize(model.key, targetWidth, targetHeight)
              onTargetHeightChanged: if (surface.showingNotifications) service.queueSize(model.key, targetWidth, targetHeight)
              Component.onCompleted: if (surface.showingNotifications) service.queueSize(model.key, targetWidth, targetHeight)

              // Re-report this display's clamped size when the deck moves here
              // (e.g. after unplugging a wider display).
              Connections {
                target: surface
                function onShowingNotificationsChanged() {
                  if (surface.showingNotifications)
                    service.queueSize(toastCard.model.key, toastCard.targetWidth, toastCard.targetHeight)
                }
              }

              onExpired: service.closeToast(model.key, "expired")
              onActivated: { service.stopKeyboard(); service.activate(model.key) }
              onDismissed: { service.stopKeyboard(); service.closeToast(model.key, "dismissed") }
            }
          }
        }
      }
    }
  }
}
