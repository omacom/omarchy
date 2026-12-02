#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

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

# Exercise the real PAM message and idle-blank handlers from Service.qml:
# PamContext.messageIsError and IdleMonitor.isIdle are read-only in QML, so
# offscreen fixtures cannot drive them directly.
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

// 2. lockIdleMonitor.onIsIdleChanged: a finger on the reader or a rejection's
// moment holds the display, even though the hold stopped idleBlankTimer.
const idleState = {
  lockRequested: true,
  authenticatingPassword: false,
  fingerprintScanning: false,
  fingerprintRejected: false,
  get fingerprintHoldsDisplay() { return this.fingerprintScanning || this.fingerprintRejected },
  idleBlankTimer: makeTimer(),
  blanks: 0,
  runBlank() { idleState.blanks += 1 }
}
idleState.root = idleState
vm.runInNewContext(`function fireIdle(isIdle) {${onIsIdleBody}}`, idleState)

idleState.fingerprintScanning = true
idleState.fireIdle(true)
assertEqual(idleState.blanks, 0, 'the idle monitor does not blank while a finger is scanning')

idleState.fingerprintScanning = false
idleState.fingerprintRejected = true
idleState.fireIdle(true)
assertEqual(idleState.blanks, 0, 'the idle monitor does not blank during a rejection')

idleState.fingerprintRejected = false
idleState.fireIdle(true)
assertEqual(idleState.blanks, 1, 'the idle monitor blanks once nothing holds the display')
JS
