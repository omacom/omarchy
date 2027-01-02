#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

shell_qml="$ROOT/shell/shell.qml"
bar_qml="$ROOT/shell/plugins/bar/Bar.qml"
plugin_shell_api="$ROOT/shell/services/PluginShellApi.qml"
idle_service="$ROOT/shell/plugins/services/idle/Service.qml"

# Normalize horizontal and vertical whitespace so the wiring assertions survive
# harmless QML reflow. The runtime fixture below behaviorally covers
# PluginShellApi and AuthServiceStore; these checks remain the guard for their
# integration through shell.qml and Bar.qml, including without a compositor.
qml_matches() {
  local file=$1
  local pattern=$2

  tr '\n\r\t' '   ' < "$file" | grep -Eq "$pattern"
}

qml_matches "$shell_qml" 'comp\.createObject\( *manifest\.__isFirstParty *&& *!authenticationService *\? *serviceHost *: *null *\)' ||
  fail "third-party and authentication services are detached from the host object tree"
qml_matches "$shell_qml" 'AuthServiceStore\.put\( *key, *inst *\)' ||
  fail "authentication services are retained outside the host service map"
qml_matches "$shell_qml" 'AuthServiceStore\.isTrusted\( *key *\)' ||
  fail "live authentication classification survives public manifest mutation"
qml_matches "$shell_qml" 'AuthServiceStore\.updateManifest\( *id, *shell\.publicPluginManifest\( *m *\) *\)' ||
  fail "kept authentication services receive only a public manifest snapshot"
pass "third-party and authentication services are detached from the host object tree"


run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const qml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
function grab(name) {
  const start = qml.indexOf('function ' + name)
  if (start < 0) throw new Error('missing ' + name)
  let depth = 0
  for (let j = qml.indexOf('{', start); j < qml.length; j++) {
    if (qml[j] === '{') depth++
    else if (qml[j] === '}') {
      depth--
      if (depth === 0) return qml.slice(start, j + 1)
    }
  }
  throw new Error('unclosed ' + name)
}
const store = {}
vm.createContext(store)
vm.runInContext(fs.readFileSync(path.join(root, 'shell/services/AuthServiceStore.js'), 'utf8'), store)

function harness(enabled) {
  const destroyed = []
  const service = {
    locked: true,
    destroyed: false,
    lockedChanged: {
      handlers: [],
      connect(fn) { this.handlers.push(fn) },
      disconnect(fn) { this.handlers = this.handlers.filter((handler) => handler !== fn) },
      fire() { this.handlers.slice().forEach((handler) => handler()) }
    },
    destroy() { this.destroyed = true; destroyed.push('lock') }
  }
  store.put('lock', service)
  const ctx = {
    pluginRegistry: {
      installedPlugins: {
        lock: { keepLoaded: true, enabled, kinds: ['service'], entryPoints: { service: 'Lock.qml' } },
        other: { keepLoaded: false, enabled: false, kinds: ['service'], entryPoints: { service: 'Other.qml' } }
      },
      isEnabled(id) { return !!(this.installedPlugins[id] && this.installedPlugins[id].enabled !== false) }
    },
    _services: {},
    _waitingForServiceUnlock: new Set(),
    _pendingServices: {},
    Qt: { callLater(fn) { ctx.later = fn } },
    AuthServiceStore: store,
    isAuthenticationService() { return true },
    publicPluginManifest(manifest) { return manifest }
  }
  ctx.shell = ctx
  ctx.started = []
  ctx.ensureService = (id) => ctx.started.push(id)
  vm.createContext(ctx)
  vm.runInContext(
    ['_syncServices', 'serviceKeepLoaded', 'shouldRetainDisabledKeepLoaded', 'lockedCounterpartRetained'].map(grab).join('\n'),
    ctx
  )
  return { ctx, service, destroyed }
}

const held = harness(false)
held.ctx._syncServices()
assert(store.has('lock') && !held.service.destroyed, 'a locked keepLoaded service stays alive while disabled')
held.service.locked = false
held.service.lockedChanged.fire()
assert(typeof held.ctx.later === 'function', 'unlock schedules another service sync')
held.ctx.later()
assert(!store.has('lock') && held.destroyed.length === 1, 'unlocking a disabled keepLoaded service destroys it')

// Disabling a locked clone re-enables its original, which must not start yet.
const clone = harness(false)
clone.ctx.pluginRegistry.installedPlugins.lock.omarchy = { clonedFrom: 'builtin' }
clone.ctx.pluginRegistry.installedPlugins.builtin =
  { enabled: true, kinds: ['service'], entryPoints: { service: 'Lock.qml' } }
clone.ctx._syncServices()
assert(clone.ctx.started.indexOf('builtin') === -1, 'the original waits while its disabled clone holds the lock')
clone.service.locked = false
clone.service.lockedChanged.fire()
clone.ctx.later()
assert(clone.ctx.started.indexOf('builtin') !== -1, 'the original starts once the clone unlocks')

