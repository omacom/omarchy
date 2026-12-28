#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
eval_out="$test_tmp/hyprctl-eval"
home_dir="$test_tmp/home"
runtime_dir="$test_tmp/runtime"
power_battery="$test_tmp/power-battery"
power_ac="$test_tmp/power-ac"
power_desktop="$test_tmp/power-desktop"
monitors_lua="$home_dir/.config/hypr/monitors.lua"
settings_file="$home_dir/.local/state/omarchy/monitors/settings"
state_file="$runtime_dir/omarchy-battery-display-state.json"

mkdir -p "$stub_bin" "$home_dir/.config/hypr" "$runtime_dir" \
  "$power_battery/BAT0" "$power_battery/AC0" \
  "$power_ac/BAT0" "$power_ac/AC0" \
  "$power_desktop"

printf '1\n' >"$power_battery/BAT0/present"
printf 'Battery\n' >"$power_battery/BAT0/type"
printf 'System\n' >"$power_battery/BAT0/scope"
printf 'Mains\n' >"$power_battery/AC0/type"
printf '0\n' >"$power_battery/AC0/online"

printf '1\n' >"$power_ac/BAT0/present"
printf 'Battery\n' >"$power_ac/BAT0/type"
printf 'System\n' >"$power_ac/BAT0/scope"
printf 'Mains\n' >"$power_ac/AC0/type"
printf '1\n' >"$power_ac/AC0/online"

cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "monitors" && $2 == "-j" ]]; then
  printf '%s' "$OMARCHY_TEST_MONITORS_JSON"
elif [[ $1 == "-j" && $2 == "getoption" && $3 == "decoration:blur:enabled" ]]; then
  printf '{"bool":%s,"set":true}\n' "${OMARCHY_TEST_BLUR_ENABLED:-true}"
elif [[ $1 == "eval" ]]; then
  printf '%s\n' "$2" >>"$OMARCHY_TEST_HYPRCTL_EVAL_OUT"
else
  exit 1
fi
SH
chmod +x "$stub_bin/hyprctl"

fresh() {
  rm -f "$eval_out" "$state_file" "${state_file}.lock" "$settings_file"
  rm -rf "$home_dir/.local/state/omarchy/toggles"
  printf '%s\n' 'hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 2 })' >"$monitors_lua"
}

run_cmd() {
  HOME="$home_dir" \
    XDG_RUNTIME_DIR="$runtime_dir" \
    HYPRLAND_INSTANCE_SIGNATURE="${OMARCHY_TEST_HYPR_SIG-test-sig}" \
    OMARCHY_POWER_SUPPLY_PATH="${OMARCHY_TEST_POWER_PATH:-$power_battery}" \
    OMARCHY_TEST_HYPRCTL_EVAL_OUT="$eval_out" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-hyprland-monitor-battery-refresh" "$@"
}

EDP_120='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":2,"transform":0,"vrr":false,"width":2880,"height":1800,"refreshRate":120.0,"availableModes":["2880x1800@120.00Hz","2880x1800@60.00Hz","1920x1200@60.00Hz"]}]'
EDP_60='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":2,"transform":0,"vrr":false,"width":2880,"height":1800,"refreshRate":60.0,"availableModes":["2880x1800@120.00Hz","2880x1800@60.00Hz","1920x1200@60.00Hz"]}]'
EDP_144_FRAC='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":1.5,"transform":0,"vrr":true,"width":2560,"height":1600,"refreshRate":144.0,"availableModes":["2560x1600@144.00Hz","2560x1600@59.94Hz"]}]'
EDP_RESIZED='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":1,"transform":0,"vrr":false,"width":1920,"height":1200,"refreshRate":60.0,"availableModes":["2880x1800@120.00Hz","2880x1800@60.00Hz","1920x1200@60.00Hz"]}]'
EXTERNAL_ONLY='[{"name":"DP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":1,"transform":0,"vrr":false,"width":3840,"height":2160,"refreshRate":144.0,"availableModes":["3840x2160@144.00Hz","3840x2160@60.00Hz"]}]'

# 1. 120Hz eDP steps down to 60Hz on battery and restores exact 120Hz on AC without touching user config.
fresh
monitors_before=$(<"$monitors_lua")
OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery
[[ -f $state_file ]] || fail "battery step-down writes state file"
perms=$(stat -c '%a' "$state_file")
[[ $perms == "600" ]] || fail "state file uses 0600 permissions" "actual: $perms"
eval_text=$(<"$eval_out")
[[ $eval_text == *'output = "eDP-1"'* && $eval_text == *'mode = "2880x1800@60"'* ]] || fail "battery step-down applies 60Hz live" "actual: $eval_text"
[[ $(<"$monitors_lua") == "$monitors_before" ]] || fail "battery step-down never modifies monitors.lua"
[[ ! -e $settings_file ]] || fail "battery step-down never modifies persisted monitor settings"
pass "120Hz eDP steps down to 60Hz on battery with 0600 state file"

rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd ac
eval_text=$(<"$eval_out")
[[ $eval_text == *'output = "eDP-1"'* && $eval_text == *'mode = "2880x1800@120"'* ]] || fail "ac restores original 120Hz mode" "actual: $eval_text"
[[ ! -e $state_file ]] || fail "ac removes state file after restore"
pass "ac restores exact 120Hz mode and removes state file"

# 2. 144Hz panel with 59.94Hz low-refresh mode steps down and restores accurately.
fresh
OMARCHY_TEST_MONITORS_JSON="$EDP_144_FRAC" run_cmd battery
eval_text=$(<"$eval_out")
[[ $eval_text == *'mode = "2560x1600@59.94"'* ]] || fail "144Hz panel steps down to 59.94Hz" "actual: $eval_text"
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":1.5,"transform":0,"vrr":true,"width":2560,"height":1600,"refreshRate":59.94,"availableModes":["2560x1600@144.00Hz","2560x1600@59.94Hz"]}]' run_cmd ac
eval_text=$(<"$eval_out")
[[ $eval_text == *'mode = "2560x1600@144"'* ]] || fail "144Hz panel restores 144Hz on ac" "actual: $eval_text"
pass "144Hz panel steps down to 59.94Hz and restores 144Hz"

# 3. Already-60Hz panel is untouched (no-op).
fresh
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd battery
[[ ! -e $eval_out ]] || fail "already-60Hz panel does not call hyprctl eval"
[[ ! -e $state_file ]] || fail "already-60Hz panel does not write state file"
pass "already-60Hz panel is a no-op"

# 4. External-only monitor (no eDP/LVDS/DSI) is untouched.
fresh
OMARCHY_TEST_MONITORS_JSON="$EXTERNAL_ONLY" run_cmd battery
[[ ! -e $eval_out ]] || fail "external-only monitor is untouched"
[[ ! -e $state_file ]] || fail "external-only monitor writes no state file"
pass "external-only setup is a no-op"

# 5. Desktop without battery is untouched.
fresh
OMARCHY_TEST_POWER_PATH="$power_desktop" OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery
[[ ! -e $eval_out ]] || fail "desktop without battery is untouched"
[[ ! -e $state_file ]] || fail "desktop without battery writes no state file"
pass "desktop without battery is a no-op"

# 6. Missing HYPRLAND_INSTANCE_SIGNATURE exits 0 cleanly.
fresh
OMARCHY_TEST_HYPR_SIG="" OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery
[[ ! -e $eval_out ]] || fail "missing HYPRLAND_INSTANCE_SIGNATURE is a no-op"
pass "missing HYPRLAND_INSTANCE_SIGNATURE exits cleanly"

# 7. Manual resolution change while on battery is respected on AC (no clobbering).
fresh
OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_RESIZED" run_cmd ac
[[ ! -e $eval_out ]] || fail "manual resolution change on battery is not clobbered on ac"
[[ ! -e $state_file ]] || fail "state file is still cleaned up after manual resolution change"
pass "manual resolution change on battery is respected on AC"

# 8. Idempotency: calling battery twice preserves original 120Hz saved mode.
fresh
OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd battery
[[ ! -e $eval_out ]] || fail "second battery call does not re-apply"
saved_mode=$(jq -r '.mode' "$state_file")
[[ $saved_mode == "2880x1800@120" ]] || fail "second battery call preserves 120Hz saved mode" "actual: $saved_mode"
pass "battery command is idempotent"

# 9. Optional --blur disables blur live when previously enabled and restores it on AC.
fresh
OMARCHY_TEST_BLUR_ENABLED=true OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery --blur
eval_text=$(<"$eval_out")
[[ $eval_text == *'blur = { enabled = false }'* ]] || fail "--blur disables blur when originally enabled" "actual: $eval_text"
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd ac
eval_text=$(<"$eval_out")
[[ $eval_text == *'blur = { enabled = true }'* ]] || fail "ac restores blur when modified" "actual: $eval_text"
pass "--blur disables and restores blur when originally enabled"

# 9b. --blur leaves blur untouched when originally disabled.
fresh
OMARCHY_TEST_BLUR_ENABLED=false OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery --blur
eval_text=$(<"$eval_out")
[[ $eval_text != *'blur = { enabled = false }'* ]] || fail "--blur skips disabling when already false"
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd ac
eval_text=$(<"$eval_out")
[[ $eval_text != *'blur = { enabled = true }'* ]] || fail "ac does not enable blur when originally false"
pass "--blur preserves already-disabled blur"

# 10. Opt-in auto / enable / status / disable lifecycle.
fresh
OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd auto battery
[[ ! -e $eval_out ]] || fail "auto is a no-op when disabled"

OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd enable
[[ -f $state_file ]] || fail "enable immediately steps down when on battery"
status_out=$(run_cmd status)
[[ $status_out == *"state=enabled"* && $status_out == *"active=yes"* ]] || fail "status reports enabled and active" "actual: $status_out"

rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd auto ac
[[ ! -e $state_file ]] || fail "auto ac restores when enabled"
eval_text=$(<"$eval_out")
[[ $eval_text == *'mode = "2880x1800@120"'* ]] || fail "auto ac restores 120Hz" "actual: $eval_text"

rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd auto battery
[[ -f $state_file ]] || fail "auto battery steps down when enabled"
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd disable
[[ ! -e $state_file ]] || fail "disable restores stepped-down display"
status_out=$(run_cmd status)
[[ $status_out == *"state=disabled"* && $status_out == *"active=no"* ]] || fail "status reports disabled after disable" "actual: $status_out"
pass "opt-in auto/enable/status/disable lifecycle works"

# 11. Hyprland reload on battery returning panel to saved high-Hz rate re-applies step-down.
fresh
OMARCHY_TEST_MONITORS_JSON="$EDP_144_FRAC" run_cmd battery
[[ -f $state_file ]] || fail "initial battery step-down writes state file"
rm -f "$eval_out"
# Simulate Hyprland reload restoring 144Hz while state file still marks saver active.
OMARCHY_TEST_MONITORS_JSON="$EDP_144_FRAC" run_cmd battery
[[ -f $eval_out ]] || fail "battery re-applies 59.94Hz after Hyprland reload returns panel to 144Hz"
eval_text=$(<"$eval_out")
[[ $eval_text == *'mode = "2560x1600@59.94"'* ]] || fail "reload on battery re-applies 59.94Hz" "actual: $eval_text"
saved_mode=$(jq -r '.mode' "$state_file")
[[ $saved_mode == "2560x1600@144" ]] || fail "reload on battery preserves 144Hz saved mode" "actual: $saved_mode"
pass "Hyprland reload on battery re-applies step-down without losing saved mode"

# 12. Manual refresh-rate change at the same resolution on battery is respected on AC.
fresh
EDP_144_MULTI='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":1.5,"transform":0,"vrr":true,"width":2560,"height":1600,"refreshRate":144.0,"availableModes":["2560x1600@144.00Hz","2560x1600@120.00Hz","2560x1600@60.00Hz"]}]'
EDP_120_SAME_RES='[{"name":"eDP-1","focused":true,"disabled":false,"x":0,"y":0,"scale":1.5,"transform":0,"vrr":true,"width":2560,"height":1600,"refreshRate":120.0,"availableModes":["2560x1600@144.00Hz","2560x1600@120.00Hz","2560x1600@60.00Hz"]}]'
OMARCHY_TEST_MONITORS_JSON="$EDP_144_MULTI" run_cmd battery
rm -f "$eval_out"
# User manually switches to 120Hz at the same 2560x1600 resolution while on battery.
OMARCHY_TEST_MONITORS_JSON="$EDP_120_SAME_RES" run_cmd ac
[[ ! -e $eval_out ]] || fail "manual refresh-rate choice at same resolution is not clobbered on ac"
[[ ! -e $state_file ]] || fail "state file is cleaned up after manual refresh-rate change"
pass "manual refresh-rate change at same resolution on battery is respected on AC"

# 13. Hyprland reload on battery with blur disabled in user config does not re-enable blur on AC.
fresh
OMARCHY_TEST_BLUR_ENABLED=true OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery --blur
eval_text=$(<"$eval_out")
[[ $eval_text == *'blur = { enabled = false }'* ]] || fail "initial --blur disables blur" "actual: $eval_text"
rm -f "$eval_out"
# Simulate Hyprland reload on battery after user disabled blur in config (panel returns to 120Hz, blur is false).
OMARCHY_TEST_BLUR_ENABLED=false OMARCHY_TEST_MONITORS_JSON="$EDP_120" run_cmd battery --blur
eval_text=$(<"$eval_out")
[[ $eval_text == *'mode = "2880x1800@60"'* ]] || fail "reload re-applies 60Hz" "actual: $eval_text"
[[ $eval_text != *'blur = { enabled = false }'* ]] || fail "reload skips disabling blur when config already has blur disabled" "actual: $eval_text"
blur_mod=$(jq -r '.blur_modified' "$state_file")
[[ $blur_mod == "false" ]] || fail "reload clears blur_modified when blur is already disabled" "actual: $blur_mod"
rm -f "$eval_out"
OMARCHY_TEST_MONITORS_JSON="$EDP_60" run_cmd ac
eval_text=$(<"$eval_out")
[[ $eval_text == *'mode = "2880x1800@120"'* ]] || fail "ac still restores 120Hz after reload" "actual: $eval_text"
[[ $eval_text != *'blur = { enabled = true }'* ]] || fail "ac does not re-enable blur when user disabled it before reload" "actual: $eval_text"
pass "Hyprland reload on battery with blur disabled in config does not re-enable blur on AC"
