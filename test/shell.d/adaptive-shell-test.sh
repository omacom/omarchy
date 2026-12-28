#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# 1. Verify QML syntax of every file touched by the adaptive shell surface when
#    qmllint is installed (skip import-resolution warnings since Quickshell
#    types live in the runtime binary).
if command -v qmllint >/dev/null 2>&1; then
  qml_files=(
    "$ROOT/shell/Commons/Style.qml"
    "$ROOT/shell/Ui/Panel.qml"
    "$ROOT/shell/Ui/PanelSlider.qml"
    "$ROOT/shell/Ui/KeyboardPanel.qml"
    "$ROOT/shell/services/PluginRegistry.qml"
    "$ROOT/shell/services/PluginShellApi.qml"
    "$ROOT/shell/shell.qml"
    "$ROOT/shell/plugins/notifications/Toast.qml"
    "$ROOT/shell/plugins/notifications/Service.qml"
    "$ROOT/shell/plugins/panels/network/Panel.qml"
    "$ROOT/shell/plugins/panels/audio/Panel.qml"
    "$ROOT/shell/plugins/panels/bluetooth/Panel.qml"
    "$ROOT/shell/plugins/panels/power/Panel.qml"
    "$ROOT/shell/plugins/panels/monitor/Panel.qml"
    "$ROOT/shell/plugins/panels/weather/Panel.qml"
    "$ROOT/shell/plugins/panels/clock/Panel.qml"
    "$ROOT/shell/plugins/panels/tailscale/Panel.qml"
    "$ROOT/shell/plugins/panels/dropbox/Panel.qml"
    "$ROOT/shell/plugins/panels/fingerprint/Panel.qml"
    "$ROOT/shell/plugins/panels/fingerprint/EnrollView.qml"
  )
  for qml_file in "${qml_files[@]}"; do
    out=$(qmllint --bare -U --import disable --unresolved-type disable --unqualified disable --missing-property disable --access-singleton-via-object disable --unused-imports disable --multiline-strings disable "$qml_file" 2>&1 || true)
    if grep -qE '^Error:' <<<"$out"; then
      fail "qmllint syntax check for ${qml_file#$ROOT/}" "$out"
    fi
  done
  pass "qmllint parses all adaptive shell QML files without syntax errors"
else
  skip "qmllint not installed; skipping QML syntax parse check"
fi

# 2. Verify shell/services/scan-plugins first-party discovery widens to depth 4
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

const kbPresentationExpr = extractExpr(kbPanelQml, /property string presentation:\s*([^\n]+)/, 'KeyboardPanel.presentation')
const kbParkExpr = extractExpr(kbPanelQml, /property bool parkWhenClosed:\s*([^\n]+)/, 'KeyboardPanel.parkWhenClosed')
const kbAvailWExpr = extractExpr(kbPanelQml, /readonly property real availableCardWidth:\s*([\s\S]*?)\n  readonly property real availableCardHeight:/, 'KeyboardPanel.availableCardWidth')
const kbAvailHExpr = extractExpr(kbPanelQml, /readonly property real availableCardHeight:\s*([\s\S]*?)\n  readonly property real sheetHandleInset:/, 'KeyboardPanel.availableCardHeight')
const kbEffWExpr = extractExpr(kbPanelQml, /readonly property real effectiveCardWidth:\s*([^\n]+)/, 'KeyboardPanel.effectiveCardWidth')

function evalKb(opts) {
  const vm = require('vm')
  const ctx = Object.assign({
    Style: { isCompact: !!opts.isCompact, space: n => n },
    anchorItem: opts.anchorItem || null,
    bar: opts.bar || null,
    screenW: opts.screenW || 0,
    screenH: opts.screenH || 0,
    barPos: 'top',
    barThickness: 32,
    gap: 5,
    margin: 5,
    sheetMaxHeightRatio: 0.85,
    contentWidth: opts.contentWidth || 380
  }, opts)
  ctx.presentation = vm.runInNewContext(`(${kbPresentationExpr})`, ctx)
  ctx.isSheet = ctx.presentation === 'sheet'
  ctx.parkWhenClosed = vm.runInNewContext(`(${kbParkExpr})`, ctx)
  ctx.availableCardWidth = vm.runInNewContext(`(${kbAvailWExpr})`, ctx)
  ctx.availableCardHeight = vm.runInNewContext(`(${kbAvailHExpr})`, ctx)
  ctx.effectiveCardWidth = vm.runInNewContext(`(${kbEffWExpr})`, ctx)
  return ctx
}

