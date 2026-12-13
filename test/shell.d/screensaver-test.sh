#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The Amiga fixtures exercise process-lifecycle code (signals, pidfds, sandbox
# launches) and refuse to run in the desktop's namespaces. Re-enter this file
# in a private bubblewrap sandbox with the checkout read-only, home and runtime
# sockets masked, and the environment cleared.
if [[ -z ${OMARCHY_TEST_HOST_pid:-} ]]; then
  if ! command -v bwrap >/dev/null || ! bwrap --unshare-all --die-with-parent --ro-bind / / true 2>/dev/null; then
    skip "unprivileged bubblewrap namespaces unavailable; skipping Amiga screensaver fixtures"
    exit 0
  fi
  sandbox=(--unshare-all --die-with-parent --new-session --ro-bind / / --proc /proc --dev /dev
    --tmpfs /tmp --tmpfs /run --tmpfs /home --ro-bind "$ROOT" /tmp/work --chdir /tmp/work
    --dir /tmp/tools --clearenv --setenv PATH /tmp/tools:/usr/bin:/bin --setenv HOME /tmp
    --setenv LANG C.UTF-8 --setenv PYTHONDONTWRITEBYTECODE 1 --setenv ROOT /tmp/work --setenv OMARCHY_PATH /tmp/work)
  if node=$(command -v node); then
    sandbox+=(--ro-bind "$(readlink -f "$node")" /tmp/tools/node)
  fi
  for namespace in pid user mnt net; do
    sandbox+=(--setenv "OMARCHY_TEST_HOST_$namespace" "$(readlink "/proc/self/ns/$namespace")")
  done
  exec bwrap "${sandbox[@]}" bash /tmp/work/test/shell.d/screensaver-test.sh
fi

