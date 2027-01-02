pragma Singleton
import QtQuick

// Broadcasts a system clock jump, timezone change, or session unlock to every
// live WallClock so each one catches up without every plugin wiring its own IPC.
QtObject {
  signal resyncRequested()

  function resync() {
    resyncRequested()
  }
}
