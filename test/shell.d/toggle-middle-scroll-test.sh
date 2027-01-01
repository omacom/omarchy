#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua
require_command jq

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
home_dir="$tmpdir/home"
log_file="$tmpdir/hyprctl.log"
mkdir -p "$stub_dir" "$home_dir"

state_dir="$home_dir/.local/state/omarchy/toggles"
names_file="$state_dir/hypr/middle-scroll-mice"
flag_file="$state_dir/middle-scroll"

# A trackball and a plain mouse, plus the touchpad Hyprland also lists as a
# mouse. A laptop touchpad is listed twice, as a -touchpad and as a -mouse
# entry, and neither is a mouse. The trackball scrolls with button 275, which
# the toggle must not touch.
cat >"$stub_dir/hyprctl" <<'EOF'
#!/bin/bash
case $1 in
  devices) cat <<'JSON'
{"mice":[{"name":"logitech-mx-ergo"},{"name":"kensington-slimblade-trackball"},{"name":"elan-touchpad"},{"name":"syna316c:00-06cb:d053-touchpad"},{"name":"syna316c:00-06cb:d053-mouse"}]}
JSON
  ;;
  eval)
    if [[ ${HYPRCTL_EVAL_FAIL:-} == 1 ]]; then
      echo "hyprctl eval unavailable" >&2
      exit 1
    fi
    printf '%s\n' "$2" >>"$HYPRCTL_LOG"
    ;;
esac
EOF
chmod +x "$stub_dir/hyprctl"

cat >"$stub_dir/omarchy-notification-send" <<'EOF'
#!/bin/bash
:
EOF
chmod +x "$stub_dir/omarchy-notification-send"

run_toggle() {
  HOME="$home_dir" \
    HYPRCTL_LOG="$log_file" \
    HYPRCTL_EVAL_FAIL="${HYPRCTL_EVAL_FAIL:-}" \
    PATH="$stub_dir:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-toggle-middle-scroll" "$@"
}

# Turning it off when it was never on must not touch any pointer.
: >"$log_file"
run_toggle off
[[ ! -s $log_file ]] || fail "off without a prior enable changes no device" "$(<"$log_file")"
pass "off without a prior enable changes no device"

# Enabling captures the real mice only, never the touchpad.
: >"$log_file"
run_toggle on
[[ -f $flag_file ]] || fail "enable sets the toggle flag"
[[ $(<"$names_file") == $'logitech-mx-ergo\nkensington-slimblade-trackball' ]] ||
  fail "enable stores the mice, not the touchpad" "$(<"$names_file")"
grep -Fx 'hl.device({ name = "logitech-mx-ergo", scroll_method = "on_button_down", scroll_button = 274 })' "$log_file" >/dev/null ||
  fail "enable applies the scroll grip to the mouse" "$(<"$log_file")"
grep -F 'elan-touchpad' "$log_file" >/dev/null &&
  fail "enable leaves the touchpad alone" "$(<"$log_file")"
pass "enable applies the grip to mice and skips the touchpad"

# A failed reset must keep the captured names and flag so a later off can retry.
: >"$log_file"
if HYPRCTL_EVAL_FAIL=1 run_toggle off; then
  fail "off reports failure when hyprctl cannot reset the mice"
fi
[[ -f $flag_file && -f $names_file ]] ||
  fail "failed off keeps the state needed for a retry"
pass "failed off keeps the state needed for a retry"

# Disabling clears only the grip on the captured mice, and leaves their own
# scroll_button alone.
: >"$log_file"
run_toggle off
[[ ! -e $flag_file ]] || fail "disable clears the toggle flag"
[[ ! -e $names_file ]] || fail "disable removes the captured names"
grep -Fx 'hl.device({ name = "logitech-mx-ergo", scroll_method = "" })' "$log_file" >/dev/null ||
  fail "disable clears the scroll method" "$(<"$log_file")"
grep -F 'scroll_button' "$log_file" >/dev/null &&
  fail "disable leaves the device's own scroll button alone" "$(<"$log_file")"
pass "disable clears only the grip on the captured mice"

