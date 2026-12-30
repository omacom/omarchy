#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# 1. Verify shell/services/scan-plugins first-party discovery widens to depth 4
#    and skips shared `common/` directories by running the real scanner against
#    a synthetic plugin tree.
plugin_tree="$TMPDIR/plugins"
mkdir -p \
  "$plugin_tree/bar" \
  "$plugin_tree/panels/network" \
  "$plugin_tree/compact/panels/demo" \
  "$plugin_tree/compact/common/helpers" \
  "$plugin_tree/too/deep/nested/plugin"
printf '{"id":"omarchy.bar"}\n' >"$plugin_tree/bar/manifest.json"
printf '{"id":"omarchy.network"}\n' >"$plugin_tree/panels/network/manifest.json"
printf '{"id":"omarchy.compact.demo"}\n' >"$plugin_tree/compact/panels/demo/manifest.json"
printf '{"id":"omarchy.compact.common"}\n' >"$plugin_tree/compact/common/helpers/manifest.json"
printf '{"id":"omarchy.too.deep"}\n' >"$plugin_tree/too/deep/nested/plugin/manifest.json"

scan_output=$("$ROOT/shell/services/scan-plugins" "$plugin_tree" "$TMPDIR/no-third-party")
grep -qF "===firstparty::1::$plugin_tree/bar===" <<<"$scan_output" ||
  fail "depth-2 first-party manifest discovered" "$scan_output"
grep -qF "===firstparty::1::$plugin_tree/panels/network===" <<<"$scan_output" ||
  fail "depth-3 first-party manifest discovered" "$scan_output"
grep -qF "===firstparty::1::$plugin_tree/compact/panels/demo===" <<<"$scan_output" ||
  fail "depth-4 first-party manifest discovered" "$scan_output"
if grep -qF "common" <<<"$scan_output"; then
  fail "manifests under common/ must be excluded" "$scan_output"
fi
if grep -qF "too/deep" <<<"$scan_output"; then
  fail "depth-5 manifests must not be scanned" "$scan_output"
fi
pass "scan-plugins depth-4 discovery includes grouped plugins and excludes common/"

# 3. Exercise shell.qml hybrid bar-widget + panel fallback routing, persisted
#    entrySettingsFor/updateEntryInline settings preservation, restored bar-icon
#    hide cleanup, overlay order tracking, and keyboard coordination.
run_node_test <<'JS'
const fs = require('fs')

const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const adaptedPanels = ['network', 'audio', 'bluetooth', 'power', 'monitor', 'weather', 'clock', 'tailscale', 'dropbox']
const panelManifests = {}
for (const name of adaptedPanels) {
  const m = JSON.parse(fs.readFileSync(path.join(root, `shell/plugins/panels/${name}/manifest.json`), 'utf8'))
  panelManifests[name] = m
  assert(
    m.kinds.includes('bar-widget') && m.kinds.includes('panel') && m.entryPoints.panel === 'Panel.qml',
    `omarchy.${name} manifest declares dual bar-widget + panel entry points`
  )
}
const networkManifest = panelManifests.network
const audioManifest = panelManifests.audio
const powerManifest = panelManifests.power
const weatherManifest = panelManifests.weather
const clockManifest = panelManifests.clock

// Extract and execute real expressions from KeyboardPanel.qml, clock/Panel.qml,
// and weather/Panel.qml so tests prove real adaptive sizing & RTL behavior.
const kbPanelQml = fs.readFileSync(path.join(root, 'shell/Ui/KeyboardPanel.qml'), 'utf8')
const clockQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/clock/Panel.qml'), 'utf8')
const weatherQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/weather/Panel.qml'), 'utf8')

function extractExpr(source, pattern, label) {
  const m = source.match(pattern)
  assert(!!m, `extracted expression for ${label}`)
  return m[1].trim()
}

const styleQml = fs.readFileSync(path.join(root, 'shell/Commons/Style.qml'), 'utf8')
const kbScreenCompactExpr = extractExpr(kbPanelQml, /readonly property bool _screenIsCompact:\s*([^\n]+)/, 'KeyboardPanel._screenIsCompact')
const kbPresentationExpr = extractExpr(kbPanelQml, /property string presentation:\s*([^\n]+)/, 'KeyboardPanel.presentation')
const kbParkExpr = extractExpr(kbPanelQml, /property bool parkWhenClosed:\s*([^\n]+)/, 'KeyboardPanel.parkWhenClosed')
const kbScreenExpr = extractExpr(kbPanelQml, /\n  screen:\s*([\s\S]*?)\n  visible:/, 'KeyboardPanel.screen')
const kbAvailWExpr = extractExpr(kbPanelQml, /readonly property real availableCardWidth:\s*([\s\S]*?)\n  readonly property real availableCardHeight:/, 'KeyboardPanel.availableCardWidth')
const kbAvailHExpr = extractExpr(kbPanelQml, /readonly property real availableCardHeight:\s*([\s\S]*?)\n  readonly property real sheetHandleInset:/, 'KeyboardPanel.availableCardHeight')
const kbEffWExpr = extractExpr(kbPanelQml, /readonly property real effectiveCardWidth:\s*([^\n]+)/, 'KeyboardPanel.effectiveCardWidth')
const kbMaskBlock = extractExpr(kbPanelQml, /mask:\s*Region\s*\{([\s\S]*?)\n  \}/, 'KeyboardPanel.mask')
const kbMaskItemExpr = extractExpr(kbMaskBlock, /item:\s*([^\n]+)/, 'KeyboardPanel.mask.item')
const kbMaskWidthExpr = extractExpr(kbMaskBlock, /width:\s*([^\n]+)/, 'KeyboardPanel.mask.width')
const kbMaskHeightExpr = extractExpr(kbMaskBlock, /height:\s*([^\n]+)/, 'KeyboardPanel.mask.height')

const styleHelperFns = [
  'focusedScreen',
  'screenMinDimensionFor',
  'screenMinDimension',
  'resolveFormFactor',
  'formFactorForScreen',
  'isCompactScreen'
].map(name => {
  const m = styleQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))
  assert(!!m, `Style.qml defines ${name}()`)
  return m[0]
}).join('\n')

function buildStyleModel(screens, focusedMonitor, overrideValue = '') {
  const vm = require('vm')
  const ctx = { formFactorOverride: overrideValue }
  vm.runInNewContext(styleHelperFns, ctx)
  return {
    focusedScreen: ctx.focusedScreen,
    screenMinDimensionFor: ctx.screenMinDimensionFor,
    screenMinDimension: ctx.screenMinDimension,
    resolveFormFactor: ctx.resolveFormFactor,
    formFactorForScreen: ctx.formFactorForScreen,
    isCompactScreen: ctx.isCompactScreen,
    space: n => n,
    get formFactor() { return ctx.resolveFormFactor(ctx.formFactorOverride, ctx.screenMinDimension(screens, focusedMonitor)) },
    get isCompact() { return this.formFactor === 'compact' }
  }
}

function evalKb(opts) {
  const vm = require('vm')
  const screen = opts.screen !== undefined ? opts.screen
    : (opts.screenW && opts.screenH ? { name: 'TEST-1', width: opts.screenW, height: opts.screenH } : null)
  const screens = opts.screens || (screen ? [screen] : [])
  const focusedMonitor = opts.focusedMonitor || (screen ? { name: screen.name } : null)
  const style = buildStyleModel(screens, focusedMonitor, opts.formFactorOverride || '')
  const ctx = Object.assign({
    Style: style,
    Quickshell: { screens },
    Hyprland: { focusedMonitor },
    anchorWindow: opts.anchorWindow || (opts.anchorItem && screen ? { screen } : null),
    _pinnedStandaloneScreen: opts._pinnedStandaloneScreen || null,
    _isLiveScreen: candidate => !!candidate && screens.indexOf(candidate) >= 0,
    anchorItem: opts.anchorItem || null,
    bar: opts.bar || null,
    barPos: 'top',
    barThickness: 32,
    gap: 5,
    margin: 5,
    sheetMaxHeightRatio: 0.85,
    contentWidth: opts.contentWidth || 380
  }, opts)
  ctx.screen = vm.runInNewContext(`(${kbScreenExpr})`, ctx)
  ctx.screenW = ctx.screen ? ctx.screen.width : (opts.screenW || 0)
  ctx.screenH = ctx.screen ? ctx.screen.height : (opts.screenH || 0)
  ctx._screenIsCompact = vm.runInNewContext(`(${kbScreenCompactExpr})`, ctx)
  ctx.presentation = vm.runInNewContext(`(${kbPresentationExpr})`, ctx)
  ctx.isSheet = ctx.presentation === 'sheet'
  ctx.parkWhenClosed = vm.runInNewContext(`(${kbParkExpr})`, ctx)
  ctx.availableCardWidth = vm.runInNewContext(`(${kbAvailWExpr})`, ctx)
  ctx.availableCardHeight = vm.runInNewContext(`(${kbAvailHExpr})`, ctx)
  ctx.effectiveCardWidth = vm.runInNewContext(`(${kbEffWExpr})`, ctx)
  return ctx
}

