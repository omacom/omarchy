#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A locked binding that missed a change once read locked after an unlock, and
# the lock before suspend took that for done, so the machine resumed unlocked.
# The session lock only changes state under a compositor, so nothing offscreen
# can make it disagree with a binding; this reads the source instead, as the
# one guard on a lock that must hold.
run_node_test <<'JS'
const fs = require('fs')
const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')

assert(
  /function currentlyLocked\(\) \{\s*return lockRequested \|\| sessionLock\.locked \|\| sessionLock\.secure\s*\}/.test(serviceQml),
  'the lock state is read from the session lock itself, not a cached binding'
)
assert(
  /function lock\(\): string \{[\s\S]*?if \(!root\.currentlyLocked\(\) && !root\.beginLock\(\)\) return "failed"/.test(serviceQml)
    && /function isLocked\(\): string \{\s*return root\.currentlyLocked\(\)/.test(serviceQml)
    && /locked: root\.currentlyLocked\(\),/.test(serviceQml),
  'lock, isLocked and status decide from the current lock state'
)

// Exercise the real password failure settlement handlers: PAM can emit both
// onError and onCompleted for a single attempt, which must count once and
// always scrub pendingPassword.
const handleFailureFn = serviceQml.match(/function handlePasswordFailure\(\) \{[\s\S]*?\n  \}/)[0]
const passwordPamBlock = serviceQml.match(/PamContext \{\s*id: passwordPam[\s\S]*?\n  \}/)[0]
const onCompletedBody = passwordPamBlock.match(/onCompleted: function\(result\) \{([\s\S]*?)\n    \}/)[1]
const onErrorBody = passwordPamBlock.match(/onError: function\(error\) \{([\s\S]*?)\n    \}/)[1]

function runPasswordPam(events, lockRequested = true) {
  const ctx = {
    lockRequested,
    authenticatingPassword: true,
    enteredPassword: 'secret',
    pendingPassword: 'secret',
    failedAttempts: 0,
    failureMessage: '',
    unlocked: false,
    woke: 0,
    PamResult: { Success: 0, Failed: 1 },
    I18n: { t: () => ({ arg: v => `Failed (${v})` }), formatNumber: n => String(n) },
    runWake() { this.woke += 1 },
    finishUnlock() { this.unlocked = true }
  }
  ctx.root = ctx
  require('vm').runInNewContext(
    `${handleFailureFn}\nfunction fireCompleted(result) {${onCompletedBody}}\nfunction fireError(error) {${onErrorBody}}`,
    ctx
  )
  for (const [kind, arg] of events) {
    if (kind === 'error') ctx.fireError(arg)
    else ctx.fireCompleted(arg)
  }
  return ctx
}

let attempt = runPasswordPam([['error', 1], ['completed', 1]])
assertEqual(attempt.failedAttempts, 1, 'password onError followed by onCompleted counts a single failure')
assertEqual(attempt.pendingPassword, '', 'password failure scrubs pendingPassword')

attempt = runPasswordPam([['completed', 1], ['error', 1]])
assertEqual(attempt.failedAttempts, 1, 'password onCompleted followed by onError counts a single failure')

attempt = runPasswordPam([['error', 1]], false)
assertEqual(attempt.failedAttempts, 0, 'password error after unlock does not increment failedAttempts')
assertEqual(attempt.pendingPassword, '', 'password error after unlock still scrubs pendingPassword')
assertEqual(attempt.authenticatingPassword, false, 'password error after unlock clears authenticatingPassword')
// Exercise the real readlinkProc handler, Background.stillCacheEntry/stillPending,
// and lockWallpaperRequest without stubbing the desktop helpers.
const backgroundQml = fs.readFileSync(path.join(root, 'shell/plugins/background/Background.qml'), 'utf8')
const backgroundMediaQml = fs.readFileSync(path.join(root, 'shell/Ui/BackgroundMedia.qml'), 'utf8')
const readlinkBlock = serviceQml.match(/Process \{\s*id: readlinkProc[\s\S]*?\n  \}/)[0]
const streamFinishedBody = readlinkBlock.match(/onStreamFinished: \{([\s\S]*?)\n      \}/)[1]
const panelForScreenFn = backgroundQml.match(/function panelForScreen\(screen\) \{[\s\S]*?\n  \}/)
const stillCacheEntryFn = backgroundQml.match(/function stillCacheEntry\(screen, path, signature\) \{[\s\S]*?\n  \}/)
const stillPendingFn = backgroundQml.match(/function stillPending\(screen, path, signature\) \{[\s\S]*?\n  \}/)
const desktopStillEntryFn = serviceQml.match(/function desktopStillEntry\(screen\) \{[\s\S]*?\n  \}/)
const desktopStillPendingFn = serviceQml.match(/function desktopStillPending\(screen\) \{[\s\S]*?\n  \}/)
const lockRequestFn = serviceQml.match(/function lockWallpaperRequest\(screen, fallbackWidth, fallbackHeight\) \{[\s\S]*?\n  \}/)
const imageUrlExpr = backgroundMediaQml.match(/readonly property url imageUrl:\s*([^\n]+)/)[1]
const lockUrlExpr = serviceQml.match(/readonly property string lockWallpaperUrl:\s*([\s\S]*?\n\s*:\s*"")/)[1]
function evalImageUrl(pathVal, version, versionPrefix) {
  return require('vm').runInNewContext(`(${imageUrlExpr})`, {
    path: pathVal,
    video: false,
    version,
    versionPrefix,
    Util: { fileUrl: (p) => 'file://' + p }
  })
}
function evalLockUrl(lockWallpaperPath, backgroundVersion) {
  return require('vm').runInNewContext(`(${lockUrlExpr})`, {
    lockWallpaperPath,
    backgroundVersion,
    Util: { isVideoPath: () => false, fileUrl: (p) => 'file://' + p }
  })
}
assertEqual(evalImageUrl('/wall/a.webp', 0, 'v'), 'file:///wall/a.webp', 'desktop/shared version 0 uses unversioned URL')
assertEqual(evalImageUrl('/wall/a.webp', 1, 'v'), 'file:///wall/a.webp?v=1', 'desktop/shared BackgroundMedia URL uses ?v=')
assertEqual(evalImageUrl('/wall/a.webp', 0, 'lockv'), 'file:///wall/a.webp?lockv=0', 'unshared lock version 0 uses disjoint ?lockv=0 (never collides with desktop)')
assertEqual(evalImageUrl('/wall/a.webp', 1, 'lockv'), 'file:///wall/a.webp?lockv=1', 'lock overwrite BackgroundMedia URL uses disjoint ?lockv=')
assertEqual(evalLockUrl('/wall/a.webp', 0), 'file:///wall/a.webp?lockv=0', 'lock preload version 0 matches unshared LockView URL')
assertEqual(evalLockUrl('/wall/a.webp', 1), 'file:///wall/a.webp?lockv=1', 'lock preload URL matches lock overwrite BackgroundMedia URL')

function runReadlink(entries) {
  const ctx = {
    backgroundPath: '',
    videoPosterPath: 'old-poster.jpg',
    backgroundSignature: '',
    backgroundVersion: 0,
    posterRefreshes: 0,
    refreshPoster() { this.posterRefreshes += 1 }
  }
  ctx.root = ctx
  require('vm').runInNewContext(`function onFinished(text) {${streamFinishedBody}}`, ctx)
  const history = []
  for (const text of entries) {
    ctx.onFinished(text)
    history.push({ path: ctx.backgroundPath, version: ctx.backgroundVersion })
  }
  return history
}

// Sequence: A -> overwrite A -> B -> return to A (even with identical preserved mtime/size) -> overwrite A.
// Every path switch or overwrite advances lock backgroundVersion monotonically so unshared ?lockv= keys
// never reuse stale pixmaps, while shared desktop requests use desktop's reloadVersion (?v=).
const seq = runReadlink([
  '/wall/a.webp\n2026-11-28 10:00:00.100000000 +0000:256:1001\n',
  '/wall/a.webp\n2026-11-28 10:00:00.200000000 +0000:256:1001\n',
  '/wall/b.webp\n2026-11-28 10:00:00.300000000 +0000:512:1002\n',
  '/wall/a.webp\n2026-11-28 10:00:00.100000000 +0000:256:1001\n',
  '/wall/a.webp\n2026-11-28 10:00:00.500000000 +0000:256:1004\n'
])
assertEqual(seq[0].version, 1, 'initial load of A sets monotonic lock backgroundVersion 1')
assertEqual(seq[1].version, 2, 'in-place overwrite of A bumps lock backgroundVersion to 2')
assertEqual(seq[2].version, 3, 'switching to B advances lock backgroundVersion to 3')
assertEqual(seq[3].version, 4, 'returning to A advances lock backgroundVersion to 4 even if mtime/size matched')
assertEqual(seq[4].version, 5, 'subsequent overwrite of A advances lock backgroundVersion to 5')

// Wire the REAL Background helpers into lock/Service helpers.
const dp1 = { name: 'DP-1' }
const hdmi1 = { name: 'HDMI-A-1' }
const bgCtx = {
  displayedBackground: '/wall/a.webp',
  currentBackground: '/wall/a.webp',
  suspended: false,
  reloadVersion: 1,
  nativeSizes: { '/wall/a.webp': { width: 5120, height: 2880, signature: 'sig-a-1' } },
  readlinkProc: { running: false },
  sizeProbe: { running: false },
  sizeQueue: [],
  isVideo: (p) => /\.mp4$/.test(p),
  backgrounds: {
    instances: [{
      screen: dp1,
      backgroundReady: true,
      backgroundFailed: false,
      decodeSize: (p) => p === '/wall/a.webp' ? { width: 3840, height: 2160 } : { width: 0, height: 0 }
    }]
  }
}
require('vm').runInNewContext(`${panelForScreenFn[0]}\n${stillCacheEntryFn[0]}\n${stillPendingFn[0]}`, bgCtx)

const lockCtx = {
  videoBackground: false,
  readlinkProc: { running: false },
  lockRequested: false,
  backgroundPath: '/wall/a.webp',
  backgroundSignature: 'sig-a-1',
  backgroundVersion: 0,
  backgroundService: bgCtx
}
require('vm').runInNewContext(`${desktopStillEntryFn[0]}\n${desktopStillPendingFn[0]}\n${lockRequestFn[0]}`, lockCtx)

// Output with desktop panel shares desktop's physical size, reloadVersion, and ?v= prefix.
const reqDp1 = lockCtx.lockWallpaperRequest(dp1, 1920, 1080)
assertEqual(reqDp1.shared, true, 'output owned by desktop background shares cache even when reloadVersion > 0')
assertEqual(reqDp1.version, 1, 'shared request matches desktop reloadVersion')
assertEqual(reqDp1.versionPrefix, 'v', 'shared request uses desktop ?v= query prefix')
assertEqual(reqDp1.width, 3840, 'shared request matches desktop physical width')
assertEqual(reqDp1.height, 2160, 'shared request matches desktop physical height')

// In-place overwrite (signature mismatch) uses disjoint ?lockv= prefix so version 1 never collides with desktop ?v=1.
lockCtx.backgroundSignature = 'sig-a-overwritten'
lockCtx.backgroundVersion = 1
const reqOver = lockCtx.lockWallpaperRequest(dp1, 1920, 1080)
assertEqual(reqOver.shared, false, 'in-place overwrite falls back to cache-busted lock version')
assertEqual(reqOver.version, 1, 'in-place overwrite uses monotonic lock backgroundVersion')
assertEqual(reqOver.versionPrefix, 'lockv', 'in-place overwrite uses disjoint ?lockv= prefix')
lockCtx.backgroundSignature = 'sig-a-1'
lockCtx.backgroundVersion = 0

// Animated switch (displayedBackground still shows outgoing wallpaper): preload stays active.
bgCtx.displayedBackground = '/wall/outgoing.webp'
bgCtx.currentBackground = '/wall/a.webp'
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'animated transition does not claim desktop cache before displayedBackground switches')
assertEqual(lockCtx.desktopStillPending(dp1), false, 'animated transition does not suppress lock preload')
bgCtx.displayedBackground = '/wall/a.webp'

// Unsized desktop panel (0x0 decodeSize, no probe running): preload stays active.
const origDecodeSize = bgCtx.backgrounds.instances[0].decodeSize
bgCtx.backgrounds.instances[0].decodeSize = () => ({ width: 0, height: 0 })
assertEqual(lockCtx.desktopStillEntry(dp1), null, '0x0 desktop decodeSize does not suppress lock preload')
assertEqual(lockCtx.desktopStillPending(dp1), false, '0x0 without active probe does not defer lock preload')

// Initial startup sizeProbe in flight: stillPending defers duplicate startup decode.
bgCtx.backgrounds.instances[0].backgroundReady = false
delete bgCtx.nativeSizes['/wall/a.webp']
bgCtx.sizeProbe.running = true
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'stillCacheEntry stays null until decodeSize is non-zero')
assertEqual(lockCtx.desktopStillPending(dp1), true, 'stillPending defers duplicate preload while startup sizeProbe runs')
bgCtx.sizeProbe.running = false
bgCtx.nativeSizes['/wall/a.webp'] = { width: 5120, height: 2880, signature: 'sig-a-1' }
bgCtx.backgrounds.instances[0].backgroundReady = true
bgCtx.backgrounds.instances[0].decodeSize = origDecodeSize

