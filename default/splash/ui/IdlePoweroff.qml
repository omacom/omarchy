import QtQuick

// Counts down idle time at the boot unlock prompt and emits `expired()` so
// shell.qml can power the machine off. Kept as a standalone QtObject (like
// Password.qml and Layouts.qml) so all screens share one deadline and it can
// be tested without Quickshell.
QtObject {
  id: idle

  // Configured timeout in seconds; 0 disables the timer.
  property int timeoutSeconds: 0
  // Active only while the unlock prompt is waiting for input.
  property bool active: false
  // Show the countdown during the final seconds before poweroff.
  property int warningSeconds: 15
  // Exposed for tests so they do not wait real wall-clock seconds.
  property int tickIntervalMs: 1000

  property int remainingSeconds: 0
  property bool triggered: false

  readonly property bool enabled: timeoutSeconds > 0
  readonly property bool running: enabled && active && !triggered
  readonly property bool warning: running && remainingSeconds > 0 && remainingSeconds <= Math.min(warningSeconds, timeoutSeconds)
  readonly property bool urgent: warning && remainingSeconds <= 5
  readonly property string warningText: warning ? `Powering off in ${remainingSeconds}s` : ""

  signal expired()

  function reset() {
    triggered = false
    remainingSeconds = enabled ? timeoutSeconds : 0
    if (running) _tick.restart()
    else _tick.stop()
  }

  function touch() {
    if (!running) return
    remainingSeconds = timeoutSeconds
    _tick.restart()
  }

  // Ignore auto-repeats so a key held down inside a bag cannot keep the
  // unlock prompt awake indefinitely.
  function touchKey(isAutoRepeat) {
    if (isAutoRepeat) return
    touch()
  }

  Component.onCompleted: {
    if (active) reset()
  }

  onActiveChanged: {
    if (active) {
      reset()
    } else {
      _tick.stop()
      remainingSeconds = 0
    }
  }

  onTimeoutSecondsChanged: {
    if (active) reset()
    else remainingSeconds = 0
  }

  readonly property Timer _tick: Timer {
    interval: idle.tickIntervalMs
    repeat: true
    running: idle.running
    onTriggered: {
      if (idle.remainingSeconds > 1) {
        idle.remainingSeconds -= 1
      } else {
        idle.remainingSeconds = 0
        idle.triggered = true
        idle.expired()
      }
    }
  }
}
