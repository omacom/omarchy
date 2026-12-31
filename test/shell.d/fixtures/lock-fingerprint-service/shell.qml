import QtQuick
import Quickshell
import Quickshell.Services.Pam
import qs.Commons
import "services"
import "services/AuthServiceStore.js" as AuthServiceStore

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  property var failures: []
  property int checks: 0

  Item { id: host }
  QtObject { id: agent; property bool authenticationBlocked: true }
  PluginShellApi {
    id: cloneShell
    pluginId: "custom.lock"
    lockConfig: ({ layout: "clock", blur: false })
    barConfig: ({ layout: { center: [{ id: "omarchy.clock", format: "h:mm AP" }] } })
  }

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
      AuthServiceStore.put("custom.polkit", agent)
      AuthServiceStore.put("custom.lock", service)
      check(agent.authenticationBlocked, "startup lock discovery blocks Polkit")
      check(service.lockConfig.layout === undefined, "a lock without a shell has the default look")
      service.shell = cloneShell
      check(service.lockConfig.layout === "clock" && service.lockConfig.blur === false, "a cloned lock reads its own settings")
      check(service.timeFormat === "h:mm AP", "a cloned lock's clock follows the bar's")
      service.shell = null
      service.strandedLockResolved = true
      check(!agent.authenticationBlocked, "an unlocked resolved session permits Polkit")
      service.strandedLock = true
      check(agent.authenticationBlocked, "a stranded secure lock blocks Polkit during recovery")
      service.strandedLock = false
      service.strandedLockResolved = false
      service.lockRequested = true
      // finishUnlock wakes the displays, as do the resume cases below.
      var wake = wakeProcess(service)
      wake.command = ["true"]
      service.finishUnlock()
      wake.running = false
      check(service.strandedLockResolved && !agent.authenticationBlocked, "authenticated unlock recovers exhausted startup discovery")
      var retry = timer(service, 250, false)
      var reach = timer(service, 20000, false)
      var recheck = timer(service, 1000, false)
      service.lockRequested = true
      check(agent.authenticationBlocked, "the lock request blocks Polkit before a secure surface exists")

      service.applyFingerprintProbe("Could not activate remote peer")
      check(!service.fingerprintConfigured, "unknown cannot invent an enrollment")
      check(recheck.running && recheck.interval === 1000, "unknown schedules a paced probe")

      service.applyFingerprintProbe("Could not activate remote peer")
      service.applyFingerprintProbe("No devices available")
      check(!service.fingerprintConfigured && service.fingerprintUnavailable, "an initial outage shows unavailable without inventing enrollment")
      service.nudgeFingerprint()
      check(recheck.interval === 250, "input promptly retries an initial unknown probe")

      service.applyFingerprintProbe("Fingerprints for user test on Goodix:\n - #0: right-index-finger")
      check(service.fingerprintConfigured, "a real enrollment row enables fingerprint")
      check(!service.fingerprintUnavailable && !recheck.running, "a definitive enrollment clears probe notice and recheck")
      service.applyFingerprintProbe("ListEnrolledFingers failed: Timeout was reached")
      check(service.fingerprintConfigured, "unknown preserves a known enrollment")
      service.applyFingerprintProbe("No devices available")
      service.applyFingerprintProbe("ListEnrolledFingers failed: Timeout was reached")
      check(!service.fingerprintUnavailable && !recheck.running, "known enrollment uses PAM recovery without competing probe retries")

      service.fingerprintAuthenticating = true
      retry.start()
      reach.start()
      service.applyFingerprintProbe("User test has no fingers enrolled for Goodix MOC Fingerprint Sensor.")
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

      service.noteSleepRequested()
      resumeTimer.lastTickMs = Date.now() - 60000
      resumeTimer.triggered()
      blankTimer.stop()
      check(wake.running, "a resume lights a panel that was blank before the sleep")
      check(!resumeTimer.running, "the watch ends once it sees the sleep")
      check(!service.fingerprintPaused, "a resume with no input still brings the reader back")
      check(retry.running && retry.interval === 250, "a wake after a sleep while blank recovers at once")
      check(service.fingerprintUnreachedStreak === 0, "a sleep while blank opens the resume grace")

      // The countdown can run out after the lock request, while logind still
      // holds the suspend: the panel is lit at the request, blank at the sleep.
      retry.stop()
      service.noteSleepRequested()
      check(resumeTimer.running, "a lock request while lit watches for a sleep")
      resumeTimer.lastTickMs = Date.now()
      resumeTimer.triggered()
      check(resumeTimer.running && !blankTimer.running, "the watch outlives a tick while the panel is lit")
      service.pauseFingerprint()
      resumeTimer.lastTickMs = Date.now() - 60000
      if (resumeTimer.running) resumeTimer.triggered()
      var heldBlankRunning = blankTimer.running
      var heldBlankInterval = blankTimer.interval
      blankTimer.stop()
      check(!service.fingerprintPaused && heldBlankRunning && heldBlankInterval === 15000,
        "a resume lights a panel that blanked after the lock request, for the longer window")
      retry.stop()
      service.noteSleepRequested()
      resumeTimer.lastTickMs = Date.now() - 60000
      resumeTimer.triggered()
      check(!resumeTimer.running && !blankTimer.running, "a resume with the panel still lit only ends the watch")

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
      service.applyFingerprintProbe("Daemon is restarting")
      check(!recheck.running, "an unknown probe outside the lock cannot restart it")

      // Clamshell mode: a built-in reader hidden behind a closed lid must not
      // trigger the red unavailable error or retry loop, while an external
      // reader that stays reachable keeps working and opening the lid restores
      // normal probing and authentication.
      service.resetAuthenticationState()
      service.lockRequested = true
      service.fingerprintConfigured = false
      service.applyLaptopClosed(true)
      service.applyFingerprintProbe("No devices available")
      check(service.fingerprintLidHidden && !service.fingerprintUnavailable && !recheck.running,
        "a missing reader while the lid is closed hides fingerprint instead of reporting unavailable")
      check(service.fingerprintProbeStreak === 0, "a closed-lid probe miss does not advance the outage streak")

      // A transient fprintd startup/activation failure while the lid is closed
      // keeps re-probing on its normal backoff timer without spawning a fresh
      // lid check or cutting the recovery window short when lid state stays
      // closed, so a reachable external USB reader is not left hidden.
      service.resetAuthenticationState()
      service.lockRequested = true
      service.fingerprintConfigured = false
      service.applyLaptopClosed(true)
      service.applyFingerprintProbe("Impossible to get devices: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer")
      check(!service.fingerprintLidHidden && !service.fingerprintUnavailable && recheck.running,
        "a transient fprintd error while the lid is closed keeps re-probing without flashing unavailable")
      service.applyLaptopClosed(true)
      check(service.fingerprintProbeStreak === 1 && recheck.running && recheck.interval === 1000,
        "re-confirming a closed lid during probe backoff preserves the 1s recovery window")
      service.applyFingerprintProbe("Fingerprints for user test on External USB:\n - #0: right-index-finger")
      check(service.fingerprintConfigured && !service.fingerprintLidHidden && !recheck.running,
        "a reachable external reader recovers after a transient closed-lid probe error")

      // Repeated transient probe failures while closed hide cleanly once they
      // reach the unavailable threshold instead of surfacing the red notice.
      service.resetAuthenticationState()
      service.lockRequested = true
      service.fingerprintConfigured = false
      service.applyLaptopClosed(true)
      for (var c = 0; c < 3; c++) {
        service.applyFingerprintProbe("ListEnrolledFingers failed: Timeout was reached")
      }
      check(service.fingerprintLidHidden && !service.fingerprintUnavailable && !recheck.running,
        "persistent probe failures while closed hide cleanly instead of showing unavailable")

      // Already enrolled from when the lid was open, then locked in clamshell.
      service.resetAuthenticationState()
      service.lockRequested = true
      service.fingerprintConfigured = true
      service.applyLaptopClosed(true)
      service.applyFingerprintProbe("No devices available")
      check(service.fingerprintConfigured && service.fingerprintLidHidden,
        "a clamshell probe miss preserves enrollment while hiding fingerprint")
      check(!service.fingerprintUnavailable && !service.fingerprintMonitoring,
        "hiding for a closed lid suppresses the unavailable notice and stops monitoring")

      // PAM failing to reach a reader while closed hides at once when fprintd
      // already reported no devices, and gives a transient miss a retry first
      // before hiding at the unavailable threshold.
      service.fingerprintLidHidden = false
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptReachedDevice = false
      service.settleFingerprintAttempt()
      check(service.fingerprintLidHidden && !service.fingerprintUnavailable && !retry.running,
        "an unreached PAM attempt with no devices and lid closed hides fingerprint without retrying")
      check(service.fingerprintUnreachedStreak === 0,
        "an unreached PAM attempt with no devices and lid closed does not advance the miss streak")

      service.resetAuthenticationState()
      service.lockRequested = true
      service.fingerprintConfigured = true
      service.applyLaptopClosed(true)
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptReachedDevice = false
      service.settleFingerprintAttempt()
      check(!service.fingerprintLidHidden && !service.fingerprintUnavailable && retry.running,
        "a first unreached PAM attempt while closed retries in case an external reader is starting")
      for (var m = 0; m < 2; m++) {
        service.fingerprintAuthenticating = true
        service.fingerprintAttemptReachedDevice = false
        service.settleFingerprintAttempt()
      }
      check(service.fingerprintLidHidden && !service.fingerprintUnavailable && !retry.running,
        "persistent unreached PAM attempts while closed hide instead of surfacing unavailable")

      // Closing the lid after an already-unavailable streak clears the error.
      service.resetAuthenticationState()
      service.applyLaptopClosed(false)
      service.lockRequested = true
      service.fingerprintConfigured = true
      for (var u = 0; u < 3; u++) {
        service.fingerprintAuthenticating = true
        service.fingerprintAttemptReachedDevice = false
        service.settleFingerprintAttempt()
      }
      check(service.fingerprintUnavailable, "three open-lid misses still report unavailable")
      service.applyLaptopClosed(true)
      check(service.fingerprintLidHidden && !service.fingerprintUnavailable && !retry.running,
        "confirming a closed lid clears an unavailable streak and suppresses the unavailable notice")
      check(service.fingerprintUnreachedStreak === 0, "confirming a closed lid resets the miss streak")

      // An external USB reader stays usable while the lid is closed.
      service.applyFingerprintProbe("Fingerprints for user test on External USB:\n - #0: right-index-finger")
      check(service.fingerprintConfigured && !service.fingerprintLidHidden,
        "a reachable external reader clears closed-lid suppression")
      service.fingerprintAuthenticating = true
      service.fingerprintAttemptReachedDevice = true
      service.fingerprintAttemptFastError = false
      service.applyLaptopClosed(true)
      check(service.fingerprintReady && !service.fingerprintLidHidden,
        "an active external reader stays ready while the lid is closed")
      service.fingerprintAuthenticating = false
      service.fingerprintAttemptReachedDevice = false

      // Opening the lid restores normal fingerprint status and clears hiding.
      service.applyFingerprintProbe("No devices available")
      check(service.fingerprintLidHidden, "losing the reader while closed hides it again")
      service.applyLaptopClosed(false)
      check(!service.laptopClosed && !service.fingerprintLidHidden,
        "opening the lid clears closed-lid suppression")
      check(service.fingerprintMonitoring, "opening the lid restores fingerprint monitoring")
      service.lockRequested = false
      service.resetAuthenticationState()
    } finally {
      service.lockRequested = false
      service.resetAuthenticationState()
      AuthServiceStore.destroy("custom.lock")
      check(agent.authenticationBlocked, "losing the lock service blocks Polkit")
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
