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

  function timer(service, interval, repeat) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].interval === interval && objects[i].repeat === repeat && objects[i].ticksLeft === undefined) return objects[i]
    }
    throw new Error("Missing timer: " + interval + ", repeat=" + repeat)
  }

  function resumeWatch(service) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].ticksLeft !== undefined) return objects[i]
    }
    throw new Error("Missing resume watch")
  }

  function wakeProcess(service) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (String(objects[i].command || "").indexOf("omarchy-system-wake") !== -1) return objects[i]
    }
    throw new Error("Missing wake process")
  }

  function run() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/lock/Service.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    var service = component.createObject(host, { omarchyPath: rootPath })
    if (!service) throw new Error(component.errorString())
    try {
      var retry = timer(service, 250, false)
      var reach = timer(service, 20000, false)
      var recheck = timer(service, 1000, false)
      service.lockRequested = true

      service.applyFingerprintProbe("Could not activate remote peer", 0)
      check(!service.fingerprintConfigured, "unknown cannot invent an enrollment")
      check(recheck.running && recheck.interval === 1000, "unknown schedules a paced probe")

      service.applyFingerprintProbe("Could not activate remote peer", 0)
      service.applyFingerprintProbe("No devices available", 0)
      check(!service.fingerprintConfigured && service.fingerprintUnavailable, "an initial outage shows unavailable without inventing enrollment")
      service.nudgeFingerprint()
      check(recheck.interval === 250, "input promptly retries an initial unknown probe")

      service.applyFingerprintProbe("Fingerprints for user test on Goodix:\n - #0: right-index-finger", 0)
      check(service.fingerprintConfigured, "a real enrollment row enables fingerprint")
      service.applyFingerprintProbe("User test has no fingers enrolled.", 1)
      check(service.fingerprintConfigured, "a failed probe cannot discard the known enrollment")
      check(!service.fingerprintUnavailable && !recheck.running, "a definitive enrollment clears probe notice and recheck")
      service.applyFingerprintProbe("ListEnrolledFingers failed: Timeout was reached", 0)
      check(service.fingerprintConfigured, "unknown preserves a known enrollment")
      service.applyFingerprintProbe("No devices available", 0)
      service.applyFingerprintProbe("ListEnrolledFingers failed: Timeout was reached", 0)
      check(!service.fingerprintUnavailable && !recheck.running, "known enrollment uses PAM recovery without competing probe retries")

      service.fingerprintAuthenticating = true
      retry.start()
      reach.start()
      service.applyFingerprintProbe("User test has no fingers enrolled for Goodix MOC Fingerprint Sensor.", 0)
      check(!service.fingerprintConfigured, "empty enrollment is not a fingerprint")
      check(!retry.running, "empty enrollment stops authentication retries")
      check(!service.fingerprintAuthenticating && !reach.running, "empty enrollment closes the attempt and reach timer")

      service.fingerprintConfigured = true
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptReachedDevice = false
      reach.start()
      service.settleFingerprintAttempt()
      check(service.fingerprintUnreachedStreak === 1, "an unreached attempt advances the streak")
      check(retry.running && retry.interval === 1000, "an unreached attempt retries with backoff")
      check(!reach.running, "settle cancels the reach timeout")
      service.handleFingerprintFinished(PamResult.Error)
      check(service.fingerprintUnreachedStreak === 1, "error and completion settle an attempt only once")
      check(service.lockRequested, "a PAM error never unlocks")

      service.fingerprintUnreachedStreak = 3
      service.fingerprintLastNudgeMs = 0
      retry.interval = 8000
      service.nudgeFingerprint()
      check(retry.interval === 250, "input advances a backed-off PAM retry")
      retry.interval = 8000
      service.nudgeFingerprint()
      check(retry.interval === 8000, "continuous input cannot collapse every retry")
      check(service.fingerprintUnavailable, "repeated unreached attempts report unavailable")
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptPromptedAtMs = Date.now() - 5000
      service.noteFingerprintReachedDevice()
      check(Date.now() - service.fingerprintAttemptPromptedAtMs < 2000, "the prompt resets the fast-error clock after a slow claim")
      check(!service.fingerprintUnavailable, "a prompt immediately clears the unavailable notice")
      service.settleFingerprintAttempt()
      check(service.fingerprintUnreachedStreak === 0 && retry.interval === 250, "a reached attempt clears backoff")

      for (var i = 0; i < 3; i++) {
        service.fingerprintAuthenticating = true
        service.fingerprintAttemptReachedDevice = true
        service.fingerprintAttemptFastError = false
        service.fingerprintAttemptPromptedAtMs = Date.now()
        service.settleFingerprintAttempt(true)
        service.handleFingerprintFinished(PamResult.Error)
      }
      check(service.fingerprintUnreachedStreak === 3 && retry.interval === 4000, "fast errors after prompting back off and settle once")
      check(service.fingerprintUnavailable && service.lockRequested, "a prompted but failing reader is unavailable without unlocking")

      service.fingerprintAuthenticating = true
      service.fingerprintAttemptPromptedAtMs = Date.now() - 31000
      service.noteFingerprintReachedDevice()
      service.handleFingerprintFinished(PamResult.Error)
      check(service.fingerprintUnreachedStreak === 0 && retry.interval === 250, "a timeout message cannot restart the fast-error clock")

      service.fingerprintUnreachedStreak = 3
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptPromptedAtMs = Date.now()
      service.handleFingerprintFinished(PamResult.Failed)
      check(service.fingerprintUnreachedStreak === 0 && retry.interval === 250, "a quick mismatch is not a device error")

      service.fingerprintAuthenticating = true
      service.fingerprintAttemptPromptedAtMs = Date.now()
      service.handleFingerprintFinished(PamResult.Error)
      check(service.fingerprintUnreachedStreak === 1, "error completion backs off even without a preceding error signal")
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptReachedDevice = false
      service.fingerprintAttemptPromptedAtMs = Date.now() - 5000
      service.noteFingerprintReachedDevice()
      service.handleFingerprintFinished(PamResult.Error)
      check(service.fingerprintUnreachedStreak === 2, "a slow claim followed by a fast verification error still backs off")

      for (var i = 0; i < 8; i++) {
        service.fingerprintAuthenticating = true
        service.fingerprintAttemptReachedDevice = false
        service.settleFingerprintAttempt()
      }
      check(retry.interval === 40000 && service.fingerprintUnavailable, "persistent misses reach the capped wait")
      service.nudgeFingerprint()
      check(retry.interval === 40000, "input at the cap preserves the daemon's idle window")

      service.fingerprintAuthenticating = true
      service.restartFingerprintAfterSleep()
      check(!service.fingerprintAuthenticating, "resume settles an in-flight attempt")
      check(service.fingerprintUnreachedStreak === 1 && !service.fingerprintUnavailable, "resume grace suppresses an unavailable notice")
      check(retry.running && retry.interval === 1000, "resume retries without retaining the capped wait")
      check(service.lockRequested, "resume never unlocks")

      service.fingerprintAuthenticating = true
      reach.start()
      service.timeoutFingerprintReach()
      check(!service.fingerprintAuthenticating && !reach.running, "the reach bound closes a stuck attempt")
      check(service.lockRequested, "a timeout never unlocks")

      // runBlank and runWake would drive the real displays, so the pause they
      // call is exercised directly.
      var sleepWatch = timer(service, 1000, true)
      service.fingerprintConfigured = true
      service.fingerprintUnreachedStreak = 0
      // Close the resume grace an earlier check opened, so misses count again.
      service.fingerprintResumedAtMs = 0
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptReachedDevice = false
      reach.start()
      service.pauseFingerprint()
      check(service.fingerprintAuthenticating && reach.running, "blanking lets a claim in progress finish under its reach bound")
      check(sleepWatch.running, "the sleep watch covers an attempt still running while blank")
      service.fingerprintAttemptReachedDevice = true
      service.settleFingerprintAttempt()
      check(!retry.running && !sleepWatch.running, "once that attempt ends nothing runs while the displays are off")
      service.resumeFingerprint()
      check(retry.running && retry.interval === 250 && sleepWatch.running, "a wake arms the next attempt and the sleep watch")
      retry.stop()

      for (var j = 0; j < 8; j++) {
        service.fingerprintAuthenticating = true
        service.fingerprintAttemptReachedDevice = false
        service.settleFingerprintAttempt()
      }
      check(retry.interval === 40000, "a failing reader is at its capped wait")
      var streak = service.fingerprintUnreachedStreak
      service.pauseFingerprint()
      check(!retry.running, "blanking stops the backed-off retry")
      service.resumeFingerprint()
      check(retry.running && retry.interval > 39000, "a wake keeps the capped wait so fprintd still gets its idle window")
      check(service.fingerprintUnreachedStreak === streak && streak > 0, "pause and wake keep the miss history")
      service.pauseFingerprint()
      service.fingerprintRetryDueMs = Date.now() + 5000
      service.resumeFingerprint()
      service.fingerprintLastNudgeMs = 0
      service.nudgeFingerprint()
      check(retry.running && retry.interval > 4000, "input after a wake keeps the capped retry's idle window")
      service.pauseFingerprint()
      service.fingerprintRetryDueMs = Date.now() - 1000
      service.resumeFingerprint()
      check(retry.running && retry.interval === 250, "a wait that ran out while blank retries at once on wake")

      // The blank countdown would drive the real displays, so it is stopped
      // whenever the resume path arms it.
      var resumeTimer = resumeWatch(service)
      var blankTimer = timer(service, 5000, false)
      retry.stop()
      service.pauseFingerprint()
      service.noteSleepRequested()
      check(resumeTimer.running, "a lock request while blank watches for a sleep")
      for (var k = 0; k < 20; k++) {
        resumeTimer.lastTickMs = Date.now()
        resumeTimer.triggered()
      }
      check(!resumeTimer.running && service.fingerprintPaused && !retry.running, "a repeated lock with no sleep, as the idle service makes, leaves the reader paused")

      // Likewise the wake, stood in for by a command that touches nothing.
      var wake = wakeProcess(service)
      wake.command = ["true"]
      service.noteSleepRequested()
      resumeTimer.lastTickMs = Date.now() - 60000
      resumeTimer.triggered()
      blankTimer.stop()
      check(wake.running, "a resume lights a panel that was blank before the sleep")
      check(!resumeTimer.running, "the watch ends once it sees the sleep")
      check(!service.fingerprintPaused, "a resume with no input still brings the reader back")
      check(retry.running && retry.interval === 250, "a wake after a sleep while blank recovers at once")
      check(service.fingerprintUnreachedStreak === 0, "a sleep while blank opens the resume grace")

      // Lid open while locked and blanked with no suspend (e.g. external power):
      // lights the panel, resumes fingerprint auth, and re-arms the blank timer.
      retry.stop()
      wake.running = false
      service.pauseFingerprint()
      service.fingerprintRetryDueMs = Date.now() - 1000
      service.runWake()
      var lidBlankRunning = blankTimer.running
      var lidBlankInterval = blankTimer.interval
      blankTimer.stop()
      check(wake.running, "lid wake lights a panel blanked without sleeping")
      check(!service.fingerprintPaused && retry.running && retry.interval === 250, "lid wake resumes fingerprint authentication")
      check(lidBlankRunning && lidBlankInterval === 5000, "lid wake re-arms the lock blank timer")

      // Lid open arriving right after resume before fingerprintResumeTimer ticks
      // still applies the resume grace and longer resume blank window.
      retry.stop()
      wake.running = false
      service.fingerprintUnreachedStreak = 4
      service.fingerprintResumedAtMs = 0
      service.pauseFingerprint()
      service.noteSleepRequested()
      resumeTimer.lastTickMs = Date.now() - 60000
      service.runWake()
      var resumeBlankRunning = blankTimer.running
      var resumeBlankInterval = blankTimer.interval
      // A follow-up normal wake during the resume run-up must not shorten it to 5s.
      service.armBlankTimer()
      var preservedBlankInterval = blankTimer.interval
      blankTimer.stop()
      check(wake.running && !resumeTimer.running, "lid wake after sleep lights the panel and ends the sleep watch")
      check(!service.fingerprintPaused && service.fingerprintUnreachedStreak === 0, "lid wake after sleep opens the resume grace")
      check(resumeBlankRunning && resumeBlankInterval === 15000, "lid wake after sleep uses the longer resume blank window")
      check(preservedBlankInterval === 15000, "armBlankTimer preserves a longer remaining resume window")

      // If fingerprint already resumed before the resume timer's next tick, a
      // wake spanning sleep must not leave fingerprintSleptWhilePaused stranded.
      retry.stop()
      wake.running = false
      service.pauseFingerprint()
      service.noteSleepRequested()
      service.resumeFingerprint()
      resumeTimer.lastTickMs = Date.now() - 60000
      service.runWake()
      blankTimer.stop()
      check(!service.fingerprintSleptWhilePaused, "wake while not paused does not leave fingerprintSleptWhilePaused set")
      resumeTimer.stop()

      retry.stop()
      service.pauseFingerprint()
      service.noteSleepRequested()
      service.resetAuthenticationState()
      check(!resumeTimer.running, "unlock reset drops a pending resume")
      service.lockRequested = true
      service.fingerprintConfigured = true
      service.pauseFingerprint()

      service.lockRequested = false
      service.resetAuthenticationState()
      check(!retry.running && !reach.running && !recheck.running, "unlock reset stops every fingerprint timer")
      check(!service.fingerprintPaused, "unlock reset clears a pause so the next lock starts the reader")
      service.applyFingerprintProbe("Daemon is restarting", 0)
      check(!recheck.running, "an unknown probe outside the lock cannot restart it")
    } finally {
      service.lockRequested = false
      service.resetAuthenticationState()
      service.destroy()
    }
  }

  property var probeService: null
  property var probeProcess: null
  property int probePhase: 0
  property double probeStartedAt: 0

  function finish() {
    probeDeadline.stop()
    if (probeService) {
      probeService.lockRequested = false
      probeService.resetAuthenticationState()
      probeService.destroy()
      probeService = null
    }
    var payload = JSON.stringify({ ok: failures.length === 0, checks: checks, failures: failures })
    var quoted = "'" + payload.replace(/'/g, "'\\''") + "'"
    Quickshell.execDetached(["bash", "-c", "printf '%s' " + quoted + " > \"$1\"", "_", resultPath])
  }

  function startDeadlineProbe() {
    var component = Qt.createComponent("file://" + Quickshell.env("OMARCHY_QML_PROBE_SERVICE"), Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    probeService = component.createObject(host, { omarchyPath: rootPath })
    if (!probeService) throw new Error(component.errorString())
    var objects = probeService.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].command && String(objects[i].command).indexOf("fprintd-list") >= 0) probeProcess = objects[i]
    }
    if (!probeProcess) throw new Error("Missing production discovery Process")
    probeProcess.running = false
    probeSettle.start()
  }

  Timer {
    id: probeSettle
    interval: 100
    onTriggered: {
      root.probeService.fingerprintConfigured = true
      var command = root.probeProcess.command
      command[2] = "export OMARCHY_TIMEOUT_CHECK=1; " + command[2]
      root.probeProcess.command = command
      root.probeProcess.exited.connect(function(exitCode) {
        Qt.callLater(function() {
          try {
            if (root.probePhase === 1) {
              root.check(exitCode === 124 || exitCode === 137, "stalled discovery exits through the production timeout")
              root.check(Date.now() - root.probeStartedAt >= 4500, "the real discovery deadline is exercised")
              root.check(root.probeService.fingerprintConfigured, "timed-out partial output preserves known enrollment through onExited")
              root.probePhase = 2
              root.probeService.refreshFingerprintStatus()
            } else if (root.probePhase === 2) {
              root.check(exitCode === 0 && !root.probeService.fingerprintConfigured, "a later discovery retries and applies a definitive result")
              root.finish()
            }
          } catch (error) {
            root.failures.push(String(error))
            root.finish()
          }
        })
      })
      root.probePhase = 1
      root.probeStartedAt = Date.now()
      probeDeadline.start()
      root.probeService.refreshFingerprintStatus()
    }
  }

  Timer {
    id: probeDeadline
    interval: 8000
    onTriggered: {
      root.failures.push("stalled discovery did not finish and retry within its deadline")
      root.finish()
    }
  }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      try {
        root.run()
        root.startDeadlineProbe()
      } catch (error) {
        root.failures.push(String(error))
        root.finish()
      }
    }
  }
}
