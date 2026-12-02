#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/gamepad/Model.js')

assertDeepEqual(Model.parseDaemonState(''), [], 'empty state yields no controllers')
assertDeepEqual(Model.parseDaemonState('{bad json'), [], 'malformed JSON yields no controllers')
assertDeepEqual(Model.parseDaemonState('{"version":1,"active":false,"controllers":[]}'), [], 'empty controller list yields hidden state')

const parsed = Model.parseDaemonState(JSON.stringify({
  version: 1,
  pid: 123,
  active: true,
  controllers: [
    { id: 'event7', name: 'Steam Controller', transport: 'usb', battery: 82.4, batteryStatus: 'Discharging' },
    { id: 'event9', name: '  ', transport: 'weird', battery: null, batteryStatus: '' }
  ]
}))

assertEqual(parsed.length, 2, 'parses connected daemon controllers')
assertEqual(parsed[0].name, 'Steam Controller', 'preserves controller name')
assertEqual(parsed[0].transport, 'usb', 'preserves known transport')
assertEqual(parsed[0].battery, 82, 'rounds and clamps battery percentage')
assertEqual(parsed[1].name, 'Controller', 'defaults blank controller names')
assertEqual(parsed[1].transport, 'other', 'normalizes unknown transports')
assertEqual(parsed[1].battery, null, 'keeps null battery when unreported')

const translatedDaemon = Model.parseDaemonState(JSON.stringify({
  controllers: [{ id: 'event9', name: '', transport: 'usb', battery: null }]
}), (key) => key === 'gamepad.defaultName' ? 'Kontroller' : key)
assertEqual(translatedDaemon[0].name, 'Kontroller', 'uses translation callback for unnamed daemon controllers')

const translatedUpower = Model.upowerGamingControllers([
  { type: 12, isPresent: true, model: '', nativePath: '', percentage: 0.5, state: 2 }
], 12, 1, (key) => key === 'gamepad.defaultName' ? 'Kontroller' : key)
assertEqual(translatedUpower[0].name, 'Kontroller', 'uses translation callback for unnamed UPower controllers')

const upower = Model.upowerGamingControllers([
  { type: 12, isPresent: true, model: 'Steam Controller', nativePath: 'hid-steam', percentage: 0.74, state: 2 },
  { type: 2, isPresent: true, model: 'Laptop Battery', nativePath: 'BAT0', percentage: 0.50, state: 2 }
], 12, 1)

assertEqual(upower.length, 1, 'filters UPower devices to GamingInput only')
assertEqual(upower[0].battery, 74, 'converts fractional UPower battery to percent')

const mergedWithDaemon = Model.mergeControllers([
  { id: 'event7', name: 'Steam Controller', transport: 'usb', battery: null, batteryStatus: '' }
], upower)
assertEqual(mergedWithDaemon.length, 1, 'merges matching UPower battery onto daemon entry')
assertEqual(mergedWithDaemon[0].battery, 74, 'fills missing daemon battery from UPower')

const ambiguousMerge = Model.mergeControllers([
  { id: 'event7', name: 'Steam Controller', transport: 'usb', battery: null, batteryStatus: '' },
  { id: 'event8', name: 'Steam Controller', transport: 'usb', battery: null, batteryStatus: '' }
], [
  { id: 'upower:0', name: 'Steam Controller', transport: 'other', battery: 80, batteryStatus: 'Discharging' },
  { id: 'upower:1', name: 'Steam Controller', transport: 'other', battery: 10, batteryStatus: 'Discharging' }
])
assertEqual(ambiguousMerge.length, 2, 'keeps both identical-model controllers')
assertEqual(ambiguousMerge[0].battery, null, 'skips ambiguous UPower merge for first identical-model controller')
assertEqual(ambiguousMerge[1].battery, null, 'skips ambiguous UPower merge for second identical-model controller')

const fallbackOnly = Model.mergeControllers([], upower)
assertEqual(fallbackOnly.length, 1, 'falls back to UPower GamingInput when daemon state is absent')

assertEqual(Model.hasLowBattery([{ battery: 12, batteryStatus: 'Discharging' }], 15), true, 'flags low discharging battery')
assertEqual(Model.hasLowBattery([{ battery: 12, batteryStatus: 'Charging' }], 15), false, 'does not flag low battery while charging')
assertEqual(Model.hasLowBattery([{ battery: 60, batteryStatus: 'Discharging' }], 15), false, 'does not flag healthy battery')
assertEqual(Model.hasLowBattery([{ battery: null, batteryStatus: '' }], 15), false, 'does not flag wired controller without battery')
JS
