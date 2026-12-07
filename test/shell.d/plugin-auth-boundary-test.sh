#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

shell_qml="$ROOT/shell/shell.qml"
bar_qml="$ROOT/shell/plugins/bar/Bar.qml"
plugin_shell_api="$ROOT/shell/services/PluginShellApi.qml"
idle_service="$ROOT/shell/plugins/services/idle/Service.qml"
dock_service="$ROOT/shell/plugins/dock/Dock.qml"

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
qml_matches "$shell_qml" 'dockConfig: *shell\.publicDockConfigFor\( *manifest *\)' ||
  fail "cloned dock services do not receive their configured dock settings"
qml_matches "$shell_qml" 'defaultDockConfig: *shell\.publicDefaultDockConfigFor\( *manifest *\)' ||
  fail "cloned dock services do not receive default dock settings"
qml_matches "$shell_qml" 'shellApi\.dockConfig *= *shell\.publicDockConfigFor\( *shellManifest *\)' ||
  fail "cloned dock service configuration does not refresh"
qml_matches "$shell_qml" 'shellApi\.defaultDockConfig *= *shell\.publicDefaultDockConfigFor\( *shellManifest *\)' ||
  fail "cloned dock service default configuration does not refresh"
qml_matches "$dock_service" 'shell *&& *shell\.dockConfig *\? *shell\.dockConfig *: *\(\{\}\)' ||
  fail "the dock service does not consume its scoped configuration"
qml_matches "$dock_service" 'shell *&& *shell\.defaultDockConfig *\? *shell\.defaultDockConfig *: *\(\{\}\)' ||
  fail "the dock service does not consume its scoped default configuration"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const shellSource = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const dockSource = fs.readFileSync(path.join(root, 'shell/plugins/dock/Dock.qml'), 'utf8')
const extractFn = (src, name) => {
  const m = src.match(new RegExp(`^( *)function ${name}\\([^)]*\\)\\s*\\{[\\s\\S]*?\\n\\1\\}`, 'm'))
  if (!m) throw new Error('missing function ' + name)
  return m[0]
}
const hostDock = { position: 'left', visibility: 'always', pinned: ['folio', 'omarchy-browser'] }
const hostDefaults = { position: 'bottom', visibility: 'first-app', pinned: ['folio', 'omarchy-terminal'] }
const scope = {
  Util: { isPlainObject: v => !!v && typeof v === 'object' && !Array.isArray(v) },
  shell: {
    shellConfig: { dock: hostDock },
    defaultsConfig: { dock: hostDefaults },
  },
}
vm.createContext(scope)
vm.runInContext([
  extractFn(shellSource, 'manifestHasKind'),
  extractFn(shellSource, 'publicDockConfigFor'),
  extractFn(shellSource, 'publicDefaultDockConfigFor'),
].join('\n'), scope)
scope.shell.manifestHasKind = scope.manifestHasKind

const dockClone = { id: 'user.dock', kinds: ['service'], omarchy: { clonedFrom: 'omarchy.dock' } }
const idleClone = { id: 'user.idle', kinds: ['service'], omarchy: { clonedFrom: 'omarchy.idle' } }
const plainPlugin = { id: 'user.other', kinds: ['service'] }

const clonedCfg = scope.publicDockConfigFor(dockClone)
const clonedDefaults = scope.publicDefaultDockConfigFor(dockClone)
assertEqual(clonedCfg.position, 'left', 'dock clone receives user dock position')
assertEqual(clonedCfg.pinned.join(','), 'folio,omarchy-browser', 'dock clone receives user pinned apps')
assertEqual(clonedDefaults.pinned.join(','), 'folio,omarchy-terminal', 'dock clone receives default pinned apps')

clonedCfg.pinned.push('tampered')
clonedDefaults.pinned.push('tampered')
assertEqual(hostDock.pinned.join(','), 'folio,omarchy-browser', 'mutating cloned dockConfig does not mutate host shellConfig')
assertEqual(hostDefaults.pinned.join(','), 'folio,omarchy-terminal', 'mutating cloned defaultDockConfig does not mutate host defaultsConfig')

assertEqual(Object.keys(scope.publicDockConfigFor(idleClone)).length, 0, 'non-dock clone receives empty dockConfig')
assertEqual(Object.keys(scope.publicDefaultDockConfigFor(plainPlugin)).length, 0, 'ordinary plugin receives empty defaultDockConfig')
const nonServiceSpoof = { id: 'user.widget', kinds: ['bar-widget'], omarchy: { clonedFrom: 'omarchy.dock' } }
assertEqual(Object.keys(scope.publicDockConfigFor(nonServiceSpoof)).length, 0, 'non-service plugin spoofing omarchy.dock receives empty dockConfig')
assertEqual(Object.keys(scope.publicDefaultDockConfigFor(nonServiceSpoof)).length, 0, 'non-service plugin spoofing omarchy.dock receives empty defaultDockConfig')

const dockConfigExpr = dockSource.match(/readonly property var dockConfig:\s*([\s\S]*?)\n\s*readonly property var defaultDockConfig:/)[1].trim()
const defaultDockExpr = dockSource.match(/readonly property var defaultDockConfig:\s*([\s\S]*?)\n\s*readonly property string position:/)[1].trim()
const scopedDock = vm.runInNewContext(`(${dockConfigExpr})`, { shell: { dockConfig: { visibility: 'always', pinned: ['folio'] } } })
const scopedDefault = vm.runInNewContext(`(${defaultDockExpr})`, { shell: { defaultDockConfig: { pinned: ['omarchy-browser'] } } })
assertEqual(scopedDock.visibility, 'always', 'Dock.qml falls back to scoped shell.dockConfig')
assertEqual(scopedDefault.pinned[0], 'omarchy-browser', 'Dock.qml falls back to scoped shell.defaultDockConfig')
const firstPartyDock = vm.runInNewContext(`(${dockConfigExpr})`, { shell: { shellConfig: { dock: { position: 'right' } }, dockConfig: { position: 'left' } } })
assertEqual(firstPartyDock.position, 'right', 'Dock.qml still prefers host shell.shellConfig.dock when present')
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
