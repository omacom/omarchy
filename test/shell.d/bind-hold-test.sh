#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua

HOME="$(mktemp -d)" OMARCHY_PATH="$ROOT" lua - <<'LUA' || fail "hold bindings pair each release with its press"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local binds, ran, on_key = {}, {}, nil
local key_listeners = 0
hl = setmetatable({
  on = function(event, handler)
    if event == "input.keyboard.key" then
      key_listeners = key_listeners + 1
      on_key = handler
    end
  end,
  dsp = setmetatable({}, {
    __index = function(_, name)
      return function(arg) return { dsp = name, arg = arg } end
    end,
  }),
  bind = function(keys, dispatcher, opts)
    table.insert(binds, { keys = keys, dispatcher = dispatcher, opts = opts })
  end,
  exec_cmd = function(command) table.insert(ran, command) end,
  dispatch = function(dispatcher) table.insert(ran, dispatcher.dsp .. " " .. dispatcher.arg) end,
}, {
  __index = function()
    return function() return {} end
  end,
})

require("default.hypr.helpers")

local function ran_since(fn)
  local before = #ran
  fn()
  return table.concat({ table.unpack(ran, before + 1) }, "\n")
end

local edges = {}
local function on_hold(active) table.insert(edges, active) end
local options = { locked = true, on_hold = on_hold }
o.bind_hold("SUPER + X", "Start", "start-cmd", "Stop", "stop-cmd", options)
local press, release = binds[1], binds[2]
assert(press.keys == "SUPER + X" and release.keys == "SUPER + X", "both halves bind the same keys")
assert(press.opts.description == "Start" and release.opts.description == "Stop", "each half keeps its description")
assert(not press.opts.release and not press.opts.transparent, "the press half is an ordinary bind")
assert(release.opts.release and release.opts.transparent and release.opts.ignore_mods,
  "the release half survives keys typed and modifiers changed during the hold")
assert(release.opts.non_consuming, "the release half leaves the key to apps when its press did not run")
assert(press.opts.locked and release.opts.locked, "caller options apply to both halves")
assert(press.opts.on_hold == nil and release.opts.on_hold == nil, "Hyprland only sees bind options")
assert(options.release == nil and options.description == nil and options.on_hold == on_hold, "caller options are not modified")
assert(o.bind_commands[press.dispatcher] == "start-cmd" and o.bind_commands[release.dispatcher] == "stop-cmd",
  "the keybindings menu can run each half")

