#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')
const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const defaultConfig = JSON.parse(fs.readFileSync(path.join(root, 'config/omarchy/shell.json'), 'utf8'))

function bodyAfter(source, marker) {
  const start = source.indexOf(marker)
  if (start < 0) throw new Error('Missing ' + marker)
  const open = source.indexOf('{', start)
  let depth = 1
  let end = open + 1
  for (; depth && end < source.length; end++) {
    if (source[end] === '{') depth++
    else if (source[end] === '}') depth--
  }
  return source.slice(open + 1, end - 1)
}

function makeTimer() {
  return {
    running: false,
    interval: 0,
    armedAt: 0,
    restarts: 0,
    restart() { this.running = true; this.restarts++ },
    stop() { this.running = false }
  }
}

assertEqual(defaultConfig.idle.lockBlank, 5, 'default shell.json sets idle.lockBlank to 5 seconds')
assert(/idle:\s*\{[\s\S]*?lockBlank:\s*5/.test(shellQml), 'builtinShellConfig mirrors idle.lockBlank default')

const monitorBlock = serviceQml.slice(serviceQml.indexOf('id: lockIdleMonitor'))
const blankBlock = serviceQml.slice(serviceQml.indexOf('id: idleBlankTimer'))
const state = {
  Date,
  Math,
  Number,
  isFinite,
  defaultLockBlankSeconds: Number(serviceQml.match(/defaultLockBlankSeconds:\s*(\d+)/)[1]),
  shell: { shellConfig: { idle: {} } },
  lockRequested: true,
  authenticatingPassword: false,
  fingerprintHoldsDisplay: false,
  fingerprintPaused: false,
  wokeAtMs: 0,
  wakeProcess: { running: false },
  blankProcess: { running: false },
  idleBlankTimer: makeTimer(),
  runWakeCalls: 0,
  runWake() { this.runWakeCalls++ },
  nudgeFingerprint() {}
}
state.root = state
const context = vm.createContext(state)

for (const name of ['secondsFromConfig', 'armBlankTimer', 'wakeForInput']) {
  const marker = 'function ' + name + '('
  const start = serviceQml.indexOf(marker)
  const signature = serviceQml.slice(start, serviceQml.indexOf('{', start))
  vm.runInContext(signature + '{' + bodyAfter(serviceQml, marker) + '}', context)
}

Object.defineProperty(state, 'idleConfig', {
  get() { return vm.runInContext(serviceQml.match(/readonly property var idleConfig:\s*([^\n]+)/)[1], context) }
})
Object.defineProperty(state, 'lockBlankTimeoutSeconds', {
  get() { return vm.runInContext(serviceQml.match(/readonly property int lockBlankTimeoutSeconds:\s*([^\n]+)/)[1], context) }
})
Object.defineProperty(state.idleBlankTimer, 'idleMs', {
  get() { return vm.runInContext(blankBlock.match(/readonly property int idleMs:\s*([^\n]+)/)[1], context) }
})
Object.defineProperty(state.idleBlankTimer, 'resumeMs', {
  get() { return vm.runInContext(blankBlock.match(/readonly property int resumeMs:\s*([^\n]+)/)[1], context) }
})
Object.defineProperty(state, 'idleMs', {
  get() { return state.idleBlankTimer.idleMs }
})

const monitorEnabledExpr = monitorBlock.match(/enabled:\s*([^\n]+)/)[1]
const monitorTimeoutExpr = monitorBlock.match(/timeout:\s*([^\n]+)/)[1]
const monitorEnabled = () => vm.runInContext(monitorEnabledExpr, context)
const monitorTimeout = () => vm.runInContext(monitorTimeoutExpr, context)

assertEqual(state.lockBlankTimeoutSeconds, 5, 'missing idle.lockBlank falls back to 5 seconds')
assertEqual(state.idleBlankTimer.idleMs, 5000, 'default blank timer uses 5000 ms')
assertEqual(state.idleBlankTimer.resumeMs, 15000, 'default resume grace stays 15000 ms')
assert(monitorEnabled(), 'lockIdleMonitor is enabled when locked with a positive blank timeout')
assertEqual(monitorTimeout(), 5, 'lockIdleMonitor timeout follows default seconds')

state.shell = { shellConfig: { idle: { lockBlank: 30 } } }
assertEqual(state.lockBlankTimeoutSeconds, 30, 'configured idle.lockBlank overrides default')
assertEqual(state.idleBlankTimer.idleMs, 30000, 'blank timer scales to configured seconds')
assertEqual(state.idleBlankTimer.resumeMs, 30000, 'resume grace is never shorter than configured blank timeout')
assertEqual(monitorTimeout(), 30, 'lockIdleMonitor timeout follows configured seconds')
state.armBlankTimer()
assert(state.idleBlankTimer.running && state.idleBlankTimer.interval === 30000, 'armBlankTimer uses configured timeout')

state.shell = { shellConfig: { idle: { lockBlank: 0 } } }
assertEqual(state.lockBlankTimeoutSeconds, 0, 'idle.lockBlank 0 disables blanking')
assert(!monitorEnabled(), 'lockIdleMonitor is disabled when idle.lockBlank is 0')
state.armBlankTimer()
assert(!state.idleBlankTimer.running, 'armBlankTimer stops the timer when idle.lockBlank is 0')

state.wokeAtMs = Date.now()
state.runWakeCalls = 0
state.wakeForInput()
assertEqual(state.runWakeCalls, 0, 'typing while blanking is disabled still deduplicates wakes')

for (const bad of [-5, 'nope', null, '']) {
  state.shell = { shellConfig: { idle: { lockBlank: bad } } }
  assertEqual(state.lockBlankTimeoutSeconds, 5, 'invalid idle.lockBlank (' + JSON.stringify(bad) + ') falls back to 5 seconds')
}
JS
