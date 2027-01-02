#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const menu = requireFromRoot('shell/plugins/menu/MenuModel.js')
const defaultMenuJsonc = fs.readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8')

const snapshotTitle = 'Snapshot 12 (4.0.5-1 (255bb001a) · Dec 2 00:07)'
const [snapshotLabel, snapshotDetail] = menu.snapshotTitleParts(snapshotTitle)
assertDeepEqual(
  [snapshotLabel, snapshotDetail],
  ['Snapshot 12', 'Dec 2 00:07 · 4.0.5-1 (255bb001a)'],
  'snapshot rows show the date before the version and nested commit hash'
)
assertDeepEqual(
  menu.snapshotTitleParts('Snapshot 12 (update)'),
  ['Snapshot 12', 'update'],
  'snapshot titles without a date retain their description'
)
assertDeepEqual(
  menu.snapshotTitleParts('Snapshot 12 (manual · update · Dec 2 00:07)'),
  ['Snapshot 12', 'Dec 2 00:07 · manual · update'],
  'snapshot descriptions can contain the separator before the date'
)
assertDeepEqual(
  menu.matchesQuery({}, { id: 'recovery.12', label: snapshotLabel, description: snapshotDetail, snapshotTitle }, '4.0', true),
  true,
  'snapshot rows in custom menus remain searchable by version substring'
)

assertDeepEqual(
  menu.summonAction("omarchy-shell shell summon omarchy.speedtest"),
  { id: 'omarchy.speedtest', payload: '{}' },
  'menu runs a bare summon action in-process'
)
assertDeepEqual(
  menu.summonAction(`omarchy-shell shell summon omarchy.image-picker '{"source":"themes"}'`),
  { id: 'omarchy.image-picker', payload: '{"source":"themes"}' },
  'menu keeps a single-quoted summon payload'
)
assertEqual(menu.summonAction("omarchy-shell shell summon omarchy.speedtest && echo done"), null, 'menu leaves compound summon commands to bash')
assertEqual(menu.summonAction(`omarchy-shell shell summon omarchy.x "$(id)"`), null, 'menu leaves shell-expanded payloads to bash')
assertEqual(menu.summonAction("omarchy-theme-set nord"), null, 'menu leaves ordinary actions to bash')

const parsed = menu.parseMenuJsonc(`
{
  // comment
  "items": {
    "root": { "label": "Go" },
    "style": { "label": "Style" },
    "style.theme": {
      "label": "Themes",
      "aliases": "theme",
      "description": "appearance colors",
      "action": "omarchy-theme-set"
    },
  },
}
`)

assertEqual(parsed.length, 3, 'menu parses JSONC with comments and trailing commas')
assertDeepEqual(
  parsed.find(item => item.id === 'style.theme'),
  {
    id: 'style.theme',
    parent: 'style',
    kind: 'action',
    icon: '',
    iconFont: '',
    label: 'Themes',
    title: '',
    target: '',
    description: 'appearance colors',
    action: 'omarchy-theme-set',
    provider: '',
    aliases: ['theme'],
    searchTerms: [],
    when: '',
    checked: '',
    disabled: '',
    alt: '',
    ctrl: '',
    important: false,
    localSearch: false,
    belowList: false
  },
  'menu normalizes parsed items'
)

// A watched file read mid-write must keep the rows already there, never
// replace them with nothing, or the menu opens empty until the shell restarts.
const shippedMenu = fs.readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8')
const goodRows = menu.parseMenuJsonc(shippedMenu)
assert(goodRows.length > 0, 'menu reads the shipped file')
assertEqual(menu.keepMenuRows(goodRows, shippedMenu.slice(0, Math.floor(shippedMenu.length / 2)), true), goodRows, 'menu keeps its rows when the shipped file is read half-written')
assertEqual(menu.keepMenuRows(goodRows, '', true), goodRows, 'menu keeps its rows when the shipped file is read empty')
assertEqual(menu.keepMenuRows(goodRows, '[]', true), goodRows, 'menu keeps its rows when the shipped file reads as something other than a menu')
assertDeepEqual(menu.keepMenuRows(goodRows, '{"items": {"root": {"label": "Go"}}}', true).map(item => item.id), ['root'], 'menu takes the finished file once it reads whole')
assertDeepEqual(menu.keepMenuRows([], shippedMenu, true), goodRows, 'menu takes the shipped file on its first whole read')
const userRows = menu.parseMenuJsonc('{"tools": {"label": "Tools"}}')
assertEqual(menu.keepMenuRows(userRows, '{"tools": {', false), userRows, 'menu keeps the user extension while it is read half-saved')
assertDeepEqual(menu.keepMenuRows(userRows, '// all commented out\n', false), [], 'menu drops the user extension once it is emptied')

const user = [
  menu.normalizeItem('style.theme', { label: 'Theme picker', aliases: ['theme', 'colors'], action: 'custom-theme' }),
  menu.normalizeItem('tools', { label: 'Tools' })
]
const merged = menu.mergeMenuSources(parsed, user)
assertEqual(merged.items['style.theme'].label, 'Theme picker', 'menu user entries override default entries')
assertEqual(merged.items['style.theme'].order, 2, 'menu preserves original order on override')
assert(merged.items.root, 'menu injects root when merging sources')

assertEqual(menu.slugify('Power Saver!'), 'power-saver', 'menu slugifies provider rows')
assertEqual(menu.pathFor(merged.items, 'style.theme'), 'Style › Theme picker', 'menu builds item paths')
assertEqual(menu.parentPathFor(merged.items, 'style.theme'), 'Style', 'menu builds parent paths')
assert(menu.isDescendantOf(merged.items, 'style.theme', 'style'), 'menu detects descendants')
assertEqual(menu.childCount(merged.items, merged.itemOrder, 'style'), 1, 'menu counts children')
assertEqual(menu.labelFor({ id: 'style.theme', label: 'Theme', checked: 'cmd' }, { 'style.theme': true }), 'Theme ✓', 'menu appends checked marker')
assertEqual(menu.labelFor({ id: 'install.browser.zen', label: 'Zen', disabled: 'cmd' }, {}, { 'install.browser.zen': true }), 'Zen ✓', 'menu marks a disabled row as something you already have')
assertEqual(menu.labelFor({ id: 'install.browser.zen', label: 'Zen', disabled: 'cmd' }, {}, { 'install.browser.zen': false }), 'Zen', 'menu leaves an uninstalled row unmarked')

const visibilityItems = {
  hardware: menu.normalizeItem('hardware', { label: 'Hardware' }),
  laptop: menu.normalizeItem('hardware.laptop', { label: 'Laptop', when: 'is-laptop', action: 'toggle-laptop' }),
  nested: menu.normalizeItem('nested', { label: 'Nested' }),
  branch: menu.normalizeItem('nested.branch', { label: 'Branch' }),
  leaf: menu.normalizeItem('nested.branch.leaf', { label: 'Leaf', when: 'has-leaf', action: 'run-leaf' }),
  dynamic: menu.normalizeItem('dynamic', { label: 'Dynamic', provider: 'items', when: 'has-dynamic' })
}
const visibilityOrder = Object.keys(visibilityItems)
assert(!menu.isVisible(visibilityItems, visibilityOrder, { 'hardware.laptop': false }, visibilityItems.hardware), 'menu hides a submenu with no visible children')
assert(menu.isVisible(visibilityItems, visibilityOrder, { 'hardware.laptop': true }, visibilityItems.hardware), 'menu shows a submenu with a visible child')
assert(!menu.isVisible(visibilityItems, visibilityOrder, { 'nested.branch.leaf': false }, visibilityItems.nested), 'menu hides recursively empty submenus')
assert(menu.isVisible(visibilityItems, visibilityOrder, {}, visibilityItems.dynamic), 'menu keeps provider-backed submenus visible')
const dynamicJump = menu.normalizeItem('dynamic.jump', { label: 'Jump', target: 'dynamic' })
const guardedDynamicJump = menu.normalizeItem('guarded.jump', { label: 'Jump', target: 'dynamic', when: 'has-dynamic' })
const jumpItems = { ...visibilityItems, 'dynamic.jump': dynamicJump, 'guarded.jump': guardedDynamicJump }
const jumpOrder = visibilityOrder.concat(['dynamic.jump', 'guarded.jump'])
assert(menu.isVisible(jumpItems, jumpOrder, {}, dynamicJump), 'menu keeps a link to a provider-backed submenu visible')
assert(!menu.isVisible(jumpItems, jumpOrder, { dynamic: false }, dynamicJump), 'an unloaded provider does not make a link to a hidden submenu visible')
assert(!menu.isVisible(jumpItems, jumpOrder, { 'guarded.jump': false }, guardedDynamicJump), 'menu hides a link to a provider-backed submenu its when guard hid')