// Suspended desktop background (e.g. OWE active): preload stays active.
bgCtx.suspended = true
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'suspended desktop background does not suppress lock preload')
bgCtx.suspended = false

// Hotplugged output without a desktop panel yet falls back per-output instead of suppressing preload.
const reqHdmi = lockCtx.lockWallpaperRequest(hdmi1, 1920, 1080)
assertEqual(reqHdmi.shared, false, 'output without a desktop panel does not suppress preload')
assertEqual(reqHdmi.width, 1920, 'unowned output falls back to logical width')

// Video wallpaper never suppresses preload.
lockCtx.videoBackground = true
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'video wallpaper keeps lock poster preload active')
lockCtx.videoBackground = false

// Desktop still decoding (backgroundReady: false): stillCacheEntry stays null so an active lock
// never drops a decoded fallback image, while unlocked stillPending avoids duplicate startup decode.
bgCtx.backgrounds.instances[0].backgroundReady = false
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'in-flight desktop decode does not switch LockView before ready')
assertEqual(lockCtx.desktopStillPending(dp1), true, 'unlocked preload defers while desktop base decode is in flight')
lockCtx.lockRequested = true
assertEqual(lockCtx.desktopStillPending(dp1), false, 'active lock never defers to an unready desktop decode')
lockCtx.lockRequested = false
bgCtx.backgrounds.instances[0].backgroundReady = true

