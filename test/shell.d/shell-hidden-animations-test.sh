#!/bin/bash
# omarchy:exclusive
# Needs quiet input on the nested compositor for IdleMonitor idle/resume assertions.

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const strict = require('assert/strict')

const shellSource = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const serviceApiSource = fs.readFileSync(path.join(root, 'shell/services/PluginFirstPartyServiceApi.qml'), 'utf8')
const extractFn = (name) => {
  const m = shellSource.match(new RegExp(`^  function ${name}\\([^]*?^  \\}`, 'm'))
  if (!m) throw new Error(`missing function ${name} in shell/shell.qml`)
  return m[0]
}
const refreshPowerProfileMatch = serviceApiSource.match(/^  function refreshPowerProfile\([^]*?^  \}/m)
if (!refreshPowerProfileMatch) throw new Error('missing function refreshPowerProfile in PluginFirstPartyServiceApi.qml')

let refreshPowerProfileCalls = 0
const batteryService = {
  screenOn: true,
  activePowerProfile: 'balanced',
  chargeLimitSignals: 0,
  refreshPowerProfile() { refreshPowerProfileCalls++ },
}
const mediaService = {
  screenOn: false,
  activePowerProfile: 'leak',
  chargeLimitSignals: 99,
  refreshPowerProfile() { throw new Error('non-battery proxy must not invoke refreshPowerProfile') },
}
const installedPlugins = {
  'user.voice': { id: 'user.voice', omarchy: { clonedFrom: 'omarchy.voice' } },
  'user.dock': { id: 'user.dock', omarchy: { clonedFrom: 'omarchy.dock' } },
  'user.power': { id: 'user.power', omarchy: { clonedFrom: 'omarchy.power' } },
  'user.tailscale': { id: 'user.tailscale', omarchy: { clonedFrom: 'omarchy.tailscale' } },
  'user.service': { id: 'user.service', kinds: ['service'] },
  'user.other': { id: 'user.other' },
  'user.bar': { id: 'user.bar', kinds: ['bar'] },
}
const configuredBarEntries = new Set(['user.power', 'user.tailscale'])

const makeBindable = (initial) => {
  const bindings = {}
  const obj = Object.assign({}, initial, { destroy() {} })
  return new Proxy(obj, {
    set(target, prop, value) {
      if (value && value.__binding) {
        bindings[prop] = value.fn
        return true
      }
      delete bindings[prop]
      target[prop] = value
      return true
    },
    get(target, prop) {
      if (prop in bindings) return bindings[prop]()
      return target[prop]
    },
  })
}

const ctx = {
  Qt: { binding: (fn) => ({ __binding: true, fn }) },
  Util: { isPlainObject: (v) => !!v && typeof v === 'object' && !Array.isArray(v) },
  _pluginFirstPartyServiceApis: {},
  _pluginShellApis: {},
  _pluginShellApiDescriptors: {},
  _pluginAppLibraryApis: {},
  _pluginBarEntryShellApis: {},
  pluginFirstPartyServiceApiComponent: {
    createObject: (_, props) => {
      const proxy = makeBindable(Object.assign({
        screenOn: true,
        activePowerProfile: '',
        chargeLimitSignals: 0,
        _refreshPowerProfile: null,
      }, props))
      const methodCtx = vm.createContext({
        get serviceId() { return proxy.serviceId },
        get _refreshPowerProfile() { return proxy._refreshPowerProfile },
      })
      vm.runInContext(refreshPowerProfileMatch[0], methodCtx)
      proxy.refreshPowerProfile = methodCtx.refreshPowerProfile
      return proxy
    },
  },
  pluginShellApiComponent: {
    createObject: (_, props) => {
      const api = makeBindable(Object.assign({ sessionLocked: false }, props))
      api.firstPartyServiceFor = (id) =>
        api._firstPartyServiceLookup ? api._firstPartyServiceLookup(String(id || '')) : null
      return api
    },
  },
  shell: {
    sessionLocked: false,
    pluginRegistry: {
      installedPlugins,
      resolveEnabledId: (id) => id,
    },
    serviceFor: (id) => (id === 'omarchy.battery' ? batteryService : (id === 'omarchy.media' ? mediaService : null)),
    manifestHasKind: (m, kind) => !!(m && Array.isArray(m.kinds) && m.kinds.includes(kind)),
    pluginHasBarCapabilities: (m) => !!(m && Array.isArray(m.kinds) && m.kinds.includes('bar')),
    pluginAppLibraryFor: () => null,
    pluginBarStateFor: () => null,
    publicBarConfig: () => ({}),
    publicConfigFor: () => ({}),
    pluginOwnsTarget: () => false,
    pluginServiceFor: () => null,
    pluginShellForBarEntry: () => null,
    barPluginMayControl: () => false,
    pluginCloneMaySummon: () => false,
    barEntryConfigured: (id) => configuredBarEntries.has(String(id || '')),
    mutatePluginBarConfig: () => false,
  },
}

