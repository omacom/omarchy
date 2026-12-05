#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

ROOT="$ROOT" run_node_test <<'JS'
const dock = requireFromRoot('shell/plugins/dock/DockModel.js')

assertEqual(dock.normalizePosition('left'), 'left', 'dock accepts a valid position')
assertEqual(dock.normalizePosition(' Top '), 'top', 'dock reads a position loosely')
assertEqual(dock.normalizePosition('diagonal'), 'bottom', 'dock falls back to the bottom')
assertEqual(dock.normalizePosition(undefined), 'bottom', 'dock sits at the bottom by default')
assert(dock.isVertical('right') && !dock.isVertical('top'), 'dock runs vertically on the left and right')
assertEqual(dock.normalizeVisibility(undefined), 'first-app', 'dock hides once its workspace has a window by default')
assertEqual(dock.normalizeVisibility('always'), 'always', 'dock accepts a valid visibility')
assertEqual(dock.normalizeVisibility('off'), 'off', 'dock can be turned off')
assertEqual(dock.normalizeVisibility('sometimes'), 'first-app', 'dock falls back from an unknown visibility')
assertEqual(dock.normalizeVisibility(undefined, true), 'hidden', 'a config that auto-hid the dock keeps it hidden')
assertEqual(dock.normalizeVisibility('always', true), 'always', 'a visibility wins over the old auto-hide')
assertEqual(dock.nearestEdge(100, 500, 1600, 1000, 'top'), 'left', 'a dock dragged near the left edge moves there')
assertEqual(dock.nearestEdge(800, 40, 1600, 1000, 'top'), 'left', "a dock dragged to the bar's edge goes to the next closest one")
assertEqual(dock.nearestEdge(800, 40, 1600, 1000, ''), 'top', 'without a bar every edge is open to the dock')

assertDeepEqual(
  dock.pinnedIds({ pinned: ['chromium', 'org.gnome.Nautilus.desktop', 'chromium', ''] }, { pinned: ['spotify'] }),
  ['chromium', 'org.gnome.Nautilus'],
  'dock pins each desktop id once, without its .desktop suffix'
)
assertDeepEqual(dock.pinnedIds({}, { pinned: ['spotify'] }), ['spotify'], 'dock falls back to the default pins')
assertDeepEqual(dock.pinnedIds({ pinned: [] }, { pinned: ['spotify'] }), [], 'dock keeps an emptied pin list empty')

const app = (key, id, extra) => Object.assign({ key, id, hasEntry: true, workspaceId: 3 }, extra)
const items = dock.buildItems(['chromium', 'Alacritty'], [
  app('signal', 1),
  app('chromium', 2),
  app('signal', 3),
  app('org.omarchy.agent', 4, { hasEntry: false }),
  app('foot', 5, { workspaceId: -98 })
])
assertDeepEqual(
  items.map(item => [item.key, item.pinned, item.windows.map(window => window.id)]),
  [
    ['chromium', true, [2]],
    ['Alacritty', true, []],
    ['signal', false, [1, 3]]
  ],
  'dock lists pinned apps first, then running apps grouped by app, leaving out helpers and special workspaces'
)

assert(!dock.isDockWindow(app('foot', 6, { workspaceId: 0 })), 'dock leaves out windows without a regular workspace')
assert(
  dock.isDockWindow(app('xeyes', 7, { hasEntry: false, workspaceId: -99, minimized: true })),
  'dock keeps a minimized window without a desktop entry, so it can come back'
)
assertEqual(dock.dropIndex(2, 0, 40, 6), 2, 'dock keeps a barely dragged app in its slot')
assertEqual(dock.dropIndex(2, 85, 40, 6), 4, 'dock lands a dragged app as many slots on as the pointer went')
assertEqual(dock.dropIndex(2, -500, 40, 6), 0, 'dock lands an app dragged past the start in the first slot')
assertEqual(dock.dropIndex(2, 500, 40, 6), 5, 'dock lands an app dragged past the end in the last slot')

const allPins = ['chromium', 'Alacritty', 'spotify-not-installed', 'signal']
const pinned = { chromium: true, Alacritty: true, signal: true }
assertDeepEqual(
  dock.pinsInOrder(['signal', 'chromium', 'Alacritty', 'slack'], pinned, allPins),
  ['signal', 'chromium', 'Alacritty', 'spotify-not-installed'],
  'dock saves pins in its order, keeping pins it does not show'
)
assertDeepEqual(
  dock.pinsInOrder(['chromium', 'slack', 'Alacritty', 'signal'], Object.assign({ slack: true }, pinned), allPins),
  ['chromium', 'slack', 'Alacritty', 'signal', 'spotify-not-installed'],
  'dock pins a running app dragged in among the pins'
)

assertDeepEqual(
  dock.orderWithKeyAt(['chromium', 'Alacritty', 'signal'], 'obsidian', 1),
  ['chromium', 'obsidian', 'Alacritty', 'signal'],
  'dock puts an app dropped from the app grid where it lands'
)
assertDeepEqual(
  dock.orderWithKeyAt(['chromium', 'Alacritty', 'signal'], 'chromium', 2),
  ['Alacritty', 'signal', 'chromium'],
  'dock moves an app it already shows to where it is dropped'
)
assertDeepEqual(
  dock.orderWithKeyAt(['chromium', 'slack', 'signal'], 'slack', 3),
  ['chromium', 'signal', 'slack'],
  'dock puts an app kept in the dock at the end'
)

