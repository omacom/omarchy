pragma Singleton

import QtQuick
import "CursorPolicy.js" as Policy

// Shared pointer-to-cursor handoff for panel rows and controls.
//
// A pointer enter claims the panel's single keyboard cursor; a pointer leave
// releases it when the item still owns it. Moving between rows, or from a row
// to an inline action button, hands the cursor over instead of clearing the
// new target. See CursorPolicy.js for the ownership rule.
QtObject {
  property point pointerScenePosition: Qt.point(-1, -1)
  property bool pointerInside: false
  property var pendingHoverReleases: []
  // Panels open one at a time and every CursorSurface registers here, so
  // pointer tracking only runs while a surface exists. Without this gate,
  // PanelKeyCatcher alone (used by panels with no CursorSurface rows) would
  // drive flushes for surfaces in other panels.
  property int surfaceCount: 0

  function applyHover(on, owns, claim, release) {
    Policy.applyHover(on, owns, claim, release)
  }

  function stationaryLeave(hoverPoint, pointerPoint, pointerInside) {
    return Policy.stationaryLeave(hoverPoint, pointerPoint, pointerInside)
  }

  function trackPointer(spot, inside) {
    if (surfaceCount <= 0) return
    if (!inside) {
      pointerInside = false
      flushPendingHoverReleases()
      return
    }
    pointerInside = true
    if (spot.x === pointerScenePosition.x && spot.y === pointerScenePosition.y) return
    pointerScenePosition = spot
    flushPendingHoverReleases()
  }

  function pointInsideItem(item, spot) {
    if (!item || !item.visible || item.width <= 0 || item.height <= 0) return false
    return item.contains(item.mapFromItem(null, spot))
  }

  function deferHoverRelease(owner, release) {
    var kept = []
    for (var i = 0; i < pendingHoverReleases.length; i++) {
      if (pendingHoverReleases[i].owner !== owner) kept.push(pendingHoverReleases[i])
    }
    kept.push({ owner: owner, release: release })
    pendingHoverReleases = kept
    Qt.callLater(flushPendingHoverReleases)
  }

  function cancelHoverRelease(owner) {
    if (pendingHoverReleases.length === 0) return
    var kept = []
    for (var i = 0; i < pendingHoverReleases.length; i++) {
      if (pendingHoverReleases[i].owner !== owner) kept.push(pendingHoverReleases[i])
    }
    pendingHoverReleases = kept
  }

  function flushPendingHoverReleases() {
    if (pendingHoverReleases.length === 0) return
    var pending = pendingHoverReleases
    pendingHoverReleases = []
    var held = []
    for (var i = 0; i < pending.length; i++) {
      var item = pending[i]
      if (pointerInside && pointInsideItem(item.owner, pointerScenePosition)) {
        held.push(item)
        continue
      }
      item.release()
    }
    if (held.length > 0) pendingHoverReleases = pendingHoverReleases.concat(held)
  }
}
