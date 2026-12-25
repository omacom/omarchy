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
const config = { bar: { id, layout: { left: [] } } }
const Util = loadFunctions('shell/Commons/Util.qml', ['isPlainObject', 'canonicalWidgetId'], {
  barSections: ['left'],
  fileUrl: value => 'file://' + value
})
const pluginRegistry = loadFunctions('shell/services/PluginRegistry.qml', [
  'isEnabled', 'findEntryLocation', 'findBarLocation', 'barEntryId', 'entryPointUrl'
], {
  Util,
  shellConfigProvider: () => config,
  installedPlugins: {
    [id]: { id, kinds: ['bar', 'bar-widget'], entryPoints: { barWidget: 'Widget.qml' }, __sourceDir: '/plugins/test.hybrid-bar' }
  }
})
const barWidgetRegistry = loadFunctions('shell/services/BarWidgetRegistry.qml', ['register', 'has'], {
  widgets: {}, revision: 0, changed() {}
})
const component = { status: 1 }
const shell = {
  effectiveBarConfig: () => config.bar,
  pluginRegistry,
  barWidgetRegistry
}
const host = loadFunctions('shell/shell.qml', ['syncPluginWidgets', 'loadPluginWidget', 'setPluginWidgetComponent'], {
  shell,
  pluginWidgetComponents: {},
  Component: { Ready: 1, Asynchronous: 2 },
  Qt: { createComponent: () => component }
})
shell.setPluginWidgetComponent = host.setPluginWidgetComponent

host.syncPluginWidgets()
assertEqual(barWidgetRegistry.widgets[id]?.component, null, 'an unplaced widget in the selected bar plugin has metadata only')

config.bar.layout.left.push({ id })
host.syncPluginWidgets()
assert(barWidgetRegistry.widgets[id]?.component === component,
  'a selected bar plugin registers a component for its own placed widget',
  `registered component: ${barWidgetRegistry.widgets[id]?.component}`)
JS

require_quickshell "plugin registry contract test"

run_qml_fixture plugin-registry "plugin registry contract checks pass" services Commons
