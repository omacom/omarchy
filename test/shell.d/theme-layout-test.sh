#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const strict = require('assert/strict')
const { lay, split } = requireFromRoot('shell/services/ThemeLayout.js')
const copy = value => JSON.parse(JSON.stringify(value))

const own = {
  version: 1, idle: { lock: 300 }, plugins: [{ id: 'acme.panel' }],
  bar: { id: 'acme.bar', position: 'top', transparent: false, layout: {
    left: ['omarchy.menu', { id: 'acme.vpn' }],
    center: [{ id: 'omarchy.clock', format: 'HH:mm', weekStartDay: 1 }],
    right: [{ id: 'omarchy.elsewhen', cities: ['Oslo'] }, { id: 'omarchy.weather', source: '~/x.qml' }],
  } },
  dock: { position: 'left', autohide: true, pinned: ['a'] },
}
const theme = {
  bar: { id: null, position: 'bottom', background: 'opaque', transparent: null, layout: {
    left: [{ id: 'omarchy.menu', label: 'Start' }, { id: 'omarchy.weather' }], center: [],
    right: [{ id: 'omarchy.elsewhen' }, { id: 'omarchy.clock', format: 'h:mm AP' }],
  } },
  dock: { visibility: 'off', autohide: null },
  desktop: { side: 'left' },
}
const before = copy([own, theme])
const shown = lay(own, theme)
strict.deepEqual(shown, {
  version: 1, idle: { lock: 300 }, plugins: [{ id: 'acme.panel' }],
  bar: { position: 'bottom', background: 'opaque', layout: {
    left: [{ id: 'omarchy.menu', label: 'Start' }, { id: 'omarchy.weather' }], center: [],
    right: [{ id: 'omarchy.elsewhen', cities: ['Oslo'] }, { id: 'omarchy.clock', format: 'h:mm AP', weekStartDay: 1 }],
  } },
  dock: { position: 'left', pinned: ['a'], visibility: 'off' },
  desktop: { side: 'left' },
})
strict.deepEqual(lay(own, {}), own)
strict.deepEqual(split(shown, own, theme), { own, edits: { bar: {}, dock: {}, desktop: {} } })

const pinned = copy(shown)
pinned.dock.pinned.push('b'); pinned.dock.visibility = 'always'; pinned.idle.lock = 9
strict.deepEqual(split(pinned, own, theme), {
  own: { ...own, idle: { lock: 9 }, dock: { ...own.dock, pinned: ['a', 'b'] } }, edits: { bar: {}, dock: { visibility: 'always' }, desktop: {} },
})

// A theme's other mode can leave out what the user changed in this one.
const edits = { bar: { position: 'left' } }
const light = { dock: { visibility: 'off' } }
strict.deepEqual(lay(own, light, edits).bar, own.bar)
strict.deepEqual(split(lay(own, light, edits), own, light, edits), { own, edits: { ...edits, dock: {} } })
const same = { bar: { position: 'left' } }
strict.deepEqual(split(lay(own, same, edits), own, same, edits).edits, edits, 'nor is one its other mode agrees with dropped')

// A theme can style widgets where the user has them, on a bar that stays theirs.
const styling = { bar: { position: 'bottom', widgets: [{ id: 'omarchy.clock', format: 'h:mm AP' }, { id: 'omarchy.menu', label: 'Start' }, { id: 'omarchy.weather', label: 'x' }, { id: 'omarchy.audio', label: 'y' }] } }
const clocks = copy(own)
clocks.bar.layout.right.push({ id: 'omarchy.clock' })
const styled = lay(clocks, styling)
strict.deepEqual(styled.bar.layout, {
  left: [{ id: 'omarchy.menu', label: 'Start' }, { id: 'acme.vpn' }],
  center: [{ id: 'omarchy.clock', format: 'h:mm AP', weekStartDay: 1 }],
  right: [...own.bar.layout.right, { id: 'omarchy.clock', format: 'h:mm AP' }],
})
const moved = copy(styled)
moved.bar.layout.left.push({ id: 'acme.mail' })
moved.bar.layout.center[0].weekStartDay = 0
const kept = split(moved, clocks, styling)
strict.deepEqual(kept.own.bar, { ...clocks.bar, layout: {
  left: [{ id: 'omarchy.menu' }, { id: 'acme.vpn' }, { id: 'acme.mail' }],
  center: [{ id: 'omarchy.clock', format: 'HH:mm', weekStartDay: 0 }], right: clocks.bar.layout.right,
} }, "a changed bar is the user's own, without the theme's styles")
strict.deepEqual(kept.edits, { bar: {} })
moved.bar.layout.center[0].format = 'HH'
const restyled = split(moved, clocks, styling)
strict.deepEqual(restyled.own, kept.own)
strict.deepEqual(restyled.edits.bar.widgets[0], { id: 'omarchy.clock', format: 'HH' })
strict.equal(lay(restyled.own, styling, restyled.edits).bar.layout.center[0].format, 'HH', "a changed style is for this theme")

