#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agents-core.sh"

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

// Picking an agent whose only account has lapsed renews it; a working account,
// or one of several, still leads to naming another.
const choose = new Function('usage', 'signInProviders', 'addChecks', `
  let addStage = 'pick', addProvider = '', renewed = '', started = false
  const addProcess = {running: false}, otherInOpenCode = 'other'
  const signInAgain = p => { renewed = p.providerId }, startAdd = () => { started = true }
  ${signInFunctions}
  ${panelSource.match(/function chooseAddProvider\([^]*?\n  \}/)[0]}
  chooseAddProvider('grok')
  return {addStage, renewed, started}`)
const chooseGrok = (record, state = 'additional') => choose({providerRecord: () => record}, [{providerId: 'grok'}], {grok: state})
const lapsed = {providerId: 'grok', usageStatusText: 'Sign-in expired', accounts: []}
assertDeepEqual(chooseGrok(lapsed), {addStage: 'pick', renewed: 'grok', started: false}, 'a lone lapsed account is signed in again')
assertDeepEqual(chooseGrok({...lapsed, usageStatusText: ''}), {addStage: 'name', renewed: '', started: false}, 'a working account leads to naming another')
assertDeepEqual(chooseGrok({...lapsed, accounts: [{}, {}]}), {addStage: 'name', renewed: '', started: false}, 'one lapsed account of several leads to naming another')
assertDeepEqual(chooseGrok(null), {addStage: 'name', renewed: '', started: false}, 'an account not collected yet leads to naming another')
assertDeepEqual(chooseGrok(lapsed, 'first'), {addStage: 'pick', renewed: '', started: true}, 'a first account signs in without a name')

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
  const collector = fs.readFileSync(root + '/cmd/omarchy-agents/usage/agent_' + name + '.go', 'utf8')
  const help = collector.match(new RegExp('^\\s*' + name + 'AuthHelp\\s*=\\s*"([^"]+)"$', 'm'))
  assert(help && panelSource.includes('case ' + JSON.stringify(help[1]) + ':'), name + ' auth help is translated in the panel')
}
JS

# The panel reads a window out of a label, and that guess cannot survive a
# model name — "Opus 5 (1M context)" parses as a one-minute window. A collector
# that states the title outright is taken at its word.
run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/agents/Panel.qml', 'utf8')
const panelRoot = { nowMs: Date.UTC(2027, 1, 3) }
const start = source.indexOf('function windowIsLong')
const end = source.indexOf('function formatDuration')
assert(start > 0 && end > start, 'agents panel exposes its limit-window helpers')
eval(source.slice(start, end).replaceAll('root.nowMs', 'panelRoot.nowMs'))

assertDeepEqual(
  limitWindows({ limits: [
    { label: 'Session (5-hour)', percent: 0.78, resetsAt: '' },
    { label: 'Opus 5 (1M context) Weekly', title: 'Opus 5 (1M context) Weekly', percent: 0.42, resetsAt: '' }
  ] }),
  [
    { title: 'Session', spanMs: 18000000, percent: 0.78, resetAt: '' },
    { title: 'Opus 5 (1M context) Weekly', spanMs: 604800000, percent: 0.42, resetAt: '' }
  ],
  'agents panel titles a limit off the collector when it states one'
)

assertDeepEqual(
  limitWindows({ limits: [{ label: 'Weekly (7-day)', percent: 0.12, resetsAt: '' }] }),
  [{ title: 'Weekly', spanMs: 604800000, percent: 0.12, resetAt: '' }],
  'agents panel still reads a window out of a label that carries no title'
)

