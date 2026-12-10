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
qml_matches "$shell_qml" 'if *\( *!serviceKeepLoaded\( *authenticationId *\) *\) *AuthServiceStore\.destroy\( *authenticationId *\)' ||
  fail "keepLoaded authentication services survive plugin rescans"
pass "third-party and authentication services are detached from the host object tree"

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

qml_matches "$shell_qml" 'idleConfig: *shell\.publicIdleConfigFor\( *manifest *\)' ||
  fail "cloned idle services do not receive their configured timeouts"
qml_matches "$shell_qml" 'shellApi\.idleConfig *= *shell\.publicIdleConfigFor\( *shellManifest *\)' ||
  fail "cloned idle service configuration does not refresh"
qml_matches "$idle_service" 'shell *&& *shell\.idleConfig *\? *shell\.idleConfig *: *\(\{\}\)' ||
  fail "the idle service does not consume its scoped configuration"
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

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const fn = name => shellQml.match(new RegExp(`function ${name}\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}`))[0]

const dockClone = { id: 'me.dock', kinds: ['service'], omarchy: { clonedFrom: 'omarchy.dock' } }
const idleClone = { id: 'me.idle', kinds: ['service'], omarchy: { clonedFrom: 'omarchy.idle' } }
const ordinary = { id: 'example.service', kinds: ['service'] }
const plugins = { 'me.dock': dockClone, 'me.idle': idleClone, 'example.service': ordinary }

const destroyed = []
const appCalls = []
const makeApiComponent = () => ({
  createObject: (_parent, props) => ({
    ...props,
    destroy() { destroyed.push(this) }
  })
})

const ctx = {
  Util: { isPlainObject: value => value !== null && typeof value === 'object' && !Array.isArray(value) },
  _pluginShellApis: {},
  _pluginShellApiDescriptors: {},
  _pluginAppLibraryApis: {},
  _pluginBarStateApis: {},
  _pluginFirstPartyServiceApis: {},
  _pluginBarEntryShellApis: {},
  _pluginRegistryApis: {},
  _pluginBarWidgetRegistryApis: {},
  pluginShellApiComponent: makeApiComponent(),
  pluginAppLibraryApiComponent: makeApiComponent(),
  pluginRegistry: {
    installedPlugins: plugins,
    isEnabled: id => Object.prototype.hasOwnProperty.call(plugins, id)
  },
  barWidgetRegistry: { revision: 1 },
  appLibrary: {
    entryName: entry => String(entry && entry.name || ''),
    entrySubtext: () => '',
    sortedEntries: () => [],
    iconSource: () => '',
    refreshIcons: () => appCalls.push('refreshIcons'),
    launch: (id, name) => appCalls.push(`launch:${id}:${name}`),
    remove: () => {},
    refreshVersions: () => appCalls.push('refreshVersions'),
    version: entry => `1.0-${entry && entry.id || ''}`,
    dockClickMode: id => `mode-${id}`
  },
  shellConfig: { dock: { position: 'left', pinned: ['chromium'] }, idle: { lock: 300 } },
  defaultsConfig: { dock: { position: 'bottom', pinned: ['folio'] } },
  publicBarConfig: () => ({}),
  pluginBarStateFor: () => null,
  pluginHasBarCapabilities: () => false,
  pluginApiActive: (api, installed) => !!api && !!installed[api.ownerPluginId]
}
ctx.shell = ctx
vm.createContext(ctx)
for (const name of [
  'manifestHasKind',
  'pluginIsDockClone',
  'publicIdleConfigFor',
  'publicDockConfigFor',
  'pluginAppLibraryFor',
  'pluginShellCapabilityProfile',
  'cacheWithoutKey',
  'cacheWithoutPrefix',
  'revokePluginShellApi',
  'createScopedPluginShell',
  'prunePluginApis',
  'syncPluginApis'
]) {
  vm.runInContext(fn(name), ctx)
}

const dockApi = ctx.createScopedPluginShell(dockClone, 'service:me.dock', true, false)
const idleApi = ctx.createScopedPluginShell(idleClone, 'service:me.idle', true, false)
const ordinaryApi = ctx.createScopedPluginShell(ordinary, 'service:example.service', true, false)

assertDeepEqual(dockApi.dockConfig, { position: 'left', pinned: ['chromium'] }, 'a dock clone receives the dock configuration')
assertDeepEqual(dockApi.defaultDockConfig, { position: 'bottom', pinned: ['folio'] }, 'a dock clone receives the default dock configuration')
dockApi.dockConfig.pinned.push('evil')
assertDeepEqual(ctx.shellConfig.dock.pinned, ['chromium'], 'a dock clone receives a detached dock configuration')
assert(dockApi.appLibrary !== null, 'a dock clone receives the application-library facade')
assertEqual(dockApi.appLibrary._dockClickMode('foot'), 'mode-foot', 'the app-library facade forwards dockClickMode')
assertEqual(dockApi.appLibrary._version({ id: 'foot' }), '1.0-foot', 'the app-library facade forwards version')
dockApi.appLibrary._refreshVersions()
assertDeepEqual(appCalls, ['refreshVersions'], 'the app-library facade forwards refreshVersions')