const kbDesktop = evalKb({ isCompact: false, anchorItem: {}, bar: {}, screenW: 1920, screenH: 1080, contentWidth: 380 })
assertEqual(kbDesktop.presentation, 'popover', 'desktop anchored KeyboardPanel stays in popover mode')
assertEqual(kbDesktop.parkWhenClosed, false, 'desktop KeyboardPanel does not park when closed')
assertEqual(kbDesktop.effectiveCardWidth, 380, 'desktop KeyboardPanel keeps popover contentWidth')

const kbCompact = evalKb({ isCompact: true, anchorItem: {}, bar: {}, screenW: 360, screenH: 780, contentWidth: 380 })
assertEqual(kbCompact.presentation, 'sheet', 'compact viewport switches KeyboardPanel to sheet mode')
assertEqual(kbCompact.parkWhenClosed, true, 'compact KeyboardPanel parks when closed')
assertEqual(kbCompact.effectiveCardWidth, 360, 'compact sheet spans full 360px screen width')
assertEqual(kbCompact.availableCardHeight, Math.round(780 * 0.85), 'compact sheet caps height at sheetMaxHeightRatio')

const kbStandalone = evalKb({ isCompact: false, anchorItem: null, bar: null, screenW: 1920, screenH: 1080, contentWidth: 380 })
assertEqual(kbStandalone.presentation, 'sheet', 'unanchored standalone KeyboardPanel uses sheet mode')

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
  extractFn(shellQml, 'registerKeyboardHandler'),
  extractFn(shellQml, 'requestKeyboard'),
  extractFn(shellQml, 'dismissKeyboard')
].join('\n')

