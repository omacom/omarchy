#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const read = (file) => fs.readFileSync(path.join(root, file), 'utf8')
const overlay = read('shell/Ui/OverlayWindow.qml')

const visibleExpression = /\n  visible: ([^\n]+)/.exec(overlay)[1]
const isVisible = new Function('shown', 'remapping', 'hasLiveScreen', `return ${visibleExpression}`)
assert(isVisible(true, false, true), 'showing overlay maps immediately when a real screen is connected')
assert(!isVisible(true, true, true), 'remapping temporarily unmaps the overlay')
assert(!isVisible(true, false, false), 'zero connected outputs keeps the overlay unmapped')
assert(!isVisible(false, false, true), 'hidden overlay stays unmapped')

const isRealScreenBody = /function isRealScreen\(candidate\) \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const isRealScreen = new Function('candidate', isRealScreenBody)
const screen = { name: 'eDP-1', width: 1200, height: 750 }
const placeholder = { name: '', width: 0, height: 0 }
const fallbackOutput = { name: 'FALLBACK', width: 1920, height: 1080 }
assert(isRealScreen(screen), 'real output screen is accepted')
assert(!isRealScreen(placeholder) && !isRealScreen(null), 'placeholder and null screens are ignored')
assert(!isRealScreen(fallbackOutput), 'synthetic FALLBACK output is ignored')

const targetScreenBody = /readonly property var targetScreen: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const computeTargetScreen = new Function('shown', 'remapping', 'screen', 'Quickshell', 'isRealScreen', targetScreenBody)
let danglingReads = 0
const danglingScreen = {
  get name() { danglingReads++; return 'DP-1' },
  get width() { danglingReads++; return 1920 },
  get height() { danglingReads++; return 1080 },
}
assertEqual(computeTargetScreen(true, false, danglingScreen, { screens: [screen] }, isRealScreen), null,
  'removed screen is rejected before touching its properties')
assertEqual(danglingReads, 0, 'dangling screen properties are never dereferenced')
assertEqual(computeTargetScreen(true, false, screen, { screens: [screen] }, isRealScreen), screen,
  'live compositor screen is exposed as targetScreen')
assertEqual(computeTargetScreen(false, false, screen, { screens: [screen] }, isRealScreen), null,
  'closing clears targetScreen')
assertEqual(computeTargetScreen(true, true, screen, { screens: [screen] }, isRealScreen), null,
  'remapping clears targetScreen so callers reset screen-dependent layout')

const hasLiveScreenBody = /readonly property bool hasLiveScreen: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const computeHasLiveScreen = new Function('Quickshell', 'isRealScreen', hasLiveScreenBody)
assert(computeHasLiveScreen({ screens: [placeholder, fallbackOutput, screen] }, isRealScreen),
  'hasLiveScreen ignores placeholder and FALLBACK screens when a real screen exists')
assert(!computeHasLiveScreen({ screens: [placeholder, fallbackOutput] }, isRealScreen),
  'hasLiveScreen is false when only placeholder or FALLBACK screens exist')
assert(!computeHasLiveScreen({ screens: [] }, isRealScreen),
  'hasLiveScreen is false when no screens exist')

const surfaceExpression = /readonly property bool surfaceReady: ([^\n]*(?:\n    &&[^\n]*)*)/.exec(overlay)[1]
const geometryExpression = /readonly property bool geometryReady: ([^\n]*(?:\n    &&[^\n]*)*)/.exec(overlay)[1]
const scaleMatchesExpression = /readonly property bool scaleMatches: ([^\n]*(?:\n    &&[^\n]*)*)/.exec(overlay)[1]
const strictFocusExpression = /readonly property bool strictFocusMatch: ([^\n]*(?:\n    &&[^\n]*)*)/.exec(overlay)[1]
const scaleExpression = /readonly property bool scaleReady: ([^\n]*(?:\n    &&[^\n]*)*)/.exec(overlay)[1]
const strictExpression = /readonly property bool strictReady: ([^\n]+)/.exec(overlay)[1]
const readyExpression = /readonly property bool contentReady: ([^\n]+)/.exec(overlay)[1]
const surfaceReadyFn = new Function('shown', 'remapping', 'backingWindowVisible', 'width', 'height', `return ${surfaceExpression}`)
const geometryReadyFn = new Function('backingWindowVisible', 'targetScreen', 'width', 'height', `return ${geometryExpression}`)
const scaleMatchesFn = new Function('targetMonitor', 'devicePixelRatio', `return ${scaleMatchesExpression}`)
const strictFocusMatchFn = new Function('geometryReady', 'scaleMatches', 'targetMonitor', 'Hyprland', `return ${strictFocusExpression}`)
const scaleReadyFn = new Function('scaleMatches', 'focusConfirmed', 'targetMonitor', 'Hyprland', `return ${scaleExpression}`)
const strictReadyFn = new Function('geometryReady', 'scaleReady', `return ${strictExpression}`)
const readyFn = new Function('strictReady', 'surfaceReady', 'revealFallbackReady', `return ${readyExpression}`)
const ready = (shown, backingWindowVisible, width, height, targetScreen, targetMonitor, devicePixelRatio, opts = {}) => {
  const remapping = opts.remapping ?? false
  const revealFallbackReady = opts.revealFallbackReady ?? false
  const focusConfirmed = opts.focusConfirmed ?? false
  const focusedMonitor = 'focusedMonitor' in opts ? opts.focusedMonitor : targetMonitor
  const activeScreen = shown && !remapping ? targetScreen : null
  const geom = geometryReadyFn(backingWindowVisible, activeScreen, width, height)
  const scaleMatches = scaleMatchesFn(targetMonitor, devicePixelRatio)
  const scale = scaleReadyFn(scaleMatches, focusConfirmed, targetMonitor, { focusedMonitor })
  return readyFn(
    strictReadyFn(geom, scale),
    surfaceReadyFn(shown, remapping, backingWindowVisible, width, height),
    revealFallbackReady
  )
}

const monitor = { name: 'eDP-1', scale: 1.6 }
for (const scale of [2, 1, 1.6]) {
  assertEqual(ready(true, true, 1200, 750, screen, monitor, scale), scale === 1.6,
    `opening frames at ${scale}x wait for the monitor's 1.6x scale`)
}
for (const scale of [1, 1.25, 1.5, 2]) {
  const scaled = { name: 'eDP-1', scale }
  assert(ready(true, true, 1200, 750, screen, scaled, scale),
    `overlay reveals at the correct ${scale}x scale`)
}
assert(ready(true, true, 1200, 750, screen, { name: 'eDP-1', scale: 1.333333 }, 160 / 120),
  'scale comparison tolerates compositor floating point rounding')
