#!/bin/bash

source "$(dirname "$0")/base-test.sh"

test_bin=$(mktemp -d)
monitors_file=$(mktemp)

cleanup() {
  rm -rf "$test_bin"
  rm -f "$monitors_file"
}
trap cleanup EXIT

cat >"$test_bin/hyprctl" <<'EOF'
#!/bin/bash
if [[ $1 == "eval" ]]; then
  touch "$XDG_RUNTIME_DIR/eval-attempted"
fi
if [[ $* == "monitors all -j" ]]; then
  cat "$FAKE_MONITORS"
elif [[ $1 == "eval" && -n ${FAKE_UNPLUGGED:-} ]]; then
  jq -c --arg name "$FAKE_UNPLUGGED" 'map(select(.name != $name))' "$FAKE_MONITORS" >"$FAKE_MONITORS.next"
  mv "$FAKE_MONITORS.next" "$FAKE_MONITORS"
  exit 1
else
  exit 1
fi
EOF

cat >"$test_bin/omarchy-brightness-display" <<'EOF'
#!/bin/bash
echo 42
EOF

cat >"$test_bin/omarchy-hyprland-monitor-scaling" <<'EOF'
#!/bin/bash
echo 1.5
EOF

cat >"$test_bin/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$XDG_RUNTIME_DIR/notifications"
EOF

cat >"$test_bin/omarchy-hw-clamshell" <<'EOF'
#!/bin/bash
[[ ${FAKE_LID_CLOSED:-} == "yes" ]]
EOF

