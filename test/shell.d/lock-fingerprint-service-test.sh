#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Exercise the real service handlers without PAM or a compositor. In particular,
# the wake must not depend on a LockView key or pointer handler being invoked.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const qml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')
function bodyAfter(source, marker) {
  const start = source.indexOf(marker)
  if (start < 0) throw new Error('Missing ' + marker)
  const open = source.indexOf('{', start)
  let depth = 1, end = open + 1
  for (; depth && end < source.length; end++) {
    if (source[end] === '{') depth++
    if (source[end] === '}') depth--
  }
  return source.slice(open + 1, end - 1)
}
function timer() {
  return { running: false, interval: 0, restarts: 0,
    restart() { this.running = true; this.restarts++ },
    stop() { this.running = false } }
}
const monitor = qml.slice(qml.indexOf('id: lockIdleMonitor'))
const inputChanged = bodyAfter(monitor, 'onIsIdleChanged:')
const blankTimer = qml.slice(qml.indexOf('id: idleBlankTimer'))
const blank = bodyAfter(blankTimer, 'onTriggered:')
const state = {
  Date, Math, FingerprintModel: requireFromRoot('shell/plugins/lock/FingerprintModel.js'),
  lockRequested: true, authenticatingPassword: false, fingerprintConfigured: true,
  fingerprintAuthenticating: false, fingerprintPaused: false, fingerprintSleptWhilePaused: false,
  fingerprintScanning: false, fingerprintRejected: false, fingerprintHoldsDisplay: false,
  fingerprintRetryDueMs: Date.now() - 1000, fingerprintRetryBackoffMs: 250,
  fingerprintLastNudgeMs: 0, fingerprintLastSettleMs: 0, wokeAtMs: 0,
  fingerprintRetryTimer: timer(), fingerprintResumeTimer: timer(),
  fingerprintScanTimer: timer(), fingerprintRejectTimer: timer(), idleBlankTimer: timer(),
  wakeProcess: { running: false }, resumeWakeProcess: { running: false }, blankProcess: { running: false }, fingerprintPam: { active: false },
  isIdle: true
}
state.root = state
state.lockIdleMonitor = {
  get enabled() { return vm.runInContext(monitor.match(/enabled: ([^\n]+)/)[1], context) },
  get isIdle() { return state.isIdle }
}
state.idleBlankTimer.idleMs = Number(blankTimer.match(/idleMs: (\d+)/)[1])
state.idleBlankTimer.resumeMs = Number(blankTimer.match(/resumeMs: (\d+)/)[1])
state.resumeMs = state.idleBlankTimer.resumeMs
const context = vm.createContext(state)
for (const name of ['armBlankTimer', 'armFingerprintRetry', 'clearFingerprintScan', 'clearFingerprintReject', 'pauseFingerprint', 'resumeFingerprint', 'nudgeFingerprint', 'runWake', 'wakeForInput', 'runBlank']) {
  const marker = 'function ' + name + '('
  const start = qml.indexOf(marker)
  const signature = qml.slice(start, qml.indexOf('{', start))
  vm.runInContext(signature + '{' + bodyAfter(qml, marker) + '}', context)
}
function fireBlankTimer() {
  state.idleBlankTimer.running = false
  state.armedAt = state.idleBlankTimer.armedAt
  state.interval = state.idleBlankTimer.interval
  vm.runInContext('(function() {' + blank + '})()', context)
}
function input(idle) {
  state.isIdle = idle
  vm.runInContext('(function() {' + inputChanged + '})()', context)
}

state.armBlankTimer()
fireBlankTimer()
assert(state.fingerprintPaused && state.blankProcess.running, 'the countdown blanks and pauses retries once input is idle')
input(false)
assert(!state.fingerprintPaused && state.wakeProcess.running, 'compositor-only input wakes the paused reader')
assert(state.fingerprintRetryTimer.running && state.fingerprintRetryTimer.interval === 250, 'compositor-only wake schedules the existing 250 ms retry')
assertEqual(state.idleBlankTimer.interval, state.idleBlankTimer.idleMs, 'compositor-only wake arms the normal blank countdown')

const retries = state.fingerprintRetryTimer.restarts
state.wakeProcess.running = false
input(true)
input(false)
assertEqual(state.fingerprintRetryTimer.restarts, retries, 'input while lit adds no fingerprint attempts')
assert(!state.wakeProcess.running, 'input while lit issues no redundant wake command')

state.blankProcess.running = false
fireBlankTimer()
assert(!state.fingerprintPaused && !state.blankProcess.running, 'the countdown does not blank while input is still active')
assert(!state.idleBlankTimer.running, 'a deferred blank leaves the countdown stopped')
input(true)
assert(state.fingerprintPaused && state.blankProcess.running, 'the idle monitor blanks once the quiet window ends')

