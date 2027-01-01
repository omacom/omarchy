import QtQuick

// Stands in for Quickshell's SystemClock, which schedules its next tick from
// local wall time. In the hour repeated when daylight saving ends, that target
// resolves to the first pass through the hour, so the delay comes out negative,
// QTimer rearms at 1 ms with a warning, and the log floods for the whole hour.
// Epoch milliseconds never repeat, so every delay here stays within one step.
Timer {
  id: root

  // Milliseconds between ticks: 1000 to show seconds, 60000 for minutes.
  property int step: 60000
  // Pause tick wakeups while hidden; activating re-reads now and arms again.
  property bool active: true
  property date date: new Date()
  property bool _ready: false
  interval: 60000

  function arm() {
    if (!_ready || !active) {
      stop()
      return
    }
    var stride = step > 0 ? step : 60000
    interval = stride - Date.now() % stride
    restart()
  }

  // A timer started before suspend keeps counting down that old interval, so
  // after a wake (or a stepped system clock) the label stays stale until the
  // next tick. Re-read now and arm the next tick from here.
  function resync() {
    date = new Date()
    arm()
  }

  readonly property Connections _sync: Connections {
    target: ClockSync
    function onResyncRequested() { root.resync() }
  }

  onActiveChanged: {
    if (!_ready) return
    if (active) resync()
    else stop()
  }
  onStepChanged: arm()
  onTriggered: {
    if (!active) return
    date = new Date()
    arm()
  }
  Component.onCompleted: {
    _ready = true
    if (active) arm()
    else stop()
  }
}