const terminalEntries = [
  { id: 'nvim', execString: 'nvim %F', command: ['nvim', '%F'], runInTerminal: true },
  { id: 'HEY TUI', execString: 'xdg-terminal-exec --app-id=org.omarchy.hey -e hey tui', command: ['xdg-terminal-exec', '--app-id=org.omarchy.hey', '-e', 'hey', 'tui'], runInTerminal: false },
  { id: 'btop', execString: '/usr/bin/btop', command: ['/usr/bin/btop'], runInTerminal: true }
]
assertEqual(dock.claimingEntryId('org.omarchy.nvim', terminalEntries), 'nvim', 'dock gives Neovim launched by the TUI launcher its own entry')
assertEqual(dock.claimingEntryId('org.omarchy.btop', terminalEntries), 'btop', 'dock matches a terminal entry by its program name')

const standIns = ['omarchy-terminal', 'omarchy-browser']
assertEqual(dock.standInKey('foot', ['System', 'TerminalEmulator'], standIns), 'omarchy-terminal', 'a pinned Terminal claims the terminal it opened')
assertEqual(dock.standInKey('google-chrome', ['Network', 'WebBrowser'], standIns), 'omarchy-browser', 'a pinned Browser claims the browser it opened')
assertEqual(dock.standInKey('foot', ['TerminalEmulator'], ['foot', 'omarchy-terminal']), 'foot', 'a terminal pinned itself keeps its own windows')
assertEqual(dock.standInKey('foot', ['TerminalEmulator'], []), 'foot', 'an unpinned Terminal claims nothing')
assertEqual(dock.standInKey('YouTube', ['Network'], standIns), 'YouTube', 'a web app keeps its own windows')
assertEqual(dock.claimingEntryId('org.omarchy.hey', terminalEntries), 'HEY TUI', 'dock matches an entry that hands the terminal its app id')
assertEqual(dock.claimingEntryId('org.omarchy.agent', terminalEntries), '', 'dock leaves an app id no entry claims unclaimed')
assertEqual(dock.claimingEntryId('Alacritty', terminalEntries), '', 'dock leaves a terminal of its own to its own entry')

const webAppEntries = [
  { id: 'Zoom', startupClass: 'chrome-app.zoom.us__wc_home-Default' },
  { id: 'HEY', startupClass: 'chrome-app.hey.com__-Default' }
]
assertEqual(dock.webAppEntryId('chrome-app.hey.com__messages_new-Default', webAppEntries), 'HEY', 'dock gives a window opened further into a web app to that app')
assertEqual(dock.webAppEntryId('chrome-app.zoom.us__wc_join_123-Default', webAppEntries), 'Zoom', 'dock gives a web app window on another path to the app on its host')
assertEqual(dock.webAppEntryId('chrome-hey.com__-Default', webAppEntries), '', 'dock leaves a web app on another host unclaimed')
assertEqual(dock.webAppEntryId('google-chrome', webAppEntries), '', 'dock leaves a browser window to the browser')

assertDeepEqual(dock.iconCandidates('omarchy-agent', 'omarchy-agent'), ['omarchy-agent'], 'dock uses the claiming entry icon when it has one')
assertDeepEqual(dock.iconCandidates('', 'org.omarchy.terminal'), ['org.omarchy.terminal', 'terminal', 'omarchy'], 'dock tries the suffix then Omarchy icon for unclaimed org.omarchy windows')
assertDeepEqual(dock.iconCandidates('', 'org.omarchy.omarchy'), ['org.omarchy.omarchy', 'omarchy'], 'dock does not repeat omarchy when the suffix is omarchy')
assertDeepEqual(dock.iconCandidates('', 'Omarchy'), ['Omarchy', 'omarchy'], 'dock falls back to the omarchy icon for Omarchy windows')
assertDeepEqual(dock.iconCandidates('', 'xeyes'), ['xeyes'], 'dock leaves other unclaimed windows with their app id')
assertDeepEqual(dock.iconCandidates('', ''), [], 'dock yields no candidates for an empty key')

assertDeepEqual(
  dock.orderItems([{ key: 'chromium' }, { key: 'signal' }, { key: 'slack' }, { key: 'foot' }], ['slack', 'gone', 'chromium']).map(item => item.key),
  ['slack', 'chromium', 'signal', 'foot'],
  'dock keeps its own order, with apps that join going at the end'
)

assert(dock.orderKeepsPins(['slack', 'foot', 'chromium'], ['slack', 'chromium', 'signal']), 'dock order holds while the saved pins follow it')
assert(dock.orderKeepsPins([], ['slack', 'chromium']), 'dock without an order of its own follows the saved pins')
assert(!dock.orderKeepsPins(['slack', 'chromium'], ['chromium', 'slack']), 'dock order gives way to pins saved in another order')
assert(!dock.orderKeepsPins(['slack', 'chromium'], ['signal', 'slack', 'chromium']), 'dock order gives way to a pin saved ahead of it')
const foot = [
  { workspaceId: 2, minimized: false, activated: false },
  { workspaceId: -99, minimized: true, activated: false },
  { workspaceId: 4, minimized: false, activated: false }
]
assertEqual(dock.pickWindow(foot, 4), 2, 'dock brings forward the window on the workspace in front of the user first')
assertEqual(dock.pickWindow(foot, 3), 1, 'dock restores a minimized window before leaving for another workspace')
assertEqual(dock.pickWindow(foot.map((w, i) => Object.assign({}, w, { activated: i === 2 })), 4), 1, 'dock cycles from the window here to the minimized one')
assertEqual(dock.pickWindow([], 4), -1, 'dock has no window to pick for an app that is not running')
assertEqual(dock.pickClickWindow('', foot, 3), 1, 'a click on a running app brings a window forward')
assertEqual(dock.pickClickWindow('new', foot, 4), 1, 'a click on an app that asks for new windows restores a minimized one first')
assertEqual(dock.pickClickWindow('new', [foot[0], foot[2]], 4), -1, 'a click on an app that asks for new windows starts another')
assertEqual(dock.pickClickWindow('workspace', foot, 4), 2, 'a click on a workspace app brings forward the one on this workspace')
assertEqual(dock.pickClickWindow('workspace', foot, 3), 1, 'a click on a workspace app restores a minimized one rather than leaving for another workspace')
assertEqual(dock.pickClickWindow('workspace', [foot[0], foot[2]], 3), -1, 'a click on a workspace app opens another when none is on this workspace')

