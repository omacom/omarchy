// The notification daemon: Quickshell's NotificationServer owns
// org.freedesktop.Notifications. docs/notifications.md describes the system.
//
// The engine began as Omapager, Copyright (c) 2026 Neil Jagdish Patel, under
// the MIT License (https://github.com/omacom/omapager).

import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import qs.Commons

import "Store.js" as Store
import "Security.js" as Security
import "Layout.js" as Layout
import "Markup.js" as Markup
import "Delivery.js" as Delivery
import "Routing.js" as Routing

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
    void revision
    return Routing.fullscreenOn(
      Quickshell.screens,
      Hyprland.toplevels ? Hyprland.toplevels.values : [],
      function(screen) { return Hyprland.monitorFor(screen) },
      name
    )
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
  // Delegated to KeyboardController.qml; aliases preserve Service's public API.
  KeyboardController {
    id: keyboard
    host: service
    toastsModel: toasts
  }

  property alias keyboardMode: keyboard.keyboardMode
  property alias keyboardKey: keyboard.keyboardKey
  property alias keyboardRejected: keyboard.keyboardRejected

  function keyboardOrder() { return keyboard.keyboardOrder() }
  function selectCard(key) { return keyboard.selectCard(key) }
  function startKeyboard(key) { return keyboard.startKeyboard(key) }
  function stopKeyboard() { keyboard.stopKeyboard() }
  function keepSelection(fromIndex) { keyboard.keepSelection(fromIndex) }
  function reachable(key) { return keyboard.reachable(key) }
  function moveSelection(step) { keyboard.moveSelection(step) }
  function keepSelectionInReach() { keyboard.keepSelectionInReach() }
  function keyboardPressed(key, text) { return keyboard.keyboardPressed(key, text) }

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

  // ------------------------------------------------------- the scene clock
  //
  // Delegated to SceneClock.qml; aliases and signal forwarding preserve
  // Service's public scene API for Toast.qml and tests.
  signal settled()

  SceneClock {
    id: sceneClock
    host: service
    toastsModel: toasts
    onSettled: service.settled()
  }

  property alias pendingSizes: sceneClock.pendingSizes
  property alias jumpedSinceMove: sceneClock.jumpedSinceMove
  property alias layoutRevision: sceneClock.layoutRevision
  readonly property alias sceneCurve: sceneClock.sceneCurve
  readonly property alias arriveDuration: sceneClock.arriveDuration
  readonly property alias leaveDuration: sceneClock.leaveDuration
  property alias sceneDuration: sceneClock.sceneDuration
  readonly property alias travel: sceneClock.travel
  property alias t: sceneClock.t
  property alias was: sceneClock.was
  property alias deckWas: sceneClock.deckWas
  property alias jumping: sceneClock.jumping
  readonly property alias deckHeight: sceneClock.deckHeight
  readonly property alias layout: sceneClock.layout
  property alias departures: sceneClock.departures
  readonly property alias placements: sceneClock.placements

  function queueSize(key, w, h) { sceneClock.queueSize(key, w, h) }
  function flushSizes() { sceneClock.flushSizes() }
  function applySizes(entries, instant) { sceneClock.applySizes(entries, instant) }
  function at(key, what) { return sceneClock.at(key, what) }
  function snapshot() { return sceneClock.snapshot() }
  function commit(change) { sceneClock.commit(change) }
  function retarget(snap, deckNow, duration) { sceneClock.retarget(snap, deckNow, duration) }
  function land() { sceneClock.land() }
  function landed() { sceneClock.landed() }
  function layoutWith(isExpanded, deckKey) { return sceneClock.layoutWith(isExpanded, deckKey) }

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
    // Quiet (manual Do Not Disturb or a fullscreen window on the target display)
    // still records it (unless ephemeral), straight to history.
    var muted = Delivery.quietReason(row, doNotDisturb, fullscreenOn(targetDisplayName))
    if (muted) {
      if (!Delivery.isEphemeral(row)) {
        storeRecord(row, muted)
        // Drop any earlier live snapshot so closing a superseded visible card
        // cannot overwrite this newer update in history.
        storeDrop(key)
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
      return
    }
    try {
      if (reason === "expired") ref.expire()
      else if (reason) ref.dismiss()
      else ref.tracked = false
    } catch (e) {}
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
    for (var key in parked) {
      if (Store.liveEntry(recent, key)) continue
      var ref = parked[key]
      delete parked[key]
      try { ref.expire() } catch (e) {}
    }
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
    var target = Routing.urgentTarget(openWindows(), raiseFor, address)
    if (!target) return
    raiseUntil = 0
    focusWindow(target)
  }

  // ------------------------------------------------------- source routing
  //
  // Pure window-matching helpers live in Routing.js.
  function openWindows() {
    return Routing.openWindows(Hyprland.toplevels ? Hyprland.toplevels.values : [])
  }
  function windowForPid(pid) { return Routing.windowForPid(openWindows(), pid) }
  function windowsForSource(source) { return Routing.windowsForSource(openWindows(), source) }
  function windowForSource(source) { return Routing.windowForSource(openWindows(), source) }
  function focusWindow(win) {
    var cmd = Routing.focusCommand(win)
    if (cmd) Hyprland.dispatch(cmd)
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
  // Delegated to ClipboardHelper.qml.
  ClipboardHelper {
    id: clipboard
    host: service
    toastsModel: toasts
  }

  property alias secretHeld: clipboard.secretHeld
  function copySecret(text) { clipboard.copySecret(text) }
  function copyCode(value, key) { clipboard.copyCode(value, key) }

  // ------------------------------------------------------------- store
  //
  // Delegated to StateStore.qml; aliases preserve Service's public state API.
  StateStore {
    id: stateStore
    host: service
  }

  readonly property alias stateDir: stateStore.stateDir
  property alias storeReady: stateStore.storeReady
  property alias liveLoaded: stateStore.liveLoaded
  property alias historyLoaded: stateStore.historyLoaded
  property alias quietLoaded: stateStore.quietLoaded
  property alias liveEntries: stateStore.liveEntries
  property alias historyEntries: stateStore.historyEntries
  property alias unsaved: stateStore.unsaved
  property alias storeReloads: stateStore.storeReloads

  function storePut(row) { stateStore.storePut(row) }
  function storeClose(key, reason) { stateStore.storeClose(key, reason) }
  function storeDrop(key) { stateStore.storeDrop(key) }
  function storeRecord(row, reason) { stateStore.storeRecord(row, reason) }
  function currentHistory() { return stateStore.currentHistory() }
  function saveSoon(file) { stateStore.saveSoon(file) }
  function flushStore(closing) { stateStore.flushStore(closing) }
  function loadLive(text) { stateStore.loadLive(text) }
  function loadHistory(text) { stateStore.loadHistory(text) }
  function loadQuiet(text) { stateStore.loadQuiet(text) }

  // A reload or a clean exit inside the save delay still writes.
  Component.onDestruction: stateStore.flushStore(true)

  function restoreRows(rows, replay) {
    // Restore is oldest first; history is newest first. Both insert at zero.
    for (var i = replay ? rows.length - 1 : 0;
         replay ? i >= 0 : i < rows.length; i += replay ? -1 : 1) {
      var row = Store.restored(rows[i])
      if (!row) continue
      if (liveKeys[row.key]) {
        // Startup must not overwrite a newer live arrival. Replaying the same
        // entry deliberately creates a separate card.
        if (!replay) continue
        row.key = nextKey()
        row.groupKey = Markup.regroup(row)
      }
      if (!reserveLive(row.key)) break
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
  // Per-output WlrLayershell overlay surface lives in NotificationSurface.qml.
  Variants {
    id: surfaceVariants
    model: Quickshell.screens

    NotificationSurface {
      host: service
      toastsModel: toasts
    }
  }
}
