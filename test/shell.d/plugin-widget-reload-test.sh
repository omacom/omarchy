#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const load = requireFromRoot('shell/services/PluginLoad.js')
const qml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')

const url = 'file:///home/user/.config/omarchy/plugins/example/BarWidget.qml'
assertEqual(load.componentUrl(url, 0), url, 'the first widget load keeps the entry URL')
const reloaded = load.componentUrl(url, 1)
assert(reloaded !== url && reloaded.indexOf('omarchyReload=1') !== -1, 'a reload loads the widget from a new URL')
assert(load.componentUrl(url, 2) !== reloaded, 'a second edit does not reuse the previous reload URL')

const finish = qml.match(/function finishPluginReload\(\) \{[\s\S]*?\n  \}/)[0]
const bump = finish.indexOf('shell.pluginComponentGeneration += 1')
const rescan = finish.indexOf('shell.pluginRegistry.rescan()')
assert(bump !== -1 && rescan !== -1 && bump < rescan, 'a plugin reload bumps the widget URL before scanning again')
assert(
  /Qt\.createComponent\(PluginLoad\.componentUrl\(url, shell\.pluginComponentGeneration\), Component\.Asynchronous\)/.test(qml),
  'the widget loader uses the reload count in its component URL'
)
JS