assert(!ready(true, true, 500, 500, screen, monitor, 1.6),
  'initial window geometry never stretches content across the screen')
assert(!ready(true, false, 1200, 750, screen, monitor, 1.6),
  'content waits for a mapped backing window')
assert(!ready(false, true, 1200, 750, screen, monitor, 1.6),
  'closed content stays transparent even at the correct scale')
assert(!ready(true, true, 1200, 750, screen, monitor, 1.6, { remapping: true }),
  'remapping keeps content transparent until the new surface settles')
assert(!ready(true, true, 1200, 750, null, monitor, 1.6) &&
  !ready(true, true, 1200, 750, screen, null, 1.6),
  'content waits for a connected screen and its monitor information')

// Equal-logical-size, mixed-scale outputs (e.g. 1080p@1 primary + 4K@2 focused):
// hold initial reveal while Qt still reports the primary screen before
// wl_surface.enter, then latch focusConfirmed once geometry, focus, and scale match so
// moving focus elsewhere does not blank an already-visible overlay.
const primary1080 = { name: 'eDP-1', width: 1920, height: 1080 }
const primaryMon = { name: 'eDP-1', scale: 1 }
const focused4k = { name: 'DP-1', scale: 2 }
assert(!ready(true, true, 1920, 1080, primary1080, primaryMon, 1, { focusedMonitor: focused4k }),
  'same-logical-size mixed-scale open waits for wl_surface.enter before revealing')
assert(ready(true, true, 1920, 1080, { name: 'DP-1', width: 1920, height: 1080 }, focused4k, 2, { focusedMonitor: focused4k }),
  'same-logical-size mixed-scale open reveals once entered at the focused scale')
assert(ready(true, true, 1920, 1080, primary1080, primaryMon, 1, { focusedMonitor: focused4k, focusConfirmed: true }),
  'moving focus to another monitor after initial reveal does not blank a showing overlay')

// Bounded fallback reveals a configured surface even if monitor scale is missing
// or wl_surface.enter was missed, but never reveals an unconfigured 1x1 surface.
assert(ready(true, true, 1200, 750, screen, null, 1.6, { revealFallbackReady: true }),
  'bounded fallback reveals a fullscreen surface when monitor scale is unavailable')
assert(ready(true, true, 1920, 3200, screen, monitor, 1, { revealFallbackReady: true }),
  'bounded fallback reveals a configured surface if wl_surface.enter was missed')
assert(!ready(true, true, 1, 1, screen, null, 1, { revealFallbackReady: true }),
  'bounded fallback never reveals an unconfigured 1x1 surface')

const syncFallbackBody = /function syncRevealFallback\(\) \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const geomChangedBody = /onGeometryReadyChanged: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const strictFocusChangedBody = /onStrictFocusMatchChanged: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const strictChangedBody = /onStrictReadyChanged: ([^\n]+)/.exec(overlay)[1]
const syncFallback = new Function('window', `with (window) { ${syncFallbackBody} }`)
const runGeomChanged = new Function('window', `with (window) { ${geomChangedBody} }`)
const runStrictFocusChanged = new Function('window', `with (window) { ${strictFocusChangedBody} }`)
const runStrictChanged = new Function('window', `with (window) { ${strictChangedBody} }`)
let timerStarts = 0
let timerStops = 0
const fallbackState = {
  surfaceReady: false,
  geometryReady: false,
  strictFocusMatch: false,
  strictReady: false,
  focusConfirmed: false,
  revealFallbackReady: false,
  revealFallbackTimer: {
    running: false,
    start() { this.running = true; timerStarts++ },
    stop() { this.running = false; timerStops++ },
  },
  syncRevealFallback() { syncFallback(fallbackState) },
}
syncFallback(fallbackState)
assertEqual(timerStarts, 0, 'reveal fallback timer stays idle before surface is configured')
fallbackState.surfaceReady = true
syncFallback(fallbackState)
assertEqual(timerStarts, 1, 'reveal fallback timer starts once surface is configured without full readiness')
// Before geometryReady is true, strictFocusMatch stays false so focusConfirmed never
// latches on an unconfigured surface, and readiness wobbles do not extend the deadline.
fallbackState.strictFocusMatch = strictFocusMatchFn(false, true, focused4k, { focusedMonitor: focused4k })
runStrictFocusChanged(fallbackState)
runStrictChanged(fallbackState)
assert(!fallbackState.focusConfirmed, 'focusConfirmed does not latch before fullscreen geometry and scale match')
assertEqual(timerStarts, 1, 'readiness changes do not restart an already-running fallback timer')
fallbackState.geometryReady = true
fallbackState.revealFallbackReady = true
fallbackState.revealFallbackTimer.running = false
const stopsBeforeGeometryLoss = timerStops
fallbackState.geometryReady = false
runGeomChanged(fallbackState)
assertEqual(fallbackState.revealFallbackReady, false, 'losing fullscreen geometry resets the reveal fallback latch')
assertEqual(timerStarts, 2, 'losing fullscreen geometry starts a fresh reveal fallback wait')
fallbackState.geometryReady = true
fallbackState.strictFocusMatch = strictFocusMatchFn(true, false, focused4k, { focusedMonitor: focused4k })
runStrictFocusChanged(fallbackState)
assert(!fallbackState.focusConfirmed, 'focusConfirmed stays false while the focused monitor scale is mismatched')
fallbackState.strictReady = true
runStrictChanged(fallbackState)
assert(!fallbackState.focusConfirmed, 'strict readiness changes leave focus confirmation to the focus match handler')
assert(timerStops > stopsBeforeGeometryLoss, 'matching geometry and scale stops the reveal fallback timer')
assertEqual(timerStarts, 2, 'matching geometry and scale does not start the reveal fallback timer')
fallbackState.strictFocusMatch = strictFocusMatchFn(true, true, focused4k, { focusedMonitor: focused4k })
runStrictFocusChanged(fallbackState)
assert(fallbackState.focusConfirmed, 'reaching strictFocusMatch latches focusConfirmed for this mapping')
fallbackState.strictFocusMatch = strictFocusMatchFn(true, true, primaryMon, { focusedMonitor: focused4k })
runStrictFocusChanged(fallbackState)
assert(fallbackState.focusConfirmed, 'losing focus after confirmation preserves focusConfirmed for this mapping')
const stopsBeforeHide = timerStops
fallbackState.surfaceReady = false
fallbackState.revealFallbackReady = true
syncFallback(fallbackState)
assertEqual(fallbackState.revealFallbackReady, false, 'hiding or remapping clears the reveal fallback latch')
assert(timerStops > stopsBeforeHide, 'hiding or remapping stops the reveal fallback timer')

