// Keyboard navigation for the notification deck. Notifications never take the
// keyboard on their own: a keybinding starts this mode, selects the newest
// card and opens its deck, and Escape, any choice, or ten idle seconds give
// the keyboard back.

import QtQuick
import Quickshell
import qs.Commons

import "Layout.js" as Layout

Item {
  id: controller
  visible: false

  required property var host
  required property var toastsModel

  property bool keyboardMode: false
  property string keyboardKey: ""
  // Cards that fit only until selection showed their buttons, skipped for the
  // rest of this session so Down does not keep landing on them.
  property var keyboardRejected: ({})

  Timer {
    id: keyboardIdle
    interval: 10000
    onTriggered: controller.stopKeyboard()
  }

  // Cards in the order they stand: deck by deck, front to back.
  function keyboardOrder() {
    var out = [], decks = host.layout.decks
    for (var i = 0; i < decks.length; i++)
      for (var j = 0; j < decks[i].rows.length; j++) out.push(String(decks[i].rows[j].key))
    return out
  }

  function selectCard(key) {
    var at = host.rowIndexFor(key)
    if (at < 0) return false
    keyboardKey = key
    host.hoverKey = key
    host.pointerEntered(Layout.groupKeyFor(toastsModel.get(at)))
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
    if (!host.pointerIn) {
      host.hoverKey = ""
      host.pointerLeft()
    }
  }

  // The selected card went away: select the one that took its place, or the
  // nearest one above it on screen, or stop.
  function keepSelection(fromIndex) {
    if (!keyboardMode || host.rowIndexFor(keyboardKey) >= 0 && !host.leaving[keyboardKey]) return
    var order = keyboardOrder()
    for (var i = Math.min(Math.max(0, fromIndex), order.length - 1); i >= 0; i--) {
      if (!keyboardRejected[order[i]] && reachable(order[i])) { selectCard(order[i]); return }
    }
    stopKeyboard()
  }

  // The deck does not scroll, so a card that would open below the bottom of
  // the screen is out of reach, for the keyboard as for the pointer.
  function reachable(key) {
    var at = host.rowIndexFor(key)
    if (at < 0) return false
    var place = host.layoutWith(true, Layout.groupKeyFor(toastsModel.get(at))).placements[key]
    if (!place || place.hidden) return false
    var screen = null
    for (var s = 0; s < Quickshell.screens.length; s++)
      if (String(Quickshell.screens[s].name) === host.targetDisplayName) screen = Quickshell.screens[s]
    if (!screen) return true
    var room = screen.height - (host.atBottom ? host.marginsFor(host.targetDisplayName).bottom : host.marginsFor(host.targetDisplayName).top) - host.gap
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
      host.activate(selected)
    } else if (key === Qt.Key_Delete || key === Qt.Key_Backspace) {
      var at = keyboardOrder().indexOf(selected)
      host.closeToast(selected, "dismissed")
      keepSelection(at)
    } else if (/^[1-9]$/.test(text)) {
      if (Number(text) <= host.deedsFor(selected).length) {
        stopKeyboard()
        host.runDeed(selected, Number(text) - 1)
      }
    } else {
      return false
    }
    return true
  }
}
