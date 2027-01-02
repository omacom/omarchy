pragma Singleton

import QtQuick
import Quickshell.Services.UPower

QtObject {
  // A rebuilt widget picks up the current windows without restarting them.
  readonly property bool settling: directionSettle.running
  readonly property bool rateFresh: !rateSettle.running

  property Timer directionTimer: Timer {
    id: directionSettle
    interval: 30000
  }

  // Some batteries report the old charge rate for more than one sample.
  property Timer rateTimer: Timer {
    id: rateSettle
    interval: 90000
  }

  property Connections powerConnection: Connections {
    target: UPower
    function onOnBatteryChanged() {
      if (UPower.onBattery) {
        directionSettle.stop()
        rateSettle.stop()
      } else {
        directionSettle.restart()
        rateSettle.restart()
      }
    }
  }
}
