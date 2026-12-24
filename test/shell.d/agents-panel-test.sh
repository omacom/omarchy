#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const panelSource = fs.readFileSync(root + '/shell/plugins/agents/Panel.qml', 'utf8')

const signInFunctions = ['supportsSignIn', 'signedOut', 'needsSignIn', 'usageNote'].map(name => {
  const match = panelSource.match(new RegExp('function ' + name + '\\([^]*?\\n  \\}'))
  return match ? match[0] : ''
}).join('\n')
const signIn = new Function('signInProviders', 'helpDisplayText', 'statusDisplayText', signInFunctions + '\nreturn {needsSignIn, signedOut, usageNote}')(
  [{providerId: 'claude'}, {providerId: 'codex'}, {providerId: 'grok'}], text => text, status => status
)
for (const id of ['claude', 'codex', 'grok']) {
  assert(signIn.needsSignIn({providerId: id, usageStatusText: 'Sign-in expired'}), id + ' keeps its sign-in link')
  assertEqual(signIn.usageNote({providerId: id, usageStatusText: 'Sign-in expired'}), '', id + ' offers its sign-in link instead of a note')
}
assert(signIn.needsSignIn({usageStatusText: 'Sign-in expired'}), 'account rows keep their sign-in link')
for (const status of ['Sign-in expired', 'Waiting for auth']) {
  assert(!signIn.needsSignIn({providerId: 'agy', usageStatusText: status}), 'an agent the panel cannot sign in gets no link for ' + status)
  assert(signIn.signedOut({providerId: 'agy', usageStatusText: status}), 'an agent the panel cannot sign in still counts as signed out for ' + status)
  assertEqual(signIn.usageNote({providerId: 'agy', usageStatusText: status}), status, 'an agent the panel cannot sign in still notes ' + status)
}
assertEqual(signIn.usageNote({providerId: 'grok', usageStatusText: 'Limits paused', authHelpText: 'Start Grok to refresh it.'}),
  'Start Grok to refresh it.', 'paused limits stay on show with a note saying how to refresh them')
assertEqual(signIn.usageNote({providerId: 'grok', usageStatusText: ''}), '', 'current limits carry no note')
assertEqual(signIn.usageNote({providerId: 'grok', usageStatusText: '', limitsStale: true, authHelpText: "Couldn't reach Grok's usage endpoint."}),
  "Couldn't reach Grok's usage endpoint.", 'a failed refresh that kept its limits still says why')
assertEqual(signIn.usageNote({usageStatusText: '', stale: true, authHelpText: 'Endpoint returned 500.'}),
  'Endpoint returned 500.', 'an account whose refresh failed still says why')

// Local history alone feeds the summary; a section needs a subscription to show.
const mainSource = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const subscribed = new Function(mainSource.match(/function providerHasSubscription\([^]*?\n  \}/)[0] + '\nreturn providerHasSubscription')()
const historyOnly = { limits: [], accounts: [], balance: null, tierLabel: '', totalPrompts: 1 }
assertEqual(subscribed(historyOnly), false, 'an agent with only local history gets no section')
assertEqual(subscribed({ ...historyOnly, tierLabel: 'X Premium+' }), true, 'a plan earns a section before its limits arrive')
assertEqual(subscribed({ ...historyOnly, limits: [{ label: 'Weekly', percent: 0.04 }] }), true, 'kept limits earn a section')
assertEqual(subscribed({ ...historyOnly, spend: { amount: 1.25, days: [] } }), true, 'spend alone earns a section')

// A reworded collector line would silently fall back to English, so every
// fixed help line the collectors cache must still be one the panel maps.
for (const name of ['claude', 'codex', 'grok', 'fireworks']) {
  const collector = fs.readFileSync(root + '/bin/omarchy-agent-usage-' + name, 'utf8')
  const help = collector.match(/^AUTH_HELP = "([^"]+)"$/m)
  assert(help && panelSource.includes('case ' + JSON.stringify(help[1]) + ':'), name + ' auth help is translated in the panel')
}
JS

# The panel reads a window out of a label, and that guess cannot survive a
# model name — "Opus 5 (1M context)" parses as a one-minute window. A collector
# that states the title outright is taken at its word.
run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/agents/Panel.qml', 'utf8')
const panelRoot = { nowMs: Date.now() }
const start = source.indexOf('function windowIsLong')
const end = source.indexOf('function resetMsFor')
assert(start > 0 && end > start, 'agents panel exposes its limit-window helpers')
eval(source.slice(start, end).replaceAll('root.nowMs', 'panelRoot.nowMs'))

assertDeepEqual(
  limitWindows({ limits: [
    { label: 'Session (5-hour)', percent: 0.78, resetsAt: '' },
    { label: 'Opus 5 (1M context) Weekly', title: 'Opus 5 (1M context) Weekly', percent: 0.42, resetsAt: '' }
  ] }),
  [
    { title: 'Session', percent: 0.78, resetAt: '' },
    { title: 'Opus 5 (1M context) Weekly', percent: 0.42, resetAt: '' }
  ],
  'agents panel titles a limit off the collector when it states one'
)

assertDeepEqual(
  limitWindows({ limits: [{ label: 'Weekly (7-day)', percent: 0.12, resetsAt: '' }] }),
  [{ title: 'Weekly', percent: 0.12, resetAt: '' }],
  'agents panel still reads a window out of a label that carries no title'
)

const resetAt = new Date(panelRoot.nowMs + 1000).toISOString()
const measured = { limits: [{ label: 'Session (5-hour)', percent: 0.78, resetsAt: resetAt }] }
assertEqual(limitWindows(measured)[0].percent, 0.78, 'usage remains until the reset time')
panelRoot.nowMs += 1000
assertDeepEqual(limitWindows(measured), [{ title: 'Session', percent: 0, resetAt: '' }], 'usage resets at the deadline while the panel stays open')
assertEqual(measured.limits[0].percent, 0.78, 'display reset leaves the measured record intact')

// A model's weekly allowance rides under the Weekly row; one whose window has
// no row of its own keeps a row.
assertDeepEqual(
  displayWindows({ limits: [
    { label: 'Session (5-hour)', percent: 0.94, resetsAt: '' },
    { label: 'Weekly (7-day)', percent: 0.25, resetsAt: 'w' },
    { label: 'Fable Weekly', title: 'Fable Weekly', percent: 0.09, resetsAt: 'w' },
    { label: 'Opus Monthly', title: 'Opus Monthly', percent: 0.5, resetsAt: '' }
  ] }),
  [
    { title: 'Session', percent: 0.94, resetAt: '', scoped: [] },
    { title: 'Weekly', percent: 0.25, resetAt: 'w', scoped: [{ title: 'Fable', percent: 0.09, resetAt: 'w' }] },
    { title: 'Opus Monthly', percent: 0.5, resetAt: '', scoped: [] }
  ],
  'agents panel shows a model-scoped window under the window it runs on'
)

// A spent model allowance leaves the plan usable, so it never decides how
// much room is left; a row that is the only one for its window still does.
assertDeepEqual(
  bindingWindow({ limits: [
    { label: 'Session (5-hour)', title: 'Session', percent: 0.11, resetsAt: '' },
    { label: 'Weekly (7-day)', title: 'Weekly', percent: 0.6, resetsAt: '' },
    { label: 'Claude/GPT Weekly', title: 'Claude/GPT Weekly', percent: 1, resetsAt: '' }
  ] }),
  { title: 'Weekly', percent: 0.6, resetAt: '', scoped: [{ title: 'Claude/GPT', percent: 1, resetAt: '' }] },
  'agents panel judges room by the rows, not a model-scoped allowance under one'
)
assertEqual(
  bindingWindow({ limits: [
    { label: 'Session (5-hour)', percent: 0.2, resetsAt: '' },
    { label: 'Opus Monthly', title: 'Opus Monthly', percent: 0.95, resetsAt: '' }
  ] }).title,
  'Opus Monthly',
  'agents panel still judges by a model-scoped window that is a row of its own'
)
JS

# The saved order keeps agents where they were put, including ones hidden now.
run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const functions = ['accountLines', 'lineId', 'orderedProviders', 'moveProvider'].map(name => source.match(new RegExp('function ' + name + '\\([^]*?\\n  \\}'))[0]).join('\n')
let providerOrder = ['codex', 'kimi', 'claude', 'hidden']
let panelProviders = [{providerId: 'claude'}, {providerId: 'codex'}, {providerId: 'kimi'}, {providerId: 'grok'}]
let saved = ''
const orderFile = {setText: text => { saved = text }}
eval(functions)
const split = accountLines([{
  providerId: 'claude', accountName: 'main@example.com',
  accounts: [{id: 'main', email: 'main@example.com', plan: 'Max 20x'}, {id: 'side', email: '', plan: 'Pro'}]
}])
assertDeepEqual(split.map(p => p.accountName), ['main@example.com', ''], 'each split account line carries only its own email')
panelProviders = orderedProviders(panelProviders)
assertDeepEqual(panelProviders.map(p => p.providerId), ['codex', 'kimi', 'claude', 'grok'], 'saved order keeps its agents in place and puts new ones last')
moveProvider('grok', 0)
assertDeepEqual(JSON.parse(saved), ['grok', 'codex', 'kimi', 'claude', 'hidden'], 'moving an agent saves the order and retains hidden ids')


// Each account is a line of its own: its lines take the place saved for the
// agent until one is moved, and then that line moves alone.
providerOrder = ['codex', 'claude']
panelProviders = orderedProviders([{providerId: 'claude', lineId: 'claude/main'}, {providerId: 'claude', lineId: 'claude/work'}, {providerId: 'codex'}])
assertDeepEqual(panelProviders.map(lineId), ['codex', 'claude/main', 'claude/work'], 'account lines keep the place saved for their agent')
moveProvider('claude/work', 0)
assertDeepEqual(JSON.parse(saved).slice(0, 3), ['claude/work', 'codex', 'claude/main'], 'an account line moves on its own')
JS