const revealBody = /onContentReadyChanged: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const reveal = new Function('window', 'Qt', `with (window) { ${revealBody} }`)
const reveals = []
const revealQt = { callLater(callback) { reveals.push(callback) } }
const content = { contentReady: true, contentRevealed: false, hasRevealed: false, closeRecoveryAttempted: true }
reveal(content, revealQt)
assert(!content.contentRevealed && content.closeRecoveryAttempted,
  'scale and resize notifications finish before content reveals or clears close recovery')
reveals.shift()()
assert(content.contentRevealed && content.hasRevealed && !content.closeRecoveryAttempted,
  'settled content reveals, latches hasRevealed, and clears closeRecoveryAttempted on the next event-loop turn')
content.contentReady = false
reveal(content, revealQt)
assert(!content.contentRevealed && content.hasRevealed, 'losing readiness hides content while remembering this mapping already revealed')
content.contentReady = true
reveal(content, revealQt)
content.contentReady = false
reveal(content, revealQt)
reveals.shift()()
assert(!content.contentRevealed, 'a close or screen loss cancels a pending reveal')

const shownHandler = /onShownChanged: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const scaleHandler = /onDevicePixelRatioChanged: ([^\n]+)/.exec(overlay)[1]
const remapBody = /function remap\(\) \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const closedBody = /onClosed: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const screensChangedBody = /function onScreensChanged\(\) \{([\s\S]*?)\n    \}/.exec(overlay)[1]

let refreshed = 0
let oskRefreshed = 0
const Hyprland = { refreshMonitors() { refreshed++ } }
const Commons = { OskState: { refresh() { oskRefreshed++ } } }
const pending = []
const Qt = { callLater(callback) { pending.push(callback) } }
const runShown = new Function('window', 'Hyprland', 'Commons', `with (window) { ${shownHandler} }`)
const runScale = new Function('shown', 'Hyprland', scaleHandler)
const runRemap = new Function('window', 'Qt', `with (window) { ${remapBody} }`)
const runClosed = new Function('window', `with (window) { ${closedBody} }`)
const runScreensChanged = new Function('window', screensChangedBody)

const win = {
  shown: false,
  visible: false,
  remapping: false,
  closeRecoveryAttempted: false,
  focusConfirmed: true,
  hasLiveScreen: true,
  surfaceReady: false,
  geometryReady: false,
  hasRevealed: true,
  remap() { runRemap(win, Qt) },
  syncOskAttachment() {},
}

runShown(win, Hyprland, Commons)
assertEqual(refreshed, 0, 'closing does not refresh monitor data')
assertEqual(oskRefreshed, 0, 'closing does not refresh OSK inset state')
assert(!win.focusConfirmed && !win.hasRevealed, 'closing clears focusConfirmed and hasRevealed for the next open')
win.shown = true
win.focusConfirmed = true
runShown(win, Hyprland, Commons)
assertEqual(refreshed, 1, 'opening refreshes monitor scales after a live change while closed')
assertEqual(oskRefreshed, 1, 'opening refreshes OSK inset state')
assert(win.focusConfirmed, 'opening preserves focusConfirmed if bindings already confirmed it')
runScale(false, Hyprland)
assertEqual(refreshed, 1, 'scale changes on hidden windows do not refresh monitor data')
const changedScreen = { name: 'eDP-1', width: 960, height: 600 }
assert(!ready(true, true, 960, 600, changedScreen, monitor, 2),
  'a stale monitor scale keeps content transparent after a live scale change')
Hyprland.refreshMonitors = () => { refreshed++; monitor.scale = 2 }
runScale(true, Hyprland)
assertEqual(refreshed, 2, 'a showing window refreshes monitor scales when Qt receives a live change')
assert(ready(true, true, 960, 600, changedScreen, monitor, 2),
  'content reveals once the refreshed monitor scale matches Qt')

// Compositor layer-surface closure (monitor disconnect) remaps once onto a live
// output, resets focusConfirmed, cancels cleanly if hidden before the deferred
// turn, and resets its one-shot guard on screensChanged.
win.shown = true
win.visible = false
win.remapping = false
win.closeRecoveryAttempted = false
win.focusConfirmed = true
win.hasRevealed = true
runClosed(win)
assert(win.remapping && win.closeRecoveryAttempted && !win.focusConfirmed && !win.hasRevealed,
  'compositor close triggers a deferred remap and resets focusConfirmed while showing')
assertEqual(pending.length, 1, 'compositor close schedules one deferred remap')
runClosed(win)
assertEqual(pending.length, 1, 'duplicate compositor close does not loop remaps')
pending.shift()()
assert(!win.remapping, 'deferred remap restores mapping on the next turn')

// Repeated close before reveal stays bounded without a screen change.
runClosed(win)
assertEqual(pending.length, 0, 'repeated close before reveal without a screen change stays bounded')

// Once the remapped surface reveals, a later compositor close without a screen
// change can recover again.
win.contentReady = true
win.contentRevealed = false
reveal(win, revealQt)
reveals.shift()()
assert(!win.closeRecoveryAttempted, 'revealing a recovered mapping re-arms close recovery')
runClosed(win)
assert(win.remapping && win.closeRecoveryAttempted && pending.length === 1,
  'a subsequent compositor close after reveal recovers without requiring screensChanged')
pending.shift()()
assert(!win.remapping, 'second close recovery restores mapping on the next turn')

// A subsequent screensChanged resets the guard and recovers a stranded overlay.
win.visible = false
win.hasLiveScreen = true
runScreensChanged(win)
assert(!win.closeRecoveryAttempted, 'screensChanged resets close recovery guard')
assert(win.remapping && pending.length === 1,
  'screensChanged recovers a showing overlay whose surface was closed while a screen is live')
