import QtQuick
import Quickshell
import qs.Commons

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

  function find(service, predicate, name) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (predicate(objects[i])) return objects[i]
    }
    throw new Error("Missing " + name)
  }

  // The real lock service, with a shell that carries only the idle config.
  function withService(idle, body) {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    var properties = { omarchyPath: rootPath }
    if (idle !== undefined) properties.shell = { services: [], serviceFor: function() { return null }, shellConfig: { version: 1, idle: idle } }
    var service = component.createObject(host, properties)
    if (!service) throw new Error(component.errorString())
    try {
      var blankTimer = find(service, function(o) { return o.idleMs !== undefined && o.resumeMs !== undefined }, "blank timer")
      var idleMonitor = find(service, function(o) { return o.respectInhibitors !== undefined }, "lock idle monitor")
      body(service, blankTimer, idleMonitor)
    } finally {
      service.lockRequested = false
      find(service, function(o) { return o.idleMs !== undefined }, "blank timer").stop()
      service.destroy()
    }
  }

  function armed(service, blankTimer, idleMonitor) {
    service.lockRequested = true
    service.armBlankTimer()
    var state = { running: blankTimer.running, interval: blankTimer.interval, monitorEnabled: idleMonitor.enabled, monitorTimeout: idleMonitor.timeout }
    blankTimer.stop()
    service.lockRequested = false
    return state
  }

  function run() {
    withService(undefined, function(service, blankTimer, idleMonitor) {
      var state = armed(service, blankTimer, idleMonitor)
      check(state.running && state.interval === 5000, "without a config the lock blanks after 5 seconds, got " + state.interval)
      check(state.monitorEnabled && state.monitorTimeout === 5, "without a config bound keys blank after 5 quiet seconds, got " + state.monitorTimeout)
    })

    withService({ screensaver: 150, lock: 300 }, function(service, blankTimer, idleMonitor) {
      check(armed(service, blankTimer, idleMonitor).interval === 5000, "a config without idle.lockBlank keeps the 5-second blank")
    })

    withService({ lockBlank: 30 }, function(service, blankTimer, idleMonitor) {
      var state = armed(service, blankTimer, idleMonitor)
      check(state.running && state.interval === 30000, "idle.lockBlank sets the blank countdown, got " + state.interval)
      check(state.monitorEnabled && state.monitorTimeout === 30, "idle.lockBlank sets the quiet-input blank, got " + state.monitorTimeout)
      service.armBlankTimer(15000)
      check(blankTimer.interval === 15000, "the resume run-up keeps its own delay")
    })

    withService({ lockBlank: "12.7" }, function(service, blankTimer, idleMonitor) {
      check(armed(service, blankTimer, idleMonitor).interval === 12000, "idle.lockBlank is floored to whole seconds like the idle timeouts")
    })

    var invalid = [-1, "nope"]
    for (var i = 0; i < invalid.length; i++) {
      withService({ lockBlank: invalid[i] }, function(service, blankTimer, idleMonitor) {
        check(armed(service, blankTimer, idleMonitor).interval === 5000, "an invalid idle.lockBlank (" + invalid[i] + ") falls back to 5 seconds")
      })
    }

    withService({ lockBlank: 0 }, function(service, blankTimer, idleMonitor) {
      var state = armed(service, blankTimer, idleMonitor)
      check(!state.running, "idle.lockBlank 0 never starts the blank countdown")
      check(!state.monitorEnabled, "idle.lockBlank 0 never blanks on quiet input")
    })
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
