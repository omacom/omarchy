#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

node --input-type=module - "$ROOT/shell/plugins/panels/usb/state/UsbWriteStateModel.js" <<'JS'
import fs from 'node:fs'
import vm from 'node:vm'
import assert from 'node:assert/strict'

const source = fs.readFileSync(process.argv[2], 'utf8').replace('.pragma library', '')
const context = {}
vm.createContext(context)
vm.runInContext(source, context)
assert.equal(context.belongsToWidget('/dev/sdb', '/dev/sdb'), true)
assert.equal(context.belongsToWidget('/dev/sdb', '/dev/sdc'), false)
assert.equal(context.belongsToWidget('', '/dev/sdb'), false)
JS

pass "USB write completion updates only the widget for the completed drive"