# Exercise the panel's drag lifecycle with Elsewhen's real variable-height math.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const source = fs.readFileSync(root + '/shell/plugins/agents/Panel.qml', 'utf8')
const Reorder = {}
vm.runInNewContext(fs.readFileSync(root + '/shell/plugins/panels/elsewhen/Model.js', 'utf8').replace(/^\.pragma.*$/mg, ''), Reorder)
const state = {
  dragIndex: 0, dragTarget: 0, dragOffset: 0, dragPressY: 100,
  rowPitches: [80, 140, 60], providers: [{providerId: 'codex'}, {providerId: 'kimi'}, {providerId: 'claude'}],
  dragProviderId: 'codex', dragProviders: [], settling: false, accountLineCount: 3,
  clamp: (v, lo, hi) => Math.max(lo, Math.min(hi, v))
}
let writes = []
const dropAnimation = {stop() {}, restart() {}}
const usage = {moveProvider: (id, to) => writes.push([id, to])}
const Style = {duration: () => 0}
const Qt = {callLater() {}}
for (const name of ['dragProviderOver', 'resetProviderDrag', 'finishProviderDrag', 'settleProviderDrag', 'groupFirst', 'groupLast']) {
  const fn = source.match(new RegExp('function ' + name + '\\([^]*?\\n  \\}'))[0]
  state[name] = new Function('Reorder', 'dropAnimation', 'usage', 'Style', 'Qt', 'with (this) { return (' + fn + ').apply(this, arguments[5]) }')
    .bind(state, Reorder, dropAnimation, usage, Style, Qt)
  const bound = state[name]
  state[name] = (...args) => bound(args)
}
state.dragProviderOver(290)
assertEqual(state.dragTarget, 2, 'mixed heights determine the downward target')
assertDeepEqual([0, 1, 2].map(i => Reorder.rowShift(i, 0, 2, state.dragOffset, 80)), [190, -80, -80], 'passed sections shift up by the dragged pitch')
state.settleProviderDrag(false)
assertDeepEqual(writes, [['codex', 2]], 'reduced motion still commits the drop')
assertEqual(state.dragIndex, -1, 'commit clears translations')
Object.assign(state, {dragIndex: 2, dragTarget: 0, dragProviderId: 'claude', dragOffset: -200, settling: false})
assertEqual(Reorder.dropOffset(2, 0, 60, state.rowPitches), -220, 'upward drop sums the passed pitches')
assertDeepEqual([0, 1, 2].map(i => Reorder.rowShift(i, 2, 0, -200, 60)), [60, 60, -200], 'passed sections shift down by the dragged pitch')
state.settleProviderDrag(true)
assertEqual(writes.length, 1, 'cancel saves no order')
assertDeepEqual([0, 1, 2].map(i => Reorder.rowShift(i, state.dragIndex, state.dragTarget, state.dragOffset, 60)), [0, 0, 0], 'cancel clears every offset')
Object.assign(state, {dragIndex: 0, dragTarget: 0, dragProviderId: 'codex', dragOffset: 0, settling: false, accountLineCount: 2})
state.dragProviderOver(290)
assertEqual(state.dragTarget, 1, 'a subscription dragged past the last one stays among the subscriptions')
state.resetProviderDrag()
JS


# Local coding models: a line for each set up here in any state, or set up
# from the panel, and each a paired, online machine runs; never a media model.
run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/agents/Panel.qml', 'utf8')
const fn = name => source.match(new RegExp('function ' + name + '\\([^]*?\\n  \\}'))[0]
const build = new Function(fn('buildLocalModelLines') + '\nreturn buildLocalModelLines')()
const targets = (models, setups, network) => build(models, setups, network, []).map(line => line.localModel.target)
assertDeepEqual(targets({
  q: { recipe: 'q', kind: 'text', unit: 'inactive' },
  f: { recipe: 'f', kind: 'text', unit: 'failed' },
  pic: { recipe: 'pic', kind: 'image', unit: 'active' }
}, [{ recipe: 'n', kind: 'text', unit: 'installing' }, { recipe: 'q', kind: 'text', unit: 'installing' }], {
  'box/d': { recipe: 'd', host: 'box', kind: 'text', unit: 'active', paired: true, offline: '' },
  'box/s': { recipe: 's', host: 'box', kind: 'text', unit: 'inactive', paired: true, offline: '' },
  'box/u': { recipe: 'u', host: 'box', kind: 'text', unit: 'active', paired: false, offline: '' },
  'away/a': { recipe: 'a', host: 'away', kind: 'text', unit: 'active', paired: true, offline: 'offline' }
}), ['q', 'f', 'n', 'box/d'], 'every coding model here and each setup gets a line, a paired machine\'s only while it runs there')

const builtWithBest = build(
  { n: { recipe: 'n', kind: 'text', unit: 'inactive' }, q: { recipe: 'q', kind: 'text', unit: 'inactive' } },
  [],
  { 'box/n': { recipe: 'n', host: 'box', kind: 'text', unit: 'active', paired: true, offline: '' } },
  [{ id: 'n', best: true }, { id: 'q', best: false }]
)
assertDeepEqual(builtWithBest.map(line => [line.localModel.target, line.localModel.best]),
  [['n', true], ['q', false], ['box/n', false]],
  'local model lines carry best from this machine\'s catalog and never for a network model')

const offerRecommended = new Function(fn('offerRecommended') + '\nreturn offerRecommended')()
assertEqual(offerRecommended({ host: '', best: true }, 2), true, 'the best model gets the recommended pill when multiple local models are offered')
assertEqual(offerRecommended({ host: '', best: true }, 1), false, 'a single offered local model gets no recommended pill')
assertEqual(offerRecommended({ host: '', best: false }, 2), false, 'a non-best model gets no recommended pill')
assertEqual(offerRecommended({ host: 'spark', best: true }, 2), false, 'a network model never gets the recommended pill')
assertEqual(offerRecommended({ host: '', best: true, link: { state: 'available' } }, 2), false, 'a cabled Spark link offer never gets the recommended pill')

const sortLocalOffers = new Function(fn('sortLocalOffers') + '\nreturn sortLocalOffers')()
assertDeepEqual(
  sortLocalOffers([
    { target: 'qwen', best: false },
    { target: 'other', best: false },
    { target: 'nemotron', best: true }
  ]).map(o => o.target),
  ['nemotron', 'qwen', 'other'],
  'the recommended model sorts at the top even when another model is already installed'
)

const localMeter = new Function('Commons', 'nowMs', 'downloadRate', fn('phaseProgress') + fn('expectedLoadSeconds') + fn('expectedStopSeconds') + fn('localMeter') + '\nreturn localMeter')(
  { I18n: { t: key => key } },
  10000,
  rate => rate > 0 ? Math.round(rate / 1e6) + ' MB/s' : ''
)
assertDeepEqual(
  localMeter({ unit: 'installing', install: { phase: 'downloading', done_bytes: 20e9, total_bytes: 40e9, rate_bytes_s: 84e6 } }, false),
  { title: '', value: 0.5, rate: '84 MB/s', downloading: true },
  'a downloading model shows a titleless progress bar with speed and marks downloading'
)
assertEqual(
  localMeter({ unit: 'installing', install: { phase: 'dependencies' } }, false).downloading,
  undefined,
  'dependency installation keeps its titled meter'
)

const localActions = new Function(fn('localActions') + '\nreturn localActions')()
assertDeepEqual(localActions({ recipe: 'm', unit: 'active' }, true), ['share', 'toggle'], 'a running model can be shared and stopped')
assertDeepEqual(localActions({ recipe: 'm', unit: 'active' }, false), ['toggle'], 'without Tailscale set up, sharing is not offered')
assertDeepEqual(localActions({ recipe: 'm', unit: 'active', shared: true }, false), ['share', 'toggle'], 'a running shared model can always stop sharing')
assertDeepEqual(localActions({ recipe: 'm', unit: 'inactive', shared: true }, true), ['toggle'], 'a stopped model is not offered for sharing')
assertDeepEqual(localActions({ recipe: 'm', unit: 'installing' }, true), [], 'a model being set up offers nothing yet')
const stale = { image: true, weights: false, settings: false }
assertDeepEqual(localActions({ recipe: 'm', unit: 'active', update: stale }, true), ['update', 'share', 'toggle'], 'a model the catalog has moved on from offers its update')
assertDeepEqual(localActions({ recipe: 'm', unit: 'activating', update: stale }, true), ['toggle'], 'a model that is loading does not offer its update')
assertDeepEqual(localActions({ recipe: 'm', unit: 'inactive', update: stale, updating: true }, true), ['toggle'], 'a model being updated does not offer its update again')

const updateTip = new Function('Commons', fn('updateTip') + '\nreturn updateTip')({ I18n: { t: (key) => ({ arg: (value) => key + ' ' + value, toString: () => key }), formatNumber: (value, decimals) => value.toFixed(decimals) } })
assertEqual(String(updateTip({ update: Object.assign({ download_bytes: 601000000 }, stale) })), 'localModels.updateDownloadGb 0.6', 'an update says how much it downloads')
assertEqual(String(updateTip({ update: Object.assign({ download_bytes: 42000000 }, stale) })), 'localModels.updateDownloadMb 42', 'a small update is sized in megabytes')
assertEqual(String(updateTip({ update: Object.assign({ download_bytes: null }, stale) })), 'localModels.update', 'an update not sized yet names no size')

// Opening a failure's logs dismisses it once printed; a setup that failed
// before its download has only what it printed.
const showLocalLogs = new Function('Util', 'root', fn('showLocalLogs') + '\nreturn showLocalLogs')
const runs = []
const logs = showLocalLogs({ shellQuote: text => "'" + text + "'", execArgv: argv => runs.push(argv[1]) }, { close() {} })
logs({ recipe: 'm', unit: 'failed', error: 'Stopped unexpectedly' })
logs({ recipe: 'n', unit: 'installing', panelSetup: true, output: 'refused' })
assertDeepEqual(runs, ["omarchy-models logs 'm'; logs=$?; omarchy-models dismiss 'm' >/dev/null 2>&1; (exit $logs)", "printf %s 'refused'; false"],
  'a model\'s logs print its failure before it is dismissed, and a failed setup prints what it said')

// A start that runs long keeps creeping, and an update's bar runs one way:
// its turn, its download, then the old model stopping and the new one loading.
const progress = new Function(['phaseProgress', 'expectedLoadSeconds', 'expectedStopSeconds', 'updateProgress'].map(fn).join('\n') + '\nreturn { phaseProgress, updateProgress }')()
assertEqual(progress.phaseProgress(10, 10), 0.9, 'a start reaches 90% at the time the last one took')
assert(progress.phaseProgress(20, 10) > progress.phaseProgress(15, 10) && progress.phaseProgress(1000, 10) < 0.99, 'a start that runs long keeps creeping, never filling')
const now = 100000
const update = model => progress.updateProgress(Object.assign({ updating: true }, model), now - 5000, now)
const waiting = update({ unit: 'active', update_progress: { phase: 'waiting' } })
const half = update({ unit: 'active', update_progress: { phase: 'downloading', done_bytes: 5, total_bytes: 10 } })
const fetched = update({ unit: 'active', update_progress: { phase: 'downloading', done_bytes: 10, total_bytes: 10 } })
const stopping = update({ unit: 'deactivating', since_ms: now - 1000, expected_stop_seconds: 2 })
const loading = update({ unit: 'activating', since_ms: now - 30000, expected_load_seconds: 60 })
assert(waiting > 0 && waiting < half && half < fetched && fetched <= stopping && stopping < loading && loading < 1, 'an update fills one way through its phases', [waiting, half, fetched, stopping, loading])

