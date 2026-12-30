#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const read = (file) => fs.readFileSync(path.join(root, file), 'utf8')
const lockOsk = read('shell/plugins/lock/LockOsk.qml')
const lockView = read('shell/plugins/lock/LockView.qml')

const nonKbExpr = /readonly property var nonKeyboardPattern: ([^\n]+)/.exec(lockOsk)[1]
const nonKeyboardPattern = new Function(`return ${nonKbExpr}`)()
const isRealBody = /function isRealKeyboardName\(name\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
const isRealKeyboardName = new Function('name', 'nonKeyboardPattern', isRealBody)

for (const name of [
  'gpio-keys',
  'pm8941_pwrkey',
  'pm8941_resin',
  'xiaomi-pad-6-headset-jack',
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

const applyBody = /function applyKeyboardList\(raw\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
const applyList = (state, raw) => {
  new Function('root', 'isRealKeyboardName', 'raw', applyBody)(
    state,
    (n) => isRealKeyboardName(n, nonKeyboardPattern),
    raw
  )
}

let stops = 0
const state = {
  hasPhysicalKeyboard: true,
  oskOpen: false,
  lockActive: true,
  stopRepeat() { stops++ },
}
applyList(state, JSON.stringify({
  keyboards: [
    { name: 'gpio-keys' },
    { name: 'pm8941_pwrkey' },
    { name: 'ydotoold-virtual-device' },
  ],
}))
assertEqual(state.hasPhysicalKeyboard, false, 'marks keyboard absent when only virtual/button devices exist')
assertEqual(state.oskOpen, true, 'opens lockscreen OSK when no physical keyboard is connected and lock is active')

applyList(state, JSON.stringify({
  keyboards: [
    { name: 'gpio-keys' },
    { name: 'bubble-pro-keyboard' },
  ],
}))
assertEqual(state.hasPhysicalKeyboard, true, 'detects newly connected physical keyboard')
assertEqual(state.oskOpen, false, 'hides lockscreen OSK when a physical keyboard connects')
assertEqual(stops, 1, 'stops repeat timers when a physical keyboard connects')

state.lockActive = false
applyList(state, JSON.stringify({ keyboards: [{ name: 'gpio-keys' }] }))
assertEqual(state.hasPhysicalKeyboard, false, 'updates keyboard presence while inactive')
assertEqual(state.oskOpen, false, 'does not pop open lockscreen OSK while lockActive is false')

// Evaluate LockOsk key handling and keyMouse gating directly.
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
startRepeat({ type: 'backspace', repeat: true })
assertDeepEqual(oskEvents.filter((e) => e[0] !== 'stopRepeat'), [],
  'LockOsk ignores typing, backspace, clear, space, and enter while lockActive is false')
assertEqual(repeatTimerStarts, 0, 'LockOsk does not start key repeat while lockActive is false')

pressKey({ type: 'close' })
assertEqual(oskState.oskOpen, false, 'LockOsk close key still hides the keyboard while lockActive is false')

oskState.oskOpen = true
oskState.lockActive = true
oskEvents.length = 0
pressKey({ type: 'mod', mod: 'shift' })
oskState.upper = true
pressKey({ lower: 'a', upper: 'A', type: 'char' })
oskState.upper = false
pressKey({ type: 'backspace', repeat: true })
pressKey({ type: 'space', repeat: true })
pressKey({ type: 'clear' })
pressKey({ type: 'enter' })
startRepeat({ type: 'backspace', repeat: true })
assertDeepEqual(
  oskEvents.filter((e) => e[0] !== 'stopRepeat'),
  [['type', 'A'], ['backspace'], ['type', ' '], ['clear'], ['submit']],
  'LockOsk emits shifted char, backspace, space, clear, and submit while lockActive is true'
)
assertEqual(repeatTimerStarts, 1, 'LockOsk starts key repeat while lockActive is true')

// Evaluate LockView bottomClearance and LockOsk instance block directly.
const bottomClearanceExpr = /readonly property int bottomClearance: ([^\n]+)/.exec(lockView)[1]
const evalClearance = new Function('lockOsk', `return ${bottomClearanceExpr}`)
assertEqual(evalClearance({ active: false, panelHeight: 320 }), 64,
  'LockView keeps default bottom clearance when lockscreen OSK is hidden')
assertEqual(evalClearance({ active: true, panelHeight: 320 }), 344,
  'LockView lifts bottom clearance above the active lockscreen OSK')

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
const makeLockViewRoot = (overrides = {}) => {
  const root = {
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
  }
  return root
}
const callHandler = (name, root, ...vals) => {
  const h = extractHandler(name)
  new Function('root', ...h.args, h.body)(root, ...vals)
}

const activeRoot = makeLockViewRoot()
callHandler('onTypeText', activeRoot, 'c')
assertEqual(activeRoot.passwordText, 'abc', 'onTypeText appends typed character to passwordText')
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

const probeBody = /function probeKeyboards\(\) \{([\s\S]*?)\n  \}/.exec(lockOsk)[1]
let probeStarts = 0
let probeRunning = false
const proc = {
  get running() { return probeRunning },
  set running(v) { if (v) probeStarts++; probeRunning = v },
}
const runProbe = new Function('keyboardProbeProc', probeBody)
runProbe(proc)
assertEqual(probeStarts, 1, 'probeKeyboards starts keyboardProbeProc when idle')
runProbe(proc)
assertEqual(probeStarts, 1, 'probeKeyboards does not restart an already-running probe')
JS
