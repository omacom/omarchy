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
  incomingBackground: '',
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

// Same-path animated switch (e.g. light/dark mode replacing the displayed file): never share stale base cache mid-reveal.
bgCtx.incomingBackground = '/tmp/next.jpg'
assertEqual(lockCtx.desktopStillEntry(dp1), null, 'same-path animated transition does not claim stale desktop cache while incoming reveal is active')
bgCtx.incomingBackground = ''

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
// neither desktop nor lock reuses a retained Qt pixmap with stale pixels — but defers
// the bump while base still shows the outgoing wallpaper so base never flashes transparent.
const sizeProbeBlock = backgroundQml.match(/Process \{\s*id: sizeProbe[\s\S]*?\n  \}/)[0]
const sizeProbeExited = sizeProbeBlock.match(/onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
const revealAnimBlock = backgroundQml.match(/NumberAnimation \{\s*id: revealAnimation[\s\S]*?\n  \}/)[0]
const revealFinished = revealAnimBlock.match(/onFinished: \{([\s\S]*?)\n    \}/)[1]
const probeCtx = {
  path: '/wall/a.webp',
  displayedBackground: '/wall/a.webp',
  currentBackground: '/wall/a.webp',
  incomingBackground: '',
  finishingTransition: false,
  nativeSizes: {},
  seenPathSignatures: {},
  reloadVersion: 0,
  reloadVersionPending: false,
  revealProgress: 1,
  sizeQueue: ['/wall/a.webp'],
  sizeProbeOut: { text: '' },
  isVideo: (p) => /\.mp4$/.test(p),
  probeNextSize() {},
  maybeFinishTransition() {},
  Qt: { callLater(fn) { fn() } }
}
probeCtx.root = probeCtx
probeCtx.sizeProbe = probeCtx
require('vm').runInNewContext(`function runExited(exitCode) {${sizeProbeExited}}\nfunction runRevealFinished() {${revealFinished}}`, probeCtx)
probeCtx.sizeProbeOut.text = '1920 1080\nsig-1\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 0, 'first sizeProbe of A keeps reloadVersion 0')
probeCtx.nativeSizes = {} // pruned after switching away to B
probeCtx.sizeProbeOut.text = '1920 1080\nsig-2\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 1, 're-probing overwritten displayed A when idle bumps desktop reloadVersion immediately')

// Probing an updated incoming wallpaper B while base displays outgoing A defers reloadVersion until reveal finishes.
probeCtx.path = '/wall/b.webp'
probeCtx.displayedBackground = '/wall/a.webp'
probeCtx.currentBackground = '/wall/b.webp'
probeCtx.incomingBackground = '/wall/b.webp'
probeCtx.finishingTransition = false
probeCtx.seenPathSignatures['/wall/b.webp'] = 'sig-b-old'
probeCtx.sizeProbeOut.text = '1920 1080\nsig-b-new\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 1, 'probing overwritten incoming B does not bump reloadVersion while base still displays A')
assertEqual(probeCtx.reloadVersionPending, true, 'probing overwritten incoming B marks reloadVersionPending')
probeCtx.runRevealFinished()
assertEqual(probeCtx.displayedBackground, '/wall/b.webp', 'reveal finish commits displayedBackground to B')
assertEqual(probeCtx.reloadVersion, 2, 'reveal finish applies deferred reloadVersion bump for overwritten B')
assertEqual(probeCtx.reloadVersionPending, false, 'reveal finish clears reloadVersionPending')

// Probing an overwritten same-path wallpaper mid-transition also defers until reveal finishes.
probeCtx.path = '/wall/b.webp'
probeCtx.displayedBackground = '/wall/b.webp'
probeCtx.currentBackground = '/wall/b.webp'
probeCtx.incomingBackground = '/tmp/next.jpg'
probeCtx.finishingTransition = false
probeCtx.sizeProbeOut.text = '1920 1080\nsig-b-newer\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 2, 'probing overwritten same-path B mid-reveal keeps base reloadVersion unchanged')
assertEqual(probeCtx.reloadVersionPending, true, 'probing overwritten same-path B mid-reveal defers bump')
probeCtx.runRevealFinished()
assertEqual(probeCtx.reloadVersion, 3, 'reveal finish applies deferred reloadVersion bump for overwritten same-path B')
assertEqual(probeCtx.reloadVersionPending, false, 'reveal finish clears reloadVersionPending after same-path reveal')

// Slow sizeProbe finishing after revealAnimation commits (finishingTransition=true) bumps reloadVersion immediately.
probeCtx.path = '/wall/b.webp'
probeCtx.displayedBackground = '/wall/b.webp'
probeCtx.incomingBackground = '/tmp/next.jpg'
probeCtx.finishingTransition = true
probeCtx.sizeProbeOut.text = '1920 1080\nsig-b-slow\n'
probeCtx.runExited(0)
assertEqual(probeCtx.reloadVersion, 4, 'late sizeProbe during finishingTransition bumps reloadVersion before base decodes')
assertEqual(probeCtx.reloadVersionPending, false, 'late sizeProbe during finishingTransition clears reloadVersionPending')
probeCtx.incomingBackground = ''
probeCtx.finishingTransition = false

// The other mode of a theme can have another picture at the path on screen, so a
// switch looks at that file again.
const switchCtx = {
  nativeSizes: { '/wall/a.webp': {} }, sizeQueue: [], currentBackground: '/wall/a.webp', displayedBackground: '/wall/a.webp',
  preparedBackground: '', backgroundVersion: 0, suspended: false, isVideo: () => false, probeNextSize() {}
}
for (const name of ['preparedBackgroundTimer', 'revealAnimation', 'revealGraceTimer']) switchCtx[name] = { stop() {} }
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

// Lockscreen OSK (LockOsk.qml + LockView.qml integration)
{
  const fs = require('fs')
  const read = (file) => fs.readFileSync(path.join(root, file), 'utf8')
  const lockOsk = read('shell/plugins/lock/LockOsk.qml')
  const lockView = read('shell/plugins/lock/LockView.qml')
  const shellCatalog = JSON.parse(read('default/i18n/en/shell.json'))

  // 1. RTL layout mirroring is disabled so fixed key order never reverses.
  const mirrorEnabled = /\n  LayoutMirroring\.enabled: ([^\n]+)/.exec(lockOsk)[1]
  const mirrorInherit = /\n  LayoutMirroring\.childrenInherit: ([^\n]+)/.exec(lockOsk)[1]
  assertEqual(new Function(`return ${mirrorEnabled}`)(), false, 'LockOsk disables RTL LayoutMirroring')
  assertEqual(new Function(`return ${mirrorInherit}`)(), true, 'LockOsk propagates LTR mirroring to key rows')

  // 2. Non-typing device filtering (buttons, vendor hotkeys, HID/BT consumer controls).
  const nonKbExpr = /readonly property var nonKeyboardPattern: ([^\n]+)/.exec(lockOsk)[1]
  const nonKeyboardPattern = new Function(`return ${nonKbExpr}`)()
  const isRealBody = /function isRealKeyboardName\(name\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  const isRealKeyboardName = new Function('name', 'nonKeyboardPattern', isRealBody)

  for (const name of [
    'gpio-keys',
    'pm8941_pwrkey',
    'pm8941_resin',
    'intel-hid-events',
    'dell-wmi-hotkeys',
    'wireless-radio-control',
    'xiaomi-pad-6-headset-jack',
    'sony-wh-1000xm5-(avrcp)',
    'bluetooth-headset-consumer-control',
    'logitech-consumer-control',
    'ydotoold-virtual-device',
    'hl-virtual-keyboard',
    'power-button',
    'sleep-button',
    'lid-switch',
    'video-bus',
    '',
  ]) {
    assert(!isRealKeyboardName(name, nonKeyboardPattern), `ignores non-keyboard device ${JSON.stringify(name)}`)
  }

  for (const name of ['bubble-pro-keyboard', 'at-translated-set-2-keyboard', 'usb-hid-keyboard']) {
    assert(isRealKeyboardName(name, nonKeyboardPattern), `recognizes physical keyboard ${JSON.stringify(name)}`)
  }

  // 3. applyKeyboardList rejects malformed/empty payloads and updates state on valid ones.
  const applyBody = /function applyKeyboardList\(raw\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  const retryTimer = { interval: 0, starts: 0, stops: 0, stop() { this.stops++ }, restart() { this.starts++ } }
  const applyList = (state, raw) =>
    new Function('root', 'isRealKeyboardName', 'probeRetryTimer', 'raw', applyBody)(
      state,
      (n) => isRealKeyboardName(n, nonKeyboardPattern),
      retryTimer,
      raw
    )

  let stops = 0
  const state = {
    hasPhysicalKeyboard: true,
    probeFailed: false,
    probeRetries: 2,
    oskOpen: false,
    lockActive: true,
    stopRepeat() { stops++ },
  }
  assertEqual(applyList(state, ''), false, 'rejects empty stdout from hyprctl')
  assertEqual(applyList(state, 'not json'), false, 'rejects non-JSON stdout from hyprctl')
  assertEqual(applyList(state, '{}'), false, 'rejects JSON without keyboards array')
  assertEqual(state.hasPhysicalKeyboard, true, 'failed parse leaves hasPhysicalKeyboard unchanged')

  assertEqual(applyList(state, JSON.stringify({
    keyboards: [
      { name: 'gpio-keys' },
      { name: 'intel-hid-events' },
      { name: 'sony-wh-1000xm5-(avrcp)' },
      { name: 'ydotoold-virtual-device' },
    ],
  })), true, 'accepts valid keyboards JSON')
  assertEqual(state.probeRetries, 0, 'valid probe resets retry counter')
  assertEqual(state.hasPhysicalKeyboard, false, 'marks keyboard absent when only virtual/button/AVRCP devices exist')
  assertEqual(state.oskOpen, true, 'opens lockscreen OSK when no physical keyboard is connected and lock is active')

  assertEqual(applyList(state, JSON.stringify({
    keyboards: [
      { name: 'gpio-keys' },
      { name: 'bubble-pro-keyboard' },
    ],
  })), true, 'accepts valid connect event JSON')
  assertEqual(state.hasPhysicalKeyboard, true, 'detects newly connected physical keyboard')
  assertEqual(state.oskOpen, false, 'hides lockscreen OSK when a physical keyboard connects')
  assertEqual(stops, 1, 'stops repeat timers when a physical keyboard connects')

  state.lockActive = false
  applyList(state, JSON.stringify({ keyboards: [{ name: 'gpio-keys' }] }))
  assertEqual(state.hasPhysicalKeyboard, false, 'updates keyboard presence while inactive')
  assertEqual(state.oskOpen, false, 'does not pop open lockscreen OSK while lockActive is false')

  // 4. Probe queueing on hotplug, timeout, retry backoff, and fail-open availability.
  const availableExpr = /readonly property bool available: ([^\n]+)/.exec(lockOsk)[1]
  const evalAvailable = new Function('hasPhysicalKeyboard', 'probeFailed', `return ${availableExpr}`)
  assertEqual(evalAvailable(true, false), false, 'OSK stays hidden with physical keyboard and healthy probe')
  assertEqual(evalAvailable(false, false), true, 'OSK is available without a physical keyboard')
  assertEqual(evalAvailable(true, true), true, 'OSK becomes available after repeated probe failures')

  const retryBody = /function scheduleProbeRetry\(\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  const retryState = { lockActive: true, probeRetries: 0, probeFailed: false }
  const runRetry = () => new Function('root', 'probeRetryTimer', 'Math', retryBody)(retryState, retryTimer, Math)
  retryTimer.starts = 0
  for (let i = 0; i < 5; i++) runRetry()
  assertEqual(retryTimer.starts, 5, 'schedules up to 5 probe retries with backoff')
  assertEqual(retryTimer.interval, 4000, 'caps retry backoff at 4000ms')
  assertEqual(retryState.probeFailed, false, 'keeps probeFailed false while retries remain')
  runRetry()
  assertEqual(retryState.probeFailed, true, 'sets probeFailed true once retries are exhausted')

  const probeBody = /function probeKeyboards\(\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  let probeStarts = 0
  let probeRunning = false
  let timeoutRestarts = 0
  const proc = {
    get running() { return probeRunning },
    set running(v) { if (v) probeStarts++; probeRunning = v },
  }
  const probeRoot = { probePending: false, _probeStdout: 'old' }
  const timeoutTimer = { restart() { timeoutRestarts++ } }
  const runProbe = () => new Function('root', 'keyboardProbeProc', 'probeTimeoutTimer', probeBody)(probeRoot, proc, timeoutTimer)
  runProbe()
  assertEqual(probeStarts, 1, 'probeKeyboards starts keyboardProbeProc when idle')
  assertEqual(timeoutRestarts, 1, 'probeKeyboards arms timeout timer when starting probe')
  assertEqual(probeRoot._probeStdout, '', 'probeKeyboards clears previous stdout buffer')
  assertEqual(probeRoot.probePending, false, 'probeKeyboards clears probePending when starting')
  runProbe()
  assertEqual(probeStarts, 1, 'probeKeyboards does not restart an already-running probe')
  assertEqual(probeRoot.probePending, true, 'probeKeyboards queues a re-probe when a device event arrives mid-probe')

  // 5. Key rows, accented character page, i18n keys, and keyMouse gating.
  const rowsExpr = /readonly property var rows: (\[[\s\S]*?\n  \])/.exec(lockOsk)[1]
  const accentRowsExpr = /readonly property var accentRows: (\[[\s\S]*?\n  \])/.exec(lockOsk)[1]
  const rows = new Function(`return ${rowsExpr}`)()
  const accentRows = new Function(`return ${accentRowsExpr}`)()

  const accentChars = accentRows.flat().filter((k) => k.type === 'char')
  assert(accentChars.some((k) => k.lower === 'é' && k.upper === 'É'), 'accent page provides é / É')
  assert(accentChars.some((k) => k.lower === 'ç' && k.upper === 'Ç'), 'accent page provides ç / Ç')
  assert(accentChars.some((k) => k.lower === 'ñ' && k.upper === 'Ñ'), 'accent page provides ñ / Ñ')
  assert(accentChars.some((k) => k.lower === 'ü' && k.upper === 'Ü'), 'accent page provides ü / Ü')
  assert(accentChars.some((k) => k.lower === 'ß'), 'accent page provides ß')

  const labelKeys = [...rows.flat(), ...accentRows.flat()].map((k) => k.labelKey).filter(Boolean)
  assert(labelKeys.length > 0, 'action keys use catalog labelKey entries')
  for (const key of labelKeys) {
    assert(Object.prototype.hasOwnProperty.call(shellCatalog, key), `shell.json contains ${key}`)
  }

  const keyLabelBody = /function keyLabel\(def\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  const i18nMock = { I18n: { t: (k) => `t:${k}` } }
  const evalKeyLabel = (stateObj, def) => new Function('root', 'Commons', 'def', keyLabelBody)(stateObj, i18nMock, def)
  assertEqual(evalKeyLabel({ accentsMode: false, upper: false, shiftActive: false }, { labelKey: 'lock.oskClear' }), 't:lock.oskClear',
    'keyLabel resolves lock.oskClear via I18n.t')
  assertEqual(evalKeyLabel({ accentsMode: false, upper: false, shiftActive: false }, { labelKey: 'lock.oskShift', prefix: '⇧ ' }), '⇧ t:lock.oskShift',
    'keyLabel prepends prefix to translated lock.oskShift')
  assertEqual(evalKeyLabel({ accentsMode: false, upper: false, shiftActive: false }, { type: 'page' }), 'ÀÉ',
    'page toggle shows ÀÉ on main layout')
  assertEqual(evalKeyLabel({ accentsMode: true, upper: false, shiftActive: false }, { type: 'page' }), 'ABC',
    'page toggle shows ABC on accent layout')

  const pressKeyBody = /function pressKey\(def\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  const startRepeatBody = /function startRepeat\(def\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
  const keyMouseBlock = /MouseArea \{\s*id: keyMouse\n([\s\S]*?)\n              \}/.exec(lockOsk)[1]
  const keyMouseEnabledExpr = /^\s*enabled: ([^\n]+)/m.exec(keyMouseBlock)[1]
  const evalKeyEnabled = new Function('root', 'keyRect', `return ${keyMouseEnabledExpr}`)

  assertEqual(evalKeyEnabled({ lockActive: false }, { isClose: false }), false,
    'disables typing keys while PAM check is running or input is disabled')
  assertEqual(evalKeyEnabled({ lockActive: false }, { isClose: true }), true,
    'keeps close key enabled while lockActive is false')
  assertEqual(evalKeyEnabled({ lockActive: true }, { isClose: false }), true,
    'enables typing keys while lockActive is true')

  const oskEvents = []
  const oskState = {
    lockActive: false,
    oskOpen: true,
    accentsMode: false,
    shiftActive: false,
    capsActive: false,
    upper: false,
    repeatDef: null,
    typeText(ch) { oskEvents.push(['type', ch]) },
    backspace() { oskEvents.push(['backspace']) },
    clearAll() { oskEvents.push(['clear']) },
    submit() { oskEvents.push(['submit']) },
    stopRepeat() { this.repeatDef = null; oskEvents.push(['stopRepeat']) },
  }
  const pressKey = (def) => new Function('root', 'def', pressKeyBody)(oskState, def)
  let repeatTimerStarts = 0
  const repeatTimer = { start() { repeatTimerStarts++ } }
  const startRepeat = (def) => new Function('root', 'repeatDelayTimer', 'def', startRepeatBody)(oskState, repeatTimer, def)

  pressKey({ lower: 'a', upper: 'A', type: 'char' })
  pressKey({ type: 'backspace', repeat: true })
  pressKey({ type: 'clear' })
  pressKey({ type: 'space', repeat: true })
  pressKey({ type: 'enter' })
  pressKey({ type: 'page' })
  startRepeat({ type: 'backspace', repeat: true })
  assertDeepEqual(oskEvents.filter((e) => e[0] !== 'stopRepeat'), [],
    'LockOsk ignores typing, backspace, clear, space, and enter while lockActive is false')
  assertEqual(oskState.accentsMode, false, 'LockOsk ignores page switch while lockActive is false')
  assertEqual(repeatTimerStarts, 0, 'LockOsk does not start key repeat while lockActive is false')

  pressKey({ type: 'close' })
  assertEqual(oskState.oskOpen, false, 'LockOsk close key still hides the keyboard while lockActive is false')

  oskState.oskOpen = true
  oskState.lockActive = true
  oskEvents.length = 0
  pressKey({ type: 'page' })
  assertEqual(oskState.accentsMode, true, 'page key switches to extended accent layout')
  pressKey({ lower: 'é', upper: 'É', type: 'char' })
  pressKey({ type: 'mod', mod: 'shift' })
  oskState.upper = true
  pressKey({ lower: 'é', upper: 'É', type: 'char' })
  oskState.upper = false
  pressKey({ type: 'backspace', repeat: true })
  pressKey({ type: 'space', repeat: true })
  pressKey({ type: 'clear' })
  pressKey({ type: 'enter' })
  startRepeat({ type: 'backspace', repeat: true })
  assertDeepEqual(
    oskEvents.filter((e) => e[0] !== 'stopRepeat'),
    [['type', 'é'], ['type', 'É'], ['backspace'], ['type', ' '], ['clear'], ['submit']],
    'LockOsk emits accented chars, shifted accented chars, backspace, space, clear, and submit'
  )
  assertEqual(repeatTimerStarts, 1, 'LockOsk starts key repeat while lockActive is true')

  // 6. LockView bottomClearance (including fingerprintUnavailableNotice) and LockOsk instance handlers.
  const noticeReserveExpr = /readonly property int noticeReserve: ([^\n]+)/.exec(lockView)[1]
  const evalNoticeReserve = new Function('root', `return ${noticeReserveExpr}`)
  const bottomClearanceExpr = /readonly property int bottomClearance: ([^\n]+)/.exec(lockView)[1]
  const evalClearance = new Function('lockOsk', 'noticeReserve', `return ${bottomClearanceExpr}`)
  assertEqual(evalNoticeReserve({ fingerprintConfigured: false, fingerprintUnavailable: false }), 0,
    'noticeReserve is 0 without unavailable fingerprint reader')
  assertEqual(evalNoticeReserve({ fingerprintConfigured: true, fingerprintUnavailable: true }), 56,
    'noticeReserve leaves room for fingerprintUnavailableNotice above the keyboard')
  assertEqual(evalClearance({ active: false, panelHeight: 320 }, 0), 64,
    'LockView keeps default bottom clearance when lockscreen OSK is hidden')
  assertEqual(evalClearance({ active: true, panelHeight: 320 }, 0), 344,
    'LockView lifts bottom clearance above the active lockscreen OSK')
  assertEqual(evalClearance({ active: true, panelHeight: 320 }, 56), 400,
    'LockView lifts password field and fingerprintUnavailableNotice above the active OSK')

  const lockOskInstanceMatch = /\n    LockOsk \{([\s\S]*?)\n    \}/.exec(lockView)
  assert(lockOskInstanceMatch, 'LockView instantiates LockOsk inside the lock view')
  const lockOskInstance = lockOskInstanceMatch[1]

  const lockActiveExpr = /^\s*lockActive: ([^\n]+)/m.exec(lockOskInstance)[1]
  const evalLockActive = new Function('root', `return ${lockActiveExpr}`)
  assertEqual(evalLockActive({ inputEnabled: true, authenticatingPassword: false }), true,
    'LockView activates LockOsk when input is enabled and not authenticating')
  assertEqual(evalLockActive({ inputEnabled: true, authenticatingPassword: true }), false,
    'LockView deactivates LockOsk during password authentication')
  assertEqual(evalLockActive({ inputEnabled: false, authenticatingPassword: false }), false,
    'LockView deactivates LockOsk when input is disabled')

  const extractHandler = (name) => {
    const m = new RegExp(`\\n      ${name}: (?:function\\(([^)]*)\\) )?\\{([\\s\\S]*?)\\n      \\}`).exec(lockOskInstance)
    assert(m, `LockOsk instance handles ${name}`)
    return { args: m[1] ? m[1].split(',').map((s) => s.trim()) : [], body: m[2] }
  }
  const makeLockViewRoot = (overrides = {}) => ({
    inputEnabled: true,
    authenticatingPassword: false,
    passwordText: 'ab',
    failureMessage: 'Wrong password',
    wakes: 0,
    failuresCleared: 0,
    submitted: [],
    wakeRequested() { this.wakes++ },
    clearFailureRequested() { this.failuresCleared++; this.failureMessage = '' },
    passwordTextEdited(v) { this.passwordText = v },
    submitPassword(v) { this.submitted.push(v) },
    ...overrides,
  })
  const callHandler = (name, rootObj, ...vals) => {
    const h = extractHandler(name)
    new Function('root', ...h.args, h.body)(rootObj, ...vals)
  }

  const activeRoot = makeLockViewRoot()
  callHandler('onTypeText', activeRoot, 'é')
  assertEqual(activeRoot.passwordText, 'abé', 'onTypeText appends typed accented character to passwordText')
  assertEqual(activeRoot.wakes, 1, 'onTypeText wakes the lock screen')
  assertEqual(activeRoot.failuresCleared, 1, 'onTypeText clears an existing authentication failure message')
  assertEqual(activeRoot.failureMessage, '', 'onTypeText resets failureMessage')

  callHandler('onBackspace', activeRoot)
  assertEqual(activeRoot.passwordText, 'ab', 'onBackspace deletes the last character')

  callHandler('onSubmit', activeRoot)
  assertEqual(activeRoot.passwordText, '', 'onSubmit clears passwordText')
  assertDeepEqual(activeRoot.submitted, ['ab'], 'onSubmit submits the entered password')

  callHandler('onSubmit', activeRoot)
  assertDeepEqual(activeRoot.submitted, ['ab'], 'onSubmit ignores an empty password')

  activeRoot.passwordText = 'xyz'
  callHandler('onClearAll', activeRoot)
  assertEqual(activeRoot.passwordText, '', 'onClearAll clears the entered password')

  for (const blocked of [
    { inputEnabled: true, authenticatingPassword: true },
    { inputEnabled: false, authenticatingPassword: false },
  ]) {
    const r = makeLockViewRoot(blocked)
    callHandler('onTypeText', r, 'z')
    callHandler('onBackspace', r)
    callHandler('onClearAll', r)
    callHandler('onSubmit', r)
    assertEqual(r.passwordText, 'ab', `blocked LockView ignores touch keys (${JSON.stringify(blocked)})`)
    assertEqual(r.failuresCleared, 0, `blocked LockView does not clear failureMessage (${JSON.stringify(blocked)})`)
    assertEqual(r.wakes, 0, `blocked LockView does not wake on blocked keys (${JSON.stringify(blocked)})`)
    assertDeepEqual(r.submitted, [], `blocked LockView does not submit password (${JSON.stringify(blocked)})`)
  }

  const procCommands = [...lockOsk.matchAll(/\bcommand:\s*(\[[\s\S]*?\])/g)].map((m) => new Function(`return ${m[1]}`)())
  assertDeepEqual(procCommands, [['hyprctl', '-j', 'devices']],
    'LockOsk only invokes hyprctl to detect physical keyboards (emits text in-process with no ydotool or uinput)')
}
JS