win.shown = false
runShown(win, Hyprland, Commons)
assert(!win.remapping, 'closing immediately clears remapping')
pending.shift()()
assert(!win.shown && !win.remapping, 'closing before deferred remap does not reopen a hidden overlay')

// Late wl_output bind before reveal: if the surface was configured for a newly
// plugged output before Qt bound it (different size OR equal logical size with
// unconfirmed focus), screensChanged remaps so Qt enters the real output.
win.shown = true
win.visible = true
win.remapping = false
win.surfaceReady = true
win.hasRevealed = false
win.geometryReady = false
win.focusConfirmed = false
runScreensChanged(win)
assert(win.remapping && pending.length === 1,
  'screensChanged remaps an unrevealed overlay whose configured size did not match its screen')
pending.shift()()
assert(!win.remapping, 'late-bind size-mismatch remap completes on the next turn')

win.geometryReady = true
win.focusConfirmed = false
win.hasRevealed = false
runScreensChanged(win)
assert(win.remapping && pending.length === 1,
  'screensChanged remaps an unrevealed equal-logical-size overlay whose screen association was unconfirmed')
pending.shift()()
assert(!win.remapping, 'late-bind equal-size remap completes on the next turn')

// An already-revealed overlay (even if temporarily hidden during a live
// geometry change or revealed via fallback) is not moved by unrelated screens.
win.hasRevealed = true
win.geometryReady = false
win.focusConfirmed = false
runScreensChanged(win)
assert(!win.remapping && pending.length === 0,
  'connecting another screen does not move an overlay that already revealed')

// Moving an open menu to another output drops the old output's layout.
const menuQml = read('shell/plugins/menu/Menu.qml')
const screenHandler = /onTargetScreenChanged: \{([^\n]*)\}/.exec(menuQml)[1]
const changeScreen = new Function('panel', `with (panel) { ${screenHandler} }`)
const menuPanel = { shown: true, cardTop: 945, maxRowsHeight: 510 }
changeScreen(menuPanel)
assertEqual(menuPanel.cardTop, -1, 'moving an open menu off a disconnected output unfreezes its old top edge')
assertEqual(menuPanel.maxRowsHeight, -1, 'moving an open menu drops the old output row-height limit')
assert(menuPanel.shown, 'resetting the layout keeps the menu open')

// Fullscreen overlays open without an additional compositor animation.
const shellRules = read('default/hypr/apps/omarchy-shell.lua')
const noAnim = /namespace = "\^\(([^)]*)\)\$" \}, no_anim = true/.exec(shellRules)
assert(noAnim, 'the shell overlays share one no-animation layer rule')
const unanimated = noAnim ? noAnim[1].split('|') : []
const overlayFiles = fs.readdirSync(path.join(root, 'shell/plugins'), { recursive: true })
  .filter(file => file.endsWith('.qml'))
  .map(file => 'shell/plugins/' + file)
  .filter(file => read(file).includes('OverlayWindow {'))
assert(overlayFiles.length > 0, 'shell plugins use the shared overlay window')
for (const file of overlayFiles) {
  const namespace = /WlrLayershell\.namespace: "([^"]+)"/.exec(read(file))
  assert(namespace && unanimated.includes(namespace[1]), `${file} is exempt from Hyprland's layer animation`)
}

// OSK bottom inset: parses `<height>` and `<height> <output>`, isolates
// multi-monitor overlays to the OSK's output, clamps to 75% of output height,
// masks the reserved bottom strip only on opted-in overlays, and keeps
// Menu/Clipboard/Emojis cards and dismiss areas inside usableHeight.
const oskQml = read('shell/Commons/OskState.qml')
const parseStateBody = /function parseState\(raw\) \{([\s\S]*?)\n  \}/.exec(oskQml)[1]
const parseState = new Function('raw', parseStateBody)
assertDeepEqual(parseState('336'), { height: 336, output: '' },
  'OskState accepts plain integer height')
assertDeepEqual(parseState('336 DSI-1\n'), { height: 336, output: 'DSI-1' },
  'OskState accepts height with Wayland output name')
assertDeepEqual(parseState('336\nDP-2\n'), { height: 336, output: 'DP-2' },
  'OskState accepts newline-separated output name')
assertDeepEqual(parseState('0 DSI-1'), { height: 0, output: '' },
  'OskState treats zero height as inactive')
assertDeepEqual(parseState('-10'), { height: 0, output: '' },
  'OskState rejects negative heights')
assertDeepEqual(parseState('336px'), { height: 0, output: '' },
  'OskState rejects malformed heights')

const insetForScreenBody = /function insetForScreen\(screenName, multiMonitor\) \{([\s\S]*?)\n  \}/.exec(oskQml)[1]
const insetForScreen = new Function('screenName', 'multiMonitor', 'insetState', insetForScreenBody)
assertEqual(insetForScreen('DSI-1', true, parseState('336 DSI-1')), 336,
  'OSK inset applies to its matching output in multi-monitor setups')
assertEqual(insetForScreen('DP-1', true, parseState('336 DSI-1')), 0,
  'OSK inset does not shrink an unrelated external monitor')
assertEqual(insetForScreen('DSI-1', false, parseState('336')), 336,
  'height-only OSK inset applies on single-screen setups')
assertEqual(insetForScreen('DP-1', true, parseState('336')), 0,
  'height-only OSK inset does not shrink monitors when multiple displays are connected')

const liveScreenCountBody = /readonly property int liveScreenCount: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const computeLiveScreenCount = new Function('Quickshell', 'isRealScreen', liveScreenCountBody)
assertEqual(computeLiveScreenCount({ screens: [placeholder, fallbackOutput] }, isRealScreen), 0,
  'liveScreenCount ignores placeholder and FALLBACK screens')
assertEqual(computeLiveScreenCount({ screens: [placeholder, screen] }, isRealScreen), 1,
  'liveScreenCount counts a single real screen')
assertEqual(computeLiveScreenCount({ screens: [screen, { name: 'DP-1', width: 1920, height: 1080 }] }, isRealScreen), 2,
  'liveScreenCount detects multi-monitor setups')

