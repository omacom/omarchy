#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

function loadFunctions(file, names, context) {
  const qml = fs.readFileSync(path.join(root, file), 'utf8')
  const functions = names.map(name => {
    const match = qml.match(new RegExp(`^  function ${name}\\([^\\n]*\\n[\\s\\S]*?^  \\}`, 'm'))
    if (!match) throw new Error(`Could not extract ${name} from ${file}`)
    return match[0]
  })
  vm.runInNewContext(functions.join('\n'), context)
  return context
}

const id = 'test.hybrid-bar'
const config = { bar: { id: 'omarchy.bar', layout: { left: [{ id }] } } }
const Util = loadFunctions('shell/Commons/Util.qml', ['isPlainObject', 'canonicalWidgetId'], {
  barSections: ['left', 'centerBegin', 'center', 'centerEnd', 'right', 'tray'],
  fileUrl: value => 'file://' + value
})
const pluginRegistry = loadFunctions('shell/services/PluginRegistry.qml', [
  'isEnabled', 'inBar', 'barWidgetLoadable', 'findEntryLocation', 'findBarLocation', 'barEntryId', 'entryPointUrl'
], {
  Util,
  console,
  shellConfigProvider: () => config,
  installedPlugins: {
    [id]: {
      id,
      kinds: ['bar', 'bar-widget'],
      entryPoints: { bar: 'Bar.qml', barWidget: 'Widget.qml' },
      __sourceDir: '/plugins/test.hybrid-bar'
    }
  }
})
const barWidgetRegistry = loadFunctions('shell/services/BarWidgetRegistry.qml', ['register', 'registerBatch', 'has'], {
  widgets: {},
  revision: 0,
  changed() {}
})
const component = { status: 1, destroy() {} }
const shell = {
  effectiveBarConfig: () => config.bar,
  pluginRegistry,
  barWidgetRegistry,
  pluginReloading: false
}
const host = loadFunctions('shell/shell.qml', ['syncPluginWidgets', 'loadPluginWidget', 'setPluginWidgetComponent'], {
  shell,
  console,
  pluginWidgetComponents: {},
  Component: { Ready: 1, Loading: 3, Asynchronous: 2, Error: 0 },
  Qt: { createComponent: () => component }
})
shell.setPluginWidgetComponent = host.setPluginWidgetComponent
shell.queueWidgetRegistration = (registryKey, comp, meta) => {
  barWidgetRegistry.register(registryKey, comp, meta)
}

host.syncPluginWidgets()
assert(pluginRegistry.isEnabled(id) === false,
  'a placed widget does not select its replacement bar')
assert(barWidgetRegistry.widgets[id]?.component === component,
  'a placed widget of a bar plugin loads while another bar is selected',
  `registered component: ${barWidgetRegistry.widgets[id]?.component}`)

const revoked = []
const shellApi = { id: 'shell' }
const barState = { ownerPluginId: id, destroy() { revoked.push('bar-state') } }
const pruner = {
  pluginRegistry,
  pluginHasBarCapabilities: manifest => !!(manifest && Array.isArray(manifest.kinds) && manifest.kinds.includes('bar')),
  pluginShellCapabilityProfile: (manifest, allowOwnService, barCapabilities) =>
    [allowOwnService ? 'own-service' : 'no-own-service', barCapabilities ? 'bar' : 'no-bar', 'no-menu'].join('|'),
  barEntryConfigured: () => false,
  revokePluginShellApi(key) { revoked.push(key) }
}
const caches = {
  shell: pruner,
  _pluginShellApis: { [id]: shellApi },
  _pluginShellApiDescriptors: {
    [id]: { pluginId: id, allowOwnService: true, profile: 'own-service|bar|no-menu' }
  },
  _pluginRegistryApis: {},
  _pluginBarWidgetRegistryApis: {},
  _pluginAppLibraryApis: {},
  _pluginBarStateApis: { [id]: barState },
  _pluginFirstPartyServiceApis: {},
  _pluginBarEntryShellApis: {}
}
loadFunctions('shell/shell.qml', ['pluginApiActive', 'prunePluginApis'], caches)
pruner.pluginApiActive = caches.pluginApiActive
caches.prunePluginApis()
assert(!revoked.includes(id),
  'a placed widget keeps its shell while another bar is selected')
assert(!revoked.includes('bar-state'),
  'a placed widget keeps the bar state its shell holds')
JS

require_quickshell "plugin registry contract test"

run_qml_fixture plugin-registry "plugin registry contract checks pass" services Commons