chmod +x "$test_bin"/*

# The panel reads this output by line index, so every case has to answer with
# the same number of lines. A helper that dies mid-script drops its line and
# silently shifts every field below it into the wrong property.
state_lines=()
monitor_state() {
  printf '%s\n' "$1" >"$monitors_file"

  mapfile -t state_lines < <(
    FAKE_MONITORS="$monitors_file" PATH="$test_bin:$ROOT/bin:$PATH" \
      bash "$ROOT/bin/omarchy-monitor-state" 2>/dev/null
  )
}

assert_line() {
  local index="$1" expected="$2" description="$3"

  [[ ${state_lines[index]-} == "$expected" ]] ||
    fail "$description" "line $index expected: $expected"$'\n'"line $index actual:   ${state_lines[index]-<missing>}"
}

assert_line_count() {
  local description="$1"

  (( ${#state_lines[@]} == 9 )) ||
    fail "$description" "expected 9 lines, got ${#state_lines[@]}"
}

extended='[
  { "name": "eDP-1", "hardwareDetails": {"backend":"drm"}, "mirrorOf": "none", "disabled": false, "focused": false, "width": 1920, "height": 1080 },
  { "name": "DP-1", "hardwareDetails": {"backend":"drm"}, "mirrorOf": "none", "disabled": false, "focused": true, "width": 2560, "height": 1440 }
]'

# Omarchy mirrors by pointing the external at the internal, so `mirrorOf` lands
# on the external and the internal keeps saying "none".
mirrored='[
  { "name": "eDP-1", "mirrorOf": "none", "disabled": false, "focused": true, "width": 1920, "height": 1080 },
  { "name": "DP-1", "mirrorOf": "eDP-1", "disabled": false, "focused": false, "width": 1920, "height": 1080 }
]'

# What Hyprland actually sends: `mirrorOf` is the mirrored monitor's id.
mirrored_by_id='[
  { "id": 0, "name": "eDP-1", "hardwareDetails": {"backend":"drm"}, "mirrorOf": "none", "disabled": false, "focused": true, "width": 1920, "height": 1080 },
  { "id": 1, "name": "DP-1", "hardwareDetails": {"backend":"drm"}, "mirrorOf": "0", "disabled": false, "focused": false, "width": 1920, "height": 1080 }
]'

# A monitors.lua of the user's own can mirror the other way instead.
reverse_mirrored='[
  { "name": "eDP-1", "mirrorOf": "DP-1", "disabled": false, "focused": false, "width": 2560, "height": 1440 },
  { "name": "DP-1", "mirrorOf": "none", "disabled": false, "focused": true, "width": 2560, "height": 1440 }
]'

clamshell='[
  { "name": "eDP-1", "mirrorOf": "none", "disabled": true, "focused": false, "width": 0, "height": 0 },
  { "name": "DP-1", "mirrorOf": "none", "disabled": false, "focused": true, "width": 2560, "height": 1440 }
]'

monitor_state "$extended"
assert_line_count "monitor state answers every line while extended"
assert_line 0 42 "monitor state reports brightness"
assert_line 1 eDP-1 "monitor state names the internal monitor"
assert_line 2 DP-1 "monitor state names the external monitor"
assert_line 3 eDP-1 "monitor state reports the internal monitor enabled"
assert_line 4 "" "monitor state reports no mirror while extended"
assert_line 5 DP-1 "monitor state reports the focused monitor"
assert_line 6 1.5 "monitor state reports the scale"
pass "monitor state keeps its lines aligned when nothing is mirrored"

monitor_state "$mirrored"
assert_line_count "monitor state answers every line while mirroring"
assert_line 4 DP-1 "monitor state names the mirroring external monitor"
assert_line 5 eDP-1 "monitor state still reports the focused monitor while mirroring"
pass "monitor state reports the external monitor when it mirrors the internal"

monitor_state "$mirrored_by_id"
[[ $(jq -r '.[] | select(.name == "DP-1").mirrorOf' <<<"${state_lines[7]-}") == "eDP-1" ]] ||
  fail "monitor state names the mirrored monitor for the panel" "displays: ${state_lines[7]-<missing>}"
pass "monitor state turns Hyprland's mirror id into the monitor's name"

monitor_state "$reverse_mirrored"
assert_line_count "monitor state answers every line while mirroring in reverse"
assert_line 4 DP-1 "monitor state names the external monitor either way round"
pass "monitor state reports the external monitor when the internal mirrors it"

monitor_state "$clamshell"
assert_line_count "monitor state answers every line while clamshelled"
assert_line 1 eDP-1 "monitor state still names a disabled internal monitor"
assert_line 3 "" "monitor state reports the internal monitor disabled"
assert_line 4 "" "monitor state reports no mirror while clamshelled"
pass "monitor state separates a disabled internal monitor from a missing one"

displays_are() {
  jq -e --argjson expected "$1" 'map({name, enabled, focused, width, height}) == $expected' <<<"${state_lines[7]-}" >/dev/null ||
    fail "monitor state lists every display for the panel" "actual: ${state_lines[7]-<missing>}"
}

monitor_state "$extended"
displays_are '[{"name":"eDP-1","enabled":true,"focused":false,"width":1920,"height":1080},{"name":"DP-1","enabled":true,"focused":true,"width":2560,"height":1440}]'
monitor_state "$clamshell"
displays_are '[{"name":"eDP-1","enabled":false,"focused":false,"width":0,"height":0},{"name":"DP-1","enabled":true,"focused":true,"width":2560,"height":1440}]'
pass "monitor state lists every display with its enabled and focused state and size"

monitor_state "$clamshell"
jq -e 'map(.brightness) == [null, 42]' <<<"${state_lines[7]-}" >/dev/null ||
  fail "monitor state reads each enabled display's brightness" "actual: ${state_lines[7]-<missing>}"
pass "monitor state reads each enabled display's brightness"

monitor_state '[
  {"name":"eDP-1","disabled":false,"hardwareDetails":{"backend":"drm"}},
  {"name":"stream-output","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"headless"}},
  {"name":"FALLBACK","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"headless"}}
]'
jq -e 'map({name, physical, canDisable}) == [
  {name:"eDP-1", physical:true, canDisable:false},
  {name:"stream-output", physical:false, canDisable:false},
  {name:"FALLBACK", physical:false, canDisable:false}
]' <<<"${state_lines[7]-}" >/dev/null ||
  fail "a headless or fallback output cannot stand in for the last physical display"
pass "a headless or fallback output cannot stand in for the last physical display"

# Drive the same command that the menu runs, with a live compositor response
# controlled by the fixture. The command must check it again on activation.
power() {
  XDG_RUNTIME_DIR="$test_bin" FAKE_MONITORS="$monitors_file" PATH="$test_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-hyprland-monitor-power" "$@"
}

monitor_state '[
  {"name":"eDP-1","disabled":true,"width":0,"height":0,"hardwareDetails":{"backend":"drm"}},
  {"name":"DP-1","disabled":false,"width":2560,"height":1440,"hardwareDetails":{"backend":"drm"}},
  {"name":"stream-output","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"headless"}}
]'
if power off DP-1; then
  fail "a stale disable action cannot turn off the last usable physical display"
fi
[[ ! -e $test_bin/eval-attempted ]] || fail "the last-display guard rejects the action before eval"
pass "a disabled physical peer and a virtual peer do not let an action turn off the last physical display"

monitor_state "$mirrored_by_id"
jq -e '
  any(.[]; .name == "eDP-1" and .canDisable == false)
  and any(.[]; .name == "DP-1" and .canDisable == true)
' <<<"${state_lines[7]-}" >/dev/null ||
  fail "a mirror source is protected and its individual target can be disabled"
pass "a mirror source is protected and its target is eligible to disable"

disabled_displays='[
  {"name":"eDP-1","disabled":true,"hardwareDetails":{"backend":"drm"}},
  {"name":"DP-1","disabled":false,"width":2560,"height":1440,"hardwareDetails":{"backend":"drm"}},
  {"name":"DP-2","disabled":true,"hardwareDetails":{"backend":"drm"}}
]'
check_enable_actions() {
  jq -e --argjson laptop "$1" 'map(select(.enabled | not) | .canEnable) == [$laptop, true]' <<<"${state_lines[7]-}" >/dev/null
}
FAKE_LID_CLOSED=yes monitor_state "$disabled_displays"
check_enable_actions false || fail "the closed lid prevents enabling only the laptop screen"
monitor_state "$disabled_displays"
check_enable_actions true || fail "opening the lid makes the laptop screen eligible to enable"
pass "the laptop enable action follows the lid policy"

monitor_state "$extended"
before_notifications=$(<"$test_bin/notifications")
power off DP-1 'A display that was unplugged' || fail "a queued action for a replaced display is discarded"
[[ ! -e $test_bin/eval-attempted ]] || fail "a replacement on the same connector does not receive the action"
FAKE_UNPLUGGED=DP-1 power off DP-1 || fail "unplugging during a toggle is handled without an error"
[[ $(<"$test_bin/notifications") == "$before_notifications" ]] ||
  fail "a display unplugged during a command does not produce a failure notification"
pass "unplugging a monitor during a toggle exits without an error"
