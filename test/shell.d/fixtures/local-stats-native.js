const fs = require('fs')
const path = require('path')
const vm = require('vm')
const assert = require('assert/strict')
const root = path.resolve(__dirname, '../../..')

const source = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const main = {settings: {}, agents: [], agentIds: [], syncRevision: 0, aggregateData: {},
  syncEffectiveDeviceId: 'fixture', syncEnabled: true, syncDir: '/fixture'}
main.root = main
vm.createContext(main)
vm.runInContext(source.match(/^  function [^\n]*\{(?:[^\n]*\}$|\n[^]*?^  \})/gm).join('\n'), main)
main.syncConfigured = () => true
main.applyAgentListing('grok.json\nlocal.json\ncodex.json\n')
assert.deepEqual(Array.from(main.agentIds), ['codex', 'grok', 'local'])
const engine = {id: 'local', readOnly: true, localLive: {status: 'idle'}, calendarWeek: {totalTokens: 314}, todayTotalTokens: 314,
  accounts: [{id: 'forged'}], limits: [{percent: 1}], balance: {remaining: 5}, accountSwitch: {mode: 'auto'}}
const native = {id: 'local', schemaVersion: 1, hasPromptStats: true, todayTotalTokens: 53, modelUsage: {m: {inputTokens: 53}}}
const legacy = {...native, readOnly: true, usageStatusText: 'Saved observation', accounts: engine.accounts}
assert.deepEqual({...main.routerObservation(legacy)}, {usageStatusText: legacy.usageStatusText})
for (const invalid of [{id: 'grok'}, {readOnly: false}, {usageStatusText: '  '}, {usageStatusText: 1}])
  assert.equal(main.routerObservation({...legacy, ...invalid}), null)
const observer = main.routerObservation({...engine, usageStatusText: 'Use structured data instead'})
assert.deepEqual(Object.keys(observer).sort(), ['calendarWeek', 'localLive'])
assert.equal(observer.calendarWeek.totalTokens, 314)
assert.equal(main.routerObservation(native), null)
assert.equal(main.routerObservation({...engine, id: 'grok'}), null)
main.agents = [{record: native}, {record: {id: 'grok', todayTotalTokens: 7}}]
const exported = main.localSnapshot().providers
assert.equal(exported.local.todayTotalTokens, 53)
assert.equal(exported.grok.todayTotalTokens, 7)
for (const bad of [engine, legacy, {...native, localLive: {}}, {...native, readOnly: true}, {...native, scope: 'account'},
                   {...native, hasPromptStats: false}, {...native, sourceKind: 'local-router'}]) {
  main.agents = [{record: bad}]
  assert.equal(main.localSnapshot().providers.local, undefined)
  main.aggregateData = {providers: {local: bad}}
  assert.equal(main.syncedStatsFor('local'), null)
  const aggregate = main.aggregateSnapshots([{deviceId: 'invalid', providers: {local: bad}}, {deviceId: 'native', providers: exported}])
  assert.equal(aggregate.providers.local.todayTotalTokens, 53)
  assert.deepEqual(Array.from(aggregate.providers.local.devices), ['native'])
}
assert.equal(main.localTranscript(exported.local), true)
assert.equal(main.localTranscript({...exported.local, sourceKind: 'native-local-transcripts'}), true)
assert.equal(main.localTranscript({todayTotalTokens: 314}), false)
console.log('ok - normal Local transcripts sync independently; private engine telemetry has no accounts or sync path')
