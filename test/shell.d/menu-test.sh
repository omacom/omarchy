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
  menu.matchesQuery({ id: 'recovery.12', label: snapshotLabel, description: snapshotDetail, snapshotTitle }, '4.0', true),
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
    important: false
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
  dynamic: menu.normalizeItem('dynamic', { label: 'Dynamic', provider: 'items' })
}
const visibilityOrder = Object.keys(visibilityItems)
assert(!menu.isVisible(visibilityItems, visibilityOrder, { 'hardware.laptop': false }, visibilityItems.hardware), 'menu hides a submenu with no visible children')
assert(menu.isVisible(visibilityItems, visibilityOrder, { 'hardware.laptop': true }, visibilityItems.hardware), 'menu shows a submenu with a visible child')
assert(!menu.isVisible(visibilityItems, visibilityOrder, { 'nested.branch.leaf': false }, visibilityItems.nested), 'menu hides recursively empty submenus')
assert(menu.isVisible(visibilityItems, visibilityOrder, {}, visibilityItems.dynamic), 'menu keeps provider-backed submenus visible')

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
assert(menu.matchesQuery(entry, 'theme', true), 'menu matches labels and aliases')
assert(menu.matchesQuery(entry, 'colors', true), 'menu matches aliases')
assert(!menu.matchesQuery(entry, 'missing', true), 'menu rejects missing terms')
assert(!menu.matchesQuery(entry, 'theme', false), 'menu hides invisible matches')
assert(menu.searchScore(merged.items, entry, 'theme') < menu.searchScore(merged.items, entry, 'appearance'), 'menu scores name matches above description matches')

