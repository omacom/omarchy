#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp/home" XDG_CONFIG_HOME="$test_tmp/config" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$test_tmp/runtime"
export DICTATION_LOG="$test_tmp/calls" DICTATION_INSTALLED="voxtype superwhisper hex"
mkdir -p "$test_tmp/bin" "$XDG_CONFIG_HOME/omarchy/defaults" "$XDG_RUNTIME_DIR"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"
config="$XDG_CONFIG_HOME/omarchy/defaults/dictation"

cat > "$test_tmp/bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
case "$1" in
  omarchy-dictation-*|omarchy-install-dictation-*) command -v "$1" >/dev/null ;;
  *) [[ " $DICTATION_INSTALLED " == *" $1 "* ]] ;;
esac
SH
cat > "$test_tmp/bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
! omarchy-cmd-present "$1"
SH
cat > "$test_tmp/bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
printf '%s\n' "$*" > "$DICTATION_INSTALL_LOG"
SH
export DICTATION_INSTALL_LOG="$test_tmp/install"
for backend in voxtype superwhisper; do
  cat > "$test_tmp/bin/$backend" <<'SH'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >> "$DICTATION_LOG"
if [[ ${0##*/} == "superwhisper" && $1 == "status" ]]; then echo "{\"phase\":\"${SUPERWHISPER_PHASE:-idle}\"}"; exit 0; fi
if [[ $1 == "status" ]]; then echo "${VOXTYPE_STATUS:-idle}"; exit 0; fi
if [[ -n ${FAIL_SETUP_STEP:-} && $* == "$FAIL_SETUP_STEP" ]]; then exit 7; fi
if [[ ${0##*/} == "superwhisper" && $1 == "shortcuts" && ${DICTATION_EXIT:-0} == 0 ]]; then
  if [[ $2 == "show" ]]; then
    cat "$SHORTCUT_STATE"
  elif [[ $2 == "set" ]]; then
    chord=$4
    [[ $chord != "none" ]] || chord=""
    updated=$(jq --arg action "$3" --arg chord "$chord" '.shortcuts[$action] = $chord' "$SHORTCUT_STATE")
    jq -e '.shortcuts | .hold != "RightAlt" and (.hold != "" or .toggle != "")' <<< "$updated" >/dev/null || exit 1
    printf '%s\n' "$updated" > "$SHORTCUT_STATE"
  fi
fi
exit "${DICTATION_EXIT:-0}"
SH
done
# Like Hex: control commands exit 3 until `hex start` brings it up,
# `stop --print` hands back the transcript instead of pasting it and exits 1
# when nothing is recording, and `status --json` reports a recording a moment
# after it starts (HEX_STATUS_LAG keeps it reporting idle; HEX_STATUS_EXIT
# makes it fail to answer).
export HEX_STATE="$test_tmp/hex-state"
echo idle > "$HEX_STATE"
cat > "$test_tmp/bin/hex" <<'SH'
#!/bin/bash
[[ $1 == "status" ]] || printf 'hex %s\n' "$*" >> "$DICTATION_LOG"
if [[ $1 == "model" ]]; then
  exit "${HEX_MODEL_EXIT:-0}"
elif [[ $1 == "start" ]]; then
  echo idle > "$HEX_STATE"
elif [[ ! -e $HEX_STATE ]]; then
  exit 3
elif [[ $* == "status --json" ]]; then
  [[ -z ${HEX_STATUS_EXIT:-} ]] || exit "$HEX_STATUS_EXIT"
  if [[ $(< "$HEX_STATE") == "dictating" && -z ${HEX_STATUS_LAG:-} ]]; then
    echo '{"capture":{"state":"recording","recording":"dictation"}}'
  else
    echo '{"capture":{"state":"idle","recording":null}}'
  fi
elif [[ $* == "dictation start" ]]; then
  echo dictating > "$HEX_STATE"
elif [[ $* == "dictation cancel" ]]; then
  if [[ $(< "$HEX_STATE") != "dictating" ]]; then
    echo "hex: dictation isn't recording; nothing to cancel" >&2
    exit 1
  fi
  echo idle > "$HEX_STATE"
elif [[ $* == "dictation stop --print" ]]; then
  if [[ $(< "$HEX_STATE") != "dictating" ]]; then
    echo "hex: dictation isn't recording; nothing to print" >&2
    exit 1
  fi
  echo idle > "$HEX_STATE"
  echo hello
fi
SH
for command in omarchy-pkg-add omarchy-clipboard-paste-text omarchy-notification-send hyprctl omarchy-restart-hyprctl omarchy-restart-shell; do
  cat > "$test_tmp/bin/$command" <<'SH'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >> "$DICTATION_LOG"
exit "${SETUP_EXIT:-0}"
SH
done
cat > "$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
if [[ $* == "--user is-active --quiet superwhisper.service" ]]; then
  [[ ${DICTATION_SERVICE_ACTIVE:-1} == 1 ]]
else
  printf '%s %s\n' "${0##*/}" "$*" >> "$DICTATION_LOG"
  exit "${SERVICE_EXIT:-0}"
fi
SH
cat > "$test_tmp/bin/omarchy-hw-vulkan" <<'SH'
#!/bin/bash
exit 1
SH
cat > "$test_tmp/bin/gum" <<'SH'
#!/bin/bash
exit "${CONFIRM_EXIT:-0}"
SH
cat > "$test_tmp/bin/bash" <<'SH'
#!/bin/bash
if [[ $1 == "/usr/share/superwhisper/setup-user" ]]; then
  printf '%s\n' setup-user >> "$DICTATION_LOG"
  exit "${SETUP_EXIT:-0}"
else
  exec /bin/bash "$@"
fi
SH
chmod +x "$test_tmp/bin/"*

if omarchy-dictation start 2> "$test_tmp/error"; then
  fail "unset backend must fail even when providers are installed"
fi
[[ ! -e $DICTATION_LOG ]] || fail "recording never configures or installs a backend"
pass "dictation requires explicit configuration"
omarchy-default-dictation superwhisper
[[ $(cat "$DICTATION_INSTALL_LOG") == "omarchy-install-dictation-superwhisper" ]] || fail "Defaults launches backend installer"
[[ ! -e $config ]] || fail "Defaults does not select before setup succeeds"
if omarchy-default-dictation unknown > "$test_tmp/output" 2>&1; then fail "missing installer must fail"; fi
if omarchy-default-dictation '../invalid' > "$test_tmp/output" 2>&1; then fail "invalid backend must fail"; fi
pass "Defaults delegates setup without prematurely selecting a backend"


for backend in voxtype superwhisper hex; do
  printf '%s\n' "$backend" > "$config"
  [[ $(omarchy-default-dictation) == "$backend" ]] || fail "configured backend is readable"
  : > "$DICTATION_LOG"
  for action in start stop cancel toggle; do omarchy dictation "$action"; done
  if [[ $backend == "voxtype" ]]; then
    expected=$'voxtype record start\nvoxtype status\nvoxtype record stop\nvoxtype status\nvoxtype status\nvoxtype status\nvoxtype record toggle'
  elif [[ $backend == "superwhisper" ]]; then
    expected=$'superwhisper start\nsuperwhisper stop\nsuperwhisper status\nsuperwhisper record'
  else
    expected=$'hex dictation start\nhex dictation stop --print\nomarchy-clipboard-paste-text --universal hello\nhex dictation cancel\nhex dictation start'
  fi
  [[ $(cat "$DICTATION_LOG") == "$expected" ]] || fail "adapter dispatches recording for $backend" "$(cat "$DICTATION_LOG")"
done
pass "built-in adapters implement start stop toggle and cancel"

printf '%s\n' superwhisper > "$config"
: > "$DICTATION_LOG"
omarchy dictation submit || fail "submit routes to the selected Superwhisper adapter"
[[ $(< "$DICTATION_LOG") == "superwhisper submit" ]] || fail "submit calls Superwhisper once"
: > "$DICTATION_LOG"
DICTATION_SERVICE_ACTIVE=0 omarchy-dictation submit || fail "submit succeeds when the service is inactive"
DICTATION_INSTALLED="voxtype hex" omarchy-dictation submit || fail "submit succeeds when Superwhisper is missing"
[[ ! -s $DICTATION_LOG ]] || fail "submit skips inactive or missing Superwhisper"
for backend in voxtype hex; do
  printf '%s\n' "$backend" > "$config"
  if omarchy-dictation submit > "$test_tmp/output" 2>&1; then
    fail "submit fails clearly for $backend"
  fi
  [[ $(< "$test_tmp/output") == *"does not support dictation submit"* ]] || fail "submit names the unsupported action for $backend"
  [[ ! -s $DICTATION_LOG ]] || fail "unsupported submit does not interrupt $backend"
done
pass "submit reaches active Superwhisper and leaves other backends alone"

# A stopped recording is still transcribing, and cancelling it would discard the dictation.
printf '%s\n' voxtype > "$config"
: > "$DICTATION_LOG"
VOXTYPE_STATUS=recording omarchy-dictation cancel
VOXTYPE_STATUS=transcribing omarchy-dictation cancel
[[ $(cat "$DICTATION_LOG") == $'voxtype status\nvoxtype record cancel\nvoxtype status' ]] || fail "Voxtype cancels only a recording" "$(cat "$DICTATION_LOG")"
printf '%s\n' superwhisper > "$config"
: > "$DICTATION_LOG"
for phase in recording stopping transcribing; do SUPERWHISPER_PHASE=$phase omarchy-dictation cancel; done
[[ $(cat "$DICTATION_LOG") == $'superwhisper status\nsuperwhisper cancel\nsuperwhisper status\nsuperwhisper status' ]] || fail "Superwhisper cancels only a recording" "$(cat "$DICTATION_LOG")"
printf '%s\n' hex > "$config"
pass "cancel discards only a recording, never a dictation being transcribed"

: > "$DICTATION_LOG"
omarchy-dictation-hex toggle
[[ $(cat "$DICTATION_LOG") == $'hex dictation stop --print\nomarchy-clipboard-paste-text --universal hello' ]] || fail "toggling a recording Hex pastes its transcript"
: > "$DICTATION_LOG"
omarchy-dictation-hex start
HEX_STATUS_LAG=1 omarchy-dictation-hex stop
[[ $(cat "$DICTATION_LOG") == $'hex dictation start\nhex dictation stop --print\nomarchy-clipboard-paste-text --universal hello' ]] || fail "a quick push-to-talk tap stops Hex before its status reports the recording"
output=$(omarchy-dictation-hex stop 2>&1) && [[ -z $output ]] || fail "stopping an idle Hex succeeds quietly"
output=$(omarchy-dictation-hex cancel 2>&1) && [[ -z $output ]] || fail "cancelling an idle Hex succeeds quietly, like stopping it" "$output"
if HEX_STATUS_EXIT=5 omarchy-dictation-hex stop 2>/dev/null; then
  fail "a failed stop is reported when Hex can't confirm nothing is recording"
fi
: > "$DICTATION_LOG"
omarchy-dictation-hex start
TMPDIR="$test_tmp/missing" omarchy-dictation-hex stop 2>/dev/null
[[ $(cat "$DICTATION_LOG") == $'hex dictation start\nhex dictation stop --print\nomarchy-clipboard-paste-text --universal hello' ]] || fail "Hex still stops when no temporary file can be made"
rm "$HEX_STATE"
omarchy-dictation-hex stop || fail "stopping Hex succeeds when it is not running, so switching away works"
: > "$DICTATION_LOG"
omarchy-dictation-hex start
[[ $(cat "$DICTATION_LOG") == $'hex dictation start\nhex start\nhex dictation start' ]] || fail "starting launches a stopped Hex, then records"
pass "Hex pastes its transcript itself, stops quietly when idle, and starts Hex to record"

# Escape acts only while this marks a recording that may be running.
recording="$XDG_RUNTIME_DIR/omarchy-dictation-recording"
omarchy-dictation start
[[ -e $recording ]] || fail "starting marks a recording for Escape to cancel"
omarchy-dictation cancel
[[ ! -e $recording ]] || fail "cancelling clears the recording mark"
omarchy-dictation toggle
omarchy-dictation stop
[[ ! -e $recording ]] || fail "stopping clears the recording mark"
printf '%s\n' superwhisper > "$config"
DICTATION_EXIT=7 omarchy-dictation start || true
[[ ! -e $recording ]] || fail "a failed start leaves no recording mark"
cat > "$test_tmp/bin/omarchy-dictation-flaky" <<'SH'
#!/bin/bash
exit "${DICTATION_EXIT:-0}"
SH
chmod +x "$test_tmp/bin/omarchy-dictation-flaky"
printf '%s\n' flaky > "$config"
omarchy-dictation start
DICTATION_EXIT=7 omarchy-dictation cancel || true
[[ -e $recording ]] || fail "a failed cancel keeps the recording mark so Escape can retry"
omarchy-dictation cancel
[[ ! -e $recording ]] || fail "a cancel that succeeds clears the recording mark"
rm "$test_tmp/bin/omarchy-dictation-flaky"
printf '%s\n' superwhisper > "$config"
omarchy-dictation start
result=0
DICTATION_EXIT=7 omarchy-dictation submit || result=$?
(( result == 7 )) || fail "a failed submit propagates the adapter's error"
[[ -e $recording ]] || fail "a failed submit restores the recording mark"
omarchy-dictation submit
[[ ! -e $recording ]] || fail "a successful submit clears the recording mark"

omarchy-dictation start
omarchy-dictation-use superwhisper
[[ -e $recording ]] || fail "reselecting the same backend keeps the recording mark"
omarchy-dictation-use voxtype
[[ ! -e $recording ]] || fail "switching backends clears the recording mark"
printf '%s\n' hex > "$config"
pass "omarchy-dictation marks a recording while one may be running"

cat > "$test_tmp/bin/omarchy-dictation-future-backend" <<'SH'
#!/bin/bash
[[ ! -e /proc/$$/fd/9 ]] || exit 90
printf '%s\n' "$1" >> "$DICTATION_LOG"
exit "${DICTATION_EXIT:-0}"
SH
chmod +x "$test_tmp/bin/omarchy-dictation-future-backend"
cat > "$test_tmp/bin/omarchy-install-dictation-future-backend" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$test_tmp/bin/omarchy-install-dictation-future-backend"
omarchy-default-dictation future-backend
[[ $(cat "$DICTATION_INSTALL_LOG") == "omarchy-install-dictation-future-backend" ]] || fail "third backend installer requires no selector changes"
printf '%s\n' future-backend > "$config"
: > "$DICTATION_LOG"
for action in start stop toggle submit; do omarchy-dictation "$action"; done
[[ $(cat "$DICTATION_LOG") == $'start\nstop\ntoggle\nsubmit' ]] || fail "third backend requires no dispatcher changes"
result=0
DICTATION_EXIT=7 omarchy-dictation start || result=$?
(( result == 7 )) || fail "backend failures propagate"
rm "$test_tmp/bin/omarchy-dictation-future-backend"
if omarchy-dictation start 2> "$test_tmp/error"; then fail "missing adapter must fail"; fi
printf '%s\n' '../invalid' > "$config"
if omarchy-dictation start 2> "$test_tmp/error"; then fail "invalid backend must fail"; fi
pass "external adapters follow the same protocol and errors propagate"

printf '%s\n' voxtype > "$config"
export SHORTCUT_STATE="$test_tmp/shortcuts.json"
printf '%s\n' '{"shortcuts":{"hold":"RightAlt","toggle":"","cancel":"Escape"}}' > "$SHORTCUT_STATE"
if SETUP_EXIT=1 omarchy-install-dictation-superwhisper > "$test_tmp/output" 2>&1; then fail "failed installation must fail"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed setup must preserve selection"
if DICTATION_EXIT=7 omarchy-install-dictation-superwhisper > "$test_tmp/output" 2>&1; then fail "failed shortcut setup must fail"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed shortcuts must preserve selection"
omarchy-install-dictation-superwhisper
[[ $(omarchy-default-dictation) == "superwhisper" ]] || fail "installer selects Superwhisper"
jq -e '.shortcuts | .hold == "" and .toggle == "Ctrl+Alt+Space"' "$SHORTCUT_STATE" >/dev/null || fail "installer repairs conflicting hold-only profiles"
printf '%s\n' '{"shortcuts":{"hold":"RightAlt","toggle":"RightSuper","cancel":"Escape"}}' > "$SHORTCUT_STATE"
omarchy-install-dictation-superwhisper
jq -e '.shortcuts | .hold == "" and .toggle == "Ctrl+Alt+Space"' "$SHORTCUT_STATE" >/dev/null || fail "installer repairs conflicting profiles with an existing toggle"
omarchy-install-dictation-superwhisper
pass "Superwhisper installer owns setup and saves selection only after success"

: > "$DICTATION_LOG"
omarchy-install-dictation-superwhisper --background
grep -qx setup-user "$DICTATION_LOG" || fail "background setup still configures Superwhisper"
if grep -E '^(superwhisper settings|omarchy-notification-send)' "$DICTATION_LOG"; then fail "background setup opens no window and sends no toast"; fi
pass "first-run Superwhisper setup stays in the background"

DICTATION_INSTALLED=superwhisper
CONFIRM_EXIT=1 omarchy-install-dictation-voxtype
[[ $(cat "$config") == "superwhisper" ]] || fail "cancelled installation preserves selection"
omarchy-install-dictation-voxtype
[[ $(omarchy-default-dictation) == "voxtype" ]] || fail "installer selects Voxtype"
DICTATION_INSTALLED="voxtype superwhisper"
: > "$DICTATION_LOG"
omarchy-install-dictation-voxtype
grep -q 'voxtype setup --download --no-post-install' "$DICTATION_LOG" || fail "installed Voxtype retries model setup"
printf '%s\n' 'custom model configuration' > "$XDG_CONFIG_HOME/voxtype/config.toml"
printf '%s\n' superwhisper > "$config"
for step in 'setup --download --no-post-install' 'setup systemd'; do
  if FAIL_SETUP_STEP="$step" omarchy-install-dictation-voxtype > "$test_tmp/output" 2>&1; then fail "incomplete setup must fail"; fi
  [[ $(cat "$config") == "superwhisper" ]] || fail "incomplete setup preserves selection"
done
if SERVICE_EXIT=1 omarchy-install-dictation-voxtype > "$test_tmp/output" 2>&1; then fail "service failure must fail"; fi
[[ $(cat "$config") == "superwhisper" ]] || fail "service failure preserves selection"
omarchy-install-dictation-voxtype
[[ $(cat "$config") == "voxtype" ]] || fail "retry finishes installed Voxtype setup"
[[ $(cat "$XDG_CONFIG_HOME/voxtype/config.toml") == "custom model configuration" ]] || fail "retry preserves custom configuration"
pass "Voxtype retries incomplete model and service setup without replacing configuration"

: > "$DICTATION_LOG"
if DICTATION_EXIT=7 omarchy-dictation-use superwhisper > "$test_tmp/output" 2>&1; then fail "failed stop must prevent switching"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed stop preserves selection"
omarchy-dictation-use superwhisper
[[ $(cat "$DICTATION_LOG") == $'voxtype status\nvoxtype record stop\nvoxtype status\nvoxtype record stop\nvoxtype status' ]] || fail "switch stops the previous backend"
[[ $(cat "$config") == "superwhisper" ]] || fail "successful stop permits switching"
: > "$DICTATION_LOG"
omarchy-dictation-use superwhisper
[[ ! -s $DICTATION_LOG ]] || fail "reselecting does not interrupt recording"
printf '%s\n' voxtype > "$config"
VOXTYPE_STATUS=stopped omarchy-dictation-use superwhisper
[[ $(cat "$config") == "superwhisper" ]] || fail "a stopped Voxtype daemon permits switching"
printf '%s\n' superwhisper > "$config"
DICTATION_SERVICE_ACTIVE=0 omarchy-dictation-use voxtype
[[ $(cat "$config") == "voxtype" ]] || fail "a stopped Superwhisper service permits switching"
printf '%s\n' removed-backend > "$config"
omarchy-dictation-use voxtype
[[ $(cat "$config") == "voxtype" ]] || fail "a removed adapter permits recovery"
pass "switching stops recordings, preserves failed stops, and recovers unavailable providers"

# Readers may run throughout a switch, but must never observe a truncated file.
(
  for ((i = 0; i < 200; i++)); do
    selection=$(cat "$config")
    [[ $selection == "voxtype" || $selection == "superwhisper" ]] || exit 1
  done
) &
reader=$!
for ((i = 0; i < 20; i++)); do
  omarchy-dictation-use voxtype
  omarchy-dictation-use superwhisper
done
wait "$reader" || fail "concurrent readers always see a complete selection"
printf '%s\n' voxtype > "$config"
pass "selection updates are atomic for concurrent readers"

mkdir -p "$XDG_CONFIG_HOME/omarchy/defaults"
printf 'XKBLAYOUT=us\n' > "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
rm -f "$config"
lua - <<'LUA' || fail "dictation shortcuts require a selection without limiting backend names"
local root = os.getenv("ROOT")
local cfg = os.getenv("XDG_CONFIG_HOME") .. "/omarchy/defaults/dictation"
package.path = root .. "/?.lua;" .. package.path
local selected, installed, bindings, ran, on_key = nil, true, {}, {}, nil
hl = {
  exec_cmd = function(command) table.insert(ran, command) end,
  on = function(event, handler) if event == "input.keyboard.key" then on_key = handler end end,
}
local function set_selected(value)
  selected = value
  if value then
    local f = assert(io.open(cfg, "w"))
    f:write(value .. "\n")
    f:close()
  else
    os.remove(cfg)
  end
end
o = {
  cmd_missing = function(command)
    assert(command == selected)
    return not installed
  end,
  bind = function(...) table.insert(bindings, {...}) end,
  bind_hold = function(keys, _, press, _, release)
    table.insert(bindings, { keys, false, press })
    table.insert(bindings, { keys, false, release })
  end,
  bind_commands = {},
}
dofile(root .. "/default/hypr/bindings/dictation.lua")
assert(#bindings == 0, "unconfigured dictation leaves application keys available")
set_selected("some-backend")
dofile(root .. "/default/hypr/bindings/dictation.lua")
local function binds(keys, command)
  for _, binding in ipairs(bindings) do
    local action = binding[3]
    if binding[1] == keys and (action == command or o.bind_commands[action] == command) then return action end
  end
end
assert(#bindings == 4, "any installed backend receives Alt + Space, Right Alt and Escape, and nothing else")
assert(binds("ALT + SPACE", "omarchy-dictation toggle"), "Alt + Space toggles dictation")
assert(binds("ALT + Alt_R", "omarchy-dictation start") and binds("ALT + Alt_R", "omarchy-dictation stop"),
  "Right Alt starts dictation on press and stops it on release")
local escape, recording = bindings[4], os.getenv("XDG_RUNTIME_DIR") .. "/omarchy-dictation-recording"
assert(escape[1] == "Escape" and escape[4].non_consuming and escape[4].ignore_mods, "Escape always reaches apps, modifiers held or not")
os.remove(recording)
escape[3]()
assert(#ran == 0, "Escape spawns nothing while no recording is marked")
assert(io.open(recording, "w")):close()
on_key(133, 0, 1)
escape[3]()
assert(#ran == 0, "Super + Escape opens the System menu and cancels nothing")
on_key(133, 0, 0)
on_key(108, 0, 1)
escape[3]()
assert(ran[1] == "omarchy-dictation cancel" and #ran == 1, "Escape cancels a marked recording, with Right Alt held to dictate")
assert(o.dictation_installed(), "personal dictation keys see the installed backend")
local toggle = binds("ALT + SPACE", "omarchy-dictation toggle")
assert(type(toggle) == "function", "Alt + Space runs a callback registered for the toggle command")
local calls, previous_hl = {}, hl
hl = {
  dsp = {
    send_key_state = function(event)
      assert(event.mods == "ALT" and event.key == "code:50", "the synthetic tap is Alt + Left Shift")
      return event.state
    end,
  },
  dispatch = function(state) table.insert(calls, state) end,
  exec_cmd = function(command) table.insert(calls, command) end,
}
toggle()
hl = previous_hl
assert(table.concat(calls, ",") == "down,up,omarchy-dictation toggle",
  "Alt + Space taps Shift before toggling dictation")
bindings, installed = {}, false
dofile(root .. "/default/hypr/bindings/dictation.lua")
assert(#bindings == 0, "a selected backend that is not installed leaves application keys available")
assert(not o.dictation_installed(), "personal dictation keys release their keys once the backend is gone")
LUA
pass "Alt + Space toggles dictation, Right Alt records while held, and Escape cancels a recording, once a backend is installed"

# Hyprland resolves binds against the first layout, so Right Alt is Alt_R when
# US leads and ISO_Level3_Shift when an AltGr layout does. Where any layout
# types with AltGr, Right Alt records only once held alone, so AltGr + 2 still
# types @. Prints each push-to-talk key, and "hold" when it waits like that.
printf 'some-backend\n' > "$config"
push_to_talk() {
  printf 'XKBLAYOUT=%s\nXKBVARIANT=%s\n' "$1" "${2:-}" > "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
  lua - <<'LUA'
local root = os.getenv("ROOT")
package.path = root .. "/?.lua;" .. package.path
hl = { on = function() end }
o = {
  cmd_missing = function() return false end,
  bind = function() end,
  bind_hold = function(keys, _, _, _, _, options)
    local alone = options.long_press and options.non_consuming
    print(keys .. (alone and " hold" or ""))
  end,
  bind_commands = {},
}
dofile(root .. "/default/hypr/bindings/dictation.lua")
LUA
}
[[ $(push_to_talk us) == "ALT + Alt_R" ]] || fail "US keeps the instant Right Alt hold" "$(push_to_talk us)"
[[ $(push_to_talk dk) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "a leading AltGr layout holds AltGr alone to dictate" "$(push_to_talk dk)"
[[ $(push_to_talk us,se) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "AltGr behind US keeps typing @" "$(push_to_talk us,se)"
[[ $(push_to_talk us intl) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "US International keeps AltGr for typing" "$(push_to_talk us intl)"
mkdir -p "$XDG_CONFIG_HOME/fcitx5"
printf '[Groups/0/Items/0]\nName=keyboard-us\n[Groups/0/Items/1]\nName=keyboard-se\n' > "$XDG_CONFIG_HOME/fcitx5/profile"
[[ $(push_to_talk us) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "Fcitx Swedish keeps AltGr for typing" "$(push_to_talk us)"
rm -r "$XDG_CONFIG_HOME/fcitx5" "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
pass "Right Alt records at once on US and once held alone where it is AltGr"

printf 'XKBLAYOUT=us\n' > "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
mkdir -p "$test_tmp/runtime/hypr/test-instance"
XDG_RUNTIME_DIR="$test_tmp/runtime" HYPRLAND_INSTANCE_SIGNATURE=test-instance \
  lua - <<'LUA' || fail "submit is available only during push-to-talk with a supported backend and a valid opt-in"
local root = os.getenv("ROOT")
package.path = root .. "/?.lua;" .. package.path
local defaults = os.getenv("XDG_CONFIG_HOME") .. "/omarchy/defaults/"
local binds, calls, key_events = {}, {}, {}
hl = {
  bind = function(keys, action, opts)
    if keys == "spcae" then
      return nil
    end
    local bind = { keys = keys, action = action, opts = opts, enabled = true, command = o.bind_commands[action] }
    function bind:set_enabled(enabled)
      self.enabled = enabled
    end
    binds[opts.description] = bind
    return bind
  end,
  on = function(event, callback)
    assert(event == "input.keyboard.key")
    table.insert(key_events, callback)
  end,
  exec_cmd = function(command) table.insert(calls, command) end,
  dsp = {
    exec_cmd = function(command) return command end,
    send_key_state = function(event) return "shift " .. event.state end,
  },
  dispatch = function(event) table.insert(calls, event) end,
}
local function write(name, value)
  local file = assert(io.open(defaults .. name, "w"))
  file:write(value)
  file:close()
end
local function load_bindings(setting, backend, installed)
  if setting then
    write("dictation-send", setting)
  else
    os.remove(defaults .. "dictation-send")
  end
  write("dictation", backend .. "\n")
  binds, calls, key_events = {}, {}, {}
  dofile(root .. "/default/hypr/helpers.lua")
  o.cmd_missing = function() return not installed end
  dofile(root .. "/default/hypr/bindings/dictation.lua")
  return binds["Submit dictation"]
end

assert(not load_bindings(nil, "superwhisper", true), "the send key is opt-in")
local printed = {}
local real_print = print
print = function(message) table.insert(printed, message) end
for _, invalid in ipairs({ "", "   ", "all\n", "CaTcHaLl", "ALT + all", "space\nspace\n", "space\r\n", "space\0",
  "space ", "ALT + SPACE", "alt+F8", "SUPER + Return", "CTRL + F8", "space,all", "ALT_R", "ISO_Level3_Shift",
  "Escape", "escape\n", "0xff1b", "0XFF1B\n", "0x0000ff1b", "0xffea", "0xfe03", "0x20", "U0020", "u20",
  string.rep("a", 65) }) do
  printed = {}
  assert(not load_bindings(invalid, "superwhisper", true), "invalid opt-in creates no send bind")
  assert(#printed == 1 and printed[1]:find(defaults .. "dictation-send", 1, true),
    "invalid opt-in names the ignored file in the Hyprland log")
end
print = real_print
for _, backend in ipairs({ "voxtype", "hex", "other" }) do
  assert(not load_bindings("space\n", backend, true), "unsupported backends leave Space available")
end
assert(not load_bindings("space\n", "superwhisper", false), "missing provider leaves Space available")

local send = assert(load_bindings("space\n", "superwhisper", true))
assert(send.keys == "space" and send.opts.ignore_mods and not send.opts.non_consuming,
  "the bare send key consumes Space even with Right Alt held")
assert(not send.enabled, "Space starts disabled on config load")
assert(send.command == "omarchy-dictation submit", "the keybindings menu sees the submit command during hl.bind")
local toggle = binds["Toggle dictation"]
local press = binds["Start dictation (push-to-talk)"]
local release = binds["Stop dictation (push-to-talk)"]
toggle.action()
release.action()
assert(not send.enabled, "an unmatched release leaves Space disabled")
for _, callback in ipairs(key_events) do callback(108, 0, 1) end
press.action()
assert(send.enabled, "a push-to-talk press arms submit")
toggle.action()
for _, callback in ipairs(key_events) do callback(65, 0, 1) end
send.action()
for _, callback in ipairs(key_events) do callback(65, 0, 0) end
assert(send.enabled, "releasing the send key keeps the hold armed")
for _, callback in ipairs(key_events) do callback(108, 0, 0) end
assert(not send.enabled and calls[#calls] == "omarchy-dictation stop",
  "the physical release stops and disarms even if Hyprland suppresses its release bind")
release.action()
toggle.action()
assert(table.concat(calls, "\n") == table.concat({
  "shift down", "shift up", "omarchy-dictation toggle", "omarchy-dictation start",
  "omarchy-dictation submit", "omarchy-dictation stop", "shift down", "shift up", "omarchy-dictation toggle",
}, "\n"), "Alt + Space taps Shift and toggles outside the hold, and Space only submits during it")

press.action()
send = assert(load_bindings("space\n", "superwhisper", true))
assert(not send.enabled and #calls == 1 and calls[1] == "omarchy-dictation stop",
  "reload during a hold stops dictation and leaves the send key disabled")

send = assert(load_bindings("F8", "superwhisper", true))
assert(send.keys == "F8" and send.opts.ignore_mods, "another keysym works under the hold's modifier")
for _, named in ipairs({ "0", "u", "Uacute" }) do
  assert(load_bindings(named .. "\n", "superwhisper", true), "a keysym name is not mistaken for a numeric keysym")
end

assert(not load_bindings("spcae\n", "superwhisper", true), "a keysym Hyprland rejects creates no send bind")
for _, cmd in pairs(o.bind_commands) do
  assert(cmd ~= "omarchy-dictation submit", "a rejected send keysym leaves no stale submit command mapping")
end
assert(binds["Toggle dictation"] and binds["Cancel dictation"], "a rejected send keysym leaves Alt + Space and Escape bound")
binds["Start dictation (push-to-talk)"].action()
assert(calls[#calls] == "omarchy-dictation start", "a rejected send keysym leaves push-to-talk working")
LUA
pass "the consuming send key is opt-in, backend-gated, and active only during the hold"
rm "$XDG_CONFIG_HOME/omarchy/defaults/dictation-send" "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"

# Fresh users receive the backend choice through the settings package's skel.
cp "$ROOT/config/omarchy/defaults/dictation" "$config"
[[ $(omarchy-default-dictation) == "superwhisper" ]] || fail "fresh users default to Superwhisper"
printf '%s\n' voxtype > "$config"
pass "fresh users get Superwhisper as their default backend"

# A child the config starts with a write pipe holds every later reload in pclose forever (#20857).
# Only apps/superwhisper.lua may name Superwhisper, beside its entry in apps.lua, and only in layer rules for its overlays.
overlays="$ROOT/default/hypr/apps/superwhisper.lua"
status=0
named=$(grep -rn -i -e 'shortcuts\.lua' -e 'superwhisper' "$ROOT/default/hypr" "$ROOT/config/hypr") || status=$?
((status <= 1)) || fail "Hyprland's config could not be searched (grep status $status)"
while IFS= read -r line; do
  [[ -z $line || $line == "$overlays:"* || $line =~ ^"$ROOT/default/hypr/apps.lua:"[0-9]+':  "superwhisper",'$ ]] ||
    fail "Hyprland's config must not load a dictation backend's integration" "$line"
done <<< "$named"
status=0
grep -v -e '^--' -e '^hl\.layer_rule(' -e '^$' "$overlays" || status=$?
((status == 1)) || fail "apps/superwhisper.lua must hold only layer rules (grep status $status)"
status=0
grep -n -E 'dofile|loadfile|loadstring|load\(|require|io\.|os\.|package\.' "$overlays" || status=$?
((status == 1)) || fail "apps/superwhisper.lua must not load or run anything (grep status $status)"
status=0
grep -rlPz "io\.popen\((?:[^()]|\([^()]*\))*,\s*[\"']w" "$ROOT/default/hypr" "$ROOT/config/hypr" || status=$?
((status == 1)) || fail "Hyprland's config must not keep a write pipe open (grep status $status)"
pass "Hyprland's config loads no dictation backend integration and keeps no write pipe open"

cat > "$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
exit 0
SH
cat > "$test_tmp/bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$DICTATION_LOG"
exit "${REMOVE_EXIT:-0}"
SH
chmod +x "$test_tmp/bin/systemctl" "$test_tmp/bin/omarchy-pkg-drop"
omarchy-remove-dictation-voxtype
[[ ! -e $config ]] || fail "removing Voxtype clears selection"
if omarchy-default-dictation 2> "$test_tmp/error"; then fail "removal must not auto-select another backend"; fi
pass "removal clears selection without automatic fallback"

cat > "$test_tmp/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$DICTATION_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-shell"
export XDG_DATA_HOME="$test_tmp/data"
mkdir -p "$HOME/.local/bin" "$XDG_DATA_HOME/superwhisper/app" "$XDG_DATA_HOME/superwhisper/models" "$XDG_CONFIG_HOME/omarchy/plugins" "$HOME/.agents/skills" "$HOME/.claude/skills"
ln -s /usr/bin/superwhisper "$HOME/.local/bin/superwhisper"
ln -s /opt/superwhisper "$XDG_DATA_HOME/superwhisper/app/current"
ln -s /opt/superwhisper/assets/omarchy-plugin/superwhisper-panel "$XDG_CONFIG_HOME/omarchy/plugins/superwhisper-panel"
ln -s /opt/superwhisper/assets/agent-skill/superwhisper "$HOME/.agents/skills/superwhisper"
ln -s /custom/skill "$HOME/.claude/skills/superwhisper"
printf '%s\n' retained > "$XDG_DATA_HOME/superwhisper/models/model"
printf '%s\n' superwhisper > "$config"
if REMOVE_EXIT=1 omarchy-remove-dictation-superwhisper > "$test_tmp/output" 2>&1; then
  fail "failed package removal must fail"
fi
[[ -L $HOME/.local/bin/superwhisper && $(cat "$config") == "superwhisper" ]] || fail "failed removal preserves selection and links"
omarchy-remove-dictation-superwhisper
[[ ! -e $config ]] || fail "Superwhisper removal clears its selection"
for link in "$HOME/.local/bin/superwhisper" "$XDG_DATA_HOME/superwhisper/app/current" "$XDG_CONFIG_HOME/omarchy/plugins/superwhisper-panel" "$HOME/.agents/skills/superwhisper"; do
  [[ ! -L $link ]] || fail "Superwhisper removal unlinks packaged integration"
done
[[ $(readlink "$HOME/.claude/skills/superwhisper") == "/custom/skill" ]] || fail "custom skills are preserved"
[[ -f $XDG_DATA_HOME/superwhisper/models/model ]] || fail "downloaded models are retained"
printf '%s\n' voxtype > "$config"
omarchy-remove-dictation-superwhisper
[[ $(cat "$config") == "voxtype" ]] || fail "removing Superwhisper preserves another selected backend"
pass "Superwhisper removal clears its selection and owned links while preserving user data and other backends"

printf '%s\n' voxtype > "$config"
if HEX_MODEL_EXIT=1 omarchy-install-dictation-hex > "$test_tmp/output" 2>&1; then fail "failed Hex model download must fail"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed Hex setup preserves selection"
omarchy-install-dictation-hex > "$test_tmp/output" 2>&1
[[ $(cat "$config") == "hex" ]] || fail "installer selects Hex"
omarchy-remove-dictation-hex
[[ ! -e $config ]] || fail "Hex removal clears its selection"
printf '%s\n' voxtype > "$config"
omarchy-remove-dictation-hex
[[ $(cat "$config") == "voxtype" ]] || fail "removing Hex preserves another selected backend"
pass "Hex installer selects Hex only after setup succeeds, and removal clears only its own selection"
