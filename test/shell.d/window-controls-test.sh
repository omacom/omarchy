#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const { execFileSync } = require('child_process')

const modelPath = path.join(root, 'shell/plugins/bar/widgets/WindowControlsModel.js')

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
assertDeepEqual(sandbox.buttonOrder('start', ['invalid']), ['close', 'minimize', 'maximize'], 'invalid custom order falls back to edge default')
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
assertEqual(sandbox.closeDispatch('not-hex'), '', 'rejects invalid close address')
assertEqual(sandbox.maximizeDispatch('0x111'), 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle", window = "address:0x111" })', 'builds maximize toggle dispatch')
pass('dispatch helpers generate valid Hyprland Lua dispatches')

// Multi-monitor, vertical, and disabled bar titlebar coordination
const horizEnabled = { hideTitlebars: true, vertical: false, bar: { barHidden: false } }
const horizEnabled2 = { hideTitlebars: true, vertical: false, bar: { barHidden: false } }
const horizNoHide = { hideTitlebars: false, vertical: false, bar: { barHidden: false } }
const verticalBar = { hideTitlebars: true, vertical: true, bar: { barHidden: false } }
const hiddenBar = { hideTitlebars: true, vertical: false, bar: { barHidden: true } }

assertEqual(sandbox.anyWidgetHidesTitlebars([horizEnabled, horizEnabled2], horizEnabled), true, 'keeps titlebars hidden while another enabled horizontal widget wants them hidden')
assertEqual(sandbox.anyWidgetHidesTitlebars([horizEnabled, horizNoHide], horizEnabled), false, 'stops hiding when last hiding widget is removed')
assertEqual(sandbox.anyWidgetHidesTitlebars([verticalBar], null), false, 'vertical bar never suppresses titlebars')
assertEqual(sandbox.anyWidgetHidesTitlebars([hiddenBar], null), false, 'disabled/hidden bar never suppresses titlebars')
assertEqual(sandbox.anyWidgetHidesTitlebars([horizEnabled, verticalBar], horizEnabled), false, 'removing horizontal widget stops suppressing even if vertical widget remains')
pass('anyWidgetHidesTitlebars only suppresses titlebars on enabled horizontal bars')

// Non-destructive titlebar sync dispatch behavior
assertEqual(sandbox.titlebarsSyncDispatch(false, false), '', 'does not dispatch when titlebars were never suppressed')

const hideCmd = sandbox.titlebarsSyncDispatch(true, false)
const restoreCmd = sandbox.titlebarsSyncDispatch(false, true)
assert(hideCmd.length > 0, 'generates suppress dispatch when hiding titlebars')
assert(restoreCmd.length > 0, 'generates restore dispatch when releasing suppression')

// Execute generated Lua dispatches against a mock Hyprland Lua environment
function runLuaScenario(initialEnabled) {
  const script = `
    local enabled = ${initialEnabled ? 'true' : 'false'}
    local writes = {}
    hl = {
      plugin = { hyprbars = true },
      get_config = function(key)
        if key == "plugin.hyprbars.enabled" then return enabled end
        return nil
      end,
      config = function(tbl)
        enabled = tbl.plugin.hyprbars.enabled
        table.insert(writes, tostring(enabled))
      end
    }
    local hide = ${hideCmd}
    local restore = ${restoreCmd}
    hide()
    local after_hide = tostring(enabled)
    restore()
    local after_restore = tostring(enabled)
    print(after_hide .. "," .. after_restore .. "," .. table.concat(writes, ":"))
  `
  return execFileSync('lua', ['-e', script], { encoding: 'utf8' }).trim()
}

assertEqual(runLuaScenario(true), 'false,true,false:true', 'suppresses enabled titlebars and restores them to true')
assertEqual(runLuaScenario(false), 'false,false,false:false', 'preserves user-disabled titlebars as false on restore')
pass('titlebarsSyncDispatch preserves user hyprbars.enabled preference across suppress and restore')
JS