// A CLI package install fills one way too: gentle creep before the first byte,
// then real download bytes, verification, and extraction/hooks, with stage titles.
const cliProgress = new Function('Commons', 'clamp', ['phaseProgress', 'cliInstallProgress', 'cliInstallTitle'].map(fn).join('\n') + '\nreturn { cliInstallProgress, cliInstallTitle }')(
  { I18n: { t: key => key } },
  (v, lo, hi) => Math.max(lo, Math.min(hi, v))
)
const cliStart = cliProgress.cliInstallProgress('', 0, 0, now, now)
const cliCreep = cliProgress.cliInstallProgress('', 0, 0, now - 4000, now)
const cliDlHalf = cliProgress.cliInstallProgress('downloading', 50, 100, now - 5000, now)
const cliDlDone = cliProgress.cliInstallProgress('downloading', 100, 100, now - 8000, now)
const cliVerify = cliProgress.cliInstallProgress('verifying', 50, 100, now - 9000, now)
const cliExtract = cliProgress.cliInstallProgress('installing', 50, 100, now - 11000, now)
const cliHooks = cliProgress.cliInstallProgress('installing', 98, 100, now - 12000, now)
assert(cliStart > 0 && cliStart < cliCreep && cliCreep < cliDlHalf && cliDlHalf < cliDlDone && cliDlDone < cliVerify && cliVerify < cliExtract && cliExtract < cliHooks && cliHooks < 1,
  'a CLI install fills one way across its stages', [cliStart, cliCreep, cliDlHalf, cliDlDone, cliVerify, cliExtract, cliHooks])
assertDeepEqual(
  ['', 'downloading', 'verifying', 'installing'].map(cliProgress.cliInstallTitle),
  ['agents.installingMeter', 'agents.downloadingMeter', 'agents.verifyingMeter', 'agents.installingMeter'],
  'a CLI install labels each stage'
)

// A model the memory free can't start is held back: one set up when the
// engine says so, a recipe when it needs more than is free.
const short = new Function('settingUpLocal', 'localModelsService', fn('localSettingUp') + fn('memoryShort') + '\nreturn memoryShort')('', { memoryFreeGib: 18 })
assertDeepEqual(short('q', 42, { unit: 'inactive', fits: false }), { needs: 42, free: 18 }, 'a stopped model the engine says won\'t fit is short')
assertEqual(short('q', 42, { unit: 'inactive', fits: true }), null, 'a stopped model the engine says fits can start')
assertEqual(short('q', 42, { unit: 'active', fits: false }), null, 'a running model is never short')
assertDeepEqual(short('r', 42, null), { needs: 42, free: 18 }, 'a recipe needing more than is free can\'t be set up')
assertEqual(short('r', 8, null), null, 'a recipe that fits can be set up')
assertEqual(short('r', 42, { unit: 'installing' }), null, 'one already being set up goes on')
const ownOffersBody = source.match(/readonly property var ownModelOffers: \{([\s\S]*?)\n  \}/)[1]
const evalOffers = (localRecipes, memoryFreeGib) => new Function(
  'localModelLines', 'usage', 'settingUpLocal', 'localModelsService', 'Commons',
  fn('localSettingUp') + fn('localModelState') + fn('memoryShort') + fn('sortLocalOffers') + '\n' + ownOffersBody
)(
  [],
  { localModelAdded: () => true },
  '',
  { memoryFreeGib, localRecipes, networkModels: {}, localModel: {} },
  { I18n: { t: k => k } }
)
const discreteOffers = evalOffers([
  { id: 'inkling-cuda', name: 'Inkling 2 Mini', kind: 'text', available: true, memory_gib: 23.3, ram_gib: 4, best: true },
  { id: 'big-unified', name: 'Big Unified', kind: 'text', available: true, memory_gib: 41 }
], 12)
assertEqual(discreteOffers[0].shortfall, null, 'a discrete-GPU recipe checks host ram_gib against free RAM')
assertEqual(discreteOffers[0].facts.memory_gib, 23.3, 'a discrete-GPU offer keeps VRAM memory_gib for display')
assertDeepEqual(discreteOffers[1].shortfall, { needs: 41, free: 12 }, 'a recipe without ram_gib falls back to memory_gib')
const unavailable = new Function(fn('showLocalModelUnavailable') + '\nreturn showLocalModelUnavailable')()
const tooBig = { kind: 'text', available: false }
assertEqual(unavailable(0, [tooBig, { kind: 'image', available: true }], {}), true, 'an image recipe does not satisfy the local agent picker')
assertEqual(unavailable(0, [{ kind: 'image', available: true }], {}), true, 'an image-only catalog has no local text models')
assertEqual(unavailable(0, [], {}), true, 'an empty loaded catalog has no local text models')
assertEqual(unavailable(0, null, {}), false, 'a catalog still loading does not imply incompatibility')
assertEqual(unavailable(0, [tooBig, { kind: 'text', available: true }], {}), false, 'an available recipe already added does not imply incompatibility')
assertEqual(unavailable(1, [tooBig], {}), false, 'an existing local setup takes the place of the incompatibility message')
assertEqual(unavailable(0, [tooBig], { old: { kind: 'text', fits: true, unit: 'inactive' } }), false,
  'an installed local model that can still start takes precedence over the latest catalog')
const builtDiscrete = build(
  { d: { recipe: 'd', kind: 'text', unit: 'inactive' } },
  [],
  {},
  [{ id: 'd', memory_gib: 23.3, ram_gib: 4, best: true }]
)
assertDeepEqual([builtDiscrete[0].localModel.memory_gib, builtDiscrete[0].localModel.ram_gib], [23.3, 4], 'local model lines carry both memory_gib and ram_gib')

// Up and Down land on a line's last stop: its preferred launch button (GUI or
// terminal), or for a model that isn't running yet, Play rather than its mark.
const lineStop = (launches, actions, prefersGui = false) =>
  new Function('providers', 'prefersGui', 'launches', 'localLineActions', fn('lineStop') + '\nreturn lineStop')(
    [{}], () => prefersGui, () => launches, () => actions
  )(0)
assertEqual(lineStop(true, [], true), 'providerDesktop', 'a GUI-preferred agent lands on its desktop app button')
assertEqual(lineStop(true, ['share', 'toggle'], false), 'providerLaunch', 'a running model lands on its terminal button')
assertEqual(lineStop(false, ['update', 'toggle'], false), 'localToggle', 'a stopped model lands on its play button')
assertEqual(lineStop(false, [], false), 'provider', 'a line with nothing to press lands on its mark')

// At rest each launchable line shows its preferred button (desktop app or
// terminal) and reveals the other mode on hover/focus.
const sectionLaunchVisibleExpr = source.match(/id: sectionLaunch\b[\s\S]*?visible: ([^\n]+)/)[1]
const sectionLaunchVisible = (canLaunch, engaged, prefersGui) =>
  new Function('root', 'section', 'return (' + sectionLaunchVisibleExpr + ')')(
    { launches: () => canLaunch }, { provider: {}, engaged, prefersGui }
  )
const sectionDesktopVisibleExpr = source.match(/id: sectionDesktop\b[\s\S]*?visible: ([^\n]+)/)[1]
const sectionDesktopVisible = (entry, engaged, prefersGui) =>
  new Function('entry', 'section', 'return (' + sectionDesktopVisibleExpr + ')')(
    entry, { provider: {}, engaged, prefersGui }
  )
assertEqual(sectionLaunchVisible(true, false, false), true, 'a CLI-preferred agent keeps its terminal launcher visible at rest')
assertEqual(sectionLaunchVisible(true, false, true), false, 'a GUI-preferred agent hides its terminal launcher at rest')
assertEqual(sectionLaunchVisible(true, true, true), true, 'a GUI-preferred agent reveals its terminal launcher when engaged')
assertEqual(sectionLaunchVisible(false, false, false), false, 'a non-launchable agent hides its terminal launcher')
assertEqual(sectionDesktopVisible({ name: 'Claude' }, false, true), true, 'a GUI-preferred agent keeps its desktop launcher visible at rest')
assertEqual(sectionDesktopVisible({ name: 'Claude' }, false, false), false, 'a CLI-preferred agent hides its desktop launcher at rest')
assertEqual(sectionDesktopVisible({ name: 'Claude' }, true, false), true, 'a CLI-preferred agent reveals its desktop launcher when engaged')
assertEqual(sectionDesktopVisible(null, true, true), false, 'an agent without a desktop app hides its desktop launcher')

// A coding model set up on this machine always gets a line on the panel,
// even when set up from the CLI and absent from local-models.json; paired
// machine models still wait to be added (unless pinned as the local default).
const mainSource = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const localModelAddedFn = mainSource.match(/function localModelAdded\([^]*?\n  \}/)[0]
const isAdded = (addedLocalModels, defaultAgent, localDefaultTarget) =>
  new Function('addedLocalModels', 'defaultAgent', 'localDefaultTarget', localModelAddedFn + '\nreturn localModelAdded')(
    addedLocalModels, defaultAgent, localDefaultTarget
  )
assertEqual(isAdded([], 'agy', '')({ localModel: { target: 'inkling-2-mini-tensorfold', host: '' } }), true,
  'a local model set up on this machine appears on the panel even when not in local-models.json')
assertEqual(isAdded([], 'agy', '')({ localModel: { target: 'spark/deepseek', host: 'spark' } }), false,
  'a paired machine model stays off the panel until added')
assertEqual(isAdded(['spark/deepseek'], 'agy', '')({ localModel: { target: 'spark/deepseek', host: 'spark' } }), true,
  'an added paired machine model appears on the panel')
assertEqual(isAdded([], 'local', 'spark/deepseek')({ localModel: { target: 'spark/deepseek', host: 'spark' } }), true,
  'the default paired machine model stays on the panel')

// A model being set up or handing off to status.json isn't dropped from the
// panel's added list even before status.json reloads with it.
const findRemoved = new Function(fn('findRemovedLocalModels') + '\nreturn findRemovedLocalModels')()
const uninst = [{ id: 'm', installed: false }, { id: 'n', installed: false }, { id: 'gone', installed: false }]
assertDeepEqual(
  findRemoved(['m', 'n', 'gone', 'spark/d'], {}, [], uninst, 'm', ['n']),
  ['gone'],
  'setups in progress or handing off stay added until status.json lists them, while uninstalled models drop'
)

// Adding a running network model returns to the panel index instead of
// closing the panel and launching a terminal.
const added = []
const execs = []
let closed = false, cancelled = false, focused = false, selectedDefault = ''
const chooseModel = new Function(
  'ownModelOffers', 'offerMeter', 'localModelState', 'localRunning', 'usage', 'selectLocalDefault',
  'settingUpLocal', 'pairingLocal', 'addStage', 'cancelAdd', 'root', 'Util',
  fn('chooseOwnModel') + '\nreturn chooseOwnModel'
)(
  [{ target: 'spark/deepseek', host: 'spark' }],
  () => null,
  () => null,
  () => true,
  { addedLocalModels: [], defaultAgent: 'codex', addLocalModel: t => added.push(t) },
  t => { selectedDefault = t },
  '', '', 'pick',
  () => { cancelled = true },
  { close: () => { closed = true }, focusKeys: () => { focused = true } },
  { execArgv: argv => execs.push(argv) }
)
chooseModel(0)
assertDeepEqual(added, ['spark/deepseek'], 'choosing a network model adds it to the panel')
assertEqual(cancelled, true, 'choosing a network model returns to the panel index')
assertEqual(closed, false, 'choosing a network model keeps the panel open')
assertDeepEqual(execs, [], 'choosing a network model does not launch a terminal')
assertEqual(selectedDefault, '', 'choosing a network model leaves an existing default agent alone')