const resetAt = new Date(panelRoot.nowMs + 1000).toISOString()
const dayMs = 86400000
const devin = limitWindows({ providerId: 'devin', limits: [{ label: 'Daily', percent: 0.2, resetsAt: new Date(panelRoot.nowMs + dayMs / 2).toISOString() }] })[0]
assertEqual(devin.title, 'Daily', 'Devin keeps its daily quota distinct from a session')
assertDeepEqual(limitPace(devin, panelRoot.nowMs), { percent: 40 }, 'Devin projects daily usage over 24 hours')
const search = limitWindow('Search (hourly)', 0.25, new Date(panelRoot.nowMs + 30 * 60000).toISOString(), 'Search', 'synthetic')
assertDeepEqual(limitPace(search, panelRoot.nowMs), { percent: 50 }, 'Synthetic projects search usage over one hour')
const modelSession = 'Opus 5 (1M context) Session'
const sessionReset = new Date(panelRoot.nowMs + 3 * 3600000).toISOString()
const opus = limitWindow(modelSession, 0.2, sessionReset, modelSession, 'claude')
assertDeepEqual(limitPace(opus, panelRoot.nowMs), { percent: 50 }, 'Claude model sessions use five hours, not the context size')
assertDeepEqual(limitPace({ ...opus, percent: 0.07 }, Date.parse(sessionReset) - opus.spanMs + 21 * 60000),
  { percent: 100 }, '7% after 21 minutes runs out exactly at the five-hour reset')
const agySession = { label: 'Claude/GPT Session', title: 'Claude/GPT Session', percent: 0.3, resetsAt: new Date(panelRoot.nowMs + 4 * 3600000).toISOString() }
const standalone = displayWindows({ providerId: 'agy', limits: [agySession] })[0]
assertEqual(limitPace(standalone, panelRoot.nowMs), null, 'Antigravity can label a weekly bucket with no window as Claude/GPT Session')
assertEqual(standalone.resetAt, agySession.resetsAt, 'an ambiguous Antigravity window keeps its countdown')
const gemini = limitWindow('Session (5-hour)', 0.2, sessionReset, 'Session', 'agy')
assertDeepEqual(limitPace(gemini, panelRoot.nowMs), { percent: 50 }, 'Antigravity still projects a stated five-hour session')
const weekly = displayWindows({ providerId: 'agy', limits: [
  { label: 'Weekly (7-day)', title: 'Weekly', percent: 0.52, resetsAt: new Date(panelRoot.nowMs + 3 * dayMs).toISOString() },
  { label: 'Claude/GPT Weekly', title: 'Claude/GPT Weekly', percent: 0.815, resetsAt: new Date(panelRoot.nowMs + 23 * 3600000).toISOString() }
] })[0]
assertDeepEqual(limitPace(weekly.scoped[0], panelRoot.nowMs), { percent: 94 }, 'a model marker forecasts from its own reset, not the row’s')
const scopedLines = source.match(/for \(var i = 0; i < compact\.scoped\.length[^]*?\n        \}/)[0]
const strings = requireFromRoot('default/i18n/en/shell.json')
const message = (text, n = 1) => text.includes('%' + n)
  ? { arg: value => message(text.replace('%' + n, value), n + 1) } : text
const Commons = { I18n: { t: key => message(strings[key]), formatNumber: String } }
const tooltip = new Function('Commons', 'root', 'compact', 'var lines = []; ' + scopedLines + '; return lines')
const markerTooltip = marker => tooltip(Commons, { resetMsFor, limitPace, paceText, formatDuration: String, scopedAllowanceText: m => m.title },
  { window: weekly, resetMs: resetMsFor(weekly), scoped: [marker], fetchedAt: panelRoot.nowMs })
const marker = weekly.scoped[0]
const countdown = String(23 * 3600000)
const forecast = strings['agents.paceAtReset'].replace('%1', '94')
assertDeepEqual(markerTooltip(marker), [marker.title, strings['agents.countdownWithPace'].replace('%1', countdown).replace('%2', forecast)],
  'the tooltip pairs the model’s own countdown with its forecast')
assertDeepEqual(markerTooltip({ ...marker, percent: 1 }), [marker.title, countdown],
  'a spent model keeps its own reset countdown without a forecast')

