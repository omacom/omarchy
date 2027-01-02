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

// Completion routing: only the widget that armed the completed drive updates.
assert.equal(context.belongsToWidget('/dev/sdb', '/dev/sdb'), true)
assert.equal(context.belongsToWidget('/dev/sdb', '/dev/sdc'), false)
assert.equal(context.belongsToWidget('', '/dev/sdb'), false)

// An OK line is found anywhere in the output, so a locked mapping's chatter
// cannot flip a verified write to a failure.
assert.equal(context.writeSucceeded('OK abc123'), true)
assert.equal(context.writeSucceeded('Locked /dev/sdb1.\nOK abc123'), true)
assert.equal(context.writeSucceeded('FAIL mismatch'), false)
assert.equal(context.writeSucceeded(''), false)

// The helper's FAIL code becomes a stable, untranslated status id.
assert.equal(context.failureStatus('OK abc123', 0), 'writeDone')
assert.equal(context.failureStatus('', 126), 'cancelled')
assert.equal(context.failureStatus('FAIL busy-mount /run/media/u/Stick', 1), 'busyMount')
assert.equal(context.failureStatus('FAIL image-too-big', 1), 'imageTooBig')
assert.equal(context.failureStatus('FAIL empty-image', 1), 'emptyImage')
assert.equal(context.failureStatus('FAIL different-drive', 1), 'differentDrive')
assert.equal(context.failureStatus('FAIL mismatch', 1), 'mismatch')
assert.equal(context.failureStatus('FAIL system-mount /boot', 1), 'systemMount')
assert.equal(context.failureStatus('FAIL live-volume /dev/sdc', 1), 'liveVolume')
assert.equal(context.failureStatus('FAIL write-error', 1), 'writeError')
assert.equal(context.failureStatus('', 1), 'writeFailed')
assert.equal(context.failureStatus('garbage', 1), 'writeFailed')

// The detail after the code rejoins spaces a mountpoint may contain.
assert.equal(context.failureDetail('FAIL busy-mount /run/media/u/My USB'), '/run/media/u/My USB')
assert.equal(context.failureDetail('FAIL system-mount /boot'), '/boot')
assert.equal(context.failureDetail('OK abc123'), '')

// Placeholder fill is one pass over the template: a value that itself
// contains %N keeps it literally (a drive model can), a reordered
// translation still gets each value in its own hole, and a hole with no
// value is left alone.
assert.equal(context.fillPlaces('%1 — %2 (%3)', ['Reader %1', '32G', '/dev/sdb']), 'Reader %1 — 32G (/dev/sdb)')
assert.equal(context.fillPlaces('%1 — %2 (%3)', ['MODEL', '32G', '/dev/sdb']), 'MODEL — 32G (/dev/sdb)')
assert.equal(context.fillPlaces('%2 — %1 (%3)', ['MODEL', '32G', '/dev/sdb']), '32G — MODEL (/dev/sdb)')
assert.equal(context.fillPlaces('%3 %1 %2', ['MODEL', '32G', '/dev/sdb']), '/dev/sdb MODEL 32G')
assert.equal(context.fillPlaces('%1 — %2 (%3)', ['MODEL', '32G']), 'MODEL — 32G (%3)')
assert.equal(context.fillPlaces('no holes', ['MODEL']), 'no holes')
JS

pass "USB write results map to stable status ids and only the armed widget updates"