// `disabled:` is the softer guard: the row stays listed and only loses the
// cursor, which is how an already-installed app keeps its place in Install.
const installed = menu.normalizeItem('install.browser.zen', { label: 'Zen', disabled: 'omarchy-pkg-present zen-browser-bin', action: 'install-zen' })
assert(menu.isVisible({ 'install.browser.zen': installed }, ['install.browser.zen'], { 'install.browser.zen': false }, installed), 'menu keeps a disabled row visible')
assert(menu.isDisabled({ 'install.browser.zen': true }, installed), 'menu disables a row whose disabled: succeeded')
assert(!menu.isDisabled({ 'install.browser.zen': false }, installed), 'menu leaves a row selectable when its disabled: failed')
assert(!menu.isDisabled({ 'install.browser.zen': true }, visibilityItems.laptop), 'menu never disables a row that declares no disabled:')

// `alt:` and `ctrl:` swap a row for another entry while Alt or Ctrl is held,
// unless that entry's own guards rule it out on this machine.
const altItems = {
  'system.reboot': menu.normalizeItem('system.reboot', { label: 'Reboot', alt: 'system.firmware', ctrl: 'system.tiny', action: 'reboot' }),
  'system.firmware': menu.normalizeItem('system.firmware', { label: 'Reboot to BIOS', when: 'uefi', disabled: 'busy', action: 'firmware' }),
  'system.tiny': menu.normalizeItem('system.tiny', { label: 'Reboot into Tiny', action: 'tiny' }),
  'system.lock': menu.normalizeItem('system.lock', { label: 'Lock', alt: 'system', action: 'lock' }),
  system: menu.normalizeItem('system', { label: 'System' })
}
assertEqual(menu.altVariant(altItems, { 'system.firmware': true }, {}, altItems['system.reboot']).id, 'system.firmware', 'menu swaps a row for its alt stand-in')
assertEqual(menu.altVariant(altItems, {}, {}, altItems['system.reboot'], 'ctrl').id, 'system.tiny', 'menu swaps a row for its ctrl stand-in')
assertEqual(menu.altVariant(altItems, { 'system.firmware': false }, {}, altItems['system.reboot']), null, 'menu keeps the row when the stand-in is guarded out')
assertEqual(menu.altVariant(altItems, { 'system.firmware': true }, { 'system.firmware': true }, altItems['system.reboot']), null, 'menu keeps the row when the stand-in is disabled')
assertEqual(menu.altVariant(altItems, {}, {}, altItems['system.lock']), null, 'menu only swaps a row for an action')
assertDeepEqual(menu.altVariantIds(altItems, Object.keys(altItems)), { 'system.firmware': true, 'system.tiny': true }, 'menu hides only entries that can stand in for another row')
assert(
  menu.displayRow({ 'install.browser.zen': installed }, ['install.browser.zen'], {}, { 'install.browser.zen': true }, installed, '', 0).disabled,
  'menu display rows carry their disabled state'
)

const entry = merged.items['style.theme']
assert(menu.matchesQuery(merged.items, entry, 'theme', true), 'menu matches labels and aliases')
assert(menu.matchesQuery(merged.items, entry, 'colors', true), 'menu matches aliases')
assert(!menu.matchesQuery(merged.items, entry, 'missing', true), 'menu rejects missing terms')
assert(!menu.matchesQuery(merged.items, entry, 'theme', false), 'menu hides invisible matches')
assert(menu.searchScore(merged.items, entry, 'theme') < menu.searchScore(merged.items, entry, 'appearance'), 'menu scores name matches above description matches')

const localItem = menu.normalizeItem('appearance.background.loops.auto', { label: 'Auto', localSearch: true, action: 'omarchy-theme-bg-loops auto' })
assert(!menu.matchesQuery({}, localItem, 'auto', true), 'localSearch entries do not match without an active submenu')
assert(!menu.matchesQuery({}, localItem, 'auto', true, 'root'), 'localSearch entries stay out of root search')
assert(!menu.matchesQuery({}, localItem, 'auto', true, 'appearance.background'), 'localSearch entries stay out of ancestor search')
assert(menu.matchesQuery({}, localItem, 'auto', true, 'appearance.background.loops'), 'localSearch entries still match inside their own submenu')

assertDeepEqual(
  menu.displayRow(merged.items, merged.itemOrder, {}, {}, entry, 'Style', 12, 'search'),
  {
    itemId: 'style.theme',
    disabled: false,
    kind: 'action',
    icon: '',
    iconFont: '',
    appIcon: '',
    appId: '',
    label: 'Theme picker',
    target: 'style.theme',
    detail: 'Style',
    path: 'Style › Theme picker',
    childCount: 0,
    action: 'custom-theme',
    provider: '',
    score: 12,
    section: 'search'
  },
  'menu builds display rows'
)

const defaultItems = menu.parseMenuJsonc(defaultMenuJsonc)
const defaultById = Object.fromEntries(defaultItems.map(item => [item.id, item]))

// Needs the real menu: app rows sort after all menu items, and only at that
// item count does the order tiebreak alone bury an installed app.
const rankBase = menu.mergeMenuSources(defaultItems, [])
const ranked = menu.mergeAppRows(rankBase.items, rankBase.itemOrder, [
  { id: 'apps.brave', parent: 'apps', kind: 'app', label: 'Brave', description: '', aliases: [] },
  { id: 'apps.fontforge', parent: 'apps', kind: 'app', label: 'FontForge', description: '', aliases: [] },
  { id: 'apps.zen', parent: 'apps', kind: 'app', label: 'Zen Browser', description: '', aliases: [] },
  { id: 'apps.chrome', parent: 'apps', kind: 'app', label: 'Google Chrome', description: '', aliases: [] },
  { id: 'apps.evince', parent: 'apps', kind: 'app', label: 'Document Viewer', description: '', aliases: [] },
  { id: 'apps.vim', parent: 'apps', kind: 'app', label: 'Vim', description: '', aliases: [] },
  { id: 'apps.studio', parent: 'apps', kind: 'app', label: 'Theme Studio', description: '', aliases: [] },
  { id: 'apps.palettes', parent: 'apps', kind: 'app', label: 'Palettes', description: '', aliases: ['theme'] },
  { id: 'apps.browser', parent: 'apps', kind: 'app', label: 'Browser', description: '', aliases: [] }
])
const rankScore = (id, query) => menu.searchScore(ranked.items, ranked.items[id], query)
assert(
  ['install.browser.brave', 'remove.browser.brave', 'setup.default.browser.brave'].every(
    id => rankScore('apps.brave', 'brave') < rankScore(id, 'brave')
  ),
  'menu ranks an installed app above menu entries matching the query equally well'
)
assert(
  ['install.browser.zen', 'remove.browser.zen', 'setup.default.browser.zen'].every(
    id => rankScore('apps.zen', 'zen') < rankScore(id, 'zen')
  ),
  'menu ranks an app matching the query as a whole word above exact-labeled menu entries'
)
assert(
  ['install.browser.chrome', 'remove.browser.chrome', 'setup.default.browser.chrome'].every(
    id => rankScore('apps.chrome', 'chro') < rankScore(id, 'chro')
  ),
  'menu ranks an app whose later name-word the query prefixes above a settings leaf with the same prefix'
)
assert(
  rankScore('apps.vim', 'vi') < rankScore('apps.evince', 'vi'),
  'menu keeps an app whose name starts with the query above one whose later word does'
)
assert(
  rankScore('appearance.font', 'font') < rankScore('apps.fontforge', 'font'),
  'menu keeps a better-matching menu entry above a weaker app match'
)
assert(
  rankScore('system.about', 'abou') < rankScore('appearance.branding.about', 'abou'),
  'menu ranks a shallower equal match above a deeper submenu'
)
assert(
  rankScore('update.omarchy', 'omar') < rankScore('learn.omarchy', 'omar'),
  'menu ranks an important entry above an equal match'
)
assert(
  rankScore('apps.vim', 'vi') < menu.searchScore(ranked.items, { ...ranked.items['apps.evince'], important: true }, 'vi'),
  'menu keeps a better match above an important one'
)