// Pasting a sign-in code hides the field and switches to checking for both
// Claude and Gemini; a later re-prompt brings the field back.
const writes = []
let refocused = 0
const pasteState = {
  addProcess: { running: true, write: s => writes.push(s) },
  addNeedsPaste: true,
  addPasteHint: '',
  addKeyEntry: false,
  addCheckingCode: false,
  addStatus: '',
  addCode: '',
  addUrl: '',
  addDownloading: false,
  addPhase: 'signin',
  addFetched: false,
  addHeldStatus: '',
  addResult: '',
  addStage: 'running',
  addProvider: 'claude',
  addProviderEntry: null,
  addFetchTimer: { stop() {}, restart() {} },
  beginSignIn(s) { this.addStatus = s; this.addPhase = 'signin' },
  reopenSignIn() {},
  setProviderShown() {},
  usage: { refreshLimits() {}, enabledProviders: [{}] },
  checkProcess: { running: false },
  root: { focusKeys() { refocused++ } }
}
const submitPaste = new Function('with (this) { ' + fn('submitPaste') + '\nreturn submitPaste }').call(pasteState)
const handleAddLine = new Function('with (this) { ' + fn('handleAddLine') + '\nreturn handleAddLine }').call(pasteState)
submitPaste('secret-code')
assertDeepEqual(writes, ['secret-code\n'], 'submitting a code sends it to the login process')
assertEqual(pasteState.addNeedsPaste, false, 'submitting a Claude code hides the paste field like Gemini and API keys')
assertEqual(pasteState.addCheckingCode, true, 'submitting a code enters the checking state')
assertEqual(refocused, 1, 'submitting a code returns keyboard focus to the panel')
handleAddLine('Paste code here:')
assertEqual(pasteState.addNeedsPaste, true, 'a re-prompt brings the paste field back')
assertEqual(pasteState.addCheckingCode, false, 'a re-prompt leaves the checking state')

// CLI install progress lines update stage, rate, and monotonic bar fill.
Object.assign(pasteState, {
  addPhase: '', addRateBytes: 0,
  addInstallStage: '', addInstallStartedMs: 0, addInstallFill: 0,
  nowMs: 0,
  cliInstallProgress: cliProgress.cliInstallProgress
})
handleAddLine('@@omarchy progress 0 0 0')
const initialFill = pasteState.addInstallFill
assert(initialFill > 0 && pasteState.addPhase === 'get' && pasteState.addInstallStage === '', 'initial progress starts a visible fill')
pasteState.addInstallFill = 0.1
handleAddLine('@@omarchy progress 1 100 18000000 downloading')
assertEqual(pasteState.addInstallStage, 'downloading', 'progress updates the install stage')
assertEqual(pasteState.addRateBytes, 18000000, 'progress updates the download rate')
assertEqual(pasteState.addInstallFill, 0.1, 'entering downloading never pulls the bar backward')
handleAddLine('@@omarchy progress 100 100 20000000 downloading')
assertEqual(pasteState.addInstallFill, 0.75, 'a completed download caps at the download phase boundary')
handleAddLine('@@omarchy progress 50 100 0 verifying')
assertEqual(pasteState.addInstallStage, 'verifying', 'verifying stage updates the label')
assertEqual(pasteState.addRateBytes, 0, 'verifying clears the download rate')
assert(pasteState.addInstallFill > 0.75 && pasteState.addInstallFill < 0.82, 'verifying advances past downloading')