state.idleBlankTimer.running = false
state.armBlankTimer(state.resumeMs)
state.idleBlankTimer.armedAt = Date.now() - (state.resumeMs - 1000)
state.wakeProcess.running = false
input(false)
assert(state.wakeProcess.running, 'input during the post-resume window wakes the reader')
assertEqual(state.idleBlankTimer.interval, state.idleBlankTimer.idleMs, 'input near the end of the post-resume window does not restart the longer window')

// A wake starts some forty processes, and typing a password asks for one per
// key. Drive the lock surface's own handler, on a clock of the test's own.
const surfaceInput = qml.match(/onWakeRequested: ([^\n]+)/)[1]
const idleMs = state.idleBlankTimer.idleMs
let nowMs = Date.now()
state.Date = { now: () => nowMs }
function keyAfter(ms) {
  nowMs += ms
  state.wakeProcess.running = false
  vm.runInContext(surfaceInput, context)
  return state.wakeProcess.running
}
state.blankProcess.running = false
state.runWake()
assert(keyAfter(100), 'the first key wakes even right after a wake it did not ask for, such as a resume')
state.armFingerprintRetry(4000)
assert(!keyAfter(idleMs / 2), 'the keys after it start no further wakes')
assertEqual(state.idleBlankTimer.armedAt, nowMs, 'a key that starts no wake still postpones the blank')
assertEqual(state.fingerprintRetryTimer.interval, 250, 'and still hurries the reader on')
assert(keyAfter(idleMs / 2), 'typing on wakes again every few seconds')
assert(keyAfter(-3600000), 'a clock stepped back does not hold the wakes off')
state.runBlank()
assert(keyAfter(100) && keyAfter(100), 'keys wake for as long as the blank is still running')
state.blankProcess.running = false
keyAfter(100)
state.runBlank()
state.blankProcess.running = false
assert(keyAfter(100) && !state.fingerprintPaused, 'a key right after a blank wakes the displays and the reader')
state.Date = Date

state.idleBlankTimer.stop()
input(true)
state.lockRequested = false
state.pauseFingerprint()
state.wakeProcess.running = false
input(false)
assert(state.fingerprintPaused && !state.wakeProcess.running, 'input after unlocking cannot resume fingerprint')
assert(!state.lockIdleMonitor.enabled, 'the input monitor is disabled outside the lock')

// The lock a suspend asks for can blank before that suspend begins, so the
// request that starts the lock watches for the sleep too.
let locked = false, watches = 0
const ipc = { root: {
  passwordPamConfigured: true, currentlyLocked: () => locked,
  beginLock() { locked = true; return true }, noteSleepRequested() { if (locked) watches++ } } }
const lockIpc = () => vm.runInNewContext('(function() {' + bodyAfter(qml, 'function lock(): string') + '})()', ipc)
assertEqual(lockIpc(), 'ok', 'a lock request locks')
assertEqual(watches, 1, 'the request that starts the lock watches for a sleep')
lockIpc()
assertEqual(watches, 2, 'a request while locked watches for a sleep')
JS

# Exercise the real PAM message and idle-blank handlers from Service.qml:
# PamContext.messageIsError and IdleMonitor.isIdle are read-only in QML, so
# offscreen fixtures cannot drive them directly. Runs before require_quickshell
# so non-compositor environments still verify these pure-Node assertions.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')

function blockAfter(source, marker) {
  const start = source.indexOf(marker)
  if (start < 0) throw new Error('Missing ' + marker)
  const open = source.indexOf('{', start)
  let depth = 1
  for (let end = open + 1; end < source.length; end++) {
    if (source[end] === '{') depth++
    else if (source[end] === '}') depth--
    if (depth === 0) return source.slice(open + 1, end)
  }
  throw new Error('Unterminated block for ' + marker)
}

function fnSource(name) {
  const marker = 'function ' + name + '('
  const start = serviceQml.indexOf(marker)
  if (start < 0) throw new Error('Missing ' + marker)
  const open = serviceQml.indexOf('{', start)
  return serviceQml.slice(start, open) + '{' + blockAfter(serviceQml, marker) + '}'
}

function makeTimer() {
  return {
    running: false,
    restarts: 0,
    restart() { this.running = true; this.restarts += 1 },
    stop() { this.running = false }
  }
}

const fpPamBlock = serviceQml.match(/PamContext \{\s*id: fingerprintPam[\s\S]*?\n  \}/)[0]
const onPamMessageBody = blockAfter(fpPamBlock, 'onPamMessage:')
const idleMonitorBlock = serviceQml.match(/IdleMonitor \{\s*id: lockIdleMonitor[\s\S]*?\n  \}/)[0]
const onIsIdleBody = blockAfter(idleMonitorBlock, 'onIsIdleChanged:')