assertDeepEqual(
  ['apps.palettes', 'appearance.theme.choose', 'apps.studio', 'appearance.theme'].sort((a, b) => rankScore(a, 'theme') - rankScore(b, 'theme')),
  ['appearance.theme', 'apps.studio', 'appearance.theme.choose', 'apps.palettes'],
  'menu ranks a top submenu above an app that only contains its name, and a full alias above an app keyword'
)
assert(
  rankScore('apps.browser', 'browser') < rankScore('install.browser', 'browser'),
  'menu ranks an app of exactly that name above a submenu'
)
for (const query of ['th', 'them'])
  assert(rankScore('appearance.theme', query) < rankScore('apps.studio', query), `menu keeps the submenu first while "${query}" is being typed`)
const topResult = query => ranked.itemOrder
  .filter(id => menu.matchesQuery(ranked.items, ranked.items[id], query, true, 'root'))
  .sort((a, b) => rankScore(a, query) - rankScore(b, query))[0]
const everyday = {
  fonts: 'appearance.font',
  cursor: 'appearance.cursors',
  settings: 'setup',
  date: 'update.time',
  record: 'trigger.capture.screenrecord',
  'install app': 'install.webapp',
  'install apps': 'install.webapp',
  'formats units': 'setup.region.formats',
  'vis hide': 'appearance.dock.visibility.hidden',
  'lock screen': 'system.lock',
  bluetooth: 'setup.hardware.bluetooth',
  volume: 'setup.hardware.audio',
  monitor: 'setup.hardware.display',
  brightness: 'setup.hardware.display',
  battery: 'setup.hardware.power',
  wifi: 'setup.network.wifi',
  'restart bluetooth': 'update.hardware.bluetooth',
  'color picker': 'trigger.capture.color',
  'do not disturb': 'trigger.toggle.notifications-off'
}
assertDeepEqual(Object.fromEntries(Object.keys(everyday).map(query => [query, topResult(query)])), everyday, 'menu search answers everyday words with the row meant')
assert(rankScore('install.package', 'install app') < rankScore('appearance.theme.install', 'install app'), 'a search name outranks a parent that only starts with the word')

// Search by path: the submenus above a row are part of its name.
const pathResults = (query, active = 'root') => ranked.itemOrder
  .filter(id => menu.matchesQuery(ranked.items, ranked.items[id], query, true, active))
  .sort((a, b) => rankScore(a, query) - rankScore(b, query))
const pathJumps = {
  'install steam': 'install.gaming.steam',
  'steam install': 'install.gaming.steam',
  'install ste': 'install.gaming.steam',
  'remove steam': 'remove.gaming.steam',
  'install theme': 'appearance.theme.install',
  'choose icons': 'appearance.icons.choose',
  'background loops': 'appearance.background.loops',
  'loops off': 'appearance.background.loops.off',
  'default browser': 'setup.default.browser',
  'dns cloudflare': 'setup.network.dns.cloudflare',
  'install': 'install'
}
assertDeepEqual(
  Object.fromEntries(Object.keys(pathJumps).map(query => [query, pathResults(query)[0]])),
  pathJumps,
  'menu search jumps to a row by any part of its path'
)
assert(rankScore('install.ai.cli.cursor', 'install cursor') < rankScore('install.editor.cursor', 'install cursor'), 'the exact label outranks a shallower match on the id alone')
assert(!pathResults('gaming').includes('install.gaming.steam'), 'menu search needs a term of the row itself, not only its path')

// A name alone asks to open or install the thing, never to uninstall it.
assert(pathResults('steam').includes('install.gaming.steam'), 'menu search finds an Install row by name alone')
for (const query of ['steam', 'gaming steam'])
  assert(!pathResults(query).includes('remove.gaming.steam'), `menu search keeps Remove rows out of "${query}"`)
for (const query of ['rem steam', 'uninstall steam', 'deletes steam'])
  assert(pathResults(query).includes('remove.gaming.steam'), `menu search finds a Remove row for "${query}"`)
assert(pathResults('factory reset').includes('remove.factory-reset'), 'menu search still finds the rows right under Remove by name alone')
for (const active of ['remove', 'remove.gaming'])
  assert(pathResults('steam', active).includes('remove.gaming.steam'), `menu search finds a Remove row by name inside ${active}`)
assert(!pathResults('install missing').length, 'menu search rejects terms found in neither the row nor its path')

// Routing: htop ships `Keywords=system;...`, which app rows carry as aliases.
// An installed app must never capture a menu route (SUPER+ESCAPE opens the
// `system` menu), while its keywords keep working for search.
const routed = menu.mergeAppRows(rankBase.items, rankBase.itemOrder, [
  { id: 'apps.htop', parent: 'apps', kind: 'app', label: 'Htop', description: 'Process Viewer', aliases: ['Process Viewer', 'system', 'process'] }
])
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, 'system'), 'system', 'menu routes an exact id even when an app keyword matches it')
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, 'process'), 'process', 'menu never routes to an app row through its keywords')
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, 'power-menu'), 'system', 'menu routes declared aliases to their item')
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, 'power_menu'), 'system', 'menu normalizes underscores in routes')
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, ''), 'root', 'menu routes empty input to root')
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, 'no-such-route'), 'no-such-route', 'menu falls through to the literal input')
assert(menu.matchesQuery(routed.items, routed.items['apps.htop'], 'system', true), 'menu still finds an app by its keywords in search')

// Style folded into Appearance; the old route still lands there.
assertEqual(menu.resolveRoute(routed.items, routed.itemOrder, 'style'), 'appearance', 'menu still routes style to Appearance')

// Super+Ctrl+O routes through the `toggle` alias (#15168): dropping it
// silently broke the shortcut, so pin the aliases and both routes.
assertDeepEqual(
  defaultById['trigger.toggle'].aliases,
  ['toggle', 'toggles'],
  'menu keeps the toggle aliases the shortcut routes through'
)
assertEqual(menu.resolveRoute(rankBase.items, rankBase.itemOrder, 'toggle'), 'trigger.toggle', 'menu routes toggle to the Toggle menu')
assertEqual(menu.resolveRoute(rankBase.items, rankBase.itemOrder, 'toggles'), 'trigger.toggle', 'menu routes toggles to the Toggle menu')
assertEqual(menu.resolveRoute(rankBase.items, rankBase.itemOrder, 'background'), 'appearance.background.choose', 'menu still routes background directly to the background picker')
assertEqual(menu.resolveRoute(rankBase.items, rankBase.itemOrder, 'wallpaper'), 'appearance.background.choose', 'menu still routes wallpaper directly to the background picker')
assert(
  ['on', 'off', 'auto'].every(mode => {
    const item = defaultById[`appearance.background.loops.${mode}`]
    return item.localSearch === true
      && !menu.matchesQuery(defaultById, item, mode, true, 'root')
      && !menu.matchesQuery(defaultById, item, mode, true, 'appearance.background')
      && menu.matchesQuery(defaultById, item, mode, true, 'appearance.background.loops')
  }),
  'Appearance > Background > Loops choices only match search inside the Loops submenu'
)
assert(
  ['on', 'off'].every(mode => {
    const item = defaultById[`appearance.background.intros.${mode}`]
    return item.localSearch === true
      && !menu.matchesQuery(defaultById, item, mode, true, 'root')
      && !menu.matchesQuery(defaultById, item, mode, true, 'appearance.background')
      && menu.matchesQuery(defaultById, item, mode, true, 'appearance.background.intros')
  }),
  'Appearance > Background > Intros choices only match search inside the Intros submenu'
)

// Install rows dim what is already there through `disabled:` (docs/menu.md);
// hiding one on a presence check makes installed software vanish from the
// catalog it was installed from. Remove rows are the opposite.
const presenceCheck = /omarchy-(pkg|cmd)-(present|missing)|\.desktop\b/
assertDeepEqual(
  defaultItems.filter(item => item.id.startsWith('install.') && item.action && presenceCheck.test(item.when)).map(item => item.id),
  [],
  'menu never hides an Install row because the software is already there'
)
assert(
  defaultItems.filter(item => item.id.startsWith('remove.')).every(item => !item.disabled),
  'menu hides Remove rows rather than dimming them'
)

