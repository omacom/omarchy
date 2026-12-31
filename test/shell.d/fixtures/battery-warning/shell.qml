import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import "plugins/services/battery" as Battery

ShellRoot {
  id: root

  property string earlyWarnings: ""
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")

  Battery.Service {
    id: service
    power: QtObject {
      readonly property bool onBattery: true
      readonly property var displayDevice: QtObject {
        id: device
        readonly property bool isPresent: true
        readonly property int state: UPowerDeviceState.Discharging
        property real percentage: 0.73
      }
    }
  }

  FileView {
    id: warnings
    path: root.resultPath + ".warnings"
    blockLoading: true
    printErrors: false
  }

  FileView {
    id: result
    path: root.resultPath
    printErrors: false
  }

  Component.onCompleted: Qt.callLater(function() {
    device.percentage = 0
    service.checkBattery()
    recover.start()
    fallAgain.start()
    firstDeadline.start()
    secondDeadline.start()
  })

  Timer {
    id: recover
    interval: 750
    onTriggered: device.percentage = 0.73
  }

  Timer {
    id: fallAgain
    interval: 3000
    onTriggered: {
      device.percentage = 0
      service.checkBattery()
    }
  }

  Timer {
    id: firstDeadline
    interval: 7000
    onTriggered: {
      warnings.reload()
      root.earlyWarnings = warnings.text().trim()
    }
  }

  Timer {
    id: secondDeadline
    interval: 11000
    onTriggered: {
      warnings.reload()
      var sent = warnings.text().trim()
      result.setText(JSON.stringify({ ok: root.earlyWarnings === "" && sent === "0", early: root.earlyWarnings, warnings: sent }))
    }
  }
}