// 1. fingerprintPam.onPamMessage: error messages end the scan and show the
// rejection; non-error prompts mark the reader reached without rejecting.
const pamState = {
  lockRequested: true,
  fingerprintPaused: false,
  fingerprintScanning: true,
  fingerprintRejected: false,
  fingerprintRejectCount: 0,
  fingerprintScanTimer: makeTimer(),
  fingerprintRejectTimer: makeTimer(),
  reachedCount: 0,
  events: [],
  logEvent(e) { pamState.events.push(e) },
  noteFingerprintReachedDevice() { pamState.reachedCount += 1 }
}
pamState.root = pamState
pamState.fingerprintScanTimer.running = true
vm.runInNewContext(
  `${fnSource('noteFingerprintRejected')}\n${fnSource('clearFingerprintScan')}\n` +
  `function firePamMessage(messageIsError) {${onPamMessageBody}}`,
  pamState
)

pamState.firePamMessage(true)
assertEqual(pamState.fingerprintScanning, false, 'a PAM error message ends the scan')
assertEqual(pamState.fingerprintScanTimer.running, false, 'a PAM error message stops the scan bound')
assertEqual(pamState.fingerprintRejected, true, 'a PAM error message shows the rejection')
assertEqual(pamState.fingerprintRejectCount, 1, 'a PAM error message counts the rejection')
assertEqual(pamState.fingerprintRejectTimer.running, true, 'a PAM error message starts the rejection bound')
assertEqual(pamState.reachedCount, 0, 'a PAM error message does not mark the device reached')

pamState.firePamMessage(false)
assertEqual(pamState.reachedCount, 1, 'a non-error PAM message marks the device reached')
assertEqual(pamState.fingerprintRejectCount, 1, 'a non-error PAM message does not count as a rejection')

// 2. lockIdleMonitor.onIsIdleChanged and idleBlankTimer.onTriggered: a finger
// on the reader or a rejection's moment holds the display, even when input is
// idle and even when the countdown fires during a hold.
const idleBlankBlock = serviceQml.match(/Timer \{\s*id: idleBlankTimer[\s\S]*?\n  \}/)[0]
const onBlankTriggeredBody = blockAfter(idleBlankBlock, 'onTriggered:')
const idleState = {
  Date,
  lockRequested: true,
  authenticatingPassword: false,
  fingerprintScanning: false,
  fingerprintRejected: false,
  get fingerprintHoldsDisplay() { return this.fingerprintScanning || this.fingerprintRejected },
  idleBlankTimer: makeTimer(),
  lockIdleMonitor: { isIdle: true },
  armedAt: Date.now(),
  interval: 30000,
  resumeMs: 120000,
  armBlankTimer() {},
  blanks: 0,
  runBlank() { idleState.blanks += 1 }
}
idleState.root = idleState
vm.runInNewContext(
  `function fireIdle(isIdle) {${onIsIdleBody}}\n` +
  `function fireBlank() { armedAt = Date.now(); ${onBlankTriggeredBody} }`,
  idleState
)

idleState.fingerprintScanning = true
idleState.fireIdle(true)
assertEqual(idleState.blanks, 0, 'the idle monitor does not blank while a finger is scanning')
idleState.fireBlank()
assertEqual(idleState.blanks, 0, 'the countdown firing under a finger does not blank')

idleState.fingerprintScanning = false
idleState.fingerprintRejected = true
idleState.fireIdle(true)
assertEqual(idleState.blanks, 0, 'the idle monitor does not blank during a rejection')
idleState.fireBlank()
assertEqual(idleState.blanks, 0, 'the countdown firing during a rejection does not blank')

idleState.fingerprintRejected = false
idleState.fireIdle(true)
assertEqual(idleState.blanks, 1, 'the idle monitor blanks once nothing holds the display')
idleState.fireBlank()
assertEqual(idleState.blanks, 2, 'the countdown firing with nothing holding it blanks')
JS

# Drive the production lock service wake and resume handlers. The QML fixture
# stubs the two wake commands, but the path that starts them lives in
# Service.qml: a plain wake uses wakeProcess, and a resume after sleep uses
# resumeWakeProcess.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const qml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')

function blockAfter(source, marker) {
  const start = source.indexOf(marker)
  if (start < 0) throw new Error('Missing ' + marker)
  const open = source.indexOf('{', start)
  let depth = 1
  for (let end = open + 1; end < source.length; end++) {
    if (source[end] === '{') depth++
    else if (source[end] === '}') depth--
    if (depth === 0) return source.slice(open + 1, end)
  }
  throw new Error('Unterminated block for ' + marker)
}

function fnSource(name) {
  const marker = 'function ' + name + '('
  const start = qml.indexOf(marker)
  if (start < 0) throw new Error('Missing ' + marker)
  const open = qml.indexOf('{', start)
  return qml.slice(start, open) + '{' + blockAfter(qml, marker) + '}'
}