python3 "$ROOT/test/shell.d/fixtures/screensaver_test.py"
python3 "$ROOT/test/shell.d/fixtures/amiga_native_test.py"
python3 "$ROOT/test/shell.d/fixtures/amiga_renderer_test.py"
python3 "$ROOT/test/shell.d/fixtures/amiga_top_pack_test.py"
run_node_test <<'JS'
const fs = require('fs')
const guard = fs.readFileSync(path.join(root, 'packages/amiga-runtime/guard/Guard.qml'), 'utf8')
const vm = require('vm')
let titleHintRestarts = 0
let hintRestarts = 0
const state = {
  token: '', monitorName: '', appId: '', reason: '', dismissed: false, hintOn: 'on', hintOff: 'off',
  requestedMuted: true, audioMuted: true, audioRevision: 0, frameReady: false,
  presentationGeneration: 0, titlePendingGeneration: 0, titlePending: false, pendingAppId: '', captureFailed: false, directPresented: false,
  source: {},
  get active() { return this.token !== '' },
  motion: { ready: true }, lease: { restart() {}, stop() {} },
  captureDeadline: { restart() {}, stop() {} },
  titleHint: { restart() { titleHintRestarts++; this.running = true }, stop() { this.running = false }, running: true }, demoTitle: "",
  hint: { restart() { hintRestarts++; this.running = true }, stop() { this.running = false }, running: true }, opened() {}, closed() {},
}
vm.createContext(state)
// Extract top-level QML methods, including single-line methods.
for (const match of guard.matchAll(/^  function .*?(?:\n[\s\S]*?^  })?$/gm)) {
  if (match[0].includes('{') && match[0].includes('}')) vm.runInContext(match[0], state)
}
const owner = 'a'.repeat(32)
assertEqual(state.begin('invalid', 'TEST'), 'busy', 'invalid owner rejected')
assertEqual(state.begin(owner, 'TEST'), 'ok', 'owned guard opens')
assertEqual(state.begin('b'.repeat(32), 'TEST'), 'busy', 'second owner rejected')
assertEqual(state.present(owner, 'TEST', 'org.omarchy.amiga-screensaver.' + owner), 'ok', 'token matched presentation')
assert(!state.frameReady, 'staging keeps the black transition shield until capture is ready')
assert(state.appId === '' && state.pendingAppId.endsWith(owner), 'staging cannot replace the black shield before capture commit')
assertEqual(state.commit(owner), 'ok', 'owner binds the opaque capture over the black shield')
assert(state.pendingAppId === '' && state.appId.endsWith(owner), 'commit binds capture to the exact staged source')
assert(!state.frameReady && state.titlePending, 'presentation waits for owned ScreencopyView content')
assertEqual(state.direct(owner), 'closed', 'direct presentation needs a capture failure')
state.captureStopped()
assert(state.captureFailed && !state.frameReady, 'capture failure keeps the black shield up')
assert(JSON.parse(state.poll(owner)).captureFailed, 'capture failure is reported to the controller')
state.frameArrived(state.presentationGeneration)
assert(!state.frameReady, 'late capture content cannot reveal after a capture failure')
assertEqual(state.direct('b'.repeat(32)), 'closed', 'only the owner confirms direct presentation')
assertEqual(state.direct(owner), 'ok', 'owner confirms the fullscreen client')
assert(state.directPresented && state.frameReady, 'direct presentation reveals the fullscreen client')
state.captureFailed = false; state.directPresented = false; state.frameReady = false; state.titlePending = true
state.frameArrived(state.presentationGeneration)
assert(state.frameReady && !state.titlePending, 'owned capture content marks the presentation ready')
const titleBeforeRecovery = titleHintRestarts
const hintBeforeRecovery = hintRestarts
state.frameReady = false
state.frameArrived(state.presentationGeneration - 1)
assert(!state.frameReady, 'stale presentation generation cannot recover frameReady')
state.frameArrived(state.presentationGeneration)
assert(state.frameReady, 'capture readiness recovers when content returns after titlePending cleared')
assertEqual(titleHintRestarts, titleBeforeRecovery, 'frameReady recovery does not re-arm titleHint')
assertEqual(hintRestarts, hintBeforeRecovery, 'frameReady recovery does not re-arm audio hint')
state.requestNavigation('next')
assertEqual(JSON.parse(state.poll(owner)).navigationRevision, 1, 'Right requests one navigation revision')
assertEqual(JSON.parse(state.poll(owner)).navigationDirection, 'next', 'Right requests forward history')
state.requestAudioToggle()
assertEqual(state.audioRevision, 1, 'M requests one audio revision')
assertEqual(state.audioApplied(owner, 0, false), 'stale', 'stale audio acknowledgement rejected')
assertEqual(state.audioApplied(owner, 1, false), 'ok', 'confirmed audio state accepted')
assertEqual(state.cover(owner), 'ok', 'transition covers outputs before child cleanup')
assert(!state.requestedMuted && state.audioRevision === 1 && state.appId === '', 'transition preserves session audio and clears old capture')
state.dismiss('motion')
assertEqual(JSON.parse(state.poll(owner)).state, 'dismissed', 'classified activity dismisses')
assertEqual(state.end(owner), 'ok', 'owner releases guard')
const wrapper = fs.readFileSync(path.join(root, 'shell/plugins/services/idle/AmigaScreensaver.qml'), 'utf8')
const loads = []
const wrapperDismissals = []
const lazyState = { Loader: { Error: 3 }, guard: { item: null, status: 3, set active(value) { loads.push(value) } } }
vm.createContext(lazyState)
vm.runInContext(wrapper.match(/^  function begin[\s\S]*?^  }/m)[0], lazyState)
vm.runInContext(wrapper.match(/^  function dismiss.*$/m)[0], lazyState)
assertEqual(lazyState.begin(owner, 'TEST'), 'preparing', 'lazy dependency remains optional')
assertEqual(JSON.stringify(loads), '[false,true]', 'a previously missing native package can be retried without restarting the shell')
lazyState.guard.item = { dismiss(reason) { wrapperDismissals.push(reason) } }
lazyState.dismiss()
lazyState.dismiss('activity')
lazyState.dismiss('app-inhibit')
assertEqual(JSON.stringify(wrapperDismissals), '["locked","activity","app-inhibit"]', 'AmigaScreensaver.dismiss forwards explicit reasons and defaults to locked')
const service = fs.readFileSync(path.join(root, 'shell/plugins/services/idle/Service.qml'), 'utf8')
let clock = 10000
let dismissals = 0
const lockState = {
  Date: { now: () => clock },
  lockActive: true, lockCheckedAt: 0, lockProbeStartedAt: 0, lockStatusMaxAge: 1000,
  amigaWatching: false, amigaTouchedAt: 0, amigaWatchGrace: 5000,
  lockStatusProbe: { running: false },
  amigaScreensaver: {
    open: false,
    dismiss() { dismissals++ }, begin() { return 'ok' }, poll() { return 'active' }, present() { return 'ok' }
  }
}
lockState.root = lockState
vm.createContext(lockState)
for (const match of service.matchAll(/^  function [\s\S]*?^  }/gm)) vm.runInContext(match[0], lockState)
for (const match of service.matchAll(/^    function amiga(?:Begin|Poll|Present)\([\s\S]*?^    }/gm))
  vm.runInContext(match[0].replace(/: string/g, ''), lockState)
