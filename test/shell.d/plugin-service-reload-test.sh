#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const load = requireFromRoot('shell/services/PluginLoad.js')
const qml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')

const url = 'file:///home/user/.config/omarchy/plugins/example/Service.qml'
let generations = {}
const seen = []
for (let attempt = 0; attempt < 2; attempt++) {
  generations = load.nextServiceGeneration(generations, 'example.service')
  seen.push(load.componentUrl(url, generations['example.service']))
}
assert(seen[0] !== url, 'a service load does not reuse the plain entry URL')
assert(seen[0] !== seen[1], 'a service that failed to load is retried with a different URL')
assertEqual(
  load.nextServiceGeneration(generations, 'other.service')['example.service'],
  generations['example.service'],
  'another plugin does not reset this service load count'
)

assert(
  /var generations = PluginLoad\.nextServiceGeneration\(shell\.serviceLoadGeneration, key\)/.test(qml)
    && /Qt\.createComponent\(PluginLoad\.componentUrl\(url, generations\[key\]\), Component\.PreferSynchronous\)/.test(qml),
  'ensureService loads each attempt from the counted URL'
)
JS