const open = harness(false)
open.service.locked = false
open.ctx._syncServices()
assert(!store.has('lock') && open.service.destroyed, 'an unlocked keepLoaded service is dropped on disable')

const plain = harness(false)
store.put('other', { locked: true, destroy() { plain.destroyed.push('other') } })
plain.ctx.pluginRegistry.installedPlugins.other.keepLoaded = false
plain.ctx._syncServices()
assert(plain.destroyed.indexOf('other') !== -1, 'locked alone does not keep a normal service')
JS

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const store = {}
vm.createContext(store)
vm.runInContext(
  fs.readFileSync(path.join(root, 'shell/services/AuthServiceStore.js'), 'utf8'),
  store
)
const service = { destroy() {} }
store.put('omarchy.lock', service)
store.destroy('omarchy.lock')
assert(
  !store.has('omarchy.lock') && store.isTrusted('omarchy.lock'),
  'authentication classification survives service teardown'
)
JS

qml_matches "$shell_qml" 'inst\.shell *= *shell\.pluginShellFor\( *manifest *\)' ||
  fail "service plugins receive a scoped shell facade"
qml_matches "$shell_qml" 'item\.shell *= *shell\.pluginShellFor\( *panelEntry\.manifest *\)' ||
  fail "panel plugins receive a scoped shell facade"
qml_matches "$shell_qml" 'target\.shell *= *shell\.pluginShellFor\( *manifest *\)' ||
  fail "full-bar plugins receive a scoped shell facade"
pass "third-party entry points receive scoped shell facades"

if qml_matches "$plugin_shell_api" 'function +pluginShellForId\('; then
  fail "replacement-bar facade exposes a generic plugin-shell factory"
fi
qml_matches "$bar_qml" 'else if *\( *root\.shell *&& *typeof root\.shell\.pluginShellForBarEntry *=== *"function" *\) *\{[^}]*pluginShell *= *root\.shell\.pluginShellForBarEntry\( *key, *moduleName *\)' ||
  fail "replacement bars do not fall back to a service-less entry facade"
pass "replacement bars cannot manufacture another plugin's service facade"

qml_matches "$shell_qml" 'target\.barConfig *= *shell\.barConfigFor\( *manifest *\)' ||
  fail "initial replacement-bar configuration is not detached"
qml_matches "$shell_qml" 'bar\.barConfig *= *shell\.barConfigFor\( *shell\.activeBarManifest *\)' ||
  fail "replacement-bar configuration updates are not detached"
pass "replacement bars receive detached configuration snapshots"

qml_matches "$bar_qml" 'target\.bar *= *firstParty *\? *root *: *root\.pluginBarApiFor\( *pluginApiId, *moduleName, *registered *\)' ||
  fail "third-party widgets receive a bar facade instead of the host bar"
qml_matches "$bar_qml" 'api\.clickTargets *= *root\.pluginClickTargets\( *api\.pluginId *\)' ||
  fail "third-party bar facades exclude other widgets from their object graph"
pass "third-party widgets receive a bar facade instead of the host bar"

qml_matches "$shell_qml" 'widgets: *shell\.publicBarWidgetSnapshot\( *\)' ||
  fail "third-party widget registries receive detached snapshots"
qml_matches "$bar_qml" 'root\.markPluginObject\( *pluginId, *target, *"clickTarget" *\)' ||
  fail "third-party bar-object ownership is stamped by the host callback"
qml_matches "$bar_qml" 'root\.markPluginObject\( *pluginId, *owner, *"popout" *\)' ||
  fail "owner-less popouts receive trusted ownership before activation"
qml_matches "$shell_qml" 'manifest\.__hostCapabilities\.indexOf\( *"authentication" *\)' ||
  fail "authentication isolation follows host-stamped capabilities"
pass "registry mutation and ownership boundaries are host-controlled"

qml_matches "$bar_qml" 'root\.moduleWidgets\( *moduleName *\)' ||
  fail "custom bar module widget lookups use their real module name"
qml_matches "$shell_qml" 'shell\.pluginShellForBarEntry\( *cacheKey *\+ *":" *\+ *ownerId, *moduleName *\)' ||
  fail "full-bar plugins receive a scoped settings facade for custom modules"
pass "custom bar modules retain settings and popout identity"

if qml_matches "$bar_qml" 'on(Foreground|BarForeground|Background|Urgent|FontFamily|Vertical|BarSize|Transparent)Changed: *sync'; then
  fail "animated scalar properties still trigger full facade resyncs"
fi
qml_matches "$bar_qml" 'api\.foreground *= *Qt\.binding\( *function\( *\) *\{ *return root\.foreground *\} *\)' ||
  fail "third-party bar scalar mirrors use bindings"
qml_matches "$shell_qml" 'shell\.prunePluginApis\( *\)' ||
  fail "disabled plugin facade caches are pruned"
pass "plugin facade synchronization is bounded"

qml_matches "$shell_qml" 'descriptor\.profile *!== *expectedProfile[^}]*shell\.revokePluginShellApi\( *shellKey *\)' ||
  fail "manifest capability changes do not revoke cached plugin facades"
