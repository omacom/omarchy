#!/bin/bash

# The login screen and the boot splash turn and arrange the monitors as the
# desktop does. omarchy-hyprland-monitor-login hands the layout over,
# default/hypr/login-monitors.lua decides when, and default/splash/greeter.lua
# places the login screen's monitors from it.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command jq
require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir/bin" "$tmpdir/run"
copy="$tmpdir/monitors"
sent="$tmpdir/sent"

cat >"$tmpdir/bin/hyprctl" <<'SH'
#!/bin/bash
cat "$TEST_MONITORS"
SH
cat >"$tmpdir/bin/id" <<'SH'
#!/bin/bash
echo wheel
SH
# Non-interactive sudo stub: records stdin when TEST_GRANT is set and fails
# without prompting when it is unset. Keep the direct writer stub so running
# the test as root never reaches the host's /usr/bin/omarchy-system-login-monitors.
cat >"$tmpdir/bin/sudo" <<'SH'
#!/bin/bash
[[ $1 == "-n" && $2 == "/usr/bin/omarchy-system-login-monitors" ]] || exit 1
[[ -n ${TEST_GRANT:-} ]] || exit 1
cat >"$TEST_SENT"
SH
cat >"$tmpdir/bin/omarchy-system-login-monitors" <<'SH'
#!/bin/bash
(( EUID == 0 )) || exit 1
[[ -n ${TEST_GRANT:-} ]] || exit 1
cat >"$TEST_SENT"
SH
chmod +x "$tmpdir/bin/"*

# monitor <name> <make> <model> <serial> <transform> <x> <y> <scale> [disabled] [mirrorOf]
monitor() {
  jq -n --arg name "$1" --arg make "$2" --arg model "$3" --arg serial "$4" \
    --argjson transform "$5" --argjson x "$6" --argjson y "$7" --argjson scale "$8" \
    --argjson disabled "${9:-false}" --arg mirror "${10:-none}" \
    '{name: $name, make: $make, model: $model, serial: $serial,
      description: ([$make, $model, $serial] | map(gsub("^ +| +$"; "") | select(. != "")) | join(" ") | gsub(","; "")),
      transform: $transform, x: $x, y: $y, scale: $scale, disabled: $disabled, mirrorOf: $mirror}'
}

run_login() {
  rm -f "$sent"
  jq -s . >"$tmpdir/monitors.json"
  TEST_MONITORS="$tmpdir/monitors.json" TEST_SENT="$sent" TEST_GRANT=${grant-1} \
    XDG_RUNTIME_DIR="$tmpdir/run" OMARCHY_LOGIN_MONITORS_PATH="$copy" PATH="$tmpdir/bin:$PATH" \
    "$ROOT/bin/omarchy-hyprland-monitor-login" </dev/null >/dev/null 2>&1
}

lenovo="Lenovo Group Limited LEN T2454pA V1639907"
dell="Dell Inc. DELL U2723QE 7RJ5HM3"
asus_sway="ASUSTek COMPUTER INC ROG PG248Q L8LMQS075392 "
asus_hypr="ASUSTek COMPUTER INC ROG PG248Q L8LMQS075392"
laptop="Chimei Innolux Corporation 0x1735"
laptop_sway="$laptop Unknown"
qemu_sway="Red Hat, Inc. QEMU Monitor Unknown"
qemu_hypr="Red Hat Inc. QEMU Monitor"

# A portrait monitor above an upright one: both are placed, comma vendor names
# and trailing EDID serial spaces stay intact for sway, monitors not running
# keep their line, and uncarriable names are left out.
printf '0\t0\t0\t1\t%s\n' "$laptop_sway" >"$copy"
{
  monitor HDMI-A-2 "Lenovo Group Limited" "LEN T2454pA" "V1639907" 1 3280 1760 1
  monitor DP-3 "ASUSTek COMPUTER INC" "ROG PG248Q" "L8LMQS075392 " 0 2920 3680 1.33333337306976
  monitor Virtual-1 "Red Hat, Inc." "QEMU Monitor" "   " 1 0 0 1
  monitor eDP-1 "Chimei Innolux Corporation" "0x1735" "" 0 0 0 1 true
  monitor DP-1 'Odd "Monitor"' "M1" "" 1 0 0 1
} | run_login
[[ $(<"$sent") == "$(printf '0\t2920\t3680\t1.333333\t%s\n0\t0\t0\t1\t%s\n1\t3280\t1760\t1\t%s\n1\t0\t0\t1\t%s' "$asus_sway" "$laptop_sway" "$lenovo" "$qemu_sway")" ]] ||
  fail "the desktop's rotations and arrangement reach the login screen, and monitors not running keep theirs" "sent: $(cat "$sent")"