# A names file without the flag must not re-apply the grip on reload.
mkdir -p "$(dirname "$names_file")"
printf '%s\n' logitech-mx-ergo >"$names_file"
HOME="$home_dir" OMARCHY_PATH="$ROOT" lua - <<'LUA'
local seen = {}
hl = {
  device = function(opts) table.insert(seen, opts) end,
  get_windows = function() return {} end,
  get_monitors = function() return {} end,
  env = function() end,
  on = function() end,
  plugin = { load = function() end },
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
o = { workspaces = { identities = function() return {} end } }
require("default.hypr.toggles")
assert(#seen == 0, "reload without the flag applies nothing")
LUA
pass "reload without the flag applies nothing"

# With the flag set, the reload re-applies the grip.
touch "$flag_file"
HOME="$home_dir" OMARCHY_PATH="$ROOT" lua - <<'LUA'
local seen = {}
hl = {
  device = function(opts) table.insert(seen, opts) end,
  get_windows = function() return {} end,
  get_monitors = function() return {} end,
  env = function() end,
  on = function() end,
  plugin = { load = function() end },
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
o = { workspaces = { identities = function() return {} end } }
require("default.hypr.toggles")
assert(#seen == 1, "reload with the flag applies one device")
assert(seen[1].name == "logitech-mx-ergo")
assert(seen[1].scroll_method == "on_button_down")
LUA
pass "reload with the flag re-applies the grip"

# Apple Silicon names its trackpad without touchpad/trackpad/touchscreen.
# Detect every udev touchpad even when a named one exists, including numbered
# Hyprland duplicates, and drop each device's separate -mouse alias.
cat >"$stub_dir/hyprctl" <<'EOF'
#!/bin/bash
cat <<'JSON'
{"mice":[{"name":"logitech-mx-ergo"},{"name":"elan-touchpad"},{"name":"apple-mtp-multi-touch"},{"name":"apple-mtp-multi-touch-1"},{"name":"apple-mtp-multi-touch-mouse"},{"name":"apple-mtp-multi-touch-1-mouse"}]}
JSON
EOF
chmod +x "$stub_dir/hyprctl"
input_dir="$tmpdir/apple-input"
udev_dir="$tmpdir/apple-udev"
mkdir -p "$input_dir/event0/device" "$input_dir/event1/device" "$input_dir/event2/device" "$udev_dir"
printf 'ELAN TOUCHPAD\n' >"$input_dir/event0/device/name"
printf '13:60\n' >"$input_dir/event0/dev"
printf 'E:ID_INPUT_TOUCHPAD=1\n' >"$udev_dir/c13:60"
printf 'Apple MTP Multi-Touch\n' >"$input_dir/event1/device/name"
printf '13:61\n' >"$input_dir/event1/dev"
printf 'E:ID_INPUT_MOUSE=1\n' >"$udev_dir/c13:61"
printf 'Apple MTP Multi-Touch\n' >"$input_dir/event2/device/name"
printf '13:62\n' >"$input_dir/event2/dev"
printf 'E:ID_INPUT_TOUCHPAD=1\n' >"$udev_dir/c13:62"
run_hw() {
  PATH="$stub_dir:$ROOT/bin:$PATH" \
    OMARCHY_INPUT_CLASS_PATH="$input_dir" \
    OMARCHY_UDEV_DATA_PATH="$udev_dir" \
    "$@"
}
detected=$(run_hw env OMARCHY_HW_TOUCHPAD_ALL=1 "$ROOT/bin/omarchy-hw-touchpad")
[[ $detected == $'elan-touchpad\napple-mtp-multi-touch-1' ]] ||
  fail "touchpad helper claims duplicate names before checking device type" "$detected"
visible=$(run_hw "$ROOT/bin/omarchy-hw-mice")
[[ $visible == $'logitech-mx-ergo\napple-mtp-multi-touch\napple-mtp-multi-touch-mouse' ]] ||
  fail "mouse filter skips only the confirmed touchpad and its alias" "$visible"
pass "mouse filter handles mixed-type duplicate kernel names"

# Keep the all-touchpad duplicate case too: both names and both aliases go.
printf 'E:ID_INPUT_TOUCHPAD=1\n' >"$udev_dir/c13:61"
detected=$(run_hw env OMARCHY_HW_TOUCHPAD_ALL=1 "$ROOT/bin/omarchy-hw-touchpad")
[[ $detected == $'elan-touchpad\napple-mtp-multi-touch\napple-mtp-multi-touch-1' ]] ||
  fail "touchpad helper returns both confirmed duplicate touchpads" "$detected"
visible=$(run_hw "$ROOT/bin/omarchy-hw-mice")
[[ $visible == logitech-mx-ergo ]] ||
  fail "mouse filter skips both confirmed touchpads and their aliases" "$visible"
pass "mouse filter skips both confirmed duplicate touchpads"
