import QtQuick
import Quickshell
import Quickshell.Services.Pam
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

  function retryTimer(service) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].objectName === "extraRetryTimer") return objects[i]
    }
    throw new Error("Missing extra retry timer")
  }

  // runWake and runBlank drive the real displays, and the session lock only
  // turns secure under a compositor, so the settle, pause and resume halves
  // are exercised directly.
  function run() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    var service = component.createObject(host, { omarchyPath: rootPath })
    if (!service) throw new Error(component.errorString())
    try {
      service.lockRequested = true
      service.extraPamConfigured = true

      service.extraAttempting = true
      service.extraStartedAtMs = Date.now()
      service.handleExtraFinished(PamResult.Error)
      service.handleExtraFinished(PamResult.Failed)
      check(service.extraRetryMs === 1000, "error and completion settle an attempt once")
      var retry = retryTimer(service)
      check(retry.running, "a failed attempt arms the next one")

      for (var i = 0; i < 8; i++) {
        service.extraAttempting = true
        service.extraStartedAtMs = Date.now()
        service.settleExtra()
      }
      check(service.extraRetryMs === 60000 && retry.interval === 60000, "a stack failing at once backs off to a minute")

      service.extraAttempting = true
      service.extraStartedAtMs = Date.now() - 10000
      service.extraHint = "Press the key"
      service.settleExtra()
      check(service.extraRetryMs === 1000, "an attempt that ran a while starts again promptly")
      check(service.extraHint === "", "a settled attempt clears its hint")

      service.pauseExtra()
      check(!retry.running, "blanking stops the pending retry")
      service.extraAttempting = true
      service.settleExtra()
      check(!retry.running, "an attempt ending while blank waits for a wake")

      service.noteExtraMessage("Timed out", true)
      check(service.extraPaused && service.failureMessage === "Timed out", "an error while blank is shown without waking the method")
      service.clearExtraError()
      check(service.failureMessage === "", "fresh instructions replace the method's last error")
      service.failureMessage = "Authentication failed"
      service.clearExtraError()
      check(service.failureMessage === "Authentication failed", "the method never clears a password error")

      service.extraAttempting = false
      service.extraRetryMs = 60000
      retry.interval = 60000
      service.extraStartedAtMs = Date.now() - 600
      service.resumeExtra()
      check(retry.running && retry.interval <= 400 && service.extraRetryMs === 0, "a wake inside the guard retries when the guard ends, not after the backoff")
      retry.stop()

      service.extraAttempting = false
      service.handleExtraFinished(PamResult.Success)
      check(service.lockRequested, "a success from a settled attempt never unlocks")

      retry.start()
      service.extraAttempting = true
      service.extraPamConfigured = false
      check(!retry.running && !service.extraAttempting, "removing the PAM file stops the method")

      service.extraPamConfigured = true
      service.pauseExtra()
      service.extraRetryMs = 60000
      service.resetAuthenticationState()
      check(!service.extraPaused && service.extraRetryMs === 0 && !retry.running, "unlock reset clears pause and backoff")
    } finally {
      service.lockRequested = false
      service.resetAuthenticationState()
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