const fs = require('fs')
const vm = require('vm')
const dockQml = fs.readFileSync(path.join(root, 'shell/plugins/dock/Dock.qml'), 'utf8')
const bringForwardFn = dockQml.match(/function bringForward\(window\) \{[\s\S]*?\n  \}/)[0]
const dispatches = []
const unsets = []
const dockCtx = {
  Hyprland: {
    focusedMonitor: { activeWorkspace: { id: 2 } },
    dispatch(expr) { dispatches.push(expr) }
  },
  scheduleNoAnimUnset(addr) { unsets.push(addr) }
}
vm.runInNewContext(bringForwardFn, dockCtx)

let fallbackActivated = 0
dockCtx.bringForward({ address: '0x1" }); os.execute("id"); --', minimized: false, toplevel: { activate() { fallbackActivated += 1 } } })
assertEqual(dispatches.length, 0, 'dock bringForward rejects non-hex window addresses before Lua dispatch')
assertEqual(fallbackActivated, 1, 'dock bringForward falls back to toplevel.activate on invalid address')

dockCtx.bringForward({ address: 'deadbeef', minimized: false, toplevel: { activate() {} } })
assert(dispatches.length === 2 && dispatches.every(d => d.includes('address:0xdeadbeef')), 'dock bringForward dispatches valid hex addresses in-process')

dispatches.length = 0
dockCtx.bringForward({ address: '0xabcd', minimized: true, toplevel: { activate() {} } })
assertEqual(dispatches.length, 4, 'dock bringForward restores minimized windows and brings them forward in-process')
assertDeepEqual(unsets, ['0xabcd'], 'dock bringForward schedules no_anim unset after restoring a minimized window')

const appLibraryQml = fs.readFileSync(path.join(root, 'shell/services/AppLibrary.qml'), 'utf8')
const iconSourceFn = appLibraryQml.match(/function iconSource\(icon\) \{[\s\S]*?\n  \}/)[0]
const iconForFn = dockQml.match(/function iconFor\(item\) \{[\s\S]*?\n  \}/)[0]
const libState = {
  iconIndex: {
    omarchy: '/user/icons/hicolor/scalable/apps/omarchy.svg',
    cliamp: '/user/icons/hicolor/scalable/apps/cliamp.svg',
    'application-x-executable': '/user/icons/hicolor/scalable/apps/application-x-executable.svg'
  },
  themeRevision: 3,
  userIconsPath: '/user/icons/'
}
const libCtx = {
  root: libState,
  Util: { fileUrl: p => 'file://' + p },
  Quickshell: { iconPath: name => name === 'application-x-executable' ? 'image://icon/' + name : '' }
}
vm.runInNewContext(iconSourceFn, libCtx)
const iconDockCtx = {
  DockModel: dock,
  root: { appLibrary: { iconSource: libCtx.iconSource } },
  entryFor: item => item && item.key === 'omarchy-agent' ? { icon: 'omarchy-agent' } : null,
  Quickshell: libCtx.Quickshell
}
vm.runInNewContext(iconForFn, iconDockCtx)
assertEqual(
  iconDockCtx.iconFor({ key: 'org.omarchy.terminal' }),
  'file:///user/icons/hicolor/scalable/apps/omarchy.svg?theme=3',
  'dock gives an unclaimed org.omarchy.terminal window the themed omarchy icon'
)
assertEqual(
  iconDockCtx.iconFor({ key: 'org.omarchy.cliamp' }),
  'file:///user/icons/hicolor/scalable/apps/cliamp.svg?theme=3',
  'dock prefers a matching suffix icon for an unclaimed org.omarchy TUI window'
)
assertEqual(
  iconDockCtx.iconFor({ key: 'Omarchy' }),
  'file:///user/icons/hicolor/scalable/apps/omarchy.svg?theme=3',
  'dock gives an unclaimed Omarchy window the themed omarchy icon'
)
assertEqual(
  iconDockCtx.iconFor({ key: 'xeyes' }),
  'file:///user/icons/hicolor/scalable/apps/application-x-executable.svg?theme=3',
  'dock falls back to the indexed application-x-executable icon for unknown apps'
)
delete libState.iconIndex['application-x-executable']
assertEqual(
  iconDockCtx.iconFor({ key: 'xeyes' }),
  'image://icon/application-x-executable',
  'dock falls back to Quickshell.iconPath when application-x-executable is not indexed yet'
)

const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const shellFn = name => {
  const match = shellQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))
  assert(match, `shell.qml defines ${name}()`)
  return match[0]
}
const shellFns = [
  'manifestHasKind',
  'pluginHasBarCapabilities',
  'publicBarConfig',
  'publicIdleConfigFor',
  'pluginCloneMaySummon',
  'pluginCloneMayHide',
  'pluginOwnsTarget',
  'barEntryConfigured',
  'barPluginMayControl',
  'pluginShellCapabilityProfile',
  'createScopedPluginShell',
  'pluginShellFor',
  'serviceFor',
  'firstPartyServiceFor',
  'isBarWidgetPanelPlugin',
  'dockAppsOpen',
  'closeDockApps',
  'isStatusDisplayPlugin',
  'dismissesDockApps',
  'isRootMenuPayload',
  'summon',
  'hide',
  'isPluginOpen',
  'toggle'
].map(shellFn).join('\n')