// On a blank-slate machine, starting a local model download keeps AddView up
// and must not also render a duplicate ProviderSection underneath it. Already-
// installed models stay on the index across loading, stopping, failure, and
// removal, as do added paired tailnet models.
const propExpr = name => {
  const m = source.match(new RegExp('readonly property bool ' + name + ': ([^\\n]+(?:\\n(?:    [^\\n]+|  \\}\\)))*)'))
  assert(m, 'agents panel defines ' + name)
  return m[1]
}
const addViewVisibleExpr = source.match(/AddView \{[\s\S]*?visible: ([^\n]+)/)[1]
const sectionsModelExpr = source.match(/id: modelSections[\s\S]*?model: ([^\n]+)/)[1]
const evalPanelState = new Function(
  'addStage', 'usage', 'anySignedIn', 'localModels', 'localModelLines', 'localModelState', 'settingUpLocal', 'providers',
  fn('localSettingUp') + '\n' +
  'const hasIndexLocalModel = ' + propExpr('hasIndexLocalModel') + '\n' +
  'const blankSlate = ' + propExpr('blankSlate') + '\n' +
  'const indexShown = ' + propExpr('indexShown') + '\n' +
  'const root = { addStage, blankSlate, indexShown, providers, modelLines: providers }\n' +
  'return { blankSlate, addVisible: (' + addViewVisibleExpr + '), sections: (' + sectionsModelExpr + ') }'
)
const evalPanelView = ({ addStage = '', enabledProviders = [], anySignedIn = false, localModels = {}, localModelLines = [], settingUpLocal = '', added = [], providers = [] }) => {
  const usage = {
    enabledProviders,
    localModelAdded: line => line.localModel.host === '' || added.includes(line.localModel.target)
  }
  const localModelState = local => local && local.host === '' ? (localModels[local.target] || null) : null
  return evalPanelState(addStage, usage, anySignedIn, localModels, localModelLines, localModelState, settingUpLocal, providers)
}
const inklingLine = { providerId: 'local', localModel: { target: 'inkling', host: '' } }
const downloadingView = evalPanelView({
  localModels: { inkling: { kind: 'text', unit: 'installing' } },
  localModelLines: [inklingLine],
  settingUpLocal: 'inkling',
  providers: [inklingLine]
})
assertEqual(downloadingView.blankSlate, true, 'downloading a first local model stays on the blank-slate picker')
assertEqual(downloadingView.addVisible, true, 'downloading a first local model keeps AddView visible')
assertDeepEqual(downloadingView.sections, [], 'downloading a first local model does not duplicate it in the models')

const firstLoadView = evalPanelView({
  localModels: { inkling: { kind: 'text', unit: 'activating' } },
  localModelLines: [inklingLine],
  settingUpLocal: 'inkling',
  providers: [inklingLine]
})
assertEqual(firstLoadView.blankSlate, true, 'first-time loading started from the picker stays on the blank-slate picker')
assertDeepEqual(firstLoadView.sections, [], 'first-time loading started from the picker does not duplicate in the models')

for (const [label, model] of [
  ['running', { kind: 'text', unit: 'active', sub_state: 'running' }],
  ['loading from index', { kind: 'text', unit: 'activating' }],
  ['stopping', { kind: 'text', unit: 'deactivating' }],
  ['stopped', { kind: 'text', unit: 'inactive' }],
  ['failed', { kind: 'text', unit: 'failed', error: 'Stopped unexpectedly' }],
  ['removing', { kind: 'text', unit: 'removing' }]
]) {
  const view = evalPanelView({
    localModels: { inkling: model },
    localModelLines: [inklingLine],
    providers: [inklingLine]
  })
  assertEqual(view.blankSlate, false, 'an installed model (' + label + ') stays on the panel index')
  assertEqual(view.addVisible, false, 'an installed model (' + label + ') hides AddView')
  assertDeepEqual(view.sections, [inklingLine], 'an installed model (' + label + ') keeps its section')
}

const pairedLine = { providerId: 'local', localModel: { target: 'spark/qwen', host: 'spark' } }
const pairedView = evalPanelView({
  localModelLines: [pairedLine],
  added: ['spark/qwen'],
  providers: [pairedLine]
})
assertEqual(pairedView.blankSlate, false, 'an added paired tailnet model leaves the blank-slate picker')
assertDeepEqual(pairedView.sections, [pairedLine], 'an added paired tailnet model shows in the models')

// The subscriptions and the models each have a header and keep to their own
// group: a saved order can't mix them, and a drag or Ctrl+Up/Down stays in it.
{
  const panelProvidersExpr = mainSource.match(/readonly property var panelProviders: ([^\n]+)/)[1]
  const order = ['qwen', 'claude', 'inkling', 'codex']
  const lines = new Function('accountLines', 'subscribedProviders', 'localModelLines', 'localModelAdded', 'orderedProviders', 'return ' + panelProvidersExpr)(
    list => list, [{ providerId: 'codex' }, { providerId: 'claude' }],
    [{ providerId: 'inkling', localModel: {} }, { providerId: 'qwen', localModel: {} }], () => true,
    list => list.slice().sort((a, b) => order.indexOf(a.providerId) - order.indexOf(b.providerId)))
  assertDeepEqual(lines.map(p => p.providerId), ['claude', 'codex', 'qwen', 'inkling'], 'the subscriptions come before the models, each in its own saved order')
}
{
  const groups = new Function('accountLineCount', 'providers',
    fn('groupFirst') + '\n' + fn('groupLast') + '\nreturn { groupFirst, groupLast }')(2, [{}, {}, {}, {}, {}])
  assertDeepEqual([0, 1].map(i => [groups.groupFirst(i), groups.groupLast(i)]), [[0, 1], [0, 1]], 'a subscription moves among the subscriptions')
  assertDeepEqual([2, 4].map(i => [groups.groupFirst(i), groups.groupLast(i)]), [[2, 4], [2, 4]], 'a model moves among the models')
}

// Rewriting a usage file with only a fresh updatedAt timestamp must not
// reassign Agent.record or trigger a panel rebuild; a real field change still
// updates it, and malformed JSON clears it.
const agentSource = fs.readFileSync(root + '/shell/plugins/agents/Agent.qml', 'utf8')
const agentClearSrc = agentSource.match(/function clear\(\) \{[\s\S]*?\n  \}/)[0]
const agentParseSrc = agentSource.match(/function parse\(content\) \{[\s\S]*?\n  \}/)[0]
let recordWrites = 0
let storedRecord = null
const agentRoot = {
  path: '/tmp/claude.json',
  parsedText: '',
  get record() { return storedRecord },
  set record(v) { recordWrites++; storedRecord = v }
}
agentRoot.clear = new Function('root', agentClearSrc + '\nreturn clear')(agentRoot)
const agentParse = new Function('root', 'console', agentParseSrc + '\nreturn parse')(agentRoot, { warn() {} })

const baseRecord = { id: 'claude', name: 'Claude', todayPrompts: 3, updatedAt: '2026-11-27T11:00:00+00:00' }
agentParse(JSON.stringify(baseRecord))
assertEqual(recordWrites, 1, 'initial record parse populates Agent.record')
assertEqual(agentRoot.record.todayPrompts, 3, 'initial record parse reads fields')

const firstRef = agentRoot.record
agentParse(JSON.stringify({ ...baseRecord, updatedAt: '2026-11-27T11:05:00+00:00' }))
assertEqual(recordWrites, 1, 'updatedAt-only rewrite skips reassigning Agent.record')
assertEqual(agentRoot.record, firstRef, 'updatedAt-only rewrite preserves record reference')

agentParse(JSON.stringify({ ...baseRecord, todayPrompts: 4, updatedAt: '2026-11-27T11:05:00+00:00' }))
assertEqual(recordWrites, 2, 'real usage change updates Agent.record')
assertEqual(agentRoot.record.todayPrompts, 4, 'real usage change reflects new field value')

agentParse('{bad json')
assertEqual(agentRoot.record, null, 'malformed JSON clears Agent.record')
assertEqual(agentRoot.parsedText, '', 'malformed JSON clears parsedText cache')

// Even when every usage file only bumps updatedAt (so recordChanged never fires
// and dataRevision does not bump), finishing an update run must still schedule
// sync (to pull remote snapshots) and re-arm any advised limits retry.
const mainSourceForUpdate = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const finishUpdateSrc = mainSourceForUpdate.match(/function finishUpdate\(\) \{[\s\S]*?\n  \}/)[0]
const calls = []
const deferred = []
const updateState = {
  pendingUpdateKind: '',
  rescanAgents() { calls.push('rescan') },
  reloadRecords() { calls.push('reload') },
  scheduleLimitsRetry() { calls.push('retry') },
  scheduleSync() { calls.push('sync') },
  runUpdate(kind) { calls.push('run:' + kind) },
  Qt: { callLater(fn) { deferred.push(fn) } }
}
const finishUpdate = new Function('with (this) { ' + finishUpdateSrc + '\nreturn finishUpdate }').call(updateState)
finishUpdate()
assertDeepEqual(calls, ['rescan', 'reload'], 'finishUpdate rescans and reloads records before deferred hooks')
assertEqual(deferred.length, 1, 'finishUpdate defers retry and sync scheduling until reloads land')
deferred.shift()()
assertDeepEqual(calls, ['rescan', 'reload', 'retry', 'sync'], 'updatedAt-only update still schedules sync and re-arms limits retry')

calls.length = 0
updateState.pendingUpdateKind = 'force'
finishUpdate()
deferred.shift()()
assertDeepEqual(calls, ['rescan', 'reload', 'run:force', 'retry', 'sync'], 'finishUpdate dispatches queued pendingUpdateKind')
assertEqual(updateState.pendingUpdateKind, '', 'finishUpdate clears pendingUpdateKind')

// China installs filter the add picker to mainland-accessible providers while
// keeping global installs unchanged and preserving sign-in metadata for all.
const signInProvidersSrc = source.match(/readonly property var signInProviders: (\[[\s\S]*?\n  \])/)[1]
const cnGroupIdsSrc = source.match(/readonly property var cnGroupIds: \((\{[\s\S]*?\n  \})\)/)[1]
const addGroupSrc = fn('addGroup')
const evalPicker = isChinaRegion => new Function(
  'Commons', 'isChinaRegion',
  'const signInProviders = ' + signInProvidersSrc + '\n' +
  'const cnGroupIds = ' + cnGroupIdsSrc + '\n' +
  addGroupSrc + '\n' +
  'return { signInProviders, addGroup }'
)({ I18n: { t: key => key } }, isChinaRegion)

const globalPicker = evalPicker(false)
assertDeepEqual(
  globalPicker.addGroup('subscription').map(p => p.providerId),
  ['claude', 'codex', 'grok', 'agy', 'muse', 'cursor', 'copilot', 'more-subscriptions'],
  'global installs keep all subscription picker tiles'
)
assertDeepEqual(
  globalPicker.addGroup('provider').map(p => p.providerId),
  ['fireworks', 'opencode', 'openrouter', 'more-providers'],
  'global installs keep all pay-as-you-go picker tiles'
)

const cnPicker = evalPicker(true)
assertDeepEqual(
  cnPicker.addGroup('subscription').map(p => p.providerId),
  ['minimax', 'zai', 'kimi'],
  'cn installs offer only China-accessible subscriptions without a More tile'
)
assertDeepEqual(
  cnPicker.addGroup('provider').map(p => p.providerId),
  ['deepseek'],
  'cn installs offer only DeepSeek under pay as you go without a More tile'
)
assertDeepEqual(cnPicker.addGroup('moreSubscriptions'), [], 'cn installs have no extra subscriptions behind More')
assertDeepEqual(cnPicker.addGroup('moreProviders'), [], 'cn installs have no extra providers behind More')

// Inline account rename returns focus only when still focused, closes any other
// open rename before starting a new one, and saves only trimmed non-empty changes.
const renameSrc = ['startRename', 'finishRename'].map(n => source.match(new RegExp('    function ' + n + '\\([^]*?\\n    \\}'))[0]).join('\n') + '\nreturn { startRename, finishRename }'
let renameFocus = null, renameEvents = []
const setRenameFocus = next => { const prev = renameFocus; renameFocus = next; if (prev && prev !== next) prev.onBlur() }
const renameRoot = {
  renaming: false,
  focusKeys() { renameEvents.push('focusKeys'); setRenameFocus(null) },
  renameAccount(p, a, v) { renameEvents.push(['rename', p.id, a.id, v]) }
}
const renameSection = (id, label) => {
  let editing = false
  const s = {
    provider: { id }, account: { id }, accountLabel: label, renamedTo: '', root: renameRoot,
    get editingName() { return editing }, set editingName(v) { editing = v; renameRoot.renaming = v },
    nameField: { text: '', get activeFocus() { return renameFocus === this }, forceActiveFocus() { setRenameFocus(this) }, selectAll() {}, onBlur() { if (s.editingName) s.finishRename(false) } }
  }
  return Object.assign(s, new Function('with (this) { ' + renameSrc + ' }').call(s))
}
const secA = renameSection('claude', 'Work'), secB = renameSection('codex', 'Personal')
secA.startRename(); renameEvents = []; secB.startRename()
assert(!secA.editingName && secB.editingName && renameRoot.renaming, 'starting a second rename closes the first without clearing root.renaming')
assertDeepEqual(renameEvents, ['focusKeys'], 'cross-account rename blurs the first before opening the second without stealing focus back')
renameEvents = []; setRenameFocus({ onBlur() {} })
assert(!secB.editingName && renameEvents.length === 0, 'blur-canceling an unfocused rename does not steal focus via root.focusKeys')
secB.startRename(); renameEvents = []; secB.finishRename(false)
assertDeepEqual(renameEvents, ['focusKeys'], 'canceling rename while focused restores focus to the panel')
for (const [text, expected] of [['   ', ['focusKeys']], [' Personal ', ['focusKeys']], ['  Side  ', ['focusKeys', ['rename', 'codex', 'codex', 'Side']]]]) {
  secB.startRename(); renameEvents = []; secB.nameField.text = text; secB.finishRename(true)
  assertDeepEqual(renameEvents, expected, 'finishRename(true) with ' + JSON.stringify(text) + ' restores focus and saves only trimmed changes')
}
assertEqual(secB.renamedTo, 'Side', 'saving a changed rename updates renamedTo')

// The delete icon on removable rows is keyboard-selectable in left-to-right
// order, keeps its row engaged, and opens the same delete confirmation on Enter.
const keyRowsBody = source.match(/readonly property var keyRows: \{([\s\S]*?)\n  \}/)[1]
const evalKeyNav = (opts) => {
  const ctx = Object.assign({
    instructionsShown: true,
    addButtonShown: true,
    picking: false,
    addStage: '',
    addUrl: '',
    addCheckingCode: false,
    pasteLinkShown: false,
    providers: [],
    makesOpenIndex: -1,
    starterShown: false,
    starterPrompts: [{ kind: 'web' }],
    starterColumns: 2,
    localActionKinds: { update: 'localUpdate', share: 'localShare', toggle: 'localToggle' },
    keyRow: 0,
    keyColumn: 0,
    cursorActive: false,
    pointerActive: false,
    deleteTarget: null,
    clamp: (v, lo, hi) => Math.max(lo, Math.min(hi, v)),
    removable: () => true,
    defaultIdFor: () => 'local',
    starred: () => false,
    launches: () => false,
    localLineActions: () => ['toggle'],
    desktopFor: () => null,
    prefersGui: () => false,
    needsSignIn: () => false,
    localLogsShown: () => false,
    settingsInfo: null,
    settingsOpen: () => false,
    fleetLineIndex: -1,
    fleetKeyRows: []
  }, opts)
  const navSrc = [
    'function computeKeyRows() {' + keyRowsBody + '}',
    fn('lineStop'),
    fn('moveKey'),
    fn('providerIndexOfKey'),
    fn('lineOf'),
    fn('deleteSelected'),
    fn('activateSelection'),
    'return { computeKeyRows, moveKey, providerIndexOfKey, lineOf, deleteSelected, activateSelection }'
  ].join('\n')
  Object.defineProperty(ctx, 'keyRows', { get() { return fns.computeKeyRows() } })
  Object.defineProperty(ctx, 'keyTarget', {
    get() {
      if (!(ctx.cursorActive || ctx.pointerActive) || ctx.keyRow < 0 || ctx.keyRow >= ctx.keyRows.length) return null
      const row = ctx.keyRows[ctx.keyRow]
      return row[Math.min(ctx.keyColumn, row.length - 1)]
    }
  })
  const fns = new Function('with (this) { ' + navSrc + ' }').call(ctx)
  return Object.assign(ctx, fns)
}

const localStopped = { providerId: 'local', providerName: 'Inkling 2 Mini', localModel: { target: 'inkling-2-mini-tensorfold', host: '' } }
const nav = evalKeyNav({ providers: [localStopped] })
assertDeepEqual(
  nav.keyRows[1].map(stop => stop.kind),
  ['providerRemove', 'providerStar', 'localToggle'],
  'removable stopped local model exposes delete, star, and play stops left-to-right'
)
nav.moveKey(0, 1) // first arrow lights hero[0]
nav.moveKey(0, 1) // Down lands on localToggle (rightmost)
assertEqual(nav.keyTarget.kind, 'localToggle', 'Down lands on the play button')
nav.moveKey(-1, 0)
assertEqual(nav.keyTarget.kind, 'providerStar', 'Left moves from play to star')
nav.moveKey(-1, 0)
assertEqual(nav.keyTarget.kind, 'providerRemove', 'Left moves from star to delete icon')
assertEqual(nav.providerIndexOfKey(), 0, 'providerRemove keeps its provider row engaged')
nav.activateSelection()
assertEqual(nav.deleteTarget, localStopped, 'activating providerRemove opens delete confirmation for the row')

// Hovering a row and then pressing an arrow keeps the row's active column
// instead of jumping onto providerRemove at column 0.
const hoverNav = evalKeyNav({ providers: [localStopped], pointerActive: true, cursorActive: false, keyRow: 1, keyColumn: 2 })
hoverNav.moveKey(0, 1)
assertEqual(hoverNav.keyTarget.kind, 'localToggle', 'first arrow after hovering a row stays on its stop instead of jumping to delete')

// Delete stop is omitted when makes are expanded or the row is not removable.
const makesNav = evalKeyNav({ providers: [localStopped], makesOpenIndex: 0 })
assert(!makesNav.keyRows[1].some(stop => stop.kind === 'providerRemove'), 'providerRemove is hidden while makes are open')
const lockedNav = evalKeyNav({ providers: [localStopped], removable: () => false })
assert(!lockedNav.keyRows[1].some(stop => stop.kind === 'providerRemove'), 'providerRemove is omitted for non-removable rows')

// Tiny Fleet is reachable by keys: its line's buttons in the order they're
// drawn, below the machine's last model, then the builder's chips and links.
const fleetKeyRowsBody = source.match(/readonly property var fleetKeyRows: \{([\s\S]*?)\n  \}/)[1]
const fleetKeys = (opts) => {
  const ctx = Object.assign({
    Commons: { I18n: { t: key => Object.assign(new String(key), { arg: () => key }), formatNumber: n => String(n) } },
    contextLabel: ctx => (ctx / 1024) + 'K',
    fleetShown: true,
    fleetLine: { providerId: 'local' },
    fleetMakesOpen: false,
    starterPrompts: [{ kind: 'web' }],
    fleetUpdating: false,
    fleetUpdates: [],
    fleetCanShare: false,
    fleetMenuOpen: false,
    fleetChoiceKeys: ['preset', 'lead', 'leadCtx', 'leadKv', 'worker', 'workers', 'workerCtx', 'workerKv'],
    fleetBuild: { preset: 'duo', lead: 'gemma', leadCtx: 0, leadKv: '', worker: '', workers: 1, workerCtx: 0, workerKv: '' },
    fleetInfo: { specs: [{ id: 'duo', name: 'Duo' }], models: [
      { id: 'gemma', name: 'Gemma', need_gib: 9, ctx: [8192, 32768, 65536], kv_cache: ['f16'], default_ctx: 32768 },
      { id: 'qwen', name: 'Qwen', need_gib: 7, ctx: [32768], kv_cache: ['f16', 'q8_0'], default_ctx: 32768 }
    ] },
    chosen: []
  }, opts)
  ctx.chooseFleet = (key, value) => ctx.chosen.push([key, value])
  ctx.toggleFleetMenu = () => { ctx.fleetMenuOpen = !ctx.fleetMenuOpen }
  const src = [fn('fleetSpecs'), fn('fleetModel'), fn('fleetOptions'),
    'function computeFleetKeyRows() {' + fleetKeyRowsBody + '}',
    'return { fleetSpecs, fleetModel, fleetOptions, computeFleetKeyRows }'].join('\n')
  const fns = new Function('with (this) { ' + src + ' }').call(ctx)
  Object.assign(ctx, fns)
  return ctx
}
const fleetCtx = fleetKeys({})
const fleetNav = evalKeyNav({ providers: [localStopped], fleetLineIndex: 0 })
Object.defineProperty(fleetNav, 'fleetKeyRows', { get() { return fleetCtx.computeFleetKeyRows() } })
Object.assign(fleetNav, { fleetActing: '', toggleFleetMenu: fleetCtx.toggleFleetMenu, chooseFleet: fleetCtx.chooseFleet, pointAt: () => {} })
assertEqual(fleetNav.keyRows[1][0].kind, 'providerRemove', 'the machine\'s models come first')
assertDeepEqual(fleetNav.keyRows[2].map(stop => stop.kind), ['fleetStar', 'fleetMakes', 'fleetMenu', 'fleetToggle', 'fleetLaunch'],
  'the fleet\'s buttons are stops, left to right as drawn, below the machine\'s models')
fleetNav.keyRow = 1
fleetNav.keyColumn = 0
fleetNav.moveKey(0, 1)
fleetNav.moveKey(0, 1)
assertEqual(fleetNav.keyTarget.kind, 'fleetLaunch', 'Down lands on the fleet\'s terminal button')
fleetNav.moveKey(-2, 0)
fleetNav.activateSelection()
assert(fleetCtx.fleetMenuOpen, 'Enter on the gear opens the builder')
assertDeepEqual(fleetNav.keyRows.slice(3, 7).map(row => row.map(stop => stop.kind)), [
  ['fleet:preset:duo', 'fleet:preset:'],
  ['fleet:lead:gemma', 'fleet:lead:qwen'],
  ['fleet:leadCtx:32768', 'fleet:leadCtx:65536'],
  ['fleet:worker:gemma', 'fleet:worker:qwen']
], 'the builder\'s chips are stops; a choice with one option and the workers\' rows without a worker are not')
assertDeepEqual(fleetNav.keyRows[7].map(stop => stop.kind), ['fleetDeploy', 'fleetCancel'], 'deploy and cancel close the builder\'s stops')
fleetNav.keyRow = 5
fleetNav.keyColumn = 1
fleetNav.activateSelection()
assertDeepEqual(fleetCtx.chosen, [['leadCtx', '65536']], 'Enter on a chip chooses it')
assert(fleetNav.lineOf({ kind: 'fleetToggle', index: 0 }) === -1, 'a fleet stop belongs to no agent line, so Ctrl+Up/Down leaves lines in place')

// A fleet's models load and stop as one meter on its line, weighted by how
// long each took last time; their own lines show their part in it instead,
// with no play or pause of their own.
const fleetMeterBody = source.match(/readonly property var fleetMeter: \{([\s\S]*?)\n  \}/)[1]
const fleetMembershipBody = source.match(/readonly property var fleetMembership: \{([\s\S]*?)\n  \}/)[1]
const fleetMeterCtx = (fleetActing, units, plan, running) => {
  const ctx = {
    Commons: { I18n: { t: key => key } },
    fleetActing, fleetRunning: running || null,
    fleetPlan: plan || { members: [{ id: 'lead', role: 'lead', gpu: 1 }, { id: 'worker', role: 'worker', gpu: 0 }] },
    localModels: Object.fromEntries(Object.entries(units).map(([id, unit]) => [id, { unit, expected_load_seconds: id === 'lead' ? 30 : 10, expected_stop_seconds: 5 }])),
    localMeter: model => ['activating', 'deactivating'].includes(model.unit) ? { title: model.unit, value: 0.5 } : null,
    fleetMemberName: id => id === 'lead' ? 'Inkling' : 'Qwen'
  }
  const fns = new Function('with (this) { ' + fn('expectedLoadSeconds') + fn('expectedStopSeconds') + fn('fleetMemberOf') +
    '\nfunction membership() {' + fleetMembershipBody + '}\nfunction meter() {' + fleetMeterBody + '}\n' +
    'return { expectedLoadSeconds, expectedStopSeconds, fleetMemberOf, membership, meter } }').call(ctx)
  Object.assign(ctx, fns)
  ctx.fleetMembership = ctx.membership()
  return ctx
}
assertDeepEqual(fleetMeterCtx('deploy', { lead: 'activating', worker: 'inactive' }).meter(), { title: 'localModels.loadingMeter · Inkling', value: 15 / 40, rate: '' },
  'a deploying fleet shows one meter, weighted by each model\'s load time, under the one loading now')
assertDeepEqual(fleetMeterCtx('deploy', { lead: 'active', worker: 'activating' }).meter().value, 35 / 40, 'a loaded lead counts in full')
assertDeepEqual(fleetMeterCtx('stop', { lead: 'inactive', worker: 'deactivating' }).meter(), { title: 'localModels.stoppingMeter · Qwen', value: 7.5 / 10, rate: '' },
  'a stopping fleet shows one meter too')
assertEqual(fleetMeterCtx('', {}).meter(), null, 'a fleet at rest shows no meter')
// A replacement deploy meters the layout being deployed, not the fleet still
// described as running, and the new models' lines know their part in it.
const replacing = fleetMeterCtx('deploy', { newlead: 'activating', newworker: 'activating' },
  { members: [{ id: 'newlead', role: 'lead', gpu: 0 }, { id: 'newworker', role: 'worker', gpu: 1 }] },
  { members: [{ id: 'oldlead', role: 'lead', gpu: 0 }, { id: 'oldworker', role: 'worker', gpu: 1 }] })
assertDeepEqual(replacing.membership().newworker, { role: 'worker', gpu: 1 }, 'a replacement deploy is the layout being deployed, not the fleet still running')
assertEqual(replacing.fleetMemberOf({ localModel: { target: 'oldworker', host: '' } }), null, 'the replaced models are not its members while the new ones load')
assertEqual(replacing.meter().value, 0.5, 'the meter tracks the new models loading, not the old fleet at rest')
// Closing the builder with nothing running previews what it holds, so the
// line's play deploys that layout and checks its plan, not a stale one.
const fleetClose = (running, acting) => {
  const ctx = {
    fleetMenuOpen: true, fleetPlan: { fits: true }, fleetRunningPlan: null, fleetError: 'old',
    fleetRunning: running || null, fleetActing: acting || '', previews: 0, loads: [],
    previewFleet: function () { this.previews += 1 },
    refreshFleet: function () {},
    loadFleetSpec: function (spec, preset) { this.loads.push([spec, preset]) }
  }
  new Function('with (this) {\n' + fn('toggleFleetMenu') + '\nreturn toggleFleetMenu }').call(ctx)()
  return ctx
}
const closedIdle = fleetClose(null)
assert(!closedIdle.fleetMenuOpen, 'the gear closes the builder')
assertEqual(closedIdle.previews, 1, 'closing with no fleet running previews what the builder holds, so play checks that plan')
const closedRunning = fleetClose({ spec: { member: [] }, preset: 'duo' })
assertEqual(closedRunning.previews, 0, 'closing onto a running fleet reopens on it through the load, which previews it')
assertDeepEqual(closedRunning.loads, [[{ member: [] }, 'duo']], 'the running fleet\'s spec is reloaded, dropping the edits')
const closedDeploying = fleetClose({ spec: { member: [] }, preset: 'duo' }, 'deploy')
assertEqual(closedDeploying.previews, 0, 'closing mid-deploy previews nothing, so the meter keeps the lead the deploy commits to')
assertEqual(closedDeploying.loads.length, 0, 'nor does it reload the old layout over the new one the meter tracks')
assertDeepEqual(closedDeploying.fleetPlan, { fits: true }, 'the deployed layout\'s plan stays what the member lines follow')
const closedStopping = fleetClose({ spec: { member: [] }, preset: 'duo' }, 'stop')
assertDeepEqual(closedStopping.loads, [[{ member: [] }, 'duo']], 'closing mid-stop restores the running spec, so play restarts the fleet, not a draft canceled mid-stop')

// The builder's chips and groups mirror with the panel: their explicit x
// arithmetic follows LayoutMirroring.enabled, as docs/i18n.md requires.
{
  const choice = source.match(/component FleetChoice: Item \{([\s\S]*?)\n  \}/)[1]
  const group = source.match(/component FleetGroup: Item \{([\s\S]*?)\n  \}/)[1]
  const bind = (block, re) => (block.match(re) || [])[1] || null
  const evalBind = (expr, mirrored, ownWidth) => new Function('LayoutMirroring', 'choiceLabel', 'Style', 'parent', 'width', 'x',
    'return (' + expr + ')')({ enabled: mirrored }, { width: 64 }, { space: n => n }, { width: 200 }, ownWidth, 0)
  const labelX = bind(choice, /id: choiceLabel[\s\S]*?\n\s*x: ([^\n]+)/)
  const chipsX = bind(choice, /id: choiceChips[\s\S]*?\n\s*x: ([^\n]+)/)
  const chipsW = bind(choice, /id: choiceChips[\s\S]*?\n\s*width: ([^\n]+)/)
  const ruleX = bind(group, /id: groupRule[\s\S]*?\n\s*x: ([^\n]+)/)
  const columnX = bind(group, /id: groupColumn[\s\S]*?\n\s*x: ([^\n]+)/)
  const columnW = bind(group, /id: groupColumn[\s\S]*?\n\s*width: ([^\n]+)/)
  assertEqual(evalBind(labelX, true, 64), 136, 'mirrored, a choice\'s label sits at the right')
  assertEqual(evalBind(labelX, false, 64), 0, 'and the left the way the panel reads left-to-right')
  assertEqual(evalBind(chipsX, true), 0, 'mirrored, the chips start at the left of their span')
  assertEqual(evalBind(chipsX, false), 72, 'and beside the label the way they read left-to-right')
  assertEqual(evalBind(chipsW, true), 128, 'the chips\' span leaves room for the label at either end')
  assertEqual(evalBind(ruleX, true, 2), 198, 'mirrored, a group\'s rule stands at the right')
  assertEqual(evalBind(ruleX, false, 2), 0, 'and the left the way the panel reads left-to-right')
  assertEqual(evalBind(columnX, true), 0, 'mirrored, a group\'s column starts at the left of the rule')
  assertEqual(evalBind(columnX, false), 12, 'and beside it the way it reads left-to-right')
  assertEqual(evalBind(columnW, true), 188, 'the column\'s span leaves room for the rule at either end')
}
const memberCtx = fleetMeterCtx('deploy', {})
assertDeepEqual(memberCtx.fleetMemberOf({ localModel: { target: 'worker', host: '' } }), { role: 'worker', gpu: 0 }, 'a model the fleet deploys is its member')
assertEqual(memberCtx.fleetMemberOf({ localModel: { target: 'other', host: '' } }), null, 'a model outside the fleet is not')
assertEqual(memberCtx.fleetMemberOf({ localModel: { target: 'worker', host: 'spark' } }), null, 'nor a paired machine\'s of the same name')
const lineActions = new Function('localActions', 'localModelState', 'localModelsService', 'fleetMemberOf', fn('localLineActions') + '\nreturn localLineActions')(
  () => ['toggle', 'share', 'settings'], local => local, { canShare: true }, memberCtx.fleetMemberOf)
assertDeepEqual(lineActions({ localModel: { target: 'worker', host: '' } }), ['share', 'settings'], 'a fleet member\'s line has no play or pause of its own')
assertDeepEqual(lineActions({ localModel: { target: 'other', host: '' } }), ['toggle', 'share', 'settings'], 'a model outside the fleet keeps its own')
const lineMeterBody = source.match(/readonly property var localMeter: \{([\s\S]*?)\n    \}/)[1]
const lineMeter = (member, meter) => new Function('root', 'updating', 'localState', 'fleetMember', lineMeterBody)({ localMeter: () => meter }, false, {}, member)
assertEqual(lineMeter({ role: 'worker' }, { title: 'activating', value: 0.5 }), null, 'a fleet member\'s line leaves loading to the fleet')
assertDeepEqual(lineMeter({ role: 'worker' }, { failed: true }), { failed: true }, 'but still shows its failure')
assertDeepEqual(lineMeter(null, { value: 0.5 }), { value: 0.5 }, 'a model outside the fleet shows its own loading')
const catalog = JSON.parse(fs.readFileSync(root + '/default/i18n/en/shell.json', 'utf8'))
const usage = new Function('Commons', fn('gpuNumbersLabel') + fn('localUsage') + '\nreturn localUsage')(
  { I18n: { t: key => Object.assign(new String(catalog[key]), { arg(v) { return this.replace('%1', v) } }), formatNumber: n => String(n) } })
const cards = list => catalog['localModels.gpuNumbers'].replace('%1', list)
assertEqual(usage({ gpus: [0] }, { role: 'worker' }), catalog['localModels.fleetWorkerPart'] + ' · ' + cards('0'), 'a fleet member\'s line says its part in the fleet and its card, under its name')
assertEqual(usage({ gpus: [0, 1] }, null), cards('0 + 1'), 'a model on its own says only its cards')
assertEqual(usage({ gpus: [] }, { role: 'lead' }), catalog['localModels.fleetLeadPart'], 'a member not on a card yet still says its part')
// The settings' memory labels come from the catalog, not English fallbacks.
const settingsMem = (memoryKind) => new Function('Commons', 'settingsInfo', fn('settingsMemory') + '\nreturn settingsMemory')(
  { I18n: { t: key => Object.assign(new String(catalog[key]), { arg(v) { return this.replace('%1', v) } }), formatNumber: n => String(n) } },
  { memory_kind: memoryKind })
assertEqual(settingsMem('vram')({ peak_gpu_gib: 8, peak_ram_gib: 2, estimated: false }), catalog['localModels.settingsVram'].replace('%1', '8') + ' · ' + catalog['localModels.settingsHostRam'].replace('%1', '2'), 'a card\'s estimate says its VRAM and the RAM beside it, from the catalog')
assertEqual(settingsMem('ram')({ peak_gpu_gib: 0, peak_ram_gib: 6, estimated: true }), catalog['localModels.settingsAbout'].replace('%1', catalog['localModels.settingsRam'].replace('%1', '6')), 'a unified GPU\'s estimate says the RAM it shares, from the catalog')

// The fleet's name is stored by the engine and printed by the CLI, so it
// deploys under the English name whatever the language.
{
  const spec = JSON.parse(new Function('Commons', 'fleetBuild', 'fleetSpecs',
    fn('fleetSpecJson') + '\nreturn fleetSpecJson()')({ I18n: { t: () => 'Personnalisé' } },
    { lead: 'gemma', leadCtx: 0, leadKv: '', worker: '', workers: 0, preset: '' }, () => []))
  assertEqual(spec.name, catalog['localModels.fleetCustom'], 'a custom fleet deploys under the English name, whatever the language')
}

// A catalog string whose .arg() fills the next %N hole, as the shell's does.
const wrap = (s) => Object.assign(new String(s), { arg: function (v) { return wrap(String(this).replace(/%\d/, v)) } })

// The row's facts show the fleet in the session's language: the stored
// custom name translates for display, any other name stays as it is, and
// the member count reads the language's plural forms.
{
  const Plural = require(root + '/shell/Commons/Plural.js')
  const factsBody = source.match(/readonly property string fleetFacts: \{([\s\S]*?)\n  \}/)[1]
  const fr = {
    // t() on a plural entry answers its "other" form, as Commons.I18n does;
    // tn() picks the count's form. "Personnalisé" stands in for the French
    // translation of the custom name.
    t: (key) => key === 'localModels.fleetCustom' ? wrap('Personnalisé') : wrap(typeof catalog[key] === 'object' ? catalog[key].other : catalog[key]),
    tn: (key, count) => wrap(Plural.pick(catalog[key], 'en', count)),
    formatNumber: (v) => String(v),
    englishStrings: { 'localModels.fleetCustom': 'Custom' }
  }
  const facts = (running, plan) => new Function('Commons', 'fleetRunning', 'fleetPlan', 'fleetGpus', 'fleetBuild', 'fleetSpecs', 'gpuNumbersLabel',
    factsBody)({ I18n: fr }, running, plan, [], { preset: '' }, () => [], () => '').split(' · ')
  assertEqual(facts({ name: 'Custom' }, null)[0], 'Personnalisé', 'the row shows the stored custom name translated, the way the builder\'s label does')
  assertEqual(facts({ name: 'Mon escouade' }, null)[0], 'Mon escouade', 'a name the user supplied stays as it is')
  assertEqual(facts({ name: 'Lead + 1 worker' }, null)[0], 'Lead + 1 worker', 'a preset\'s name stays as it is')
  assertEqual(facts(null, { members: [{ need_gib: 4 }] })[2], catalog['localModels.fleetMembers'].one.replace('%1', '1'), 'a lead-only fleet says one model, not one models')
  assertEqual(facts(null, { members: [{ need_gib: 4 }, { need_gib: 4 }] })[2], catalog['localModels.fleetMembers'].other.replace('%1', '2'), 'two models say models')
}

// A copy's number follows the language's digits, not the raw id's.
{
  // The fixture language writes digits as Arabic-Indic ones.
  const digit = (n) => String(n).replace(/\d/g, (c) => String.fromCharCode(0x0660 + Number(c)))
  const named = (id) => new Function('Commons', 'fleetModel',
    fn('fleetMemberName') + '\nreturn fleetMemberName')(
    { I18n: { t: (key) => wrap(catalog[key]), formatNumber: digit } },
    () => ({ name: 'Gemma' }))(id)
  assertEqual(String(named('gemma-copy-2')), String(wrap(catalog['localModels.copyName']).arg('Gemma').arg(digit(2))), 'a copy\'s number is written with the language\'s digits')
}

const sectionRemoveBlock = source.match(/id: sectionRemove[\s\S]*?\n        \}/)[0]
assert(sectionRemoveBlock.includes('hasCursor: root.hasKey("providerRemove", section.providerIndex)'), 'sectionRemove draws the keyboard cursor ring')
assert(sectionRemoveBlock.includes('root.hoverAt("providerRemove", section.providerIndex)'), 'sectionRemove syncs hover with the keyboard cursor')

