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

const bottomClearanceExpr = /readonly property int bottomClearance: ([^\n]+)/.exec(lockView)[1]
const evalClearance = new Function('lockOsk', `return ${bottomClearanceExpr}`)
assertEqual(evalClearance({ active: false, panelHeight: 320 }), 64,
  'LockView keeps default bottom clearance when lockscreen OSK is hidden')
assertEqual(evalClearance({ active: true, panelHeight: 320 }), 344,
  'LockView lifts bottom clearance above the active lockscreen OSK')

assert(lockView.includes('LockOsk {'), 'LockView embeds LockOsk inside the session lock surface')
assert(lockView.includes('if (root.failureMessage.length > 0) root.clearFailureRequested()'),
  'typing via LockOsk clears any prior authentication failure message')
const procCommands = [...lockOsk.matchAll(/command:\s*(\[[^\]]*\])/g)].map((m) => m[1])
assertDeepEqual(procCommands, ['["hyprctl", "-j", "devices"]'],
  'LockOsk only invokes hyprctl to detect physical keyboards (emits text in-process with no ydotool or uinput)')
JS