const dockFn = name => {
  const match = dockQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))
  assert(match, `Dock.qml defines ${name}()`)
  return match[0]
}
const dockLauncherFns = ['openApps', 'closeApps', 'isAppsOpen', 'toggleApps'].map(dockFn).join('\n')

function makeDockLauncher(shellApi, initialOpen) {
  const appGrid = {
    opened: initialOpen === true,
    open() { this.opened = true },
    close() { this.opened = false }
  }
  const dockCtx = { appGrid }
  dockCtx.root = { shell: shellApi }
  vm.runInNewContext(dockLauncherFns, dockCtx)
  dockCtx.root.openApps = dockCtx.openApps
  dockCtx.root.closeApps = dockCtx.closeApps
  dockCtx.root.isAppsOpen = dockCtx.isAppsOpen
  dockCtx.root.toggleApps = dockCtx.toggleApps
  return dockCtx.root
}

function makeShellHarness(opts) {
  const clones = (opts && opts.clones) || {}
  const disabledPlugins = (opts && opts.disabledPlugins) || []
  const installedPlugins = Object.assign({
    'omarchy.menu': { id: 'omarchy.menu', kinds: ['menu', 'bar-widget'], __isFirstParty: true },
    'omarchy.osd': { id: 'omarchy.osd', kinds: ['panel'], __isFirstParty: true },
    'omarchy.clipboard': { id: 'omarchy.clipboard', kinds: ['overlay'], __isFirstParty: true },
    'omarchy.audio': { id: 'omarchy.audio', kinds: ['bar-widget'], __isFirstParty: true },
    'omarchy.workspaces': { id: 'omarchy.workspaces', kinds: ['bar-widget'], __isFirstParty: true },
    'omarchy.lock': { id: 'omarchy.lock', kinds: ['service'], __isFirstParty: true },
    'omarchy.dock': { id: 'omarchy.dock', kinds: ['service'], __isFirstParty: true }
  }, (opts && opts.extraPlugins) || {})

  let appsOpen = opts && opts.appsOpen !== undefined ? opts.appsOpen : true
  const delivered = []
  const closedPanels = []
  const barSummoned = []
  const dockService = {
    isAppsOpen() { return appsOpen },
    closeApps() { appsOpen = false }
  }

  const ctx = {
    console: { warn() {} },
    Util: { isPlainObject(v) { return !!v && typeof v === 'object' && !Array.isArray(v) } },
    shellConfig: {},
    barConfig: {},
    _services: {},
    _pluginShellApis: {},
    _pluginShellApiDescriptors: {},
    openPanelIds: {},
    pendingPayloads: {},
    panelLoaders: {},
    pluginBarStateFor() { return {} },
    pluginAppLibraryFor() { return {} },
    revokePluginShellApi() {},
    isAuthenticationService(manifest, id) { return id === 'omarchy.lock' },
    pluginShellApiComponent: {
      createObject(_parent, props) {
        return Object.assign({}, props, {
          hide(id) { return props._hide ? props._hide(String(id || '')) : false },
          summon(id, payloadJson) { return props._summon ? props._summon(String(id || ''), String(payloadJson || '')) : false },
          toggle(id, payloadJson) { return props._toggle ? props._toggle(String(id || ''), String(payloadJson || '')) : false },
          isPluginOpen(id) { return props._isOpen ? props._isOpen(String(id || '')) : false }
        })
      }
    },
    deliverIfLoaded(id) {
      const queue = ctx.pendingPayloads[id]
      if (!Array.isArray(queue) || queue.length === 0) return
      delivered.push({ id, payloads: Array.from(queue) })
      const next = {}
      for (const k in ctx.pendingPayloads) if (k !== id) next[k] = ctx.pendingPayloads[k]
      ctx.pendingPayloads = next
    },
    invokeIfLoaded(id, method) {
      if (method === 'close') closedPanels.push(id)
    }
  }
  ctx.shell = ctx
  ctx.pluginRegistry = {
    installedPlugins,
    resolveEnabledId(id) { return clones[id] || id },
    isEnabled(id) { return !!installedPlugins[id] && !disabledPlugins.includes(id) },
    findEntryLocation() { return { found: false } }
  }
  ctx.bar = {
    summonBarWidget(id) {
      if (id === 'omarchy.workspaces') return false
      barSummoned.push(id)
      return true
    },
    hideBarWidget() { return true },
    isBarWidgetOpen() { return false }
  }

  vm.runInNewContext(shellFns, ctx)
  const dockId = clones['omarchy.dock'] || 'omarchy.dock'
  ctx._services = { [dockId]: dockService }
  return {
    ctx,
    get appsOpen() { return appsOpen },
    set appsOpen(v) { appsOpen = v },
    delivered,
    closedPanels,
    barSummoned
  }
}

