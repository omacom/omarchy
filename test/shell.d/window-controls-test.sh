#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const manifestPath = path.join(root, 'shell/plugins/bar/widgets/WindowControls.manifest.json')
const modelPath = path.join(root, 'shell/plugins/bar/widgets/WindowControlsModel.js')
const qmlPath = path.join(root, 'shell/plugins/bar/widgets/WindowControls.qml')

const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8'))
assertEqual(manifest.id, 'omarchy.window-controls', 'manifest id matches moduleName')
assertEqual(manifest.entryPoints.barWidget, 'WindowControls.qml', 'manifest points to WindowControls.qml')
assert(manifest.kinds.includes('bar-widget'), 'manifest declares bar-widget kind')
assert(
  manifest.omarchy && Array.isArray(manifest.omarchy.clonePaths) &&
    manifest.omarchy.clonePaths.some(p => p.source === 'WindowControlsModel.js' && p.target === 'WindowControlsModel.js'),
  'manifest includes WindowControlsModel.js in clonePaths'
)
pass('WindowControls manifest is valid')

// Strip QML pragma before loading into Node VM
const modelSource = fs.readFileSync(modelPath, 'utf8').replace(/^\s*\.pragma\s+library\s*\n/, '')
const sandbox = {}
vm.runInNewContext(modelSource, sandbox, { filename: modelPath })

// Address normalization
assertEqual(sandbox.normalizeAddress('0x1a2b3c'), '0x1a2b3c', 'keeps valid 0x hex address')
assertEqual(sandbox.normalizeAddress('1a2b3c'), '0x1a2b3c', 'adds 0x prefix to bare hex address')
assertEqual(sandbox.normalizeAddress('not-a-hex'), '', 'rejects invalid address')
assertEqual(sandbox.normalizeAddress(''), '', 'rejects empty address')
pass('normalizeAddress validates and normalizes Hyprland window addresses')

// Button ordering for screen-corner alignment
assertDeepEqual(sandbox.buttonOrder('end', null), ['minimize', 'maximize', 'close'], 'right edge puts close at the right corner')
assertDeepEqual(sandbox.buttonOrder('start', null), ['close', 'minimize', 'maximize'], 'left edge puts close at the left corner')
assertDeepEqual(sandbox.buttonOrder('end', ['close', 'maximize', 'invalid', 'close']), ['close', 'maximize'], 'custom order filters invalid and duplicate entries')
pass('buttonOrder aligns close button flush with screen corners and validates custom order')

// Active window selection per monitor and floating filter
const monA = { name: 'DP-1' }
const monB = { name: 'DP-2' }
const toplevels = [
  {
    address: '0x111',
    monitor: monA,
    wayland: { activated: true, title: 'Terminal', appId: 'Alacritty' },
    lastIpcObject: { floating: true, fullscreen: 1 }
  },
  {
    address: '0x222',
    monitor: monB,
    wayland: { activated: true, title: 'Editor', appId: 'nvim' },
    lastIpcObject: { floating: false, fullscreen: 0 }
  }
]

const foundA = sandbox.activeWindowForMonitor(toplevels, monA, true)
assert(foundA !== null, 'finds focused floating window on monitor A')
assertEqual(foundA.address, '0x111', 'returns normalized address')
assertEqual(foundA.maximized, true, 'detects maximized floating window')
assertEqual(sandbox.activeWindowForMonitor(toplevels, monB, true), null, 'hides controls for tiled window when floatingOnly is true')
const foundBTiled = sandbox.activeWindowForMonitor(toplevels, monB, false)
assert(foundBTiled !== null && foundBTiled.address === '0x222', 'shows controls for tiled window when floatingOnly is false')
pass('activeWindowForMonitor filters by monitor and floating state')

// Dispatch helpers
assertEqual(sandbox.closeDispatch('0x111'), 'hl.dsp.window.close({ window = "address:0x111" })', 'builds close dispatch')
assertEqual(sandbox.maximizeDispatch('0x111'), 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle", window = "address:0x111" })', 'builds maximize toggle dispatch')
assert(sandbox.titlebarsEnabledDispatch(false).includes('enabled = false'), 'builds disable titlebars dispatch')
assert(sandbox.titlebarsEnabledDispatch(true).includes('enabled = true'), 'builds enable titlebars dispatch')
pass('dispatch helpers generate valid Hyprland Lua dispatches')

// Multi-monitor titlebar coordination
const w1 = { hideTitlebars: true }
const w2 = { hideTitlebars: true }
const w3 = { hideTitlebars: false }
assertEqual(sandbox.anyWidgetHidesTitlebars([w1, w2], w1), true, 'keeps titlebars hidden while another monitor widget wants them hidden')
assertEqual(sandbox.anyWidgetHidesTitlebars([w1, w3], w1), false, 'restores titlebars when last hiding widget is removed')
pass('anyWidgetHidesTitlebars coordinates titlebar state across monitors')

// QML contract checks
const qml = fs.readFileSync(qmlPath, 'utf8')
assert(qml.includes('moduleName: "omarchy.window-controls"'), 'QML declares matching moduleName')
assert(qml.includes('bar.registerClickTarget(button)'), 'QML registers buttons as bar click targets')
assert(qml.includes('configreloaded'), 'QML re-applies titlebar state after Hyprland config reload')
pass('WindowControls.qml follows bar widget contract')
JS