pass "the desktop's rotations and arrangement reach the login screen, and monitors not running keep theirs"

# A lone upright monitor needs no line, so turning it upright again drops it.
printf '1\t0\t0\t1\t%s\n' "$lenovo" >"$copy"
monitor HDMI-A-2 "Lenovo Group Limited" "LEN T2454pA" "V1639907" 0 0 0 1 | run_login
[[ -e $sent && -z $(<"$sent") ]] || fail "a lone monitor turned upright again loses its line" "sent: $(cat "$sent" 2>/dev/null)"
pass "a lone monitor turned upright again loses its line"

# Undocking leaves the laptop alone upright while the external portrait monitor
# stays saved: keep the laptop's docked coordinates so re-docking before boot
# does not leave a gap between them.
printf '0\t2920\t3680\t1.333333\t%s\n1\t3280\t1760\t1\t%s\n' "$laptop_sway" "$lenovo" >"$copy"
monitor eDP-1 "Chimei Innolux Corporation" "0x1735" "" 0 0 0 1.333333 | run_login
[[ ! -e $sent ]] || fail "undocking keeps the laptop's docked coordinates alongside the offline monitor" "sent: $(cat "$sent")"
pass "undocking keeps the laptop's docked coordinates alongside the offline monitor"
printf '1\t0\t0\t1\t%s\n' "$lenovo" >"$copy"

# Nothing to write when the copy already says so, or when no monitor runs.
monitor HDMI-A-2 "Lenovo Group Limited" "LEN T2454pA" "V1639907" 1 0 0 1 | run_login
[[ ! -e $sent ]] || fail "an up-to-date copy is left alone" "sent: $(cat "$sent")"
monitor HDMI-A-2 "Lenovo Group Limited" "LEN T2454pA" "V1639907" 0 0 0 1 true | run_login
[[ ! -e $sent ]] || fail "a Hyprland with no running monitor changes nothing" "sent: $(cat "$sent")"
pass "an up-to-date copy is left alone"

# From the desktop, without the passwordless grant, nothing asks for a password.
monitor HDMI-A-2 "Lenovo Group Limited" "LEN T2454pA" "V1639907" 3 0 0 1 | grant="" run_login
[[ ! -e $sent ]] || fail "without the grant, the desktop never raises a password prompt" "sent: $(cat "$sent")"
pass "without the grant, the desktop never raises a password prompt"