// First lock observation after desktop loaded earlier bytes (signature mismatch): never share stale desktop cache.
lockCtx.backgroundSignature = 'sig-a-2'
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'signature mismatch against desktop probed signature rejects stale cache')
assertEqual(lockCtx.desktopStillPending(dp1), false, 'signature mismatch does not suppress lock preload')

// Missing desktop signature never allows blind sharing.
bgCtx.nativeSizes['/wall/a.webp'] = { width: 5120, height: 2880, signature: '' }
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'missing desktop file signature rejects cache sharing')
bgCtx.nativeSizes['/wall/a.webp'] = { width: 5120, height: 2880, signature: 'sig-a-1' }
lockCtx.backgroundSignature = 'sig-a-1'

// Theme transition to wallpaper B with its own probed signature resumes cache sharing immediately.
bgCtx.displayedBackground = '/wall/b.webp'
bgCtx.nativeSizes['/wall/b.webp'] = { width: 5120, height: 2880, signature: 'sig-b-1' }
bgCtx.backgrounds.instances[0].decodeSize = (p) => p === '/wall/b.webp' ? { width: 3840, height: 2160 } : { width: 0, height: 0 }
lockCtx.backgroundPath = '/wall/b.webp'
lockCtx.backgroundSignature = 'sig-b-1'
assertEqual(lockCtx.lockWallpaperRequest(dp1, 1920, 1080).shared, true, 'theme transition shares cache once new still signature matches')