// Volume/brightness OSD (and clones of it) must not close the open app grid.
{
  const h = makeShellHarness()
  assertEqual(h.ctx.summon('omarchy.osd', '{"icon":"volume","value":50}'), true, 'summoning omarchy.osd succeeds')
  assertEqual(h.appsOpen, true, 'summoning omarchy.osd leaves the app grid open')
  assertEqual(h.delivered.length, 1, 'summoning omarchy.osd still delivers the OSD payload')
}
{
  const h = makeShellHarness({
    clones: { 'omarchy.osd': 'tester.osd' },
    extraPlugins: { 'tester.osd': { id: 'tester.osd', kinds: ['panel'], omarchy: { clonedFrom: 'omarchy.osd' } } }
  })
  assertEqual(h.ctx.summon('omarchy.osd', '{"icon":"brightness","value":70}'), true, 'summoning a cloned OSD succeeds')
  assertEqual(h.appsOpen, true, 'summoning a cloned OSD leaves the app grid open')
}

// Interactive overlays and bar-widget popups close the app grid; non-popup widgets do not.
{
  const h = makeShellHarness()
  assertEqual(h.ctx.summon('omarchy.workspaces', '{}'), false, 'bar widget without a live popup returns false')
  assertEqual(h.appsOpen, true, 'failed bar-widget summon leaves the app grid open')
  assertEqual(h.ctx.summon('omarchy.audio', '{}'), true, 'bar widget with a live popup succeeds')
  assertEqual(h.appsOpen, false, 'interactive bar-widget popup closes the app grid')
}
{
  const h = makeShellHarness()
  assertEqual(h.ctx.summon('omarchy.clipboard', '{}'), true, 'interactive overlay summons cleanly')
  assertEqual(h.appsOpen, false, 'interactive overlay closes the app grid')
}

// Toggling the root menu dismisses the app grid without opening the menu,
// while non-root modes (keybindings/select/input) and submenus replace it and open.
{
  const h = makeShellHarness()
  assertEqual(h.ctx.toggle('omarchy.menu', '{"menu":"root"}'), true, 'root-menu toggle dismisses open app grid')
  assertEqual(h.appsOpen, false, 'root-menu toggle closes the app grid')
  assertEqual(h.delivered.length, 0, 'root-menu toggle does not stack the menu over the dismissed grid')
}
{
  const h = makeShellHarness({ disabledPlugins: ['omarchy.menu'] })
  assertEqual(h.ctx.toggle('omarchy.menu', '{"menu":"root"}'), false, 'disabled root menu cannot toggle')
  assertEqual(h.appsOpen, true, 'disabled root-menu toggle leaves the app grid open')
}
{
  const h = makeShellHarness()
  assertEqual(h.ctx.toggle('omarchy.menu', '{"mode":"keybindings"}'), true, 'keybindings toggle opens when app grid is open')
  assertEqual(h.appsOpen, false, 'keybindings toggle closes the app grid')
  assertDeepEqual(h.delivered, [{ id: 'omarchy.menu', payloads: ['{"mode":"keybindings"}'] }], 'keybindings mode delivers to omarchy.menu')
}
{
  const h = makeShellHarness()
  assertEqual(h.ctx.toggle('omarchy.menu', '{"mode":"select","options":["a"]}'), true, 'select mode opens when app grid is open')
  assertEqual(h.appsOpen, false, 'select mode closes the app grid')
  assertDeepEqual(h.delivered, [{ id: 'omarchy.menu', payloads: ['{"mode":"select","options":["a"]}'] }], 'select mode delivers to omarchy.menu')
}
{
  const h = makeShellHarness()
  assertEqual(h.ctx.toggle('omarchy.menu', '{"menu":"system"}'), true, 'submenu toggle opens when app grid is open')
  assertEqual(h.appsOpen, false, 'submenu toggle closes the app grid')
  assertDeepEqual(h.delivered, [{ id: 'omarchy.menu', payloads: ['{"menu":"system"}'] }], 'submenu route delivers to omarchy.menu')
}

// Cloned menus get the same root-menu dismissal and keybindings/hide behavior.
{
  const h = makeShellHarness({
    clones: { 'omarchy.menu': 'tester.menu' },
    extraPlugins: { 'tester.menu': { id: 'tester.menu', kinds: ['menu', 'bar-widget'], omarchy: { clonedFrom: 'omarchy.menu' } } }
  })
  assertEqual(h.ctx.toggle('omarchy.menu', '{"menu":"root"}'), true, 'root-menu toggle with cloned menu dismisses open app grid')
  assertEqual(h.appsOpen, false, 'root-menu toggle with cloned menu closes the app grid')
  assertEqual(h.delivered.length, 0, 'root-menu toggle does not open the cloned menu over the dismissed grid')

  h.appsOpen = true
  assertEqual(h.ctx.toggle('omarchy.menu', '{"mode":"keybindings"}'), true, 'keybindings toggle opens the cloned menu')
  assertEqual(h.appsOpen, false, 'keybindings toggle with cloned menu closes the app grid')
  assertDeepEqual(h.delivered, [{ id: 'tester.menu', payloads: ['{"mode":"keybindings"}'] }], 'keybindings mode delivers to the cloned menu')

  assertEqual(h.ctx.hide('omarchy.menu'), true, 'hiding omarchy.menu hides the enabled menu clone')
  assertDeepEqual(h.closedPanels, ['tester.menu'], 'shell.hide resolves omarchy.menu to the enabled clone')
}

