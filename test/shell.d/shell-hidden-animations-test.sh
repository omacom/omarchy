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
const extractFn = (name) => {
  const m = shellSource.match(new RegExp(`^  function ${name}\\([^]*?^  \\}`, 'm'))
  if (!m) throw new Error(`missing function ${name} in shell/shell.qml`)
  return m[0]
}

const batteryService = { screenOn: true }
const installedPlugins = {
  'user.voice': { id: 'user.voice', omarchy: { clonedFrom: 'omarchy.voice' } },
  'user.other': { id: 'user.other' },
  'user.bar': { id: 'user.bar', kinds: ['bar'] },
}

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
  pluginFirstPartyServiceApiComponent: { createObject: (_, props) => makeBindable(props) },
  pluginShellApiComponent: {
    createObject: (_, props) => {
      const api = makeBindable(props)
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
    serviceFor: (id) => (id === 'omarchy.battery' ? batteryService : null),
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
    barEntryConfigured: () => false,
    mutatePluginBarConfig: () => false,
  },
}

vm.createContext(ctx)
vm.runInContext([
  extractFn('pluginCloneMayReadBattery'),
  extractFn('pluginFirstPartyServiceFor'),
  extractFn('pluginShellCapabilityProfile'),
  extractFn('cacheWithoutKey'),
  extractFn('cacheWithoutPrefix'),
  extractFn('revokePluginShellApi'),
  extractFn('createScopedPluginShell'),
].join('\n'), ctx)

for (const name of [
  'pluginCloneMayReadBattery',
  'pluginFirstPartyServiceFor',
  'pluginShellCapabilityProfile',
  'cacheWithoutKey',
  'cacheWithoutPrefix',
  'revokePluginShellApi',
  'createScopedPluginShell',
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
strict.equal(voiceApi.firstPartyServiceFor('omarchy.media'), null, 'cloned omarchy.voice does not receive bar-only services')
strict.equal(voiceApi.firstPartyServiceFor('omarchy.polkit'), null, 'cloned omarchy.voice cannot reach auth services')

const profileBefore = ctx.pluginShellCapabilityProfile(installedPlugins['user.voice'], true, false)
installedPlugins['user.voice'] = { id: 'user.voice' }
strict.equal(voiceApi.firstPartyServiceFor('omarchy.battery'), null, 'removing clone metadata revokes battery proxy')
const profileAfter = ctx.pluginShellCapabilityProfile(installedPlugins['user.voice'], true, false)
strict.notEqual(profileBefore, profileAfter, 'capability profile changes when clone battery access is revoked')

const otherApi = ctx.createScopedPluginShell(installedPlugins['user.other'], 'user.other', true, false)
strict.equal(otherApi.firstPartyServiceFor('omarchy.battery'), null, 'ordinary third-party plugin receives no battery proxy')

const barApi = ctx.createScopedPluginShell(installedPlugins['user.bar'], 'user.bar', true, true)
const barBattery = barApi.firstPartyServiceFor('omarchy.battery')
strict.ok(barBattery !== null, 'full-bar plugin receives narrow battery proxy')
batteryService.screenOn = false
strict.equal(barBattery.screenOn, false, 'full-bar battery proxy tracks screenOn')
batteryService.screenOn = true

pass('createScopedPluginShell scopes battery screenOn proxy to full-bar and built-in clone consumers')
JS

require_quickshell "shell hidden animations and timers test"
require_command flock
require_command wtype

qml_fixture_scratch

calls_file="$QML_FIXTURE_TMP/battery-status-calls.log"
dpms_state_file="$QML_FIXTURE_TMP/dpms-state"
dpms_calls_file="$QML_FIXTURE_TMP/dpms-calls.log"
: >"$calls_file"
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
  "$QML_FIXTURE_TMP/bin/tailscale" \
  "$QML_FIXTURE_TMP/bin/omarchy-tailscale-bridge" \
  "$QML_FIXTURE_TMP/bin/omarchy-dock" \
  "$QML_FIXTURE_TMP/bin/omarchy-voice"

OMARCHY_QML_TEST_BATTERY_CALLS="$calls_file" \
  OMARCHY_QML_TEST_DPMS_STATE="$dpms_state_file" \
  OMARCHY_QML_TEST_DPMS_CALLS="$dpms_calls_file" \
  run_qml_fixture shell-hidden-animations "hidden, tucked, locked, and screen-off shell animations stay paused" Ui Commons services
