#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const utilQml = fs.readFileSync(path.join(root, 'shell/Commons/Util.qml'), 'utf8')
const wheelStepsSource = utilQml.match(/  function wheelSteps\(accumulator, delta\) \{[\s\S]*?\n  \}\n/)
assert(wheelStepsSource, 'Util.qml defines wheelSteps')

const util = {}
vm.createContext(util)
vm.runInContext(wheelStepsSource[0], util)

// Feed a stream of angleDelta.y values through wheelSteps the way the
// handlers do, returning the steps each event produced.
function scroll(deltas) {
  let accumulator = 0
  return deltas.map(delta => {
    const result = util.wheelSteps(accumulator, delta)
    accumulator = result.remainder
    return result.steps
  })
}

function total(steps) {
  return steps.reduce((sum, step) => sum + step, 0)
}

assertDeepEqual(scroll([120]), [1], 'one classic wheel notch is one step')
assertDeepEqual(scroll([-120, -120]), [-1, -1], 'each classic wheel notch is one step')
assertDeepEqual(scroll([600]), [1], 'an oversized notch is still one step')

// High-resolution wheels (e.g. Logitech MX Master) split one notch into
// several smaller events that add up to 120.
assertDeepEqual(scroll([24, 24, 24, 24, 24]), [0, 0, 0, 0, 1], 'a high-resolution notch is one step, not one per event')
assertEqual(total(scroll(Array(12).fill(-20))), -2, 'two high-resolution notches are two steps')

assertEqual(total(scroll(Array(30).fill(8))), 2, 'touchpad deltas accumulate into whole steps')
assertDeepEqual(scroll([60, -24, -24, -24, -24, -24]), [0, 0, 0, 0, 0, -1], 'reversing direction discards the partial notch')
JS
