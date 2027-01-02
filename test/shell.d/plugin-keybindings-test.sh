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

# US International keeps the number row, so SUPER + 1 still collides with
# workspace 1's SUPER + code:10.
mkdir -p "$HOME_DIR/.config/omarchy"
printf 'XKBLAYOUT=us\nXKBVARIANT=intl\n' >"$HOME_DIR/.config/omarchy/keyboard-layouts"
cat >"$STATE_DIR/plugin-keybindings.tsv" <<'TSV'
sd.agentcloud-todos	SUPER + 1	Steal workspace	toggle		
TSV
if ! stdout_intl=$(run_lua_bindings 2>"$stderr_file"); then
  fail "loading plugin keybindings on US International failed" "$(cat "$stderr_file")"
fi
stderr_intl=$(cat "$stderr_file")
! grep -Fq "Steal workspace" <<<"$stdout_intl" \
  || fail "US International still treats SUPER + 1 as a workspace conflict" "$stdout_intl"
grep -Fq "skipping conflicting binding SUPER + 1 (Steal workspace)" <<<"$stderr_intl" \
  || fail "US International workspace conflict logs a warning" "$stderr_intl"
pass "US International workspace shortcuts still conflict with SUPER + 1"

# Documented hl.unbind frees the chord, so a plugin can take it afterwards.
rm -f "$HOME_DIR/.config/omarchy/keyboard-layouts"
cat >"$HOME_DIR/.config/hypr/bindings.lua" <<'LUA'
hl.unbind("SUPER + SHIFT + B")
LUA
cat >"$STATE_DIR/plugin-keybindings.tsv" <<'TSV'
sd.agentcloud-todos	SUPER + SHIFT + B	Plugin browser	toggle		
TSV
if ! stdout_unbind=$(run_lua_bindings 2>"$stderr_file"); then
  fail "loading plugin keybindings after hl.unbind failed" "$(cat "$stderr_file")"
fi
grep -Fq $'SUPER + SHIFT + B\tPlugin browser\tomarchy-shell -q shell toggle '\''sd.agentcloud-todos'\''' <<<"$stdout_unbind" \
  || fail "plugin binding claims a chord freed by hl.unbind" "$stdout_unbind"
! grep -Fq "skipping conflicting binding SUPER + SHIFT + B" <<<"$(cat "$stderr_file")" \
  || fail "hl.unbind leaves the freed chord blocked" "$(cat "$stderr_file")"
pass "plugin binding claims a chord freed by hl.unbind"

# Reload still runs hyprctl when a Hyprland session is present. Drive the
# command PluginRegistry actually launches, with a stub hyprctl on PATH.
require_command node
reload_log="$TMPDIR/hyprctl.log"
mkdir -p "$TMPDIR/bin"
cat >"$TMPDIR/bin/hyprctl" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$HYPRCTL_LOG"
STUB
chmod +x "$TMPDIR/bin/hyprctl"
sync_script=$(node -e '
const fs = require("fs")
const src = fs.readFileSync(process.argv[1], "utf8")
const start = src.indexOf("keybindingsSyncProcess.command")
const end = src.indexOf("\"--\"", start)
if (start < 0 || end < 0) process.exit(1)
const parts = [...src.slice(start, end).matchAll(/"((?:\\.|[^"\\])*)"/g)].map(m => JSON.parse("\"" + m[1] + "\""))
const cIndex = parts.indexOf("-c")
if (cIndex < 0 || cIndex + 1 >= parts.length) process.exit(1)
process.stdout.write(parts.slice(cIndex + 1).join(""))
' "$ROOT/shell/services/PluginRegistry.qml")
[[ -n $sync_script ]] || fail "PluginRegistry exposes the keybinding sync command"
sync_target="$STATE_DIR/plugin-keybindings-reload.tsv"
sync_content=$'sd.agentcloud-todos\tSUPER + ALT + F11\tTodos\ttoggle\t\t\n'
PATH="$TMPDIR/bin:$PATH" HYPRCTL_LOG="$reload_log" HYPRLAND_INSTANCE_SIGNATURE=test \
  bash -c "$sync_script" -- "$sync_target" "$sync_content"
grep -qx 'reload' "$reload_log" || fail "plugin keybinding sync reloads Hyprland" "$(cat "$reload_log" 2>/dev/null || true)"
printf '%s' "$sync_content" | cmp -s - "$sync_target" || fail "plugin keybinding sync writes the state file" "$(cat "$sync_target" 2>/dev/null || true)"
pass "plugin keybinding sync reloads Hyprland"
