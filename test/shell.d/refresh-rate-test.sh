#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const refresh = requireFromRoot('shell/plugins/services/refresh-rate/RefreshRateModel.js')

const panel = {
  name: 'eDP-1', width: 2560, height: 1600, refreshRate: 60.008,
  scale: 1.6, x: 0, y: 0,
  availableModes: ['2560x1600@60.01Hz', '2560x1600@165.02Hz', '1920x1080@120.00Hz']
}
const external = {
  name: 'HDMI-A-1', width: 2560, height: 1440, refreshRate: 59.951,
  scale: 1, x: 1600, y: 0,
  availableModes: ['2560x1440@59.95Hz', '2560x1440@143.91Hz']
}

assertEqual(refresh.isInternal('eDP-1'), true, 'refresh rate treats eDP as internal')
assertEqual(refresh.isInternal('LVDS-1'), true, 'refresh rate treats LVDS as internal')
assertEqual(refresh.isInternal('DSI-1'), true, 'refresh rate treats DSI as internal')
assertEqual(refresh.isInternal('HDMI-A-1'), false, 'refresh rate treats HDMI as external')
assertEqual(refresh.isInternal(''), false, 'refresh rate rejects a missing output name')

// Only the modes at the resolution already in use, so a rate change can never
// also change the resolution.
assertEqual(
  refresh.ratesFor(panel).join(','), '60.01,165.02',
  'refresh rate offers only the rates at the current resolution'
)
assertEqual(refresh.ratesFor(null).length, 0, 'refresh rate handles a missing monitor')
// A 59.94 and a 60 are one choice, as in the display panel, so a panel offering
// only those is left alone instead of being flipped between near-equal rates.
const nearEqual = { name: 'eDP-1', width: 1920, height: 1080, availableModes: ['1920x1080@59.94Hz', '1920x1080@60.00Hz', '1920x1080@48.00Hz'] }
assertEqual(refresh.ratesFor(nearEqual).join(','), '60.00', 'refresh rate folds rates that round alike, keeping the faster')
const lowRate = { ...nearEqual, availableModes: ['1920x1080@48.00Hz', '1920x1080@59.94Hz', '1920x1080@120.00Hz'] }
assertEqual(refresh.targetRate(lowRate, true, 90, 50), '59.94', 'refresh rate uses the display picker floor on battery')
assertEqual(refresh.targetRate(lowRate, false, 90, 50), '120.00', 'refresh rate still uses the fastest mode on mains')
assertEqual(refresh.targetRate(nearEqual, true, 90, 50), '', 'refresh rate leaves a panel with only one usable rate alone')
assertEqual(refresh.targetRate({ ...nearEqual, availableModes: nearEqual.availableModes.slice(0, 2) }, true, 90, 50), '', 'refresh rate declines a panel whose rates are all one choice')

assertEqual(refresh.targetRate(panel, false, 60, 50), '165.02', 'refresh rate runs fast on mains above the threshold')
assertEqual(refresh.targetRate(panel, false, 50, 50), '165.02', 'refresh rate treats the threshold as inclusive')
assertEqual(refresh.targetRate(panel, false, 49, 50), '60.01', 'refresh rate runs slow on mains below the threshold')
assertEqual(refresh.targetRate(panel, true, 90, 50), '60.01', 'refresh rate runs slow on battery at any charge')
// A dead gauge should not pin a plugged-in laptop to its slowest rate forever.
assertEqual(refresh.targetRate(panel, false, -1, 50), '165.02', 'refresh rate runs fast on mains with an unreadable battery')
assertEqual(refresh.targetRate(external, true, 10, 50), '59.95', 'refresh rate still resolves a rate for any monitor asked about')

const singleRate = { name: 'eDP-1', width: 1920, height: 1080, availableModes: ['1920x1080@60.00Hz'] }
assertEqual(refresh.targetRate(singleRate, false, 90, 50), '', 'refresh rate declines a display with nothing to choose')

// Hyprland reports 165.02000 for the mode written as 165.02.
assertEqual(refresh.needsChange({ refreshRate: 165.02 }, '165.02'), false, 'refresh rate leaves a matching rate alone')
assertEqual(refresh.needsChange({ refreshRate: 60.008 }, '165.02'), true, 'refresh rate changes a mismatched rate')
assertEqual(refresh.needsChange({ refreshRate: 143.912 }, '143.91'), false, 'refresh rate compares on the rounded value')

assertEqual(
  refresh.monitorSpec(panel, '165.02'),
  'hl.monitor({ output = "eDP-1", mode = "2560x1600@165.02", position = "0x0", scale = 1.6 })',
  'refresh rate keeps the position and scale it found'
)
assertEqual(
  refresh.monitorSpec({ name: 'eDP-1"; os.execute("x")', width: 1, height: 1, x: 0, y: 0, scale: 1 }, '60'),
  '',
  'refresh rate refuses an output name it would have to quote'
)

// The whole decision, over a real two-display laptop.
assertEqual(
  refresh.pendingSpecs([panel, external], false, 80, 50).join('\n'),
  'hl.monitor({ output = "eDP-1", mode = "2560x1600@165.02", position = "0x0", scale = 1.6 })',
  'refresh rate drives the internal panel and leaves the external alone'
)
assertEqual(
  refresh.pendingSpecs([{ ...panel, refreshRate: 165.02 }, external], false, 80, 50).length,
  0,
  'refresh rate does nothing when the panel is already on the right rate'
)
assertEqual(
  refresh.pendingSpecs([{ ...panel, disabled: true }], false, 80, 50).length,
  0,
  'refresh rate skips a disabled panel'
)
assertEqual(refresh.pendingSpecs(null, false, 80, 50).length, 0, 'refresh rate handles a missing monitor list')

assertEqual(refresh.refreshForEvent('configreloaded', ''), true, 'refresh rate checks again after Hyprland drops a temporary rule')
assertEqual(refresh.refreshForEvent('monitoradded', 'eDP-1'), true, 'refresh rate checks the panel when it comes back after undocking')
assertEqual(refresh.refreshForEvent('monitoradded', 'HDMI-A-1'), false, 'refresh rate leaves a manual choice alone when an external display appears')
assertEqual(refresh.refreshForEvent('workspace', '1'), false, 'refresh rate ignores unrelated events')

// A power change that lands mid-command is queued, not dropped: the remaining
// specs go first, then the monitors are read again for the new power state.
assertEqual(refresh.nextStep(true, true, 1, true), 'wait', 'refresh rate waits while a query or eval runs')
assertEqual(refresh.nextStep(true, false, 1, true), 'apply', 'refresh rate finishes the specs it has first')
assertEqual(refresh.nextStep(true, false, 0, true), 'query', 'refresh rate re-reads after a power change it was too busy for')
assertEqual(refresh.nextStep(true, false, 0, false), 'idle', 'refresh rate stops when nothing changed')
assertEqual(refresh.nextStep(false, false, 1, false), 'drop', 'refresh rate applies nothing a running query returns after it is turned off')
assertEqual(refresh.nextStep(false, true, 0, true), 'drop', 'refresh rate forgets a queued re-read once turned off')
JS
