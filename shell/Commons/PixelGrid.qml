pragma Singleton
import QtQuick
import Quickshell

// The physical pixels of the window an item is in.
QtObject {
  // The window's scale when it is fractional, and 1 otherwise: at a whole scale
  // every whole logical pixel is on the grid already. Screen.devicePixelRatio
  // won't do, as it is always a whole number.
  function scaleFor(item) {
    var window = item.QsWindow.window
    var ratio = window ? window.devicePixelRatio : 1
    return Number.isInteger(ratio) ? 1 : ratio
  }

  // Where an item is in its window. Adding up the positions, unlike mapToItem,
  // updates a binding as any of them changes, and leaves out a scale the item
  // is being shown with.
  function positionOf(item) {
    var x = 0, y = 0
    for (; item; item = item.parent) {
      x += item.x
      y += item.y
    }
    return Qt.point(x, y)
  }

  // The nearest whole pixel to where something starts or ends, and the inner
  // one of two as near: a clip may round either way there.
  function start(at, scale) {
    return Math.floor(at * scale + 0.5 + 1 / 64) / scale
  }

  function end(at, from, scale) {
    return Math.max(from, Math.ceil(at * scale - 0.5 - 1 / 64) / scale)
  }

  // A line's thickness in whole pixels, at least one. Rounded down, so a
  // hairline stays one pixel thick until the scale reaches 2.
  function thickness(size, scale) {
    return size > 0 ? Math.max(1, Math.floor(size * scale + 0.001)) / scale : 0
  }

  // A window's size, rounded up until it is whole in both kinds of pixels. One
  // anchored to the far edge of the screen would otherwise start partway into a
  // physical pixel. Scales come in steps of 1/120, so one is never further off.
  function windowSize(size, scale) {
    var least = Math.ceil(size)
    for (var whole = least; whole < least + 120; whole++) {
      var pixels = whole * scale
      if (Math.abs(pixels - Math.round(pixels)) < 0.001) return whole
    }
    return least
  }
}