const monDesktop = { name: 'DP-1', width: 1920, height: 1080 }
const monCompact = { name: 'DSI-1', width: 360, height: 780 }

const kbDesktop = evalKb({ screens: [monDesktop], screen: monDesktop, anchorItem: {}, bar: {}, contentWidth: 380 })
assertEqual(kbDesktop.presentation, 'popover', 'desktop anchored KeyboardPanel stays in popover mode')
assertEqual(kbDesktop.parkWhenClosed, false, 'desktop KeyboardPanel does not park when closed')
assertEqual(kbDesktop.effectiveCardWidth, 380, 'desktop KeyboardPanel keeps popover contentWidth')

const kbCompact = evalKb({ screens: [monCompact], screen: monCompact, anchorItem: {}, bar: {}, contentWidth: 380 })
assertEqual(kbCompact.presentation, 'sheet', 'compact viewport switches KeyboardPanel to sheet mode')
assertEqual(kbCompact.parkWhenClosed, true, 'compact KeyboardPanel parks when closed')
assertEqual(kbCompact.effectiveCardWidth, 360, 'compact sheet spans full 360px screen width')
assertEqual(kbCompact.availableCardHeight, Math.round(780 * 0.85), 'compact sheet caps height at sheetMaxHeightRatio')

const kbStandalone = evalKb({ screens: [monDesktop], anchorItem: null, bar: null, contentWidth: 380 })
assertEqual(kbStandalone.presentation, 'sheet', 'unanchored standalone KeyboardPanel uses sheet mode')

// Multi-monitor: focusing a compact display must NOT turn an anchored desktop
// popover on DP-1 into a bottom sheet or park closed desktop popovers.
const kbDesktopWhileCompactFocused = evalKb({
  screens: [monDesktop, monCompact],
  focusedMonitor: { name: 'DSI-1' },
  anchorWindow: { screen: monDesktop },
  anchorItem: {},
  bar: {},
  contentWidth: 380
})
assertEqual(kbDesktopWhileCompactFocused.screen, monDesktop, 'anchored desktop panel stays on DP-1 when DSI-1 is focused')
assertEqual(kbDesktopWhileCompactFocused.presentation, 'popover', 'anchored DP-1 panel stays popover even when compact DSI-1 is focused')
assertEqual(kbDesktopWhileCompactFocused.parkWhenClosed, false, 'anchored DP-1 panel does not park when compact DSI-1 is focused')

const kbCompactWhileDesktopFocused = evalKb({
  screens: [monDesktop, monCompact],
  focusedMonitor: { name: 'DP-1' },
  anchorWindow: { screen: monCompact },
  anchorItem: {},
  bar: {},
  contentWidth: 380
})
assertEqual(kbCompactWhileDesktopFocused.screen, monCompact, 'anchored compact panel stays on DSI-1 when DP-1 is focused')
assertEqual(kbCompactWhileDesktopFocused.presentation, 'sheet', 'anchored DSI-1 panel stays sheet even when desktop DP-1 is focused')
assertEqual(kbCompactWhileDesktopFocused.parkWhenClosed, true, 'anchored DSI-1 panel stays parked when desktop DP-1 is focused')

// Clock panel: real cellWidth expression fits 7-day grid inside 360px sheet and keeps 52px on desktop.
const clockInnerExpr = extractExpr(clockQml, /readonly property real _sheetInnerWidth:\s*([\s\S]*?)\n  readonly property int weekColumnWidth:/, 'clock._sheetInnerWidth')
const clockWeekExpr = extractExpr(clockQml, /readonly property int weekColumnWidth:\s*([^\n]+)/, 'clock.weekColumnWidth')
const clockGutterExpr = extractExpr(clockQml, /readonly property int gutterWidth:\s*([^\n]+)/, 'clock.gutterWidth')
const clockCellExpr = extractExpr(clockQml, /readonly property int cellWidth:\s*([\s\S]*?)\n  readonly property int cellHeight:/, 'clock.cellWidth')
function evalClockGrid(isSheet, availW) {
  const vm = require('vm')
  const ctx = { Style: { space: n => n }, panel: { isSheet, availableCardWidth: availW, padding: 14 }, cellSpacing: 2 }
  ctx._sheetInnerWidth = vm.runInNewContext(`(${clockInnerExpr})`, ctx)
  ctx.weekColumnWidth = vm.runInNewContext(`(${clockWeekExpr})`, ctx)
  ctx.gutterWidth = vm.runInNewContext(`(${clockGutterExpr})`, ctx)
  ctx.cellWidth = vm.runInNewContext(`(${clockCellExpr})`, ctx)
  ctx.totalGridWidth = ctx.weekColumnWidth + ctx.gutterWidth + ctx.cellWidth * 7 + ctx.cellSpacing * 8
  return ctx
}
const clockDesktop = evalClockGrid(false, 1910)
assertEqual(clockDesktop.cellWidth, 52, 'desktop clock keeps fixed 52px cells')
const clockPhone = evalClockGrid(true, 360)
assert(clockPhone.totalGridWidth <= 360 - 28, `compact 360px clock grid fits without horizontal panning (got ${clockPhone.totalGridWidth})`)

// Weather panel: real heroLeft.x and heroRight.x expressions stack in compact sheets and mirror in RTL desktop.
const weatherCompactExpr = extractExpr(weatherQml, /readonly property bool compactLayout:\s*([^\n]+)/, 'weather.compactLayout')
const heroLeftXExpr = extractExpr(weatherQml, /id: heroLeft\n\s*x:\s*([\s\S]*?)\n\s*y:/, 'weather.heroLeft.x')
const heroRightXExpr = extractExpr(weatherQml, /id: heroRight[\s\S]*?\n\s*x:\s*([\s\S]*?)\n\s*y:/, 'weather.heroRight.x')
function evalWeatherHero(isSheet, width, rtl) {
  const vm = require('vm')
  const base = { Style: { space: n => n }, panel: { isSheet }, width }
  const compactLayout = vm.runInNewContext(`(${weatherCompactExpr})`, base)
  const leftX = vm.runInNewContext(`(${heroLeftXExpr})`, {
    Style: { space: n => n }, weatherColumn: { compactLayout }, LayoutMirroring: { enabled: rtl },
    parent: { width }, width: 160
  })
  const rightX = vm.runInNewContext(`(${heroRightXExpr})`, {
    Style: { space: n => n }, weatherColumn: { compactLayout }, LayoutMirroring: { enabled: rtl },
    parent: { width }, width: 200
  })
  return { compactLayout, leftX, rightX }
}
const weatherLtr = evalWeatherHero(false, 480, false)
assertEqual(weatherLtr.compactLayout, false, 'wide desktop weather stays horizontal')
assert(weatherLtr.leftX < weatherLtr.rightX, 'LTR desktop weather places heroLeft left of heroRight')
const weatherRtl = evalWeatherHero(false, 480, true)
assert(weatherRtl.leftX > weatherRtl.rightX, 'RTL desktop weather mirrors heroLeft and heroRight')
const weatherCompact = evalWeatherHero(true, 332, false)
assertEqual(weatherCompact.compactLayout, true, 'narrow compact weather sheet switches to stacked hero layout')