assert(ran_since(release.dispatcher) == "", "a release without its press does nothing")
assert(#edges == 0, "a release without its press does not notify the callback")
assert(ran_since(press.dispatcher) == "start-cmd", "the press runs its command")
assert(#edges == 1 and edges[1] == true, "the press notifies the callback")
assert(ran_since(release.dispatcher) == "stop-cmd", "the release ends what the press started")
assert(ran_since(release.dispatcher) == "", "a release runs once per press")
assert(#edges == 2 and edges[2] == false, "the release notifies the callback exactly once")

o.bind_hold("SUPER + R", "Start", "start-cmd", "Stop", "stop-cmd",
  { repeating = true, long_press = true, click = true, drag = true, locked = true })
local repeat_release, repeat_press = table.remove(binds), table.remove(binds)
assert(repeat_press.opts.repeating, "the press half keeps its options")
for _, key in ipairs({ "repeating", "long_press", "click", "drag" }) do
  assert(repeat_release.opts[key] == nil, "the release half drops " .. key)
end
assert(repeat_release.opts.locked, "the release half keeps other options")

o.bind_hold("SUPER + Z", "Start", hl.dsp.exec_cmd("start-dsp"), "Stop", function() table.insert(ran, "stop-fn") end)
assert(ran_since(binds[3].dispatcher) == "exec_cmd start-dsp", "dispatchers are dispatched")
assert(ran_since(binds[4].dispatcher) == "stop-fn", "functions are called")
assert(ran_since(binds[2].dispatcher) == "", "each hold binding tracks its own press")

-- Hyprland skips the release bind while the screen is locked or an app
-- inhibits shortcuts, so the held key's own raw release ends the hold too.
local function key(code, state) return function() on_key(code, 0, state) end end
o.bind_hold("ALT + Alt_R", "Start", "start-cmd", "Stop", "stop-cmd", { on_hold = on_hold })
assert(key_listeners == 1, "keyboard holds share one raw key listener")
local alt_press, alt_release = binds[#binds - 1], binds[#binds]
key(108, 1)()
assert(ran_since(alt_press.dispatcher) == "start-cmd", "the hold starts on its press")
assert(ran_since(function() key(38, 1)() key(38, 0)() end) == "", "another key typed during the hold ends nothing")
assert(ran_since(key(108, 0)) == "stop-cmd", "the held key's own release ends the hold without its release bind")
assert(ran_since(alt_release.dispatcher) == "", "a release bind firing after it runs nothing more")
assert(#edges == 4 and edges[3] == true and edges[4] == false, "the raw release notifies the callback exactly once")
assert(ran_since(function() key(108, 1)() key(108, 0)() end) == "", "a release whose press bind never ran, like AltGr typing, ends nothing")
assert(#edges == 4, "a raw release without its press does not notify the callback")

-- A press filed under the wrong key, as when a deferred press bind fires after
-- another key went down, must not end a later hold of the same binding.
key(38, 1)()
ran_since(alt_press.dispatcher)
assert(ran_since(alt_release.dispatcher) == "stop-cmd", "the release bind ends a misfiled hold")
key(108, 1)()
assert(ran_since(alt_press.dispatcher) == "start-cmd", "the next hold starts")
assert(ran_since(function() key(38, 0)() end) == "", "the earlier misfiled key's release doesn't end the later hold")
assert(ran_since(key(108, 0)) == "stop-cmd", "the later hold ends on its own key")

edges = {}
o.bind_hold("SUPER + mouse:275", "Start", "start-cmd", "Stop", "stop-cmd", { on_hold = on_hold })
assert(key_listeners == 1, "a mouse hold adds no raw key listener")
local mouse_press, mouse_release = binds[#binds - 1], binds[#binds]
key(133, 1)()
assert(ran_since(mouse_press.dispatcher) == "start-cmd", "a mouse hold starts on its press")
assert(ran_since(key(133, 0)) == "", "a key released during a mouse hold doesn't end it")
assert(#edges == 1 and edges[1] == true, "a key released during a mouse hold does not notify its callback")
assert(ran_since(mouse_release.dispatcher) == "stop-cmd", "a mouse hold ends on its release bind")
assert(#edges == 2 and edges[2] == false, "a mouse hold notifies its callback on release")
LUA
pass "hold bindings pair each release with its press"

# Hyprland runs the config in a fresh Lua state on every reload, so a press from
# before the reload is forgotten. Each lua run below stands in for one config load.
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch/home" "$scratch/runtime/hypr/test-instance"
hold_load() {
  HOME="$scratch/home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$scratch/runtime" HYPRLAND_INSTANCE_SIGNATURE=test-instance \
    PRESS="${1:-}" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local binds = {}
hl = setmetatable({
  bind = function(keys, dispatcher, opts) table.insert(binds, dispatcher) end,
  exec_cmd = function(command) print(command) end,
}, { __index = function() return function() return {} end end })
require("default.hypr.helpers")
o.bind_hold("ALT + Alt_R", "Start", "start-cmd", "Stop", "stop-cmd")
if os.getenv("PRESS") == "press" then binds[1]() end
LUA
}

[[ $(hold_load press) == "start-cmd" ]] || fail "a hold starts on its press"
[[ $(hold_load) == "stop-cmd" ]] || fail "a reload during a hold ends it, since the new config never saw the press"
[[ -z $(hold_load) ]] || fail "a hold cut off by a reload ends only once"
pass "a reload during a hold ends the hold"
