#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test "tray model helpers" <<'JS'
const tray = requireFromRoot('shell/plugins/bar/widgets/TrayModel.js')

assert(tray.itemNamed({ id: 'dropbox-client' }, 'dropbox'), 'tray matches item ids')
assert(tray.itemNamed({ title: 'Dropbox' }, 'dropbox'), 'tray matches item titles')
assert(tray.itemNamed({ tooltipTitle: 'LocalSend' }, 'localsend'), 'tray matches item tooltips')
assert(!tray.itemNamed({ id: 'nextcloud' }, 'dropbox'), 'tray ignores items named for something else')

const layout = {
  left: [{ id: 'omarchy.menu' }],
  center: [],
  right: [{ id: 'omarchy.dropbox' }, { id: 'omarchy.tray' }]
}

assert(tray.layoutHasWidget(layout, 'omarchy.dropbox'), 'tray finds dedicated dropbox widget in layout')
assert(tray.ownedByOmarchy({ id: 'dropbox' }, layout), 'tray suppresses dropbox when dedicated widget is in bar')
assert(!tray.ownedByOmarchy({ id: 'dropbox' }, { left: [], center: [], right: [] }), 'tray keeps dropbox when dedicated widget is absent')
assert(tray.ownedByOmarchy({ id: 'qlBCprNUqU', title: 'localsend' }, { left: [], center: [], right: [] }), 'tray suppresses localsend regardless of layout')
assert(!tray.ownedByOmarchy({ id: 'nextcloud' }, layout), 'tray keeps unrelated tray items')
assert(tray.ownedByOmarchy({ id: 'superwhisper' }, { left: [], center: [], right: [{ id: 'superwhisper.panel' }] }), 'tray suppresses superwhisper when its panel widget is in bar')
assert(!tray.ownedByOmarchy({ id: 'superwhisper' }, { left: [], center: [], right: [] }), 'tray keeps superwhisper when its panel widget is absent')
assert(tray.ownedByOmarchy({ id: 'dropbox' }, { left: [], center: [], right: [{ id: 'omarchy.tray' }], tray: [{ id: 'omarchy.dropbox' }] }), 'tray suppresses dropbox when its widget is in the tray section')

// Prewarmed Chromium-based browsers register chrome_status_icon_* via
// background mode, while Electron apps also reuse that id prefix.
assert(tray.ownedByOmarchy({ id: 'chrome_status_icon_1', tooltipTitle: 'Google Chrome' }, { left: [], center: [], right: [] }), 'tray suppresses prewarmed Google Chrome status icon regardless of layout')
assert(tray.ownedByOmarchy({ id: 'chrome_status_icon_2', title: 'Chromium' }, { left: [], center: [], right: [] }), 'tray suppresses prewarmed Chromium status icon')
assert(tray.ownedByOmarchy({ id: 'chrome_status_icon_1', tooltipTitle: 'Brave' }, { left: [], center: [], right: [] }), 'tray suppresses prewarmed Brave status icon')
assert(!tray.ownedByOmarchy({ id: 'chrome_status_icon_1', title: 'Slack', tooltipTitle: 'Slack' }, { left: [], center: [], right: [] }), 'tray keeps Electron apps that share the chrome_status_icon_ id prefix')
assert(!tray.ownedByOmarchy({ id: 'chrome_status_icon_1', title: '', tooltipTitle: '' }, { left: [], center: [], right: [] }), 'tray keeps unlabeled chrome_status_icon_ items')

// Wine needs a double-click's second activate to see a double-click; a native
// app that toggles its window on each activate would close again.
assert(tray.activatesOnDoubleClick({ id: 'wine-0x200d4-0' }), 'a double-click activates a Wine item again')
assert(!tray.activatesOnDoubleClick({ id: 'qbittorrent' }), 'a double-click activates a native item once')
assert(!tray.activatesOnDoubleClick({ id: 'wine-0x200d4-0', onlyMenu: true }), 'a double-click on a menu-only Wine item activates nothing more')

// The bar outlines as much of the tray section as the sliding drawer shows,
// never past the drawer.
assertDeepEqual(tray.shownSpan(0, 100, 20, 30), { start: 20, length: 30 }, 'a section inside the open drawer shows whole')
assertDeepEqual(tray.shownSpan(0, 40, 20, 30), { start: 20, length: 20 }, 'a section past the drawer\'s far edge is cut there')
assertDeepEqual(tray.shownSpan(10, 100, 0, 30), { start: 10, length: 20 }, 'a section sliding in from behind the drawer\'s near edge is cut there')
assertEqual(tray.shownSpan(0, 10, 50, 30), null, 'a section still outside the drawer shows nothing')
assertDeepEqual(tray.shownSpan(0, 50, 50.5, 0), { start: 50, length: 0 }, 'an empty section shows on the drawer\'s edge once within a pixel of it')
assertEqual(tray.shownSpan(0, 50, 52, 0), null, 'an empty section further out shows nothing')
JS
