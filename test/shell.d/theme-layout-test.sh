#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A theme's bar, dock and desktop icons go over the user's own shell.json, which
# has to come out of it as it went in.
run_node_test <<'JS'
const strict = require('assert/strict')
const { lay, split: splitWith } = requireFromRoot('shell/services/ThemeLayout.js')
const split = (next, own, theme, original = theme) => splitWith(next, own, theme, original)
const copy = value => JSON.parse(JSON.stringify(value));

const own = {
  version: 1, idle: { lock: 300 }, plugins: [{ id: 'acme.panel' }],
  bar: { id: 'acme.bar', position: 'top', transparent: false, layout: {
    left: ['omarchy.menu', { id: 'acme.vpn', label: 'A' }],
    center: [{ id: 'omarchy.clock', format: 'HH:mm', weekStartDay: 1 }],
    right: [{ id: 'omarchy.elsewhen', cities: ['Oslo'] }, { id: 'script', type: 'command', exec: 'true' }],
  } },
  dock: { position: 'left', autohide: true, pinned: ['a'] },
};
const theme = {
  bar: { id: null, position: 'bottom', background: 'opaque', transparent: null, layout: {
    left: [{ id: 'omarchy.menu', label: 'Start' }, { id: 'omarchy.window-list' }], center: [],
    right: [{ id: 'omarchy.elsewhen' }, { id: 'omarchy.clock', format: 'h:mm AP' }],
  } },
  dock: { visibility: 'off', autohide: null },
  desktop: { side: 'left' },
};
const before = copy([own, theme]);
const shown = lay(own, theme);
strict.equal(shown.bar.position, 'bottom');
strict.ok(!('id' in shown.bar) && !('transparent' in shown.bar), "the user's own bar gives way");
strict.deepEqual(shown.bar.layout.left[0], { id: 'omarchy.menu', label: 'Start' });
strict.deepEqual(shown.bar.layout.right, [{ id: 'omarchy.elsewhen', cities: ['Oslo'] }, { id: 'omarchy.clock', format: 'h:mm AP', weekStartDay: 1 }]);
strict.deepEqual(shown.dock, { position: 'left', pinned: ['a'], visibility: 'off' });
strict.deepEqual(lay(own, {}), own);

const edit = change => {
  const next = copy(shown);
  change(next);
  const parts = split(next, own, theme);
  strict.deepEqual(lay(parts.own, parts.theme), next, 'what is saved shows as it did');
  return parts;
};
const mine = change => edit(change).own;
strict.deepEqual(split(shown, own, theme).own, { ...own, bar: { ...own.bar, layout: { ...own.bar.layout, left: [{ id: 'omarchy.menu' }, { id: 'acme.vpn', label: 'A' }] } } });
strict.deepEqual(mine(c => { c.bar.position = 'right'; c.bar.layout.left.pop(); }).bar.position, 'top', "changes to the theme's part leave the user's alone");
strict.deepEqual(mine(c => { c.bar.layout.right[0].cities.push('Rome'); }).bar.layout.right[0].cities, ['Oslo', 'Rome'], "a widget's own settings are the user's");
strict.equal(mine(c => { c.bar.layout.right[1].format = 'ss'; }).bar.layout.center[0].format, 'HH:mm');
strict.ok(!('weekStartDay' in mine(c => { delete c.bar.layout.right[1].weekStartDay; }).bar.layout.center[0]));
strict.deepEqual(mine(c => { c.dock.pinned.push('b'); c.idle.lock = 9; }).dock, { position: 'left', autohide: true, pinned: ['a', 'b'] });
strict.ok(mine(c => { c.bar.layout.right.push({ id: 'acme.new' }); }).bar.layout.right.some(w => w.id === 'acme.new'), 'a plugin just added stays');
strict.ok(mine(c => { c.bar.layout.right.push({ id: 'omarchy.new' }); }).bar.layout.right.some(w => w.id === 'omarchy.new'), 'and so does a widget an update adds');