qml_matches "$shell_qml" 'shell\.barPluginMayControl\( *currentManifest\( *\), *requestedId *\)' ||
  fail "bar lifecycle callbacks do not validate the current manifest"
qml_matches "$shell_qml" 'return hasCurrentBarCapabilities\( *\) *\? *shell\.mutatePluginBarConfig\( *mutator *\) *: *false' ||
  fail "bar configuration mutation does not validate the current manifest"
pass "manifest changes revoke cached facade capabilities"

qml_matches "$shell_qml" 'idleConfig: *shell\.publicConfigFor\( *manifest, *"idle" *\), *lockConfig: *shell\.publicConfigFor\( *manifest, *"lock" *\)' ||
  fail "cloned idle services do not receive their configured timeouts"
qml_matches "$shell_qml" 'shellApi\.idleConfig *= *shell\.publicConfigFor\( *shellManifest, *"idle" *\) *shellApi\.lockConfig *= *shell\.publicConfigFor\( *shellManifest, *"lock" *\)' ||
  fail "cloned idle service configuration does not refresh"
qml_matches "$idle_service" 'shell *&& *shell\.idleConfig *\? *shell\.idleConfig *: *\(\{\}\)' ||
  fail "the idle service does not consume its scoped configuration"
run_node_test <<'JS'
const fs = require('fs')
const strict = require('assert/strict')
const source = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8').match(/^  function publicConfigFor\([^]*?^  }$/m)[0]
const shell = { shellConfig: { idle: { lock: 300 }, lock: { layout: 'clock' }, bar: {} } }
const Util = { isPlainObject: value => !!value && typeof value === 'object' && !Array.isArray(value) }
const publicConfigFor = new Function('shell', 'Util', `${source}; return publicConfigFor`)(shell, Util)
const clone = clonedFrom => ({ omarchy: { clonedFrom } })
const given = publicConfigFor(clone('omarchy.lock'), 'lock')
strict.deepEqual(given, { layout: 'clock' })
given.layout = 'splash'
strict.equal(shell.shellConfig.lock.layout, 'clock', 'a clone gets a copy')
strict.deepEqual(publicConfigFor(clone('omarchy.lock'), 'idle'), {})
strict.deepEqual(publicConfigFor(clone('omarchy.idle'), 'lock'), {})
strict.deepEqual(publicConfigFor({}, 'lock'), {})
shell.shellConfig.lock = false
strict.deepEqual(publicConfigFor(clone('omarchy.lock'), 'lock'), {})
pass('a clone is given a copy of its own plugin\'s settings alone')
JS
bar_entry_shell=$(sed -n '/^  function pluginShellForBarEntry(/,/^  function pluginShellFor(/p' "$shell_qml")
tr '\n\r\t' '   ' <<<"$bar_entry_shell" |
  grep -Eq 'var id *= *shell\.pluginRegistry\.resolveEnabledId\( *target *\)[^}]*return shell\.pluginRegistry\.installedPlugins\[id\] *\|\| *null' ||
  fail "replacement-bar clone authorization does not follow the enabled implementation"
tr '\n\r\t' '   ' <<<"$bar_entry_shell" |
  grep -Eq 'shell\.pluginCloneMaySummon\( *currentManifest\( *\), *requestedId *\)' ||
  fail "built-in clones in replacement bars cannot summon their existing auxiliary UI"
qml_matches "$shell_qml" 'shell\.pluginCloneMaySummon\( *currentManifest\( *\), *requestedId *\)' ||
  fail "built-in clones cannot summon their existing auxiliary UI"
qml_matches "$shell_qml" '"omarchy\.media": *\["omarchy\.osd"\]' ||
  fail "media clones cannot summon their existing OSD target"
qml_matches "$shell_qml" '"omarchy\.network": *\["omarchy\.speedtest", *"omarchy\.wifiqr"\]' ||
  fail "network clones cannot summon their existing auxiliary panels"
pass "built-in service and widget clones retain narrow configuration and UI integration"

qml_matches "$shell_qml" 'shell\.serviceFor\( *shell\.pluginRegistry\.resolveEnabledId\( *id *\) *\)' ||
  fail "narrow first-party service proxies do not resolve enabled clones"
qml_matches "$shell_qml" 'return serviceFor\( *shell\.pluginRegistry\.resolveEnabledId\( *pluginId *\) *\)' ||
  fail "trusted first-party service lookups do not resolve enabled clones"
qml_matches "$shell_qml" 'allowOwnService *&& *shell\.pluginOwnsTarget\( *key, *requestedId *\)[^}]*return shell\.pluginServiceFor\( *key, *requestedId *\)' ||
  fail "cloned widgets cannot use a source id to reach their own service"
pass "service facades resolve enabled clones without widening replacement-bar access"

require_quickshell "plugin authentication boundary runtime test"

run_qml_fixture plugin-auth-boundary "plugin authentication boundary runtime behavior" services