function buildShellHarness(barHasWidgets) {
  const installedPlugins = {
    'omarchy.network': networkManifest,
    'omarchy.audio': audioManifest,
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
      syncPanelEntries() {},
      firstPartyServiceFor() { return null },
      pluginRegistry: {
        installedPlugins,
        resolveEnabledId: id => String(id || ''),
        isEnabled: id => !!installedPlugins[id]
      },
      bar: {
        findPanelWidget(id) {
          if (!state.barHasWidgets) return null
          return { open() { barOpened[id] = true } }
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

// 3b. Verify parked compact KeyboardPanel releases Wi-Fi scanner via surfaceActive
//     even while visible stays true, and power/Panel scrolls offscreen cursor into view.
const vm = require('node:vm')
const kpSrc = fs.readFileSync(path.join(root, 'shell/Ui/KeyboardPanel.qml'), 'utf8')
const netSrc = fs.readFileSync(path.join(root, 'shell/plugins/panels/network/Panel.qml'), 'utf8')
const powerSrc = fs.readFileSync(path.join(root, 'shell/plugins/panels/power/Panel.qml'), 'utf8')

const surfaceActiveExpr = kpSrc.match(/readonly property bool surfaceActive:\s*([^\n]+)/)
assert(surfaceActiveExpr, 'KeyboardPanel defines surfaceActive')
const evalSurfaceActive = ctx => vm.runInNewContext(`(${surfaceActiveExpr[1]})`, ctx)
assertEqual(evalSurfaceActive({ open: true, card: { opacity: 1 }, popoutSwitching: false }), true,
  'surfaceActive is true while open')
assertEqual(evalSurfaceActive({ open: false, card: { opacity: 0.4 }, popoutSwitching: false }), true,
  'surfaceActive stays true during close fade')
assertEqual(evalSurfaceActive({ open: false, card: { opacity: 0 }, popoutSwitching: false }), false,
  'surfaceActive drops to false once close fade finishes even when parked')
assert(!kpSrc.includes('_surfaceActive'), 'KeyboardPanel must not reference stale _surfaceActive')
assert(kpSrc.includes('width: root.surfaceActive ? root.screenW : 0'),
  'KeyboardPanel input mask Region must bind width to root.surfaceActive')
assert(kpSrc.includes('height: root.surfaceActive ? root.screenH : 0'),
  'KeyboardPanel input mask Region must bind height to root.surfaceActive')
assert(kpSrc.includes('Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor)'),
  'KeyboardPanel screen fallback must target the focused monitor')

const kpOnSurfaceMatch = kpSrc.match(/onSurfaceActiveChanged:\s*\{([\s\S]*?)\n  \}/)
assert(kpOnSurfaceMatch, 'KeyboardPanel handles onSurfaceActiveChanged for standalone teardown')
const runKpOnSurface = (opts) => {
  const hidden = []
  const deferred = []
  const ctx = {
    surfaceActive: opts.surfaceActive,
    open: opts.open,
    bar: opts.bar || null,
    owner: opts.owner || { effectiveShell: { hide(id) { hidden.push(id) } }, moduleName: 'omarchy.dropbox' },
    root: { open: opts.reopened ? true : opts.open, surfaceActive: opts.reopened ? true : opts.surfaceActive },
    Qt: { callLater(fn) { deferred.push(fn) } }
  }
  vm.runInNewContext(kpOnSurfaceMatch[1], ctx)
  for (const fn of deferred) fn()
  return hidden
}
assertDeepEqual(runKpOnSurface({ surfaceActive: false, open: false, bar: null }), ['omarchy.dropbox'],
  'standalone KeyboardPanel calls shell.hide(id) once close animation finishes')
assertDeepEqual(runKpOnSurface({ surfaceActive: false, open: false, bar: {} }), [],
  'bar-docked KeyboardPanel does not tear down standalone loader on close')
assertDeepEqual(runKpOnSurface({ surfaceActive: false, open: false, bar: null, reopened: true }), [],
  'deferred standalone teardown aborts if panel reopens before Qt.callLater runs')

const netOnSurface = netSrc.match(/onSurfaceActiveChanged:\s*([^\n]+)/)
assert(netOnSurface, 'network/Panel.qml releases scanner on panel.onSurfaceActiveChanged')
let released = 0
vm.runInNewContext(netOnSurface[1], {
  surfaceActive: false,
  root: { opened: false, releaseScanner() { released++ } }
})
assertEqual(released, 1, 'network panel releases Wi-Fi scanner when compact sheet finishes closing')
assert(netSrc.includes('if (!panel.surfaceActive) releaseScanner()'),
  'network onOpenedChanged checks panel.surfaceActive instead of parked panel.visible')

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
mkdir -p "$work/imports/qs" "$work/imports/Quickshell/Io" "$work/imports/Quickshell/Hyprland" "$work/imports/Quickshell/Services/Pipewire"
ln -s "$ROOT/shell/Commons" "$work/imports/qs/Commons"
ln -s "$ROOT/shell/Ui" "$work/imports/qs/Ui"
ln -s "$ROOT/shell/services" "$work/services"
ln -s "$ROOT/shell/plugins/notifications" "$work/notifications"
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
import "notifications"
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

      // Multi-monitor: Style follows Hyprland.focusedMonitor rather than screens[0].
      var desktopMon = { name: "DP-1", width: 1920, height: 1080 }
      var phoneMon = { name: "DSI-1", width: 360, height: 780 }
      Quickshell.screens = [desktopMon, phoneMon]
      Hyprland.focusedMonitor = { name: "DP-1" }
      compare(Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor), desktopMon)
      compare(Style.formFactor, "desktop")
      Hyprland.focusedMonitor = { name: "DSI-1" }
      compare(Style.focusedScreen(Quickshell.screens, Hyprland.focusedMonitor), phoneMon)
      compare(Style.formFactor, "compact")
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
      compare(Quickshell.execCalls[0][2], "echo hi")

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