assertDeepEqual(
  menu.displayRow(merged.items, merged.itemOrder, {}, {}, entry, 'Style', 12),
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
    score: 12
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
  { id: 'apps.vim', parent: 'apps', kind: 'app', label: 'Vim', description: '', aliases: [] }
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
assert(menu.matchesQuery(routed.items['apps.htop'], 'system', true), 'menu still finds an app by its keywords in search')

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
  assertDeepEqual(checked(undefined), ['clear'], 'menu checks Clear Bar on the default config')
  assertDeepEqual(checked({}), ['clear'], 'menu checks Clear Bar while no background is set')
  assertDeepEqual(checked({ background: 'opaque' }), ['opaque'], 'menu checks Opaque Bar while the bar is opaque')
  assertDeepEqual(checked({ background: 'glassy' }), ['glassy'], 'menu checks Glassy Bar while the bar is glassy')
  assertDeepEqual(checked({ background: 'none' }), ['clear'], 'menu checks Clear Bar while the bar has no background')
  assertDeepEqual(checked({ transparent: true }), ['clear'], 'menu checks Clear Bar for a bar made transparent before backgrounds')
  assertDeepEqual(checked({ transparent: false }), ['opaque'], 'menu checks Opaque Bar for a bar explicitly opaque before backgrounds')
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
  assertDeepEqual(checked(undefined), ['bottom'], 'menu checks Bottom Dock while no position is set')
  assertDeepEqual(checked({ position: 'left' }), ['left'], 'menu checks Left Dock while the dock is on the left')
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

// --- Fuzzy matching, diacritics, frecency, opt-out, and adversarial perf ---
{
  const frecency = requireFromRoot('shell/Commons/Frecency.js')
  const T0 = 1700000000

  const fuzzyItems = {
    root: menu.normalizeItem('root', { label: 'Go' }),
    apps: menu.normalizeItem('apps', { label: 'Apps', provider: 'apps' }),
    'apps.firefox': { id: 'apps.firefox', parent: 'apps', kind: 'app', appId: 'firefox.desktop', label: 'Firefox', description: 'Web browser', aliases: ['browser'], searchTerms: [], order: 10 },
    'apps.files': { id: 'apps.files', parent: 'apps', kind: 'app', appId: 'files.desktop', label: 'Files', description: 'File manager', aliases: [], searchTerms: [], order: 11 },
    'apps.obs': { id: 'apps.obs', parent: 'apps', kind: 'app', appId: 'com.obsproject.Studio.desktop', label: 'OBS Studio', description: 'Streaming and recording', aliases: [], searchTerms: [], order: 12 },
    'apps.obsidian': { id: 'apps.obsidian', parent: 'apps', kind: 'app', appId: 'obsidian.desktop', label: 'Obsidian', description: 'Markdown notes', aliases: [], searchTerms: [], order: 13 },
    'apps.grok': { id: 'apps.grok', parent: 'apps', kind: 'app', appId: 'grok-bot.desktop', label: 'Grok Bot', description: 'AI assistant', aliases: [], searchTerms: [], order: 14 },
    'apps.cafe': { id: 'apps.cafe', parent: 'apps', kind: 'app', appId: 'cafe.desktop', label: 'Café', description: 'Coffee timer', aliases: [], searchTerms: [], order: 15 },
    'apps.okonomi': { id: 'apps.okonomi', parent: 'apps', kind: 'app', appId: 'okonomi.desktop', label: 'Økonomi Plan', description: 'Budget planner', aliases: [], searchTerms: [], order: 16 },
    'apps.subonly': { id: 'apps.subonly', parent: 'apps', kind: 'app', appId: 'subonly.desktop', label: 'Myobs Tool', description: '', aliases: [], searchTerms: [], order: 17 },
    'apps.aliassub': { id: 'apps.aliassub', parent: 'apps', kind: 'app', appId: 'aliassub.desktop', label: 'Capture Utility', description: '', aliases: ['obs-alias'], searchTerms: [], order: 18 },
    'apps.fuzzonly': { id: 'apps.fuzzonly', parent: 'apps', kind: 'app', appId: 'fuzzonly.desktop', label: 'Oxbxsx App', description: '', aliases: [], searchTerms: [], order: 19 },
    'capture.screenshot': menu.normalizeItem('capture.screenshot', { label: 'Screenshot', action: 'omarchy-screenshot', description: 'Take a picture of the screen' }),
    'setup.bluetooth': menu.normalizeItem('setup.bluetooth', { label: 'Bluetooth', action: 'omarchy-bt', aliases: ['wireless'], searchTerms: ['audio-device'] }),
    'prose.calc': menu.normalizeItem('prose.calc', { label: 'Calculator', action: 'calc', description: 'Perform arithmetic, scientific or financial calculations' }),
    'meta.label': menu.normalizeItem('meta.label', { label: 'Quasar', action: 'a' }),
    'meta.leaf': menu.normalizeItem('meta.quasar', { label: 'Star Tool', action: 'b' }),
    'meta.alias': menu.normalizeItem('meta.alias', { label: 'Sky Tool', aliases: ['quasar'], action: 'c' }),
    'meta.search': menu.normalizeItem('meta.search', { label: 'Space Tool', searchTerms: ['quasar'], action: 'd' }),
    'meta.desc': menu.normalizeItem('meta.desc', { label: 'Orbit Tool', description: 'Inspect a quasar signal', action: 'e' })
  }
  let ord = 20
  for (const k of Object.keys(fuzzyItems)) {
    if (fuzzyItems[k].order === undefined) fuzzyItems[k].order = ord++
  }

  // Fuzzy matching on labels, leafIds, aliases, searchTerms.
  assert(menu.matchesQuery(fuzzyItems['apps.firefox'], 'frfx', true), 'menu fuzzy: frfx matches Firefox')
  assert(menu.matchesQuery(fuzzyItems['capture.screenshot'], 'scrsht', true), 'menu fuzzy: scrsht matches Screenshot')
  assert(menu.matchesQuery(fuzzyItems['setup.bluetooth'], 'bt', true), 'menu fuzzy: bt matches Bluetooth')
  assert(menu.matchesQuery(fuzzyItems['apps.grok'], 'gb', true), 'menu fuzzy: gb matches Grok Bot')
  assert(menu.matchesQuery(fuzzyItems['setup.bluetooth'], 'wrlss', true), 'menu fuzzy: fuzzy matches aliases')
  assert(menu.matchesQuery(fuzzyItems['setup.bluetooth'], 'audv', true), 'menu fuzzy: fuzzy matches searchTerms')
  assert(menu.matchesQuery(fuzzyItems['meta.leaf'], 'qsr', true), 'menu fuzzy: fuzzy matches leafId')

  // Prose description remains whole-word-only (no loose subsequence or partial-word false positives).
  assert(!menu.matchesQuery(fuzzyItems['prose.calc'], 'contact', true), 'menu fuzzy: prose description rejects loose subsequence "contact"')
  assert(!menu.matchesQuery(fuzzyItems['prose.calc'], 'scntfc', true), 'menu fuzzy: prose description rejects fuzzy subsequence "scntfc"')
  assert(!menu.matchesQuery(fuzzyItems['prose.calc'], 'scient', true), 'menu fuzzy: prose description rejects partial-word substring "scient"')
  assert(menu.matchesQuery(fuzzyItems['prose.calc'], 'scientific', true), 'menu fuzzy: prose description still matches whole word')

  // Metadata precedence: label > leafId/aliases/searchTerms > description.
  {
    const sLabel = menu.searchScore(fuzzyItems, fuzzyItems['meta.label'], 'qsr')
    const sLeaf = menu.searchScore(fuzzyItems, fuzzyItems['meta.leaf'], 'qsr')
    const sAlias = menu.searchScore(fuzzyItems, fuzzyItems['meta.alias'], 'qsr')
    const sSearch = menu.searchScore(fuzzyItems, fuzzyItems['meta.search'], 'qsr')
    const sDesc = menu.searchScore(fuzzyItems, fuzzyItems['meta.desc'], 'quasar')
    assert(sLabel < sLeaf, 'menu fuzzy: label match beats leafId match')
    assert(sLabel < sAlias, 'menu fuzzy: label match beats alias match')
    assert(sLabel < sSearch, 'menu fuzzy: label match beats searchTerms match')
    assert(sLeaf < sDesc && sAlias < sDesc && sSearch < sDesc, 'menu fuzzy: metadata fuzzy matches beat description matches')
  }

  // Diacritic folding in menu search.
  assert(menu.matchesQuery(fuzzyItems['apps.cafe'], 'cafe', true), 'menu diacritics: cafe matches Café')
  assert(menu.matchesQuery(fuzzyItems['apps.okonomi'], 'okonomi', true), 'menu diacritics: okonomi matches Økonomi Plan')
  assert(menu.matchesQuery(fuzzyItems['apps.cafe'], 'cafe', true, { fuzzy: false }), 'menu diacritics: cafe matches Café even with fuzzy: false')

  // Frecency promotion: within-tier (fi -> Firefox over Files) AND cross-tier (obs -> heavily-used Obsidian over unused OBS Studio).
  {
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.firefox'], 'fi')
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.files'], 'fi'),
      'menu baseline: Firefox (order 10) beats Files (order 11) before frecency'
    )
    // Baseline: without frecency, Files (order 11) vs Firefox (order 10); promote Files with frecency.
    let fState = frecency.emptyState()
    for (let i = 0; i < 5; i++) fState = frecency.recordUse(fState, 'app:files.desktop', T0 + i)
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.files'], 'fi', { frecency: fState, now: T0 + 5 })
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.firefox'], 'fi', { frecency: fState, now: T0 + 5 }),
      'menu frecency: promotes used Files over Firefox within prefix tier'
    )

    // Cross-tier: without frecency, OBS Studio (whole-word) beats Obsidian (prefix) for "obs".
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.obs'], 'obs')
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.obsidian'], 'obs'),
      'menu baseline: unused OBS Studio (whole-word) beats Obsidian (prefix) for "obs"'
    )
    let heavy = frecency.emptyState()
    for (let i = 0; i < 25; i++) heavy = frecency.recordUse(heavy, 'app:obsidian.desktop', T0 + i)
    for (let i = 0; i < 50; i++) heavy = frecency.recordUse(heavy, 'app:subonly.desktop', T0 + i)
    for (let i = 0; i < 50; i++) heavy = frecency.recordUse(heavy, 'app:fuzzonly.desktop', T0 + i)

    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.obsidian'], 'obs', { frecency: heavy, now: T0 + 50 })
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.obs'], 'obs', { frecency: heavy, now: T0 + 50 }),
      'menu frecency: heavily-used Obsidian (prefix) beats unused OBS Studio (whole-word) for "obs"'
    )
    // Tier boundary invariants: unused prefix STILL beats max-frecency substring; unused substring STILL beats max-frecency fuzzy.
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.obsidian'], 'obs', { frecency: frecency.emptyState(), now: T0 + 50 })
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.subonly'], 'obs', { frecency: heavy, now: T0 + 50 }),
      'menu frecency: unused prefix match STILL beats heavily-used substring match'
    )
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.subonly'], 'obs', { frecency: frecency.emptyState(), now: T0 + 50 })
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.fuzzonly'], 'obs', { frecency: heavy, now: T0 + 50 }),
      'menu frecency: unused substring match STILL beats heavily-used fuzzy match'
    )
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.aliassub'], 'obs', { frecency: frecency.emptyState(), now: T0 + 50 })
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.fuzzonly'], 'obs', { frecency: heavy, now: T0 + 50 }),
      'menu frecency: unused alias/leafId substring match (tier 40) STILL beats heavily-used label fuzzy match (tier 60)'
    )

    // Cross-kind regression: unused non-app alias substring ("Capture" / "screenshot") MUST beat
    // a heavily-used important app fuzzy match ("Syncthing") for query "sc".
    {
      const captureEntry = { id: 'capture', parent: 'root', kind: 'menu', label: 'Capture', description: '', aliases: ['screenshot'], searchTerms: [], important: false, order: 50 }
      const syncthingEntry = { id: 'apps.syncthing', parent: 'apps', kind: 'app', appId: 'syncthing.desktop', label: 'Syncthing', description: '', aliases: [], searchTerms: [], important: true, order: 5 }
      const crossItems = { ...fuzzyItems, capture: captureEntry, 'apps.syncthing': syncthingEntry }
      let syncHeavy = frecency.emptyState()
      for (let i = 0; i < 50; i++) syncHeavy = frecency.recordUse(syncHeavy, 'app:syncthing.desktop', T0 + i)
      assert(menu.matchesQuery(captureEntry, 'sc', true) && menu.matchesQuery(syncthingEntry, 'sc', true), 'menu cross-kind: both Capture and Syncthing match "sc"')
      assert(
        menu.searchScore(crossItems, captureEntry, 'sc', { frecency: frecency.emptyState(), now: T0 + 50 })
          < menu.searchScore(crossItems, syncthingEntry, 'sc', { frecency: syncHeavy, now: T0 + 50 }),
        'menu cross-kind: unused non-app alias substring (Capture/screenshot) beats max-frecency important app fuzzy match (Syncthing) for "sc"'
      )
    }

    function firstMatch(activeMenu, query, entries) {
      const usageBoost = (key, limit) => frecency.boost(heavy, key, T0 + 50, limit)
      const rows = entries.map(entry => {
        const row = { path: entry.id }
        row.score = menu.searchScore(ranked.items, entry, query, { activeMenu, usageBoost }, row)
        return row
      })
      menu.sortSearchRows(rows)
      return rows[0].path
    }
    assertEqual(firstMatch('root', 'icons', [ranked.items.apps, ranked.items['appearance.icons']]), 'appearance.icons',
      'an exact Icons match beats the fuzzy applications alias at the root')
    const installer = { ...fuzzyItems['apps.obsidian'], label: 'Installer' }
    assertEqual(firstMatch('root', 'ins', [installer, ranked.items.install]), 'install',
      'Install beats a heavily used nested app with the same prefix')
    assertEqual(firstMatch('root', 'ins', [ranked.items.install, { ...installer, label: 'Ins' }]), installer.id,
      'an exact nested match still beats a direct prefix')
    assertEqual(firstMatch('install', 'cli', [ranked.items['install.ai.cli'], ranked.items['install.cli']]), 'install.cli',
      'a direct CLI match wins over a deeper CLI match in Install')
    assertEqual(firstMatch('root', 'obs', [fuzzyItems['apps.obs'], fuzzyItems['apps.obsidian']]), 'apps.obsidian',
      'frecency still promotes a frequently used app prefix over a whole word')
    assertEqual(firstMatch('apps', 'obs', [fuzzyItems['apps.obs'], fuzzyItems['apps.obsidian']]), 'apps.obsidian',
      'opening Apps preserves the same frecency promotion for direct matches')

    // Opt-out toggles.
    assert(!menu.matchesQuery(fuzzyItems['apps.firefox'], 'frfx', true, { fuzzy: false }), 'menu opt-out: fuzzy: false rejects frfx')
    assert(
      menu.searchScore(fuzzyItems, fuzzyItems['apps.obs'], 'obs', { frecency: null, now: T0 + 50 })
        < menu.searchScore(fuzzyItems, fuzzyItems['apps.obsidian'], 'obs', { frecency: null, now: T0 + 50 }),
      'menu opt-out: frecency: null preserves default order'
    )
  }

  // Adversarial performance regression test: 300 entries queried with long/repeated-term pastes < 100ms.
  {
    const benchItems = {}
    const benchList = []
    for (let i = 0; i < 300; i++) {
      const id = `apps.bench-${i}`
      const entry = {
        id,
        parent: 'apps',
        kind: 'app',
        appId: `bench-${i}.desktop`,
        label: `Application Number ${i} Workspace Editor`,
        description: 'Open source productivity utility for desktop workflows',
        aliases: [`tool-${i}`, 'editor', 'workspace'],
        searchTerms: ['productivity'],
        order: i
      }
      benchItems[id] = entry
      benchList.push(entry)
    }
    const longQuery = 'a'.repeat(256)
    const repeatedQuery = 'e '.repeat(2048) + 'zzzz'

    // As in the menu guard budget, allow for preemption in the parallel suite.
    let elapsedMs = Infinity
    for (let attempt = 0; attempt < 3 && elapsedMs >= 100; attempt++) {
      const start = performance.now()
      for (const q of [longQuery, repeatedQuery]) {
        for (const entry of benchList) {
          if (menu.matchesQuery(entry, q, true)) menu.searchScore(benchItems, entry, q)
        }
      }
      elapsedMs = Math.min(elapsedMs, performance.now() - start)
    }
    assert(elapsedMs < 100, 'menu adversarial queries across 300 entries finish in under 100ms', `${elapsedMs}ms`)
  }

  // Seeded property-based cross-kind tier-invariant test (500 random entries & frecency states):
  // prefix > substring, nameText substring > labelFuzzy > metaFuzzy > description must NEVER invert
  // even when kind (app/action/menu) and important (true/false) are independently randomized on both sides.
  {
    function mulberry32(seed) {
      let a = seed >>> 0
      return function() {
        a |= 0
        a = (a + 0x6d2b79f5) | 0
        let t = Math.imul(a ^ (a >>> 15), 1 | a)
        t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
        return ((t ^ (t >>> 14)) >>> 0) / 4294967296
      }
    }

    const rng = mulberry32(0x3E401234)
    const fillerChars = 'defghijklmnpqrtuvwxyz0123456789'
    const kinds = ['app', 'action', 'menu']
    const randFiller = (minLen, maxLen) => {
      const len = minLen + Math.floor(rng() * (maxLen - minLen + 1))
      let s = ''
      for (let i = 0; i < len; i++) s += fillerChars[Math.floor(rng() * fillerChars.length)]
      return s
    }
    const boostStateFor = (key, count) => {
      let st = frecency.emptyState()
      const uses = Math.min(count, 60)
      for (let i = 0; i < uses; i++) st = frecency.recordUse(st, key, T0 + i)
      return st
    }

    const TIER_CASES = 500
    const needle = 'obs'
    const baseTree = {
      root: menu.normalizeItem('root', { label: 'Go' }),
      apps: menu.normalizeItem('apps', { label: 'Apps', provider: 'apps' }),
      tools: menu.normalizeItem('tools', { label: 'Tools' }),
      'tools.deep': menu.normalizeItem('tools.deep', { label: 'Deep' })
    }

    for (let i = 0; i < TIER_CASES; i++) {
      const fCount = Math.floor(rng() * 1001)
      const ordBase = Math.floor(rng() * 500)

      const mk = (slug, fields, orderOffset) => {
        const kind = kinds[Math.floor(rng() * kinds.length)]
        const isApp = kind === 'app'
        const parent = isApp ? 'apps' : (rng() < 0.5 ? 'tools' : 'tools.deep')
        return {
          id: `${parent}.${slug}`,
          parent,
          kind,
          appId: isApp ? `${slug}.desktop` : '',
          label: fields.label,
          description: fields.description || '',
          aliases: fields.aliases || [],
          searchTerms: fields.searchTerms || [],
          important: rng() < 0.5,
          order: ordBase + orderOffset
        }
      }

      const prefixEntry = mk('pref', { label: 'obs' + randFiller(1, 95) }, 500)
      const subEntry = mk('sub', { label: randFiller(1, 50) + 'obs' + randFiller(1, 45) }, 400)
      const aliasSubEntry = mk('asub', { label: randFiller(5, 40), aliases: [randFiller(1, 10) + 'obs' + randFiller(1, 10)] }, 300)
      const labelFuzzyEntry = mk('lfuzz', { label: randFiller(1, 15) + 'o' + randFiller(1, 15) + 'b' + randFiller(1, 15) + 's' + randFiller(1, 15) }, 200)
      const metaFuzzyEntry = mk('mfuzz', { label: randFiller(5, 40), aliases: [randFiller(1, 10) + 'o' + randFiller(1, 10) + 'b' + randFiller(1, 10) + 's' + randFiller(1, 10)] }, 100)
      const descEntry = mk('desc', { label: randFiller(5, 40), description: randFiller(1, 20) + ' obs ' + randFiller(1, 20) }, 0)

      const itemsMap = {
        ...baseTree,
        [prefixEntry.id]: prefixEntry,
        [subEntry.id]: subEntry,
        [aliasSubEntry.id]: aliasSubEntry,
        [labelFuzzyEntry.id]: labelFuzzyEntry,
        [metaFuzzyEntry.id]: metaFuzzyEntry,
        [descEntry.id]: descEntry
      }

      const pairs = [
        ['prefix > substring', prefixEntry, subEntry],
        ['nameText substring > labelFuzzy', aliasSubEntry, labelFuzzyEntry],
        ['labelFuzzy > metaFuzzy', labelFuzzyEntry, metaFuzzyEntry],
        ['metaFuzzy > description', metaFuzzyEntry, descEntry]
      ]

      for (const [desc, hi, lo] of pairs) {
        const loKey = lo.kind === 'app' ? `app:${lo.appId}` : `menu:${lo.id}`
        const loState = boostStateFor(loKey, fCount)
        if (!menu.matchesQuery(hi, needle, true) || !menu.matchesQuery(lo, needle, true)) {
          fail(`MenuModel tier invariant matchesQuery (${desc})`, `case=${i} hi=${JSON.stringify(hi)} lo=${JSON.stringify(lo)}`)
        }
        const sHi = menu.searchScore(itemsMap, hi, needle, { frecency: frecency.emptyState(), now: T0 + 100 })
        const sLo = menu.searchScore(itemsMap, lo, needle, { frecency: loState, now: T0 + 100 })
        // Lower score wins in MenuModel.searchScore.
        if (!(sHi < sLo)) {
          fail(`MenuModel tier invariant (${desc})`, `case=${i} hi=(${hi.kind},imp=${hi.important},s=${sHi}) lo=(${lo.kind},imp=${lo.important},f=${fCount},s=${sLo})`)
        }
      }
    }
    pass(`MenuModel cross-kind tier invariants (prefix > substring, nameText > labelFuzzy > metaFuzzy > description) verified over ${TIER_CASES} random cases`)
  }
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
  --on-change '["apply","--set"]' --change-key "k1" --width 640 --maxheight 480)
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
  "$ROOT/bin/omarchy-menu-input" "Reminder (æøå)" --width 400)
[[ $input_answer == "15" ]] || fail "omarchy-menu-input returns the entered value" "$input_answer"
jq -e '
  .mode == "input"
  and .prompt == "Reminder (æøå)"
  and .width == 400
' "$select_tmp/input.json" >/dev/null || fail "omarchy-menu-input builds the expected JSON payload" "$(cat "$select_tmp/input.json")"
pass "omarchy-menu-input builds the expected JSON payload"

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
