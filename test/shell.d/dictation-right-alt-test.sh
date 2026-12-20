#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

bindings="$ROOT/default/hypr/bindings/dictation.lua"
grep -F 'local keys = { "code:108" }' "$bindings" >/dev/null ||
  fail "Right Alt dictation binds the physical keycode"
if grep -F 'local keys = { "ALT + Alt_R" }' "$bindings" >/dev/null; then
  fail "Right Alt dictation no longer depends on the Alt_R keysym"
fi
pass "Right Alt dictation binds the physical keycode"