const bottomInsetBody = /readonly property int bottomInset: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const computeBottomInset = new Function('targetScreen', 'liveScreenCount', 'height', 'Commons', bottomInsetBody)
const topInsetBody = /readonly property int topInset: \{([\s\S]*?)\n  \}/.exec(overlay)[1]
const computeTopInset = (targetMonitor, barSource = null, targetScreen = { name: 'DSI-1' }) =>
  new Function('barSource', 'targetScreen', 'targetMonitor', topInsetBody)(barSource, targetScreen, targetMonitor)
const usableHeightExpr = /readonly property int usableHeight: ([^\n]+)/.exec(overlay)[1]
const computeUsableHeight = new Function('height', 'topInset', 'bottomInset', `return ${usableHeightExpr}`)
const oskMock = (raw) => {
  const parsed = parseState(raw)
  return { OskState: { insetForScreen: (name, multi) => insetForScreen(name, multi, parsed) } }
}
assertEqual(computeBottomInset({ name: 'DSI-1' }, 2, 900, oskMock('336 DSI-1')), 336,
  'OverlayWindow applies OSK inset on matching screen')
assertEqual(computeBottomInset({ name: 'DP-1' }, 2, 900, oskMock('336 DSI-1')), 0,
  'OverlayWindow skips OSK inset on non-matching screen')
assertEqual(computeBottomInset(null, 1, 900, oskMock('336')), 0,
  'OverlayWindow applies no OSK inset when targetScreen is null')
assertEqual(computeBottomInset({ name: 'DSI-1' }, 1, 400, oskMock('360')), 300,
  'OverlayWindow clamps OSK inset to 75% of output height')
assertEqual(computeTopInset({ lastIpcObject: { reserved: [0, 30, 0, 336] } }), 30,
  'OverlayWindow reads topInset from monitor reserved[1]')
assertEqual(computeTopInset({ lastIpcObject: { reserved: [0, -5, 0, 0] } }), 0,
  'OverlayWindow clamps negative topInset to zero')
assertEqual(computeTopInset(null), 0, 'OverlayWindow defaults topInset to zero without monitor info')
assertEqual(computeTopInset({ lastIpcObject: {} }), 0, 'OverlayWindow defaults topInset to zero without reserved array')
assertEqual(computeTopInset({ lastIpcObject: { reserved: [0, 0, 0, 0] } }, { barHidden: false, position: 'top', barSizeFor: () => 30 }), 30,
  'OverlayWindow reads live topInset from barSource when a top bar is visible')
assertEqual(computeTopInset({ lastIpcObject: { reserved: [0, 30, 0, 0] } }, { barHidden: true, position: 'top', barSizeFor: () => 30 }), 0,
  'OverlayWindow clears topInset immediately when barSource reports the bar hidden')
assertEqual(computeTopInset({ lastIpcObject: { reserved: [0, 0, 0, 0] } }, { barHidden: false, position: 'left', barSizeFor: () => 32 }), 0,
  'OverlayWindow ignores vertical barSource thickness for topInset')
assertEqual(computeUsableHeight(900, 30, 336), 534, 'usableHeight subtracts topInset and bottomInset from height')
assertEqual(computeUsableHeight(900, 0, 336), 564, 'usableHeight subtracts bottomInset when no top bar is reserved')
assertEqual(computeUsableHeight(300, 30, 400), 0, 'usableHeight never goes negative')

const respectsDefaultExpr = /\n  property bool respectsOskInset: ([^\n]+)/.exec(overlay)[1]
assertEqual(new Function(`return ${respectsDefaultExpr}`)(), false,
  'OverlayWindow defaults respectsOskInset to false so unadapted overlays keep full input')

const maskExpr = /\n  mask: ([^\n]+)/.exec(overlay)[1]
const evalMask = new Function('window', 'usableInputRegion', `return ${maskExpr}`)
const regionBlock = /Region \{\s*id: usableInputRegion\n([\s\S]*?)\n  \}/.exec(overlay)[1]
const regionVal = (prop, win) => {
  const expr = new RegExp(`^\\s*${prop}: ([^\\n]+)`, 'm').exec(regionBlock)[1]
  return new Function('window', `return ${expr}`)(win)
}
const regionObj = { id: 'usableInputRegion' }
assertEqual(evalMask({ respectsOskInset: false, bottomInset: 336 }, regionObj), null,
  'unadapted overlay keeps full input even when an OSK inset is active')
assertEqual(evalMask({ respectsOskInset: true, bottomInset: 0 }, regionObj), null,
  'opted-in overlay keeps full input when no OSK inset is active')
assertEqual(evalMask({ respectsOskInset: true, bottomInset: 336 }, regionObj), regionObj,
  'opted-in overlay applies usableInputRegion when an OSK inset is active')

// Verify OverlayWindow pairs OskState attach/detach and runs reservedTimer only when shown && respectsOskInset.
const syncAttachBody = /function syncOskAttachment\(\) \{([\s\S]*?)\n  \}/.exec(overlay)[1]
let attaches = 0
let detaches = 0
const attachWin = { shown: false, respectsOskInset: false, _oskAttached: false }
const attachCommons = { OskState: { attach() { attaches++ }, detach() { detaches++ } } }
const runSyncAttach = new Function('window', 'Commons', syncAttachBody)
runSyncAttach(attachWin, attachCommons)
assertEqual(attaches, 0, 'hidden overlay does not attach OskState watcher')
attachWin.shown = true
runSyncAttach(attachWin, attachCommons)
assertEqual(attaches, 0, 'unadapted overlay does not attach OskState watcher')
attachWin.respectsOskInset = true
runSyncAttach(attachWin, attachCommons)
runSyncAttach(attachWin, attachCommons)
assertEqual(attaches, 1, 'opted-in showing overlay attaches OskState watcher once')
attachWin.shown = false
runSyncAttach(attachWin, attachCommons)
runSyncAttach(attachWin, attachCommons)
assertEqual(detaches, 1, 'closing overlay detaches OskState watcher once')

const rawEventMatch = /Connections \{\s*target: Hyprland\n\s*function onRawEvent\(event\) \{([\s\S]*?)\n    \}\n  \}/.exec(overlay)
assert(rawEventMatch, 'OverlayWindow refreshes reserved edges on Hyprland events')
let rawRefreshes = 0
const rawHypr = { refreshMonitors() { rawRefreshes++ } }
const runRawEvent = (winState, ev) => new Function('window', 'Hyprland', 'event', rawEventMatch[1])(winState, rawHypr, ev)
runRawEvent({ shown: false, respectsOskInset: true }, { name: 'openlayer' })
runRawEvent({ shown: true, respectsOskInset: false }, { name: 'openlayer' })
runRawEvent({ shown: true, respectsOskInset: true }, { name: 'activewindow' })
assertEqual(rawRefreshes, 0, 'ignores Hyprland events when hidden, unadapted, or unrelated')
runRawEvent({ shown: true, respectsOskInset: true }, { name: 'openlayer' })
runRawEvent({ shown: true, respectsOskInset: true }, { name: 'configreloaded' })
assertEqual(rawRefreshes, 2, 'refreshes monitors on layer/config compositor events while open')