# login-monitors.lua runs the command only when a running monitor is turned or
# placed otherwise than the copy says.
stale() {
  OMARCHY_LOGIN_MONITORS_PATH="$copy" ROOT="$ROOT" lua - "$@" <<'LUA'
    package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path
    monitors, ran = {}, {}
    hl = { get_monitors = function() return monitors end, on = function() end,
      exec_cmd = function(cmd) ran[#ran + 1] = cmd end }
    local login = require("default.hypr.login-monitors")
    for _, spec in ipairs(arg) do
      local transform, x, y, scale, description = spec:match("^(%d)|(%-?%d+)|(%-?%d+)|([%d.]+)|(.*)$")
      monitors[#monitors + 1] = { description = description, transform = tonumber(transform),
        x = tonumber(x), y = tonumber(y), scale = tonumber(scale), is_mirror = false }
    end
    login.sync()
    io.write(#ran)
LUA
}
printf '1\t3280\t1760\t1\t%s\n0\t2920\t3680\t1.333333\t%s\n1\t0\t0\t1\t%s\n0\t0\t1920\t1\t%s\n' "$lenovo" "$dell" "$qemu_sway" "$asus_sway" >"$copy"
[[ $(stale "1|3280|1760|1|$lenovo" "0|2920|3680|1.33333337306976|$dell" "1|0|0|1|$qemu_hypr" "0|0|1920|1|$asus_hypr") == 0 ]] ||
  fail "monitors turned and placed as the copy says run nothing"
[[ $(stale "3|3280|1760|1|$lenovo" "0|2920|3680|1.333333|$dell") == 1 ]] || fail "a monitor turned another way runs the handover"
[[ $(stale "1|3280|1760|1|$lenovo" "0|5200|1760|1.333333|$dell") == 1 ]] || fail "a monitor moved runs the handover"
[[ $(stale "1|3280|1760|1.5|$lenovo" "0|2920|3680|1.333333|$dell") == 1 ]] || fail "a monitor scaled otherwise runs the handover"
[[ $(stale "1|3280|1760|1|$lenovo" "0|2920|3680|1.333333|$dell" "0|0|0|1|$laptop") == 1 ]] ||
  fail "a monitor plugged in beside the others runs the handover"
[[ $(stale "0|0|0|1.333333|$dell") == 0 ]] || fail "undocking an upright monitor with offline peers stays up to date"
[[ $(stale "0|0|0|1|$laptop") == 0 ]] || fail "a lone upright monitor with no line runs nothing"
[[ $(stale "1|3280|1760|1|$lenovo" "0|2920|3680|1.333333|$dell" "1|0|0|1|$qemu_hypr" "0|0|1920|1|$asus_hypr" "1|0|0|1|Odd \"Monitor\"") == 0 ]] ||
  fail "a monitor that can't be carried never counts as out of date"
printf '1\t0\t0\t1\t%s\n' "$dell" >"$copy"
[[ $(stale "0|0|0|1|$dell") == 1 ]] || fail "a lone upright monitor that still has a line runs the handover"
# A copy the boot splash's ESP did not take (omarchy-system-login-monitors'
# comment line) runs the handover again, though the lines match.
printf '1\t3280\t1760\t1\t%s\n0\t2920\t3680\t1.333333\t%s\n# The boot splash'"'"'s copy did not take these monitors.\n' "$lenovo" "$dell" >"$copy"
[[ $(stale "1|3280|1760|1|$lenovo" "0|2920|3680|1.333333|$dell") == 1 ]] ||
  fail "a copy the boot splash did not take runs the handover again"
pass "the handover runs only when a running monitor is turned or placed otherwise than the copy says, or the ESP is behind"

# The login screen turns, places and scales each monitor in the copy by its
# description, from its first frame, and ignores lines out of shape.
printf '%s\n' $'1\t3280\t1760\t1\t'"$lenovo" $'0\t-1920\t0\t1.6\t'"$qemu_sway" $'0\t0\t1920\t1\t'"$asus_sway" $'1\t0\t0\t1\tOdd "Monitor"' \
  $'1\t0\t0\t1\t' $'1\t0\t0\t0\tZero Scale' $'1\t0\t0\tx\tNo Scale' $'1\tUpright Monitor' >"$copy"
rules=$(OMARCHY_LOGIN_MONITORS_PATH="$copy" lua - "$ROOT/default/splash/greeter.lua" <<'LUA'
  hl = {
    config = function() end,
    get_config = function() return nil end,
    on = function() end,
    monitor = function(rule) io.write(rule.output, "|", rule.transform, "|", rule.position, "|", rule.scale, "|", rule.mode, "\n") end,
  }
  dofile(arg[1])
LUA
)
[[ $rules == "desc:$lenovo|1|3280x1760|1|preferred"$'\n'"desc:$qemu_hypr|0|-1920x0|1.6|preferred"$'\n'"desc:$asus_hypr|0|0x1920|1|preferred" ]] ||
  fail "the login screen turns and places each monitor in the copy by its description" "rules: $rules"
pass "the login screen turns and places each monitor in the copy by its description"
