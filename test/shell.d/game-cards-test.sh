#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

# The keys of Cards follow the letters of the keyboard layout, not their places.
node --input-type=module - "$ROOT" <<'NODE'
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import assert from 'node:assert/strict';

const root = process.argv[2];

// Colemak N is on physical KeyJ. Old physical KeyN now types K.
const cardsHtml = fs.readFileSync(path.join(root, 'default/games/vibes/cards/index.html'), 'utf8');
const cardsKeys = cardsHtml.slice(cardsHtml.indexOf('const ACTIONS = {'), cardsHtml.indexOf('// The mouse,'));
const listeners = {};
const cardsInput = vm.runInNewContext(cardsKeys + '\n({ wasPressed, isHeld })', {
  KEY_REPEAT: true,
  _unlockSound() {},
  addEventListener(type, listener) { listeners[type] = listener; },
});
listeners.keydown({ code: 'KeyN', key: 'k', preventDefault() {} });
assert.equal(cardsInput.wasPressed('deal'), false, 'Colemak K must not deal');
listeners.keydown({ code: 'KeyJ', key: 'N', preventDefault() {} });
assert.equal(cardsInput.wasPressed('deal'), true, 'Colemak N must deal');
assert.equal(cardsInput.isHeld('deal'), true);
listeners.keydown({ code: 'KeyJ', key: 'j', repeat: true, preventDefault() {} });
assert.equal(cardsInput.isHeld('deal'), true, 'A layout change during auto-repeat must preserve the held binding');
listeners.keyup({ code: 'KeyJ' });  // A window that loses the focus releases held keys by code.
assert.equal(cardsInput.isHeld('deal'), false);
NODE

pass "Cards deals with the N of the keyboard layout"
