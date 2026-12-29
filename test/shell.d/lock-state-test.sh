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

// With every output gone, waiting for one let the machine suspend unlocked.
const requestSessionLockFn = serviceQml.match(/function requestSessionLock\(\) \{[\s\S]*?\n  \}/)[0]
const withoutScreens = {
  lockRequested: true,
  pendingSessionLock: true,
  lastEvent: '',
  sessionLock: { locked: false, secure: false },
  hasRealScreen: () => false,
  realScreenCount: () => 0,
  logEvent() {},
  sessionLockStabilizeTimer: { running: false, start() { this.running = true } },
  pendingSessionLockTimer: { running: true, start() {}, stop() {} }
}
require('vm').runInNewContext(requestSessionLockFn, withoutScreens)
withoutScreens.sessionLock.secure = true
withoutScreens.requestSessionLock()
assert(!withoutScreens.sessionLock.locked && withoutScreens.sessionLockStabilizeTimer.running,
  'a pending lock retries while another plugin holds the session lock')

withoutScreens.sessionLock.secure = false
withoutScreens.sessionLockStabilizeTimer.running = false
withoutScreens.requestSessionLock()
assert(withoutScreens.sessionLock.locked, 'the session locks with no screen connected')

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
const lockStillForFn = backgroundQml.match(/function lockStillFor\(screen\) \{[\s\S]*?\n  \}/)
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
  incomingBackground: '',
  suspended: false,
  reloadVersion: 1,
  nativeSizes: { '/wall/a.webp': { width: 5120, height: 2880, signature: 'sig-a-1' } },
  readlinkProc: { running: false },
  sizeProbe: { running: false },
  sizeQueue: [],
  isVideo: (p) => /\.mp4$/.test(p),
  Image: { Ready: 1, Loading: 2, Error: 3 },
  lockStills: { instances: [{ modelData: dp1, status: 1, size: { width: 480, height: 270 } }] }
}
require('vm').runInNewContext(`${lockStillForFn[0]}\n${stillCacheEntryFn[0]}\n${stillPendingFn[0]}`, bgCtx)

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

// Output with a copy kept for the lock shares its size, reloadVersion, and ?v= prefix.
const reqDp1 = lockCtx.lockWallpaperRequest(dp1, 1920, 1080)
assertEqual(reqDp1.shared, true, 'the lock shares the copy that the desktop keeps for it, even when reloadVersion > 0')
assertEqual(reqDp1.version, 1, 'shared request matches desktop reloadVersion')
assertEqual(reqDp1.versionPrefix, 'v', 'shared request uses desktop ?v= query prefix')
assertEqual(reqDp1.width, 480, 'shared request matches the width of the copy')
assertEqual(reqDp1.height, 270, 'shared request matches the height of the copy')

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

// The copy is small under the lock's blur, and as large as the screen without it.
const lockStillSizeFn = backgroundQml.match(/function lockStillSize\(path, screen\) \{[\s\S]*?\n  \}/)[0]
const lockBlursBody = backgroundQml.match(/readonly property bool lockBlurs: \{([\s\S]*?)\n  \}/)[1]
const lockStillSize = (shell, full) => {
  const ctx = { shell, nativeSizes: { '/wall/a.webp': full }, Qt: { size: (width, height) => `${width}x${height}` } }
  return require('vm').runInNewContext(`${lockStillSizeFn}\nvar lockBlurs = (() => {${lockBlursBody}})()\nlockStillSize('/wall/a.webp', { width: 1920, height: 1080, devicePixelRatio: 2 })`, ctx)
}
const photo = { width: 5120, height: 2880 }
assertEqual(lockStillSize({ shellConfig: {} }, photo), '480x270', 'a blurred lock screen gets a small copy')
assertEqual(lockStillSize({ shellConfig: { lock: { blur: false } } }, photo), '3840x2160', 'a sharp lock screen gets every pixel of the screen')
assertEqual(lockStillSize({ lockConfig: {} }, photo), '3840x2160', 'a cloned background, which cannot read the setting, keeps the full size')
assertEqual(lockStillSize({ shellConfig: { lock: { blur: false } } }, { width: 1280, height: 720 }), '1280x720', 'a smaller picture is not scaled up')

