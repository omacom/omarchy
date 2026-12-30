#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

HOME_DIR="$TMPDIR/home"
STATE_DIR="$HOME_DIR/.local/state/omarchy"
mkdir -p "$HOME_DIR/.config/hypr" "$STATE_DIR"

run_lua_bindings() {
  HOME="$HOME_DIR" XDG_CONFIG_HOME="$HOME_DIR/.config" XDG_STATE_HOME="$HOME_DIR/.local/state" OMARCHY_PATH="$ROOT" \
    lua -E - <<'LUA'
package.path = os.getenv("HOME") .. "/.config/?.lua;" .. os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local function proxy(name)
  return setmetatable({ __name = name }, {
    __index = function(self, key)
      local value = proxy((self.__name or "") .. "." .. tostring(key))
      rawset(self, key, value)
      return value
    end,
    __call = function(self, first)
      if self.__name == "hl.dsp.exec_cmd" then
        return { __exec = first }
      end
      return {}
    end,
  })
end

local bindings = {}

hl = setmetatable({
  dsp = proxy("hl.dsp"),
  plugin = { load = function() end },
  bind = function(keys, dispatcher, opts)
    opts = opts or {}
    local cmd = (type(dispatcher) == "table" and dispatcher.__exec) or ""
    table.insert(bindings, {
      keys = keys,
      description = opts.description or "",
      cmd = cmd,
    })
  end,
  unbind = function() end,
  config = function() end,
  env = function() end,
  monitor = function() end,
  window_rule = function() end,
  workspace_rule = function() end,
  layer_rule = function() end,
  gesture = function() end,
  animation = function() end,
  curve = function() end,
  exec_cmd = function() end,
  dispatch = function() end,
  on = function() end,
  timer = function() end,
  get_config = function() return nil end,
  get_active_window = function() return nil end,
}, {
  __index = function() return function() return {} end end,
})

require("default.hypr.omarchy")
pcall(require, "hypr.bindings")
require("default.hypr.plugin-bindings")

for _, b in ipairs(bindings) do
  print(b.keys .. "\t" .. b.description .. "\t" .. b.cmd)
end
LUA
}

# User binding that should beat any plugin trying to claim the same chord.
cat >"$HOME_DIR/.config/hypr/bindings.lua" <<'LUA'
o.bind("SUPER + ALT + F10", "User custom", "my-custom-cmd")
LUA

# Write enabled plugin keybindings: valid toggle/summon/call, conflicts with
# default and user bindings, and unsafe entries that must be ignored.
cat >"$STATE_DIR/plugin-keybindings.tsv" <<'TSV'
sd.agentcloud-todos	SUPER + ALT + F11	Todos	toggle		
sd.agentcloud-todos	SUPER + ALT + F12	Summon todos	summon		{"tab":"inbox"}
sd.agentcloud-todos	SUPER + CTRL + F11	New todo	call	capture	
sd.agentcloud-todos	SUPER + CTRL + F12	New todo with args	call	capture	{"urgent":true}
sd.agentcloud-todos	SUPER + RETURN	Conflict with default	toggle		
sd.agentcloud-todos	SUPER + ALT + F10	Conflict with user	toggle		
bad;id	SUPER + CTRL + F9	Bad id	toggle		
sd.agentcloud-todos	SUPER + CTRL + F8	Bad action	exec		
sd.agentcloud-todos	SUPER + CTRL + F7	Bad func	call	bad;fn	
TSV

stderr_file="$TMPDIR/stderr.txt"
if ! stdout=$(run_lua_bindings 2>"$stderr_file"); then
  fail "loading plugin keybindings failed" "$(cat "$stderr_file")"
fi
stderr=$(cat "$stderr_file")

grep -Fq $'SUPER + ALT + F11\tTodos\tomarchy-shell -q shell toggle '\''sd.agentcloud-todos'\''' <<<"$stdout" \
  || fail "toggle plugin keybinding generates expected IPC command" "$stdout"
pass "toggle plugin keybinding generates expected IPC command"

grep -Fq $'SUPER + ALT + F12\tSummon todos\tomarchy-shell -q shell summon '\''sd.agentcloud-todos'\'' '\''{"tab":"inbox"}'\''' <<<"$stdout" \
  || fail "summon plugin keybinding with args generates expected IPC command" "$stdout"
pass "summon plugin keybinding with args generates expected IPC command"

grep -Fq $'SUPER + CTRL + F11\tNew todo\tomarchy-shell -q shell call '\''sd.agentcloud-todos'\'' '\''capture'\'' '\''{}'\''' <<<"$stdout" \
  || fail "call plugin keybinding without args defaults payload to {}" "$stdout"
pass "call plugin keybinding without args defaults payload to {}"

grep -Fq $'SUPER + CTRL + F12\tNew todo with args\tomarchy-shell -q shell call '\''sd.agentcloud-todos'\'' '\''capture'\'' '\''{"urgent":true}'\''' <<<"$stdout" \
  || fail "call plugin keybinding with args generates expected IPC command" "$stdout"
pass "call plugin keybinding with args generates expected IPC command"

! grep -Fq "Conflict with default" <<<"$stdout" \
  || fail "shipped default binding wins over conflicting plugin binding" "$stdout"
grep -Fq "skipping conflicting binding SUPER + RETURN (Conflict with default)" <<<"$stderr" \
  || fail "conflict with shipped default logs a warning" "$stderr"
pass "shipped default binding wins with warning"

! grep -Fq "Conflict with user" <<<"$stdout" \
  || fail "user bindings.lua wins over conflicting plugin binding" "$stdout"
grep -Fq "skipping conflicting binding SUPER + ALT + F10 (Conflict with user)" <<<"$stderr" \
  || fail "conflict with user bindings.lua logs a warning" "$stderr"
pass "user bindings.lua wins with warning"

! grep -Fq "Bad id" <<<"$stdout" || fail "unsafe plugin id is ignored" "$stdout"
! grep -Fq "Bad action" <<<"$stdout" || fail "unsafe action is ignored" "$stdout"
! grep -Fq "Bad func" <<<"$stdout" || fail "unsafe function name is ignored" "$stdout"
pass "unsafe TSV entries are ignored"

# Removing/disabling the plugin clears its bindings on reload.
: >"$STATE_DIR/plugin-keybindings.tsv"
if ! stdout_after=$(run_lua_bindings 2>"$stderr_file"); then
  fail "reloading plugin keybindings failed" "$(cat "$stderr_file")"
fi
! grep -Fq "sd.agentcloud-todos" <<<"$stdout_after" \
  || fail "disabling/removing plugin removes its keybindings" "$stdout_after"
pass "disabling/removing plugin removes its keybindings"
