#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
home_dir="$tmpdir/home"
xdg_decoy="$tmpdir/xdg-decoy"
log_file="$tmpdir/hyprctl.log"
osd_log="$tmpdir/osd.log"
marker="$tmpdir/marker"
mkdir -p "$stub_dir" "$home_dir" "$xdg_decoy"

state_dir="$home_dir/.local/state/omarchy/toggles/hypr"
name_file="$state_dir/touchpad-disabled-name"
state_lua="$state_dir/touchpad-disabled.lua"

cat >"$stub_dir/hyprctl" <<'EOF'
#!/bin/bash
case $1 in
  eval)
    printf '%s\n' "$2" >>"$HYPRCTL_LOG"
    if [[ $2 == *"enabled = ${REJECT_ENABLED:-none} })" ]]; then
      exit 7
    fi
    ;;
  reload) printf 'reload\n' >>"$HYPRCTL_LOG" ;;
esac
EOF
chmod +x "$stub_dir/hyprctl"

cat >"$stub_dir/omarchy-osd" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$OSD_LOG"
EOF
chmod +x "$stub_dir/omarchy-osd"

stub_device() {
  local kind=$1
  local name=$2
  cat >"$stub_dir/omarchy-hw-$kind" <<EOF
#!/bin/bash
printf '%s\n' '$name'
EOF
  chmod +x "$stub_dir/omarchy-hw-$kind"
}

# XDG_STATE_HOME deliberately points away from HOME everywhere below: the
# input-device state is hardcoded to ~/.local/state like the sibling toggle
# tools and the pre-migration script, so nothing may read or write the XDG
# directory.
run_toggle() {
  HOME="$home_dir" \
    XDG_STATE_HOME="$xdg_decoy" \
    OSD_LOG="$osd_log" \
    HYPRCTL_LOG="$log_file" \
    PATH="$stub_dir:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-toggle-input-device" "$@"
}

assert_decoy_untouched() {
  [[ -z $(find "$xdg_decoy" -mindepth 1 -print -quit 2>/dev/null) ]] ||
    fail "input-device state must ignore XDG_STATE_HOME"
}

stub_device touchpad 'elan-touchpad'

if REJECT_ENABLED=false run_toggle touchpad off; then
  fail "a rejected disable must fail"
fi
[[ ! -e $name_file && ! -s $osd_log ]] || fail "a rejected disable must not persist or show success"
pass "a rejected disable leaves the touchpad enabled on reload"

: >"$log_file"
run_toggle touchpad off
[[ -s $osd_log ]] || fail "a successful disable shows the OSD"
[[ $(<"$name_file") == "elan-touchpad" ]] || fail "touchpad disable stores the device name as data"
[[ ! -e $state_lua ]] || fail "touchpad disable writes no generated Lua"
grep -Fx 'hl.device({ name = "elan-touchpad", enabled = false })' "$log_file" >/dev/null ||
  fail "touchpad disable applies a quoted Lua device name"
assert_decoy_untouched
pass "touchpad disable persists the device name as data"

: >"$log_file"
stub_device touchpad 'external-trackpad'
run_toggle touchpad on
stub_device touchpad 'elan-touchpad'
[[ ! -e $name_file ]] || fail "touchpad enable clears the persisted device name"
[[ $(<"$log_file") == 'hl.device({ name = "elan-touchpad", enabled = true })' ]] ||
  fail "touchpad enable must target only the previously disabled device"
pass "touchpad enable clears persisted disable state"

printf 'invalid\tdevice\n' >"$name_file"
: >"$log_file"
: >"$osd_log"
if run_toggle touchpad on 2>/dev/null; then
  fail "an invalid saved name must fail the toggle"
fi
[[ ! -e $name_file && ! -s $log_file && ! -s $osd_log ]] ||
  fail "discard an invalid saved name without enabling a different device"
pass "invalid saved names do not redirect an enable"

run_toggle touchpad
[[ -f $name_file ]] || fail "default toggle action disables an enabled touchpad"
run_toggle touchpad
[[ ! -e $name_file ]] || fail "default toggle action enables a disabled touchpad"
pass "default toggle action flips the persisted state"

