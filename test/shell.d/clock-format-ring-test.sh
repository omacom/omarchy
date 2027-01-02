#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test "clock custom format cycle" <<'JS'
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')

const horizontalPresets = clock.clockFormats(false)
const verticalPresets = clock.clockFormats(true)
const customFormat = 'ddd HH:mm:ss'
const defaultAlt = "d MMMM 'W'ww yyyy"

function cycle(format, alt, custom, vertical, clicks) {
  const key = vertical ? 'verticalFormat' : 'format'
  const customKey = vertical ? 'verticalCustomFormat' : 'customFormat'
  let entry = { [key]: format, [key + 'Alt']: alt, [customKey]: custom }
  const saved = []
  for (let i = 0; i < clicks; i++) {
    entry = clock.nextClockFormatSettings(entry, vertical)
    saved.push(entry[key])
  }
  return { saved, alt: entry[key + 'Alt'], custom: entry[customKey], entry }
}

// Starting on a preset walks every preset in order, wraps cleanly, and never
// invents a customFormat entry.
{
  const walk = cycle(horizontalPresets[9], defaultAlt, '', false, 11)
  assertDeepEqual(walk.saved.slice(0, 10), horizontalPresets, 'the presets cycle in order')
  assertEqual(walk.saved[10], horizontalPresets[0], 'the ring wraps after the last preset')
  assertEqual(walk.alt, defaultAlt, 'a preset walk leaves formatAlt untouched')
  assertEqual(walk.custom, '', 'a preset walk leaves customFormat unset')
}

// A custom format is remembered separately so cycling through all ten presets
// brings it back on the eleventh click without clobbering formatAlt.
{
  const walk = cycle(customFormat, defaultAlt, '', false, 12)
  assertEqual(walk.saved[0], horizontalPresets[0], 'the click after a custom format starts the presets')
  assertDeepEqual(walk.saved.slice(0, 10), horizontalPresets, 'all ten presets follow the custom format')
  assertEqual(walk.saved[10], customFormat, 'the custom format returns on the eleventh click')
  assertEqual(walk.saved[11], horizontalPresets[0], 'the custom format wraps into the first preset')
  assertEqual(walk.alt, defaultAlt, 'formatAlt stays untouched when saving a custom format')
  assertEqual(walk.custom, customFormat, 'the custom format is saved in customFormat')
}

assertEqual(cycle(customFormat, '', '', false, 11).saved[10], customFormat, 'an empty alternate also keeps the custom format in the cycle')

// Replacing the active format with another custom pattern drops the old saved
// custom format on the next cycle instead of resurrecting it.
{
  const firstWalk = cycle(customFormat, defaultAlt, '', false, 3)
  const replacement = 'HH:mm:ss'
  const secondWalk = cycle(replacement, defaultAlt, firstWalk.custom, false, 12)
  assertDeepEqual(secondWalk.saved.slice(0, 10), horizontalPresets, 'presets still walk after changing to a new custom format')
  assertEqual(secondWalk.saved[10], replacement, 'the new custom format returns on the eleventh click')
  assert(!secondWalk.saved.includes(customFormat), 'the replaced custom format never returns once superseded')
  assertEqual(secondWalk.custom, replacement, 'customFormat updates to the new custom format')
}

// A user-configured custom formatAlt stays intact alongside a custom format,
// giving a 12-entry cycle containing all ten presets plus both custom patterns.
{
  const customAlt = "hh 'h' mm"
  const walk = cycle(customFormat, customAlt, '', false, 13)
  assertDeepEqual(walk.saved.slice(0, 10), horizontalPresets, 'presets precede both custom entries')
  assertEqual(walk.saved[10], customAlt, 'a custom formatAlt stays intact in the ring')
  assertEqual(walk.saved[11], customFormat, 'the custom format follows formatAlt')
  assertEqual(walk.saved[12], horizontalPresets[0], 'the 12-entry ring wraps to the first preset')
  assertEqual(walk.alt, customAlt, 'custom formatAlt is never overwritten')
}

// Editing just the alternate while it is displayed must not promote its old value.
{
  const { entry } = cycle(customFormat, "hh 'h' mm", '', false, horizontalPresets.length + 1)
  entry.formatAlt = 'HH:mm:ss'
  const step = clock.nextClockFormatSettings(entry, false)
  assertEqual(step.customFormat, customFormat, 'editing formatAlt preserves the saved pattern')
  assertEqual(step.formatAlt, 'HH:mm:ss', 'the edited alternate survives the next click')
}

// Setting both format and formatAlt to the same custom pattern deduplicates cleanly.
{
  const walk = cycle(customFormat, customFormat, '', false, 12)
  assertEqual(walk.saved[10], customFormat, 'matching format and formatAlt still return on click 11')
  assertEqual(walk.custom, '', 'matching formatAlt avoids duplicating into customFormat')
}

// Vertical bars use the same transition with vertical presets and custom key.
{
  const verticalCustom = 'HH\nmm\nss'
  const verticalAlt = "dd\nMMM\n'W'ww\n''yy"
  const walk = cycle(verticalCustom, verticalAlt, '', true, 6)
  assertEqual(walk.saved[0], verticalPresets[0], 'the click after a vertical custom format starts the vertical presets')
  assertDeepEqual(walk.saved.slice(0, 4), verticalPresets, 'all four vertical presets follow the custom format')
  assertEqual(walk.saved[4], verticalCustom, 'the vertical custom format returns on the fifth click')
  assertEqual(walk.saved[5], verticalPresets[0], 'the vertical ring wraps into the first preset')
  assertEqual(walk.custom, verticalCustom, 'verticalCustomFormat stores the vertical custom format')

  const replaced = cycle('HH\nmm\nss\nAP', verticalAlt, walk.custom, true, 5)
  assertEqual(replaced.saved[4], 'HH\nmm\nss\nAP', 'a new vertical custom format supersedes the old one')
  assert(!replaced.saved.includes(verticalCustom), 'the superseded vertical custom format does not return')
}
JS