// Exactly the bar's current background is checked. Ask bash, against a
// shell.json in each state, which rows it checks.
{
  const os = require('os')
  const { execFileSync } = require('child_process')
  const home = fs.mkdtempSync(path.join(os.tmpdir(), 'menu-bar-background-'))
  fs.mkdirSync(path.join(home, '.config/omarchy'), { recursive: true })
  const checked = bar => {
    const configPath = path.join(home, '.config/omarchy/shell.json')
    if (bar === undefined) fs.rmSync(configPath, { force: true })
    else fs.writeFileSync(configPath, JSON.stringify({ bar }))
    return ['opaque', 'glassy', 'clear'].filter(look => {
      try {
        execFileSync('bash', ['-c', defaultById[`appearance.top-bar.background.${look}`].checked], { env: { ...process.env, HOME: home, OMARCHY_PATH: root, PATH: `${root}/bin:${process.env.PATH}` } })
        return true
      } catch (e) {
        return false
      }
    })
  }
  assertDeepEqual(checked(undefined), ['clear'], 'menu checks the bar\'s Clear on the default config')
  assertDeepEqual(checked({}), ['clear'], 'menu checks the bar\'s Clear while no background is set')
  assertDeepEqual(checked({ background: 'opaque' }), ['opaque'], 'menu checks the bar\'s Opaque while the bar is opaque')
  assertDeepEqual(checked({ background: 'glassy' }), ['glassy'], 'menu checks the bar\'s Glassy while the bar is glassy')
  assertDeepEqual(checked({ background: 'none' }), ['clear'], 'menu checks the bar\'s Clear while the bar has no background')
  assertDeepEqual(checked({ transparent: true }), ['clear'], 'menu checks the bar\'s Clear for a bar made transparent before backgrounds')
  assertDeepEqual(checked({ transparent: false }), ['opaque'], 'menu checks the bar\'s Opaque for a bar explicitly opaque before backgrounds')
  fs.rmSync(home, { recursive: true, force: true })
}

// Exactly the dock's current position is checked, and a shell.json without
// one has the dock at the bottom.
{
  const os = require('os')
  const { execFileSync } = require('child_process')
  const home = fs.mkdtempSync(path.join(os.tmpdir(), 'menu-dock-position-'))
  fs.mkdirSync(path.join(home, '.config/omarchy'), { recursive: true })
  const checked = dock => {
    fs.writeFileSync(path.join(home, '.config/omarchy/shell.json'), JSON.stringify({ version: 1, dock }))
    return ['top', 'bottom', 'left', 'right'].filter(position => {
      try {
        execFileSync('bash', ['-c', defaultById[`appearance.dock.position.${position}`].checked], { env: { ...process.env, HOME: home, OMARCHY_PATH: root, PATH: `${root}/bin:${process.env.PATH}` } })
        return true
      } catch (e) {
        return false
      }
    })
  }
  assertDeepEqual(checked(undefined), ['bottom'], 'menu checks the dock\'s Bottom while no position is set')
  assertDeepEqual(checked({ position: 'left' }), ['left'], 'menu checks the dock\'s Left while the dock is on the left')
  fs.rmSync(home, { recursive: true, force: true })
}

// Background loops default to auto, persist [loops] mode in owe's loops.toml
// without touching config.toml, and check the matching row.
{
  const os = require('os')
  const { execFileSync } = require('child_process')
  const home = fs.mkdtempSync(path.join(os.tmpdir(), 'menu-bg-loops-'))
  const stubs = path.join(home, 'bin')
  fs.mkdirSync(stubs, { recursive: true })
  const oweLog = path.join(home, 'owe.log')
  fs.writeFileSync(path.join(stubs, 'owe'), `#!/bin/bash\nprintf '%s\\n' "$*" >>"${oweLog}"\n`, { mode: 0o755 })
  const env = { ...process.env, HOME: home, XDG_CONFIG_HOME: path.join(home, '.config'), OMARCHY_PATH: root, PATH: `${root}/bin:${stubs}:${process.env.PATH}` }
  const loopsConfig = path.join(home, '.config/owe/loops.toml')
  const checked = () => ['on', 'off', 'auto'].filter(mode => {
    try {
      execFileSync('bash', ['-c', defaultById[`appearance.background.loops.${mode}`].checked], { env })
      return true
    } catch (e) {
      return false
    }
  })

  assertDeepEqual(checked(), ['auto'], 'menu checks Auto when owe loops.toml does not exist yet')

  execFileSync(path.join(root, 'bin/omarchy-theme-bg-loops'), ['off'], { env })
  assertDeepEqual(checked(), ['off'], 'menu checks Off after setting loops off')
  assertEqual(fs.readFileSync(loopsConfig, 'utf8'), '[loops]\nmode = "off"\n', 'setting loops off writes loops.toml')

  execFileSync(path.join(root, 'bin/omarchy-theme-bg-loops'), ['on'], { env })
  assertDeepEqual(checked(), ['on'], 'menu checks On after setting loops on')
  assertEqual(fs.readFileSync(loopsConfig, 'utf8'), '[loops]\nmode = "on"\n', 'setting loops on updates loops.toml')

  execFileSync(path.join(root, 'bin/omarchy-theme-bg-loops'), ['auto'], { env })
  assertDeepEqual(checked(), ['auto'], 'menu checks Auto after setting loops auto')
  assert(!fs.existsSync(loopsConfig), 'setting loops auto removes loops.toml')

  const calls = fs.readFileSync(oweLog, 'utf8').trim().split('\n')
  assertDeepEqual(
    calls,
    ['reload-config', 'reload-config', 'reload-config'],
    'omarchy-theme-bg-loops reloads owe config after each change'
  )
  fs.rmSync(home, { recursive: true, force: true })
}

// Background intros default to on, toggle via omarchy-theme-bg-intro, and check
// the matching row.
{
  const os = require('os')
  const { execFileSync } = require('child_process')
  const home = fs.mkdtempSync(path.join(os.tmpdir(), 'menu-bg-intros-'))
  const stubs = path.join(home, 'bin')
  fs.mkdirSync(stubs, { recursive: true })
  fs.writeFileSync(path.join(stubs, 'omarchy-notification-send'), '#!/bin/bash\nexit 0\n', { mode: 0o755 })
  const env = { ...process.env, HOME: home, OMARCHY_PATH: root, PATH: `${root}/bin:${stubs}:${process.env.PATH}` }
  const checked = () => ['on', 'off'].filter(mode => {
    try {
      execFileSync('bash', ['-c', defaultById[`appearance.background.intros.${mode}`].checked], { env })
      return true
    } catch (e) {
      return false
    }
  })

  assertDeepEqual(checked(), ['on'], 'menu checks On for background intros by default')

  execFileSync('bash', ['-c', defaultById['appearance.background.intros.off'].action], { env })
  assertDeepEqual(checked(), ['off'], 'menu checks Off after turning background intros off')

  execFileSync('bash', ['-c', defaultById['appearance.background.intros.on'].action], { env })
  assertDeepEqual(checked(), ['on'], 'menu checks On after turning background intros back on')

  fs.rmSync(home, { recursive: true, force: true })
}

const clockModel = requireFromRoot('shell/plugins/panels/clock/Model.js')
const clockRows = defaultItems.filter(item => item.parent === 'appearance.top-bar.indicators.clock')
// Each row hands bash its format, so ask bash what it hands over.
const clockRowFormats = key => clockRows
  .filter(item => item.action.startsWith(`omarchy-bar set omarchy.clock ${key} `))
  .map(item => require('child_process').execFileSync('bash', ['-c', item.action.replace(`omarchy-bar set omarchy.clock ${key} `, 'printf %s ')], { encoding: 'utf8' }))
assertDeepEqual(clockRowFormats('format'), clockModel.clockFormats(false), 'menu spells out every horizontal clock format')
assertDeepEqual(clockRowFormats('verticalFormat'), clockModel.clockFormats(true), 'menu spells out every vertical clock format')