assertEqual(lockState.amigaBegin(owner, 'TEST'), 'locked', 'unknown startup lock state fails closed')
assert(lockState.amigaWatching, 'an Amiga request starts lock polling')
assert(lockState.lockStatusProbe.running, 'denied begin requests a fresh lock probe')
lockState.acceptLockStatus('false\n', 0, 0)
assertEqual(lockState.amigaBegin(owner, 'TEST'), 'ok', 'recent exact unlocked success permits begin')
const originalStart = lockState.lockProbeStartedAt
clock += 100
lockState.refreshLockStatus()
assertEqual(lockState.lockProbeStartedAt, originalStart, 'busy probe is never overlapped or re-aged')
for (const [output, code, status] of [['true', 0, 0], ['', 0, 0], ['false', 1, 0], ['false', 0, 1], ['false', 124, 0], ['false', 137, 1], ['Function not found.', 0, 0], ['false\ntrue', 0, 0], ['{"locked":false}', 0, 0]]) {
  lockState.lockProbeStartedAt = clock
  lockState.acceptLockStatus(output, code, status)
  assertEqual(lockState.amigaBegin(owner, 'TEST'), 'locked', `unsafe lock reply fails closed: ${JSON.stringify([output, code, status])}`)
  assertEqual(lockState.amigaPoll(owner), 'closed', 'unsafe lock state tells runtime to stop')
  assertEqual(lockState.amigaPresent(owner, 'TEST'), 'closed', 'unsafe lock state cannot present emulator')
}
lockState.lockProbeStartedAt = clock
lockState.acceptLockStatus('false', 0, 0)
const beforeExpiry = dismissals
clock += 1000
assert(!lockState.lockStatusAllowsAmiga(), 'stale unlocked status expires without a new IPC response')
assert(dismissals > beforeExpiry, 'expiry dismisses an existing guard')
lockState.acceptLockStatus('false', 0, 0)
assert(lockState.lockActive, 'late successful reply cannot renew stale authorization')
lockState.lockProbeStartedAt = clock + 1
lockState.acceptLockStatus('false', 0, 0)
assert(lockState.lockActive, 'clock rollback fails closed')
lockState.lockProbeStartedAt = clock
lockState.acceptLockStatus('false', 0, 0)
const beforeLock = dismissals
lockState.acceptLockStatus('true', 0, 0)
assert(dismissals > beforeLock && lockState.lockActive, 'observed lock immediately dismisses guard')
lockState.lockProbeStartedAt = clock
lockState.acceptLockStatus('false', 0, 0)
lockState.amigaScreensaver.open = true
clock += 10000
lockState.settleAmigaWatch()
assert(lockState.amigaWatching, 'an open guard keeps lock polling armed')
lockState.amigaScreensaver.open = false
lockState.watchAmiga()
clock += 4000
lockState.settleAmigaWatch()
assert(lockState.amigaWatching, 'a starting Amiga session keeps lock polling armed')
clock += 1000
lockState.settleAmigaWatch()
assert(!lockState.amigaWatching && lockState.lockActive, 'polling stops and authorization fails closed once Amiga goes quiet')

