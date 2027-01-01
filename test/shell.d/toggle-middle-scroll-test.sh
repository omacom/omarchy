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
  eval) printf '%s\n' "$2" >>"$HYPRCTL_LOG" ;;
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
