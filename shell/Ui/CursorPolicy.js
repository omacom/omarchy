// Pointer-to-cursor handoff shared by every panel row and control.
//
// A panel has one keyboard/mouse cursor. Pointer enter claims it so mouse and
// keyboard share a single highlight. Pointer leave releases it only while the
// item still owns it: moving to another row, or to an inline action button,
// claims the new target first, so the old item's leave must not clear the
// highlight the new item just took.
//
// `owns` is the item's own `hasCursor`-style predicate, evaluated at leave
// time. That keeps keyboard navigation intact: if a key moved the cursor
// elsewhere while the pointer rested here, this item no longer owns it and
// its leave is a no-op.
function applyHover(on, owns, claim, release) {
  if (on) {
    if (typeof claim === "function") claim()
    return
  }
  if (owns && typeof release === "function") release()
}

// A layout change under a stationary pointer also delivers hover leave events.
// The panel's last observed pointer position still matches the row's hover
// point in that case, unlike a pointer that really moved out of the row.
// Keep such a leave pending until the panel observes pointer motion or exit:
// a physical leave can reach the row before the panel sees the new position.
function stationaryLeave(hoverPoint, pointerPoint, pointerInside) {
  return pointerInside
    && hoverPoint.x === pointerPoint.x
    && hoverPoint.y === pointerPoint.y
}

if (typeof module !== "undefined") {
  module.exports = { applyHover: applyHover, stationaryLeave: stationaryLeave }
}
