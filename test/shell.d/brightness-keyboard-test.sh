#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
leds_dir="$test_tmp/leds"
state_home="$test_tmp/state"
runtime_dir="$test_tmp/runtime"
level_file="$test_tmp/level"
call_log="$test_tmp/calls"
mkdir -p "$mock_bin" "$leds_dir/dell::kbd_backlight" "$state_home" "$runtime_dir"

cat >"$mock_bin/brightnessctl" <<'SH'
#!/bin/bash
printf 'brightnessctl %s\n' "$*" >>"$CALL_LOG"
if [[ $1 == "-d" ]]; then
  shift 2
fi
case "${1:-}" in
  get)
    cat "$LEVEL_FILE"
    ;;
  max)
    printf '2\n'
    ;;
  set)
    printf '%s\n' "$2" >"$LEVEL_FILE"
    ;;
esac
SH
if ! command -v flock >/dev/null 2>&1; then
  cat >"$mock_bin/flock" <<'SH'
#!/bin/bash
exit 0
SH
fi
chmod +x "$mock_bin"/*

run_kbd() {
  PATH="$mock_bin:$PATH" \
    OMARCHY_LEDS_DIR="$leds_dir" \
    XDG_STATE_HOME="$state_home" \
    XDG_RUNTIME_DIR="$runtime_dir" \
    LEVEL_FILE="$level_file" \
    CALL_LOG="$call_log" \
    bash "$ROOT/bin/omarchy-brightness-keyboard" "$@"
}

# 1. off saves level in XDG_STATE_HOME and survives clearing XDG_RUNTIME_DIR (reboot)
printf '2\n' >"$level_file"
: >"$call_log"
run_kbd off
[[ $(<"$level_file") == "0" ]] || fail "off blanks the keyboard backlight"
rm -rf "${runtime_dir:?}"/*
run_kbd restore
[[ $(<"$level_file") == "2" ]] || fail "restore brings back saved level after runtime dir is cleared"
[[ ! -e "$state_home/omarchy/brightness-keyboard-dell::kbd_backlight" ]] || fail "saved state file should be removed after restore"

# 2. repeated off does not overwrite the saved level with 0
printf '2\n' >"$level_file"
run_kbd off
run_kbd off
[[ $(<"$state_home/omarchy/brightness-keyboard-dell::kbd_backlight") == "2" ]] || fail "second off keeps original saved level"

# 3. restore does not overwrite a newer non-zero level when keys are already lit
printf '1\n' >"$level_file"
: >"$call_log"
run_kbd restore
[[ $(<"$level_file") == "1" ]] || fail "restore preserves newer non-zero brightness level"
[[ ! -e "$state_home/omarchy/brightness-keyboard-dell::kbd_backlight" ]] || fail "saved state file should be cleared when keys are already lit"

# 4. autostart runs restore on login and restores the saved level
printf '2\n' >"$level_file"
run_kbd off
[[ $(<"$level_file") == "0" ]] || fail "off blanks the keyboard backlight before login restore test"
rm -rf "${runtime_dir:?}"/*
mkdir -p "$test_tmp/home"

PATH="$mock_bin:$ROOT/bin:$PATH" \
  HOME="$test_tmp/home" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_LEDS_DIR="$leds_dir" \
  XDG_STATE_HOME="$state_home" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  LEVEL_FILE="$level_file" \
  CALL_LOG="$call_log" \
  lua - <<'LUA' || fail "autostart.lua should restore keyboard backlight on login"
local handlers = {}
local ran = {}

hl = {
  on = function(event, fn) handlers[event] = fn end,
  exec_cmd = function(cmd)
    ran[cmd] = true
    if cmd == "omarchy-brightness-keyboard restore" then
      assert(os.execute("bash " .. os.getenv("OMARCHY_PATH") .. "/bin/" .. cmd), "failed to execute " .. cmd)
    end
  end,
}

o = {
  launch = function(cmd) return cmd end,
  cloud = function() return false end,
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/autostart.lua")
assert(handlers["hyprland.start"], "autostart.lua did not register hyprland.start")
handlers["hyprland.start"]()
assert(ran["omarchy-brightness-keyboard restore"], "hyprland.start did not run omarchy-brightness-keyboard restore")
LUA

[[ $(<"$level_file") == "2" ]] || fail "autostart login restore brings back saved keyboard backlight level"
[[ ! -e "$state_home/omarchy/brightness-keyboard-dell::kbd_backlight" ]] || fail "saved state file should be removed after autostart login restore"

pass "keyboard backlight state persists across reboot and preserves newer lit levels"