const clock = c => c.bar.layout.center[0];
const bare = copy(theme); bare.bar.layout.right.pop();
const put = copy(lay(own, bare)); put.bar.layout.right.push({ id: 'omarchy.clock' });
const restored = split(put, own, bare);
strict.deepEqual(clock(restored.own), clock(own), "a widget put back on the bar has the user's settings");
strict.equal(lay(restored.own, restored.theme).bar.layout.right[1].format, 'HH:mm');
const twice = copy(theme); twice.bar.layout.left.push({ id: 'omarchy.clock' });
strict.deepEqual(clock(split(lay(own, twice), own, twice).own), clock(own), "a widget listed twice leaves the user's settings");
const code = copy(own); clock(code).source = '~/x.qml';
strict.ok(!JSON.stringify(lay(code, theme)).includes('x.qml'), "a theme's widget never takes on the user's own file");

// Taken off the bar, put back, then changed: still the theme's setting.
let after = { own, theme };
for (const change of [r => r.pop(), r => r.push({ id: 'omarchy.clock' }), r => { r[1].format = 'ss'; }]) {
  const next = lay(after.own, after.theme);
  change(next.bar.layout.right);
  after = split(next, after.own, after.theme, theme);
}
strict.equal(clock(after.own).format, 'HH:mm');
strict.equal(lay(after.own, after.theme).bar.layout.right[1].format, 'ss');

const barless = { version: 1, plugins: [] };
const only = { bar: { position: 'bottom' } };
const normalized = lay(barless, only); normalized.bar.layout = { left: [], right: [] }; normalized.desktop = { side: 'left' };
strict.deepEqual(split(normalized, barless, only).own, { ...barless, desktop: { side: 'left' } }, 'the fallback bar stays');
strict.ok(split({ ...barless, bar: { layout: { left: ['x'] } } }, barless, { dock: { visibility: 'off' } }).own.bar, "a theme without a bar leaves the user's");

// Any run of edits saves what is shown, and leaves the rest of the user's bar.
let seed = 7;
const pick = n => (seed = (seed * 48271) % 2147483647) % n;
for (let run = 0; run < 3000; run++) {
  let parts = { own: copy(own), theme: copy(theme) };
  for (let step = 0; step < 5; step++) {
    const next = lay(parts.own, parts.theme);
    const sections = Object.values(next.bar.layout);
    const section = sections[pick(sections.length)];
    const at = pick(section.length + 1);
    [
      () => { next.bar.position = ['top', 'left'][pick(2)]; },
      () => { delete next.bar.background; },
      () => { next.bar.id = 'acme.bar'; },
      () => { section.splice(at, 1); },
      () => { const [w] = section.splice(at, 1); if (w) sections[pick(sections.length)].push(w); },
      () => { if (section[at]) section[at][['format', 'cities', 'label'][pick(3)]] = pick(9); },
      () => { if (section[at]) delete section[at][['format', 'cities', 'label'][pick(3)]]; },
      () => { const id = 'acme.' + pick(3); if (!JSON.stringify(next).includes(id)) section.push({ id }); },
      () => { next.plugins.splice(pick(next.plugins.length + 1), 1); },
      () => { next.dock.pinned = [String(pick(9))]; next.dock.visibility = 'always'; },
      () => { delete next.desktop; },
    ][pick(11)]();
    const saved = split(next, parts.own, parts.theme, theme);
    const again = lay(saved.own, saved.theme);
    const sorted = c => ({ ...c, desktop: c.desktop || {} });
    strict.deepEqual(sorted(again), sorted(next), `run ${run}, step ${step}`);
    parts = saved;
  }
  strict.equal(parts.own.bar.position, 'top');
  strict.equal(parts.own.bar.transparent, false);
  strict.equal(parts.own.bar.id, 'acme.bar');
  strict.ok(parts.own.bar.layout.right.some(w => w.id === 'script'));
}
strict.deepEqual([own, theme], before, 'nothing is changed in place');
pass("a theme's layout goes over the user's and comes off again")
JS