const cursor = limitWindow('Included total', 0.2, new Date(panelRoot.nowMs + 3.5 * dayMs).toISOString(), 'Weekly', 'cursor')
assertDeepEqual(limitPace(cursor, panelRoot.nowMs), { percent: 40 }, 'Cursor states its weekly window in the title only')
const credits = { label: 'Included credits', title: 'Monthly', percent: 0.3, resetsAt: '2027-10-01T09:30:00Z' }
const ollama = displayWindows({ providerId: 'ollama', limits: [credits] })[0]
assertEqual(limitPace(ollama, Date.UTC(2027, 8, 16, 9, 30)), null, 'an Ollama plan switch can reset credits mid-cycle')
assertEqual(ollama.resetAt, credits.resetsAt, 'Ollama keeps the original renewal countdown')
const march = Date.UTC(2027, 2, 1)
const budget = { label: 'Budget', title: 'Monthly', percent: 0.1, resetsAt: new Date(march).toISOString() }
const kimi = limitWindow('3d limit', 0.25, new Date(panelRoot.nowMs + 2 * dayMs).toISOString(), undefined, 'kimi')
assertEqual(kimi.title, '3d limit', 'Kimi keeps its day count instead of calling it a session')
assertDeepEqual(limitPace(kimi, panelRoot.nowMs), { percent: 75 }, 'Kimi projects usage over the stated number of days')
for (const [label, title] of [['Monthly total', undefined], ['Monthly code', 'Code Monthly']]) {
  const row = displayWindows({ providerId: 'kimi', limits: [{ ...budget, label, title }] })[0]
  assertEqual(limitPace(row, panelRoot.nowMs), null, 'Kimi does not distinguish a 30-day cycle from an anniversary reset for ' + label)
}
const go = limitWindows({ providerId: 'opencode', limits: [{ label: 'Monthly', percent: 0.1, resetsAt: budget.resetsAt }] })[0]
assertEqual(limitPace(go, panelRoot.nowMs), null, 'OpenCode Go can prorate the first month')
for (const [label, title] of [['Included total', 'Monthly'], ['On-demand $1.00 / $10.00', 'On-demand $1.00 / $10.00 Monthly']]) {
  const row = displayWindows({ providerId: 'cursor', limits: [{ ...budget, label, title }] })[0]
  assertEqual(limitPace(row, panelRoot.nowMs), null, 'Cursor reports only the billing cycle end for ' + label)
}
const kimchi = limitWindows({ providerId: 'kimchi', limits: [budget] })[0]
assertEqual(limitPace(kimchi, panelRoot.nowMs), null, 'a Kimchi budget ending March 1 could have started January 30')
const kimchiWeekly = limitWindow('Budget', 0.17, '2027-02-09T12:00:00Z', 'Weekly', 'kimchi')
assertEqual(limitPace(kimchiWeekly, Date.UTC(2027, 1, 3, 12)), null, 'Kimchi also labels a seven-and-a-half-day budget Weekly')
assertEqual(kimchiWeekly.resetAt, '2027-02-09T12:00:00Z', 'Kimchi keeps the budget countdown')
const grok = limitWindows({ providerId: 'grok', limits: [{ label: 'Monthly', percent: 0.1, resetsAt: budget.resetsAt }] })[0]
assertEqual(limitPace(grok, panelRoot.nowMs), null, 'a Grok billing period ending March 1 need not start February 1')
const local = { label: 'Monthly allowance (est.)', percent: 0.0503, resetsAt: budget.resetsAt }
const copilot = { providerId: 'copilot', limits: [local], limitsFetchedAt: 0, updatedAt: '2027-02-02T09:50:00Z' }
const allowance = displayWindows(copilot)[0]
assertEqual(limitPace(allowance, limitReadingTime(copilot)), null, 'a cached Copilot estimate has no measurement time to forecast from')
assertEqual(allowance.resetAt, local.resetsAt, 'an untimed estimate keeps its countdown')
assertEqual(limitReadingTime({ ...copilot, limitsFetchedAt: march - dayMs }), march - dayMs, 'a measured quota keeps its timestamp')
const feb = windowSpanMs('Monthly allowance', march)
assertEqual(feb, 28 * dayMs, 'February calendar allowance')
assertDeepEqual(limitPace({ spanMs: feb, percent: 0.1, resetAt: new Date(march).toISOString() }, Date.UTC(2027, 1, 3)),
  { early: 8 * dayMs }, '10% after two February days runs out eight days early')