// The Tiny Fleet builder: a preset loads into the choices, a choice of model
// drops the last model's context and KV cache, and the spec deployed carries
// only what was chosen.
const fleetBuilder = new Function('Commons', 'previewFleet',
  'var fleetBuild = {}; var fleetInfo = { specs: [{ id: "duo", name: "Lead + 1 worker", member: [' +
  '{ recipe: "gemma", role: "lead", ctx: 65536, kv_cache: "q8_0" }, { recipe: "qwen", role: "worker", count: 1, ctx: 32768 }] }] };\n' +
  fn('fleetSpecs') + fn('fleetBuildOf') + fn('loadFleetSpec') + fn('chooseFleetPreset') + fn('setFleet') + fn('fleetSpecJson') +
  '\nreturn { choose: chooseFleetPreset, set: setFleet, json: () => JSON.parse(fleetSpecJson()), build: () => fleetBuild }'
)({ I18n: { t: key => key } }, () => {})
fleetBuilder.choose('duo')
assertDeepEqual(fleetBuilder.json(), { name: 'Lead + 1 worker', member: [
  { recipe: 'gemma', role: 'lead', ctx: 65536, kv_cache: 'q8_0' },
  { recipe: 'qwen', role: 'worker', count: 1, ctx: 32768 }
] }, 'a preset deploys as it was written, the lead\'s KV cache with it')
fleetBuilder.set('workerKv', 'q4_0')
assertEqual(fleetBuilder.build().preset, '', 'changing a preset\'s choice makes it custom')
assertEqual(fleetBuilder.json().member[1].kv_cache, 'q4_0', 'the workers\' KV cache reaches the spec')
fleetBuilder.set('lead', 'inkling')
assertDeepEqual(fleetBuilder.json().member[0], { recipe: 'inkling', role: 'lead' }, 'another lead drops the last one\'s context and KV cache')
fleetBuilder.set('worker', 'qwen-big')
assertDeepEqual(fleetBuilder.json().member[1], { recipe: 'qwen-big', role: 'worker', count: 1 }, 'another worker drops the last one\'s context and KV cache')
assertEqual(fleetBuilder.json().name, catalog['localModels.fleetCustom'], 'a changed fleet is named custom, in English whatever the language')

