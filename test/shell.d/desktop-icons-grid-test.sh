#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const grid = {}
vm.runInNewContext(fs.readFileSync(path.join(root, 'shell/plugins/desktop-icons/DesktopGrid.js'), 'utf8'), grid)

const items = ['one', '__proto__', 'three', 'four', 'five'].map(name => ({ name }))
const saved = [
  grid.position('__proto__', 'left', 3, 2, 2),
  grid.position('one', 'right', 2, 2, 2),
  grid.position('five', 'left', 4, 2, 2)
]
assertDeepEqual(grid.slots(items, saved, 'left', 2, 2), [0, 3, 1, 2, 4],
  'manual cells survive automatic placement and the last icon remains accessible on the next page')
assertDeepEqual(grid.slots(items, saved, 'right', 2, 2), [2, 0, 1, 3, 4],
  'each monitor restores its own positions')

const duplicate = saved.concat([grid.position('three', 'left', 3, 2, 2)])
assertDeepEqual(grid.slots(items, duplicate, 'left', 2, 2), [0, 3, 1, 2, 4],
  'two saved positions cannot hide one icon behind another')
assertDeepEqual(grid.slots(items, saved, 'left', 1, 2), [0, 1, 3, 4, 2],
  'shrinking the output reflows cells that no longer fit and keeps reachable cells')
JS
