#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

# Load the clipboard bindings and fire one in a fake window, printing what it
# hands to Hyprland. "o.universal_paste" fires the scripted paste.
fire() {
  OMARCHY_PATH="$ROOT" TEST_KEYS="$1" TEST_CLASS="$2" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local binds = {}
o = {
  bind = function(keys, description, dispatcher)
    binds[keys] = dispatcher
  end,
}

hl = {
  dsp = {
    send_key_state = function(key)
      return ("send %s %s %s"):format(key.mods, key.key, key.state)
    end,
    global = function(name) return "global " .. name end,
  },
  dispatch = function(action) print(action) end,
  timer = function(callback) callback() end,
  get_active_window = function() return { class = os.getenv("TEST_CLASS"), tags = {} } end,
}

require("default.hypr.bindings.clipboard")

local keys = os.getenv("TEST_KEYS")
if keys == "o.universal_paste" then
  o.universal_paste()
else
  binds[keys]()
end
LUA
}

assert_fires() {
  local description="$1" expected="$2"
  shift 2
  local actual

  actual=$(fire "$@") || fail "$description" "$actual"
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

assert_fires "Super + V pastes outside the Windows VM" \
  $'send CTRL V down\nsend CTRL V up' "SUPER + V" "chromium"
assert_fires "Super + V reaches the Windows VM as Win + V" \
  $'send SUPER V down\nsend SUPER V up' "SUPER + V" "xfreerdp"
assert_fires "the clipboard manager lets go of Win in the Windows VM first" \
  $'send  Control_L down\nsend  Control_L up\nsend  Super_L up\nsend  Super_R up\nglobal omarchy:panel.omarchy.clipboard' \
  "SUPER + CTRL + V" "xfreerdp"
assert_fires "the scripted paste presses a real Ctrl in the Windows VM" \
  $'send  Control_L down\nsend CTRL V down\nsend CTRL V up\nsend  Control_L up' "o.universal_paste" "xfreerdp"
