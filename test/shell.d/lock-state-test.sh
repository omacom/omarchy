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

// Exercise the real IPC handler and relock logic without acquiring the live lock.
const lock = serviceQml.match(/^    function lock\(\): string \{[\s\S]*?\n    \}/m)[0].replace('lock(): string', 'lock()')
const relock = serviceQml.match(/^  function relock\(\) \{[\s\S]*?\n  \}/m)?.[0] ?? ''

function requestLock(locked, authenticatingPassword = false) {
  const state = {
    passwordPamConfigured: true,
    lockRequested: locked,
    authenticatingPassword,
    locksStarted: 0,
    blanksArmed: 0,
    currentlyLocked() { return state.lockRequested },
    beginLock() { state.locksStarted += 1; return true },
    noteSleepRequested() {},
    armBlankTimer() { state.blanksArmed += 1 }
  }
  state.root = state
  const result = require('node:vm').runInNewContext(`${lock}\n${relock}\nlock()`, state)
  assertEqual(result, 'ok', 'the lock request succeeds')
  return state
}

const firstLock = requestLock(false)
assertEqual(firstLock.locksStarted, 1, 'the first request begins the session lock')
assertEqual(firstLock.blanksArmed, 0, 'the first request leaves blanking to beginLock')

const repeatedLock = requestLock(true)
assertEqual(repeatedLock.locksStarted, 0, 'a repeated request keeps the existing lock')
assertEqual(repeatedLock.blanksArmed, 1, 'a repeated request re-arms the display blank')
assertEqual(requestLock(true, true).blanksArmed, 0, 'a repeated request leaves a password check lit')
JS