// A toggle is a pair of rows named for what picking them does: the -on row
// shows while the feature is off and turns it on, the -off row the reverse.
{
  const pairs = defaultItems.filter(item => item.id.endsWith('-on') && defaultById[item.id.replace(/-on$/, '-off')])
  assert(pairs.length >= 14, 'menu names every toggle by what picking it does', String(pairs.length))
  for (const on of pairs) {
    const off = defaultById[on.id.replace(/-on$/, '-off')]
    assertEqual(off.action, on.action, `${on.id} and its -off row flip the same toggle`)
    assert(on.when && off.when && on.when !== off.when, `${on.id} and its -off row show in opposite states`)
  }
}

// App rows are rebuilt from scratch on every desktop-entry rescan. The merge
// must be idempotent and must never carry an orphan id forward, or a single
// lost write turns into an app listed twice (and thrice, and so on).
const nonAppItems = {
  root: { id: 'root', kind: 'menu', label: 'Go' },
  apps: { id: 'apps', kind: 'menu', label: 'Apps', provider: 'apps' }
}
const nonAppOrder = ['root', 'apps']
const appRowsFor = ids => ids.map(id => ({ id: `apps.${id}`, kind: 'app', parent: 'apps', label: id, appId: id }))

const firstMerge = menu.mergeAppRows(nonAppItems, nonAppOrder, appRowsFor(['alacritty', 'youtube']))
assert(
  firstMerge.itemOrder.join(',') === 'root,apps,apps.alacritty,apps.youtube',
  'app merge appends app rows after the static menu items'
)

const secondMerge = menu.mergeAppRows(firstMerge.items, firstMerge.itemOrder, appRowsFor(['alacritty', 'youtube']))
assert(
  secondMerge.itemOrder.join(',') === 'root,apps,apps.alacritty,apps.youtube',
  'repeating the app merge with the same entries does not duplicate rows'
)

assert(
  menu.mergeAppRows(secondMerge.items, secondMerge.itemOrder, appRowsFor(['alacritty'])).itemOrder.join(',')
    === 'root,apps,apps.alacritty',
  'app merge drops rows for entries that went away'
)

assert(
  menu.mergeAppRows(nonAppItems, nonAppOrder, appRowsFor(['youtube', 'youtube'])).itemOrder.join(',')
    === 'root,apps,apps.youtube',
  'app merge lists an app once even when two desktop entries share an id'
)

const orphanedItems = {}
for (const key in firstMerge.items) orphanedItems[key] = firstMerge.items[key]
delete orphanedItems['apps.youtube']
const healed = menu.mergeAppRows(orphanedItems, firstMerge.itemOrder, appRowsFor(['alacritty', 'youtube']))
assert(
  healed.itemOrder.join(',') === 'root,apps,apps.alacritty,apps.youtube'
    && !!healed.items['apps.youtube'],
  'app merge heals an order entry whose item went missing instead of duplicating it'
)

assert(
  !firstMerge.items['apps.youtube'].hasOwnProperty('__probe')
    && (() => {
      const before = Object.keys(nonAppItems).length
      menu.mergeAppRows(nonAppItems, nonAppOrder, appRowsFor(['gimp']))
      return Object.keys(nonAppItems).length === before
    })(),
  'app merge leaves the map it was handed untouched'
)

const providerRowsFor = values => values.map(value => ({ id: `style.font.${value}`, kind: 'action', parent: 'style.font', label: value }))
const firstProviderMerge = menu.swapProviderRows(nonAppItems, nonAppOrder, 'style.font', providerRowsFor(['mono', 'serif']))
assert(
  firstProviderMerge.itemOrder.join(',') === 'root,apps,style.font.mono,style.font.serif',
  'provider merge appends its rows'
)
assert(
  menu.swapProviderRows(firstProviderMerge.items, firstProviderMerge.itemOrder, 'style.font', providerRowsFor(['mono', 'serif']))
    .itemOrder.join(',') === 'root,apps,style.font.mono,style.font.serif',
  'repeating a provider merge does not duplicate rows'
)
// Screensaver opens on the screensavers, and Snapshots on the row that restores the booted one.
const listMenu = menu.mergeMenuSources(menu.parseMenuJsonc(fs.readFileSync(`${root}/default/omarchy/omarchy-menu.jsonc`, 'utf8')), [])
const listRows = (parent, value) => {
  const row = { id: `${parent}.${value}`, kind: 'action', parent, label: value }
  let merged = menu.swapProviderRows(listMenu.items, listMenu.itemOrder, parent, [{ ...row }])
  merged = menu.swapProviderRows(merged.items, merged.itemOrder, parent, [{ ...row }])
  return merged.itemOrder.filter(id => merged.items[id].parent === parent)
}
assertDeepEqual(listRows('appearance.screensaver', 'stars').slice(0, 2), ['appearance.screensaver.stars', 'appearance.screensaver.install'], 'a belowList row follows its provider rows')
assertDeepEqual(listRows('system.snapshots', '42'), ['system.snapshots.restore', 'system.snapshots.42'], 'other static rows stay above their provider rows')
// A plugin drops out of the Enable list the moment it is enabled, so a
// provider that runs again has to lose the rows it contributed last time.
const rerunProviderMerge = menu.swapProviderRows(firstProviderMerge.items, firstProviderMerge.itemOrder, 'style.font', providerRowsFor(['serif']))
assert(
  rerunProviderMerge.itemOrder.join(',') === 'root,apps,style.font.serif',
  'provider merge drops rows the provider no longer lists'
)
assert(
  menu.swapProviderRows(firstProviderMerge.items, firstProviderMerge.itemOrder, 'style.other', providerRowsFor([]))
    .itemOrder.join(',') === 'root,apps,style.font.mono,style.font.serif',
  'provider merge leaves rows belonging to another provider alone'
)

assertDeepEqual(
  menu.parseKeybindingsRecords(
    'SUPER + K                           → Keybindings\tlua\thl.dsp.global("omarchy:menu.learn.keybindings")\n'
    + 'SUPER + RETURN                      → Terminal\texec\tprintf "a\tb"\n'
    + 'SUPER + Z                           → Zoom in\t\t\n'
    + '\n'
  ),
  {
    entries: [
      { label: 'SUPER + K                           → Keybindings', dispatcher: 'lua', arg: 'hl.dsp.global("omarchy:menu.learn.keybindings")' },
      { label: 'SUPER + RETURN                      → Terminal', dispatcher: 'exec', arg: 'printf "a\tb"' },
      { label: 'SUPER + Z                           → Zoom in', dispatcher: '', arg: '' }
    ],
    options: [
      'SUPER + K                           → Keybindings',
      'SUPER + RETURN                      → Terminal',
      'SUPER + Z                           → Zoom in'
    ]
  },
  'keybindings record parser keeps tabs inside command arguments and skips blank lines'
)

// Every glyph the menu draws in the Omarchy font is one the font carries. The
// ranges come from the font itself, so a new glyph needs no edit here.
const fontRanges = require('child_process')
  .execFileSync('fc-query', ['--format=%{charset}', path.join(root, 'default/fonts/omarchy/omarchy.ttf')], { encoding: 'utf8' })
  .trim().split(/\s+/).map(range => range.split('-').map(hex => parseInt(hex, 16)))
const fontGlyphRows = defaultItems.filter(item => item.iconFont === 'omarchy')
assert(fontGlyphRows.length > 0, 'the menu draws some glyphs in the Omarchy font')
const missingGlyphs = fontGlyphRows
  .flatMap(item => [...item.icon].map(glyph => ({ id: item.id, code: glyph.codePointAt(0) })))
  .filter(({ code }) => !fontRanges.some(([start, end = start]) => code >= start && code <= end))
  .map(({ id, code }) => `${id} U+${code.toString(16)}`)
assertDeepEqual(missingGlyphs, [], 'every menu glyph drawn in the Omarchy font is one the font carries')

// Minified SVGs run arc flags into the next number, in repeated arcs too.
const arcTokens = JSON.parse(require('child_process').execFileSync('python3', ['-I', '-c', `
import json, runpy, sys
print(json.dumps(runpy.run_path(sys.argv[1])['tokenize']('a4.262 4.262 0 00.02.433 1 1 0 11.5.5')))
`, path.join(root, 'bin/omarchy-dev-font')], { encoding: 'utf8' }))
assertDeepEqual(arcTokens, ['a', 4.262, 4.262, 0, 0, 0, 0.02, 0.433, 1, 1, 0, 1, 1, 0.5, 0.5], 'omarchy dev font reads compact arc flags, including in a repeated arc')

