import QtQuick
import Quickshell
import Quickshell.Io
import qs.Ui

ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")

  property var failures: []
  property bool finished: false
  property int stage: 0
  property int retriggerCount: 0
  property bool cancelEmitted: false
  property int cancelRestartSuccessCount: 0

  function assertTrue(cond, msg) {
    if (!cond) failures.push(String(msg))
  }

  function finish() {
    if (finished) return
    finished = true
    timeoutTimer.stop()
    var payload = JSON.stringify({
      ok: failures.length === 0,
      failures: failures
    })
    if (resultPath) resultFile.setText(payload)
  }

  FileView {
    id: resultFile
    path: root.resultPath
    atomicWrites: true
    printErrors: false
  }

  Timer {
    id: timeoutTimer
    interval: 10000
    running: true
    onTriggered: {
      root.failures.push("timed out at stage " + root.stage)
      root.finish()
    }
  }

  // 1. Plain stdout capture
  CommandRunner {
    id: plainRunner
    command: ["printf", "hello world\n"]
    onSucceeded: function(output, json) {
      root.assertTrue(output === "hello world\n", "plain stdout captured: " + JSON.stringify(output))
      root.assertTrue(json === undefined, "plain runner json is undefined")
      root.assertTrue(!plainRunner.running && !plainRunner.busy, "plain runner idle on succeeded")
      root.stage = 2
      jsonRunner.trigger()
    }
    onFailed: function(code, err) {
      root.failures.push("plainRunner unexpectedly failed: " + code + " " + err)
      root.finish()
    }
  }

  // 2. Valid JSON parsing
  CommandRunner {
    id: jsonRunner
    parseJson: true
    command: ["printf", "{\"ok\":true,\"n\":42}"]
    onSucceeded: function(output, json) {
      root.assertTrue(output === "{\"ok\":true,\"n\":42}", "json runner preserves raw output")
      root.assertTrue(json && json.ok === true && json.n === 42, "json runner parses object")
      root.stage = 3
      badJsonRunner.trigger()
    }
    onFailed: function(code, err) {
      root.failures.push("jsonRunner unexpectedly failed: " + code + " " + err)
      root.finish()
    }
  }

  // 3. Malformed JSON error handling
  CommandRunner {
    id: badJsonRunner
    label: "bad-json-test"
    parseJson: true
    command: ["printf", "{not valid json"]
    onSucceeded: function() {
      root.failures.push("badJsonRunner unexpectedly succeeded")
      root.finish()
    }
    onFailed: function(code, err) {
      root.assertTrue(code === -1, "badJsonRunner exitCode is -1, got " + code)
      root.assertTrue(String(err || "").length > 0, "badJsonRunner emits parse error message")
      root.stage = 4
      failRunner.trigger()
    }
  }

  // 4. Non-zero exit code + stderr capture + lastStdout
  CommandRunner {
    id: failRunner
    label: "nonzero-test"
    command: ["bash", "-c", "printf 'out-text'; printf 'err-boom\n' >&2; exit 7"]
    onSucceeded: function() {
      root.failures.push("failRunner unexpectedly succeeded")
      root.finish()
    }
    onFailed: function(code, err) {
      root.assertTrue(code === 7, "failRunner exitCode is 7, got " + code)
      root.assertTrue(err.trim() === "err-boom", "failRunner stderr captured: " + JSON.stringify(err))
      root.assertTrue(failRunner.lastStdout === "out-text", "failRunner exposes lastStdout")
      root.assertTrue(failRunner.lastExitCode === 7, "failRunner exposes lastExitCode")
      root.stage = 5
      // 5. Debounce coalescing: 3 rapid calls -> 1 execution with final args
      debounceRunner.run(["cr-record", "first"])
      debounceRunner.run(["cr-record", "second"])
      debounceRunner.run(["cr-record", "third"])
      root.assertTrue(debounceRunner.busy, "debounceRunner.busy is true while debouncing")
      root.assertTrue(!debounceRunner.running, "debounceRunner.running is false before timer fires")
    }
  }

  // 5. Debounce coalescing
  CommandRunner {
    id: debounceRunner
    debounceMs: 80
    onSucceeded: function(output) {
      root.assertTrue(output === "third", "debounceRunner ran final command: " + JSON.stringify(output))
      root.assertTrue(!debounceRunner.busy && !debounceRunner.running, "debounceRunner idle after completion")
      root.stage = 6
      // 6. Cancel pending debounced trigger + cancel running process
      cancelRunner.run(["sleep", "5"])
      cancelRunner.cancel()
      root.assertTrue(!cancelRunner.running && !cancelRunner.busy, "cancelRunner idle after cancel")
      // 7. Synchronous re-trigger from inside onSucceeded
      root.stage = 7
      retriggerRunner.run(["printf", "pass1"])
    }
    onFailed: function(code, err) {
      root.failures.push("debounceRunner failed: " + code + " " + err)
      root.finish()
    }
  }

  // 6. Cancel
  CommandRunner {
    id: cancelRunner
    onSucceeded: { root.cancelEmitted = true }
    onFailed: { root.cancelEmitted = true }
  }

  // 7. Synchronous re-trigger inside onSucceeded
  CommandRunner {
    id: retriggerRunner
    onSucceeded: function(output) {
      root.retriggerCount += 1
      if (root.retriggerCount === 1) {
        root.assertTrue(output === "pass1", "retrigger first pass output")
        retriggerRunner.run(["printf", "pass2"])
      } else {
        root.assertTrue(output === "pass2", "retrigger second pass output")
        root.assertTrue(!root.cancelEmitted, "cancelled runner never emitted signals")
        // 8. Cancel slow SIGTERM-trapping process and immediately start a new command
        root.stage = 8
        cancelRestartRunner.run([
          "bash", "-c",
          "trap ':' INT TERM HUP; printf 'stale-out'; printf 'stale-err' >&2; sleep 0.25; exit 9"
        ])
        cancelRestartDelay.start()
      }
    }
    onFailed: function(code, err) {
      root.failures.push("retriggerRunner failed: " + code + " " + err)
      root.finish()
    }
  }

  // 8. Cancel while slow SIGTERM-trapping process is running, then immediately run() & trigger()
  Timer {
    id: cancelRestartDelay
    interval: 60
    repeat: false
    onTriggered: {
      cancelRestartRunner.cancel()
      var started = cancelRestartRunner.run(["cr-restart", "fresh-run"])
      root.assertTrue(started, "cancelRestartRunner.run returned true after cancel")
      root.assertTrue(cancelRestartRunner.running && cancelRestartRunner.busy, "cancelRestartRunner stays active while queued behind exiting process")
    }
  }

  Timer {
    id: cancelRetriggerDelay
    interval: 60
    repeat: false
    onTriggered: {
      cancelRestartRunner.cancel()
      cancelRestartRunner.command = ["cr-restart", "fresh-trigger"]
      var started = cancelRestartRunner.trigger()
      root.assertTrue(started, "cancelRestartRunner.trigger returned true after cancel")
      root.assertTrue(cancelRestartRunner.running && cancelRestartRunner.busy, "cancelRestartRunner stays active while queued for trigger")
    }
  }

  CommandRunner {
    id: cancelRestartRunner
    label: "cancel-restart-test"
    onSucceeded: function(output) {
      root.cancelRestartSuccessCount += 1
      if (root.cancelRestartSuccessCount === 1) {
        root.assertTrue(output === "fresh-run", "cancel+run delivered fresh output, got: " + JSON.stringify(output))
        root.assertTrue(cancelRestartRunner.lastStderr === "", "cancel+run discarded stale stderr: " + JSON.stringify(cancelRestartRunner.lastStderr))
        root.assertTrue(cancelRestartRunner.lastExitCode === 0, "cancel+run exitCode is 0")
        root.stage = 9
        cancelRestartRunner.run([
          "bash", "-c",
          "trap ':' INT TERM HUP; printf 'stale-out-2'; printf 'stale-err-2' >&2; sleep 0.25; exit 11"
        ])
        cancelRetriggerDelay.start()
      } else {
        root.assertTrue(output === "fresh-trigger", "cancel+trigger delivered fresh output, got: " + JSON.stringify(output))
        root.assertTrue(cancelRestartRunner.lastStderr === "", "cancel+trigger discarded stale stderr: " + JSON.stringify(cancelRestartRunner.lastStderr))
        root.assertTrue(cancelRestartRunner.lastExitCode === 0, "cancel+trigger exitCode is 0")
        root.assertTrue(!cancelRestartRunner.running && !cancelRestartRunner.busy, "cancelRestartRunner idle after completion")
        root.finish()
      }
    }
    onFailed: function(code, err) {
      root.failures.push("cancelRestartRunner unexpectedly failed with stale or real error: " + code + " " + err)
      root.finish()
    }
  }

  Component.onCompleted: {
    root.stage = 1
    plainRunner.trigger()
  }
}