vm.createContext(ctx)
vm.runInContext([
  extractFn('pluginCloneMayReadBattery'),
  extractFn('pluginCloneMayReadSessionLock'),
  extractFn('pluginFirstPartyServiceFor'),
  extractFn('pluginShellCapabilityProfile'),
  extractFn('cacheWithoutKey'),
  extractFn('cacheWithoutPrefix'),
  extractFn('revokePluginShellApi'),
  extractFn('createScopedPluginShell'),
  extractFn('pluginShellForBarEntry'),
].join('\n'), ctx)

for (const name of [
  'pluginCloneMayReadBattery',
  'pluginCloneMayReadSessionLock',
  'pluginFirstPartyServiceFor',
  'pluginShellCapabilityProfile',
  'cacheWithoutKey',
  'cacheWithoutPrefix',
  'revokePluginShellApi',
  'createScopedPluginShell',
  'pluginShellForBarEntry',
]) {
  ctx.shell[name] = ctx[name]
}

const voiceApi = ctx.createScopedPluginShell(installedPlugins['user.voice'], 'user.voice', true, false)
const voiceBattery = voiceApi.firstPartyServiceFor('omarchy.battery')
strict.ok(voiceBattery !== null, 'cloned omarchy.voice receives narrow battery proxy')
strict.equal(voiceBattery.screenOn, true, 'battery proxy starts with screenOn=true')
batteryService.screenOn = false
strict.equal(voiceBattery.screenOn, false, 'battery proxy tracks screenOn=false')
batteryService.screenOn = true
strict.equal(voiceBattery.screenOn, true, 'battery proxy tracks screenOn=true')
strict.equal(voiceApi.sessionLocked, false, 'cloned omarchy.voice starts unlocked')
ctx.shell.sessionLocked = true
strict.equal(voiceApi.sessionLocked, true, 'cloned omarchy.voice tracks sessionLocked=true')
ctx.shell.sessionLocked = false
strict.equal(voiceApi.sessionLocked, false, 'cloned omarchy.voice tracks sessionLocked=false')
strict.equal(voiceApi.firstPartyServiceFor('omarchy.media'), null, 'cloned omarchy.voice does not receive bar-only services')
strict.equal(voiceApi.firstPartyServiceFor('omarchy.polkit'), null, 'cloned omarchy.voice cannot reach auth services')

const dockApi = ctx.createScopedPluginShell(installedPlugins['user.dock'], 'user.dock', true, false)
const dockBattery = dockApi.firstPartyServiceFor('omarchy.battery')
strict.ok(dockBattery !== null, 'cloned omarchy.dock receives narrow battery proxy')
ctx.shell.sessionLocked = true
strict.equal(dockApi.sessionLocked, true, 'cloned omarchy.dock tracks sessionLocked=true')
const dockProfileBefore = ctx.pluginShellCapabilityProfile(installedPlugins['user.dock'], true, false)
installedPlugins['user.dock'] = { id: 'user.dock' }
strict.equal(dockApi.sessionLocked, false, 'removing clone metadata revokes dock sessionLocked')
strict.equal(dockApi.firstPartyServiceFor('omarchy.battery'), null, 'removing clone metadata revokes dock battery proxy')
const dockProfileAfter = ctx.pluginShellCapabilityProfile(installedPlugins['user.dock'], true, false)
strict.notEqual(dockProfileBefore, dockProfileAfter, 'capability profile changes when dock clone access is revoked')
ctx.shell.sessionLocked = false