function extractBlockAfter(src, marker) {
  const idx = src.indexOf(marker)
  if (idx < 0) throw new Error('Missing marker: ' + marker)
  const start = src.indexOf('{', idx + marker.length)
  let depth = 1
  for (let end = start + 1; end < src.length; end++) {
    if (src[end] === '{') depth++
    else if (src[end] === '}') depth--
    if (depth === 0) return src.slice(start + 1, end)
  }
  throw new Error('Unbalanced block: ' + marker)
}

function extractTimerTrigger(src, timerId) {
  const idIdx = src.indexOf('id: ' + timerId)
  if (idIdx < 0) throw new Error('Missing timer id: ' + timerId)
  const timerStart = src.lastIndexOf('Timer {', idIdx)
  if (timerStart < 0) throw new Error('Missing Timer block for ' + timerId)
  const block = extractBlockAfter(src.slice(timerStart), 'Timer')
  const triggerIdx = block.indexOf('onTriggered:')
  if (triggerIdx < 0) throw new Error('Missing onTriggered in ' + timerId)
  const rest = block.slice(triggerIdx + 'onTriggered:'.length).trimStart()
  if (rest.startsWith('{')) return extractBlockAfter(block, 'onTriggered:')
  return rest.split('\n')[0]
}

const timerOf = () => ({
  running: false, interval: 0,
  restart() { this.running = true },
  stop() { this.running = false },
})
const dismissReasons = []
const idleState = {
  Date, console: { log() {} }, Qt: { callLater(fn) { fn() } },
  idleEnabled: true, idleTimersEnabled: true, screensaverEnabled: true, lockEnabled: true,
  screensaverTimeoutSeconds: 150, lockTimeoutSeconds: 300, screensaverDelaySeconds: 0, lockDelaySeconds: 150,
  idledThisCycle: false, screensaverStartedThisCycle: false, amigaControlKeySeen: false,
  appInhibited: false, lastEvent: '', lastEventAt: '',
  lockActive: false, lockCheckedAt: 10000, lockProbeStartedAt: 10000, lockStatusMaxAge: 1000,
  idleMonitor: { isIdle: false },
  screensaverTimer: timerOf(),
  lockTimer: timerOf(),
  screensaverLaunchGraceTimer: timerOf(),
  amigaActivityStopTimer: timerOf(),
  amigaControlKeyWindowTimer: timerOf(),
  screensaverProcess: { running: false, command: [] },
  screensaverStopProcess: { running: false },
  lockProcess: { running: false, command: [] },
  wakeProcess: { running: false, command: [] },
  amigaScreensaver: {
    open: false,
    dismiss(reason) { dismissReasons.push(reason || 'locked') },
  },
}
idleState.root = idleState
vm.createContext(idleState)
for (const match of service.matchAll(/^  function [\s\S]*?^  }/gm)) vm.runInContext(match[0], idleState)
const runGraceTriggered = vm.runInContext(`(function() { ${extractTimerTrigger(service, 'screensaverLaunchGraceTimer')} })`, idleState)
const runLockTriggered = vm.runInContext(`(function() { ${extractTimerTrigger(service, 'lockTimer')} })`, idleState)
const runActivityStopTriggered = vm.runInContext(`(function() { ${extractTimerTrigger(service, 'amigaActivityStopTimer')} })`, idleState)
const runAppInhibitedChanged = vm.runInContext(`(function() { ${extractBlockAfter(service, 'onAppInhibitedChanged:')} })`, idleState)

