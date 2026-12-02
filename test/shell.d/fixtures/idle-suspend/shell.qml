import QtQuick
import Quickshell

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property int checks: 0

  Item { id: host }

  function check(condition, message) {
    checks += 1
    if (!condition) failures.push(message)
  }

  function suspendTimer(service) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].running && (objects[i].interval === 1200000 || objects[i].interval === 1800000)) return objects[i]
    }
    return null
  }

  function run() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/services/idle/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    // Lock first, at 10 minutes, the way a machine left alone ends up locked.
    var shell = { shellConfig: { idle: { screensaver: 0, lock: 600, suspend: 1800 } } }
    var service = component.createObject(host, { shell: shell })
    if (!service) throw new Error(component.errorString())
    try {
      service.startIdleCycle()
      check(!service.idledThisCycle, "the lock ends the idle cycle")
      var timer = suspendTimer(service)
      check(timer && timer.interval === 1200000, "the suspend deadline outlives the lock")

      service.handleActiveSignal()
      check(!suspendTimer(service), "activity at the lock screen clears the suspend deadline")

      service.startIdleCycle()
      service.suspendSystem("test")
      timer = suspendTimer(service)
      check(timer && timer.interval === 1800000, "a machine that wakes alone gets a full timeout before suspending again")
    } finally {
      service.destroy()
    }
  }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      try {
        root.run()
      } catch (error) {
        root.failures.push(String(error))
      }
      var payload = JSON.stringify({ ok: root.failures.length === 0, checks: root.checks, failures: root.failures })
      var quoted = "'" + payload.replace(/'/g, "'\\''") + "'"
      Quickshell.execDetached(["bash", "-c", "printf '%s' " + quoted + " > \"$1\"", "_", root.resultPath])
    }
  }
}