// Extract and execute shell.qml's hybrid routing and settings helpers against
// simulated desktop (bar widget mounted) and compact (no bar widget mounted) states.
function extractFn(source, name, label) {
  const re = new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`)
  const match = source.match(re)
  assert(!!match, `${label || 'shell.qml'} defines ${name}()`)
  return match[0]
}

const helpersCode = [
  extractFn(shellQml, 'entrySettingsFor'),
  extractFn(shellQml, 'updateEntryInline'),
  extractFn(shellQml, 'syncPanelSettings'),
  extractFn(shellQml, 'hasPanelLoaderKind'),
  extractFn(shellQml, 'isBarWidgetPanelPlugin'),
  extractFn(shellQml, '_pushOpenPanelOrder'),
  extractFn(shellQml, '_removeOpenPanelOrder'),
  extractFn(shellQml, 'topOverlayId'),
  extractFn(shellQml, 'summon'),
  extractFn(shellQml, 'hide'),
  extractFn(shellQml, 'isPluginOpen'),
  extractFn(shellQml, 'isStandalonePanelAvailable'),
  extractFn(shellQml, 'openablePanels'),
  extractFn(shellQml, 'registerKeyboardHandler'),
  extractFn(shellQml, 'requestKeyboard'),
  extractFn(shellQml, 'dismissKeyboard')
].join('\n')

function buildShellHarness(barHasWidgets) {
  const installedPlugins = {
    'omarchy.network': networkManifest,
    'omarchy.audio': audioManifest,
    'omarchy.power': powerManifest,
    'omarchy.weather': weatherManifest,
    'omarchy.clock': clockManifest,
    'omarchy.mock-widget': { id: 'omarchy.mock-widget', kinds: ['bar-widget'], entryPoints: { barWidget: 'Widget.qml' } },
    'omarchy.menu': { id: 'omarchy.menu', kinds: ['menu', 'bar-widget'], entryPoints: { menu: 'Menu.qml', barWidget: 'BarWidget.qml' } }
  }
  const barOpened = {}
  const state = {
    barHasWidgets,
    shellConfig: {
      version: 1,
      bar: {
        layout: {
          center: [{ id: 'omarchy.clock', format: 'dddd HH:mm', weekStartDay: 1, birthYear: 1990, options: { enabled: false }, tags: ['a'] }],
          right: [{ id: 'omarchy.network' }]
        }
      },
      plugins: [{ id: 'omarchy.weather', location: 'London', options: { units: 'metric' }, pins: ['home'] }]
    },
    openPanelIds: {},
    openPanelOrder: [],
    pendingPayloads: {},
    panelLoaders: {},
    _keyboardHandler: null,
    keyboardVisible: false,
    events: []
  }

  const fn = new Function('state', 'installedPlugins', 'barOpened', `
    let shellConfig = state.shellConfig
    const builtinShellConfig = { version: 1, bar: { layout: {} }, plugins: [] }
    let openPanelIds = state.openPanelIds
    let openPanelOrder = state.openPanelOrder
    let pendingPayloads = state.pendingPayloads
    let panelLoaders = state.panelLoaders
    let _keyboardHandler = state._keyboardHandler
    let keyboardVisible = state.keyboardVisible
    const deferredStartupTimer = { running: false, stop() {} }
    const Util = {
      barSections: ['left', 'centerBegin', 'center', 'centerEnd', 'tray', 'right'],
      canonicalWidgetId: id => String(id || ''),
      isPlainObject: v => !!v && typeof v === 'object' && !Array.isArray(v)
    }
    function persistShellConfig(copy) { shellConfig = copy; state.shellConfig = copy }
    function keyboardRequested(p) { state.events.push('kb:req:' + p) }
    function keyboardDismissed() { state.events.push('kb:dismiss') }
    function deliverIfLoaded(id) { state.events.push('deliver:' + id) }
    function invokeIfLoaded(id, method) { state.events.push('invoke:' + id + ':' + method) }
    function serviceFor() { return null }
    function surfaceItem(id) { return panelLoaders[id] ? panelLoaders[id].item : null }
    const shell = {
      startupDeferring: false,
      pluginReloading: false,
      get isCompact() { return !!state.isCompact },
      syncPanelEntries() {},
      firstPartyServiceFor(id) {
        if (id === 'omarchy.battery' && state.batteryPresent !== undefined) {
          return { batteryPresent: state.batteryPresent }
        }
        return null
      },
      pluginRegistry: {
        installedPlugins,
        resolveEnabledId: id => String(id || ''),
        isEnabled: id => !!installedPlugins[id],
        inBar: id => !!state.barHasWidgets && !!installedPlugins[id]
      },
      bar: {
        findPanelWidget(id) {
          if (!state.barHasWidgets) return null
          return { open() { barOpened[id] = true }, panelAvailable: state.unavailable && state.unavailable[id] ? false : true }
        },
        canSummonBarWidget(id) {
          var item = this.findPanelWidget(id)
          return !!item && item.panelAvailable !== false
        },
        summonBarWidget(id) {
          if (!state.barHasWidgets) return false
          state.events.push('bar:summon:' + id)
          barOpened[id] = true
          return true
        },
        hideBarWidget(id) {
          if (!state.barHasWidgets) return false
          barOpened[id] = false
          return true
        },
        isBarWidgetOpen(id) {
          return !!state.barHasWidgets && barOpened[id] === true
        }
      }
    }
    ${helpersCode}
    shell.entrySettingsFor = entrySettingsFor
    shell.updateEntryInline = updateEntryInline
    shell.syncPanelSettings = syncPanelSettings
    shell.hasPanelLoaderKind = hasPanelLoaderKind
    shell.isBarWidgetPanelPlugin = isBarWidgetPanelPlugin
    shell.summon = summon
    shell.hide = hide
    shell.isPluginOpen = isPluginOpen
    shell.isStandalonePanelAvailable = isStandalonePanelAvailable
    shell.openablePanels = openablePanels
    shell.topOverlayId = topOverlayId
    shell.registerKeyboardHandler = registerKeyboardHandler
    shell.requestKeyboard = requestKeyboard
    shell.dismissKeyboard = dismissKeyboard
    shell.getState = () => ({ openPanelIds, openPanelOrder, keyboardVisible, shellConfig })
    return shell
  `)
  return { shell: fn(state, installedPlugins, barOpened), state, barOpened }
}

// Desktop: bar widget mounted -> network routes to bar, panel loader stays idle.
const desktop = buildShellHarness(true)
assertEqual(desktop.shell.isBarWidgetPanelPlugin('omarchy.network'), true, 'hybrid network panel prefers bar widget when mounted')
assertEqual(desktop.shell.isBarWidgetPanelPlugin('omarchy.menu'), false, 'omarchy.menu with distinct entry points stays on panel loader')
assertEqual(desktop.shell.summon('omarchy.network', ''), true, 'desktop summon routes omarchy.network to bar widget')
assertEqual(desktop.barOpened['omarchy.network'], true, 'desktop bar widget opened for omarchy.network')
assertEqual(desktop.shell.getState().openPanelIds['omarchy.network'], undefined, 'desktop summon does not activate duplicate standalone loader')
assertEqual(desktop.shell.isPluginOpen('omarchy.network'), true, 'desktop reports bar-mounted network open')
assertEqual(desktop.shell.hide('omarchy.network'), true, 'desktop hide closes bar-mounted network')
assertEqual(desktop.barOpened['omarchy.network'], false, 'desktop bar widget closed for omarchy.network')

// Compact / mobile: no bar widget mounted -> network & audio fall back to standalone panel loader.
const compact = buildShellHarness(false)
assertEqual(compact.shell.summon('omarchy.network', ''), true, 'compact summon falls back to standalone panel loader for omarchy.network')
assertEqual(compact.shell.getState().openPanelIds['omarchy.network'], true, 'compact summon activates standalone loader for omarchy.network')
assertEqual(compact.shell.topOverlayId(), 'omarchy.network', 'topOverlayId tracks summoned standalone panel')
assertEqual(compact.shell.summon('omarchy.audio', ''), true, 'compact summon activates standalone loader for omarchy.audio')
assertEqual(compact.shell.topOverlayId(), 'omarchy.audio', 'topOverlayId returns most recently summoned panel')
assertEqual(compact.shell.hide('omarchy.audio'), true, 'compact hide closes standalone audio panel')
assertEqual(compact.shell.topOverlayId(), 'omarchy.network', 'topOverlayId falls back to remaining open panel')
assertEqual(compact.shell.summon('omarchy.weather', ''), true, 'compact summon falls back to standalone panel loader for omarchy.weather (separate BarWidget/Panel)')
assertEqual(compact.shell.summon('omarchy.mock-widget', ''), false, 'non-hybrid bar-widget without panel entry point still fails cleanly when unmounted')

// openablePanels() keeps hybrid panels (Wi-Fi, Audio, etc.) visible in Setup
// on compact devices or bar-less shells even when removed from the bar, while
// preserving desktop bar-removal behavior and mounted panelAvailable=false checks.
compact.state.isCompact = true
compact.state.batteryPresent = false
const compactNoBatOpenable = compact.shell.openablePanels()
assert(compactNoBatOpenable.includes('omarchy.network') && compactNoBatOpenable.includes('omarchy.audio'),
  `compact openablePanels includes unmounted hybrid panels (got ${compactNoBatOpenable.join(',')})`)
assert(!compactNoBatOpenable.includes('omarchy.power'),
  'compact openablePanels excludes omarchy.power when no battery is present')
assertEqual(compact.shell.summon('omarchy.power', ''), false,
  'standalone summon refuses omarchy.power when no battery is present')
assertEqual(compact.shell.isPluginOpen('omarchy.power'), false,
  'refused standalone omarchy.power does not report open')
compact.state.batteryPresent = true
assert(compact.shell.openablePanels().includes('omarchy.power'),
  'compact openablePanels includes omarchy.power when a battery is present')
assertEqual(compact.shell.summon('omarchy.power', ''), true,
  'standalone summon opens omarchy.power when a battery is present')
assertEqual(compact.shell.hide('omarchy.power'), true,
  'standalone hide closes omarchy.power cleanly')
assert(!compactNoBatOpenable.includes('omarchy.mock-widget'),
  'compact openablePanels excludes non-hybrid bar-widget without panel entry point')
compact.state.isCompact = false
assertDeepEqual(compact.shell.openablePanels(), [],
  'desktop openablePanels omits unmounted bar widgets when bar is present')
compact.state.isCompact = true
compact.state.barHasWidgets = true
compact.state.unavailable = { 'omarchy.audio': true }
assert(!compact.shell.openablePanels().includes('omarchy.audio'),
  'compact openablePanels still respects panelAvailable=false on mounted widgets')
compact.state.unavailable = null
compact.state.barHasWidgets = false

// Restoring a bar icon while a standalone sheet is open must tear down the
// standalone sheet BEFORE opening the bar widget so shared scanners (Wi-Fi /
// BlueZ) are not disabled by standalone destruction after the bar adopts them.
compact.state.events.length = 0
compact.state.barHasWidgets = true
assertEqual(compact.shell.summon('omarchy.network', ''), true, 'summon hands off to restored bar widget when standalone network sheet is open')
assertEqual(compact.shell.getState().openPanelIds['omarchy.network'], undefined, 'handoff clears standalone openPanelIds')
assertEqual(compact.barOpened['omarchy.network'], true, 'handoff opens restored bar widget')
const closeIdx = compact.state.events.indexOf('invoke:omarchy.network:close')
const summonIdx = compact.state.events.indexOf('bar:summon:omarchy.network')
assert(closeIdx >= 0 && summonIdx > closeIdx, `standalone close must run before bar summon (events=${compact.state.events.join(',')})`)
assertEqual(compact.shell.hide('omarchy.network'), true, 'hide closes restored bar widget cleanly')

// Restoring a bar icon while a standalone sheet is open must still let hide()
// close the standalone sheet and clear openPanelIds/openPanelOrder.
compact.state.barHasWidgets = false
assertEqual(compact.shell.summon('omarchy.network', ''), true, 're-open standalone network sheet for hide check')
compact.state.events.length = 0
compact.state.barHasWidgets = true
assertEqual(compact.shell.hide('omarchy.network'), true, 'hide succeeds after bar icon is restored while standalone network sheet is open')
assertEqual(compact.shell.getState().openPanelIds['omarchy.network'], undefined, 'hide clears standalone openPanelIds even when bar icon returned')
assert(compact.state.events.includes('invoke:omarchy.network:close'), 'hide closes the standalone network instance when bar icon returned')
assertEqual(compact.shell.isPluginOpen('omarchy.network'), false, 'network reports closed after standalone sheet is hidden')

// Real network/Panel.qml otherPanelOpen() and bluetooth/Panel.qml openSibling()
// must detect open bar widgets even from a bar-less standalone sheet.
const networkQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/network/Panel.qml'), 'utf8')
const bluetoothQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/bluetooth/Panel.qml'), 'utf8')
const netOtherOpenFn = extractFn(networkQml, 'otherPanelOpen', 'network/Panel.qml')
const btOpenSiblingFn = extractFn(bluetoothQml, 'openSibling', 'bluetooth/Panel.qml')
const vmMod = require('vm')
const openBarPeer = { opened: true }
const standaloneRoot = { opened: false }
const netPeerCtx = {
  bar: null,
  moduleName: 'omarchy.network',
  root: standaloneRoot,
  effectiveShell: {
    bar: { moduleWidgets: id => (id === 'omarchy.network' ? [openBarPeer] : []) },
    surfaceItem: () => standaloneRoot
  }
}
vmMod.runInNewContext(`${netOtherOpenFn}; this.res = otherPanelOpen()`, netPeerCtx)
assertEqual(netPeerCtx.res, true, 'standalone network otherPanelOpen() detects open restored bar widget via effectiveShell.bar')
const btPeerCtx = {
  bar: null,
  moduleName: 'omarchy.bluetooth',
  root: standaloneRoot,
  effectiveShell: {
    bar: { moduleWidgets: id => (id === 'omarchy.bluetooth' ? [openBarPeer] : []) },
    surfaceItem: () => standaloneRoot
  }
}
vmMod.runInNewContext(`${btOpenSiblingFn}; this.res = openSibling()`, btPeerCtx)
assertEqual(btPeerCtx.res, openBarPeer, 'standalone bluetooth openSibling() detects open restored bar widget via effectiveShell.bar')

// Standalone panels receive detached deep-copied inline settings from bar.layout
// or plugins[] so mutating nested objects/arrays never mutates shellConfig in place
// and updateEntryInline() always detects the diff and writes shell.json.
const clockSettings = compact.shell.entrySettingsFor('omarchy.clock')
assertDeepEqual(clockSettings, { format: 'dddd HH:mm', weekStartDay: 1, birthYear: 1990, options: { enabled: false }, tags: ['a'] }, 'entrySettingsFor loads bar.layout settings for standalone clock panel')
clockSettings.options.enabled = true
clockSettings.tags.push('b')
assertEqual(compact.shell.getState().shellConfig.bar.layout.center[0].options.enabled, false, 'mutating nested bar.layout settings object leaves shellConfig untouched')
assertDeepEqual(compact.shell.getState().shellConfig.bar.layout.center[0].tags, ['a'], 'mutating nested bar.layout settings array leaves shellConfig untouched')
assertEqual(compact.shell.updateEntryInline('omarchy.clock', clockSettings), true, 'updateEntryInline detects nested bar.layout mutation and persists')
assertEqual(compact.shell.entrySettingsFor('omarchy.clock').options.enabled, true, 'persisted nested bar.layout option survives reload')

const weatherSettings = compact.shell.entrySettingsFor('omarchy.weather')
assertDeepEqual(weatherSettings, { location: 'London', options: { units: 'metric' }, pins: ['home'] }, 'entrySettingsFor loads plugins[] settings for standalone panel')
weatherSettings.options.units = 'imperial'
weatherSettings.pins.push('work')
assertEqual(compact.shell.getState().shellConfig.plugins[0].options.units, 'metric', 'mutating nested plugins[] settings object leaves shellConfig untouched')
assertDeepEqual(compact.shell.getState().shellConfig.plugins[0].pins, ['home'], 'mutating nested plugins[] settings array leaves shellConfig untouched')
assertEqual(compact.shell.updateEntryInline('omarchy.weather', weatherSettings), true, 'updateEntryInline detects nested plugins[] mutation and persists')
assertEqual(compact.shell.entrySettingsFor('omarchy.weather').options.units, 'imperial', 'persisted nested plugins[] option survives reload')

const updatedClock = Object.assign({}, compact.shell.entrySettingsFor('omarchy.clock'), { weekStartDay: 0 })
assertEqual(compact.shell.updateEntryInline('omarchy.clock', updatedClock), true, 'updateEntryInline persists updated standalone clock setting')
assertEqual(compact.shell.entrySettingsFor('omarchy.clock').weekStartDay, 0, 'updating weekStartDay persists')
assertEqual(compact.shell.entrySettingsFor('omarchy.clock').format, 'dddd HH:mm', 'updating weekStartDay preserves format')
assertEqual(compact.shell.entrySettingsFor('omarchy.clock').birthYear, 1990, 'updating weekStartDay preserves birthYear')
// Even after a standalone panel imperatively reassigns item.settings,
// syncPanelSettings() refreshes it after external shellConfig changes.
const mockStandaloneClock = { settings: { weekStartDay: 0 } }
compact.state.panelLoaders['omarchy.clock'] = { item: mockStandaloneClock }
compact.shell.syncPanelSettings('omarchy.clock')
assertDeepEqual(mockStandaloneClock.settings, { format: 'dddd HH:mm', weekStartDay: 0, birthYear: 1990, options: { enabled: true }, tags: ['a', 'b'] }, 'syncPanelSettings refreshes standalone panel settings after local reassignment')

// Standalone panel with neither a bar.layout nor a plugins[] entry persists
// edits by creating a plugins[] entry so reopening restores them.
const unconfiguredClock = buildShellHarness(false)
unconfiguredClock.state.shellConfig.bar.layout.center = []
assertDeepEqual(unconfiguredClock.shell.entrySettingsFor('omarchy.clock'), {}, 'unconfigured standalone clock starts with empty settings')
assertEqual(unconfiguredClock.shell.updateEntryInline('omarchy.clock', { id: 'omarchy.clock' }), false, 'empty settings update does not create a no-op plugins[] entry')
assertEqual(unconfiguredClock.shell.updateEntryInline('omarchy.clock', { weekStartDay: 'sunday', birthYear: 1991 }), true, 'updateEntryInline creates plugins[] entry for unconfigured standalone panel')
assertDeepEqual(unconfiguredClock.shell.entrySettingsFor('omarchy.clock'), { weekStartDay: 'sunday', birthYear: 1991 }, 'standalone calendar edits survive close and reopen without a bar entry')

// Stacked compact power profiles step vertically through every profile before
// stepping back up into charge-limit controls.
const powerModelMod = { exports: {} }
new Function('module', fs.readFileSync(path.join(root, 'shell/plugins/panels/power/Model.js'), 'utf8'))(powerModelMod)
const powerModel = powerModelMod.exports
let pState = { focusRow: 'limit', profileIndex: 0 }
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, 1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'topup', profileIndex: 0 }, 'stacked power: Down from limit enters topup')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, 1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'profile', profileIndex: 0 }, 'stacked power: Down from topup enters first profile')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, 1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'profile', profileIndex: 1 }, 'stacked power: Down advances to second profile')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, 1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'profile', profileIndex: 2 }, 'stacked power: Down advances to third profile')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, 1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'profile', profileIndex: 2 }, 'stacked power: Down clamps at last profile')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, -1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'profile', profileIndex: 1 }, 'stacked power: Up returns to second profile')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, -1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'profile', profileIndex: 0 }, 'stacked power: Up returns to first profile')
pState = powerModel.moveFocus(pState.focusRow, pState.profileIndex, 0, -1, true, true, 3, true)
assertDeepEqual(pState, { focusRow: 'topup', profileIndex: 0 }, 'stacked power: Up from first profile returns to topup')

// Notification deck availableCardWidth subtracts both left and right margins so
// a left-docked bar + top-left deck on a 360px screen never overflows right.
const notifServiceQml = fs.readFileSync(path.join(root, 'shell/plugins/notifications/Service.qml'), 'utf8')
const notifAvailExpr = extractExpr(notifServiceQml, /readonly property int availableCardWidth:\s*([^\n]+\n[^\n]+\n[^\n]+)/, 'notifications.availableCardWidth')
const leftBarWidth = vmMod.runInNewContext(`(${notifAvailExpr})`, {
  screen: { width: 360 },
  margins: { left: 45, right: 5 },
  Style: { space: n => n },
  service: { notificationWidth: 380 }
})
assertEqual(leftBarWidth, 310, 'notifications availableCardWidth subtracts both left and right margins (360 - 45 - 5 = 310)')

// Keyboard handler coordination.
const kbCalls = []
compact.shell.registerKeyboardHandler({
  show(purpose) { kbCalls.push('show:' + purpose) },
  hide() { kbCalls.push('hide') }
})
assertEqual(compact.shell.requestKeyboard('pin'), true, 'requestKeyboard dispatches to registered handler')
assertEqual(compact.shell.getState().keyboardVisible, true, 'requestKeyboard sets keyboardVisible')
assertEqual(compact.shell.dismissKeyboard(), true, 'dismissKeyboard dispatches to registered handler')
assertEqual(compact.shell.getState().keyboardVisible, false, 'dismissKeyboard clears keyboardVisible')
assertDeepEqual(kbCalls, ['show:pin', 'hide'], 'keyboard handler received show/hide calls in order')

// 3b. Exercise real KeyboardPanel surfaceActive, input-mask Region, screen
//     pinning, standalone hide teardown, network scanner release, and power
//     panel cursor scrolling expressions end-to-end.
const vm = require('node:vm')
const kpSrc = kbPanelQml
const netSrc = networkQml
const powerSrc = fs.readFileSync(path.join(root, 'shell/plugins/panels/power/Panel.qml'), 'utf8')

const surfaceActiveExpr = extractExpr(kpSrc, /readonly property bool surfaceActive:\s*([^\n]+)/, 'KeyboardPanel.surfaceActive')
const evalSurfaceActive = ctx => vm.runInNewContext(`(${surfaceActiveExpr})`, ctx)
assertEqual(evalSurfaceActive({ open: true, card: { opacity: 1 }, popoutSwitching: false }), true,
  'surfaceActive is true while open')
assertEqual(evalSurfaceActive({ open: false, card: { opacity: 0.4 }, popoutSwitching: false }), true,
  'surfaceActive stays true during close fade')
assertEqual(evalSurfaceActive({ open: false, card: { opacity: 0 }, popoutSwitching: false }), false,
  'surfaceActive drops to false once close fade finishes even when parked')

// Evaluate the real mask Region expressions (catches broken property names
// like _surfaceActive or binding to parked visible instead of surfaceActive).
const evalMask = (opts) => {
  const card = { id: 'card' }
  const ctx = {
    card,
    root: {
      yielding: !!opts.yielding,
      surfaceActive: !!opts.surfaceActive,
      visible: opts.visible !== undefined ? opts.visible : true,
      screenW: opts.screenW || 360,
      screenH: opts.screenH || 780
    }
  }
  return {
    card,
    item: vm.runInNewContext(`(${kbMaskItemExpr})`, ctx),
    width: vm.runInNewContext(`(${kbMaskWidthExpr})`, ctx),
    height: vm.runInNewContext(`(${kbMaskHeightExpr})`, ctx)
  }
}
const activeMask = evalMask({ surfaceActive: true, yielding: false, screenW: 360, screenH: 780 })
assertEqual(activeMask.width, 360, 'active mask width covers full screen')
assertEqual(activeMask.height, 780, 'active mask height covers full screen')
assertEqual(activeMask.item, null, 'non-yielding mask covers full screen rather than card only')
const yieldingMask = evalMask({ surfaceActive: true, yielding: true, screenW: 360, screenH: 780 })
assertEqual(yieldingMask.item, yieldingMask.card, 'yielding mask restricts hit testing to card')
const parkedMask = evalMask({ surfaceActive: false, visible: true, yielding: false, screenW: 360, screenH: 780 })
assertEqual(parkedMask.width, 0, 'closed parked sheet collapses input mask width to 0')
assertEqual(parkedMask.height, 0, 'closed parked sheet collapses input mask height to 0')
assertEqual(parkedMask.item, null, 'closed parked sheet clears yielding mask item')

// Execute real KeyboardPanel _isLiveScreen, onOpenChanged (screen latch),
// screen binding, and onSurfaceActiveChanged (unpin + standalone sh.hide)
// together as a single stateful panel lifecycle.
const kpIsLiveFn = extractFn(kpSrc, '_isLiveScreen', 'KeyboardPanel.qml')
const kpOnOpenBody = extractExpr(kpSrc, /onOpenChanged:\s*\{([\s\S]*?)\n    if \(!bar\) return/, 'KeyboardPanel.onOpenChanged')
const kpOnSurfaceBody = extractExpr(kpSrc, /onSurfaceActiveChanged:\s*\{([\s\S]*?)\n  \}/, 'KeyboardPanel.onSurfaceActiveChanged')

function createStandalonePanelSim(initialScreens, initialFocus, opts = {}) {
  const hidden = []
  const deferred = []
  const state = {
    screens: initialScreens.slice(),
    focusedMonitor: initialFocus,
    open: false,
    cardOpacity: 0,
    popoutSwitching: false,
    _pinnedStandaloneScreen: null,
    bar: opts.bar || null,
    anchorWindow: opts.anchorWindow || null,
    owner: opts.owner || { effectiveShell: { hide(id) { hidden.push(id) } }, moduleName: 'omarchy.dropbox' }
  }
  const style = buildStyleModel(state.screens, state.focusedMonitor)
  const makeCtx = () => {
    const ctx = {
      Style: style,
      Quickshell: { get screens() { return state.screens } },
      Hyprland: { get focusedMonitor() { return state.focusedMonitor } },
      get open() { return state.open },
      get surfaceActive() { return evalSurfaceActive({ open: state.open, card: { opacity: state.cardOpacity }, popoutSwitching: state.popoutSwitching }) },
      get _pinnedStandaloneScreen() { return state._pinnedStandaloneScreen },
      set _pinnedStandaloneScreen(v) { state._pinnedStandaloneScreen = v },
      get anchorWindow() { return state.anchorWindow },
      get bar() { return state.bar },
      get owner() { return state.owner },
      dragOffset: 0,
      heightLive: false,
      content: null,
      contentRequested: false,
      focusPrimed: false,
      focusTarget: null,
      heightSettle: { restart() {} },
      focusPrimeTimer: { stop() {} },
      beginFocusPrime() {},
      Qt: { callLater(fn) { deferred.push(fn) } }
    }
    ctx.root = ctx
    vm.runInNewContext(kpIsLiveFn, ctx)
    return ctx
  }
  return {
    state,
    hidden,
    currentScreen() { return vm.runInNewContext(`(${kbScreenExpr})`, makeCtx()) },
    setOpen(nextOpen) {
      const prevActive = evalSurfaceActive({ open: state.open, card: { opacity: state.cardOpacity }, popoutSwitching: state.popoutSwitching })
      state.open = nextOpen
      if (nextOpen) state.cardOpacity = 1
      vm.runInNewContext(kpOnOpenBody, makeCtx())
      const nextActive = evalSurfaceActive({ open: state.open, card: { opacity: state.cardOpacity }, popoutSwitching: state.popoutSwitching })
      if (nextActive !== prevActive) vm.runInNewContext(kpOnSurfaceBody, makeCtx())
    },
    finishFadeOut() {
      const prevActive = evalSurfaceActive({ open: state.open, card: { opacity: state.cardOpacity }, popoutSwitching: state.popoutSwitching })
      state.cardOpacity = 0
      const nextActive = evalSurfaceActive({ open: state.open, card: { opacity: state.cardOpacity }, popoutSwitching: state.popoutSwitching })
      if (nextActive !== prevActive) vm.runInNewContext(kpOnSurfaceBody, makeCtx())
    },
    flushDeferred() {
      while (deferred.length) deferred.shift()()
    }
  }
}

const sim = createStandalonePanelSim([monDesktop, monCompact], { name: 'DSI-1' })
sim.setOpen(true)
assertEqual(sim.currentScreen(), monCompact, 'standalone sheet opens on focused monitor DSI-1')
// Moving focus to DP-1 while open must NOT jump the open sheet or swap dismissal windows.
sim.state.focusedMonitor = { name: 'DP-1' }
assertEqual(sim.currentScreen(), monCompact, 'open standalone sheet stays pinned on DSI-1 when focus moves to DP-1')
// During fade-out it stays on DSI-1 too.
sim.setOpen(false)
assertEqual(sim.currentScreen(), monCompact, 'closing standalone sheet stays pinned on DSI-1 during fade-out')
assertDeepEqual(sim.hidden, [], 'standalone sheet waits for fade-out before calling shell.hide')
// Once fade-out completes, it unpins and calls shell.hide(id).
sim.finishFadeOut()
sim.flushDeferred()
assertDeepEqual(sim.hidden, ['omarchy.dropbox'], 'standalone sheet calls shell.hide(id) once close finishes')
// Next open targets the newly focused monitor DP-1.
sim.setOpen(true)
assertEqual(sim.currentScreen(), monDesktop, 'reopened standalone sheet targets newly focused monitor DP-1')
// Unplugging the pinned monitor while open falls back to the remaining live screen.
sim.state.screens = [monCompact]
assertEqual(sim.currentScreen(), monCompact, 'unplugged pinned screen falls back cleanly to live output')

// Reopening before deferred Qt.callLater runs cancels shell.hide(id).
const reopenSim = createStandalonePanelSim([monCompact], { name: 'DSI-1' })
reopenSim.setOpen(true)
reopenSim.setOpen(false)
reopenSim.finishFadeOut()
reopenSim.setOpen(true)
reopenSim.flushDeferred()
assertDeepEqual(reopenSim.hidden, [], 'reopening before Qt.callLater cancels standalone teardown')

// Bar-docked panel never invokes standalone shell.hide(id) on close.
const dockedSim = createStandalonePanelSim([monDesktop], { name: 'DP-1' }, { bar: {}, anchorWindow: { screen: monDesktop } })
dockedSim.setOpen(true)
dockedSim.setOpen(false)
dockedSim.finishFadeOut()
dockedSim.flushDeferred()
assertDeepEqual(dockedSim.hidden, [], 'bar-docked panel does not invoke standalone shell.hide(id) on close')

// Execute real network/Panel.qml onOpenedChanged and onSurfaceActiveChanged
// against a parked compact sheet (visible: true, surfaceActive: false).
const netOnOpenedBody = extractExpr(netSrc, /onOpenedChanged:\s*\{([\s\S]*?)\n  \}/, 'network.onOpenedChanged')
const netOnSurface = extractExpr(netSrc, /onSurfaceActiveChanged:\s*([^\n]+)/, 'network.onSurfaceActiveChanged')
let released = 0
const netCloseCtx = {
  opened: false,
  scanRestart: { stop() {} },
  prevSampleTime: 10,
  downloadRate: 1,
  uploadRate: 1,
  pingIface: 'wlan0',
  routerPingSamples: [1],
  internetPingSamples: [1],
  routerPingLatency: 5,
  internetPingLatency: 10,
  internetPingPacketLoss: 0,
  panel: { visible: true, surfaceActive: false },
  releaseScanner() { released++ }
}
vm.runInNewContext(netOnOpenedBody, netCloseCtx)
assertEqual(released, 1, 'network onOpenedChanged releases scanner immediately when parked sheet is already inactive')
// While fading out (surfaceActive: true), onOpenedChanged defers release until onSurfaceActiveChanged drops to false.
netCloseCtx.panel = { visible: true, surfaceActive: true }
vm.runInNewContext(netOnOpenedBody, netCloseCtx)
assertEqual(released, 1, 'network onOpenedChanged defers scanner release while close fade is still active')
vm.runInNewContext(netOnSurface, {
  surfaceActive: false,
  root: { opened: false, releaseScanner() { released++ } }
})
assertEqual(released, 2, 'network panel releases Wi-Fi scanner when compact sheet finishes closing')

const ensureFn = powerSrc.match(/^        function ensureCursorVisible\(item\) \{[\s\S]*?^        \}/m)
assert(ensureFn, 'power/Panel.qml defines powerScroll.ensureCursorVisible()')
const scrollCtx = {
  height: 460,
  contentHeight: 720,
  contentY: 0,
  contentItem: {},
  Style: { spacing: { sm: 6 } }
}
vm.runInNewContext(ensureFn[0], scrollCtx)
// Profile button sits below the 460px viewport at y=600..644 on a 360x640 sheet.
scrollCtx.ensureCursorVisible({ height: 44, mapToItem: () => ({ y: 600 }) })
assert(scrollCtx.contentY > 0 && scrollCtx.contentY + scrollCtx.height >= 644,
  `ensureCursorVisible scrolls offscreen profile into view (got contentY=${scrollCtx.contentY})`)
// Moving cursor back to an item above the viewport scrolls back up.
scrollCtx.ensureCursorVisible({ height: 32, mapToItem: () => ({ y: 80 }) })
assert(scrollCtx.contentY <= 80, `ensureCursorVisible scrolls back up to upper item (got contentY=${scrollCtx.contentY})`)
JS

# 4. Run real offscreen QtQuick runtime tests via Qt 6 qmltestrunner for Style,
#    Ui/Panel, Ui/PanelSlider, NotificationCard, and PluginShellApi.
#    Probe Qt 6 paths explicitly: /usr/bin/qmltestrunner on Arch is Qt 5 and
#    exits 0 without running Qt 6 tests (see test/shell.d/filter-input-test.sh).
qmltest=""
qt6_bins=$(qtpaths6 --query QT_INSTALL_BINS 2>/dev/null || true)
for candidate in \
  /usr/lib/qt6/bin/qmltestrunner \
  /usr/lib/qt6/qmltestrunner \
  /usr/lib64/qt6/bin/qmltestrunner \
  "${qt6_bins:+$qt6_bins/qmltestrunner}" \
  "$(command -v qmltestrunner6 || true)"; do
  if [[ -n $candidate && -x $candidate ]]; then
    qmltest=$candidate
    break
  fi
done

if [[ -z $qmltest ]]; then
  skip "qt6 qmltestrunner not installed; skipping offscreen QtQuick adaptive shell tests"
  exit 0
fi

work="$TMPDIR/qmltest"
mkdir -p "$work/imports/qs" "$work/imports/Quickshell/Io" "$work/imports/Quickshell/Hyprland" "$work/imports/Quickshell/Services/Pipewire" "$work/plugins"
ln -s "$ROOT/shell/Commons" "$work/imports/qs/Commons"
ln -s "$ROOT/shell/Commons" "$work/Commons"
ln -s "$ROOT/shell/Ui" "$work/imports/qs/Ui"
ln -s "$ROOT/shell/services" "$work/services"
ln -s "$ROOT/shell/plugins/notifications" "$work/plugins/notifications"
ln -s "$ROOT/shell/plugins/panels/fingerprint" "$work/fingerprint"

cat >"$work/imports/Quickshell/qmldir" <<'EOF'
module Quickshell
singleton Quickshell 1.0 Quickshell.qml
singleton DesktopEntries 1.0 DesktopEntries.qml
Singleton 1.0 Singleton.qml
EOF

cat >"$work/imports/Quickshell/Singleton.qml" <<'EOF'
import QtQuick
QtObject {
  default property list<QtObject> data
}
EOF

cat >"$work/imports/Quickshell/Quickshell.qml" <<'EOF'
pragma Singleton
import QtQuick

QtObject {
  property var screens: []
  property var execCalls: []
  function env(name) { return "" }
  function iconPath(name, fallback) { return "" }
  function execDetached(argv) { execCalls.push(argv) }
}
EOF

cat >"$work/imports/Quickshell/DesktopEntries.qml" <<'EOF'
pragma Singleton
import QtQuick

QtObject {
  property var applications: ({ values: [] })
  function heuristicLookup(name) { return null }
}
EOF

cat >"$work/imports/Quickshell/Hyprland/qmldir" <<'EOF'
module Quickshell.Hyprland
singleton Hyprland 1.0 Hyprland.qml
EOF

cat >"$work/imports/Quickshell/Hyprland/Hyprland.qml" <<'EOF'
pragma Singleton
import QtQuick

QtObject {
  property var focusedMonitor: null
  signal rawEvent(var event)
}
EOF

cat >"$work/imports/Quickshell/Services/Pipewire/qmldir" <<'EOF'
module Quickshell.Services.Pipewire
singleton Pipewire 1.0 Pipewire.qml
EOF

cat >"$work/imports/Quickshell/Services/Pipewire/Pipewire.qml" <<'EOF'
pragma Singleton
import QtQuick

QtObject {
  property var defaultAudioSource: null
  property var defaultAudioSink: null
  property var nodes: ({ values: [] })
}
EOF

cat >"$work/imports/Quickshell/Io/qmldir" <<'EOF'
module Quickshell.Io
FileView 1.0 FileView.qml
IpcHandler 1.0 IpcHandler.qml
Process 1.0 Process.qml
SplitParser 1.0 SplitParser.qml
StdioCollector 1.0 StdioCollector.qml
EOF

cat >"$work/imports/Quickshell/Io/SplitParser.qml" <<'EOF'
import QtQuick
QtObject {
  property string splitMarker: "\n"
  signal read(string data)
}
EOF

cat >"$work/imports/Quickshell/Io/FileView.qml" <<'EOF'
import QtQuick
QtObject {
  property string path: ""
  property bool watchChanges: false
  property bool atomicWrites: false
  property bool preload: false
  property bool blockLoading: false
  property bool blockAllReads: false
  property bool printErrors: false
  signal loaded()
  signal loadFailed(string error)
  signal fileChanged()
  function text() { return "" }
  function setText(v) {}
  function reload() {}
}
EOF

cat >"$work/imports/Quickshell/Io/Process.qml" <<'EOF'
import QtQuick
QtObject {
  property var command: []
  property var environment: ({})
  property bool running: false
  property bool stdinEnabled: false
  property var stdout: null
  property var stderr: null
  signal started()
  signal exited(int exitCode, int exitStatus)
  function write(data) {}
  function signal(sig) {}
}
EOF

cat >"$work/imports/Quickshell/Io/StdioCollector.qml" <<'EOF'
import QtQuick
QtObject {
  property bool waitForEnd: false
  property string text: ""
  signal streamFinished()
}
EOF

cat >"$work/imports/Quickshell/Io/IpcHandler.qml" <<'EOF'
import QtQuick
QtObject {
  property bool enabled: true
  property string target: ""
}
EOF

cat >"$work/tst_adaptive_shell.qml" <<'EOF'
import QtQuick
import QtTest
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "services"
import "plugins/notifications"
import "fingerprint" as Fingerprint

Item {
  width: 400
  height: 400

  Panel {
    id: standalonePanel
    bar: null
    shell: mockShell
  }

  QtObject {
    id: mockShell
    property var summoned: []
    function summon(id, payload) { summoned.push(id); return true }
  }

  QtObject {
    id: mockBar
    property color foreground: "#112233"
    property color barForeground: "#223344"
    property color background: "#050607"
    property color urgent: "#ff0055"
    property string fontFamily: "MockMono"
    property var shell: mockShell
    property var runCommands: []
    function run(cmd) { runCommands.push(cmd) }
  }

  Panel {
    id: dockedPanel
    bar: mockBar
  }

  PanelSlider {
    id: standaloneSlider
    bar: null
  }

  Toast {
    id: toastCard
    row: ({
      key: "demo-1",
      app: "demo",
      summary: "Hello mobile",
      body: "Fits cleanly on narrow viewports",
      bodyRich: "Fits cleanly on narrow viewports",
      urgency: 1,
      ts: 0,
      duration: 0
    })
  }

  PluginShellApi {
    id: shellApi
    pluginId: "acme.demo"
    formFactor: Style.formFactor
    isCompact: Style.isCompact
    property var log: []
    _requestKeyboard: function(purpose) { log.push("req:" + purpose); return true }
    _dismissKeyboard: function() { log.push("dismiss"); return true }
    _topOverlayId: function() { return "omarchy.network" }
  }

  QtObject {
    id: mockFingerprintCtl
    property string phase: "enroll"
    property string hint: ""
    property string failure: ""
    property string scanType: "press"
    property int stage: 0
    property real progress: 0.25
    property int beginCount: 0
    function begin() { beginCount += 1 }
  }

  Fingerprint.EnrollView {
    id: fpEnrollView
    width: 1920
    height: 1080
    ctl: mockFingerprintCtl
    property int closeCount: 0
    onCloseRequested: closeCount += 1
  }

  TestCase {
    name: "AdaptiveShellRuntime"

    function init() {
      Style.formFactorOverride = ""
      Quickshell.screens = []
      Hyprland.focusedMonitor = null
      Quickshell.execCalls = []
      mockBar.runCommands = []
      shellApi.log = []
    }

    function test_style_form_factor_and_touch_floors() {
      // Headless / no outputs defaults to desktop.
      compare(Style.formFactor, "desktop")
      compare(Style.isCompact, false)
      compare(Style.spacing.controlHeight, 28)
      compare(Style.spacing.popupRowHeight, 28)

      // 1920x1080 desktop display stays desktop.
      Quickshell.screens = [{ name: "DP-1", width: 1920, height: 1080 }]
      compare(Style.formFactor, "desktop")
      compare(Style.isCompact, false)
      compare(Style.spacing.controlHeight, 28)
      compare(Style.spacing.popupRowHeight, 28)

      // 360x780 portrait phone resolves to compact with 44px/48px touch floors.
      Quickshell.screens = [{ name: "DSI-1", width: 360, height: 780 }]
      compare(Style.formFactor, "compact")
      compare(Style.isCompact, true)
      verify(Style.spacing.controlHeight >= 44, "compact controlHeight meets 44px touch floor")
      verify(Style.spacing.popupRowHeight >= 48, "compact popupRowHeight meets 48px touch floor")

      // 780x360 landscape phone still resolves to compact (min dim < 600).
      Quickshell.screens = [{ name: "DSI-1", width: 780, height: 360 }]
      compare(Style.formFactor, "compact")
      compare(Style.isCompact, true)

      // Multi-monitor: Style follows Hyprland.focusedMonitor while per-screen
      // helpers stay anchored to each monitor's own geometry.
      var desktopMon = { name: "DP-1", width: 1920, height: 1080 }
      var phoneMon = { name: "DSI-1", width: 360, height: 780 }
      Quickshell.screens = [desktopMon, phoneMon]
      Hyprland.focusedMonitor = { name: "DP-1" }
      compare(Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor), desktopMon)
      compare(Style.formFactor, "desktop")
      compare(Style.isCompactScreen(desktopMon), false)
      compare(Style.isCompactScreen(phoneMon), true)
      Hyprland.focusedMonitor = { name: "DSI-1" }
      compare(Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor), phoneMon)
      compare(Style.formFactor, "compact")
      compare(Style.isCompactScreen(desktopMon), false)
      compare(Style.isCompactScreen(phoneMon), true)
      // Unknown or null focusedMonitor falls back to screens[0].
      Hyprland.focusedMonitor = { name: "HDMI-A-9" }
      compare(Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor), desktopMon)
      compare(Style.formFactor, "desktop")
      Hyprland.focusedMonitor = null

      // Explicit override beats screen geometry in both directions.
      Style.formFactorOverride = "desktop"
      compare(Style.formFactor, "desktop")
      compare(Style.isCompact, false)
      compare(Style.spacing.controlHeight, 28)

      Quickshell.screens = [{ name: "DP-1", width: 2560, height: 1440 }]
      Style.formFactorOverride = "compact"
      compare(Style.formFactor, "compact")
      compare(Style.isCompact, true)
      verify(Style.spacing.controlHeight >= 44)
    }

    function test_panel_standalone_and_docked_modes() {
      compare(standalonePanel.hasBar, false)
      compare(standalonePanel.effectiveShell, mockShell)
      compare(standalonePanel.panelForeground, Commons.Color.popups.text)
      compare(standalonePanel.panelFontFamily, Style.font.family)
      compare(standalonePanel.panelUrgent, Commons.Color.urgent)

      standalonePanel.open("{}")
      compare(standalonePanel.opened, true)
      standalonePanel.close()
      compare(standalonePanel.opened, false)

      verify(standalonePanel.runCommand("echo hi"))
      compare(Quickshell.execCalls.length, 1)
      compare(Quickshell.execCalls[0][0], "env", "standalone runCommand routes through Util.execDetached env scrubbing")
      verify(Quickshell.execCalls[0].indexOf("MALLOC_CONF") >= 0, "standalone runCommand scrubs MALLOC_CONF")
      verify(Quickshell.execCalls[0].indexOf("QT_NO_XDG_DESKTOP_PORTAL") >= 0, "standalone runCommand scrubs QT_NO_XDG_DESKTOP_PORTAL")
      compare(Quickshell.execCalls[0][Quickshell.execCalls[0].length - 1], "echo hi")

      // Docked panel inherits bar theme and routes runCommand through bar.run.
      compare(dockedPanel.hasBar, true)
      compare(dockedPanel.panelForeground, mockBar.foreground)
      compare(dockedPanel.panelFontFamily, "MockMono")
      compare(dockedPanel.panelUrgent, mockBar.urgent)
      verify(dockedPanel.runCommand("echo docked"))
      compare(mockBar.runCommands.length, 1)
      compare(mockBar.runCommands[0], "echo docked")

      // PanelSlider works without a bar and grows knob/height in compact mode.
      compare(standaloneSlider.fillColor, Commons.Color.popups.text)
      Style.formFactorOverride = "desktop"
      var desktopHeight = standaloneSlider.implicitHeight
      Style.formFactorOverride = "compact"
      verify(standaloneSlider.implicitHeight > desktopHeight, "slider grows on compact form factor")
    }

    function test_notification_toast_clamps_on_compact_screens() {
      toastCard.baseWidth = Style.space(380)
      toastCard.maxWidth = Style.space(560)
      compare(toastCard.targetWidth, Style.space(380))

      // Narrow 360px phone viewport caps maxWidth at 340px -> targetWidth clamps inside viewport.
      toastCard.maxWidth = 340
      compare(toastCard.targetWidth, 340)
      verify(toastCard.targetWidth < 360, "toast card fits inside 360px phone viewport")
    }

    function test_plugin_shell_api_keyboard_and_overlay_surface() {
      Quickshell.screens = [{ name: "DSI-1", width: 360, height: 780 }]
      compare(shellApi.formFactor, "compact")
      compare(shellApi.isCompact, true)
      compare(shellApi.topOverlayId(), "omarchy.network")
      compare(shellApi.requestKeyboard("numeric"), true)
      compare(shellApi.dismissKeyboard(), true)
      compare(shellApi.log.join(","), "req:numeric,dismiss")
    }

    function test_fingerprint_enroll_view_adapts_for_compact_viewports() {
      var stage = findChild(fpEnrollView, "enrollStage")
      var actions = findChild(fpEnrollView, "compactActions")
      var retryBtn = findChild(fpEnrollView, "compactRetryButton")
      var cancelBtn = findChild(fpEnrollView, "compactCancelButton")
      verify(!!stage && !!actions && !!retryBtn && !!cancelBtn, "EnrollView exposes stage and compact action controls")

      // Desktop viewport keeps full 264px whorl and hides touch buttons.
      Style.formFactorOverride = "desktop"
      mockFingerprintCtl.phase = "enroll"
      fpEnrollView.width = 1920
      fpEnrollView.height = 1080
      compare(fpEnrollView.compactLayout, false)
      compare(stage.width, Style.space(264))
      compare(actions.visible, false)

      // Compact portrait phone scales whorl cleanly and reveals touch-sized actions.
      Style.formFactorOverride = "compact"
      fpEnrollView.width = 360
      fpEnrollView.height = 780
      compare(fpEnrollView.compactLayout, true)
      compare(actions.visible, true)
      compare(retryBtn.visible, false)
      verify(cancelBtn.height >= 44, "compact cancel button meets 44px touch floor")

      // Failure phase reveals touch Retry button on compact screens.
      mockFingerprintCtl.phase = "failed"
      compare(retryBtn.visible, true)
      verify(retryBtn.height >= 44, "compact retry button meets 44px touch floor")

      // Compact landscape viewport (780x360) shrinks whorl to fit 360px height without overflow.
      fpEnrollView.width = 780
      fpEnrollView.height = 360
      compare(fpEnrollView.compactLayout, true)
      verify(stage.width < Style.space(264) && stage.width <= 180, "landscape compact stage shrinks to avoid vertical overflow")
    }
  }
}
EOF

log="$TMPDIR/qmltest.log"
status=0
QT_QPA_PLATFORM=offscreen "$qmltest" -import "$work/imports" -input "$work/tst_adaptive_shell.qml" >"$log" 2>&1 || status=$?
totals=$(grep -E '^Totals:' "$log" || true)
if [[ $status -ne 0 || -z $totals || $totals != *" 0 failed"* ]]; then
  fail "offscreen QtQuick adaptive shell tests pass" "$(cat "$log")"
fi
pass "offscreen QtQuick adaptive shell tests pass (${totals#Totals: })"