// A direct summon (`omarchy menu summon <alias>`) must not run an action row or
// open a submenu that the menu's `when` guards have hidden. #15742
const menuQml = fs.readFileSync(path.join(root, 'shell/plugins/menu/Menu.qml'), 'utf8')

const items = {
  root: menu.normalizeItem('root', { label: 'Go' }),
  style: menu.normalizeItem('style', { label: 'Style' }),
  'style.theme': menu.normalizeItem('style.theme', { label: 'Themes', aliases: 'theme', action: 'omarchy-theme-set' }),
  'record.stop': menu.normalizeItem('record.stop', { label: 'Stop recording', aliases: 'screenrecord-stop', when: 'recording-active', action: 'omarchy-screenrecord-stop' }),
  vm: menu.normalizeItem('vm', { label: 'Virtualization', when: 'has-vm' }),
  'vm.apps': menu.normalizeItem('vm.apps', { label: 'Apps', action: 'list-vms' }),
  'jump': menu.normalizeItem('jump', { label: 'Jump', target: 'style' }),
  'jump.hidden': menu.normalizeItem('jump.hidden', { label: 'Hidden jump', target: 'vm', when: 'recording-active' }),
  font: menu.normalizeItem('font', { label: 'Font', provider: 'fonts' }),
  'jump.font': menu.normalizeItem('jump.font', { label: 'Font picker', target: 'font', when: 'has-font' })
}
const order = Object.keys(items)

assertEqual(
  menu.routeTarget(items, order, { 'record.stop': false }, 'screenrecord-stop'),
  null,
  'summon refuses an action its when guard hid'
)
assertEqual(
  menu.routeTarget(items, order, { 'record.stop': true }, 'screenrecord-stop'),
  'record.stop',
  'summon runs the same action when its when guard allows it'
)
assertEqual(
  menu.routeTarget(items, order, { vm: false }, 'vm'),
  null,
  'summon refuses a submenu its when guard hid'
)
assertEqual(
  menu.routeTarget(items, order, { vm: true }, 'vm'),
  'vm',
  'summon opens the same submenu when its when guard allows it'
)
assertEqual(
  menu.routeTarget(items, order, { 'jump.hidden': false }, 'jump.hidden'),
  null,
  'summon refuses a hidden link'
)
assertEqual(
  menu.routeTarget(items, order, { 'jump.hidden': true }, 'jump.hidden'),
  'jump.hidden',
  'summon follows a link its when guard allows'
)
assertEqual(
  menu.routeTarget(items, order, {}, 'screenrecord-stop'),
  'record.stop',
  'summon still runs before the when guards have evaluated'
)
assertEqual(
  menu.routeTarget(items, order, {}, 'theme'),
  'style.theme',
  'summon keeps resolving a visible alias'
)
assertEqual(
  menu.routeTarget(items, order, {}, 'nope'),
  'nope',
  'summon keeps the unknown-id fallthrough'
)
assertEqual(
  menu.routeTarget(items, order, {}, ''),
  'root',
  'summon keeps opening root for an empty route'
)

const rootOnly = { root: menu.normalizeItem('root', { label: 'Go' }) }
assertEqual(
  menu.routeTarget(rootOnly, Object.keys(rootOnly), {}, 'root'),
  'root',
  'summon opens root before the default rows have loaded'
)

const guardedRoot = { root: menu.normalizeItem('root', { label: 'Go', when: 'false', action: 'example' }) }
assertEqual(
  menu.routeTarget(guardedRoot, Object.keys(guardedRoot), { root: false }, 'root'),
  null,
  'summon still refuses a root its own when guard hid'
)

const vm = require('vm')

function extract(signature) {
  const start = menuQml.indexOf(`  ${signature}`)
  assert(start >= 0, `found ${signature} in Menu.qml`)
  const end = menuQml.indexOf('\n  }', start)
  assert(end > start, `found the end of ${signature} in Menu.qml`)
  return menuQml.slice(start, end + '\n  }'.length)
}

const guardStart = menuQml.indexOf('    id: guardProc')
const guardExitedMatch = menuQml.slice(guardStart).match(/onExited: function\(exitCode, exitStatus\) \{([\s\S]*?)\n    \}/)
assert(guardExitedMatch, 'found guardProc.onExited in Menu.qml')
const harnessSource = `${extract('function activateIndex(')}\n${extract('function setFilter(')}\n${extract('function applySelected(')}\n${extract('function confirmDelete(')}\n${extract('function openRoute(')}\n${extract('function evaluateGuards(')}\n${extract('function openKeybindings(')}\nfunction onGuardExited(exitCode, exitStatus) {${guardExitedMatch[1]}\n}`

function createHarness(initialWhen) {
  const actions = []
  const openedMenus = []
  let cancels = 0
  const deferred = []
  const guardProc = { running: false, collected: '', command: null }
  const host = {
    items,
    itemOrder: order,
    whenResults: { ...initialWhen },
    checkedResults: {},
    disabledResults: {},
    guardsPending: false,
    pendingRoute: '',
    pendingInitialMenu: 'root',
    opened: false,
    cancel() {
      host.pendingRoute = ''
      cancels += 1
    },
    runAction(action) {
      actions.push(action)
    },
    openExistingMenu(id, skipGuards) {
      host.pendingRoute = ''
      openedMenus.push(id)
      if (!skipGuards) host.evaluateGuards()
    },
    rebuildDisplay() {},
    disarmPointer() {},
    loadProvidersForSearch() {},
    keybindingsTitle() { return 'Keybindings' },
    keybindingsOptions: [],
    keybindingsEntries: [{ dispatcher: 'workspace', arg: '2' }],
    refreshKeybindings() {},
    dmenuActive: false,
    mode: 'menu',
    filterText: ''
  }
  const scope = {
    root: host,
    MenuModel: menu,
    guardProc,
    requestSerial: 0,
    applySerial: 0,
    opened: false,
    filterText: '',
    cancel: () => host.cancel(),
    displayModel: { count: 1, get: () => ({ itemId: 'dmenu.0' }) },
    Util: { execArgv() {} },
    Qt: { callLater: fn => deferred.push(fn) },
    panel: { freezeCardTop() {} },
    deleteConfirm: { selectedIndex: 0 },
    rebuildDisplay() {},
    keybindingsPreloadTimer: { stop() {} },
    filterInput: { forceActiveFocus() {} }
  }
  vm.createContext(scope)
  vm.runInContext(harnessSource, scope)
  host.activateIndex = scope.activateIndex
  host.setFilter = scope.setFilter
  host.applySelected = scope.applySelected
  host.confirmDelete = scope.confirmDelete
  host.openRoute = scope.openRoute
  host.evaluateGuards = scope.evaluateGuards
  host.openKeybindings = scope.openKeybindings
  const finishGuards = (lines, exitCode = 0, exitStatus = 0) => {
    guardProc.collected = lines.join('\n')
    scope.onGuardExited(exitCode, exitStatus)
    guardProc.running = false
    while (deferred.length) deferred.shift()()
  }
  return { host, guardProc, actions, openedMenus, cancels: () => cancels, finishGuards }
}

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'hidden action summon refreshes guards before deciding')
  assert(h.guardProc.running, 'hidden action summon starts a guard evaluation')
  assertDeepEqual(h.actions, [], 'hidden action does not run while guard refresh is in flight')
  assertDeepEqual(h.openedMenus, [], 'hidden action does not open a menu while guard refresh is in flight')
  assertEqual(h.cancels(), 0, 'hidden action waits for guard refresh before cancelling')
  h.finishGuards(['record.stop:w:0'])
  assertEqual(h.cancels(), 1, 'hidden action cancels once refreshed guard is still false')
  assertDeepEqual(h.actions, [], 'hidden action never runs its command when refreshed guard is false')
  assertDeepEqual(h.openedMenus, [], 'hidden action never opens a menu when refreshed guard is false')
}