function startAmigaIdleCycle(inGrace) {
  dismissReasons.length = 0
  idleState.appInhibited = false
  idleState.idleEnabled = true
  idleState.idledThisCycle = true
  idleState.screensaverStartedThisCycle = true
  idleState.amigaControlKeySeen = false
  idleState.amigaScreensaver.open = true
  idleState.idleMonitor.isIdle = true
  idleState.screensaverLaunchGraceTimer.running = !!inGrace
  idleState.amigaActivityStopTimer.running = false
  idleState.amigaControlKeyWindowTimer.running = false
  idleState.screensaverProcess.running = true
  idleState.screensaverStopProcess.running = false
  idleState.lockProcess.running = false
  idleState.wakeProcess.running = false
}

// Non-control activity (e.g. media key, touchscreen) defers via one-shot timer and dismisses Amiga with "activity".
startAmigaIdleCycle(false)
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assertEqual(dismissReasons.length, 0, 'activity defers briefly while Amiga is open so classified control keys can arrive')
assert(idleState.amigaActivityStopTimer.running, 'activity arms one-shot amigaActivityStopTimer')
idleState.amigaActivityStopTimer.running = false
runActivityStopTriggered()
assertEqual(JSON.stringify(dismissReasons), '["activity"]', 'unclaimed activity dismisses open Amiga with "activity", not "locked"')
assert(!idleState.idledThisCycle, 'confirmed activity cancels the idle cycle')

// Classified controlKey arriving BEFORE idle resume keeps Amiga open and idle cycle armed.
startAmigaIdleCycle(false)
idleState.handleAmigaControlKey()
assert(idleState.amigaControlKeySeen, 'controlKey marks amigaControlKeySeen')
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assertEqual(dismissReasons.length, 0, 'controlKey before idle resume does not dismiss Amiga')
assert(!idleState.amigaActivityStopTimer.running, 'controlKey before idle resume does not arm stop timer')
assert(idleState.idledThisCycle, 'controlKey keeps the idle cycle armed')

// Classified controlKey arriving AFTER idle resume cancels pending stop timer.
startAmigaIdleCycle(false)
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assert(idleState.amigaActivityStopTimer.running, 'idle resume before controlKey arms stop timer')
idleState.handleAmigaControlKey()
assert(!idleState.amigaActivityStopTimer.running, 'late controlKey cancels pending amigaActivityStopTimer')
runActivityStopTriggered()
assertEqual(dismissReasons.length, 0, 'cancelled stop timer cannot dismiss Amiga')
assert(idleState.idledThisCycle, 'late controlKey keeps the idle cycle armed')

// Returning to idle clears amigaControlKeySeen so a later non-control activity dismisses Amiga.
idleState.idleMonitor.isIdle = true
idleState.handleIdleChanged()
assert(!idleState.amigaControlKeySeen, 'returning to idle resets amigaControlKeySeen')
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assert(idleState.amigaActivityStopTimer.running, 'subsequent activity after re-idling arms stop timer')
idleState.amigaActivityStopTimer.running = false
runActivityStopTriggered()
assertEqual(JSON.stringify(dismissReasons), '["activity"]', 'subsequent non-control activity dismisses Amiga with "activity"')

