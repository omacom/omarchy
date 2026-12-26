#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')

const horizontalPresets = clock.clockFormats(false)
const verticalPresets = clock.clockFormats(true)
const customFormat = 'ddd HH:mm:ss'
const defaultAlt = "d MMMM 'W'ww yyyy"

// One click of the widget: advance the ring and store the settings back the
// way cycleFormat writes them, collecting the format saved after each click.
function cycle(format, formatAlt, vertical, clicks) {
  const presets = clock.clockFormats(vertical)
  const formatKey = vertical ? 'verticalFormat' : 'format'
  const altKey = vertical ? 'verticalFormatAlt' : 'formatAlt'
  const settings = { [formatKey]: format, [altKey]: formatAlt }
  const saved = []
  for (let i = 0; i < clicks; i++) {
    const step = clock.nextClockFormatSettings(settings[formatKey], settings[altKey], presets)
    if (step) {
      settings[formatKey] = step.format
      if (step.alt !== settings[altKey]) settings[altKey] = step.alt
    }
    saved.push(settings[formatKey])
  }
  return { saved, settings }
}

// Starting on a preset walks every preset in order and wraps, and leaves
// formatAlt alone.
{
  const walk = cycle(horizontalPresets[9], defaultAlt, false, 11)
  assertDeepEqual(walk.saved.slice(0, 10), horizontalPresets, 'the presets cycle in order')
  assertEqual(walk.saved[10], horizontalPresets[0], 'the ring wraps after the last preset')
  assertEqual(walk.settings.formatAlt, defaultAlt, 'a preset walk leaves formatAlt as configured')
}

// A custom format stays in the ring: ten presets and the custom pattern repeat
// every eleven clicks instead of the custom format vanishing on the first one.
{
  const walk = cycle(customFormat, defaultAlt, false, 12)
  assertEqual(walk.saved[0], horizontalPresets[0], 'the click after a custom format starts the presets')
  assertDeepEqual(walk.saved.slice(0, 10), horizontalPresets, 'all ten presets follow the custom format')
  assertEqual(walk.saved[10], customFormat, 'the custom format returns on the eleventh click')
  assertEqual(walk.saved[11], horizontalPresets[0], 'the custom format wraps into the first preset')
  assertEqual(walk.settings.formatAlt, customFormat, 'the custom format is parked in formatAlt')
}

// A custom formatAlt is in the ring to begin with and stays there.
{
  const walk = cycle(customFormat, customFormat, false, 12)
  assertEqual(walk.saved[10], customFormat, 'a custom formatAlt returns on the eleventh click')
  assertEqual(walk.settings.formatAlt, customFormat, 'a custom formatAlt is left as configured')
}

// When both settings are custom the configured alternate is kept, not replaced.
{
  const otherAlt = "hh 'h' mm"
  const walk = cycle(customFormat, otherAlt, false, 12)
  assertDeepEqual(walk.saved.slice(0, 10), horizontalPresets, 'the presets follow a custom format with a custom formatAlt')
  assertEqual(walk.saved[10], otherAlt, 'the custom formatAlt stays in the ring')
  assertEqual(walk.settings.formatAlt, otherAlt, 'the custom formatAlt is not overwritten')
}

// Vertical bars use the same ring with their own presets and settings.
{
  const verticalCustom = 'HH\nmm\nss'
  const verticalAlt = "dd\nMMM\n'W'ww\n''yy"
  const walk = cycle(verticalCustom, verticalAlt, true, 6)
  assertEqual(walk.saved[0], verticalPresets[0], 'the click after a vertical custom format starts the vertical presets')
  assertDeepEqual(walk.saved.slice(0, 4), verticalPresets, 'all four vertical presets follow the custom format')
  assertEqual(walk.saved[4], verticalCustom, 'the vertical custom format returns on the fifth click')
  assertEqual(walk.saved[5], verticalPresets[0], 'the vertical ring wraps into the first preset')
  assertEqual(walk.settings.verticalFormatAlt, verticalCustom, 'the custom vertical format is parked in verticalFormatAlt')
}
JS