// Same-path animated switch (e.g. light/dark mode replacing the displayed file): never share the stale copy mid-reveal.
bgCtx.incomingBackground = '/tmp/next.jpg'
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'same-path animated transition does not claim a stale copy while incoming reveal is active')
bgCtx.incomingBackground = ''

// The copy is not made yet and no probe runs: preload stays active.
const copy = bgCtx.lockStills.instances[0]
copy.status = 0
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'a copy without a picture does not suppress lock preload')
assertEqual(lockCtx.desktopStillPending(dp1), false, 'a copy without a picture and active probe does not defer lock preload')

// Initial startup sizeProbe in flight: stillPending defers duplicate startup decode.
delete bgCtx.nativeSizes['/wall/a.webp']
bgCtx.sizeProbe.running = true
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'stillCacheEntry stays null until the picture is probed')
assertEqual(lockCtx.desktopStillPending(dp1), true, 'stillPending defers duplicate preload while startup sizeProbe runs')
bgCtx.sizeProbe.running = false
bgCtx.nativeSizes['/wall/a.webp'] = { width: 5120, height: 2880, signature: 'sig-a-1' }
copy.status = 1

// Suspended desktop background (e.g. OWE active): preload stays active.
bgCtx.suspended = true
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'suspended desktop background does not suppress lock preload')
bgCtx.suspended = false

// Hotplugged output without a copy yet falls back per-output instead of suppressing preload.
const reqHdmi = lockCtx.lockWallpaperRequest(hdmi1, 1920, 1080)
assertEqual(reqHdmi.shared, false, 'output without a copy does not suppress preload')
assertEqual(reqHdmi.width, 1920, 'unowned output falls back to logical width')

// Video wallpaper never suppresses preload.
lockCtx.videoBackground = true
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'video wallpaper keeps lock poster preload active')
lockCtx.videoBackground = false

// The copy still decodes: stillCacheEntry stays null so an active lock never drops a decoded
// fallback image, while unlocked stillPending avoids duplicate startup decode.
copy.status = 2
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'a copy that still decodes does not switch LockView before ready')
assertEqual(lockCtx.desktopStillPending(dp1), true, 'unlocked preload defers while the copy decodes')
lockCtx.lockRequested = true
assertEqual(lockCtx.desktopStillPending(dp1), false, 'active lock never defers to an unready copy')
lockCtx.lockRequested = false
copy.status = 1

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
lockCtx.backgroundPath = '/wall/b.webp'
lockCtx.backgroundSignature = 'sig-b-1'
assertEqual(lockCtx.lockWallpaperRequest(dp1, 1920, 1080).shared, true, 'theme transition shares cache once new still signature matches')

// A copy that cannot be read must not suppress the unlocked lock preload.
copy.status = 3
assertEqual(lockCtx.desktopStillPending(dp1), false, 'a copy that cannot be read does not suppress lock preload')
copy.status = 1