// Enabled dock clones receive a scoped shell API that can still hide omarchy.menu
// (and its enabled clone) when opening the app grid, and host menu summons close
// the dock clone's app grid through firstPartyServiceFor("omarchy.dock").
{
  const dockCloneManifest = {
    id: 'tester.dock',
    kinds: ['service'],
    omarchy: { clonedFrom: 'omarchy.dock' }
  }
  const unrelatedManifest = {
    id: 'acme.service',
    kinds: ['service']
  }
  const h = makeShellHarness({
    appsOpen: false,
    clones: { 'omarchy.dock': 'tester.dock' },
    extraPlugins: {
      'tester.dock': dockCloneManifest,
      'acme.service': unrelatedManifest
    }
  })
  const scopedShell = h.ctx.pluginShellFor(dockCloneManifest)
  assert(scopedShell && scopedShell !== h.ctx, 'dock clone receives a scoped shell facade rather than the host shell')
  const dockClone = makeDockLauncher(scopedShell, false)
  h.ctx._services = { 'tester.dock': dockClone }

  assertEqual(h.ctx.summon('omarchy.menu', '{"menu":"root"}'), true, 'summoning omarchy.menu opens the menu')
  assertEqual(h.ctx.isPluginOpen('omarchy.menu'), true, 'omarchy.menu is open before dock clone opens apps')

  dockClone.openApps()
  assertEqual(dockClone.isAppsOpen(), true, 'dock clone opens its app grid')
  assertEqual(h.ctx.isPluginOpen('omarchy.menu'), false, 'dock clone hides omarchy.menu when opening apps')
  assertDeepEqual(h.closedPanels, ['omarchy.menu'], 'dock clone closes the loaded omarchy.menu panel')

  assertEqual(h.ctx.summon('omarchy.menu', '{"menu":"root"}'), true, 'summoning omarchy.menu while dock clone apps are open succeeds')
  assertEqual(dockClone.isAppsOpen(), false, 'summoning omarchy.menu closes the enabled dock clone app grid')

  dockClone.openApps()
  assertEqual(dockClone.isAppsOpen(), true, 'dock clone reopens its app grid')
  assertEqual(h.ctx.toggle('omarchy.menu', '{"menu":"root"}'), true, 'toggling root menu while dock clone apps are open succeeds')
  assertEqual(dockClone.isAppsOpen(), false, 'toggling root menu dismisses the enabled dock clone app grid')

  // Scoped hide stays narrow: dock clones cannot hide other plugins or summon/toggle the menu,
  // and unrelated third-party services cannot hide omarchy.menu.
  assertEqual(scopedShell.hide('omarchy.lock'), false, 'dock clone cannot hide authentication plugins')
  assertEqual(scopedShell.hide('omarchy.clipboard'), false, 'dock clone cannot hide unrelated overlays')
  assertEqual(scopedShell.summon('omarchy.menu', '{}'), false, 'dock clone cannot summon omarchy.menu')
  assertEqual(scopedShell.toggle('omarchy.menu', '{}'), false, 'dock clone cannot toggle omarchy.menu')

  assertEqual(h.ctx.summon('omarchy.menu', '{"menu":"root"}'), true, 're-open omarchy.menu for capability checks')
  const unrelatedShell = h.ctx.pluginShellFor(unrelatedManifest)
  assertEqual(unrelatedShell.hide('omarchy.menu'), false, 'unrelated third-party service cannot hide omarchy.menu')
  assertEqual(h.ctx.isPluginOpen('omarchy.menu'), true, 'omarchy.menu stays open after denied hide')

  // Revoking clonedFrom on the current manifest immediately revokes hide permission.
  h.ctx.pluginRegistry.installedPlugins['tester.dock'] = { id: 'tester.dock', kinds: ['service'] }
  assertEqual(scopedShell.hide('omarchy.menu'), false, 'dock clone loses menu hide permission if clonedFrom is removed')
  assertEqual(h.ctx.isPluginOpen('omarchy.menu'), true, 'omarchy.menu stays open after capability revocation')
}

// Dock clone opening apps also hides an enabled menu clone.
{
  const dockCloneManifest = {
    id: 'tester.dock',
    kinds: ['service'],
    omarchy: { clonedFrom: 'omarchy.dock' }
  }
  const menuCloneManifest = {
    id: 'tester.menu',
    kinds: ['menu', 'bar-widget'],
    omarchy: { clonedFrom: 'omarchy.menu' }
  }
  const h = makeShellHarness({
    appsOpen: false,
    clones: { 'omarchy.dock': 'tester.dock', 'omarchy.menu': 'tester.menu' },
    extraPlugins: {
      'tester.dock': dockCloneManifest,
      'tester.menu': menuCloneManifest
    }
  })
  const scopedShell = h.ctx.pluginShellFor(dockCloneManifest)
  const dockClone = makeDockLauncher(scopedShell, false)
  h.ctx._services = { 'tester.dock': dockClone }

  assertEqual(h.ctx.summon('omarchy.menu', '{"menu":"root"}'), true, 'summoning omarchy.menu opens the enabled menu clone')
  assertEqual(h.ctx.isPluginOpen('omarchy.menu'), true, 'cloned menu is open before dock clone opens apps')

  dockClone.openApps()
  assertEqual(dockClone.isAppsOpen(), true, 'dock clone opens its app grid with cloned menu active')
  assertEqual(h.ctx.isPluginOpen('omarchy.menu'), false, 'dock clone hides the enabled menu clone when opening apps')
  assertDeepEqual(h.closedPanels, ['tester.menu'], 'dock clone closes the loaded menu clone panel')

  assertEqual(h.ctx.summon('omarchy.menu', '{"menu":"root"}'), true, 'summoning cloned menu closes the dock clone app grid')
  assertEqual(dockClone.isAppsOpen(), false, 'dock clone app grid closes when cloned menu is summoned')
}

JS