const powerApi = ctx.createScopedPluginShell(installedPlugins['user.power'], 'user.power', true, false)
const powerBattery = powerApi.firstPartyServiceFor('omarchy.battery')
strict.ok(powerBattery !== null, 'cloned omarchy.power receives narrow battery proxy')
strict.equal(powerBattery.screenOn, true, 'cloned power battery proxy reads screenOn')
strict.equal(powerBattery.activePowerProfile, 'balanced', 'cloned power battery proxy reads activePowerProfile')
batteryService.activePowerProfile = 'performance'
strict.equal(powerBattery.activePowerProfile, 'performance', 'cloned power battery proxy tracks activePowerProfile updates')
batteryService.activePowerProfile = 'balanced'
strict.equal(powerBattery.chargeLimitSignals, 0, 'cloned power battery proxy reads chargeLimitSignals')
batteryService.chargeLimitSignals = 2
strict.equal(powerBattery.chargeLimitSignals, 2, 'cloned power battery proxy tracks chargeLimitSignals updates')
batteryService.chargeLimitSignals = 0
powerBattery.refreshPowerProfile()
strict.equal(refreshPowerProfileCalls, 1, 'cloned power battery proxy forwards refreshPowerProfile()')
ctx.shell.sessionLocked = true
strict.equal(powerApi.sessionLocked, true, 'cloned omarchy.power tracks sessionLocked=true')
const powerProfileBefore = ctx.pluginShellCapabilityProfile(installedPlugins['user.power'], true, false)
installedPlugins['user.power'] = { id: 'user.power' }
strict.equal(powerApi.sessionLocked, false, 'removing clone metadata revokes power sessionLocked')
strict.equal(powerApi.firstPartyServiceFor('omarchy.battery'), null, 'removing clone metadata revokes power battery proxy')
const powerProfileAfter = ctx.pluginShellCapabilityProfile(installedPlugins['user.power'], true, false)
strict.notEqual(powerProfileBefore, powerProfileAfter, 'capability profile changes when power clone access is revoked')
ctx.shell.sessionLocked = false

const tailscaleApi = ctx.createScopedPluginShell(installedPlugins['user.tailscale'], 'user.tailscale', true, false)
const tailscaleBattery = tailscaleApi.firstPartyServiceFor('omarchy.battery')
strict.ok(tailscaleBattery !== null, 'cloned omarchy.tailscale receives narrow battery proxy')
ctx.shell.sessionLocked = true
strict.equal(tailscaleApi.sessionLocked, true, 'cloned omarchy.tailscale tracks sessionLocked=true')
const tailscaleProfileBefore = ctx.pluginShellCapabilityProfile(installedPlugins['user.tailscale'], true, false)
installedPlugins['user.tailscale'] = { id: 'user.tailscale' }
strict.equal(tailscaleApi.sessionLocked, false, 'removing clone metadata revokes tailscale sessionLocked')
strict.equal(tailscaleApi.firstPartyServiceFor('omarchy.battery'), null, 'removing clone metadata revokes tailscale battery proxy')
const tailscaleProfileAfter = ctx.pluginShellCapabilityProfile(installedPlugins['user.tailscale'], true, false)
strict.notEqual(tailscaleProfileBefore, tailscaleProfileAfter, 'capability profile changes when tailscale clone access is revoked')
ctx.shell.sessionLocked = false

const serviceApi = ctx.createScopedPluginShell(installedPlugins['user.service'], 'user.service', true, false)
strict.equal(serviceApi.firstPartyServiceFor('omarchy.battery'), null, 'ordinary service plugin receives no battery proxy')
ctx.shell.sessionLocked = true
strict.equal(serviceApi.sessionLocked, true, 'service plugin tracks sessionLocked=true')
const serviceProfileBefore = ctx.pluginShellCapabilityProfile(installedPlugins['user.service'], true, false)
installedPlugins['user.service'] = { id: 'user.service', kinds: ['bar-widget'] }
strict.equal(serviceApi.sessionLocked, false, 'removing service kind revokes service sessionLocked')
const serviceProfileAfter = ctx.pluginShellCapabilityProfile(installedPlugins['user.service'], true, false)
strict.notEqual(serviceProfileBefore, serviceProfileAfter, 'capability profile changes when service sessionLocked access is revoked')
ctx.shell.sessionLocked = false