function timer() {
  return {
    running: false, interval: 0, ticksLeft: 0, lastTickMs: 0, armedAt: 0,
    restart() { this.running = true },
    stop() { this.running = false }
  }
}

const resumeTimerBlock = qml.match(/Timer \{\s*id: fingerprintResumeTimer[\s\S]*?\n  \}/)[0]
const onResumeTick = blockAfter(resumeTimerBlock, 'onTriggered:')
const idleBlankBlock = qml.match(/Timer \{\s*id: idleBlankTimer[\s\S]*?\n  \}/)[0]
const state = {
  Date, Math,
  FingerprintModel: requireFromRoot('shell/plugins/lock/FingerprintModel.js'),
  lockRequested: true, fingerprintConfigured: true, fingerprintPaused: false,
  fingerprintAuthenticating: false, fingerprintSleptWhilePaused: false,
  fingerprintRetryDueMs: Date.now() - 1000, fingerprintRetryBackoffMs: 250,
  fingerprintLastNudgeMs: 0, fingerprintLastSettleMs: 0, fingerprintResumedAtMs: 0,
  fingerprintUnreachedStreak: 0, fingerprintPam: { active: false },
  fingerprintRetryTimer: timer(), fingerprintResumeTimer: timer(),
  fingerprintRecheckTimer: timer(), idleBlankTimer: timer(),
  wakeProcess: { running: false }, resumeWakeProcess: { running: false },
  logEvent() {}
}
state.root = state
state.idleBlankTimer.idleMs = Number(idleBlankBlock.match(/idleMs: (\d+)/)[1])
state.idleBlankTimer.resumeMs = Number(idleBlankBlock.match(/resumeMs: (\d+)/)[1])
state.fingerprintResumeTimer.interval = Number(resumeTimerBlock.match(/interval: (\d+)/)[1])
state.interval = state.fingerprintResumeTimer.interval
state.lastTickMs = 0
state.ticksLeft = 0
state.stop = function() { state.fingerprintResumeTimer.stop() }
const context = vm.createContext(state)
for (const name of ['armBlankTimer', 'armFingerprintRetry', 'noteFingerprintResumed', 'resumeFingerprint', 'nudgeFingerprint', 'runWake']) {
  vm.runInContext(fnSource(name), context)
}
vm.runInContext('function fireResumeTick() {' + onResumeTick + '}', context)

state.wakeProcess.running = false
state.resumeWakeProcess.running = false
state.runWake()
assert(state.wakeProcess.running, 'a plain wake starts the unforced wake process')
assert(!state.resumeWakeProcess.running, 'a plain wake leaves the --force resume process idle')

state.wakeProcess.running = false
state.resumeWakeProcess.running = false
state.fingerprintPaused = true
state.fingerprintResumeTimer.running = true
state.fingerprintResumeTimer.lastTickMs = Date.now() - 60000
state.lastTickMs = state.fingerprintResumeTimer.lastTickMs
state.fireResumeTick()
assert(state.resumeWakeProcess.running, 'a resume after sleep starts the --force wake process')
assert(!state.wakeProcess.running, 'a resume after sleep does not start the plain wake process')
assert(!state.fingerprintPaused, 'a resume after sleep brings the reader back')
assert(!state.fingerprintResumeTimer.running, 'the resume watch ends once it sees the sleep')
JS

require_quickshell "lock fingerprint service test"

# Both fixtures enable fingerprint monitoring while locked with an enrolled
# reader, which spawns gdbus. Stub it before either runs so neither joins the
# host's system bus or activates fprintd.
qml_fixture_scratch
cat >"$QML_FIXTURE_TMP/bin/gdbus" <<'SH'
#!/bin/bash
echo "Monitoring signals from all objects owned by net.reactivated.Fprint"
while kill -0 "$PPID" 2>/dev/null; do sleep 0.2; done
SH
chmod +x "$QML_FIXTURE_TMP/bin/gdbus"

run_qml_fixture lock-fingerprint-service "fingerprint service handles enrollment, failures and recovery" Ui Commons services

# A new lock service asks fprintd-list about enrolment, and the scan fixture's
# wiring check waits for that answer before it sends its stand-in line. Where
# this machine's lock has fingerprint PAM, the real fprintd-list can take
# longer than that wait to start the daemon, and an answer of no enrolment
# landing late would settle the attempt under the check. A stub answers at
# once, with an enrolment.
cat >"$QML_FIXTURE_TMP/bin/fprintd-list" <<'SH'
#!/bin/bash
printf "Fingerprints for user %s on Stub:\n - #0: right-index-finger\n" "$1"
SH
chmod +x "$QML_FIXTURE_TMP/bin/fprintd-list"

run_qml_fixture lock-fingerprint-scan "fingerprint service shows the reader matching a finger" Ui Commons