// With the builder closed, a fleet started or replaced elsewhere is what the
// line previews; an open builder keeps what's being chosen.
{
  const fleet = { fleetBuild: { preset: 'duo', lead: 'gemma', leadCtx: 0, leadKv: '', worker: 'qwen', workers: 1, workerCtx: 0, workerKv: '' },
    fleetMenuOpen: false, fleetActing: '', previews: 0 }
  const followFleet = new Function('previewFleet', 'with (this) {\n' + fn('fleetBuildOf') + fn('followFleet') + '\nreturn followFleet }')
    .call(fleet, () => fleet.previews++)
  const replaced = { running: { preset: 'custom', spec: { member: [{ recipe: 'inkling', role: 'lead', ctx: 65536 }, { recipe: 'qwen', role: 'worker', count: 1 }] } } }
  followFleet(replaced, false)
  assertEqual(fleet.fleetBuild.lead + ' ' + fleet.fleetBuild.leadCtx + ' ' + fleet.fleetBuild.preset + ' ' + fleet.previews, 'inkling 65536  1',
    'a fleet replaced elsewhere becomes the line\'s, and is previewed')
  followFleet(replaced, false)
  assertEqual(fleet.previews, 1, 'the same fleet again previews nothing more')
  fleet.fleetMenuOpen = true
  followFleet({ running: { preset: 'duo', spec: { member: [{ recipe: 'gemma', role: 'lead' }] } } }, false)
  assertEqual(fleet.fleetBuild.lead, 'inkling', 'an open builder keeps what is being chosen')
}