const barEntryApi = ctx.pluginShellForBarEntry('user.bar:slot', 'user.power')
strict.ok(barEntryApi !== null, 'configured bar entry receives replacement-bar entry facade')
strict.equal(barEntryApi.firstPartyServiceFor('omarchy.battery'), null, 'replacement-bar entry facade remains service-less')
ctx.shell.sessionLocked = true
strict.equal(barEntryApi.sessionLocked, true, 'replacement-bar entry facade tracks sessionLocked=true while configured')
configuredBarEntries.delete('user.power')
strict.equal(barEntryApi.sessionLocked, false, 'removing bar entry from config revokes entry facade sessionLocked')
ctx.shell.sessionLocked = false

const profileBefore = ctx.pluginShellCapabilityProfile(installedPlugins['user.voice'], true, false)
installedPlugins['user.voice'] = { id: 'user.voice' }
strict.equal(voiceApi.firstPartyServiceFor('omarchy.battery'), null, 'removing clone metadata revokes battery proxy')
ctx.shell.sessionLocked = true
strict.equal(voiceApi.sessionLocked, false, 'removing clone metadata revokes voice sessionLocked')
ctx.shell.sessionLocked = false
const profileAfter = ctx.pluginShellCapabilityProfile(installedPlugins['user.voice'], true, false)
strict.notEqual(profileBefore, profileAfter, 'capability profile changes when clone battery access is revoked')

const otherApi = ctx.createScopedPluginShell(installedPlugins['user.other'], 'user.other', true, false)
strict.equal(otherApi.firstPartyServiceFor('omarchy.battery'), null, 'ordinary third-party plugin receives no battery proxy')
ctx.shell.sessionLocked = true
strict.equal(otherApi.sessionLocked, false, 'ordinary third-party plugin receives no sessionLocked state')
ctx.shell.sessionLocked = false

const barApi = ctx.createScopedPluginShell(installedPlugins['user.bar'], 'user.bar', true, true)
const barBattery = barApi.firstPartyServiceFor('omarchy.battery')
strict.ok(barBattery !== null, 'full-bar plugin receives narrow battery proxy')
batteryService.screenOn = false
strict.equal(barBattery.screenOn, false, 'full-bar battery proxy tracks screenOn')
batteryService.screenOn = true
strict.equal(barBattery.activePowerProfile, 'balanced', 'full-bar battery proxy reads activePowerProfile')
barBattery.refreshPowerProfile()
strict.equal(refreshPowerProfileCalls, 2, 'full-bar battery proxy forwards refreshPowerProfile()')
const barMedia = barApi.firstPartyServiceFor('omarchy.media')
strict.ok(barMedia !== null, 'full-bar plugin receives media proxy')
strict.equal(barMedia.screenOn, true, 'non-battery proxy does not bind screenOn from another service')
strict.equal(barMedia.activePowerProfile, '', 'non-battery proxy does not bind activePowerProfile from another service')
strict.equal(barMedia.chargeLimitSignals, 0, 'non-battery proxy does not bind chargeLimitSignals from another service')
strict.equal(barMedia._refreshPowerProfile, null, 'non-battery proxy omits _refreshPowerProfile callback')
barMedia.refreshPowerProfile()
strict.equal(refreshPowerProfileCalls, 2, 'non-battery proxy refreshPowerProfile() is a no-op')
ctx.shell.sessionLocked = true
strict.equal(barApi.sessionLocked, true, 'full-bar plugin tracks sessionLocked=true')
ctx.shell.sessionLocked = false
strict.equal(barApi.sessionLocked, false, 'full-bar plugin tracks sessionLocked=false')

pass('createScopedPluginShell scopes battery proxy and sessionLocked to authorized facades')
JS

require_quickshell "shell hidden animations and timers test"
require_command flock
require_command wtype

qml_fixture_scratch