{
  const h = createHarness({ vm: false })
  assertEqual(h.host.openRoute('vm'), 'pending', 'hidden submenu summon refreshes guards before deciding')
  h.finishGuards(['vm:w:0'])
  assertEqual(h.cancels(), 1, 'hidden submenu cancels once refreshed guard is still false')
  assertDeepEqual(h.openedMenus, [], 'hidden submenu never opens when refreshed guard is false')
  assertDeepEqual(h.actions, [], 'hidden submenu runs no action when refreshed guard is false')
}

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'stale false action guard triggers a refresh on summon')
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, ['omarchy-screenrecord-stop'], 'action summon runs once refreshed guard becomes true')
  assertDeepEqual(h.openedMenus, [], 'action summon does not open a submenu when running the action')
  assertEqual(h.cancels(), 1, 'action summon closes the menu before running the action')
}

{
  const h = createHarness({ vm: false })
  assertEqual(h.host.openRoute('vm'), 'pending', 'stale false submenu guard triggers a refresh on summon')
  h.finishGuards(['vm:w:1'])
  assertDeepEqual(h.openedMenus, ['vm'], 'submenu summon opens the menu once refreshed guard becomes true')
  assertDeepEqual(h.actions, [], 'submenu summon runs no action')
  assertEqual(h.cancels(), 0, 'submenu summon does not cancel when refreshed guard becomes true')
  assert(!h.guardProc.running, 'opening after a guard refresh does not immediately spawn a duplicate guard batch')
}

{
  const h = createHarness({ 'jump.hidden': false, vm: false })
  assertEqual(h.host.openRoute('jump.hidden'), 'pending', 'stale false link guard triggers a refresh on summon')
  h.finishGuards(['jump.hidden:w:1', 'vm:w:1'])
  assertDeepEqual(h.openedMenus, ['vm'], 'link summon follows its target once refreshed guards become true')
  assertEqual(h.cancels(), 0, 'link summon does not cancel when refreshed guards become true')
}

{
  const h = createHarness({ 'jump.font': true })
  assertEqual(h.host.openRoute('jump.font'), 'ok', 'summon of a link to a provider-backed menu opens at once')
  assertDeepEqual(h.openedMenus, ['font'], 'the link summon opens the provider-backed menu it points at')
}

{
  const h = createHarness({ 'record.stop': false })
  h.guardProc.running = true
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'summon during an in-flight guard batch waits for a fresh evaluation')
  assert(h.host.guardsPending, 'summon queues a fresh guard evaluation behind the in-flight batch')
  h.finishGuards(['record.stop:w:0'])
  assertEqual(h.cancels(), 0, 'stale in-flight batch does not cancel the pending summon')
  assert(h.guardProc.running, 'queued guard evaluation starts after the in-flight batch exits')
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, ['omarchy-screenrecord-stop'], 'queued guard evaluation lets the newly valid summon through')
}

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'summon waits for guard refresh while menu stays interactive')
  h.host.applySelected('style.theme', 'omarchy-theme-set')
  assertEqual(h.host.pendingRoute, '', 'selecting another row clears the waiting summon route')
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, ['omarchy-theme-set'], 'pending summon does not run its action after the user selects another row')
  assertDeepEqual(h.openedMenus, [], 'pending summon does not reopen a menu after the user selects another row')
  assertEqual(h.cancels(), 0, 'completed guard refresh does not cancel again after another selection')
}

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'summon waits for guard refresh while the user types')
  h.host.setFilter('the')
  assertEqual(h.host.pendingRoute, '', 'typing a search clears the waiting summon route')
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, [], 'pending summon does not run after the user starts a search')
}

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'summon waits for guard refresh while an app delete is confirmed')
  h.host.deleteTarget = { appId: 'example.desktop', label: 'Example' }
  h.host.confirmDelete()
  assertEqual(h.host.pendingRoute, '', 'confirming an app delete clears the waiting summon route')
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, [], 'pending summon does not run after the user deletes an app')
}

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'summon waits for guard refresh while the keybindings view opens')
  h.host.openKeybindings()
  assertEqual(h.host.pendingRoute, '', 'opening the keybindings view clears the waiting summon route')
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, [], 'pending summon does not run after the user opens the keybindings view')
}

{
  const h = createHarness({ 'record.stop': false })
  h.host.dmenuActive = true
  h.host.mode = 'keybindings'
  h.host.openRoute('screenrecord-stop')
  h.host.activateIndex(0)
  h.finishGuards(['record.stop:w:1'])
  assertDeepEqual(h.actions, [], 'pending summon does not run after the user selects a keybinding')
}

const unguarded = {}
for (const id of order) unguarded[id] = { ...items[id], when: '' }

{
  const h = createHarness({ 'record.stop': false })
  assertEqual(h.host.openRoute('screenrecord-stop'), 'pending', 'summon waits while the menu reloads')
  h.host.items = unguarded
  h.host.guardsPending = true
  h.finishGuards(['record.stop:w:0'])
  assertEqual(h.host.pendingRoute, '', 'a reload that leaves no guards still settles the waiting summon')
  assertDeepEqual(h.actions, ['omarchy-screenrecord-stop'], 'a reload that leaves no guards runs the waiting summon once')
}

{
  const h = createHarness({})
  h.host.items = { ...unguarded, empty: menu.normalizeItem('empty', { label: 'Empty' }) }
  h.host.itemOrder = order.concat(['empty'])
  assertEqual(h.host.openRoute('empty'), 'hidden', 'a summon with no guards to refresh settles at once')
  h.finishGuards([])
  assertEqual(h.cancels(), 1, 'the deferred retry does not settle a summon the synchronous path already settled')
  assertDeepEqual(h.openedMenus, [], 'the deferred retry opens nothing after the summon settled')
}

JS

# Verify omarchy-menu-select and omarchy-menu-input serialize payloads faithfully
# (including UTF-8, tabs, dash-prefixed options, multi-select, and dimensions).
select_tmp=$(mktemp -d)
trap 'rm -rf "$select_tmp"' EXIT
mkdir -p "$select_tmp/bin"

cat >"$select_tmp/bin/omarchy-shell" <<'SH'
#!/bin/bash
payload="$4"
printf '%s\n' "$payload" >"$PAYLOAD_OUT"
sel_file=$(jq -r '.selectionFile' <<<"$payload")
done_file=$(jq -r '.doneFile' <<<"$payload")
printf '%s\n' "$FAKE_ANSWER" >"$sel_file"
: >"$done_file"
SH
chmod +x "$select_tmp/bin/omarchy-shell"

