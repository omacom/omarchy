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
if [[ $* == "monitors all -j" ]]; then
  cat "$FAKE_MONITORS"
elif [[ $1 == "eval" && $2 =~ output\ =\ \"([^\"]+)\",\ disabled\ =\ (true|false) ]]; then
  jq -c --arg name "${BASH_REMATCH[1]}" --argjson disabled "${BASH_REMATCH[2]}" --arg unplugged "${FAKE_UNPLUGGED:-}" '
    if $unplugged == "yes" then map(select(.name != $name))
    else map(if .name == $name then .disabled = $disabled else . end) end
  ' "$FAKE_MONITORS" >"$FAKE_MONITORS.next"
  mv "$FAKE_MONITORS.next" "$FAKE_MONITORS"
  [[ ${FAKE_UNPLUGGED:-} != "yes" ]]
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
  {"name":"stream-output","disabled":false,"hardwareDetails":{"backend":"headless"}},
  {"name":"FALLBACK","disabled":false,"hardwareDetails":{"backend":"headless"}}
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
jq -e 'any(.[]; .name == "DP-1" and .disabled == false)' "$monitors_file" >/dev/null ||
  fail "the last usable physical display stays enabled"
pass "a disabled physical peer and a virtual peer do not let an action turn off the last physical display"

monitor_state "$mirrored_by_id"
jq -e '
  any(.[]; .name == "eDP-1" and .canDisable == false)
  and any(.[]; .name == "DP-1" and .canDisable == true)
' <<<"${state_lines[7]-}" >/dev/null ||
  fail "a mirror source is protected and its individual target can be disabled"
power off DP-1 || fail "an individual mirrored target can be disabled"
power on DP-1 || fail "a disabled monitor can be enabled again"
jq -e 'any(.[]; .name == "DP-1" and .disabled == false)' "$monitors_file" >/dev/null ||
  fail "re-enabling the external display restores an active output"
pass "a mirror source is protected and its target can be toggled"

monitor_state "$extended"
before_notifications=$(<"$test_bin/notifications")
FAKE_UNPLUGGED=yes power off DP-1 || fail "unplugging during a toggle is handled without an error"
[[ $(<"$test_bin/notifications") == "$before_notifications" ]] ||
  fail "a display unplugged during a command does not produce a failure notification"
jq -e 'all(.[]; .name != "DP-1")' "$monitors_file" >/dev/null || fail "the unplugged output is removed"
pass "unplugging a monitor during a toggle leaves no stale output or error"