mkdir "$name_file"
: >"$osd_log"
for action in off on; do
  if run_toggle touchpad "$action" 2>/dev/null; then
    fail "a failed state update must fail the toggle"
  fi
  [[ ! -s $osd_log ]] || fail "a failed state update must not show success"
done
rmdir "$name_file"
pass "a failed state write or removal skips the OSD"

: >"$log_file"
run_toggle touchpad cycle
[[ $(<"$log_file") == $'hl.device({ name = "elan-touchpad", enabled = false })\nhl.device({ name = "elan-touchpad", enabled = true })' ]] ||
  fail "cycle turns an enabled touchpad off and back on" "$(<"$log_file")"
[[ ! -e $name_file ]] || fail "cycle persists no disable"

for rejected in false true; do
  : >"$log_file"
  if REJECT_ENABLED="$rejected" run_toggle touchpad cycle; then
    fail "cycle must report a failed step"
  fi
  [[ $(tail -n 1 "$log_file") == 'hl.device({ name = "elan-touchpad", enabled = true })' ]] ||
    fail "cycle must always try to re-enable the touchpad"
done
pass "cycle attempts recovery and reports either failure"

run_toggle touchpad off
: >"$log_file"
run_toggle touchpad cycle
[[ ! -s $log_file ]] || fail "cycle leaves a user-disabled touchpad off" "$(<"$log_file")"
run_toggle touchpad on
pass "cycle releases an enabled touchpad and leaves a disabled one off"

: >"$log_file"
stub_device touchscreen 'wacom-hid-52eb-finger'
ts_name_file="$state_dir/touchscreen-disabled-name"

run_toggle touchscreen off
[[ $(<"$ts_name_file") == "wacom-hid-52eb-finger" ]] ||
  fail "touchscreen disable stores the device name as data"
grep -Fx 'hl.device({ name = "wacom-hid-52eb-finger", enabled = false })' "$log_file" >/dev/null ||
  fail "touchscreen disable applies a quoted Lua device name"
: >"$osd_log"
if REJECT_ENABLED=true run_toggle touchscreen; then
  fail "a rejected enable must fail"
fi
[[ $(<"$ts_name_file") == "wacom-hid-52eb-finger" && ! -s $osd_log ]] ||
  fail "a rejected enable must preserve the disable for retry and skip the OSD"
pass "a rejected enable can be retried with the same toggle"

# A docked screen can move to the front of the device list before retry.
stub_device touchscreen 'external-touchscreen'
: >"$log_file"
run_toggle touchscreen
[[ $(<"$log_file") == 'hl.device({ name = "wacom-hid-52eb-finger", enabled = true })' ]] ||
  fail "retry must enable the saved touchscreen even after detection order changes" "$(<"$log_file")"
[[ -s $osd_log ]] || fail "a successful enable shows the OSD"
[[ ! -e $ts_name_file ]] || fail "touchscreen enable clears the persisted device name"
pass "touchscreen routes through the same persisted-name state"

: >"$log_file"
rm -f "$marker"
stub_device touchpad 'touchpad"; touch '"$marker"'; echo "'

run_toggle touchpad off
[[ ! -e $marker ]] || fail "touchpad disable does not execute metacharacters in the device name"
[[ $(<"$name_file") == 'touchpad"; touch '"$marker"'; echo "' ]] ||
  fail "a hostile device name is stored only as data"
[[ ! -e $state_lua ]] || fail "a hostile device name is not written as Lua"
grep -F 'hl.device({ name = "touchpad\"' "$log_file" >/dev/null ||
  fail "hyprctl eval Lua-quotes quotes in the device name" "$(<"$log_file")"
pass "touchpad disable treats USB device names as data"

