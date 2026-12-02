#!/bin/bash

set -euo pipefail

# shellcheck source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

python3 "$ROOT/test/helpers/desktop-keyboard-process.py"

require_command lua

lua - <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path
require("default.hypr.helpers")
io.popen = function(cmd) error("keyboard configuration waited for: " .. cmd) end
os.execute = io.popen
hl = { on = function() end, get_layers = function() return {} end }
require("default.hypr.apps.rog-ally-keyboard")
LUA
pass "loading the keyboard configuration needs no subprocess"
