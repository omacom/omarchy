import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import "ClockFormat.js" as ClockFormat
import "FingerprintModel.js" as FingerprintModel

Item {
  id: root

  property var shell: null
  property var publishSessionLocked: null
  property string omarchyPath: ""

  readonly property string home: Quickshell.env("HOME")
  readonly property string stateHome: home + "/.local/state"
  readonly property string userName: Quickshell.env("USER") || Quickshell.env("LOGNAME")
  readonly property string currentBackgroundLink: stateHome + "/omarchy/current/background"

  property bool lockRequested: false
  property bool pendingSessionLock: false
  property bool peoplePresent: false
  property bool loginScreenHandingOff: false
  property bool loginScreenRevealArmed: false
  property string loginScreenBackground: ""
  property bool authenticatingPassword: false
  property bool fingerprintAuthenticating: false
  // The reader has a finger and is matching it. pam_fprintd says nothing until
  // the verdict, and a match-on-chip reader (a Mac's Touch ID, behind its
  // Secure Enclave) takes a moment, so without this the touch looks ignored.
  property bool fingerprintScanning: false
  // The reader has just rejected a finger. pam_fprintd retries on its own,
  // so one wrong finger otherwise goes quietly back to waiting; only the
  // final lockout showed.
  property bool fingerprintRejected: false
  // Counts rejections, so each one is shown even when the next lands while
  // the last one's red is still up: the flag above doesn't change then.
  property int fingerprintRejectCount: 0
  // A finger on the reader, or the moment after a rejection, holds the idle
  // blank as a password check does: the countdown otherwise ran on through
  // the match and the retry, and the panel went dark under the finger.
  readonly property bool fingerprintHoldsDisplay: fingerprintScanning || fingerprintRejected
  // fprintd is watched while locked with a reader enrolled, even while the
  // displays are blanked, so a touch during an active attempt can wake the
  // panel and show the scan.
  readonly property bool fingerprintMonitoring: lockRequested && fingerprintConfigured
  property bool passwordPamConfigured: false
  property bool fingerprintConfigured: false
  property int fingerprintUnreachedStreak: 0
  property bool fingerprintAttemptReachedDevice: false
  property bool fingerprintAttemptFastError: false
  property double fingerprintAttemptPromptedAtMs: 0
  property double fingerprintLastNudgeMs: 0
  property double fingerprintLastSettleMs: 0
  property double fingerprintResumedAtMs: 0
  property int fingerprintProbeStreak: 0
  // While the lock has the displays off no new attempt starts, so the reader
  // isn't held awake all night; any wake starts it again.
  property bool fingerprintPaused: false
  // When input last started a wake, or 0 when a blank may have undone it.
  property double wokeAtMs: 0
  // The sleep watch is stopped while paused, so a sleep seen after the
  // pre-suspend lock request is marked here instead.
  property bool fingerprintSleptWhilePaused: false
  // When the armed retry is due, so time spent blank counts toward it.
  property double fingerprintRetryDueMs: 0
  // The backoff the armed retry was set to; a wake shortens the timer to the
  // remaining wait, so the input guard reads the tier from here instead.
  property int fingerprintRetryBackoffMs: 0
  // Outputs the lock last saw, so only a display arriving counts as a wake.
  property int knownScreenCount: 0
  property bool previewVisible: false
  property string enteredPassword: ""
  property string pendingPassword: ""
  property string failureMessage: ""
  property int failedAttempts: 0
  property string backgroundPath: ""
  property string videoPosterPath: ""
  property int backgroundVersion: 0
  // The wallpaper file's mtime and size. The lock caches its wallpaper by
  // version, so a file overwritten in place must bump the version too.
  property string backgroundSignature: ""
  property string lastEvent: "init"
  property string lastEventAt: ""
  readonly property bool videoBackground: Util.isVideoPath(backgroundPath)
  property bool strandedLock: false
  property bool strandedLockResolved: false
  property string usbTarget: ""
  property string usbApplied: ""
  property string usbInFlight: ""
  property int usbGeneration: 0
  property int usbInFlightGeneration: 0
  property bool usbFailureReported: false
  property bool usbRetried: false
  property bool usbInactive: false
  property bool usbHeld: false
  property bool usbLogoutPending: false
  property int usbSeatFailures: 0
  readonly property bool usbPolicyReady: !sessionLocked || usbApplied === "lock"

  function requestUsbPolicy(action, fresh = false) {
    if (fresh) {
      usbSeatFailures = 0
      usbSeatRestart.stop()
    }
    usbGeneration++
    usbRetried = false
    usbTarget = action
    usbApplied = ""
    if (action && !usbSeatMonitor.running && !usbSeatRestart.running && usbSeatFailures < 2)
      usbSeatMonitor.running = true
    startUsbPolicy()
  }

  function startUsbPolicy() {
    if (usbInactive || usbPolicyProc.running || usbTarget === "" || usbApplied === usbTarget) return
    usbPolicyRetry.stop()
    usbInFlight = usbTarget
    usbLogoutPending = false
    usbInFlightGeneration = usbGeneration
    usbPolicyProc.command = [omarchyPath + "/bin/omarchy-usb-lock-session", usbInFlight]
    usbPolicyProc.running = true
  }

  function usbSeatChanged(event) {
    if (event === "ready" && !usbInactive && !usbHeld) return
    if (event === "logout" && !usbHeld && !usbFailureReported) {
      // The owner can disappear between logind's inventory and a held reply.
      if (usbPolicyProc.running && usbInFlight === "unlock") usbLogoutPending = true
      return
    }
    usbInactive = event === "inactive"
    if (usbInactive) {
      // Even an in-flight reply belongs to the old activation.
      usbGeneration++
      usbPolicyRetry.stop()
      usbApplied = ""
    } else if (currentlyLocked() || strandedLock) {
      requestUsbPolicy("lock")
    } else {
      // A VT switch or another owner's logout is not an unlock signal.
      // Re-probe this compositor and discard any answer from before the edge.
      requestUsbPolicy("")
      strandedLockResolved = false
      if (strandedLockCheckProc.running) strandedLockCheckProc.discard = true
      strandedLockRetryTimer.rearm()
      checkStrandedLock()
    }
  }

  // A clone of this plugin gets lockConfig in place of the whole shellConfig.
  readonly property var lockConfig: {
    var config = shell && (shell.shellConfig ? shell.shellConfig.lock : shell.lockConfig)
    return Util.isPlainObject(config) ? config : ({})
  }
  readonly property string timeFormat: ClockFormat.timeFormat(shell && shell.barConfig)
  readonly property date now: clockLoader.item ? clockLoader.item.date : new Date()
  readonly property bool locked: lockRequested || sessionLock.locked || sessionLock.secure
  readonly property bool sessionLocked: locked || strandedLock
  function syncSessionLocked() {
    if (typeof publishSessionLocked === "function") publishSessionLocked(currentlyLocked() || strandedLock)
  }
  onSessionLockedChanged: syncSessionLocked()
  onLockRequestedChanged: syncSessionLocked()
  onPublishSessionLockedChanged: syncSessionLocked()

  // Decisions read the lock state afresh. A property binding that missed a change
  // notification once reported locked after an unlock, and a lock request before
  // suspend then took that for done and never locked the session.
  function currentlyLocked() {
    return lockRequested || sessionLock.locked || sessionLock.secure
  }
  readonly property bool authenticating: authenticatingPassword || fingerprintAuthenticating
  // A prompt clears the unavailable notice before the attempt finishes.
  readonly property bool fingerprintUnavailable: FingerprintModel.isUnavailable(fingerprintProbeStreak) || (fingerprintConfigured && (!fingerprintAttemptReachedDevice || fingerprintAttemptFastError) && FingerprintModel.isUnavailable(fingerprintUnreachedStreak))
  // Enrollment alone does not mean this PAM conversation owns the reader.
  readonly property bool fingerprintReady: fingerprintConfigured && fingerprintAuthenticating && fingerprintAttemptReachedDevice && !fingerprintAttemptFastError

  function realScreenCount() {
    var screens = Quickshell.screens || []
    var count = 0

    for (var i = 0; i < screens.length; i++) {
      var screen = screens[i]
      if (screen && screen.name && screen.width > 0 && screen.height > 0) count += 1
    }

    return count
  }

  function queueSessionLock() {
    pendingSessionLock = true
    if (!sessionLockStabilizeTimer.running) logEvent("lock-pending: screen-stabilizing")
    sessionLockStabilizeTimer.restart()
  }

  function requestSessionLock() {
    if (!lockRequested || sessionLock.locked || sessionLockStabilizeTimer.running) return

    // Another plugin's lock can make secure true without signalling us when it releases.
    if (sessionLock.secure) {
      sessionLockStabilizeTimer.start()
      return
    }

    // Lock even with no screen: the compositor secures the session without a
    // surface and one is made when an output arrives, but suspend won't wait.
    pendingSessionLock = false
    sessionLock.locked = true
  }

  // ext-session-lock outlives its client, and a restart carries no lock over, so
  // a session locked this early may be an orphan behind Hyprland's failsafe. It
  // may also be another shell's live lock, which Hyprland would let this one
  // take over and then strand on exit, so the helper answers undetermined while
  // another locker runs. Outputs are often still absent here, so ask until the
  // answer means something.
  function checkStrandedLock() {
    if (strandedLockResolved || strandedLockCheckProc.running) return

    // A lock this shell took is nobody's orphan.
    if (currentlyLocked()) {
      strandedLockResolved = true
      return
    }

    strandedLockCheckProc.running = true
  }

  // A late compositor event can overlap the last timed probe. Remember one
  // edge, not another polling budget. Only the probe can resolve the lock.
  function retryStrandedLock() {
    if (strandedLockResolved || strandedLockRetryTimer.remaining > 0) return
    if (strandedLockCheckProc.running) strandedLockCheckProc.checkAgain = true
    else checkStrandedLock()
  }

  function recoverStrandedLock() {
    if (!strandedLock || currentlyLocked() || !passwordPamConfigured) return

    logEvent("lock-stranded: recovering")
    if (beginLock()) strandedLock = false
  }

  function refreshBackground() {
    if (!readlinkProc.running) readlinkProc.running = true
  }

  function refreshPoster() {
    if (!root.videoBackground) {
      root.videoPosterPath = ""
      return
    }
    if (posterProc.running) return
    posterProc.sourcePath = root.backgroundPath
    posterProc.running = true
  }

  function refreshFingerprintStatus() {
    if (!fingerprintCheckProc.running) fingerprintCheckProc.running = true
  }

  // Only definitive enrollment results may disable authentication.
  function applyFingerprintProbe(text) {
    var status = FingerprintModel.classifyProbe(text)
    if (status === "unknown") {
      if (fingerprintConfigured) return
      fingerprintProbeStreak += 1
      if (lockRequested) {
        fingerprintRecheckTimer.interval = FingerprintModel.retryDelayMs(fingerprintProbeStreak)
        fingerprintRecheckTimer.restart()
      }
      return
    }
    fingerprintProbeStreak = 0
    fingerprintRecheckTimer.stop()
    fingerprintConfigured = status === "yes"
    if (lockRequested && fingerprintConfigured) {
      // A pending retry already owns the next attempt.
      if (!fingerprintRetryTimer.running) startFingerprint()
    } else if (!fingerprintConfigured) {
      // abort() delivers no completion signal, so close the attempt here
      // too; settle returns before arming a retry while unconfigured.
      if (fingerprintPam.active) fingerprintPam.abort()
      settleFingerprintAttempt()
      fingerprintRetryTimer.stop()
    }
  }

  function logEvent(event) {
    lastEvent = event
    lastEventAt = new Date().toISOString()
    console.log("omarchy lock " + lastEventAt + " " + event)
  }

  function resetAuthenticationState() {
    enteredPassword = ""
    pendingPassword = ""
    failureMessage = ""
    failedAttempts = 0
    authenticatingPassword = false
    fingerprintAuthenticating = false
    fingerprintScanning = false
    fingerprintRejected = false
    fingerprintRejectCount = 0
    fingerprintUnreachedStreak = 0
    fingerprintAttemptFastError = false
    fingerprintAttemptPromptedAtMs = 0
    fingerprintLastNudgeMs = 0
    fingerprintLastSettleMs = 0
    fingerprintResumedAtMs = 0
    fingerprintProbeStreak = 0
    fingerprintPaused = false
    fingerprintSleptWhilePaused = false
    fingerprintRecheckTimer.stop()
    fingerprintRetryTimer.stop()
    fingerprintReachTimer.stop()
    fingerprintResumeTimer.stop()
    fingerprintScanTimer.stop()
    fingerprintRejectTimer.stop()
    if (passwordPam.active) passwordPam.abort()
    if (fingerprintPam.active) fingerprintPam.abort()
  }

  function beginLock() {
    if (!passwordPamConfigured) {
      logEvent("lock-denied: missing-pam")
      return false
    }

    resetAuthenticationState()
    peopleFile.reload()
    loginColorsFile.reload()
    loginScreenHandingOff = peoplePresent
    loginScreenRevealArmed = false
    loginScreenRevealGuard.stop()
    lockRequested = true
    strandedLockResolved = true
    requestUsbPolicy("lock", true)
    armBlankTimer()
    logEvent("lock-requested")
    queueSessionLock()

    Qt.callLater(function() {
      root.refreshBackground()
      root.refreshFingerprintStatus()
    })

    return true
  }

  function finishUnlock() {
    if (!root.currentlyLocked()) return

    lockRequested = false
    pendingSessionLock = false
    sessionLockStabilizeTimer.stop()
    loginScreenRevealGuard.stop()
    loginScreenRevealArmed = false
    resetAuthenticationState()
    idleBlankTimer.stop()
    sessionLock.locked = false
    loginScreen.stdinEnabled = false
    // A successful authentication of our own lock resolves startup uncertainty,
    // including discovery that exhausted its retry budget before this lock.
    strandedLock = false
    strandedLockResolved = true
    syncSessionLocked()
    requestUsbPolicy("unlock", true)
    logEvent("unlocked")
    runWake()
  }

  function revealInSessionLock() {
    if (!loginScreenHandingOff) return
    loginScreenHandingOff = false
    loginScreenRevealArmed = false
    loginScreenRevealGuard.stop()
    // Close the helper's stdin so omarchy-login-screen exits cleanly on this
    // active VT (restoring audio and stopping an idle greeter if still waiting),
    // and onExited reclaims fingerprint and idle-blank management once it stops.
    if (loginScreen.running) loginScreen.stdinEnabled = false
    startFingerprint()
    armBlankTimer()
  }

  function armBlankTimer(delayMs) {
    var now = Date.now()
    var targetMs = delayMs || idleBlankTimer.idleMs
    if (idleBlankTimer.running && idleBlankTimer.armedAt > 0) {
      var elapsedMs = now - idleBlankTimer.armedAt
      if (elapsedMs > idleBlankTimer.interval + 2000) targetMs = Math.max(targetMs, idleBlankTimer.resumeMs)
      else if (elapsedMs >= 0 && idleBlankTimer.interval - elapsedMs > targetMs) return
    }
    idleBlankTimer.interval = targetMs
    idleBlankTimer.armedAt = now
    idleBlankTimer.restart()
  }

  function runWake(delayMs) {
    if (lockRequested && fingerprintPaused && fingerprintResumeTimer.running
        && FingerprintModel.spannedSleep(Date.now() - fingerprintResumeTimer.lastTickMs, fingerprintResumeTimer.interval)) {
      fingerprintResumeTimer.stop()
      fingerprintSleptWhilePaused = true
      delayMs = Math.max(delayMs || 0, idleBlankTimer.resumeMs)
    }
    if (!wakeProcess.running) wakeProcess.running = true
    if (lockRequested) armBlankTimer(delayMs)
    resumeFingerprint()
    nudgeFingerprint()
  }

  // Every key, click and pointer move on the lock surface. A wake starts some
  // forty processes, so one that input started in the last few seconds stands
  // for the input that follows it, unless the displays blanked since.
  function wakeForInput() {
    var sinceWakeMs = Date.now() - wokeAtMs
    if (sinceWakeMs >= 0 && sinceWakeMs < idleBlankTimer.idleMs) {
      if (lockRequested) armBlankTimer()
      nudgeFingerprint()
    } else {
      // A wake or blank already running can miss or undo this one, so it doesn't count.
      wokeAtMs = wakeProcess.running || blankProcess.running ? 0 : Date.now()
      runWake()
    }
  }

  // An attempt already running is left to finish under its own timeouts, so
  // a slow claim still completes; only the next one waits for a wake.
  function pauseFingerprint() {
    if (fingerprintPaused) return
    fingerprintPaused = true
    fingerprintRetryTimer.stop()
    clearFingerprintScan()
    clearFingerprintReject()
  }

  // The retry keeps whatever backoff was armed, counting the time spent blank,
  // so a failing reader still gets its idle window; after a sleep it recovers
  // at once, as the sleep watch does.
  function resumeFingerprint() {
    if (!fingerprintPaused) return
    fingerprintPaused = false
    if (fingerprintSleptWhilePaused) {
      fingerprintSleptWhilePaused = false
      noteFingerprintResumed()
      fingerprintRetryBackoffMs = FingerprintModel.MATCH_RETRY_MS
      fingerprintRetryTimer.interval = FingerprintModel.MATCH_RETRY_MS
    } else {
      fingerprintRetryTimer.interval = Math.max(FingerprintModel.MATCH_RETRY_MS, fingerprintRetryDueMs - Date.now())
    }
    if (lockRequested && fingerprintConfigured && !fingerprintAuthenticating) fingerprintRetryTimer.restart()
  }

  // A resume brings no input to wake the lock, so after a lock request the
  // panel and the reader come back once a sleep is seen; the blank countdown
  // then takes both away again if nothing else happens. The idle service
  // repeats the same request without sleeping, so the sleep has to be seen.
  function noteSleepRequested() {
    if (!lockRequested) return
    // logind holds a suspend for its inhibitor delay, at most 15 seconds here.
    fingerprintResumeTimer.ticksLeft = 20
    fingerprintResumeTimer.lastTickMs = Date.now()
    fingerprintResumeTimer.restart()
  }

  // User activity advances retries without recreating a busy retry loop.
  function nudgeFingerprint() {
    if (!lockRequested) return
    if (!fingerprintConfigured && fingerprintRecheckTimer.running) {
      var now = Date.now()
      if (FingerprintModel.shouldNudge(now, fingerprintLastNudgeMs, now - FingerprintModel.IDLE_CLEAR_MS, fingerprintRecheckTimer.interval)) {
        fingerprintLastNudgeMs = now
        fingerprintRecheckTimer.interval = FingerprintModel.MATCH_RETRY_MS
        fingerprintRecheckTimer.restart()
      }
      return
    }
    if (!fingerprintConfigured) return
    if (fingerprintPam.active || fingerprintAuthenticating) return
    if (!fingerprintRetryTimer.running) return
    var now = Date.now()
    if (!FingerprintModel.shouldNudge(now, fingerprintLastNudgeMs, fingerprintLastSettleMs, fingerprintRetryBackoffMs)) return
    fingerprintLastNudgeMs = now
    armFingerprintRetry(FingerprintModel.MATCH_RETRY_MS)
  }


  function armFingerprintRetry(delayMs) {
    fingerprintRetryTimer.interval = delayMs
    fingerprintRetryBackoffMs = delayMs
    fingerprintRetryDueMs = Date.now() + delayMs
    if (!fingerprintPaused) fingerprintRetryTimer.restart()
  }

  // Reset pre-sleep failures while the resume hook restarts fprintd.
  function noteFingerprintResumed() {
    var now = Date.now()
    if (FingerprintModel.inResumeGrace(now, fingerprintResumedAtMs)) return
    logEvent("fingerprint-resume: streak=" + fingerprintUnreachedStreak)
    fingerprintResumedAtMs = now
    fingerprintUnreachedStreak = 0
  }

  // A suspended PAM conversation may be orphaned by the daemon restart.
  function restartFingerprintAfterSleep() {
    noteFingerprintResumed()
    if (fingerprintAuthenticating || fingerprintPam.active) {
      if (fingerprintPam.active) fingerprintPam.abort()
      settleFingerprintAttempt()
      return
    }
    if (!fingerprintRetryTimer.running) return
    armFingerprintRetry(FingerprintModel.MATCH_RETRY_MS)
  }

  function runBlank() {
    if (loginScreen.running) return
    pauseFingerprint()
    wokeAtMs = 0
    if (!blankProcess.running) blankProcess.running = true
  }

  function submitPassword(value) {
    var password = String(value || "")
    if (!lockRequested || authenticatingPassword || password.length === 0) return

    wakeForInput()
    pendingPassword = password
    failureMessage = ""
    authenticatingPassword = true

    if (!passwordPam.start()) {
      handlePasswordFailure()
      return
    }

    Qt.callLater(respondToPasswordPrompt)
  }

  function respondToPasswordPrompt() {
    if (!authenticatingPassword || !passwordPam.active || !passwordPam.responseRequired) return
    passwordPam.respond(pendingPassword)
  }

  // onError and onCompleted can both fire; settle each password attempt once
  // and always clear pendingPassword even if the lock was already dismissed.
  function handlePasswordFailure() {
    if (!authenticatingPassword) return

    authenticatingPassword = false
    pendingPassword = ""
    if (!lockRequested) return

    enteredPassword = ""
    failedAttempts += 1
    failureMessage = I18n.t("lock.authenticationFailed").arg(I18n.formatNumber(failedAttempts))
    runWake()
  }

  function startFingerprint() {
    if (!lockRequested || !sessionLock.secure || !fingerprintConfigured || fingerprintPaused) return
    if (fingerprintPam.active || fingerprintAuthenticating || loginScreen.running) return

    fingerprintAuthenticating = true
    fingerprintAttemptReachedDevice = false
    fingerprintAttemptFastError = false
    fingerprintAttemptPromptedAtMs = 0
    if (!fingerprintPam.start()) {
      // Pace a failed start while checking whether its PAM configuration was
      // removed; a definitive "no" stops retries and hides the indicator.
      settleFingerprintAttempt()
      refreshFingerprintStatus()
      return
    }
    // Bound claims that never prompt; a normal verify waits for a finger
    // under pam_fprintd's own timeout after reaching the reader.
    fingerprintReachTimer.restart()
  }

  // A prompt proves the claim landed, so stop waiting for reachability.
  function noteFingerprintReachedDevice() {
    if (fingerprintAttemptReachedDevice) return
    fingerprintAttemptReachedDevice = true
    fingerprintAttemptPromptedAtMs = Date.now()
    fingerprintReachTimer.stop()
  }

  // The reader's finger status arrives through fprintd's D-Bus property,
  // which the monitor process prints a line for. Only a finger during the
  // lock's own attempt, with the watch on, is a scan: fprintd reports one for
  // any claimant's operation, and a line already in the pipe when an unlock
  // stopped the watch would otherwise start one after unlock. A touch while
  // the displays are blanked wakes the panel and holds it lit for the match.
  function applyFingerprintMonitorLine(line) {
    var present = FingerprintModel.parseFingerPresent(line)
    if (present === null) return
    if (present && fingerprintAuthenticating && fingerprintMonitoring) {
      if (fingerprintPaused) runWake()
      fingerprintScanning = true
      fingerprintScanTimer.restart()
      idleBlankTimer.stop()
    } else if (!present) {
      clearFingerprintScan()
    }
  }

  // gdbus stays up while the lock can take a touch. running is not bound, so
  // the restart timer can bring it back after an exit without fighting a
  // binding.
  function syncFingerprintMonitor() {
    if (!fingerprintMonitoring) {
      fingerprintMonitorProc.quickExits = 0
      fingerprintMonitorRestartTimer.stop()
      if (fingerprintMonitorProc.running) fingerprintMonitorProc.running = false
      clearFingerprintScan()
      return
    }
    if (!fingerprintMonitorProc.running && !fingerprintMonitorRestartTimer.running) {
      fingerprintMonitorProc.startedAtMs = Date.now()
      fingerprintMonitorProc.running = true
    }
  }

  // pam_fprintd tells the lock a finger didn't take with an error message in
  // the lock's own conversation: the no-match before it retries or ends the
  // attempt, and the reader's asks to scan again. Either ends the scan, which
  // a reader that keeps reporting the finger on it would otherwise leave
  // pulsing, and shows for a moment: pam_fprintd retries at once, and a
  // finger left on the reader is matched again within milliseconds, so a
  // rejection the next scan ended was never seen. Each one counts, so a
  // rejection while the last one's red is still up shows too. The message's
  // text is translated, so it isn't read.
  // The rejection is set before the scan ends, so the display hold and the
  // pulse's reset never see a moment with neither.
  function noteFingerprintRejected() {
    logEvent("fingerprint-rejected")
    if (lockRequested && !fingerprintPaused) {
      fingerprintRejected = true
      fingerprintRejectCount += 1
      fingerprintRejectTimer.restart()
    }
    clearFingerprintScan()
  }

  function clearFingerprintScan() {
    fingerprintScanTimer.stop()
    fingerprintScanning = false
  }

  function clearFingerprintReject() {
    fingerprintRejectTimer.stop()
    fingerprintRejected = false
  }

  // abort() gives no completion signal; settle the attempt here.
  function timeoutFingerprintReach() {
    logEvent("fingerprint-reach-timeout")
    if (fingerprintPam.active) fingerprintPam.abort()
    settleFingerprintAttempt()
  }

  // onError and onCompleted can both fire; settle each attempt once.
  function settleFingerprintAttempt(deviceError) {
    if (!fingerprintAuthenticating) return
    fingerprintAuthenticating = false
    fingerprintReachTimer.stop()
    clearFingerprintScan()
    if (!lockRequested || !fingerprintConfigured) return

    // An error can arrive before the sleep watcher notices the wall-clock gap.
    var now = Date.now()
    fingerprintAttemptFastError = !!deviceError && fingerprintAttemptReachedDevice && now - fingerprintAttemptPromptedAtMs < FingerprintModel.FAST_ERROR_MS
    var usableAttempt = fingerprintAttemptReachedDevice && !fingerprintAttemptFastError
    if (!usableAttempt && fingerprintSleepWatch.running
        && FingerprintModel.spannedSleep(now - fingerprintSleepWatch.lastTickMs, fingerprintSleepWatch.interval)) {
      noteFingerprintResumed()
    }

    // Reached attempts are the steady state (one per swipe window), so only
    // the misses and the recovery from them leave a trace.
    var previousStreak = fingerprintUnreachedStreak
    var inGrace = FingerprintModel.inResumeGrace(now, fingerprintResumedAtMs)
    fingerprintUnreachedStreak = FingerprintModel.nextStreak(previousStreak, usableAttempt, inGrace)
    if (!usableAttempt) {
      var crossed = !FingerprintModel.isUnavailable(previousStreak) && FingerprintModel.isUnavailable(fingerprintUnreachedStreak)
      logEvent((crossed ? "fingerprint-unavailable" : "fingerprint-unreached") + ": streak=" + fingerprintUnreachedStreak)
    } else if (previousStreak > 0) {
      logEvent("fingerprint-recovered: streak=" + previousStreak)
    }
    fingerprintLastSettleMs = now
    armFingerprintRetry(FingerprintModel.retryDelayMs(fingerprintUnreachedStreak))
  }

  function handleFingerprintFinished(result) {
    if (result === PamResult.Success && lockRequested) {
      // A match after a run of misses is the recovery too; the unlock resets
      // the streak without settling, so log it here or it leaves no trace.
      if (fingerprintUnreachedStreak > 0) logEvent("fingerprint-recovered: streak=" + fingerprintUnreachedStreak)
      finishUnlock()
    } else {
      settleFingerprintAttempt(result === PamResult.Error)
    }
  }

  // Track multi-user mode and the login screen's background color synchronously
  // so the lock surface matches the greeter during handoff instead of flashing
  // LockView. Watch /etc/omarchy as well because FileView cannot observe a file
  // that did not exist at startup.
  FileView {
    id: peopleDirWatcher
    path: "/etc/omarchy"
    watchChanges: true
    printErrors: false
    onFileChanged: peopleFile.reload()
  }

  FileView {
    id: peopleFile
    path: "/etc/omarchy/people"
    watchChanges: true
    printErrors: false
    blockLoading: true
    blockAllReads: true
    onLoaded: root.peoplePresent = true
    onLoadFailed: root.peoplePresent = false
    onFileChanged: reload()
  }

  FileView {
    id: loginColorsFile
    path: "/var/lib/omarchy/login/colors"
    watchChanges: true
    printErrors: false
    blockLoading: true
    blockAllReads: true
    function parseBackground() {
      const match = /^background=(#[0-9a-fA-F]{6})$/m.exec(text())
      root.loginScreenBackground = match ? match[1] : ""
    }
    onLoaded: parseBackground()
    onLoadFailed: root.loginScreenBackground = ""
    onFileChanged: reload()
  }

  Timer {
    id: loginScreenRevealGuard
    interval: 1500
    onTriggered: root.loginScreenRevealArmed = true
  }

  // With several people on the computer the login screen covers a locked
  // desktop, for anyone's password. It ends well only once ours was given there,
  // which root says; closing its stdin tells it we unlocked here instead. While
  // it runs, the display and the fingerprint reader are its to look after.
  Process {
    id: loginScreen
    command: ["bash", "-c", "[[ -e /etc/omarchy/people ]] && exec sudo -n /usr/bin/omarchy-login-screen"]
    onExited: function(exitCode, exitStatus) {
      if (exitCode === 0 && exitStatus === 0) {
        root.finishUnlock()
      } else if (root.lockRequested) {
        root.loginScreenHandingOff = false
        root.loginScreenRevealArmed = false
        loginScreenRevealGuard.stop()
        root.startFingerprint()
        root.armBlankTimer()
      }
    }
  }

  WlSessionLock {
    id: sessionLock

    locked: false

    onSecureStateChanged: {
      root.logEvent("secure=" + secure)
      if (secure) {
        root.pendingSessionLock = false
        sessionLockStabilizeTimer.stop()
        if (root.loginScreenHandingOff) loginScreenRevealGuard.restart()
        loginScreen.stdinEnabled = true
        loginScreen.running = true
      }
    }

    onLockStateChanged: {
      root.logEvent("session-locked=" + locked)

      if (locked) {
        root.pendingSessionLock = false
        sessionLockStabilizeTimer.stop()
      }

      if (!locked) {
        root.loginScreenHandingOff = false
        root.loginScreenRevealArmed = false
        loginScreenRevealGuard.stop()
      }

      if (!locked && root.lockRequested) {
        root.lockRequested = false
        loginScreen.stdinEnabled = false
        root.pendingSessionLock = false
        sessionLockStabilizeTimer.stop()
        root.resetAuthenticationState()
        root.runWake()
      }
    }

    WlSessionLockSurface {
      id: lockSurface
      color: root.loginScreenHandingOff && root.loginScreenBackground
        ? root.loginScreenBackground
        : Commons.Color.background

      LockView {
        id: lockView
        anchors.fill: parent
        visible: !root.loginScreenHandingOff
        readonly property var wallpaperRequest: root.lockWallpaperRequest(lockSurface.screen, width, height)
        backgroundPath: root.backgroundPath
        videoPosterPath: root.videoPosterPath
        backgroundVersion: wallpaperRequest.version
        backgroundVersionPrefix: wallpaperRequest.versionPrefix
        wallpaperDecodeSize: Qt.size(wallpaperRequest.width, wallpaperRequest.height)
        fingerprintConfigured: root.fingerprintConfigured || root.fingerprintUnavailable
        fingerprintUnavailable: root.fingerprintUnavailable
        fingerprintReady: root.fingerprintReady
        fingerprintScanning: root.fingerprintScanning
        fingerprintRejected: root.fingerprintRejected
        fingerprintRejectCount: root.fingerprintRejectCount
        authenticatingPassword: root.authenticatingPassword
        failureMessage: root.failureMessage
        failedAttempts: root.failedAttempts
        inputEnabled: root.lockRequested && !root.loginScreenHandingOff
        loadBackground: root.locked && !root.loginScreenHandingOff
        now: root.now
        config: root.lockConfig
        shades: root.backgroundService?.shades ?? null
        timeFormat: root.timeFormat
        passwordText: root.enteredPassword
        onPasswordTextEdited: function(password) { root.enteredPassword = password }
        onSubmitPassword: function(password) { root.submitPassword(password) }
        onClearFailureRequested: root.failureMessage = ""
        onWakeRequested: root.wakeForInput()
      }

      // If someone manually switches back to this console while the login
      // screen is running elsewhere, input after the initial handoff reveals
      // the in-session lock screen so they can unlock here.
      Item {
        id: handoffGuard
        anchors.fill: parent
        visible: root.loginScreenHandingOff
        focus: visible
        onVisibleChanged: {
          handoffPointer.lastPos = Qt.point(NaN, NaN)
          if (visible) Qt.callLater(function() { if (handoffGuard.visible) handoffGuard.forceActiveFocus() })
        }
        onActiveFocusChanged: {
          if (!activeFocus && visible) Qt.callLater(function() { if (handoffGuard.visible) handoffGuard.forceActiveFocus() })
        }

        Keys.onPressed: function(event) {
          if (!root.loginScreenRevealArmed) return
          event.accepted = true
          const hasModifier = !!(event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier))
          const typed = !hasModifier && event.text ? event.text.replace(/[\x00-\x1f\x7f-\x9f]/g, "") : ""
          root.revealInSessionLock()
          if (typed !== "") root.enteredPassword += typed
        }

        MouseArea {
          id: handoffPointer
          anchors.fill: parent
          hoverEnabled: true
          property point lastPos: Qt.point(NaN, NaN)
          onPositionChanged: function(mouse) {
            if (root.loginScreenRevealArmed && !isNaN(lastPos.x) && (mouse.x !== lastPos.x || mouse.y !== lastPos.y)) {
              root.revealInSessionLock()
            }
            lastPos = Qt.point(mouse.x, mouse.y)
          }
          onClicked: if (root.loginScreenRevealArmed) root.revealInSessionLock()
        }
      }
    }
  }

  PanelWindow {
    id: previewWindow
    visible: root.previewVisible
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    WlrLayershell.namespace: "omarchy-lock-preview"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    exclusionMode: ExclusionMode.Ignore

    LockView {
      anchors.fill: parent
      readonly property var wallpaperRequest: root.lockWallpaperRequest(previewWindow.screen, width, height)
      backgroundPath: root.backgroundPath
      videoPosterPath: root.videoPosterPath
      backgroundVersion: wallpaperRequest.version
      backgroundVersionPrefix: wallpaperRequest.versionPrefix
      wallpaperDecodeSize: Qt.size(wallpaperRequest.width, wallpaperRequest.height)
      fingerprintConfigured: root.fingerprintConfigured || root.fingerprintUnavailable
      fingerprintUnavailable: root.fingerprintUnavailable
      // Preview does not start a PAM conversation.
      fingerprintReady: root.fingerprintConfigured
      fingerprintScanning: false
      fingerprintRejected: false
      authenticatingPassword: false
      failureMessage: ""
      failedAttempts: 0
      inputEnabled: false
      loadBackground: root.previewVisible
      now: root.now
      config: root.lockConfig
      shades: root.backgroundService?.shades ?? null
      timeFormat: root.timeFormat
      passwordText: ""
    }

    MouseArea {
      anchors.fill: parent
      acceptedButtons: Qt.LeftButton | Qt.RightButton
      onClicked: root.previewVisible = false
    }
  }

  // One clock for every output, and only while a lock screen shows it.
  LazyLoader {
    id: clockLoader
    active: (root.locked || root.previewVisible) && ["clock", "corner", "theme"].includes(root.lockConfig.layout)
    component: WallClock {}
  }

  PamContext {
    id: passwordPam
    config: "omarchy-lock-password"
    user: root.userName

    onResponseRequiredChanged: root.respondToPasswordPrompt()
    onPamMessage: root.respondToPasswordPrompt()

    onCompleted: function(result) {
      if (!root.authenticatingPassword) return
      if (!root.lockRequested) {
        root.authenticatingPassword = false
        root.pendingPassword = ""
        return
      }
      if (result === PamResult.Success) {
        root.authenticatingPassword = false
        root.pendingPassword = ""
        root.finishUnlock()
      } else {
        root.handlePasswordFailure()
      }
    }

    onError: function(error) {
      root.handlePasswordFailure()
    }
  }

  PamContext {
    id: fingerprintPam
    config: "omarchy-lock-fingerprint"
    user: root.userName

    onPamMessage: {
      if (messageIsError) root.noteFingerprintRejected()
      else root.noteFingerprintReachedDevice()
    }

    onCompleted: function(result) {
      root.handleFingerprintFinished(result)
    }

    onError: function(error) {
      root.settleFingerprintAttempt(true)
    }
  }

  // The desktop background service already decodes and caches still wallpapers
  // per output at physical screen size. Sharing that cache entry per output
  // avoids decoding the wallpaper twice at startup and on theme changes, and
  // avoids holding a second copy in RAM. Video posters, in-place overwrites,
  // outputs without a desktop panel, and sessions without the background
  // service keep the hidden preload so suspend-after-lock still draws frame 1.
  readonly property var backgroundService: {
    var _ = root.shell ? root.shell.services : null
    return root.shell ? root.shell.serviceFor("omarchy.background") : null
  }
  readonly property string lockWallpaperPath: videoBackground ? videoPosterPath : backgroundPath
  readonly property string lockWallpaperUrl: lockWallpaperPath && !Util.isVideoPath(lockWallpaperPath)
    ? Util.fileUrl(lockWallpaperPath) + "?lockv=" + backgroundVersion
    : ""

  Connections {
    target: root.backgroundService
    function onDisplayedBackgroundChanged() {
      root.refreshBackground()
    }
  }

  function desktopStillEntry(screen) {
    if (!screen || videoBackground || !backgroundPath) return null
    if (!backgroundService || typeof backgroundService.stillCacheEntry !== "function") return null
    return backgroundService.stillCacheEntry(screen, backgroundPath, backgroundSignature)
  }

  function desktopStillPending(screen) {
    if (!screen || lockRequested || videoBackground || !backgroundPath) return false
    if (!backgroundService || typeof backgroundService.stillPending !== "function") return false
    if (readlinkProc.running) return true
    return backgroundService.stillPending(screen, backgroundPath, backgroundSignature)
  }

  function lockWallpaperRequest(screen, fallbackWidth, fallbackHeight) {
    var entry = desktopStillEntry(screen)
    if (entry) {
      return {
        version: entry.version,
        versionPrefix: "v",
        width: entry.width,
        height: entry.height,
        shared: true
      }
    }
    return {
      version: backgroundVersion,
      versionPrefix: "lockv",
      width: fallbackWidth,
      height: fallbackHeight,
      shared: false
    }
  }

  Variants {
    model: Quickshell.screens

    Image {
      required property var modelData
      // Skip the hidden preload on outputs where the desktop background panel
      // already owns this still (or is probing its native dimensions at startup).
      readonly property bool desktopOwnsOutput: root.desktopStillEntry(modelData) !== null || root.desktopStillPending(modelData)
      visible: false
      source: desktopOwnsOutput ? "" : root.lockWallpaperUrl
      sourceSize.width: modelData.width
      sourceSize.height: modelData.height
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
      cache: true
    }
  }

  Timer {
    id: fingerprintRetryTimer
    interval: FingerprintModel.MATCH_RETRY_MS
    repeat: false
    onTriggered: root.startFingerprint()
  }

  // Detect resume both during an active attempt and during backoff.
  Timer {
    id: fingerprintSleepWatch
    interval: 1000
    repeat: true
    running: root.lockRequested && root.fingerprintConfigured && (!root.fingerprintPaused || root.fingerprintAuthenticating)
    property double lastTickMs: 0
    onRunningChanged: lastTickMs = Date.now()
    onTriggered: {
      var now = Date.now()
      var slept = FingerprintModel.spannedSleep(now - lastTickMs, interval)
      lastTickMs = now
      if (slept) root.restartFingerprintAfterSleep()
    }
  }

  // Timers stand still through a suspend, so the first tick after a resume
  // sees the wall clock jump. Runs only for the seconds after a lock request
  // that a suspend can take to begin.
  Timer {
    id: fingerprintResumeTimer
    interval: 1000
    repeat: true
    property int ticksLeft: 0
    property double lastTickMs: 0
    onTriggered: {
      var now = Date.now()
      var slept = FingerprintModel.spannedSleep(now - lastTickMs, interval)
      lastTickMs = now
      if (slept && root.lockRequested && root.fingerprintPaused) {
        stop()
        root.fingerprintSleptWhilePaused = true
        // A panel blanked before the sleep stays dark through the resume, and
        // opening the lid is no input that would light it.
        root.runWake(idleBlankTimer.resumeMs)
      } else if (slept || --ticksLeft <= 0) {
        stop()
      }
    }
  }

  Timer {
    id: fingerprintReachTimer
    interval: FingerprintModel.REACH_TIMEOUT_MS
    repeat: false
    onTriggered: root.timeoutFingerprintReach()
  }

  Process {
    id: readlinkProc
    command: ["bash", "-c", "path=$(readlink -f -- \"$1\") && printf '%s\\n%s\\n' \"$path\" \"$(stat -Lc '%y:%s:%i' -- \"$path\" 2>/dev/null)\"", "_", root.currentBackgroundLink]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var lines = String(text || "").split("\n")
        var next = String(lines[0] || "").trim()
        var signature = String(lines[1] || "").trim()
        if (next !== root.backgroundPath) {
          root.videoPosterPath = ""
          root.backgroundPath = next
          root.backgroundSignature = signature
          root.backgroundVersion += 1
        } else if (signature !== root.backgroundSignature) {
          root.backgroundSignature = signature
          root.backgroundVersion += 1
        }
        root.refreshPoster()
      }
    }
  }

  Process {
    id: posterProc
    property string sourcePath: ""
    command: ["bash", Quickshell.env("OMARCHY_PATH") + "/shell/plugins/lock/poster.sh", sourcePath]
    stdout: StdioCollector { id: posterOutput; waitForEnd: true }
    onExited: function(exitCode) {
      if (sourcePath !== root.backgroundPath) {
        root.refreshPoster()
      } else {
        root.videoPosterPath = exitCode === 0 ? String(posterOutput.text || "").trim() : ""
      }
    }
  }

  // Keep fprintd errors distinguishable from an explicit empty enrollment.
  Process {
    id: fingerprintCheckProc
    command: ["bash", "-c", "if [[ -f /etc/pam.d/omarchy-lock-fingerprint ]] && command -v fprintd-list >/dev/null 2>&1; then LC_ALL=C fprintd-list \"$USER\" 2>&1; else echo no; fi"]
    stdout: StdioCollector { id: fingerprintCheckStdout; waitForEnd: true }
    onExited: root.applyFingerprintProbe(fingerprintCheckStdout.text)
  }

  // Retries a probe that could not reach fprintd, paced like the attempt
  // retries so a daemon that stays unreachable is asked about ever less often.
  Timer {
    id: fingerprintRecheckTimer
    interval: FingerprintModel.ERROR_RETRY_BASE_MS
    repeat: false
    onTriggered: root.refreshFingerprintStatus()
  }

  Process {
    id: strandedLockCheckProc
    property bool checkAgain: false
    property bool discard: false
    // $PPID is this shell: a crash re-execs in place, so its pid is the one to skip.
    command: ["bash", "-c", "omarchy-hyprland-session-lock-stranded \"$PPID\""]
    onExited: function(exitCode, exitStatus) {
      var retry = strandedLockCheckProc.checkAgain
      strandedLockCheckProc.checkAgain = false
      if (strandedLockCheckProc.discard) {
        strandedLockCheckProc.discard = false
        Qt.callLater(root.checkStrandedLock)
        return
      }
      if (root.strandedLockResolved) return
      // A failed or inconclusive probe must not release USB or unblock Polkit.
      if (exitStatus !== 0 || (exitCode !== 0 && exitCode !== 1)) {
        if (retry) Qt.callLater(root.checkStrandedLock)
        return
      }

      // Publish the result before resolving discovery so a stranded session
      // never looks unlocked to synchronous authentication observers.
      root.strandedLock = exitCode === 0 && !root.currentlyLocked()
      root.strandedLockResolved = true
      if (exitCode === 1 && !root.currentlyLocked()) root.requestUsbPolicy("unlock")
      root.recoverStrandedLock()
    }
  }

  // Hyprland can regain a readable workspace without adding a screen.
  // Its socket2 does not report an external session lock being released.
  Connections {
    target: Hyprland
    enabled: !root.strandedLockResolved && strandedLockRetryTimer.remaining === 0
    function onRawEvent(event) {
      switch (event.name) {
      case "configreloaded": case "createworkspacev2": case "workspacev2":
      case "focusedmonv2": case "activewindowv2":
        root.retryStrandedLock()
      }
    }
  }

  Process {
    command: ["setpriv", "--pdeathsig", "TERM", "python3", root.omarchyPath + "/shell/plugins/lock/watch-lock.py"]
    running: !root.strandedLockResolved && strandedLockRetryTimer.remaining === 0
    stdout: SplitParser {
      onRead: function(line) { root.retryStrandedLock() }
    }
    Component.onDestruction: running = false
  }

  Process {
    id: wakeProcess
    command: ["bash", "-c", "omarchy-system-wake"]
  }

  Process {
    id: blankProcess
    command: ["bash", "-c", "omarchy-brightness-keyboard off; omarchy-brightness-display off"]
  }

  Timer {
    id: idleBlankTimer
    readonly property int idleMs: 5000
    // A resume reaches this as soon as the kernel thaws, seconds before the
    // panel lights (on NVIDIA it waits out a VT switch and a modeset), so the
    // idle run-up blanked the lock just as it appeared.
    readonly property int resumeMs: 15000
    interval: idleMs
    repeat: false
    property double armedAt: 0
    onTriggered: {
      // A countdown frozen by suspend fires right after resume, which would
      // blank the freshly woken unlock screen under the user. Wall-clock time
      // exposes the gap: take a fresh run-up instead of blanking.
      if (Date.now() - armedAt > interval + 2000) {
        root.armBlankTimer(resumeMs)
        return
      }
      // Blank only once input is idle, so the next input, even a locked
      // binding that never reaches the lock view, is an idle-to-active
      // transition that wakes the reader. lockIdleMonitor blanks when the
      // quiet window ends.
      if (!lockIdleMonitor.isIdle) return
      // Only a password check in flight should hold the display up. The
      // fingerprint PAM stays armed for the whole lock, so gating on
      // `authenticating` here would keep the panel lit until unlock.
      if (root.lockRequested && !root.authenticatingPassword && !root.fingerprintHoldsDisplay) root.runBlank()
    }
  }

  // Hyprland lights the panel for any key, but a bound key like volume or
  // power never reaches the lock surface, so nothing re-arms the blank or
  // resumes the paused reader. Blank once input has been quiet for the run-up
  // and no countdown is pending, so the resume run-up is left alone; input
  // after a blank wakes the reader through the usual wake path.
  IdleMonitor {
    id: lockIdleMonitor
    enabled: root.lockRequested
    timeout: idleBlankTimer.idleMs / 1000
    respectInhibitors: false
    onIsIdleChanged: {
      if (!root.lockRequested) return
      if (isIdle) {
        if (!root.authenticatingPassword && !root.fingerprintHoldsDisplay && !idleBlankTimer.running) root.runBlank()
      } else if (root.fingerprintPaused) {
        root.runWake()
      }
    }
  }

  // The verdict or the finger leaving ends a scan; this bounds one that
  // neither ended, so the icon can't pulse until the attempt times out.
  Timer {
    id: fingerprintScanTimer
    objectName: "fingerprintScanTimer"
    interval: FingerprintModel.SCAN_TIMEOUT_MS
    repeat: false
    onTriggered: {
      root.logEvent("fingerprint-scan-timeout")
      root.clearFingerprintScan()
    }
  }

  // A rejected finger shows for a moment, then the icon waits again.
  Timer {
    id: fingerprintRejectTimer
    objectName: "fingerprintRejectTimer"
    interval: FingerprintModel.REJECT_SHOW_MS
    repeat: false
    onTriggered: root.clearFingerprintReject()
  }

  // Quickshell has no D-Bus client of its own, so gdbus (GLib's, which
  // Quickshell depends on) watches fprintd's device for the shell, and its
  // lines are read as they come: gdbus flushes each one. It keeps watching
  // through fprintd's idle exits and restarts, and restarts with backoff if
  // gdbus itself exits (e.g. a bus restart).
  Process {
    id: fingerprintMonitorProc
    objectName: "fingerprintMonitor"
    property double startedAtMs: 0
    property int quickExits: 0
    command: ["gdbus", "monitor", "--system", "--dest", "net.reactivated.Fprint"]
    stdout: SplitParser {
      onRead: function(line) { root.applyFingerprintMonitorLine(line) }
    }
    onRunningChanged: {
      if (running) startedAtMs = Date.now()
    }
    onExited: function(exitCode) {
      root.clearFingerprintScan()
      if (!root.fingerprintMonitoring) return
      root.logEvent("fingerprint-monitor-exited: code=" + exitCode)
      var elapsed = Date.now() - startedAtMs
      quickExits = elapsed >= 0 && elapsed < FingerprintModel.MONITOR_QUICK_EXIT_MS ? quickExits + 1 : 0
      fingerprintMonitorRestartTimer.interval = FingerprintModel.monitorRestartDelayMs(quickExits)
      fingerprintMonitorRestartTimer.restart()
    }
  }

  // A bus restart can make gdbus exit at once. Back off so that cannot
  // spin for the whole lock; the first misses wait a second.
  Timer {
    id: fingerprintMonitorRestartTimer
    objectName: "fingerprintMonitorRestartTimer"
    interval: FingerprintModel.MONITOR_RESTART_BASE_MS
    repeat: false
    onTriggered: {
      if (root.fingerprintMonitoring && !fingerprintMonitorProc.running) {
        fingerprintMonitorProc.running = true
      }
    }
  }

  Timer {
    id: sessionLockStabilizeTimer
    interval: 500
    repeat: false
    onTriggered: root.requestSessionLock()
  }

  Timer {
    id: strandedLockRetryTimer
    interval: 500
    repeat: true
    // Covers the compositor settling; screens coming back re-arm it.
    readonly property int budget: 20
    property int remaining: 20
    running: !root.strandedLockResolved && remaining > 0

    function rearm() {
      if (!root.strandedLockResolved) remaining = budget
    }

    onTriggered: {
      remaining -= 1
      root.checkStrandedLock()
    }
  }

  Connections {
    target: Quickshell
    function onScreensChanged() {
      var screens = root.realScreenCount()
      if (screens > root.knownScreenCount) {
        root.resumeFingerprint()
        if (root.lockRequested) root.armBlankTimer()
      }
      root.knownScreenCount = screens
      root.requestSessionLock()

      // A monitor still coming up has no workspace, so cannot answer yet.
      strandedLockRetryTimer.rearm()
      root.checkStrandedLock()
    }
  }

  onAuthenticatingPasswordChanged: {
    if (!lockRequested) return
    if (authenticatingPassword) idleBlankTimer.stop()
    else armBlankTimer()
  }

  onFingerprintMonitoringChanged: syncFingerprintMonitor()

  // The hold ends with a fresh run-up, unless the lock is gone, the displays
  // are already off, or a password check holds them in its own right. The
  // run-up is the idle one even inside a resume's longer grace: a finger on
  // the reader means the panel is lit and someone is at it.
  onFingerprintHoldsDisplayChanged: {
    if (!lockRequested) return
    if (fingerprintHoldsDisplay) idleBlankTimer.stop()
    else if (!fingerprintPaused && !authenticatingPassword) armBlankTimer()
  }

  FileView {
    path: "/etc/pam.d/omarchy-lock-password"
    watchChanges: true
    printErrors: false
    onLoaded: root.passwordPamConfigured = true
    onLoadFailed: root.passwordPamConfigured = false
    onFileChanged: reload()
  }

  // No lock before PAM is known good. An answer from before then may be stale --
  // the failsafe can be cleared from a TTY -- so re-ask rather than act on it.
  onPasswordPamConfiguredChanged: {
    if (!passwordPamConfigured) return

    strandedLockResolved = false
    strandedLock = false
    strandedLockRetryTimer.rearm()
    checkStrandedLock()
  }

  Component.onCompleted: {
    knownScreenCount = realScreenCount()
    refreshBackground()
    refreshFingerprintStatus()
    checkStrandedLock()
  }

  Process {
    id: usbSeatMonitor
    command: [root.omarchyPath + "/bin/omarchy-usb-lock-session", "watch"]
    stdout: SplitParser {
      onRead: function(line) { root.usbSeatChanged(line) }
    }
    onExited: function(exitCode) {
      if (exitCode === 0) {
        // Protection was disabled while a previous monitor was offline.
        if (root.usbInactive) {
          root.usbInactive = false
          root.startUsbPolicy()
        }
        return
      }
      root.usbSeatChanged("inactive")
      // A reconnect can immediately lose the bus again. Only a new lock,
      // unlock or explicit refresh may replenish the single retry.
      if (++root.usbSeatFailures === 1) usbSeatRestart.restart()
    }
    Component.onDestruction: running = false
  }

  Timer {
    id: usbSeatRestart
    interval: 2000
    onTriggered: usbSeatMonitor.running = true
  }

  Process {
    id: usbPolicyProc
    stdout: StdioCollector { id: usbPolicyOutput; waitForEnd: true }
    onExited: function(exitCode) {
      // Setup can enable protection while an older disabled request is still
      // returning "off". Its acknowledgement cannot satisfy the new request.
      if (root.usbInFlightGeneration !== root.usbGeneration) {
        Qt.callLater(root.startUsbPolicy)
        return
      }
      var reply = usbPolicyOutput.text.trim()
      var expected = root.usbInFlight === "lock" ? "locked" : "unlocked"
      if (exitCode === 0 && reply === "held" && root.usbInFlight === "unlock") {
        // Another login still owns a lock. Wait for a seat event, not a timer.
        root.usbHeld = true
        root.usbFailureReported = false
        if (root.usbLogoutPending) root.usbSeatChanged("logout")
        return
      }
      if (exitCode === 0 && (reply === expected || reply === "off")) {
        root.usbApplied = root.usbInFlight
        root.usbHeld = false
        root.usbFailureReported = false
      } else {
        root.logEvent("usb-policy-failed:" + root.usbInFlight)
        if (!root.usbFailureReported) {
          root.usbFailureReported = true
          usbFailureNotice.running = true
        }
      }
      // Serialize rapid lock/unlock requests. A late completion cannot cancel
      // a newer lock or authorize devices on a recovered, still-locked screen.
      // Do not retry pkexec authorization and execution failures.
      if (root.usbTarget !== root.usbInFlight) Qt.callLater(root.startUsbPolicy)
      else if (root.usbApplied !== root.usbTarget && !root.usbRetried && exitCode !== 126 && exitCode !== 127) {
        root.usbRetried = true
        usbPolicyRetry.restart()
      }
    }
  }

  Timer {
    id: usbPolicyRetry
    interval: 2000
    onTriggered: root.startUsbPolicy()
  }

  // Wait for discovery and the unlock transition before scanning. Restart
  // the owner subscription when Notifications is enabled or reloaded.
  Process {
    command: [root.omarchyPath + "/bin/omarchy-usb-lock-watch", "--notifications"]
    running: root.strandedLockResolved && !root.sessionLocked
      && (root.usbApplied === "unlock" || root.usbFailureReported)
      && !!root.shell?.firstPartyServiceFor("omarchy.notifications")
    Component.onDestruction: running = false
  }

  Process {
    id: usbFailureNotice
    command: [omarchyPath + "/bin/omarchy-notification-send", "-u", "critical",
      I18n.t("lock.usbPolicyFailedTitle"), I18n.t("lock.usbPolicyFailedBody")]
  }

  ShellIpc {
    target: "lock"

    function lock(): string {
      if (!root.passwordPamConfigured) return "missing-pam"
      // omarchy-system-sleep-lock asks for the lock before every suspend.
      if (!root.currentlyLocked() && !root.beginLock()) return "failed"
      // The panel can still blank between this request and the suspend.
      root.noteSleepRequested()
      return "ok"
    }

    function isLocked(): string {
      return root.currentlyLocked() ? "true" : "false"
    }

    function refreshUsbPolicy(): string {
      var locked = root.currentlyLocked() || root.strandedLock
      // Invalidate any old acknowledgement, but leave an inherited policy
      // alone until discovery can request the right transition.
      root.requestUsbPolicy(locked ? "lock" : root.strandedLockResolved ? "unlock" : "", true)
      if (!locked && !root.strandedLockResolved) {
        strandedLockRetryTimer.rearm()
        root.checkStrandedLock()
      }
      return "ok"
    }

    function wake(): string {
      if (!root.currentlyLocked()) return "unlocked"
      root.runWake()
      return "ok"
    }

    function status(): string {
      return JSON.stringify({
        locked: root.currentlyLocked() || root.strandedLock,
        lockResolved: root.strandedLockResolved,
        requested: root.lockRequested,
        pending: root.pendingSessionLock,
        sessionLocked: sessionLock.locked,
        secure: sessionLock.secure,
        usbPolicyReady: root.usbPolicyReady,
        usbPolicyApplied: root.usbTarget !== "" && root.usbApplied === root.usbTarget,
        realScreens: root.realScreenCount(),
        passwordPam: root.passwordPamConfigured,
        fingerprint: root.fingerprintConfigured,
        fingerprintUnavailable: root.fingerprintUnavailable,
        fingerprintReady: root.fingerprintReady,
        authenticating: root.authenticating,
        lastEvent: root.lastEvent,
        lastEventAt: root.lastEventAt
      })
    }

    function preview(): string {
      root.refreshBackground()
      root.refreshFingerprintStatus()
      root.previewVisible = true
      return "ok"
    }

    // The system clock jumped, as it does over a suspend.
    function resync(): string {
      ClockSync.resync()
      return "ok"
    }

    function hidePreview(): string {
      root.previewVisible = false
      return "ok"
    }
  }
}