assertEqual(ordinaryApi.appLibrary, null, 'ordinary plugins do not receive the application-library facade')
assertDeepEqual(ordinaryApi.dockConfig, {}, 'ordinary plugins do not read the dock configuration')
assertDeepEqual(ordinaryApi.defaultDockConfig, {}, 'ordinary plugins do not read the default dock configuration')
assertEqual(idleApi.appLibrary, null, 'other clones do not receive the application-library facade')
assertDeepEqual(idleApi.dockConfig, {}, 'other clones do not read the dock configuration')

// Config changes refresh cached dock-clone facades without widening access.
ctx.shellConfig = { dock: { position: 'right', pinned: ['folio', 'foot'] }, idle: { lock: 600 } }
ctx.syncPluginApis()
assertDeepEqual(dockApi.dockConfig, { position: 'right', pinned: ['folio', 'foot'] }, 'syncPluginApis refreshes dockConfig on a cached dock clone')
assertDeepEqual(ordinaryApi.dockConfig, {}, 'syncPluginApis keeps ordinary dockConfig empty')
assertDeepEqual(idleApi.dockConfig, {}, 'syncPluginApis keeps idle clone dockConfig empty')

// Dropping clonedFrom revokes the cached dock-clone facade and its app library.
const originalAppLib = dockApi.appLibrary
plugins['me.dock'] = { id: 'me.dock', kinds: ['service'] }
ctx.syncPluginApis()
assert(!ctx._pluginShellApis['service:me.dock'], 'dropping clonedFrom omarchy.dock revokes the cached dock-clone facade')
assert(destroyed.includes(dockApi) && destroyed.includes(originalAppLib), 'revoking a dock clone destroys its shell and app-library facades')

// Verify Dock.qml's config binding expressions read host config and fall back to scoped clone config.
const dockQml = fs.readFileSync(path.join(root, 'shell/plugins/dock/Dock.qml'), 'utf8')
const dockExpr = dockQml.match(/readonly property var dockConfig:\s*([^\n]+(?:\n    [^\n]+)*)/)[1]
const defaultExpr = dockQml.match(/readonly property var defaultDockConfig:\s*([^\n]+(?:\n    [^\n]+)*)/)[1]
const evalDock = (expr, shell) => vm.runInNewContext(`(${expr})`, { shell })
assertDeepEqual(
  evalDock(dockExpr, { shellConfig: { dock: { position: 'top' } } }),
  { position: 'top' },
  'Dock.qml reads shellConfig.dock on the host shell'
)
assertDeepEqual(
  evalDock(dockExpr, { dockConfig: { position: 'left', pinned: ['foot'] } }),
  { position: 'left', pinned: ['foot'] },
  'Dock.qml falls back to scoped dockConfig in a clone'
)
assertDeepEqual(
  evalDock(defaultExpr, { defaultDockConfig: { position: 'bottom', pinned: ['folio'] } }),
  { position: 'bottom', pinned: ['folio'] },
  'Dock.qml falls back to scoped defaultDockConfig in a clone'
)

// Every application-library call the dock makes must exist on the facade a
// clone receives, or the clone's icons, clicks, and app grid stop working.
const facade = fs.readFileSync(path.join(root, 'shell/services/PluginAppLibraryApi.qml'), 'utf8')
const dockSources = ['Dock.qml', 'AppGrid.qml']
  .map(file => fs.readFileSync(path.join(root, 'shell/plugins/dock', file), 'utf8')).join('\n')
const missing = [...new Set([...dockSources.matchAll(/appLibrary\.(\w+)\(/g)].map(match => match[1]))]
  .filter(method => !new RegExp(`function ${method}\\(`).test(facade))
assertDeepEqual(missing, [], 'the application-library facade covers every call the dock makes')
JS

qml_matches "$shell_qml" 'shell\.serviceFor\( *shell\.pluginRegistry\.resolveEnabledId\( *id *\) *\)' ||
  fail "narrow first-party service proxies do not resolve enabled clones"
qml_matches "$shell_qml" 'return serviceFor\( *shell\.pluginRegistry\.resolveEnabledId\( *pluginId *\) *\)' ||
  fail "trusted first-party service lookups do not resolve enabled clones"
qml_matches "$shell_qml" 'allowOwnService *&& *shell\.pluginOwnsTarget\( *key, *requestedId *\)[^}]*return shell\.pluginServiceFor\( *key, *requestedId *\)' ||
  fail "cloned widgets cannot use a source id to reach their own service"
pass "service facades resolve enabled clones without widening replacement-bar access"

require_quickshell "plugin authentication boundary runtime test"

run_qml_fixture plugin-auth-boundary "plugin authentication boundary runtime behavior" services