// Verify OskState event-driven dirWatcher and refresh() re-arming with zero polling.
const dirWatcherBlock = /Process \{\n([\s\S]*?)\n  \}/.exec(oskQml)[1]
const dirRunningExpr = /^\s*running: ([^\n]+)/m.exec(dirWatcherBlock)[1]
const evalDirRunning = new Function('root', `return ${dirRunningExpr}`)
assertEqual(evalDirRunning({ activeOverlayCount: 0, runtimeDir: '/run/user/1000' }), false,
  'OskState dirWatcher stays idle when no opted-in overlay is open')
assertEqual(evalDirRunning({ activeOverlayCount: 1, runtimeDir: '/run/user/1000' }), true,
  'OskState dirWatcher runs while an opted-in overlay is open')
assertEqual(evalDirRunning({ activeOverlayCount: 1, runtimeDir: '' }), false,
  'OskState dirWatcher stays idle when XDG_RUNTIME_DIR is unset')

const handlesEventBody = /function handlesDirEvent\(fileName\) \{([\s\S]*?)\n  \}/.exec(oskQml)[1]
const handlesDirEvent = (name) => new Function('root', 'fileName', handlesEventBody)({ insetFileName: 'omarchy-osk-height' }, name)
assertEqual(handlesDirEvent('omarchy-osk-height\n'), true, 'OskState reacts to omarchy-osk-height directory events')
assertEqual(handlesDirEvent('wayland-1'), false, 'OskState ignores unrelated runtime directory events')

const rearmBody = /function _rearmWatcher\(\) \{([\s\S]*?)\n  \}/.exec(oskQml)[1]
const oskRefreshBody = /function refresh\(\) \{([\s\S]*?)\n  \}/.exec(oskQml)[1]
const watchTransitions = []
let readerReloads = 0
let readerLoaded = true
let readerContent = '336 DSI-1'
const mockWatcher = {
  set watchChanges(v) { watchTransitions.push(['watchChanges', v]) },
  reload() { watchTransitions.push(['reload']) },
}
const mockReader = {
  reload() { readerReloads++ },
  get loaded() { return readerLoaded },
  text() { return readerContent },
}
const oskStateCtx = {
  insetFilePath: '/run/user/1000/omarchy-osk-height',
  insetText: '',
  _readFailed: false,
  _rearmWatcher() { new Function('watcher', rearmBody)(mockWatcher) },
}
const runOskRefresh = new Function('ctx', 'reader', `with (ctx) { ${oskRefreshBody} }`)
runOskRefresh(oskStateCtx, mockReader)
assertDeepEqual(watchTransitions, [['watchChanges', false], ['watchChanges', true], ['reload']],
  'OskState re-arms watcher before reading so recreated files are tracked')
assertEqual(readerReloads, 1, 'OskState reloads reader synchronously')
assertEqual(oskStateCtx.insetText, '336 DSI-1', 'OskState updates insetText on successful read')
oskStateCtx._readFailed = true
readerLoaded = false
readerContent = 'stale'
runOskRefresh(oskStateCtx, mockReader)
assertEqual(oskStateCtx.insetText, '', 'OskState clears insetText when the inset file disappears')
const sampleWin = { width: 1440, height: 900, topInset: 30, bottomInset: 336, usableHeight: 534 }
assertDeepEqual(
  {
    x: regionVal('x', sampleWin),
    y: regionVal('y', sampleWin),
    width: regionVal('width', sampleWin),
    height: regionVal('height', sampleWin),
  },
  { x: 0, y: 0, width: 1440, height: 564 },
  'usableInputRegion covers the scrim down to the keyboard while keeping the top bar covered'
)

const testStyle = { gapsOut: 10, space: (n) => n }
const checkPickerOverlay = (file, opts) => {
  const src = read(file)
  const overlayStart = src.indexOf('OverlayWindow {')
  assert(overlayStart >= 0, `${file} renders through OverlayWindow`)
  const overlaySrc = src.slice(overlayStart)
  const headerBlock = overlaySrc.slice(0, overlaySrc.indexOf('Rectangle {'))
  const respectsExpr = /^\s*respectsOskInset: ([^\n]+)/m.exec(headerBlock)
  assert(respectsExpr && new Function(`return ${respectsExpr[1]}`)() === true,
    `${file} opts into OverlayWindow OSK input masking`)
  const dismissBlock = /\n    MouseArea \{([\s\S]*?)\n    \}/.exec(overlaySrc)[1]
  assert(!/anchors\.fill|anchors\.bottom|\bbottom:\s*parent\.bottom/.test(dismissBlock),
    `${file} dismiss MouseArea does not cover the reserved bottom OSK strip`)
  const dismissHeightExpr = /^\s*height: ([^\n]+)/m.exec(dismissBlock)[1]
  const evalDismissHeight = new Function('panel', `return ${dismissHeightExpr}`)
  assertEqual(evalDismissHeight({ height: 900, topInset: 30, bottomInset: 336, usableHeight: 534 }), 564,
    `${file} dismiss MouseArea covers down to height - bottomInset`)
  assertEqual(evalDismissHeight({ height: 300, topInset: 0, bottomInset: 400, usableHeight: 0 }), 0,
    `${file} dismiss MouseArea height never goes negative`)
  if (opts.checkCard) opts.checkCard(src, overlaySrc)
}

