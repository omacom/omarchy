#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The hidden per-screen preload decodes the wallpaper ahead of the lock so the
# first locked frame appears without a decode stall. It must not hold that
# frame past the unlock: Qt's image cache keeps a decoded pixmap only while a
# live Image still references it, so the preload's source is bound to the lock
# state, and every unlock path (finishUnlock and the compositor dropping the
# session lock) lets the frame go. A preload that kept its source across
# cycles held one screen-sized frame per screen forever, growing quickshell's
# RSS unboundedly.
#
# This test does two things:
# 1. Evaluates the real source: binding from Service.qml to confirm it releases
#    the frame when unlocked and warms it when locked.
# 2. Verifies the real unlock code paths (finishUnlock and onLockStateChanged)
#    actually set lockRequested/sessionLock.locked to false — without that, the
#    binding never re-evaluates and the frame is never released.
run_node_test <<'JS'
const fs = require('fs')
const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')

// --- 1. Real unlock paths set lock state to false ---------------------------

// finishUnlock() clears lockRequested and sessionLock.locked
const finishUnlockMatch = serviceQml.match(/function finishUnlock\(\) \{[\s\S]*?\n  \}/)
assert(!!finishUnlockMatch, 'Service.qml defines finishUnlock()')
const finishUnlockBody = finishUnlockMatch[0]
assert(/lockRequested\s*=\s*false/.test(finishUnlockBody),
  'finishUnlock sets lockRequested = false')
assert(/sessionLock\.locked\s*=\s*false/.test(finishUnlockBody),
  'finishUnlock sets sessionLock.locked = false')

// onLockStateChanged(!locked) branch clears lockRequested
const lockStateMatch = serviceQml.match(/onLockStateChanged\s*:\s*\{[\s\S]*?\n    \}/)
assert(!!lockStateMatch, 'Service.qml defines onLockStateChanged')
const lockStateBody = lockStateMatch[0]
assert(/!locked/.test(lockStateBody),
  'onLockStateChanged handles the unlocked case (!locked)')
assert(/lockRequested\s*=\s*false/.test(lockStateBody),
  'onLockStateChanged(!locked) sets lockRequested = false')

// --- 2. The preload source binding releases the frame when unlocked -------

const variantsBlock = serviceQml.match(/Variants \{\s*model: Quickshell\.screens[\s\S]*?\n  \}/)
assert(!!variantsBlock, 'the lock service keeps the per-screen preload Variants block')
const sourceLine = variantsBlock[0].match(/^\s*source: (.+)$/m)[1].trim()
assert(/!root\.locked/.test(sourceLine),
  'the preload source binds to the lock state so unlock releases the frame')

function preDecodeSource(locked, desktopOwnsOutput, lockWallpaperUrl) {
  return require('vm').runInNewContext(
    `(${sourceLine})`,
    { desktopOwnsOutput, root: { locked, lockWallpaperUrl } }
  )
}

assertEqual(
  preDecodeSource(false, false, 'file:///w.webp?lockv=1'),
  '',
  'unlocked preload references no decoded frame'
)
assertEqual(
  preDecodeSource(false, true, 'file:///w.webp?lockv=1'),
  '',
  'desktop-owned output never warms the preload'
)
assertEqual(
  preDecodeSource(true, false, 'file:///w.webp?lockv=1'),
  'file:///w.webp?lockv=1',
  'locked preload warms the wallpaper frame before the surface appears'
)
assertEqual(
  preDecodeSource(true, true, 'file:///w.webp?lockv=1'),
  '',
  'locked preload skips an output the desktop background already owns'
)
assertEqual(
  preDecodeSource(true, false, ''),
  '',
  'lock without a wallpaper decodes nothing'
)
JS
