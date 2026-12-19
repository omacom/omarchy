#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

# Reload this session's Hyprland, as a desktop does, even when run over ssh.
export HYPRLAND_INSTANCE_SIGNATURE=test

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
home_dir="$tmpdir/home"
state_file="$home_dir/.local/state/omarchy/input/pointer-speed"
mkdir -p "$stub_dir" "$home_dir"

for command in hyprctl omarchy-notification-send; do
  printf '#!/bin/bash\nprintf "%%s\\n" "%s $*" >>"%s/commands.log"\n' "$command" "$tmpdir" >"$stub_dir/$command"
done
chmod +x "$stub_dir"/*

run() {
  HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" OMARCHY_PATH="$ROOT" PATH="$stub_dir:$ROOT/bin:$PATH" "$@"
}

[[ $(run omarchy-hyprland-pointer-speed) == "normal" ]] || fail "pointer speed starts out normal"
pass "pointer speed starts out normal"

run omarchy-hyprland-pointer-speed fast
[[ $(run omarchy-hyprland-pointer-speed) == "fast" ]] || fail "fast is reported"
[[ $(cat "$state_file") == "0.25" ]] || fail "fast is saved as its sensitivity"
grep -qx 'hyprctl reload' "$tmpdir/commands.log" || fail "a new pointer speed reloads Hyprland"
expected_label=$(jq -r '."pointerSpeed.fast"' "$ROOT/default/i18n/en/cli.json")
grep -qF -- "$expected_label" "$tmpdir/commands.log" || fail "a new pointer speed is announced"
pass "fast is saved, reloaded and announced"

# A step replaces the one before it.
run omarchy-hyprland-pointer-speed slowest
[[ $(run omarchy-hyprland-pointer-speed) == "slowest" ]] || fail "slowest replaces fast"
[[ $(cat "$state_file") == "-0.5" ]] || fail "slowest is saved as its sensitivity"
pass "a step replaces the one before it"

if run omarchy-hyprland-pointer-speed warp 2>/dev/null; then
  fail "an unknown level is refused"
fi
[[ $(run omarchy-hyprland-pointer-speed) == "slowest" ]] || fail "a refused level leaves the choice alone"
pass "an unknown level is refused"

run omarchy-hyprland-pointer-speed normal
[[ $(run omarchy-hyprland-pointer-speed) == "normal" ]] || fail "normal is reported"
[[ ! -e $state_file ]] || fail "normal drops the saved level"
pass "normal drops the saved level"

# Hyprland loads the state from XDG_STATE_HOME, so the level has to land there.
state_home="$tmpdir/state"
HOME="$home_dir" XDG_STATE_HOME="$state_home" OMARCHY_PATH="$ROOT" PATH="$stub_dir:$ROOT/bin:$PATH" omarchy-hyprland-pointer-speed fastest
[[ -f $state_home/omarchy/input/pointer-speed ]] || fail "pointer speed follows XDG_STATE_HOME"
[[ $(HOME="$home_dir" XDG_STATE_HOME="$state_home" PATH="$ROOT/bin:$PATH" omarchy-hyprland-pointer-speed) == "fastest" ]] || fail "pointer speed is read from XDG_STATE_HOME"
pass "pointer speed follows XDG_STATE_HOME"

# A failed save keeps the level already chosen.
run omarchy-hyprland-pointer-speed fast
chmod a-w "${state_file%/*}"
if run omarchy-hyprland-pointer-speed slow 2>/dev/null; then
  chmod u+w "${state_file%/*}"
  fail "a failed save is reported"
fi
chmod u+w "${state_file%/*}"
[[ $(run omarchy-hyprland-pointer-speed) == "fast" ]] || fail "a failed save keeps the level already chosen"
pass "a failed save keeps the level already chosen"

# default/hypr/pointer-speed.lua applies the saved number as Hyprland's input
# sensitivity, after whatever input.lua already set.
if command -v lua >/dev/null 2>&1; then
  lua_state="$tmpdir/lua-state"
  mkdir -p "$lua_state/omarchy/input"
  cat >"$tmpdir/fake.lua" <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path

applied = {}
hl = {
  config = function(config) applied[#applied + 1] = config end,
  on = function() end,
  get_windows = function() return {} end,
  get_config = function() return nil end,
  get_option = function() return nil end,
  get_monitors = function() return {} end,
  monitor = function() end,
  env = function() end,
  dispatch = function() end,
  plugin = { load = function() end },
  config_dir = os.getenv("HOME"),
}
o = { workspaces = { identities = function() return {} end }, window = function() end }

function sensitivity()
  local value = 0
  for _, config in ipairs(applied) do
    if config.input and config.input.sensitivity ~= nil then
      value = config.input.sensitivity
    end
  end
  return value
end

function check(condition, message)
  if not condition then error(message, 2) end
end
LUA

  run_lua() {
    ROOT="$ROOT" XDG_STATE_HOME="$lua_state" lua -e "dofile('$tmpdir/fake.lua')" - <<<"$1"
  }

  # No saved level leaves input.lua's sensitivity alone.
  run_lua '
hl.config({ input = { sensitivity = 0.35 } })
require("default.hypr.pointer-speed")
check(sensitivity() == 0.35, "an untouched menu leaves input.lua alone, got " .. sensitivity())
' || fail "an untouched menu leaves input.lua alone"
  pass "an untouched menu leaves input.lua alone"

  # A saved level wins over input.lua's sensitivity.
  printf '%s\n' 0.25 >"$lua_state/omarchy/input/pointer-speed"
  run_lua '
hl.config({ input = { sensitivity = 0.35 } })
require("default.hypr.pointer-speed")
check(sensitivity() == 0.25, "the saved level wins over input.lua, got " .. sensitivity())
' || fail "the saved level wins over input.lua"
  pass "the saved level wins over input.lua"

  # Every step is applied as the sensitivity the command saved.
  for level in slowest:-0.5 slow:-0.25 fast:0.25 fastest:0.5; do
    printf '%s\n' "${level#*:}" >"$lua_state/omarchy/input/pointer-speed"
    run_lua "
require(\"default.hypr.pointer-speed\")
check(sensitivity() == ${level#*:}, \"${level%:*} is applied as ${level#*:}, got \" .. sensitivity())
" || fail "${level%:*} is applied as ${level#*:}"
  done
  pass "every step is applied as the sensitivity the command saved"

  # A state file that is not a valid sensitivity is ignored.
  printf '%s\n' warp >"$lua_state/omarchy/input/pointer-speed"
  run_lua '
hl.config({ input = { sensitivity = 0.35 } })
require("default.hypr.pointer-speed")
check(sensitivity() == 0.35, "a corrupt state file is ignored, got " .. sensitivity())
' || fail "a corrupt state file is ignored"
  printf '%s\n' 7 >"$lua_state/omarchy/input/pointer-speed"
  run_lua '
hl.config({ input = { sensitivity = 0.35 } })
require("default.hypr.pointer-speed")
check(sensitivity() == 0.35, "an out-of-range state file is ignored, got " .. sensitivity())
' || fail "an out-of-range state file is ignored"
  pass "a corrupt state file is ignored"

  # Loading the Hyprland config applies the saved level: toggles.lua requires
  # the module.
  printf '%s\n' 0.25 >"$lua_state/omarchy/input/pointer-speed"
  run_lua '
require("default.hypr.toggles")
check(sensitivity() == 0.25, "loading the config applies the saved level, got " .. sensitivity())
' || fail "loading the config applies the saved level"
  pass "loading the config applies the saved level"
else
  printf 'skip - lua is not installed, so default/hypr/pointer-speed.lua was not run\n'
fi

run omarchy-hyprland-pointer-speed normal
