#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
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
JS
