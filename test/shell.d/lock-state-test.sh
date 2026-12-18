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

// Layout labels mirror default/splash/ui/Layouts.qml: layout codes uppercase,
// and disambiguated by variant only when two entries share a layout.
const layoutLabelsFn = serviceQml.match(/function layoutLabelsFor\(layout, variant\) \{[\s\S]*?\n  \}/)[0]
const setRevealFn = serviceQml.match(/function setPasswordReveal\(shown, held\) \{[\s\S]*?\n  \}/)[0]
const revealTimerBlock = serviceQml.match(/Timer \{\s*id: revealHideTimer[\s\S]*?\n  \}/)[0]
assert(
  /running:\s*root\.passwordRevealed\b/.test(revealTimerBlock) && !/!root\.passwordRevealHeld/.test(revealTimerBlock),
  'held reveal keeps a bounded hide timer instead of disabling it indefinitely'
)
const lockUiCtx = {
  authenticatingPassword: false,
  passwordRevealed: false,
  passwordRevealHeld: false,
  revealHideTimer: {
    restarts: 0,
    stops: 0,
    restart() { this.restarts += 1 },
    stop() { this.stops += 1 }
  }
}
require('vm').runInNewContext(`${layoutLabelsFn}\n${setRevealFn}`, lockUiCtx)

assertDeepEqual(lockUiCtx.layoutLabelsFor('', ''), ['US'], 'empty keyboard layout defaults to US')
assertDeepEqual(lockUiCtx.layoutLabelsFor('us,dk', ','), ['US', 'DK'], 'distinct layouts use uppercase codes')
assertDeepEqual(lockUiCtx.layoutLabelsFor('us,us', ',colemak'), ['US', 'US COLEMAK'], 'shared layout codes append their variant')

lockUiCtx.setPasswordReveal(true, false)
assertEqual(lockUiCtx.passwordRevealed, true, 'toggling reveal exposes the password')
assertEqual(lockUiCtx.passwordRevealHeld, false, 'click/Tab reveal is not held')
assertEqual(lockUiCtx.revealHideTimer.restarts, 1, 'revealing password arms the hide timer')

lockUiCtx.setPasswordReveal(true, true)
assertEqual(lockUiCtx.passwordRevealed, true, 'Alt+F8 hold reveals the password')
assertEqual(lockUiCtx.passwordRevealHeld, true, 'Alt+F8 marks reveal held')
assertEqual(lockUiCtx.revealHideTimer.restarts, 2, 'held reveal re-arms the bounded hide timer')

lockUiCtx.authenticatingPassword = true
lockUiCtx.setPasswordReveal(true, true)
assertEqual(lockUiCtx.passwordRevealed, false, 'cannot reveal password while authenticating')
assertEqual(lockUiCtx.passwordRevealHeld, false, 'cannot hold reveal while authenticating')
assertEqual(lockUiCtx.revealHideTimer.stops, 1, 'clearing reveal stops the hide timer')

// Rapid Shift+Tab presses must keep the requested layout target separate from
// stale hyprctl device queries arriving before queued switches finish.
const switchCmdFn = serviceQml.match(/function keyboardSwitchCommand\(index\) \{[\s\S]*?\n  \}/)[0]
const cycleLayoutFn = serviceQml.match(/function cycleKeyboardLayout\(\) \{[\s\S]*?\n  \}/)[0]
const queryBlock = serviceQml.match(/Process \{\s*id: keyboardQueryProc[\s\S]*?\n  \}/)[0]
const queryFinishedBody = queryBlock.match(/onStreamFinished: \{([\s\S]*?)\n      \}/)[1]
const switchProcBlock = serviceQml.match(/Process \{\s*id: keyboardSwitchProc[\s\S]*?\n  \}/)[0]
const switchExitedBody = switchProcBlock.match(/onExited: \{([\s\S]*?)\n    \}/)[1]
const KeyboardLayoutModel = requireFromRoot('shell/plugins/bar/widgets/KeyboardLayoutModel.js')

