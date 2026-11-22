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
  fingerprintRetryDueMs: Date.now() - 1000, fingerprintRetryBackoffMs: 250,
  fingerprintLastNudgeMs: 0, fingerprintLastSettleMs: 0,
  fingerprintRetryTimer: timer(), fingerprintResumeTimer: timer(), idleBlankTimer: timer(),
  wakeProcess: { running: false }, blankProcess: { running: false }, fingerprintPam: { active: false },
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
for (const name of ['armBlankTimer', 'armFingerprintRetry', 'pauseFingerprint', 'resumeFingerprint', 'nudgeFingerprint', 'runWake', 'runBlank']) {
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

state.idleBlankTimer.stop()
input(true)
state.lockRequested = false
state.pauseFingerprint()
state.wakeProcess.running = false
input(false)
assert(state.fingerprintPaused && !state.wakeProcess.running, 'input after unlocking cannot resume fingerprint')
assert(!state.lockIdleMonitor.enabled, 'the input monitor is disabled outside the lock')
JS

require_quickshell "lock fingerprint service test"

run_qml_fixture lock-fingerprint-service "fingerprint service handles enrollment, failures and recovery" Ui Commons

# A new lock service asks fprintd-list about enrolment, and the scan fixture's
# wiring check waits for that answer before it sends its stand-in line. Where
# this machine's lock has fingerprint PAM, the real fprintd-list can take
# longer than that wait to start the daemon, and an answer of no enrolment
# landing late would settle the attempt under the check. A stub answers at
# once, with an enrolment.
printf '#!/bin/bash\nprintf "Fingerprints for user %%s on Stub:\\n - #0: right-index-finger\\n" "$1"\n' >"$QML_FIXTURE_TMP/bin/fprintd-list"
chmod +x "$QML_FIXTURE_TMP/bin/fprintd-list"

# A lock with a reader enrolled starts the watch on fprintd. The scan fixture
# never lets one run long enough to spawn it, and the wiring check swaps in a
# printf, but should that change, a real gdbus would join this machine's system
# bus and could start the host's fprintd. The stub prints the monitor's header,
# then waits until the lock stops it or the shell is gone.
printf '#!/bin/bash\necho "Monitoring signals from all objects owned by net.reactivated.Fprint"\nwhile kill -0 "$PPID" 2>/dev/null; do sleep 0.2; done\n' >"$QML_FIXTURE_TMP/bin/gdbus"
chmod +x "$QML_FIXTURE_TMP/bin/gdbus"

run_qml_fixture lock-fingerprint-scan "fingerprint service shows the reader matching a finger" Ui Commons
