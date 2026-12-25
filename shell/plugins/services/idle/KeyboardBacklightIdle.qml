import QtQuick
import Quickshell.Io
import Quickshell.Wayland
import "IdleModel.js" as IdleModel

// Turns the keyboard backlight off after a few seconds without input and back
// on at the next key press or pointer move. It watches input only: Stay Awake
// and an app holding an idle inhibitor (a playing video) keep the screen on,
// not the keyboard light.
//
// omarchy-brightness-keyboard owns the level: `off` saves it once and blanks,
// `restore` puts the saved level back and forgets it, and does nothing when
// none is saved. The lock blanks and wakes through the same two commands, so
// the two share one saved level and neither relights a keyboard the user
// turned off.
Item {
  id: root

  // Seconds without input; 0 turns this off.
  property int timeoutSeconds: 0

  signal logged(string event, string details)

  // Whether the machine has a keyboard backlight, probed once at startup.
  property bool present: false
  readonly property bool enabled: present && timeoutSeconds > 0
  readonly property bool idle: monitor.isIdle
  // An `off` was sent with no `restore` since. It starts true so the first
  // sync after a shell restart relights a keyboard the last shell left dark.
  property bool dark: true
  property bool syncPending: false
  property bool reassertPending: false

  function shouldBeDark() {
    return root.enabled && monitor.isIdle
  }

  // One command at a time, so an `off` still starting cannot land after the
  // `restore` that follows it. A change while one runs is applied after it.
  function sync(reassert) {
    if (process.running) {
      root.syncPending = true
      if (reassert) root.reassertPending = true
      return
    }

    var action = IdleModel.keyboardBacklightAction(shouldBeDark(), root.dark, !!reassert)
    if (!action) return

    // Set as the command starts: a failed `off` leaves dark set, which costs
    // only a `restore` that finds nothing saved.
    root.dark = action === "off"
    root.logged("keyboard-backlight", action)
    process.command = ["omarchy-brightness-keyboard", "--no-osd", action]
    process.running = true
  }

  // The idle cycle's wake restores the keyboard too. When it ends without
  // input (a window took focus from the screensaver, Stay Awake turned on
  // remotely), no one is typing, so blank it again.
  function reassert() {
    if (shouldBeDark()) sync(true)
  }

  // A retimed IdleMonitor can reuse its notification and never rebind isIdle,
  // so pulse it off, and only while the user is active (see Service.qml).
  function retime() {
    var timeout = Math.max(1, root.timeoutSeconds)
    if (monitor.isIdle || monitor.timeout === timeout) return

    monitor.timeout = timeout
    if (root.enabled) rearmTimer.restart()
  }

  onTimeoutSecondsChanged: retime()
  onEnabledChanged: sync(false)

  IdleMonitor {
    id: monitor
    enabled: root.enabled && !rearmTimer.running
    respectInhibitors: false
    onIsIdleChanged: {
      root.sync(false)
      if (!isIdle) root.retime()
    }
  }

  Timer {
    id: rearmTimer
    interval: 150
    repeat: false
  }

  Process {
    id: process
    onExited: function(exitCode, exitStatus) {
      if (exitCode !== 0) root.logged("keyboard-backlight", "exitCode=" + exitCode)
      if (!root.syncPending) return

      var reassert = root.reassertPending
      root.syncPending = false
      root.reassertPending = false
      root.sync(reassert)
    }
  }

  Process {
    id: probe
    command: ["bash", "-c", "compgen -G '/sys/class/leds/*kbd_backlight*' >/dev/null"]
    onExited: function(exitCode, exitStatus) {
      root.present = exitCode === 0
      // Turned off in shell.json: a level another `off` saved is not ours to restore.
      if (!root.enabled) root.dark = false
      root.logged("keyboard-backlight", root.present ? "timeout=" + root.timeoutSeconds : "no device")
    }
  }

  Component.onCompleted: {
    retime()
    probe.running = true
  }
}