assertEqual(windowSpanMs('Monthly', Date.UTC(2028, 2, 1)), 29 * dayMs, 'leap February')
assertEqual(windowSpanMs('Monthly', Date.UTC(2027, 0, 1)), 31 * dayMs, 'year boundary')
assertEqual(windowSpanMs('Monthly', Date.UTC(2027, 2, 15)), 0, 'unknown billing cycle start')
assertEqual(windowSpanMs('Monthly (30-day)', march), 30 * dayMs, 'fixed thirty-day window')
const sample = { spanMs: 2000, percent: 0.16, resetAt }
assertDeepEqual(limitPace(sample, panelRoot.nowMs), { percent: 32 }, 'projects use at reset')
assertDeepEqual(limitPace({ ...sample, percent: 0.8 }, panelRoot.nowMs), { early: 750 }, 'time short of reset')
assertEqual(limitPace(sample, panelRoot.nowMs - 1000), null, 'no elapsed time')
assertEqual(limitPace(sample, panelRoot.nowMs - 901), null, 'an initial burst before 5% of the window gives no forecast')
assertDeepEqual(limitPace(sample, panelRoot.nowMs - 900), { early: 1375 }, 'forecasts start at 5% of the window')
assertEqual(limitPace({ ...sample, spanMs: 0 }, panelRoot.nowMs), null, 'unknown period')
assertEqual(limitPace({ ...sample, percent: 1 }, panelRoot.nowMs), null, 'already spent')

// One long countdown must not take the meter away from every row.
const columns = source.match(/id: limitRows[^]*?readonly property var columns: \{([^]*?)\n        \}/)[1]
const measure = new Function('section', 'root', 'Style', 'count', 'itemAt', columns)
const layoutFor = rows => measure({ width: 305 }, { labelColumnRatio: 0.34 }, { space: px => px }, rows.length, i => rows[i])
const short = { titleWidth: 48, countdownWidth: 60, pace: '75%', forecastWidth: 120 }
const long = { ...short, countdownWidth: 216, forecastWidth: 276 }
const fitted = layoutFor([short])
assert(fitted.showPace && fitted.valueWidth >= short.forecastWidth, 'a fitting forecast appears next to the countdown')
const mixed = layoutFor([short, long])
assert(!mixed.showPace, 'a long countdown takes priority over another row’s forecast')
assert(mixed.valueWidth >= short.countdownWidth && 305 * (1 - 0.34) - 20 - mixed.valueWidth >= 40,
  'the shared column leaves room for both a short countdown and a 40px meter')

