#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/shell/services/AppLibrary.qml"



run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/services/AppLibrary.qml', 'utf8')

const vm = require('vm')
const functions = ['beginLaunchFeedback', 'showLaunchOsd', 'closeLaunchFeedback'].map(name =>
  source.match(new RegExp('function ' + name + '\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}'))[0]).join('\n')
const calls = []
const timer = () => ({ running: false, restarts: 0, interval: 15000,
  restart() { this.running = true; this.restarts++ }, stop() { this.running = false } })
const state = { launchName: '', launchSerial: 0, toplevelCount: () => 0,
  ToplevelManager: { activeToplevel: null }, I18n: { t: key => ({ arg: name => name }) },
  launchDelay: timer(), launchTimeout: timer(), launchOsdShow: {},
  Quickshell: { execDetached: argv => calls.push(argv) } }
state.root = state
vm.runInNewContext(functions, state)
state.beginLaunchFeedback('First')
state.beginLaunchFeedback('First')
assertEqual(state.launchTimeout.restarts, 1, 'retriggering the same app retains its deadline')
state.beginLaunchFeedback('Second')
assertEqual(state.launchTimeout.restarts, 2, 'a different app gets a fresh deadline')
state.showLaunchOsd()
const payload = JSON.parse(state.launchOsdShow.command[3])
assertEqual(payload.duration, 15000, 'the launch OSD has its own bounded timeout')
state.closeLaunchFeedback(state.launchSerial - 1)
assert(state.launchOsdOpen, 'a stale close cannot hide the current launch')
state.closeLaunchFeedback(state.launchSerial)
assert(state.launchOsdCloseQueued, 'a close waits for an in-flight show')
state.launchOsdShowPending = false
state.launchOsdOpen = true
state.closeLaunchFeedback(state.launchSerial)
assertEqual(calls[0][2], 'closeLaunch', 'a settled show closes through the serial-aware method')
pass('launch feedback preserves deadlines and orders serial-aware closes')
JS
