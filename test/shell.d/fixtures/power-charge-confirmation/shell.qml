import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import qs.Commons as Commons

ShellRoot {
  id: root

  readonly property var filter: Commons.ChargeThreshold
  property var failures: []

  function assertActive(expected, message) {
    if (filter.active("on") !== expected) failures.push(message)
  }

  function report(state) {
    filter.batteryDevice = { isPresent: true, percentage: 0.51, state: state, changeRate: 12, timeToFull: 120 }
  }

  function after(interval, callback) {
    var timer = Qt.createQmlObject("import QtQuick; Timer {}", root)
    timer.interval = interval
    timer.triggered.connect(function() {
      timer.destroy()
      callback()
    })
    timer.start()
  }

  FileView {
    id: resultFile
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    printErrors: false
    atomicWrites: true
  }

  Component.onCompleted: {
    filter.confirmationDelay = 600
    filter.onBattery = true
    report(UPowerDeviceState.FullyCharged)
    filter.onBattery = false
    assertActive(false, "a false full reading shows a hold immediately after plug-in")

    after(250, function() {
      assertActive(false, "the hold appears before the confirmation interval")
      report(UPowerDeviceState.Discharging)
      after(150, function() {
        report(UPowerDeviceState.PendingCharge)
        after(350, function() {
          assertActive(false, "a false reading did not restart confirmation")
        })
        after(750, function() {
          assertActive(true, "a persistent hold never confirms")
          filter.onBattery = true
          assertActive(false, "unplugging did not clear the hold immediately")
          filter.onBattery = false
          assertActive(false, "replugging carried over the old hold")
          resultFile.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
        })
      })
    })
  }
}
