import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pam
import Quickshell.Wayland
import qs.Commons
import qs.Commons as Commons
import "FingerprintModel.js" as FingerprintModel
import "LockPolicy.js" as LockPolicy

Item {
  id: root

  property var shell: null
  property var pluginRegistry: null
  property var publishSessionLocked: null
  property string omarchyPath: ""

  readonly property string home: Quickshell.env("HOME")
  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR")
  readonly property string stateHome: home + "/.local/state"
  readonly property string userName: Quickshell.env("USER") || Quickshell.env("LOGNAME")
  readonly property string currentBackgroundLink: stateHome + "/omarchy/current/background"
  property string lockPolicyPath: "/etc/omarchy/lock-policy.json"
  property var lockPolicy: LockPolicy.defaultPolicy()
  readonly property bool hasReadinessPolicy: lockPolicy.readinessHelper !== ""
  readonly property bool hasBiometricPolicy: lockPolicy.biometricPolicyHelper !== ""

  property bool lockRequested: false
  property bool pendingSessionLock: false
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
  property bool readinessConfigured: true
  property bool fingerprintConfigured: false
  property bool fingerprintPolicyAllowed: true
  property string fingerprintPolicyReason: "allowed"
  property int fingerprintPolicyRemainingSeconds: 0
  property var activeLockView: null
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

  // Only root-owned first-party plugins may supply an alternate lock-view.
  // Third-party and cloned plugins are rejected inside PluginRegistry.
  readonly property string customLockViewUrl: {
    var revision = pluginRegistry ? pluginRegistry.registryRevision : 0
    if (!pluginRegistry || typeof pluginRegistry.firstPartyViewUrl !== "function") return ""
    return pluginRegistry.firstPartyViewUrl("lock-view", lockPolicy.lockViewPlugin)
  }

  function applyLockPolicy(raw) {
    var next = LockPolicy.parsePolicy(raw)
    lockPolicy = next
    if (next.readinessHelper !== "") {
      readinessConfigured = false
      refreshReadinessStatus()
    } else {
      readinessConfigured = true
    }
    if (next.biometricPolicyHelper !== "") {
      fingerprintPolicyAllowed = false
      fingerprintPolicyReason = "checking"
      fingerprintPolicyRemainingSeconds = 0
      if (lockRequested && fingerprintConfigured) refreshFingerprintPolicy()
    } else {
      fingerprintPolicyExpiryTimer.stop()
      fingerprintPolicyAllowed = true
      fingerprintPolicyReason = "allowed"
      fingerprintPolicyRemainingSeconds = 0
    }
  }

  function refreshReadinessStatus() {
    if (!hasReadinessPolicy || readinessCheckProc.running) return
    var argv = LockPolicy.helperArgv(lockPolicy.readinessHelper, false, "")
    if (argv.length === 0) return
    readinessCheckProc.command = argv
    readinessCheckProc.running = true
  }

  function refreshFingerprintPolicy() {
    if (!hasBiometricPolicy || fingerprintPolicyStatus.running) return
    var argv = LockPolicy.helperArgv(lockPolicy.biometricPolicyHelper, false, "status")
    if (argv.length === 0) return
    fingerprintPolicyStatus.command = argv
    fingerprintPolicyStatus.running = true
  }

  // Advisory session lock state for user-session consumers (e.g. status UI).
  // Not a security trust boundary — ext-session-lock and PAM are authoritative.
  function writeSessionLockState(state) {
    if (!runtimeDir) return
    var token = state === "locked" ? "locked" : "unlocked"
    Quickshell.execDetached([
      "bash", "-c",
      "umask 077 && tmp=$(mktemp \"$1/.omarchy-session-lock-state.XXXXXX\") && printf '%s\\n' \"$2\" >\"$tmp\" && mv -f \"$tmp\" \"$1/omarchy-session-lock-state\"",
      "--", runtimeDir, token
    ])
  }

  function realScreenCount() {
    var screens = Quickshell.screens || []
    var count = 0

    for (var i = 0; i < screens.length; i++) {
      var screen = screens[i]
      if (screen && screen.name && screen.width > 0 && screen.height > 0) count += 1
    }

    return count
  }

  function hasRealScreen() {
    return realScreenCount() > 0
  }

  function queueSessionLock() {
    pendingSessionLock = true
    if (!sessionLockStabilizeTimer.running) logEvent("lock-pending: screen-stabilizing")
    sessionLockStabilizeTimer.restart()
    if (!pendingSessionLockTimer.running) pendingSessionLockTimer.start()
  }

  function requestSessionLock() {
    if (!lockRequested || sessionLock.locked || sessionLock.secure) return
    if (sessionLockStabilizeTimer.running) return

    if (!hasRealScreen()) {
      if (!pendingSessionLock || lastEvent !== "lock-pending: no-real-screen") logEvent("lock-pending: no-real-screen")
      pendingSessionLock = true
      if (!pendingSessionLockTimer.running) pendingSessionLockTimer.start()
      return
    }

    pendingSessionLock = false
    pendingSessionLockTimer.stop()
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

  function recoverStrandedLock() {
    if (!strandedLock || currentlyLocked() || !passwordPamConfigured) return

    strandedLock = false
    logEvent("lock-stranded: recovering")
    beginLock()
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
      if (hasBiometricPolicy) refreshFingerprintPolicy()
      // A pending retry already owns the next attempt.
      else if (!fingerprintRetryTimer.running) startFingerprint()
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
    fingerprintPolicyExpiryTimer.stop()
    unlockTransitionTimer.stop()
    policyPrimaryRecord.credential = ""
    if (passwordPam.active) passwordPam.abort()
    if (fingerprintPam.active) fingerprintPam.abort()
  }

  function beginLock() {
    if (!passwordPamConfigured) {
      logEvent("lock-denied: missing-pam")
      return false
    }
    if (hasReadinessPolicy && !readinessConfigured) {
      logEvent("lock-denied: readiness-not-met")
      return false
    }

    resetAuthenticationState()
    if (hasBiometricPolicy) {
      fingerprintPolicyAllowed = false
      fingerprintPolicyReason = "checking"
      fingerprintPolicyRemainingSeconds = 0
      fingerprintPolicyExpiryTimer.stop()
    }
    lockRequested = true
    armBlankTimer()
    logEvent("lock-requested")
    queueSessionLock()

    Qt.callLater(function() {
      root.refreshBackground()
      root.refreshFingerprintStatus()
      if (root.hasBiometricPolicy) root.refreshFingerprintPolicy()
    })

    return true
  }

  function finishUnlock() {
    unlockTransitionTimer.stop()
    if (!root.currentlyLocked()) return

    lockRequested = false
    pendingSessionLock = false
    sessionLockStabilizeTimer.stop()
    pendingSessionLockTimer.stop()
    resetAuthenticationState()
    idleBlankTimer.stop()
    sessionLock.locked = false
    syncSessionLocked()
    writeSessionLockState("unlocked")
    logEvent("unlocked")
    runWake()
  }

  // Let a first-party lock view play a short unlock transition before
  // releasing ext-session-lock. Authentication has already succeeded; the
  // 500ms failsafe ensures a stalled or failing view can never strand the lock.
  function beginUnlockTransition() {
    if (!root.currentlyLocked()) return
    if (root.activeLockView
        && typeof root.activeLockView.beginUnlockTransition === "function") {
      unlockTransitionTimer.restart()
      try {
        root.activeLockView.beginUnlockTransition()
        return
      } catch (e) {
        console.warn("omarchy lock: custom unlock transition threw:", e)
      }
    }
    finishUnlock()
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
    if (lockRequested && fingerprintConfigured && fingerprintPolicyAllowed && !fingerprintAuthenticating) fingerprintRetryTimer.restart()
  }

  // A resume brings no input to wake the lock, so after a lock request the
  // panel and the reader come back once a sleep is seen; the blank countdown
  // then takes both away again if nothing else happens. The idle service
  // repeats the same request without sleeping, so the sleep has to be seen.
  function noteSleepRequested() {
    if (!lockRequested || !fingerprintPaused) return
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
    pauseFingerprint()
    if (!blankProcess.running) blankProcess.running = true
  }

  function submitPassword(value) {
    var password = String(value || "")
    if (!lockRequested || authenticatingPassword || password.length === 0) return

    runWake()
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
    if (!lockRequested || !sessionLock.secure || !fingerprintConfigured
        || !fingerprintPolicyAllowed || fingerprintPaused) return
    if (fingerprintPam.active || fingerprintAuthenticating) return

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
    if (result === PamResult.Success && lockRequested && fingerprintPolicyAllowed) {
      // A match after a run of misses is the recovery too; the unlock resets
      // the streak without settling, so log it here or it leaves no trace.
      if (fingerprintUnreachedStreak > 0) logEvent("fingerprint-recovered: streak=" + fingerprintUnreachedStreak)
      beginUnlockTransition()
    } else {
      settleFingerprintAttempt(result === PamResult.Error)
      if (lockRequested && fingerprintConfigured && fingerprintPolicyAllowed && hasBiometricPolicy) {
        if (!fingerprintFailureRecord.running) {
          var argv = LockPolicy.helperArgv(lockPolicy.biometricPolicyHelper, lockPolicy.biometricPolicyUseSudo, "biometric-failure")
          if (argv.length > 0) {
            fingerprintFailureRecord.command = argv
            fingerprintFailureRecord.running = true
          }
        }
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
        pendingSessionLockTimer.stop()
        root.startFingerprint()
      }
    }

    onLockStateChanged: {
      root.logEvent("session-locked=" + locked)

      if (locked) {
        root.pendingSessionLock = false
        sessionLockStabilizeTimer.stop()
        pendingSessionLockTimer.stop()
        root.writeSessionLockState("locked")
      }

      if (!locked && root.lockRequested) {
        root.lockRequested = false
        root.pendingSessionLock = false
        sessionLockStabilizeTimer.stop()
        pendingSessionLockTimer.stop()
        root.resetAuthenticationState()
        root.writeSessionLockState("unlocked")
        root.runWake()
      }
    }

    WlSessionLockSurface {
      id: lockSurface
      // Right-to-left languages read this window mirrored.
      Binding { target: lockSurface.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
      Binding { target: lockSurface.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

      color: Commons.Color.background

      readonly property var wallpaperRequest: root.lockWallpaperRequest(lockSurface.screen, width, height)

      Component.onDestruction: {
        if (root.activeLockView === customLockViewLoader.item
            || root.activeLockView === builtinLockViewLoader.item) {
          root.activeLockView = null
        }
      }

      Component {
        id: builtinLockViewComponent

        LockView {
          anchors.fill: parent
          backgroundPath: root.backgroundPath
          videoPosterPath: root.videoPosterPath
          backgroundVersion: lockSurface.wallpaperRequest.version
          backgroundVersionPrefix: lockSurface.wallpaperRequest.versionPrefix
          wallpaperDecodeSize: Qt.size(lockSurface.wallpaperRequest.width, lockSurface.wallpaperRequest.height)
          fingerprintConfigured: root.fingerprintConfigured || root.fingerprintUnavailable
          fingerprintUnavailable: root.fingerprintUnavailable
          fingerprintScanning: root.fingerprintScanning
          fingerprintRejected: root.fingerprintRejected
          fingerprintRejectCount: root.fingerprintRejectCount
          authenticatingPassword: root.authenticatingPassword
          failureMessage: root.failureMessage
          failedAttempts: root.failedAttempts
          inputEnabled: root.lockRequested
          loadBackground: root.locked
          passwordText: root.enteredPassword
          onPasswordTextEdited: function(password) { root.enteredPassword = password }
          onSubmitPassword: function(password) { root.submitPassword(password) }
          onClearFailureRequested: root.failureMessage = ""
          onWakeRequested: root.runWake()
        }
      }

      Loader {
        id: customLockViewLoader
        anchors.fill: parent
        asynchronous: false
        active: root.customLockViewUrl !== ""
        source: active ? root.customLockViewUrl : ""
        onStatusChanged: {
          if (status === Loader.Error) {
            console.warn("omarchy lock: first-party lock-view failed to load, falling back to built-in LockView:", source)
          }
        }

        readonly property bool ready: active && status === Loader.Ready && !!item
        onItemChanged: root.activeLockView = ready ? item : builtinLockViewLoader.item

        Binding { target: customLockViewLoader.item; property: "shell"; value: root.shell; when: customLockViewLoader.ready && ("shell" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "backgroundPath"; value: root.backgroundPath; when: customLockViewLoader.ready && ("backgroundPath" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "videoPosterPath"; value: root.videoPosterPath; when: customLockViewLoader.ready && ("videoPosterPath" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "backgroundVersion"; value: lockSurface.wallpaperRequest.version; when: customLockViewLoader.ready && ("backgroundVersion" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "backgroundVersionPrefix"; value: lockSurface.wallpaperRequest.versionPrefix; when: customLockViewLoader.ready && ("backgroundVersionPrefix" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "wallpaperDecodeSize"; value: Qt.size(lockSurface.wallpaperRequest.width, lockSurface.wallpaperRequest.height); when: customLockViewLoader.ready && ("wallpaperDecodeSize" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintConfigured"; value: root.fingerprintConfigured || root.fingerprintUnavailable; when: customLockViewLoader.ready && ("fingerprintConfigured" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintUnavailable"; value: root.fingerprintUnavailable; when: customLockViewLoader.ready && ("fingerprintUnavailable" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintScanning"; value: root.fingerprintScanning; when: customLockViewLoader.ready && ("fingerprintScanning" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintRejected"; value: root.fingerprintRejected; when: customLockViewLoader.ready && ("fingerprintRejected" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintRejectCount"; value: root.fingerprintRejectCount; when: customLockViewLoader.ready && ("fingerprintRejectCount" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintAllowed"; value: root.fingerprintPolicyAllowed; when: customLockViewLoader.ready && ("fingerprintAllowed" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "fingerprintPolicyReason"; value: root.fingerprintPolicyReason; when: customLockViewLoader.ready && ("fingerprintPolicyReason" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "authenticatingPassword"; value: root.authenticatingPassword; when: customLockViewLoader.ready && ("authenticatingPassword" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "failureMessage"; value: root.failureMessage; when: customLockViewLoader.ready && ("failureMessage" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "failedAttempts"; value: root.failedAttempts; when: customLockViewLoader.ready && ("failedAttempts" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "inputEnabled"; value: root.lockRequested; when: customLockViewLoader.ready && ("inputEnabled" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "loadBackground"; value: root.locked; when: customLockViewLoader.ready && ("loadBackground" in customLockViewLoader.item) }
        Binding { target: customLockViewLoader.item; property: "passwordText"; value: root.enteredPassword; when: customLockViewLoader.ready && ("passwordText" in customLockViewLoader.item) }

        Connections {
          target: customLockViewLoader.ready ? customLockViewLoader.item : null
          ignoreUnknownSignals: true
          function onPasswordTextEdited(password) { root.enteredPassword = password }
          function onSubmitPassword(password) { root.submitPassword(password) }
          function onClearFailureRequested() { root.failureMessage = "" }
          function onWakeRequested() { root.runWake() }
          function onUnlockTransitionFinished() { root.finishUnlock() }
        }
      }

      Loader {
        id: builtinLockViewLoader
        anchors.fill: parent
        asynchronous: false
        active: !customLockViewLoader.ready
        sourceComponent: builtinLockViewComponent
        onItemChanged: if (!customLockViewLoader.ready) root.activeLockView = item
      }

    }
  }

  PanelWindow {
    id: previewWindow
    // Right-to-left languages read this window mirrored.
    Binding { target: previewWindow.contentItem; property: "LayoutMirroring.enabled"; value: Commons.I18n.rightToLeft }
    Binding { target: previewWindow.contentItem; property: "LayoutMirroring.childrenInherit"; value: true }

    visible: root.previewVisible
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    WlrLayershell.namespace: "omarchy-lock-preview"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    exclusionMode: ExclusionMode.Ignore

    readonly property var wallpaperRequest: root.lockWallpaperRequest(previewWindow.screen, width, height)

    Component {
      id: builtinPreviewLockViewComponent

      LockView {
        anchors.fill: parent
        backgroundPath: root.backgroundPath
        videoPosterPath: root.videoPosterPath
        backgroundVersion: previewWindow.wallpaperRequest.version
        backgroundVersionPrefix: previewWindow.wallpaperRequest.versionPrefix
        wallpaperDecodeSize: Qt.size(previewWindow.wallpaperRequest.width, previewWindow.wallpaperRequest.height)
        fingerprintConfigured: root.fingerprintConfigured || root.fingerprintUnavailable
        fingerprintUnavailable: root.fingerprintUnavailable
        fingerprintScanning: false
        fingerprintRejected: false
        authenticatingPassword: false
        failureMessage: ""
        failedAttempts: 0
        inputEnabled: false
        loadBackground: root.previewVisible
        passwordText: ""
      }
    }

    Loader {
      id: customPreviewLockViewLoader
      anchors.fill: parent
      asynchronous: false
      active: root.customLockViewUrl !== ""
      source: active ? root.customLockViewUrl : ""
      readonly property bool ready: active && status === Loader.Ready && !!item
      onStatusChanged: {
        if (status === Loader.Error) {
          console.warn("omarchy lock: first-party preview lock-view failed to load, falling back to built-in LockView:", source)
        }
      }

      Binding { target: customPreviewLockViewLoader.item; property: "shell"; value: root.shell; when: customPreviewLockViewLoader.ready && ("shell" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "backgroundPath"; value: root.backgroundPath; when: customPreviewLockViewLoader.ready && ("backgroundPath" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "videoPosterPath"; value: root.videoPosterPath; when: customPreviewLockViewLoader.ready && ("videoPosterPath" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "backgroundVersion"; value: previewWindow.wallpaperRequest.version; when: customPreviewLockViewLoader.ready && ("backgroundVersion" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "backgroundVersionPrefix"; value: previewWindow.wallpaperRequest.versionPrefix; when: customPreviewLockViewLoader.ready && ("backgroundVersionPrefix" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "wallpaperDecodeSize"; value: Qt.size(previewWindow.wallpaperRequest.width, previewWindow.wallpaperRequest.height); when: customPreviewLockViewLoader.ready && ("wallpaperDecodeSize" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "fingerprintConfigured"; value: true; when: customPreviewLockViewLoader.ready && ("fingerprintConfigured" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "fingerprintUnavailable"; value: false; when: customPreviewLockViewLoader.ready && ("fingerprintUnavailable" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "fingerprintScanning"; value: false; when: customPreviewLockViewLoader.ready && ("fingerprintScanning" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "fingerprintRejected"; value: false; when: customPreviewLockViewLoader.ready && ("fingerprintRejected" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "fingerprintAllowed"; value: true; when: customPreviewLockViewLoader.ready && ("fingerprintAllowed" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "fingerprintPolicyReason"; value: "allowed"; when: customPreviewLockViewLoader.ready && ("fingerprintPolicyReason" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "authenticatingPassword"; value: false; when: customPreviewLockViewLoader.ready && ("authenticatingPassword" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "failureMessage"; value: ""; when: customPreviewLockViewLoader.ready && ("failureMessage" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "failedAttempts"; value: 0; when: customPreviewLockViewLoader.ready && ("failedAttempts" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "inputEnabled"; value: true; when: customPreviewLockViewLoader.ready && ("inputEnabled" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "loadBackground"; value: root.previewVisible; when: customPreviewLockViewLoader.ready && ("loadBackground" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "passwordText"; value: ""; when: customPreviewLockViewLoader.ready && ("passwordText" in customPreviewLockViewLoader.item) }
      Binding { target: customPreviewLockViewLoader.item; property: "previewMode"; value: true; when: customPreviewLockViewLoader.ready && ("previewMode" in customPreviewLockViewLoader.item) }

      Connections {
        target: customPreviewLockViewLoader.ready ? customPreviewLockViewLoader.item : null
        ignoreUnknownSignals: true
        function onSubmitPassword() {
          if (customPreviewLockViewLoader.item && typeof customPreviewLockViewLoader.item.beginUnlockTransition === "function")
            customPreviewLockViewLoader.item.beginUnlockTransition()
          else
            root.previewVisible = false
        }
        function onUnlockTransitionFinished() { root.previewVisible = false }
      }
    }

    Loader {
      id: builtinPreviewLockViewLoader
      anchors.fill: parent
      asynchronous: false
      active: !customPreviewLockViewLoader.ready
      sourceComponent: builtinPreviewLockViewComponent
    }

    MouseArea {
      anchors.fill: parent
      enabled: !customPreviewLockViewLoader.ready
      acceptedButtons: Qt.LeftButton | Qt.RightButton
      onClicked: root.previewVisible = false
    }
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
        if (root.hasBiometricPolicy) {
          root.fingerprintPolicyAllowed = false
          if (fingerprintPam.active) fingerprintPam.abort()
          root.fingerprintAuthenticating = false
          var argv = LockPolicy.helperArgv(root.lockPolicy.biometricPolicyHelper, root.lockPolicy.biometricPolicyUseSudo, "primary-success")
          if (argv.length > 0 && !policyPrimaryRecord.running) {
            policyPrimaryRecord.credential = root.pendingPassword
            policyPrimaryRecord.command = argv
            policyPrimaryRecord.running = true
          } else if (argv.length === 0) {
            root.authenticatingPassword = false
            root.pendingPassword = ""
            root.beginUnlockTransition()
          }
        } else {
          root.authenticatingPassword = false
          root.pendingPassword = ""
          root.beginUnlockTransition()
        }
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
      if (root.lockRequested && root.fingerprintConfigured && root.fingerprintPolicyAllowed && root.hasBiometricPolicy) {
        if (!fingerprintFailureRecord.running) {
          var argv = LockPolicy.helperArgv(root.lockPolicy.biometricPolicyHelper, root.lockPolicy.biometricPolicyUseSudo, "biometric-failure")
          if (argv.length > 0) {
            fingerprintFailureRecord.command = argv
            fingerprintFailureRecord.running = true
          }
        }
      }
    }
  }

  Timer {
    id: unlockTransitionTimer
    interval: 500
    repeat: false
    onTriggered: {
      root.logEvent("unlock-transition-timeout")
      root.finishUnlock()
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
      } else if (slept || !root.fingerprintPaused || --ticksLeft <= 0) {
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
    id: fingerprintPolicyStatus
    stdout: StdioCollector { id: fingerprintPolicyOutput; waitForEnd: true }
    onExited: function(exitCode) {
      var result = LockPolicy.parseBiometricPolicyOutput(fingerprintPolicyOutput.text, exitCode)
      root.fingerprintPolicyAllowed = result.allowed
      root.fingerprintPolicyReason = result.reason
      root.fingerprintPolicyRemainingSeconds = result.remainingSeconds
      fingerprintPolicyExpiryTimer.stop()
      if (!root.fingerprintPolicyAllowed && fingerprintPam.active) {
        fingerprintPam.abort()
      } else if (root.fingerprintPolicyAllowed && root.lockRequested) {
        if (root.fingerprintPolicyRemainingSeconds > 0) {
          fingerprintPolicyExpiryTimer.interval = Math.max(1000, root.fingerprintPolicyRemainingSeconds * 1000)
          fingerprintPolicyExpiryTimer.restart()
        }
        if (!fingerprintRetryTimer.running) root.startFingerprint()
      }
    }
  }

  Timer {
    id: fingerprintPolicyExpiryTimer
    interval: 60000
    repeat: false
    onTriggered: {
      root.fingerprintPolicyAllowed = false
      root.fingerprintPolicyReason = "checking"
      if (fingerprintPam.active) fingerprintPam.abort()
      root.refreshFingerprintPolicy()
    }
  }

  Process {
    id: fingerprintFailureRecord
    onExited: function(exitCode) {
      if (exitCode === 0) {
        root.refreshFingerprintPolicy()
      } else {
        root.fingerprintPolicyAllowed = false
        root.fingerprintPolicyReason = "record-failed"
        if (fingerprintPam.active) fingerprintPam.abort()
        root.logEvent("auth-policy: biometric failure record failed")
      }
    }
  }

  Process {
    id: policyPrimaryRecord
    property string credential: ""
    stdinEnabled: true
    stdout: SplitParser {
      onRead: function(line) {
        var result = {}
        try { result = JSON.parse(String(line || "{}")) } catch (e) { return }
        if (result.ready === true) {
          policyPrimaryRecord.write(policyPrimaryRecord.credential + "\n")
          policyPrimaryRecord.credential = ""
          root.pendingPassword = ""
        }
      }
    }
    onExited: function(exitCode) {
      policyPrimaryRecord.credential = ""
      root.pendingPassword = ""
      root.authenticatingPassword = false
      if (!root.lockRequested) return
      root.fingerprintPolicyAllowed = false
      if (exitCode === 0) {
        root.beginUnlockTransition()
      } else {
        root.failureMessage = I18n.t("lock.policyUnavailable")
        root.logEvent("auth-policy: primary record failed")
        root.runWake()
      }
    }
  }

  Process {
    id: readinessCheckProc
    stdout: StdioCollector { id: readinessCheckOutput; waitForEnd: true }
    onExited: function(exitCode) {
      root.readinessConfigured = LockPolicy.parseReadinessOutput(
        readinessCheckOutput.text,
        exitCode,
        root.lockPolicy.readinessMinLength,
        root.lockPolicy.readinessMaxLength
      )
    }
  }

  Timer {
    id: readinessRetryTimer
    interval: 1000
    repeat: true
    running: root.hasReadinessPolicy && !root.readinessConfigured
    onTriggered: root.refreshReadinessStatus()
  }

  Process {
    id: strandedLockCheckProc
    // $PPID is this shell: a crash re-execs in place, so its pid is the one to skip.
    command: ["bash", "-c", "omarchy-hyprland-session-lock-stranded \"$PPID\""]
    onExited: function(exitCode) {
      // No output to read the lock off yet.
      if (exitCode === 2) return

      root.strandedLockResolved = true

      // A lock taken while this was in flight is this shell's own.
      root.strandedLock = exitCode === 0 && !root.currentlyLocked()
      root.recoverStrandedLock()
    }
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
    id: pendingSessionLockTimer
    interval: 100
    repeat: true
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

  FileView {
    id: lockPolicyFile
    path: root.lockPolicyPath
    watchChanges: true
    printErrors: false
    onLoaded: root.applyLockPolicy(text())
    onLoadFailed: root.applyLockPolicy("")
    onFileChanged: reload()
  }

  // No lock before PAM is known good. An answer from before then may be stale --
  // the failsafe can be cleared from a TTY -- so re-ask rather than act on it.
  onPasswordPamConfiguredChanged: {
    if (!passwordPamConfigured) return

    strandedLock = false
    strandedLockResolved = false
    strandedLockRetryTimer.rearm()
    checkStrandedLock()
  }

  Component.onCompleted: {
    knownScreenCount = realScreenCount()
    refreshBackground()
    refreshFingerprintStatus()
    checkStrandedLock()
  }

  ShellIpc {
    target: "lock"

    function lock(): string {
      if (!root.passwordPamConfigured) return "missing-pam"
      if (root.hasReadinessPolicy && !root.readinessConfigured) return "readiness-not-met"
      // omarchy-system-sleep-lock asks for the lock before every suspend.
      if (root.currentlyLocked()) root.noteSleepRequested()
      if (!root.currentlyLocked() && !root.beginLock()) return "failed"
      return "ok"
    }

    function isLocked(): string {
      return root.currentlyLocked() ? "true" : "false"
    }

    function wake(): string {
      if (!root.currentlyLocked()) return "unlocked"
      root.runWake()
      return "ok"
    }

    function status(): string {
      return JSON.stringify({
        locked: root.currentlyLocked(),
        requested: root.lockRequested,
        pending: root.pendingSessionLock,
        sessionLocked: sessionLock.locked,
        secure: sessionLock.secure,
        realScreens: root.realScreenCount(),
        passwordPam: root.passwordPamConfigured,
        readinessConfigured: root.readinessConfigured,
        customLockView: root.customLockViewUrl !== "",
        fingerprint: root.fingerprintConfigured,
        fingerprintUnavailable: root.fingerprintUnavailable,
        authenticating: root.authenticating,
        lastEvent: root.lastEvent,
        lastEventAt: root.lastEventAt
      })
    }

    function preview(): string {
      if (!LockPolicy.previewAllowed(root.lockPolicy, function(name) { return Quickshell.env(name) })) {
        return "preview-disabled"
      }
      root.refreshBackground()
      root.refreshFingerprintStatus()
      root.previewVisible = true
      return "ok"
    }

    function hidePreview(): string {
      root.previewVisible = false
      return "ok"
    }
  }
}