HOME="$home_dir" XDG_STATE_HOME="$xdg_decoy" OMARCHY_PATH="$ROOT" MARKER="$marker" lua - <<'LUA'
local seen = {}
hl = {
  device = function(opts)
    table.insert(seen, opts)
  end,
  -- toggles.lua goes on to restore workspace layouts, which looks at the open
  -- windows; these reloads have none. It also loads the saved monitor
  -- settings, which listen for monitors arriving, and asks for the titlebar
  -- plugin, which every config load does.
  get_windows = function() return {} end,
  get_monitors = function() return {} end,
  env = function() end,
  on = function() end,
  plugin = { load = function() end },
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
o = { workspaces = { identities = function() return {} end } }
require("default.hypr.toggles")
assert(#seen == 1, "reload disables one device")
assert(seen[1].enabled == false)
assert(seen[1].name == 'touchpad"; touch ' .. os.getenv("MARKER") .. '; echo "', "device name is passed as a string")
LUA
pass "Hyprland reload loads the device name as a string"

# Public PoC device name: USB iProduct is interpolated into hl.device({ name = "..." }).
# os.execute is stubbed so the string is only checked as data.
poc_name='trackpad"})os.execute("~/calc&")--'
stub_device touchpad "$poc_name"

run_toggle touchpad on
: >"$log_file"
run_toggle touchpad off
[[ $(<"$name_file") == "$poc_name" ]] || fail "PoC device name is stored only as data"
[[ ! -e $state_lua ]] || fail "PoC device name is not written as Lua"

HOME="$home_dir" XDG_STATE_HOME="$xdg_decoy" OMARCHY_PATH="$ROOT" \
  POC_NAME="$poc_name" EVAL_SNIPPET="$(<"$log_file")" lua - <<'LUA'
local poc = os.getenv("POC_NAME")
local snippet = os.getenv("EVAL_SNIPPET")
local seen, executed = {}, false

hl = {
  device = function(opts)
    table.insert(seen, opts)
  end,
  get_windows = function() return {} end,
  get_monitors = function() return {} end,
  env = function() end,
  on = function() end,
  plugin = { load = function() end },
}
os.execute = function()
  executed = true
end

assert(load(snippet, "eval", "t"))()
assert(executed == false, "quoted hyprctl eval must not run os.execute")
assert(#seen == 1)
assert(seen[1].name == poc)
assert(seen[1].enabled == false)

seen, executed = {}, false
assert(load('hl.device({ name = "' .. poc .. '", enabled = false })', "unquoted", "t"))()
assert(executed == true, "unquoted interpolation is the Lua injection")

seen, executed = {}, false
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
o = { workspaces = { identities = function() return {} end } }
require("default.hypr.toggles")
assert(executed == false, "reload must not run os.execute")
assert(#seen == 1)
assert(seen[1].name == poc)
LUA
pass "PoC device name cannot execute via eval or reload"

cat >"$stub_dir/omarchy-hw-touchpad" <<'EOF'
#!/bin/bash
printf 'evil\nname\n'
EOF
chmod +x "$stub_dir/omarchy-hw-touchpad"

rm -f "$name_file"
set +e
run_toggle touchpad off >/dev/null 2>&1
status=$?
set -e
(( status != 0 )) || fail "disable rejects a device name with a newline"
[[ ! -e $name_file ]] || fail "a rejected device name is not persisted"
pass "disable rejects control characters in a device name"

printf 'elan-touchpad\n' >"$name_file"
set +e
run_toggle touchpad on >/dev/null 2>&1
status=$?
set -e
(( status != 0 )) || fail "enable still reports an invalid device name"
[[ ! -e $name_file ]] || fail "enable clears persisted state even with an invalid device name"
pass "a bad device name cannot wedge the persisted disable"

cat >"$stub_dir/omarchy-hw-touchpad" <<'EOF'
#!/bin/bash
:
EOF
chmod +x "$stub_dir/omarchy-hw-touchpad"

set +e
run_toggle touchpad off >/dev/null 2>&1
status=$?
set -e
(( status != 0 )) || fail "disable errors when no device is found"
[[ ! -e $name_file ]] || fail "no state is written when no device is found"
pass "disable errors when no device is found"

printf 'elan-touchpad\n' >"$name_file"
: >"$log_file"
run_toggle touchpad on || fail "enable can undo the saved rule while the touchpad is disconnected"
[[ ! -e $name_file && $(<"$log_file") == 'hl.device({ name = "elan-touchpad", enabled = true })' ]] ||
  fail "enable must clear the live rule as well as the saved name"
pass "enable restores a disconnected touchpad for its next connection"

# A compromised install carries a leftover generated touchpad-disabled.lua whose
# device name broke out into os.execute. Until the migration deletes it, a reload
# must not source it. toggles.lua excludes those two names from require_all, so the
# payload never runs, while a current name-file disable still applies.
reload_home="$tmpdir/reload-home"
reload_state="$reload_home/.local/state/omarchy/toggles/hypr"
mkdir -p "$reload_state"
reload_marker="$tmpdir/reload-executed"
rm -f "$reload_marker"
printf 'hl.device({ name = "trackpad"})os.execute("touch %s")--", enabled = false })\n' "$reload_marker" \
  >"$reload_state/touchpad-disabled.lua"
printf 'elan-touchpad\n' >"$reload_state/touchpad-disabled-name"

HOME="$reload_home" XDG_STATE_HOME="$reload_home/.local/state" OMARCHY_PATH="$ROOT" lua - <<'LUA'
local disabled = {}
hl = {
  device = function(opts) table.insert(disabled, opts) end,
  get_windows = function() return {} end,
  get_monitors = function() return {} end,
  env = function() end,
  on = function() end,
  plugin = { load = function() end },
}
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
o = { workspaces = { identities = function() return {} end } }
require("default.hypr.toggles")
assert(#disabled == 1, "only the current name-file disable is applied")
assert(disabled[1].name == "elan-touchpad", "disable uses the stored device name")
assert(disabled[1].enabled == false)
LUA
[[ ! -e $reload_marker ]] || fail "a leftover legacy generated toggle Lua must not execute on reload"
pass "reload excludes leftover legacy toggle Lua while applying the data disable"

# Touchpad hardware detection matches uppercase device names across locales.
tp_mock_dir="$tmpdir/tp-locale"
mkdir -p "$tp_mock_dir/bin" "$tp_mock_dir/input/event0/device" "$tp_mock_dir/udev"
cat >"$tp_mock_dir/bin/hyprctl" <<'EOF'
#!/bin/bash
echo '{"mice":[{"name":"microsoft-surface-clickpad"}]}'
EOF
chmod +x "$tp_mock_dir/bin/hyprctl"
printf 'MICROSOFT SURFACE CLICKPAD\n' >"$tp_mock_dir/input/event0/device/name"
printf '13:64\n' >"$tp_mock_dir/input/event0/dev"
printf 'E:ID_INPUT_TOUCHPAD=1\n' >"$tp_mock_dir/udev/c13:64"

run_tp_check() {
  PATH="$tp_mock_dir/bin:$PATH" \
    OMARCHY_INPUT_CLASS_PATH="$tp_mock_dir/input" \
    OMARCHY_UDEV_DATA_PATH="$tp_mock_dir/udev" \
    "$ROOT/bin/omarchy-hw-touchpad"
}

tr_locale=""
if found_tr=$(locale -a 2>/dev/null | grep -iE '^tr_TR\.utf-?8$' | head -1) && [[ -n $found_tr ]]; then
  tr_locale=$found_tr
fi

[[ $(LC_ALL=C run_tp_check) == "microsoft-surface-clickpad" ]] ||
  fail "touchpad detected with uppercase name in C locale"

if [[ -n $tr_locale ]]; then
  [[ $(LC_ALL=$tr_locale run_tp_check) == "microsoft-surface-clickpad" ]] ||
    fail "touchpad detected with uppercase name in Turkish locale"
  pass "touchpad detected with uppercase name across locales"
else
  skip "Turkish locale not available for touchpad detection test"
fi

cat >"$tp_mock_dir/bin/hyprctl" <<'EOF'
#!/bin/bash
echo '{"mice":[{"name":"raw-touchpad"},{"name":"IPTSD-Virtual-Touchpad"}]}'
EOF
chmod +x "$tp_mock_dir/bin/hyprctl"

[[ $(LC_ALL=C run_tp_check) == "IPTSD-Virtual-Touchpad" ]] ||
  fail "iptsd virtual touchpad preferred in C locale"

if [[ -n $tr_locale ]]; then
  [[ $(LC_ALL=$tr_locale run_tp_check) == "IPTSD-Virtual-Touchpad" ]] ||
    fail "iptsd virtual touchpad preferred in Turkish locale"
  pass "iptsd virtual touchpad preferred across locales"
else
  skip "Turkish locale not available for iptsd touchpad detection test"
fi
