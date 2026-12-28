// Scene clock, layout computation, and deferred card-size flushing for the
// notification deck. One clock drives every card so an interrupted move
// retargets smoothly from its current snapshot without jumping.

import QtQuick
import qs.Commons

import "Layout.js" as Layout

Item {
  id: clock
  visible: false

  required property var host
  required property var toastsModel

  // Card sizes can change while placements or its inputs (toasts, expanded,
  // sole, hovered) are notifying: a new front card shows its buttons, a sole
  // card opens its body, or a single-line card expands for the close mark.
  // Applying sizes synchronously there reads placements in snapshot() and
  // bumps layoutRevision inside an active update (a binding loop). Defer
  // non-arriving updates to the next tick, preserving keyboard dismissal jumps.
  property var pendingSizes: ({})
  property bool jumpedSinceMove: false
  property int layoutRevision: 0

  function queueSize(key, w, h) {
    if (key === host.arriving) {
      if (Math.abs((host.widths[key] || 0) - w) >= 0.5) host.widths[key] = w
      if (Math.abs((host.heights[key] || 0) - h) >= 0.5) host.heights[key] = h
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
      if (!host.liveKeys[key]) continue
      // A sender can revive a leaving card without changing its size again.
      if (host.leaving[key]) pendingSizes[key] = queued[key]
      else entries.push({ key: key, w: queued[key].width, h: queued[key].height })
    }
    applySizes(entries, instant)
    jumpedSinceMove = false
  }

  function applySizes(entries, instant) {
    var updates = [], allFresh = true, checkKeyboard = false
    for (var i = 0; i < entries.length; i++) {
      var e = entries[i], key = e.key
      var dw = Math.abs((host.widths[key] || 0) - e.w) >= 0.5
      var dh = Math.abs((host.heights[key] || 0) - e.h) >= 0.5
      if (!dw && !dh) continue
      updates.push({ key: key, w: e.w, h: e.h, dw: dw, dh: dh })
      if (!host.fresh[key]) allFresh = false
      if (dh && key === host.keyboardKey) checkKeyboard = true
    }
    if (!updates.length) return
    if (instant || (!host.expanded && !sceneRun.running && allFresh)) {
      for (var j = 0; j < updates.length; j++) {
        if (updates[j].dw) host.widths[updates[j].key] = updates[j].w
        if (updates[j].dh) host.heights[updates[j].key] = updates[j].h
      }
      land()
    } else {
      commit(function() {
        for (var k = 0; k < updates.length; k++) {
          if (updates[k].dw) host.widths[updates[k].key] = updates[k].w
          if (updates[k].dh) host.heights[updates[k].key] = updates[k].h
        }
      })
    }
    if (checkKeyboard) host.keepSelectionInReach()
  }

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
    target: clock
    property: "t"
    from: 0
    to: 1
    duration: Math.max(1, Style.duration(clock.sceneDuration))
    easing.type: Easing.Bezier
    easing.bezierCurve: clock.sceneCurve
    onFinished: {
      clock.host.finishLeaving()
      clock.settled()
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
    retarget(snap, deckNow, host.expanded ? arriveDuration : leaveDuration)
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

  readonly property var layout: { const _ = layoutRevision; return layoutWith(host.expanded, host.openDeck) }

  // The deck as it would stand with this deck open; the keyboard asks before
  // it moves.
  function layoutWith(isExpanded, deckKey) {
    var rows = []
    for (var i = 0; i < toastsModel.count; i++) {
      var row = toastsModel.get(i)
      if (!host.leaving[row.key]) rows.push(row)   // a card on its way out takes no space
    }
    return Layout.compute(rows, {
      expanded: isExpanded,
      openDeck: deckKey,
      gap: host.gap,
      deckGap: Style.space(11),
      heightOf: function(key) { return clock.host.heights[key] || Style.space(58) },
      widthOf: function(key) { return (clock.host.widths && clock.host.widths[key]) || clock.host.notificationWidth }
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
    for (var key in host.leaving) if (departures[key]) out[key] = departures[key]
    return out
  }
}