select_answer=$(PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/select.json" FAKE_ANSWER="-dash" \
  "$ROOT/bin/omarchy-menu-select" "Pick (æøå)" "-dash" $'✓\tSecond\tsub' -- \
  --multiple --selected "-dash" --selected $'Second\tsub' \
  --on-change '["apply","--set"]' --change-key "k1" --width 0640 --maxheight +0480)
[[ $select_answer == "-dash" ]] || fail "omarchy-menu-select returns the selected value" "$select_answer"
jq -e '
  .mode == "select"
  and .prompt == "Pick (æøå)"
  and .options == ["-dash", "✓\tSecond\tsub"]
  and .multiple == true
  and .selected == ["-dash", "Second\tsub"]
  and .onChange == ["apply", "--set"]
  and .changeKey == "k1"
  and .width == 640
  and .maxHeight == 480
' "$select_tmp/select.json" >/dev/null || fail "omarchy-menu-select builds the expected JSON payload" "$(cat "$select_tmp/select.json")"
pass "omarchy-menu-select builds the expected JSON payload"

# Empty selected list and omitted dimensions stay clean (empty array, no null width/maxHeight).
PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/select-min.json" FAKE_ANSWER="One" \
  "$ROOT/bin/omarchy-menu-select" "Simple" "One" >/dev/null
jq -e '
  .mode == "select"
  and .multiple == false
  and .selected == []
  and (has("width") | not)
  and (has("maxHeight") | not)
' "$select_tmp/select-min.json" >/dev/null || fail "omarchy-menu-select omits unset dimensions and keeps selected empty" "$(cat "$select_tmp/select-min.json")"
pass "omarchy-menu-select omits unset dimensions and keeps selected empty"

input_answer=$(PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/input.json" FAKE_ANSWER="15" \
  "$ROOT/bin/omarchy-menu-input" "Reminder (æøå)" --width 0400)
[[ $input_answer == "15" ]] || fail "omarchy-menu-input returns the entered value" "$input_answer"
jq -e '
  .mode == "input"
  and .prompt == "Reminder (æøå)"
  and .width == 400
' "$select_tmp/input.json" >/dev/null || fail "omarchy-menu-input builds the expected JSON payload" "$(cat "$select_tmp/input.json")"
pass "omarchy-menu-input builds the expected JSON payload"

# Non-positive or non-numeric dimension values fail immediately without summoning the menu shell.
for bad_case in \
  "input:--width:0" \
  "input:--width:00" \
  "input:--width:abc" \
  "input:--width:-10" \
  "input:--width:400.5" \
  "input:--width:" \
  "select:--width:0" \
  "select:--width:00" \
  "select:--maxheight:0" \
  "select:--maxheight:00" \
  "select:--height:0" \
  "select:--width:abc" \
  "select:--maxheight:abc" \
  "select:--height:abc" \
  "select:--width:-10" \
  "select:--width:--multiple"; do
  IFS=: read -r kind flag val <<<"$bad_case"
  rm -f "$select_tmp/bad-summon.json" "$select_tmp/bad.err"
  status=0
  if [[ $kind == "input" ]]; then
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-input" "Prompt" "$flag" "$val" >/dev/null 2>"$select_tmp/bad.err" || status=$?
  else
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-select" "Pick" "One" "Two" -- "$flag" "$val" >/dev/null 2>"$select_tmp/bad.err" || status=$?
  fi
  (( status == 1 )) ||
    fail "omarchy-menu-$kind rejects invalid $flag '$val'" "exit $status: $(cat "$select_tmp/bad.err")"
  grep -qF -- "omarchy-menu-$kind: $flag requires a positive integer" "$select_tmp/bad.err" ||
    fail "omarchy-menu-$kind names positive integer error for $flag '$val'" "$(cat "$select_tmp/bad.err")"
  [[ ! -e $select_tmp/bad-summon.json ]] ||
    fail "invalid $kind $flag '$val' must not summon omarchy-shell"
done
pass "omarchy-menu-input and omarchy-menu-select reject non-positive and non-numeric dimensions"

# Missing option values fail cleanly with exit 1 without summoning the menu shell.
for missing_case in \
  "input:--width:requires a value" \
  "select:--width:requires a value" \
  "select:--maxheight:requires a value" \
  "select:--height:requires a value" \
  "select:--selected:requires a value" \
  "select:--change-key:requires a value" \
  "select:--on-change:requires a JSON command array"; do
  IFS=: read -r kind flag expected_msg <<<"$missing_case"
  rm -f "$select_tmp/bad-summon.json" "$select_tmp/bad.err"
  status=0
  if [[ $kind == "input" ]]; then
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-input" "Prompt" "$flag" >/dev/null 2>"$select_tmp/bad.err" || status=$?
  else
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-select" "Pick" "One" "Two" -- "$flag" >/dev/null 2>"$select_tmp/bad.err" || status=$?
  fi
  (( status == 1 )) ||
    fail "omarchy-menu-$kind rejects missing value for $flag" "exit $status: $(cat "$select_tmp/bad.err")"
  grep -qF -- "omarchy-menu-$kind: $flag $expected_msg" "$select_tmp/bad.err" ||
    fail "omarchy-menu-$kind names missing value error for $flag" "$(cat "$select_tmp/bad.err")"
  [[ ! -e $select_tmp/bad-summon.json ]] ||
    fail "missing value for $kind $flag must not summon omarchy-shell"
done
pass "omarchy-menu-input and omarchy-menu-select reject missing option values"

# Unknown options fail cleanly with exit 1 without summoning the menu shell.
for unknown_case in \
  "input:--widht" \
  "input:unexpected" \
  "select:--widht" \
  "select:unexpected"; do
  IFS=: read -r kind arg <<<"$unknown_case"
  rm -f "$select_tmp/bad-summon.json" "$select_tmp/bad.err"
  status=0
  if [[ $kind == "input" ]]; then
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-input" "Prompt" "$arg" >/dev/null 2>"$select_tmp/bad.err" || status=$?
  else
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-select" "Pick" "One" "Two" -- "$arg" >/dev/null 2>"$select_tmp/bad.err" || status=$?
  fi
  (( status == 1 )) ||
    fail "omarchy-menu-$kind rejects unknown option '$arg'" "exit $status: $(cat "$select_tmp/bad.err")"
  grep -qF -- "omarchy-menu-$kind: unknown option: $arg" "$select_tmp/bad.err" ||
    fail "omarchy-menu-$kind names unknown option error for '$arg'" "$(cat "$select_tmp/bad.err")"
  [[ ! -e $select_tmp/bad-summon.json ]] ||
    fail "unknown option $kind '$arg' must not summon omarchy-shell"
done
pass "omarchy-menu-input and omarchy-menu-select reject unknown options"

# -h and --help print usage to stdout and exit 0 without summoning the menu shell.
for help_flag in -h --help; do
  for help_case in "$help_flag" "Pick:--:$help_flag" "Pick:One:--:$help_flag"; do
    IFS=: read -ra args <<<"$help_case"
    rm -f "$select_tmp/bad-summon.json" "$select_tmp/help.out" "$select_tmp/help.err"
    status=0
    PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/bad-summon.json" FAKE_ANSWER="One" \
      "$ROOT/bin/omarchy-menu-select" "${args[@]}" >"$select_tmp/help.out" 2>"$select_tmp/help.err" || status=$?
    (( status == 0 )) ||
      fail "omarchy-menu-select ${args[*]} exits 0" "exit $status: $(cat "$select_tmp/help.err")"
    grep -qF -- "Usage: omarchy-menu-select" "$select_tmp/help.out" ||
      fail "omarchy-menu-select ${args[*]} prints usage to stdout" "out=$(cat "$select_tmp/help.out") err=$(cat "$select_tmp/help.err")"
    [[ ! -s $select_tmp/help.err && ! -e $select_tmp/bad-summon.json ]] ||
      fail "omarchy-menu-select ${args[*]} prints nothing to stderr and does not summon omarchy-shell"
  done
done
select_flag_answer=$(PATH="$select_tmp/bin:$PATH" PAYLOAD_OUT="$select_tmp/flag-opt.json" FAKE_ANSWER="--help" \
  "$ROOT/bin/omarchy-menu-select" "Flags" "-h" "--help")
[[ $select_flag_answer == "--help" ]] && jq -e '.options == ["-h", "--help"]' "$select_tmp/flag-opt.json" >/dev/null ||
  fail "omarchy-menu-select keeps -h and --help as selectable option labels" "$select_flag_answer"
pass "omarchy-menu-select prints usage for -h and --help"

# The Snapshots provider lists systemd-boot's entries. On Limine its menu is
# hidden, and a search must not run omarchy-snapshot list there: it asks sudo
# for snapper's table, with no terminal to ask in.
snapshots_script=$(node -e '
  const src = require("fs").readFileSync(process.argv[1], "utf8")
  process.stdout.write(JSON.parse(src.match(/"snapshots": \{\s*script: ("(?:[^"\\]|\\.)*")/)[1]))
' "$ROOT/shell/plugins/menu/Menu.qml")
mkdir -p "$select_tmp/snapshots"
printf '#!/bin/bash\necho "$BOOT_BACKEND"\n' >"$select_tmp/snapshots/omarchy-boot-backend"
printf '#!/bin/bash\necho "omarchy-snapshot $*" >>"$CALLS"\nprintf "12\\tSnapshot 12 (update)\\n"\n' >"$select_tmp/snapshots/omarchy-snapshot"
chmod +x "$select_tmp/snapshots/"*
rows=$(BOOT_BACKEND=limine CALLS="$select_tmp/snapshot-calls" PATH="$select_tmp/snapshots:$PATH" bash -c "$snapshots_script")
[[ -z $rows && ! -e $select_tmp/snapshot-calls ]] || fail "on Limine the Snapshots provider runs nothing" "$rows"
rows=$(BOOT_BACKEND=systemd-boot CALLS="$select_tmp/snapshot-calls" PATH="$select_tmp/snapshots:$PATH" bash -c "$snapshots_script")
[[ $rows == $'Snapshot 12 (update)\t12\t' ]] || fail "on systemd-boot the Snapshots provider lists the entries" "$rows"
pass "the Snapshots provider lists systemd-boot's entries and asks nothing of Limine"
