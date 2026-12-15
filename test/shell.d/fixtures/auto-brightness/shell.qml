import QtQuick
import Quickshell
import "monitor"

Scope {
  id: root

  property int step: -1
  readonly property var steps: [
    { act: () => auto.refresh(), done: () => !auto.shown },
    { act: () => auto.panelOpen = true, done: () => auto.shown && !auto.enabled && !auto.active },
    { act: () => { auto.toggle(); auto.toggle() }, done: () => !auto.busy && auto.enabled && auto.active },
    { act: () => { Quickshell.execDetached(["unplug-sensor"]) }, done: () => { auto.refresh(); return !auto.supported && auto.shown } },
    { act: () => auto.toggle(), done: () => !auto.busy && !auto.shown }
  ]

  AutoBrightness { id: auto }

  Timer {
    interval: 50
    running: true
    repeat: true
    onTriggered: {
      if (root.step >= 0 && !root.steps[root.step].done()) return
      if (++root.step === root.steps.length) {
        console.log("AUTO_BRIGHTNESS_PASS")
        Qt.quit()
        return
      }
      console.log("AUTO_BRIGHTNESS_STEP", root.step)
      root.steps[root.step].act()
    }
  }
}