// Failed desktop decode must not suppress the unlocked lock preload.
bgCtx.backgrounds.instances[0].backgroundReady = false
bgCtx.backgrounds.instances[0].backgroundFailed = true
assertEqual(lockCtx.desktopStillPending(dp1), false, 'failed desktop decode does not suppress lock preload')
bgCtx.backgrounds.instances[0].backgroundFailed = false
bgCtx.backgrounds.instances[0].backgroundReady = true

// Returning to an overwritten path after switching away bumps desktop reloadVersion so
// neither desktop nor lock reuses a retained Qt pixmap with stale pixels.
const sizeProbeBlock = backgroundQml.match(/Process \{\s*id: sizeProbe[\s\S]*?\n  \}/)[0]
const sizeProbeExited = sizeProbeBlock.match(/onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
const probeCtx = {
  path: '/wall/a.webp',
  nativeSizes: {},
  seenPathSignatures: {},
  reloadVersion: 0,
  sizeQueue: ['/wall/a.webp'],
  sizeProbeOut: { text: '' },
  probeNextSize() {}
}
probeCtx.root = probeCtx
probeCtx.sizeProbe = probeCtx
require('vm').runInNewContext(`function runExited(exitCode) {${sizeProbeExited}}`, probeCtx)
probeCtx.sizeProbeOut.text = '1920 1080\nsig-1\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 0, 'first sizeProbe of A keeps reloadVersion 0')
probeCtx.nativeSizes = {} // pruned after switching away to B
probeCtx.sizeProbeOut.text = '1920 1080\nsig-2\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 1, 're-probing overwritten A after switch-away bumps desktop reloadVersion')

// Transient /background-transitions/ snapshots must not grow seenPathSignatures.
probeCtx.path = '/home/user/.cache/omarchy/background-transitions/next-1234'
probeCtx.sizeProbeOut.text = '1920 1080\nsig-tmp\n'
probeCtx.runExited(0)
assertEqual(probeCtx.seenPathSignatures[probeCtx.path], undefined, 'transient transition snapshot is not retained in seenPathSignatures')

// While readlinkProc is refreshing after desktop switched A -> B, unlocked preload defers instead of decoding outgoing A.
bgCtx.displayedBackground = '/wall/c.webp'
lockCtx.backgroundPath = '/wall/b.webp'
lockCtx.readlinkProc.running = true
assertEqual(lockCtx.desktopStillPending(dp1), true, 'readlinkProc refresh after desktop switch defers outgoing still preload')
lockCtx.readlinkProc.running = false

// Exercise the real session-lock retry, async refusal, and stalled-lock recovery
// helpers from shell/plugins/lock/Service.qml.
const retryDelaysMatch = serviceQml.match(/readonly property var sessionLockRetryDelaysMs:\s*(\[[^\]]+\])/)
assert(retryDelaysMatch !== null, 'Service.qml declares bounded sessionLockRetryDelaysMs')
const stopRetryFn = serviceQml.match(/function stopSessionLockRetry\(\) \{[\s\S]*?\n  \}/)
const scheduleRetryFn = serviceQml.match(/function scheduleSessionLockRetry\(\) \{[\s\S]*?\n  \}/)
const handleRefusedFn = serviceQml.match(/function handleSessionLockRefused\(\) \{[\s\S]*?\n  \}/)
const reconcileLockFn = serviceQml.match(/function reconcileSessionLock\(\) \{[\s\S]*?\n  \}/)
const retryStalledFn = serviceQml.match(/function retryStalledLock\(\) \{[\s\S]*?\n  \}/)
const queueLockFn = serviceQml.match(/function queueSessionLock\(\) \{[\s\S]*?\n  \}/)
const requestLockFn = serviceQml.match(/function requestSessionLock\(\) \{[\s\S]*?\n  \}/)
const finishUnlockFn = serviceQml.match(/function finishUnlock\(\) \{[\s\S]*?\n  \}/)
const screensConnBlock = serviceQml.match(/Connections \{\s*target: Quickshell[\s\S]*?\n  \}/)
const onScreensChangedFn = screensConnBlock && screensConnBlock[0].match(/function onScreensChanged\(\) \{[\s\S]*?\n    \}/)
const wlLockBlock = serviceQml.match(/WlSessionLock \{[\s\S]*?\n    WlSessionLockSurface \{/)
const onSecureStateChangedBody = wlLockBlock && wlLockBlock[0].match(/onSecureStateChanged:\s*\{([\s\S]*?)\n    \}/)
const onLockStateChangedBody = wlLockBlock && wlLockBlock[0].match(/onLockStateChanged:\s*\{([\s\S]*?)\n    \}/)
const shellIpcBlock = serviceQml.match(/ShellIpc \{\s*target: "lock"[\s\S]*?\n  \}/)
const ipcLockFn = shellIpcBlock && shellIpcBlock[0].match(/function lock\(\): string \{([\s\S]*?)\n    \}/)
assert(
  stopRetryFn && scheduleRetryFn && handleRefusedFn && reconcileLockFn && retryStalledFn &&
    queueLockFn && requestLockFn && finishUnlockFn && onScreensChangedFn &&
    onSecureStateChangedBody && onLockStateChangedBody && ipcLockFn,
  'Service.qml exposes session-lock retry, async reconciliation, and stalled-lock recovery'
)

function makeTimer(onTriggered) {
  return {
    interval: 0,
    running: false,
    start() { this.running = true },
    restart() { this.running = true },
    stop() { this.running = false },
    fire() {
      if (!this.running) return
      this.running = false
      onTriggered()
    }
  }
}

function makeRetryHarness(refuseRemaining) {
  let lockedVal = false
  let secureVal = false
  let refuse = refuseRemaining
  const events = []
  const delays = []
  const laterQueue = []
  let screens = 1
  const ctx = {
    lockRequested: true,
    pendingSessionLock: false,
    sessionLockAttemptActive: false,
    sessionLockConfirmed: false,
    passwordPamConfigured: true,
    knownScreenCount: 1,
    sessionLockRetryDelaysMs: JSON.parse(retryDelaysMatch[1]),
    sessionLockRetryAttempts: 0,
    lastEvent: '',
    lockAttempts: 0,
    wakeCount: 0,
    resetAuthCount: 0,
    sleepNotedCount: 0,
    beginLockCount: 0,
    fingerprintStarts: 0,
    Qt: {
      callLater(fn) { laterQueue.push(fn) }
    },
    flushLater() {
      while (laterQueue.length > 0) {
        const fn = laterQueue.shift()
        fn()
      }
    },
    sessionLock: {
      get secure() { return secureVal },
      set secure(v) { secureVal = !!v },
      get locked() { return lockedVal },
      set locked(v) {
        if (!v) {
          lockedVal = false
          secureVal = false
          return
        }
        ctx.lockAttempts += 1
        if (refuse > 0) { refuse -= 1; return }
        lockedVal = true
        ctx.fireLockStateChanged()
      }
    },
    confirmSecure() {
      lockedVal = true
      secureVal = true
      ctx.fireSecureStateChanged()
    },
    // Simulates Quickshell's ext_session_lock_v1.finished path: secureStateChanged(false)
    // fires while locked is still true, then WlSessionLock::unlock() clears locked to false
    // without emitting lockStateChanged (unless emitLockChanged is true).
    compositorFinished(emitLockChanged = false) {
      secureVal = false
      ctx.fireSecureStateChanged()
      lockedVal = false
      if (emitLockChanged) ctx.fireLockStateChanged()
    },
    dropLockSilently() {
      lockedVal = false
      secureVal = false
    },
    setRefuse(n) { refuse = n },
    setScreens(n) { screens = n },
    realScreenCount() { return screens },
    hasRealScreen() { return screens > 0 },
    currentlyLocked() { return this.lockRequested || this.sessionLock.locked || this.sessionLock.secure },
    logEvent(e) { ctx.lastEvent = e; events.push(e) },
    resetAuthenticationState() { ctx.resetAuthCount += 1 },
    syncSessionLocked() {},
    runWake() { ctx.wakeCount += 1 },
    resumeFingerprint() {},
    startFingerprint() { ctx.fingerprintStarts += 1 },
    noteSleepRequested() { ctx.sleepNotedCount += 1 },
    beginLock() { ctx.beginLockCount += 1; ctx.lockRequested = true; ctx.queueSessionLock(); return true },
    armBlankTimer() {},
    checkStrandedLock() {},
    idleBlankTimer: makeTimer(() => {}),
    sessionLockStabilizeTimer: makeTimer(() => ctx.requestSessionLock()),
    pendingSessionLockTimer: makeTimer(() => ctx.requestSessionLock()),
    strandedLockRetryTimer: { rearm() {} },
    events,
    delays
  }
  ctx.sessionLockRetryTimer = makeTimer(() => ctx.requestSessionLock())
  ctx.sessionLockConfirmTimer = makeTimer(() => ctx.reconcileSessionLock())
  const origRestart = ctx.sessionLockRetryTimer.restart.bind(ctx.sessionLockRetryTimer)
  ctx.sessionLockRetryTimer.restart = function() {
    delays.push(this.interval)
    origRestart()
  }
  ctx.root = ctx
  require('vm').runInNewContext(
    [
      stopRetryFn[0],
      scheduleRetryFn[0],
      handleRefusedFn[0],
      reconcileLockFn[0],
      retryStalledFn[0],
      queueLockFn[0],
      requestLockFn[0],
      finishUnlockFn[0],
      onScreensChangedFn[0],
      `function fireSecureStateChanged() { const secure = sessionLock.secure; const locked = sessionLock.locked; ${onSecureStateChangedBody[1]} }`,
      `function fireLockStateChanged() { const locked = sessionLock.locked; const secure = sessionLock.secure; ${onLockStateChangedBody[1]} }`,
      `function ipcLock() { ${ipcLockFn[1]} }`
    ].join('\n'),
    ctx
  )
  return ctx
}

// 1. Synchronous transient refusal retries with 50, 150, 400 ms backoff and resets once confirmed secure.
let h = makeRetryHarness(3)
h.requestSessionLock()
assertEqual(h.sessionLock.locked, false, 'first refused lock leaves sessionLock.locked false')
assertEqual(h.pendingSessionLock, true, 'refused lock keeps pendingSessionLock armed')
assertEqual(h.sessionLockRetryTimer.running, true, 'refused lock arms retry timer')
while (h.sessionLockRetryTimer.running) h.sessionLockRetryTimer.fire()
assertEqual(h.sessionLock.locked, true, 'session lock succeeds locally after transient refusals clear')
assertEqual(h.lockAttempts, 4, '1 initial attempt plus 3 retries acquire the lock')
assertDeepEqual(h.delays, [50, 150, 400], 'retry backoff starts at 50, 150, 400 ms')
assertEqual(h.sessionLockRetryAttempts, 3, 'retry counter stays intact until compositor confirms secure')
assertEqual(h.sessionLockConfirmTimer.running, true, 'confirm timer armed while awaiting compositor confirmation')
h.confirmSecure()
assertEqual(h.sessionLockRetryAttempts, 0, 'retry counter resets once compositor confirms secure')
assertEqual(h.sessionLockConfirmTimer.running, false, 'confirm timer stops once compositor confirms secure')
assertEqual(h.pendingSessionLock, false, 'pendingSessionLock clears once lock sticks')

// 2. Asynchronous compositor refusal (ext_session_lock_v1.finished without lockStateChanged)
// retries with bounded backoff and resets once the compositor confirms secure.
h = makeRetryHarness(0)
h.requestSessionLock()
assertEqual(h.sessionLock.locked, true, 'local lock object exists before compositor responds')
for (let i = 0; i < 3; i += 1) {
  h.compositorFinished(false)
  h.flushLater()
  assertEqual(h.lockRequested, true, 'async compositor refusal before secure keeps lockRequested true')
  assertEqual(h.sessionLockRetryTimer.running, true, 'async compositor refusal schedules bounded retry')
  h.sessionLockRetryTimer.fire()
}
assertEqual(h.lockAttempts, 4, '1 initial attempt plus 3 async-refusal retries')
assertDeepEqual(h.delays, [50, 150, 400], 'async compositor refusal uses 50, 150, 400 ms backoff')
assertEqual(h.sessionLockRetryAttempts, 3, 'async refusal retry count accumulates across locked=true attempts')
h.confirmSecure()
assertEqual(h.sessionLockRetryAttempts, 0, 'retry counter resets after async lock becomes secure')

// 3. Dual-signal async refusal (secureStateChanged + lockStateChanged) consumes only one retry slot.
h = makeRetryHarness(0)
h.requestSessionLock()
h.compositorFinished(true)
h.flushLater()
assertEqual(h.lockRequested, true, 'dual-signal async refusal before secure keeps lockRequested true')
assertEqual(h.sessionLockRetryAttempts, 1, 'duplicate refusal signals consume only one retry slot')
assertEqual(h.sessionLockRetryTimer.running, true, 'dual-signal async refusal arms one retry')

// 4. Confirm timer catches silent lock drops, but leaves an active held lock alone.
h = makeRetryHarness(0)
h.requestSessionLock()
assertEqual(h.sessionLockConfirmTimer.running, true, 'confirm timer armed after local lock')
h.sessionLockConfirmTimer.fire()
assertEqual(h.sessionLockRetryTimer.running, false, 'confirm timer does not retry while lock object is still held')
h.dropLockSilently()
h.reconcileSessionLock()
assertEqual(h.sessionLockRetryTimer.running, true, 'silent drop of unconfirmed lock schedules retry')
assertEqual(h.sessionLockRetryAttempts, 1, 'silent drop consumes one retry slot')

// 5. External teardown of an already-confirmed lock clears lockRequested and wakes.
h = makeRetryHarness(0)
h.requestSessionLock()
h.confirmSecure()
h.compositorFinished(false)
h.flushLater()
assertEqual(h.lockRequested, false, 'compositor unlock after secure confirmation clears lockRequested')
assertEqual(h.sessionLockRetryTimer.running, false, 'teardown of confirmed lock does not schedule retry')
assertEqual(h.wakeCount, 1, 'teardown of confirmed lock wakes display')
assertEqual(h.resetAuthCount, 1, 'teardown of confirmed lock resets auth state')

// 6. Unlocking mid-retry cancels retries immediately.
h = makeRetryHarness(10)
h.requestSessionLock()
assertEqual(h.sessionLockRetryTimer.running, true, 'retry armed before unlock')
h.finishUnlock()
assertEqual(h.lockRequested, false, 'finishUnlock clears lockRequested')
assertEqual(h.pendingSessionLock, false, 'finishUnlock clears pendingSessionLock')
assertEqual(h.sessionLockRetryTimer.running, false, 'finishUnlock stops retry timer')
assertEqual(h.sessionLockConfirmTimer.running, false, 'finishUnlock stops confirm timer')
assertEqual(h.sessionLockRetryAttempts, 0, 'finishUnlock resets retry counter')

// 7. Persistent refusal stops after the bounded budget; a new screen resets the budget
// and genuinely re-arms retries, and a later lock() IPC retries from the stalled state.
h = makeRetryHarness(99)
h.requestSessionLock()
while (h.sessionLockRetryTimer.running) h.sessionLockRetryTimer.fire()
assertEqual(h.lockAttempts, 11, '1 initial attempt plus 10 bounded retries')
assertEqual(h.pendingSessionLock, false, 'pendingSessionLock clears on retry exhaustion')
assertEqual(h.lastEvent, 'lock-retry-exhausted: attempts=10', 'exhaustion logs retry count')
// Screen arrival genuinely resets the retry budget (verified with one more refusal).
h.setRefuse(1)
h.setScreens(2)
h.onScreensChanged()
assertEqual(h.sessionLock.locked, false, 'first lock request after screen arrival is still refused')
assertEqual(h.sessionLockRetryTimer.running, true, 'a newly arrived output re-arms retries after exhaustion')
assertEqual(h.sessionLockRetryAttempts, 1, 'screen arrival starts a fresh retry budget')
h.sessionLockRetryTimer.fire()
assertEqual(h.sessionLock.locked, true, 'retry after screen arrival acquires the lock')
h.confirmSecure()
assertEqual(h.sessionLockRetryAttempts, 0, 'retry counter resets after screen-arrival confirmation')

// 8. After exhaustion (stalled state), a later explicit lock() IPC queues a fresh attempt,
// while an in-flight lock is left untouched.
h = makeRetryHarness(99)
h.requestSessionLock()
while (h.sessionLockRetryTimer.running) h.sessionLockRetryTimer.fire()
assertEqual(h.lastEvent, 'lock-retry-exhausted: attempts=10', 'retries exhausted before ipc lock')
assertEqual(h.ipcLock(), 'ok', 'lock() returns ok while re-queueing stalled lock')
assertEqual(h.events.includes('lock-stalled: retrying'), true, 'stalled lock() logs lock-stalled: retrying')
assertEqual(h.pendingSessionLock, true, 'stalled lock() re-queues pendingSessionLock')
assertEqual(h.sessionLockStabilizeTimer.running, true, 'stalled lock() arms stabilize timer')
assertEqual(h.pendingSessionLockTimer.running, true, 'stalled lock() arms pending timer')
assertEqual(h.sessionLockRetryAttempts, 0, 'stalled lock() resets retry budget')
// Calling lock() again while that retry is already in flight must leave it alone.
h.lastEvent = 'in-flight'
assertEqual(h.ipcLock(), 'ok', 'lock() returns ok while retry is already in flight')
assertEqual(h.lastEvent, 'in-flight', 'lock() leaves an in-flight lock untouched')
h.setRefuse(0)
h.sessionLockStabilizeTimer.fire()
assertEqual(h.sessionLock.locked, true, 're-queued stalled lock acquires session lock')
h.lastEvent = 'held-unconfirmed'
assertEqual(h.ipcLock(), 'ok', 'lock() returns ok while local lock is held awaiting compositor')
assertEqual(h.lastEvent, 'held-unconfirmed', 'lock() leaves a held lock untouched')

// 9. Losing all screens mid-retry pauses the retry timer and falls back to pendingSessionLockTimer.
h = makeRetryHarness(5)
h.requestSessionLock()
assertEqual(h.sessionLockRetryTimer.running, true, 'retry armed before screens vanish')
h.setScreens(0)
h.requestSessionLock()
assertEqual(h.sessionLockRetryTimer.running, false, 'losing all screens stops retry timer')
assertEqual(h.pendingSessionLockTimer.running, true, 'losing all screens arms pendingSessionLockTimer')
assertEqual(h.lastEvent, 'lock-pending: no-real-screen', 'losing all screens logs no-real-screen')

JS