const measured = { limits: [{ label: 'Session (5-hour)', percent: 0.78, resetsAt: resetAt }] }
assertEqual(limitWindows(measured)[0].percent, 0.78, 'usage remains until the reset time')
panelRoot.nowMs += 1000
assertDeepEqual(limitWindows(measured), [{ title: 'Session', spanMs: 18000000, percent: 0, resetAt: '' }], 'usage resets at the deadline while the panel stays open')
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
    { title: 'Session', spanMs: 18000000, percent: 0.94, resetAt: '', scoped: [] },
    { title: 'Weekly', spanMs: 604800000, percent: 0.25, resetAt: 'w', scoped: [{ title: 'Fable', spanMs: 604800000, percent: 0.09, resetAt: 'w' }] },
    { title: 'Opus Monthly', spanMs: 0, percent: 0.5, resetAt: '', scoped: [] }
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
  { title: 'Weekly', spanMs: 604800000, percent: 0.6, resetAt: '', scoped: [{ title: 'Claude/GPT', spanMs: 604800000, percent: 1, resetAt: '' }] },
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
  dragProviderId: 'codex', dragProviders: [], settling: false
}
let writes = []
const dropAnimation = {stop() {}, restart() {}}
const usage = {moveProvider: (id, to) => writes.push([id, to])}
const Style = {duration: () => 0}
const Qt = {callLater() {}}
for (const name of ['dragProviderOver', 'resetProviderDrag', 'finishProviderDrag', 'settleProviderDrag']) {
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

assertEqual(
  localMeter({ unit: 'inactive', fits: false, fit_reason: 'Needs 48 GiB memory (only 21.0 GiB free)' }, false).title,
  'Needs 48 GiB memory (only 21.0 GiB free)',
  'a stopped model that does not fit says how much memory it is short'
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
  addSigningIn: true,
  addReopens: false,
  addResult: '',
  addStage: 'running',
  addProvider: 'claude',
  addProviderEntry: null,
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

// The panel gets out of the way of an install's notification, and comes back
// for a sign-in that shows a code, unless it was closed all along.
for (const [provider, opened, reopens] of [['claude', true, false], ['codex', true, false], ['agy', true, false], ['grok', true, true], ['grok', false, false]]) {
  Object.assign(pasteState, { addProvider: provider, addStage: 'pick', addSigningIn: false, addReopens: false, addStatus: '' })
  Object.assign(pasteState.root, { opened, close() { this.opened = false }, open() { this.opened = true } })
  handleAddLine('@@omarchy install Installing')
  assertDeepEqual([pasteState.root.opened, pasteState.addStage, pasteState.addStatus], [false, 'pick', 'Installing'], provider + ' goes from the picker to its install, with nothing in between')
  handleAddLine('@@omarchy status Sign in')
  assertDeepEqual([pasteState.root.opened, pasteState.addStage, pasteState.addSigningIn], [reopens, 'running', true], provider + (reopens ? ' brings the panel back' : ' leaves the panel closed') + ' to sign in')
}

// Backing out right after a pick, before anything shows, still cancels it.
for (const [stage, running, after] of [['more', true, ''], ['', true, ''], ['more', false, 'pick']]) {
  const signals = []
  const state = { addStage: stage, addProvider: running ? 'deepseek' : '', addReauth: false, addCheckingCode: false,
    addProcess: { running, signal: s => signals.push(s) }, root: { focusKeys() {} } }
  new Function('with (this) { ' + fn('cancelAdd') + '\nreturn cancelAdd }').call(state)()
  assertDeepEqual([state.addStage, state.addProvider, signals], [after, '', running ? [15] : []], 'backing out of "' + stage + '"' + (running ? ' cancels a setup that is starting' : ' steps back to the picker'))
}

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
const sectionsModelExpr = source.match(/id: providerSections[\s\S]*?model: ([^\n]+)/)[1]
const evalPanelState = new Function(
  'addStage', 'usage', 'anySignedIn', 'localModels', 'localModelLines', 'localModelState', 'settingUpLocal', 'providers',
  fn('localSettingUp') + '\n' +
  'const hasIndexLocalModel = ' + propExpr('hasIndexLocalModel') + '\n' +
  'const blankSlate = ' + propExpr('blankSlate') + '\n' +
  'const indexShown = ' + propExpr('indexShown') + '\n' +
  'const root = { addStage, blankSlate, indexShown, providers }\n' +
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
assertDeepEqual(downloadingView.sections, [], 'downloading a first local model does not duplicate it in providerSections')

const firstLoadView = evalPanelView({
  localModels: { inkling: { kind: 'text', unit: 'activating' } },
  localModelLines: [inklingLine],
  settingUpLocal: 'inkling',
  providers: [inklingLine]
})
assertEqual(firstLoadView.blankSlate, true, 'first-time loading started from the picker stays on the blank-slate picker')
assertDeepEqual(firstLoadView.sections, [], 'first-time loading started from the picker does not duplicate in providerSections')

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
assertDeepEqual(pairedView.sections, [pairedLine], 'an added paired tailnet model shows in providerSections')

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
{
  const enabled = mainSourceForUpdate.match(/function providerEnabled\(id\) \{[^]*?\n  \}/)[0]
  const body = mainSourceForUpdate.match(/readonly property bool nearLimit: \{([^]*?)\n  \}/)[1]
  const check = new Function('agents', 'settings', 'dataRevision', enabled + '\n' + body)
  const cached = [{record: {id: 'a', accounts: [{}, {}], limits: [{percent: 0.88}]}}]
  assertEqual(check(cached, {providers: {a: {enabled: false}}}, 1), false, 'disabled stale limits leave normal cadence')
  assertEqual(check(cached, {}, 2), true, 'enabled providers still trigger an early refresh')
}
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
    localLogsShown: () => false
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

const sectionRemoveBlock = source.match(/id: sectionRemove[\s\S]*?\n        \}/)[0]
assert(sectionRemoveBlock.includes('hasCursor: root.hasKey("providerRemove", section.providerIndex)'), 'sectionRemove draws the keyboard cursor ring')
assert(sectionRemoveBlock.includes('root.hoverAt("providerRemove", section.providerIndex)'), 'sectionRemove syncs hover with the keyboard cursor')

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
for (const [providerId, name] of [['claude', 'Claude'], ['codex', 'ChatGPT'], ['agy', 'Antigravity'], ['opencode', 'OpenCode']]) {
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
assertEqual(cnGui.prefersGui({ providerId: 'opencode' }), true, 'cn installs still offer OpenCode, which is reachable there')

// An only account is remembered under main, whatever its id, as the Agent
// hotkey looks it up.
assertEqual(freshGui.usage.launchModeKey({ providerId: 'claude', accounts: [{ id: 'work' }] }), 'claude/main',
  'an only account is keyed as main')

// Clicking GUI remembers gui for that account and delegates to omarchy-agent-desktop.
freshGui.launchDesktop({ providerId: 'codex' })
assertDeepEqual(freshGui.modeCalls, [['codex/main', 'gui']], 'launching desktop app remembers gui preference for that account')
assertDeepEqual(freshGui.execCalls, [['omarchy-agent-desktop', 'codex']],
  'GUI launch delegates to omarchy-agent-desktop')
freshGui.launchDesktop({ providerId: 'claude', account: { id: 'work', active: false } })
assertDeepEqual(freshGui.execCalls[1], ['omarchy-agent-desktop', 'claude', '--account', 'work'],
  'multi-account GUI launch forwards --account to omarchy-agent-desktop')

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

# Exercise the panel's actual Text layout, not just the width allotted to it.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping countdown wrapping"
  exit 0
fi

qml_fixture_scratch
cat >"$QML_FIXTURE_TMP/tst_countdown.qml" <<QML
import QtQuick
import QtTest

TestCase {
  id: compact
  name: "Countdown"
  property var root: ({ dim: "gray", fontFamily: "monospace" })
  property var columns: ({ showPace: false, valueWidth: 60 })
  property string countdown: "12d 23h 59m"

  Text {
$(sed -n '/^      id: compactValue$/,/^    }$/ { s/Style.font.bodySmall/14/; p; }' "$ROOT/shell/plugins/agents/Panel.qml")

  function test_long_countdown() {
    compare(compactValue.text, countdown)
    verify(compactValue.lineCount > 1, "countdown did not wrap")
    verify(!compactValue.truncated)
    verify(compactValue.contentWidth <= compactValue.width)
  }
}
QML

output=$(QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qml_test_runner" -input "$QML_FIXTURE_TMP/tst_countdown.qml" -o -,txt 2>&1) ||
  fail "a long countdown wraps inside its column" "$output"
pass "a long countdown wraps inside its column"