// A lock screen of the user's own, under a theme's, under a change made to that.
const locked = { ...own, lock: { layout: 'clock', blur: false } }
const lockTheme = { lock: { layout: 'splash' } }
strict.deepEqual(lay(locked, lockTheme).lock, { layout: 'splash', blur: false })
const relocked = split({ ...locked, lock: { layout: 'corner', blur: true } }, locked, lockTheme)
strict.deepEqual([relocked.own.lock, relocked.edits.lock], [{ layout: 'clock', blur: true }, { layout: 'corner' }])

// Its clock is as the bar's.
const { timeFormat } = requireFromRoot('shell/plugins/lock/ClockFormat.js')
const clock = (settings, position) => timeFormat({ position, layout: { left: ['omarchy.menu', null], center: [{ id: 'omarchy.clock', ...settings }] } })
strict.equal(clock({ format: 'dddd h:mm AP' }), 'h:mm AP')
strict.equal(clock({ format: "HH:mm 'at sea'" }), 'HH:mm')
strict.equal(clock({}), 'HH:mm')
strict.equal(clock({ format: 'h:mm AP', verticalFormat: 'HH\nmm' }, 'left'), 'HH:mm')
strict.equal(clock({ format: "d MMMM 'W'ww yyyy" }), '', 'a bar with only the date leaves it to the region')
strict.equal(timeFormat(undefined), '')

// Any run of edits shows as made, and leaves what the theme covers alone.
let seed = 7
const pick = n => (seed = (seed * 48271) % 2147483647) % n
for (let run = 0; run < 2000; run++) {
  let parts = { own, edits: {} }
  for (let step = 0; step < 5; step++) {
    const next = lay(parts.own, theme, parts.edits)
    const sections = Object.values(next.bar.layout)
    const section = sections[pick(sections.length)]
    const at = pick(section.length + 1)
    ;[
      () => { next.bar.position = ['top', 'left', 'bottom'][pick(3)] },
      () => { delete next.bar.background },
      () => { next.bar.id = 'acme.bar' },
      () => { section.splice(at, 1) },
      () => { const [w] = section.splice(at, 1); if (w) sections[pick(sections.length)].push(w) },
      () => { if (section[at]) section[at][['format', 'cities', 'label'][pick(3)]] = pick(9) },
      () => { if (section[at]) delete section[at][['format', 'cities', 'label'][pick(3)]] },
      () => { section.push({ id: ['acme.0', 'omarchy.clock', 'omarchy.audio'][pick(3)] }) },
      () => { next.dock.pinned = [String(pick(9))]; next.dock.visibility = 'always' },
      () => { next.desktop = { side: 'right' } },
    ][pick(10)]()
    parts = split(next, parts.own, theme, parts.edits)
    strict.deepEqual(lay(parts.own, theme, parts.edits), next, `run ${run}, step ${step}`)
  }
  strict.deepEqual({ ...parts.own, dock: { ...parts.own.dock, pinned: ['a'] } }, own)
}
strict.deepEqual([own, theme], before, 'nothing is changed in place')
pass("a theme's layout goes over the user's and comes off again")
JS

export HOME="$(mktemp -d)"
trap 'rm -rf "$HOME"' EXIT
state="$HOME/.local/state/omarchy"
mkdir -p "$state/current"
echo mine >"$state/current/theme.name"
echo '{"mine":{"dock":{"visibility":"always"},"bar":{"position":"left"}},"other":{"dock":{"visibility":"always"}}}' >"$state/theme-layout-edits.json"
env -u WAYLAND_DISPLAY XDG_RUNTIME_DIR="$HOME" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" omarchy-dock defaults >/dev/null 2>&1 || fail "dock defaults works without a shell"
[[ $(<"$state/theme-layout-edits.json") == '{"mine":{"bar":{"position":"left"}},"other":{"dock":{"visibility":"always"}}}' ]] || fail "dock defaults drops the changes to this theme's dock" "$(<"$state/theme-layout-edits.json")"
pass "dock defaults drops the changes to this theme's dock, with no shell running"

echo '{"mine":{"lock":{"layout":"corner","blur":false}},"other":{"lock":{"layout":"corner"}}}' >"$state/theme-layout-edits.json"
env -u WAYLAND_DISPLAY XDG_RUNTIME_DIR="$HOME" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" omarchy-lock-screen layout theme >/dev/null 2>&1 || fail "the theme's lock screen comes back without a shell"
[[ $(<"$state/theme-layout-edits.json") == '{"mine":{"lock":{"blur":false}},"other":{"lock":{"layout":"corner"}}}' ]] || fail "only the layout picked over this theme's lock screen is dropped" "$(<"$state/theme-layout-edits.json")"
pass "only the layout picked over this theme's lock screen is dropped"