calls_file="$QML_FIXTURE_TMP/battery-status-calls.log"
profile_set_calls_file="$QML_FIXTURE_TMP/profile-set-calls.log"
dpms_state_file="$QML_FIXTURE_TMP/dpms-state"
dpms_calls_file="$QML_FIXTURE_TMP/dpms-calls.log"
: >"$calls_file"
: >"$profile_set_calls_file"
: >"$dpms_calls_file"
printf 'false\n' >"$dpms_state_file"

cat >"$QML_FIXTURE_TMP/bin/hyprctl" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${1:-} == "monitors" && ${2:-} == "-j" ]]; then
  dpms=$(cat "$OMARCHY_QML_TEST_DPMS_STATE" 2>/dev/null || echo "false")
  exec 9>>"$OMARCHY_QML_TEST_DPMS_CALLS"
  flock 9
  printf '%s\n' "$dpms" >&9
  flock -u 9
  printf '[{"name":"eDP-1","disabled":false,"dpmsStatus":%s}]\n' "$dpms"
  exit 0
fi
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/busctl" <<'STUB'
#!/bin/bash
printf '{"type":"s","data":"balanced"}\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-battery-status" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_BATTERY_CALLS"
flock 9
printf '%s\n' "$*" >&9
flock -u 9
printf 'percentage\t60%%\nrate\t15.0W\nlimit_supported\t0\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-powerprofiles-list" <<'STUB'
#!/bin/bash
printf 'power-saver\t0\nbalanced\t1\nperformance\t0\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-powerprofiles-set" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_PROFILE_SET_CALLS"
flock 9
printf '%s\n' "$*" >&9
flock -u 9
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/tailscale" <<'STUB'
#!/bin/bash
case "${1:-}" in
  status)
    printf '{"BackendState":"Running","AuthURL":"","TailscaleIPs":["100.74.97.73"],"Self":{"HostName":"self-host","DNSName":"self-host.tail1234.ts.net.","TailscaleIPs":["100.74.97.73"],"UserID":1001},"Peer":{"exit-1":{"ID":"exit-1","HostName":"exit-box","DNSName":"exit-box.tail1234.ts.net.","TailscaleIPs":["100.1.1.2"],"Online":true,"OS":"linux","ExitNodeOption":true,"ExitNode":false,"UserID":1001}}}\n'
    ;;
  switch)
    printf '[{"id":"acc-1","tailnet":"work.ts.net","account":"me@example.com","selected":true}]\n'
    ;;
  exit-node)
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-tailscale-bridge" <<'STUB'
#!/bin/bash
printf '[]\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-dock" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-voice" <<'STUB'
#!/bin/bash
exit 0
STUB

chmod +x \
  "$QML_FIXTURE_TMP/bin/hyprctl" \
  "$QML_FIXTURE_TMP/bin/busctl" \
  "$QML_FIXTURE_TMP/bin/omarchy-battery-status" \
  "$QML_FIXTURE_TMP/bin/omarchy-powerprofiles-list" \
  "$QML_FIXTURE_TMP/bin/omarchy-powerprofiles-set" \
  "$QML_FIXTURE_TMP/bin/tailscale" \
  "$QML_FIXTURE_TMP/bin/omarchy-tailscale-bridge" \
  "$QML_FIXTURE_TMP/bin/omarchy-dock" \
  "$QML_FIXTURE_TMP/bin/omarchy-voice"

OMARCHY_QML_TEST_BATTERY_CALLS="$calls_file" \
  OMARCHY_QML_TEST_PROFILE_SET_CALLS="$profile_set_calls_file" \
  OMARCHY_QML_TEST_DPMS_STATE="$dpms_state_file" \
  OMARCHY_QML_TEST_DPMS_CALLS="$dpms_calls_file" \
  run_qml_fixture shell-hidden-animations "hidden, tucked, locked, and screen-off shell animations stay paused" Ui Commons services

if grep -Eq 'TypeError|onActivePowerProfileChanged|onChargeLimitSignalsChanged' "$QML_FIXTURE_LOG"; then
  grep -En 'TypeError|onActivePowerProfileChanged|onChargeLimitSignalsChanged' "$QML_FIXTURE_LOG" >&2
  fail "cloned power panel logged TypeError or missing battery proxy signal warnings"
fi
pass "cloned power panel produces no TypeError or missing battery signal warnings"