home="$TMPDIR/home"
mkdir -p "$home/.config/omarchy"
mock_bin="$TMPDIR/bin"
mkdir -p "$mock_bin"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-shell"
cp "$mock_bin/omarchy-shell" "$mock_bin/omarchy-restart-hyprctl"
chmod +x "$mock_bin/omarchy-shell" "$mock_bin/omarchy-restart-hyprctl"
omarchy_dock() { HOME="$home" XDG_STATE_HOME="$home/state" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" omarchy-dock "$@"; }

[[ $(omarchy_dock position) == "bottom" ]] || fail "dock position defaults to bottom"
omarchy_dock position left >/dev/null
jq -e '.dock.position == "left" and .version == 1' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock position is saved" "$(cat "$home/.config/omarchy/shell.json")"
[[ $(omarchy_dock position) == "left" ]] || fail "dock position reads back"
if omarchy_dock position diagonal 2>/dev/null; then
  fail "dock position rejects anything but top, bottom, left, and right"
fi
pass "dock position is set and read through omarchy-dock"

[[ $(omarchy_dock visibility) == "first-app" ]] || fail "dock visibility defaults to first-app"
omarchy_dock visibility always >/dev/null
jq -e '.dock.visibility == "always"' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock visibility is saved" "$(cat "$home/.config/omarchy/shell.json")"
[[ $(omarchy_dock visibility) == "always" ]] || fail "dock visibility reads back"
if omarchy_dock visibility sometimes 2>/dev/null; then
  fail "dock visibility rejects anything but always, first-app, hidden, and off"
fi
omarchy_dock visibility first-app >/dev/null

jq 'del(.dock.background) | .dock.backdrop = false' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock background) == "none" ]] || fail "a dock whose backdrop was turned off stays clear"
jq 'del(.dock.backdrop)' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock background) == "auto" ]] || fail "a dock that never chose a background is auto"
jq '.dock.backdrop = true' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
[[ $(omarchy_dock background) == "glassy" ]] || fail "a dock whose backdrop was turned on stays glassy"
omarchy_dock background none >/dev/null
[[ $(omarchy_dock background) == "none" ]] || fail "dock background turns clear and reads back"
if omarchy_dock background fog 2>/dev/null; then
  fail "dock background rejects anything but auto, glassy, and none"
