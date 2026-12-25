pragma Singleton

import QtQuick
import Quickshell

Singleton {
  id: root

  property bool opened: false
  property bool sessionLocked: false
  property string icon: "\uf028"
  property string message: ""
  property string iconKey: ""
  property int value: 0
  property int maxValue: 100
  property bool hasProgress: true
  property int duration: 1200
  property string widestIcon: "\uf028"

  function present(next, nextWidestIcon) {
    if (!next) return
    if (nextWidestIcon) widestIcon = String(nextWidestIcon)
    // Update before opening so a fresh OSD starts at its new value; only
    // subsequent updates while it remains open animate the progress bar.
    iconKey = next.iconKey
    maxValue = next.maxValue
    hasProgress = next.hasProgress
    value = next.value
    message = next.message
    icon = next.icon
    duration = next.duration
    opened = true
    if (duration > 0) hideTimer.restart()
    else hideTimer.stop()
  }

  function close() {
    hideTimer.stop()
    opened = false
  }

  function setSessionLocked(locked) {
    var next = !!locked
    if (sessionLocked === next) return
    // Clear any in-flight OSD before flipping sessionLocked so neither the
    // desktop OverlayWindow nor the lock OsdCard sees a synchronous pulse.
    close()
    sessionLocked = next
  }

  Timer {
    id: hideTimer
    interval: root.duration
    onTriggered: root.opened = false
  }
}