// Make icons that open under the pointer don't take the second click of the
// double click that opened them.
const makes = new Function('Qt', 'var makesOpenedAt = 0;\n' + fn('makesSettled') +
  '\nreturn { open: at => { makesOpenedAt = at }, settled: makesSettled }')({ styleHints: { mouseDoubleClickInterval: 400 } })
makes.open(Date.now())
assert(!makes.settled(), 'a click straight after the makes open is the double click\'s second')
makes.open(Date.now() - 1000)
assert(makes.settled(), 'a click once the double-click interval has passed runs the make')

// GUI vs CLI launch preference: Claude, Codex, and Antigravity default to GUI
// on new setups (outside China), and whichever mode was last launched on a
// given account becomes that account's default without affecting other
// accounts or agents.
const desktopAppsSrc = source.match(/readonly property var desktopApps: \(\{([\s\S]*?)\n  \}\)/)[1]
const mainLaunchModeKeyFn = mainSource.match(/function launchModeKey\([^]*?\n  \}/)[0]
const mainLaunchModeForFn = mainSource.match(/function launchModeFor\([^]*?\n  \}/)[0]
const evalLaunch = (opts) => {
  const execCalls = []
  const modeCalls = []
  let closed = 0
  const launchModes = {}
  const mainHelpers = new Function(
    'launchModes',
    mainLaunchModeKeyFn + '\n' + mainLaunchModeForFn + '\nreturn { launchModeKey, launchModeFor }'
  )(launchModes)
  const ctx = Object.assign({
    usage: {
      launchModes,
      launchModeKey: mainHelpers.launchModeKey,
      launchModeFor: mainHelpers.launchModeFor,
      setLaunchMode: (p, m) => {
        const key = mainHelpers.launchModeKey(p)
        launchModes[key] = m
        modeCalls.push([key, m])
      }
    },
    isChinaRegion: false,
    DesktopEntries: { applications: { values: [] }, byId: () => null },
    ToplevelManager: { toplevels: { values: [] } },
    Util: { execArgv: argv => execCalls.push(argv) },
    root: { close: () => closed++ },
    harnesses: { agy: 'agy', claude: 'claude', codex: 'codex', cursor: 'cursor-agent' },
    keyProviders: ['fireworks'],
    localRunning: () => false
  }, opts)
  const launchSrc = [
    'const desktopApps = {' + desktopAppsSrc + '\n}',
    fn('harnessFor'),
    fn('opensInAgent'),
    fn('launches'),
    fn('desktopFor'),
    fn('prefersGui'),
    fn('launchDesktop'),
    fn('runLine'),
    'return { desktopFor, prefersGui, launchDesktop, runLine }'
  ].join('\n')
  const fns = new Function('with (this) { ' + launchSrc + ' }').call(ctx)
  return Object.assign(ctx, fns, { execCalls, modeCalls, get closed() { return closed } })
}

const freshGui = evalLaunch({})
for (const [providerId, name] of [['claude', 'Claude'], ['codex', 'ChatGPT'], ['agy', 'Antigravity']]) {
  const p = { providerId }
  const app = freshGui.desktopFor(p)
  assert(app && app.entry === null && app.name === name && app.installable === true,
    providerId + ' offers on-demand desktop install on global setups')
  assertEqual(freshGui.prefersGui(p), true, providerId + ' defaults to GUI on a fresh setup')
}
assertEqual(freshGui.desktopFor({ providerId: 'cursor' }), null, 'non-default desktop apps only appear once installed')

const cnGui = evalLaunch({ isChinaRegion: true })
assertEqual(cnGui.desktopFor({ providerId: 'claude' }), null, 'cn installs do not offer uninstalled global desktop apps')
assertEqual(cnGui.prefersGui({ providerId: 'claude' }), false, 'cn installs stay on CLI when no desktop app is installed')

// An only account is remembered under main, whatever its id, as the Agent
// hotkey looks it up.
assertEqual(freshGui.usage.launchModeKey({ providerId: 'claude', accounts: [{ id: 'work' }] }), 'claude/main',
  'an only account is keyed as main')

// Clicking GUI remembers gui for that account and delegates to omarchy-agent --gui.
freshGui.launchDesktop({ providerId: 'codex' })
assertDeepEqual(freshGui.modeCalls, [['codex/main', 'gui']], 'launching desktop app remembers gui preference for that account')
assertDeepEqual(freshGui.execCalls, [['omarchy-agent', '--gui', '--agent', 'codex']],
  'GUI launch delegates to omarchy-agent --gui')
freshGui.launchDesktop({ providerId: 'claude', account: { id: 'work', active: false } })
assertDeepEqual(freshGui.execCalls[1], ['omarchy-agent', '--gui', '--agent', 'claude', '--account', 'work'],
  'multi-account GUI launch forwards --account to omarchy-agent')

// Clicking CLI switches only that specific account to cli, leaving other
// accounts and providers on gui; make prompts and CLI-only providers change nothing.
freshGui.execCalls.length = 0
freshGui.modeCalls.length = 0
const claudeMain = { providerId: 'claude', account: { id: 'main', active: true } }
const claudeWork = { providerId: 'claude', account: { id: 'work', active: false } }
freshGui.runLine(claudeMain, 'theme')
assertDeepEqual(freshGui.modeCalls, [], 'make prompts do not change the CLI/GUI preference')
freshGui.runLine({ providerId: 'fireworks' })
assertDeepEqual(freshGui.modeCalls, [], 'launching a CLI-only provider leaves GUI preferences intact')
freshGui.runLine(claudeMain)
assertDeepEqual(freshGui.modeCalls, [['claude/main', 'cli']], 'launching CLI on Claude Main switches only claude/main to cli')
assertDeepEqual(freshGui.execCalls[2], ['omarchy-agent', '--agent', 'claude', '--cli'], 'panel CLI launch passes --cli')
assertEqual(freshGui.prefersGui(claudeMain), false, 'claude/main now defaults to CLI')
assertEqual(freshGui.prefersGui(claudeWork), true, 'claude/work stays on GUI independently of claude/main')
assertEqual(freshGui.prefersGui({ providerId: 'codex' }), true, 'codex/main stays on GUI independently of claude/main')

// Keyboard navigation matches button order in both GUI-first and CLI-first modes.
const claudeRow = { providerId: 'claude', providerName: 'Claude' }
const guiNav = evalKeyNav({
  providers: [claudeRow],
  removable: () => false,
  defaultIdFor: () => 'claude',
  starred: () => true,
  launches: () => true,
  localLineActions: () => [],
  desktopFor: () => ({ entry: null, name: 'Claude' }),
  prefersGui: () => true
})
assertDeepEqual(guiNav.keyRows[1].map(stop => stop.kind), ['makeToggle', 'providerLaunch', 'providerDesktop'],
  'GUI-preferred row places desktop button at the right edge with terminal immediately to its left')
guiNav.moveKey(0, 1)
guiNav.moveKey(0, 1)
assertEqual(guiNav.keyTarget.kind, 'providerDesktop', 'Down lands on the desktop app button when GUI is preferred')
guiNav.moveKey(-1, 0)
assertEqual(guiNav.keyTarget.kind, 'providerLaunch', 'Left moves from desktop app to terminal button')

const cliNav = evalKeyNav({
  providers: [claudeRow],
  removable: () => false,
  defaultIdFor: () => 'claude',
  starred: () => true,
  launches: () => true,
  localLineActions: () => [],
  desktopFor: () => ({ entry: null, name: 'Claude' }),
  prefersGui: () => false
})
assertDeepEqual(cliNav.keyRows[1].map(stop => stop.kind), ['makeToggle', 'providerDesktop', 'providerLaunch'],
  'CLI-preferred row places terminal button at the right edge with desktop button immediately to its left')
cliNav.moveKey(0, 1)
cliNav.moveKey(0, 1)
assertEqual(cliNav.keyTarget.kind, 'providerLaunch', 'Down lands on the terminal button when CLI is preferred')
cliNav.moveKey(-1, 0)
assertEqual(cliNav.keyTarget.kind, 'providerDesktop', 'Left moves from terminal to desktop app button')
JS