// After a controlKey makes idleMonitor active, a subsequent bound key detected
// by amigaActivityMonitor (once the 250ms control-key window expires) still
// dismisses Amiga without waiting for the long idle timeout to re-arm.
startAmigaIdleCycle(false)
idleState.handleAmigaControlKey()
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assertEqual(dismissReasons.length, 0, 'initial controlKey keeps Amiga open')
// Another control key inside the window is still ignored by amigaActivityMonitor.
idleState.handleAmigaControlKey()
idleState.handleAmigaActivityResumed()
assert(!idleState.amigaActivityStopTimer.running, 'repeat controlKey does not arm stop timer via secondary monitor')
// After the control-key window expires, a bound key (volume/brightness) dismisses Amiga.
idleState.amigaControlKeyWindowTimer.running = false
idleState.handleAmigaActivityResumed()
assert(idleState.amigaActivityStopTimer.running, 'bound key after controlKey arms stop timer via secondary monitor')
idleState.amigaActivityStopTimer.running = false
runActivityStopTriggered()
assertEqual(JSON.stringify(dismissReasons), '["activity"]', 'bound key after controlKey dismisses Amiga with "activity"')
assert(!idleState.idledThisCycle, 'bound key after controlKey cancels the idle cycle')

// Activity before Amiga finishes opening its guard stops screensaverProcess too.
startAmigaIdleCycle(false)
idleState.amigaScreensaver.open = false
idleState.screensaverProcess.running = true
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assert(!idleState.screensaverProcess.running, 'activity before guard opens stops in-flight screensaverProcess')
assert(!idleState.idledThisCycle, 'activity before guard opens cancels the idle cycle')

// ControlKey during launch grace keeps Amiga running when grace expires, and lockTimer still locks on deadline.
startAmigaIdleCycle(true)
idleState.handleAmigaControlKey()
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
idleState.screensaverLaunchGraceTimer.running = false
runGraceTriggered()
assertEqual(dismissReasons.length, 0, 'controlKey during launch grace prevents dismissal at grace expiry')
assert(!idleState.amigaActivityStopTimer.running, 'controlKey during launch grace does not arm stop timer at grace expiry')
idleState.screensaverLaunchGraceTimer.running = true
runLockTriggered()
assert(idleState.lockProcess.running, 'lockTimer inside grace still locks when activity was only an Amiga control key')
assertEqual(JSON.stringify(dismissReasons), '["locked"]', 'lockSystem dismisses Amiga with "locked"')

// Non-control activity during launch grace dismisses Amiga when grace expires, and lockTimer inside grace does not lock returning user.
startAmigaIdleCycle(true)
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
idleState.screensaverLaunchGraceTimer.running = false
runGraceTriggered()
assert(idleState.amigaActivityStopTimer.running, 'non-control activity during launch grace arms stop timer at grace expiry')
idleState.amigaActivityStopTimer.running = false
runActivityStopTriggered()
assertEqual(JSON.stringify(dismissReasons), '["activity"]', 'non-control activity during grace dismisses Amiga with "activity"')

startAmigaIdleCycle(true)
idleState.idleMonitor.isIdle = false
runLockTriggered()
assert(!idleState.lockProcess.running, 'lockTimer inside grace does not lock a user who returned via non-control input')
assertEqual(JSON.stringify(dismissReasons), '["activity"]', 'lockTimer inside grace dismisses Amiga with "activity"')

// App inhibit dismisses an open Amiga guard with "app-inhibit".
startAmigaIdleCycle(false)
idleState.appInhibited = true
runAppInhibitedChanged()
assertEqual(JSON.stringify(dismissReasons), '["app-inhibit"]', 'app inhibit dismisses open Amiga with "app-inhibit"')
assert(!idleState.idledThisCycle, 'app inhibit cancels the idle cycle')

// Native text screensaver (Amiga closed) still stops immediately without using amigaActivityStopTimer.
startAmigaIdleCycle(false)
idleState.amigaScreensaver.open = false
idleState.idleMonitor.isIdle = false
idleState.handleIdleChanged()
assert(!idleState.amigaActivityStopTimer.running, 'native screensaver does not defer via amigaActivityStopTimer')
assertEqual(dismissReasons.length, 0, 'native screensaver does not touch amigaScreensaver')
assert(idleState.screensaverStopProcess.running, 'native screensaver stops immediately on activity')
assert(!idleState.idledThisCycle, 'native screensaver cancels idle cycle on activity')
JS

pass "screensaver selection and owned FS-UAE runtime"