fi
omarchy_dock background glassy >/dev/null
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a glassy dock turns on Hyprland's blur behind it, where Hyprland reads it"
omarchy_dock background none >/dev/null
[[ ! -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a clear dock turns the blur behind it off"
jq 'del(.dock.background)' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing a dock that never chose a background turns its blur on"
jq '.dock.background = "none"' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ ! -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing a hand-edited clear dock turns its blur off"
omarchy_dock background glassy >/dev/null
jq '.dock.visibility = "off"' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ ! -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a dock turned off leaves Hyprland's blur off"
jq '.dock.visibility = "first-app"' "$home/.config/omarchy/shell.json" >"$TMPDIR/shell.json" && mv "$TMPDIR/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock sync-glass
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "a glassy dock turned back on gets its blur back"
cp "$home/.config/omarchy/shell.json" "$TMPDIR/good.json" && echo '{' >"$home/.config/omarchy/shell.json"
omarchy_dock sync-glass 2>/dev/null && fail "syncing an unreadable shell.json reports the failure"
[[ -f $home/state/omarchy/toggles/hypr/dock-glassy.lua ]] || fail "syncing an unreadable shell.json leaves the blur as it was"
mv "$TMPDIR/good.json" "$home/.config/omarchy/shell.json"
omarchy_dock background none >/dev/null
pass "dock visibility is set and read through omarchy-dock"

default_pins=$(jq -r '.dock.pinned[]' "$ROOT/config/omarchy/shell.json" | paste -sd " ")
[[ -n $default_pins && $(omarchy_dock pinned | paste -sd " ") == "$default_pins" ]] || fail "dock pins start from the defaults"
omarchy_dock unpin spotify >/dev/null
omarchy_dock pin com.example.App.desktop >/dev/null
omarchy_dock pin com.example.App >/dev/null
jq -e '
  .dock.pinned[-1] == "com.example.App" and
  (.dock.pinned | index("spotify")) == null and
  (.dock.pinned | map(select(. == "com.example.App")) | length) == 1 and
  .dock.position == "left"
' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock pins and unpins apps once each" "$(cat "$home/.config/omarchy/shell.json")"
pass "dock pins and unpins apps through omarchy-dock"

omarchy_dock pinned signal chromium.desktop signal >/dev/null
[[ $(omarchy_dock pinned | paste -sd ' ') == "signal chromium" ]] ||
  fail "dock pin order is set in one go" "$(cat "$home/.config/omarchy/shell.json")"
pass "dock pin order is set through omarchy-dock pinned"

(
  home="$TMPDIR/sparse-home"
  mkdir -p "$home/.config/omarchy"
  config="$home/.config/omarchy/shell.json"
  printf '%s\n' '{"version":1,"dock":{"pinned":["foot"]}}' >"$config"

  omarchy_dock pin signal >/dev/null
  jq -e '.dock.pinned == ["foot", "signal"] and (has("bar") | not)' "$config" >/dev/null ||
    fail "pinning keeps the shell's fallback bar" "$(cat "$config")"
  omarchy_dock position left >/dev/null
  jq -e '.dock.position == "left" and (has("bar") | not)' "$config" >/dev/null ||
    fail "moving the dock keeps the shell's fallback bar" "$(cat "$config")"
)
pass "dock edits keep the shell's fallback bar"

dotfiles="$TMPDIR/dotfiles"
mkdir -p "$dotfiles"
mv "$home/.config/omarchy/shell.json" "$dotfiles/shell.json"
ln -s "$dotfiles/shell.json" "$home/.config/omarchy/shell.json"
omarchy_dock position right >/dev/null
[[ -L $home/.config/omarchy/shell.json ]] || fail "a linked shell.json stays a link"
jq -e '.dock.position == "right"' "$dotfiles/shell.json" >/dev/null ||
  fail "a linked shell.json is written where it points" "$(cat "$dotfiles/shell.json")"
rm "$home/.config/omarchy/shell.json"
mv "$dotfiles/shell.json" "$home/.config/omarchy/shell.json"
pass "dock settings write through a linked shell.json"

omarchy_dock visibility always >/dev/null
HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" omarchy-refresh-dock >/dev/null
jq -e --slurpfile defaults "$ROOT/config/omarchy/shell.json" '.dock == $defaults[0].dock' "$home/.config/omarchy/shell.json" >/dev/null ||
  fail "dock refresh restores the default dock" "$(cat "$home/.config/omarchy/shell.json")"
[[ $(omarchy_dock position) == "bottom" && $(omarchy_dock visibility) == "first-app" && $(omarchy_dock pinned | paste -sd " ") == "$default_pins" ]] ||
  fail "dock refresh restores position, visibility, and pins"
compgen -G "$home/.config/omarchy/shell.json.bak.*" >/dev/null || fail "dock refresh backs up the previous shell.json"
pass "dock settings and pins are restored through omarchy-refresh-dock"

# Minimizing moves a window to the dock's hidden workspace without following
# it, then focuses the workspace it left, so the next window opens there and
# not beside the minimized one.
cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xabc","workspace":{"id":3}}]\n' ;;
  activewindow) printf '{"address":"0xdef","workspace":{"id":5}}\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
chmod +x "$mock_bin/hyprctl"
minimize() { HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH" omarchy-hyprland-window-minimize "$@"; }

minimize 0xabc
grep -qxF 'hl.dsp.window.tag({ tag = "+omarchy-minimized-from-3", window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize remembers the workspace the window left" "$(cat "$TMPDIR/hyprctl.log")"
grep -qxF 'hl.dsp.window.move({ workspace = "special:minimized", follow = false, window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize moves the window to the dock's hidden workspace" "$(cat "$TMPDIR/hyprctl.log")"
[[ $(tail -1 "$TMPDIR/hyprctl.log") == 'hl.dsp.focus({ workspace = "3" })' ]] ||
  fail "minimize focuses the workspace the window left" "$(cat "$TMPDIR/hyprctl.log")"
: >"$TMPDIR/hyprctl.log"
minimize
grep -qF 'hl.dsp.window.tag({ tag = "+omarchy-minimized-from-5", window = "address:0xdef" })' "$TMPDIR/hyprctl.log" &&
  grep -qF 'address:0xdef' "$TMPDIR/hyprctl.log" && [[ $(tail -1 "$TMPDIR/hyprctl.log") == 'hl.dsp.focus({ workspace = "5" })' ]] ||
  fail "minimize takes the active window when given none" "$(cat "$TMPDIR/hyprctl.log")"
pass "minimize sends a window to the dock and keeps focus on its workspace"

cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xabc","workspace":{"id":7},"tags":["omarchy-minimized-from-3"]}]\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
minimize 0xabc
grep -qxF 'hl.dsp.window.tag({ tag = "-omarchy-minimized-from-3", window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize forgets the previous workspace" "$(cat "$TMPDIR/hyprctl.log")"
grep -qxF 'hl.dsp.window.tag({ tag = "+omarchy-minimized-from-7", window = "address:0xabc" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize remembers the workspace it leaves this time" "$(cat "$TMPDIR/hyprctl.log")"
pass "minimize remembers only the workspace the window is leaving"

# With the dock off there is nowhere to bring a window back from, so nothing is
# minimized.
cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  activewindow) printf '{"address":"0x999","workspace":{"id":9}}\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
minimize
grep -qxF 'hl.dsp.window.move({ workspace = "special:minimized", follow = false, window = "address:0x999" })' "$TMPDIR/hyprctl.log" ||
  fail "minimize sends a window to the dock while it is on" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility off >/dev/null
: >"$TMPDIR/hyprctl.log"
minimize
[[ ! -s $TMPDIR/hyprctl.log ]] || fail "minimize leaves windows alone while the dock is off" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility first-app >/dev/null
pass "minimize works only while the dock is on"

cat >"$mock_bin/hyprctl" <<STUB
#!/bin/bash
case "\$1" in
  clients) printf '[{"address":"0xabc","workspace":{"name":"special:minimized"},"tags":["omarchy-minimized-from-3"]},{"address":"0xdef","workspace":{"name":"2"},"tags":[]}]\n' ;;
  dispatch) printf '%s\n' "\$2" >>"$TMPDIR/hyprctl.log" ;;
esac
STUB
: >"$TMPDIR/hyprctl.log"
omarchy_dock visibility off >/dev/null
[[ $(cat "$TMPDIR/hyprctl.log") == 'hl.dsp.window.move({ workspace = "3", follow = false, window = "address:0xabc" })' ]] ||
  fail "turning the dock off returns minimized windows to their workspaces" "$(cat "$TMPDIR/hyprctl.log")"
omarchy_dock visibility first-app >/dev/null
pass "turning the dock off brings minimized windows back"

require_quickshell "app grid context menu test"
qml_fixture_scratch
trap 'qml_fixture_cleanup; rm -rf "$TMPDIR"' EXIT
run_qml_fixture dock-menu "clicking another app dismisses the open context menu without launching" Ui Commons
run_qml_fixture launch-panel "a bar panel opening ends the launch OSD and the dock pulse" Ui Commons
