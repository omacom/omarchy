pragma Singleton
import QtQuick

// One write state for the whole shell. The bar creates one widget per
// monitor, so a per-widget flag would let the second monitor start a
// second write (or eject) while the first is still running. The helper
// also takes a global lock, so this is the UI half of the same guard.
QtObject {
  property bool busy: false
  property string device: ""
}