// Returning to an overwritten path after switching away bumps desktop reloadVersion so
// neither desktop nor lock reuses a retained Qt pixmap with stale pixels — but defers
// the bump while the outgoing wallpaper is on screen, so that one is not loaded again.
const sizeProbeBlock = backgroundQml.match(/Process \{\s*id: sizeProbe[\s\S]*?\n  \}/)[0]
const sizeProbeExited = sizeProbeBlock.match(/onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
const finishRevealFn = backgroundQml.match(/function finishReveal\(\) \{[\s\S]*?\n  \}/)[0]
const probeCtx = {
  path: '/wall/a.webp',
  displayedBackground: '/wall/a.webp',
  currentBackground: '/wall/a.webp',
  incomingBackground: '',
  nativeSizes: {},
  seenPathSignatures: {},
  reloadVersion: 0,
  reloadVersionPending: false,
  sizeQueue: ['/wall/a.webp'],
  sizeProbeOut: { text: '' },
  isVideo: (p) => /\.mp4$/.test(p),
  probeNextSize() {},
  applyPendingTheme() {},
  paint() {},
  pruneNativeSizes() {}
}
probeCtx.root = probeCtx
probeCtx.sizeProbe = probeCtx
require('vm').runInNewContext(`function runExited(exitCode) {${sizeProbeExited}}\n${finishRevealFn}`, probeCtx)
probeCtx.sizeProbeOut.text = '1920 1080\nsig-1\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 0, 'first sizeProbe of A keeps reloadVersion 0')
probeCtx.nativeSizes = {} // pruned after switching away to B
probeCtx.sizeProbeOut.text = '1920 1080\nsig-2\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 1, 're-probing overwritten displayed A when idle bumps desktop reloadVersion immediately')

// Probing an updated incoming wallpaper B while outgoing A is displayed defers reloadVersion until reveal finishes.
probeCtx.path = '/wall/b.webp'
probeCtx.displayedBackground = '/wall/a.webp'
probeCtx.currentBackground = '/wall/b.webp'
probeCtx.incomingBackground = '/wall/b.webp'
probeCtx.seenPathSignatures['/wall/b.webp'] = 'sig-b-old'
probeCtx.sizeProbeOut.text = '1920 1080\nsig-b-new\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 1, 'probing overwritten incoming B does not bump reloadVersion while A is still displayed')
assertEqual(probeCtx.reloadVersionPending, true, 'probing overwritten incoming B marks reloadVersionPending')
probeCtx.finishReveal()
assertEqual(probeCtx.displayedBackground, '/wall/b.webp', 'reveal finish commits displayedBackground to B')
assertEqual(probeCtx.reloadVersion, 2, 'reveal finish applies deferred reloadVersion bump for overwritten B')
assertEqual(probeCtx.reloadVersionPending, false, 'reveal finish clears reloadVersionPending')

// Probing an overwritten same-path wallpaper mid-transition also defers until reveal finishes.
probeCtx.path = '/wall/b.webp'
probeCtx.displayedBackground = '/wall/b.webp'
probeCtx.currentBackground = '/wall/b.webp'
probeCtx.incomingBackground = '/tmp/next.jpg'
probeCtx.sizeProbeOut.text = '1920 1080\nsig-b-newer\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 2, 'probing overwritten same-path B mid-reveal keeps reloadVersion unchanged')
assertEqual(probeCtx.reloadVersionPending, true, 'probing overwritten same-path B mid-reveal defers bump')
probeCtx.finishReveal()
assertEqual(probeCtx.reloadVersion, 3, 'reveal finish applies deferred reloadVersion bump for overwritten same-path B')
assertEqual(probeCtx.reloadVersionPending, false, 'reveal finish clears reloadVersionPending after same-path reveal')

// Slow sizeProbe finishing after the reveal bumps reloadVersion immediately.
probeCtx.sizeProbeOut.text = '1920 1080\nsig-b-slow\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 4, 'late sizeProbe after the reveal bumps reloadVersion at once')
assertEqual(probeCtx.reloadVersionPending, false, 'late sizeProbe after the reveal leaves nothing pending')

// The other mode of a theme can have another picture at the path on screen, so a
// switch looks at that file again.
const switchCtx = {
  nativeSizes: { '/wall/a.webp': {} }, sizeQueue: [], currentBackground: '/wall/a.webp', displayedBackground: '/wall/a.webp',
  preparedBackground: '', backgroundVersion: 0, reloadVersion: 0, reloadVersionPending: false, suspended: false, painterRunning: false,
  preparedBackgroundTimer: { stop() {} }, isVideo: () => false, probeNextSize() {}
}
switchCtx.root = switchCtx
for (const name of ['requestNativeSize', 'transitionBackground'])
  require('vm').runInNewContext(backgroundQml.match(new RegExp(`  function ${name}\\([\\s\\S]*?\\n  \\}`))[0], switchCtx)
switchCtx.transitionBackground('/tmp/previous', '/tmp/next', '/wall/a.webp', false, true)
assertEqual(switchCtx.sizeQueue.includes('/wall/a.webp'), true, 'a theme switch looks again at the wallpaper path on screen')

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

JS