checkPickerOverlay('shell/plugins/menu/Menu.qml', {
  checkCard(src, overlaySrc) {
    const oskChangedBody = /onBottomInsetChanged: \{([^\n]*)\}/.exec(overlaySrc)[1]
    const menuState = { cardTop: 180, maxRowsHeight: 400 }
    new Function('panel', `with (panel) { ${oskChangedBody} }`)(menuState)
    assertEqual(menuState.cardTop, -1, 'changing OSK inset unfreezes menu cardTop')
    assertEqual(menuState.maxRowsHeight, -1, 'changing OSK inset unfreezes menu maxRowsHeight')

    const topChangedBody = /onTopInsetChanged: \{([^\n]*)\}/.exec(overlaySrc)[1]
    const menuTopState = { cardTop: 180, maxRowsHeight: 400 }
    new Function('panel', `with (panel) { ${topChangedBody} }`)(menuTopState)
    assertEqual(menuTopState.cardTop, -1, 'changing topInset unfreezes menu cardTop')
    assertEqual(menuTopState.maxRowsHeight, -1, 'changing topInset unfreezes menu maxRowsHeight')

    const topOccExpr = /readonly property int topOccupied: ([^\n]+)/.exec(overlaySrc)[1]
    const botOccExpr = /readonly property int bottomBarOccupied: ([^\n]+)/.exec(overlaySrc)[1]
    const roomExpr = /readonly property int room: ([^\n]+)/.exec(overlaySrc)[1]
    const evalTopOcc = new Function('button', 'bar', 'topInset', 'barThickness', `return ${topOccExpr}`)
    const evalBotOcc = new Function('button', 'bar', 'barThickness', `return ${botOccExpr}`)
    const evalRoom = new Function('height', 'bottomInset', 'topOccupied', 'bottomBarOccupied', 'Style', `return ${roomExpr}`)
    const menuRoom = (height, bottomInset, topInset, button, bar, barThickness) => {
      const topOcc = evalTopOcc(button, bar, topInset, barThickness)
      const botOcc = evalBotOcc(button, bar, barThickness)
      return evalRoom(height, bottomInset, topOcc, botOcc, testStyle)
    }
    assertEqual(menuRoom(900, 336, 30, null, null, 0), 514, 'menu room shrinks to usableHeight minus gaps')
    assertEqual(menuRoom(900, 336, 30, { vertical: false }, { position: 'top' }, 30), 514,
      'menu room does not double-subtract a top bar already accounted for in topInset')
    assertEqual(menuRoom(900, 336, 0, { vertical: false }, { position: 'bottom' }, 32), 512,
      'menu room subtracts a bottom horizontal bar thickness')

    const centeredTopExpr = /readonly property int centeredTop: ([^\n]+)/.exec(overlaySrc)[1]
    const evalCenteredTop = new Function('topInset', 'usableHeight', 'height', 'Style', 'root', `return ${centeredTopExpr}`)
    assertEqual(evalCenteredTop(30, 534, 900, testStyle, { cardHeight: 400 }), 97,
      'menu centers vertically between topInset and keyboard')
    assertEqual(evalCenteredTop(30, 534, 900, testStyle, { cardHeight: 540 }), 40,
      'menu centeredTop stays at least topInset + gapsOut below the top bar')

    const availRowsBody = /function availableRowsHeight\(\) \{([\s\S]*?)\n  \}/.exec(src)[1]
    const evalAvailRows = new Function('panel', 'root', 'Style', availRowsBody)
    const menuRoot = { cardChrome: 80, contentSpacing: 12 }
    assertEqual(evalAvailRows({ cardTop: 100, button: null, height: 900, topInset: 30, bottomInset: 336, usableHeight: 534, room: 514, maxRowsHeight: -1 }, menuRoot, testStyle), 362,
      'menu availableRowsHeight respects height - bottomInset when cardTop is frozen')
    assertEqual(evalAvailRows({ cardTop: 100, button: null, height: 900, topInset: 30, bottomInset: 336, usableHeight: 534, room: 514, maxRowsHeight: 200 }, menuRoot, testStyle), 200,
      'menu availableRowsHeight still honors frozen maxRowsHeight ceiling')

    const besideBtnBody = /function besideButton\(start, size, cardSize, screenSize, minEdge\) \{([\s\S]*?)\n    \}/.exec(overlaySrc)[1]
    const evalBesideButton = new Function('start', 'size', 'cardSize', 'screenSize', 'minEdge', 'Style', 'Util', besideBtnBody)
    const utilMock = { clamp: (v, lo, hi) => Math.max(lo, Math.min(hi, v)) }
    assertEqual(evalBesideButton(10, 32, 400, 564, 40, testStyle, utilMock), 40,
      'besideButton keeps vertical-bar menus below topInset + gapsOut')
    assertEqual(evalBesideButton(500, 32, 400, 564, 40, testStyle, utilMock), 132,
      'besideButton keeps vertical-bar menus above height - bottomInset - gapsOut')

    const besideBarBody = /function besideBar\(edge, cardSize, screenSize\) \{([\s\S]*?)\n    \}/.exec(overlaySrc)[1]
    const evalBesideBar = (barPos, barThickness, topInset, edge, cardSize, screenSize) =>
      new Function('edge', 'cardSize', 'screenSize', 'barThickness', 'topInset', 'Style', 'bar', besideBarBody)(
        edge, cardSize, screenSize, barThickness, topInset, testStyle, { position: barPos }
      )
    assertEqual(evalBesideBar('top', 24, 30, 'top', 400, 564), 40,
      'besideBar clears topInset + gapsOut even when reserved exceeds barThickness')
    assertEqual(evalBesideBar('left', 32, 60, 'left', 300, 360), 42,
      'besideBar never applies topInset horizontally to a left bar')
    assertEqual(evalBesideBar('bottom', 32, 0, 'top', 400, 564), 122,
      'besideBar positions bottom-bar menus above the bottom edge')

    const cardPosBody = /readonly property point cardPosition: \{([\s\S]*?)\n    \}/.exec(overlaySrc)[1]
    const evalCardPos = new Function('button', 'Qt', 'width', 'height', 'topInset', 'bottomInset', 'usableHeight', 'Style', 'card', 'effectiveCardTop', 'besideBar', 'besideButton', cardPosBody)
    const seenArgs = []
    evalCardPos(
      { vertical: true, height: 32, mapToItem: () => ({ x: 0, y: 100 }) },
      { point: (x, y) => ({ x, y }) },
      1440, 900, 30, 336, 534, testStyle, { width: 300, height: 400 }, 97,
      () => 10,
      (_s, _sz, _cs, screenSize, minEdge) => { seenArgs.push([screenSize, minEdge]); return 40 }
    )
    evalCardPos(
      { vertical: false, width: 40, mapToItem: () => ({ x: 20, y: 0 }) },
      { point: (x, y) => ({ x, y }) },
      1440, 900, 30, 336, 534, testStyle, { width: 300, height: 400 }, 97,
      (_e, _cs, screenSize) => { seenArgs.push([screenSize]); return 40 },
      () => 10
    )
    assertDeepEqual(seenArgs, [[564, 40], [564]], 'menu attached cardPosition bounds placement to [topInset + gapsOut, height - bottomInset]')

    const cardBlock = /BorderSurface \{([\s\S]*?)\n      MouseArea \{/.exec(overlaySrc)[1]
    const cardHeightExpr = /^\s*height: ([^\n]+)/m.exec(cardBlock)[1]
    const evalMenuCardHeight = new Function('root', 'panel', 'Style', `return ${cardHeightExpr}`)
    assertEqual(evalMenuCardHeight({ cardHeight: 700 }, { button: null, height: 900, topInset: 30, bottomInset: 336, usableHeight: 534, room: 514, effectiveCardTop: 40 }, testStyle), 514,
      'menu card height stays between top bar and reserved OSK strip')
  }
})

for (const [file, expectedFull] of [
  ['shell/plugins/clipboard/Clipboard.qml', 514],
  ['shell/plugins/emojis/Emojis.qml', 500],
]) {
  checkPickerOverlay(file, {
    checkCard(src, overlaySrc) {
      const cardHeightExpr = /^\s*property int cardHeight: ([^\n]+)/m.exec(src)[1]
      const evalCardHeight = new Function('Style', 'panel', `return ${cardHeightExpr}`)
      assertEqual(evalCardHeight(testStyle, { height: 900, topInset: 30, bottomInset: 336, usableHeight: 534 }), expectedFull,
        `${file} clamps cardHeight against panel.usableHeight`)
      assertEqual(evalCardHeight(testStyle, { height: 900, topInset: 30, bottomInset: 390, usableHeight: 480 }), 460,
        `${file} shrinks cardHeight when usableHeight is smaller than the default card`)
      assertEqual(evalCardHeight(testStyle, { height: 900, topInset: 30, bottomInset: 865, usableHeight: 5 }), 0,
        `${file} never computes a negative cardHeight`)
      const cardBlock = /BorderSurface \{([\s\S]*?)\n      MouseArea \{/.exec(overlaySrc)[1]
      const cardYExpr = /^\s*y: ([^\n]+)/m.exec(cardBlock)[1]
      const evalCardY = new Function('Style', 'panel', 'height', `return ${cardYExpr}`)
      const cardH = evalCardHeight(testStyle, { height: 900, topInset: 30, bottomInset: 336, usableHeight: 534 })
      const cardY = evalCardY(testStyle, { height: 900, topInset: 30, bottomInset: 336, usableHeight: 534 }, cardH)
      assert(cardY >= 30 + testStyle.gapsOut && cardY + cardH <= 564 - testStyle.gapsOut,
        `${file} centers card strictly within [topInset, height - bottomInset] (y=${cardY}, h=${cardH})`)
    }
  })
}

checkPickerOverlay('shell/plugins/dock/AppGrid.qml', {
  checkCard(src, overlaySrc) {
    const vMarginExpr = /^\s*readonly property int verticalMargin: ([^\n]+)/m.exec(src)[1]
    const evalVMargin = new Function('panel', 'Style', 'screenMargin', `return ${vMarginExpr}`)
    assertEqual(evalVMargin({ bottomInset: 0 }, testStyle, 40), 40, 'AppGrid keeps screenMargin when OSK is closed')
    assertEqual(evalVMargin({ bottomInset: 336 }, testStyle, 40), 10, 'AppGrid uses gapsOut when OSK is open')

    const cardHeightExpr = /^\s*readonly property int cardHeight: ([^\n]+)/m.exec(src)[1]
    const evalCardHeight = new Function('panel', 'verticalMargin', 'inset', 'headerHeight', 'headerSpacing', 'visibleRows', 'cellHeight', `return ${cardHeightExpr}`)
    assertEqual(evalCardHeight({ usableHeight: 534 }, 10, 20, 36, 16, 4, 150), 514,
      'AppGrid clamps cardHeight to usableHeight minus margins')
    assertEqual(evalCardHeight({ usableHeight: 10 }, 10, 20, 36, 16, 4, 150), 0,
      'AppGrid never computes a negative cardHeight')

    const cardBlock = /BorderSurface \{([\s\S]*?)\n      MouseArea \{/.exec(overlaySrc)[1]
    const cardYExpr = /^\s*y: ([^\n]+)/m.exec(cardBlock)[1]
    const evalCardY = new Function('panel', 'root', 'height', `return ${cardYExpr}`)
    const cardY = evalCardY({ topInset: 30, usableHeight: 534 }, { verticalMargin: 10 }, 514)
    assertEqual(cardY, 40, 'AppGrid keeps card top at or below topInset + verticalMargin')
    const centeredY = evalCardY({ topInset: 30, usableHeight: 534 }, { verticalMargin: 10 }, 400)
    assertEqual(centeredY, 97, 'AppGrid centers card vertically between top bar and keyboard')

    const popupStart = overlaySrc.indexOf('objectName: "appGridMenu"')
    assert(popupStart >= 0, 'AppGrid defines appGridMenu popup')
    const popupBlock = overlaySrc.slice(popupStart, overlaySrc.indexOf('MouseArea {', popupStart))
    const popupYExpr = /^\s*y: ([^\n]+)/m.exec(popupBlock)[1]
    const evalPopupY = new Function('panel', 'root', 'Style', 'height', `return ${popupYExpr}`)
    assertEqual(evalPopupY({ height: 900, topInset: 30, bottomInset: 336 }, { menuPoint: { y: 530 } }, testStyle, 120), 434,
      'appGridMenu popup clamps above the reserved OSK strip so lower actions stay clickable')
    assertEqual(evalPopupY({ height: 900, topInset: 30, bottomInset: 336 }, { menuPoint: { y: 10 } }, testStyle, 120), 40,
      'appGridMenu popup clamps below topInset + gapsOut')
    assertEqual(evalPopupY({ height: 900, topInset: 30, bottomInset: 0 }, { menuPoint: { y: 200 } }, testStyle, 120), 200,
      'appGridMenu popup stays at pointer y when clear of top bar and OSK')
  }
})
JS