const layoutCtx = {
  locked: true,
  previewVisible: false,
  keyboardLayout: 'us,dk',
  keyboardVariant: ',',
  keyboardLayoutIndex: 0,
  pendingKeyboardLayoutIndex: -1,
  keyboardLayoutCount: 2,
  keyboardSyncNames: ['main-kb'],
  typedKeyboardName: 'main-kb',
  pendingKeyboardSwitchCmd: '',
  refreshes: 0,
  Util: { shellQuote: (s) => `'${s}'` },
  KeyboardLayoutModel,
  refreshKeyboardLayout() { this.refreshes += 1 },
  keyboardSwitchProc: { running: false, command: [] }
}
layoutCtx.root = layoutCtx
require('vm').runInNewContext(
  `${switchCmdFn}\n${cycleLayoutFn}\nfunction onQueryFinished(text) {${queryFinishedBody}}\nfunction onSwitchExited() { var command; var running = false; ${switchExitedBody}; if (running) { keyboardSwitchProc.command = command; keyboardSwitchProc.running = true } else { keyboardSwitchProc.running = false } }`,
  layoutCtx
)

layoutCtx.cycleKeyboardLayout()
assertEqual(layoutCtx.pendingKeyboardLayoutIndex, 1, 'first Shift+Tab requests layout 1')
assertEqual(layoutCtx.keyboardSwitchProc.running, true, 'first Shift+Tab launches switch command')

layoutCtx.cycleKeyboardLayout()
assertEqual(layoutCtx.pendingKeyboardLayoutIndex, 0, 'second Shift+Tab queues layout 0 while switch 1 is running')
assert(layoutCtx.pendingKeyboardSwitchCmd.includes(' 0'), 'queued command targets layout 0')

// A stale query from the first switch reports index 1 before switch 0 finishes.
layoutCtx.onQueryFinished(JSON.stringify({
  keyboards: [{ name: 'main-kb', layout: 'us,dk', variant: ',', active_layout_index: 1 }]
}))
assertEqual(layoutCtx.keyboardLayoutIndex, 1, 'confirmed index records Hyprland reply')
assertEqual(layoutCtx.pendingKeyboardLayoutIndex, 0, 'stale query does not overwrite queued target 0')

// A third Shift+Tab advances from queued target 0 to 1 rather than re-queuing 0.
layoutCtx.cycleKeyboardLayout()
assertEqual(layoutCtx.pendingKeyboardLayoutIndex, 1, 'third Shift+Tab advances from queued 0 to 1')
assert(layoutCtx.pendingKeyboardSwitchCmd.includes(' 1'), 'third Shift+Tab updates queued command to layout 1')

// Switch 1 exits -> launches queued switch 1; then final switch exits -> commits 1 and refreshes.
layoutCtx.onSwitchExited()
assertEqual(layoutCtx.keyboardSwitchProc.running, true, 'exiting first switch runs the latest queued command')
assertEqual(layoutCtx.pendingKeyboardSwitchCmd, '', 'queued command is cleared once launched')
layoutCtx.onSwitchExited()
assertEqual(layoutCtx.keyboardSwitchProc.running, false, 'switch process settles after queued switch finishes')
assertEqual(layoutCtx.keyboardLayoutIndex, 1, 'settled confirmed index matches final requested layout 1')
assertEqual(layoutCtx.pendingKeyboardLayoutIndex, -1, 'pending index clears once all switches finish')
assertEqual(layoutCtx.refreshes, 1, 'final refresh confirms settled layout with Hyprland')

// Returning to an overwritten path after switching away bumps desktop reloadVersion so
// desktop never reuses a retained Qt pixmap with stale pixels.
const backgroundQml = fs.readFileSync(path.join(root, 'shell/plugins/background/Background.qml'), 'utf8')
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
JS
