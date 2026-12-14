#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const osd = requireFromRoot('shell/plugins/osd/OsdModel.js')
const caps = requireFromRoot('shell/plugins/bar/indicators/CapsLockModel.js')

assertEqual(osd.iconFor('capslock', -1), '\u{F030E}', 'OsdModel maps capslock to the Caps Lock glyph')
assertEqual(osd.iconFor('capslock-on', -1), '\u{F030E}', 'OsdModel maps capslock-on to the Caps Lock glyph')
assertEqual(osd.iconFor('capslock-off', -1), '\u{F030C}', 'OsdModel maps capslock-off to the keyboard glyph')

const googlebookSeat = JSON.stringify({
  keyboards: [
    { name: 'cros_ec', main: false, capsLock: true },
    { name: 'cros_ec_buttons', main: false, capsLock: false },
    { name: 'hl-virtual-keyboard-fcitx5', main: true, capsLock: false },
  ],
})
assertEqual(caps.parseCapsLockState(googlebookSeat).ok, true, 'valid hyprctl devices JSON parses cleanly')
assertEqual(caps.parseCapsLockState(googlebookSeat).active, true, 'active Caps Lock on a typed keyboard is detected even when fcitx5 holds main')

const untypedOnly = JSON.stringify({
  keyboards: [
    { name: 'hl-virtual-keyboard-fcitx5', main: true, capsLock: true },
    { name: 'power-button', main: false, capsLock: true },
    { name: 'cros_ec', main: false, capsLock: false },
  ],
})
assertEqual(caps.parseCapsLockState(untypedOnly).active, false, 'untyped/virtual keyboards cannot falsely activate the indicator')

assertEqual(caps.parseCapsLockState('not json').ok, false, 'invalid JSON is rejected cleanly')
assertEqual(caps.parseCapsLockState('{}').ok, false, 'JSON missing keyboards array is rejected cleanly')
JS

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_bin="$tmpdir/bin"
mkdir -p "$stub_bin"
log_file="$tmpdir/calls.log"
devices_file="$tmpdir/devices.json"
state_file="$tmpdir/capslock-state"

cat >"$stub_bin/hyprctl" <<EOF
#!/bin/bash
cat "$devices_file"
EOF

cat >"$stub_bin/omarchy-shell" <<EOF
#!/bin/bash
printf 'shell:%s\n' "\$*" >>"$log_file"
EOF

cat >"$stub_bin/omarchy-osd" <<EOF
#!/bin/bash
printf 'osd:%s\n' "\$*" >>"$log_file"
EOF

cat >"$stub_bin/omarchy-i18n" <<'EOF'
#!/bin/bash
case "$1" in
  input.capsLockOn) echo "Caps Lock on" ;;
  input.capsLockOff) echo "Caps Lock off" ;;
  *) echo "$1" ;;
esac
EOF

chmod +x "$stub_bin/hyprctl" "$stub_bin/omarchy-shell" "$stub_bin/omarchy-osd" "$stub_bin/omarchy-i18n"

run_notify() {
  OMARCHY_CAPSLOCK_STATE_FILE="$state_file" PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-capslock-notify"
}

# 1. Shift + Caps_Lock compose while Caps Lock is off: refreshes indicator, no OSD.
cat >"$devices_file" <<'JSON'
{"keyboards":[{"name":"cros_ec","main":false,"capsLock":false},{"name":"hl-virtual-keyboard-fcitx5","main":true,"capsLock":false}]}
JSON
: >"$log_file"
run_notify
grep -qx 'shell:-q omarchy.indicators refresh' "$log_file" || fail "notify refreshes bar indicators when Caps Lock stays off"
! grep -q '^osd:' "$log_file" || fail "notify emits no OSD when Caps Lock did not change (compose key)"
pass "compose key press without state change emits no spurious OSD"

# 2. Caps Lock turns on: refreshes indicator and shows Caps Lock on OSD.
cat >"$devices_file" <<'JSON'
{"keyboards":[{"name":"cros_ec","main":false,"capsLock":true},{"name":"hl-virtual-keyboard-fcitx5","main":true,"capsLock":false}]}
JSON
: >"$log_file"
run_notify
grep -qx 'shell:-q omarchy.indicators refresh' "$log_file" || fail "notify refreshes bar indicators when Caps Lock turns on"
grep -qx 'osd:-i capslock -m Caps Lock on' "$log_file" || fail "notify emits Caps Lock on OSD on off->on transition"
pass "Caps Lock off->on transition shows Caps Lock on OSD"

# 3. Shift + Caps_Lock compose while Caps Lock is on: refreshes indicator, no duplicate OSD.
: >"$log_file"
run_notify
grep -qx 'shell:-q omarchy.indicators refresh' "$log_file" || fail "notify refreshes bar indicators on repeated on state"
! grep -q '^osd:' "$log_file" || fail "notify emits no duplicate OSD when Caps Lock remains on"
pass "repeated Caps Lock on state emits no duplicate OSD"

# 4. Caps Lock turns off: refreshes indicator and shows Caps Lock off OSD.
cat >"$devices_file" <<'JSON'
{"keyboards":[{"name":"cros_ec","main":false,"capsLock":false},{"name":"hl-virtual-keyboard-fcitx5","main":true,"capsLock":false}]}
JSON
: >"$log_file"
run_notify
grep -qx 'shell:-q omarchy.indicators refresh' "$log_file" || fail "notify refreshes bar indicators when Caps Lock turns off"
grep -qx 'osd:-i capslock-off -m Caps Lock off' "$log_file" || fail "notify emits Caps Lock off OSD on on->off transition"
pass "Caps Lock on->off transition shows Caps Lock off OSD"
