#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
led_root="$test_tmp/leds"
runtime_dir="$test_tmp/runtime"
call_log="$test_tmp/calls"
mkdir -p "$mock_bin" "$led_root" "$runtime_dir"
: >"$call_log"

cat >"$mock_bin/brightnessctl" <<'SH'
#!/bin/bash

printf 'brightnessctl %s\n' "$*" >>"$CALL_LOG"
device=""
operation=""
value=""
while (( $# )); do
  case $1 in
    -d)
      device=$2
      shift 2
      ;;
    max | get | set)
      operation=$1
      shift
      ;;
    *)
      value=$1
      shift
      ;;
  esac
done

state="$LED_ROOT/$device"
# A second writer must not be able to slip in between reading, stepping and verifying.
if [[ ${CHECK_LOCK:-0} == "1" ]] && flock -n "$XDG_RUNTIME_DIR/omarchy-brightness-keyboard-$device.lock" true; then
  echo "keyboard lock free during $operation" >&2
  exit 18
fi
if [[ -n ${FAIL_BACKEND:-} && ( ${FAIL_BACKEND:-} == "$operation" || ${FAIL_BACKEND:-} == "all" ) ]]; then
  exit 17
fi

case $operation in
  max)
    cat "$state/max"
    ;;
  get)
    cat "$state/brightness"
    ;;
  set)
    [[ ${READONLY_LED:-0} == "1" ]] && exit 0
    if [[ $value == *% ]]; then
      percent=${value%%%}
      max=$(cat "$state/max")
      raw=$(( (percent * max + 50) / 100 ))
    else
      raw=$value
    fi
    printf '%s\n' "$raw" >"$state/brightness"
    ;;
  *)
    exit 21
    ;;
esac
SH

cat >"$mock_bin/omarchy-osd" <<'SH'
#!/bin/bash
printf 'omarchy-osd %s\n' "$*" >>"$CALL_LOG"
[[ ${FAIL_OSD:-0} == "1" ]] && exit 22
exit 0
SH

chmod +x "$mock_bin/brightnessctl" "$mock_bin/omarchy-osd"

reset_fixture() {
  rm -rf "$led_root" "$runtime_dir"
  mkdir -p "$led_root/kbd_backlight-a" "$runtime_dir"
  printf '%s\n' 255 >"$led_root/kbd_backlight-a/max"
  printf '%s\n' 128 >"$led_root/kbd_backlight-a/brightness"
  : >"$call_log"
}

invoke() {
  status=0
  CALL_LOG="$call_log" LED_ROOT="$led_root" \
    OMARCHY_KEYBOARD_LED_ROOT="$led_root" \
    XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-brightness-keyboard" "$@" >"$test_tmp/stdout" 2>"$test_tmp/stderr" || status=$?
  result=$(<"$test_tmp/stdout")
  error=$(<"$test_tmp/stderr")
}

assert_status() {
  local expected=$1 description=$2
  (( status == expected )) || fail "$description" "$(printf 'expected status: %s\nactual status: %s\nstdout: %s\nstderr: %s\ncalls:\n%s' "$expected" "$status" "$result" "$error" "$(<"$call_log")")"
  pass "$description"
}

# available: quiet predicate with no backend calls, accepts --no-osd.
reset_fixture
invoke available
assert_status 0 "available detects a keyboard backlight device"
[[ -z $result && -z $error && ! -s $call_log ]] || fail "available is silent and avoids brightnessctl"

invoke --no-osd available
assert_status 0 "available accepts --no-osd as a no-op"

rm -rf "$led_root"
mkdir -p "$led_root"
: >"$call_log"
invoke available
assert_status 1 "available exits 1 when no keyboard backlight device exists"
[[ -z $result && -z $error && ! -s $call_log ]] || fail "missing available stays silent without calling brightnessctl"

invoke get
assert_status 1 "get fails when no keyboard backlight device exists"
[[ $error == *"No keyboard backlight device found"* ]] || fail "missing get reports missing device" "$error"
pass "missing get reports missing device"

# get: half-up rounded percentage, clamping, and --no-osd acceptance.
reset_fixture
invoke get
assert_status 0 "get reports rounded brightness percentage"
[[ $result == "50" ]] || fail "get reports 50 for 128/255" "actual: $result"
if grep -qE 'omarchy-osd| set ' "$call_log"; then
  fail "get never writes or shows OSD" "$(<"$call_log")"
fi
pass "get prints percentage without writing or showing OSD"

invoke --no-osd get
assert_status 0 "get accepts --no-osd as a no-op"
[[ $result == "50" ]] || fail "--no-osd get reports the same percentage" "actual: $result"

printf '%s\n' 127 >"$led_root/kbd_backlight-a/brightness"
invoke get
[[ $result == "50" ]] || fail "get rounds half up (127/255 -> 50)" "actual: $result"
printf '%s\n' 1 >"$led_root/kbd_backlight-a/brightness"
invoke get
[[ $result == "0" ]] || fail "get rounds low values to 0" "actual: $result"
printf '%s\n' 300 >"$led_root/kbd_backlight-a/brightness"
invoke get
[[ $result == "100" ]] || fail "get clamps values above max to 100" "actual: $result"
pass "get rounds half-up and clamps to 0-100"

printf '%s\n' 0 >"$led_root/kbd_backlight-a/max"
invoke get
assert_status 1 "get rejects zero max brightness"
printf '%s\n' invalid >"$led_root/kbd_backlight-a/max"
invoke get
assert_status 1 "get rejects non-numeric max brightness"

# set: exact percentage 0-100, leading zeros, --no-osd, and input validation.
reset_fixture
invoke set 50
assert_status 0 "set accepts an integer percentage"
grep -Fx 'brightnessctl -d kbd_backlight-a set 128' "$call_log" >/dev/null || fail "set writes rounded raw level to brightnessctl" "$(<"$call_log")"
grep -Fx 'omarchy-osd -i keyboard -p 50' "$call_log" >/dev/null || fail "set emits matching OSD" "$(<"$call_log")"
pass "set writes rounded raw level and emits OSD"

: >"$call_log"
invoke --no-osd set 050
assert_status 0 "set accepts leading zeros with --no-osd"
grep -Fx 'brightnessctl -d kbd_backlight-a set 128' "$call_log" >/dev/null || fail "set normalizes leading zeros" "$(<"$call_log")"
if grep -q 'omarchy-osd' "$call_log"; then
  fail "--no-osd set suppresses OSD" "$(<"$call_log")"
fi
pass "--no-osd set normalizes leading zeros and suppresses OSD"

for invalid in -1 101 1.5 junk 99999999999999999999; do
  : >"$call_log"
  invoke set "$invalid"
  assert_status 2 "set rejects invalid value $invalid"
  [[ ! -s $call_log ]] || fail "invalid set value $invalid never calls brightnessctl" "$(<"$call_log")"
done

: >"$call_log"
invoke set
assert_status 2 "set rejects missing percentage"
invoke set 50 extra
assert_status 2 "set rejects extra arguments"
invoke status
assert_status 2 "unknown subcommand is rejected without touching the device"
[[ ! -s $call_log ]] || fail "usage errors never touch brightnessctl" "$(<"$call_log")"
pass "usage errors exit 2 before touching brightnessctl"

# up/down/cycle: unified half-up rounding in OSD matches get.
reset_fixture
printf '%s\n' 0 >"$led_root/kbd_backlight-a/brightness"
invoke up
assert_status 0 "up steps brightness from 0"
osd_pct=$(awk '/^omarchy-osd / { print $NF }' "$call_log")
invoke get
[[ $osd_pct == "$result" && $result == "10" ]] || fail "up OSD percentage matches get rounding" "osd=$osd_pct get=$result"
pass "up OSD rounding matches get (25/255 -> 10%)"

reset_fixture
invoke --no-osd
assert_status 0 "bare --no-osd defaults to up without OSD"
[[ $(<"$led_root/kbd_backlight-a/brightness") == "153" ]] || fail "bare --no-osd steps up by 10%"
if grep -q 'omarchy-osd' "$call_log"; then
  fail "bare --no-osd suppresses OSD"
fi
pass "bare --no-osd defaults to up and suppresses OSD"

reset_fixture
invoke --no-osd down
assert_status 0 "down steps brightness down by 10%"
[[ $(<"$led_root/kbd_backlight-a/brightness") == "103" ]] || fail "down stepped from 128 to 103"
pass "down steps brightness down by 10%"

reset_fixture
printf '%s\n' 250 >"$led_root/kbd_backlight-a/brightness"
invoke --no-osd cycle
assert_status 0 "cycle wraps past max back to 0"
[[ $(<"$led_root/kbd_backlight-a/brightness") == "0" ]] || fail "cycle wrapped to 0"
pass "cycle wraps back to 0"

for action in up down cycle "set 50"; do
  reset_fixture
  CHECK_LOCK=1 invoke --no-osd $action
  assert_status 0 "$action holds the device lock through read-back"
done

# off/restore: preserves flock-protected saved-level state file across repeated blanks.
reset_fixture
invoke off
assert_status 0 "off saves current brightness and blanks keyboard"
saved_file="$runtime_dir/omarchy-brightness-keyboard-kbd_backlight-a"
[[ $(<"$saved_file") == "128" ]] || fail "off stores pre-blank brightness" "actual: $(<"$saved_file")"
[[ $(<"$led_root/kbd_backlight-a/brightness") == "0" ]] || fail "off sets brightness to 0"

invoke off
assert_status 0 "repeated off preserves original saved brightness"
[[ $(<"$saved_file") == "128" ]] || fail "repeated off does not overwrite saved level with 0" "actual: $(<"$saved_file")"

invoke restore
assert_status 0 "restore recovers saved brightness and clears state file"
[[ $(<"$led_root/kbd_backlight-a/brightness") == "128" ]] || fail "restore wrote back 128"
[[ ! -e $saved_file ]] || fail "restore removed saved state file"
pass "off/restore preserves saved brightness across repeated blanks"

# Failure propagation and non-fatal OSD warning.
reset_fixture
FAIL_BACKEND=set invoke set 50
assert_status 1 "brightnessctl write failure propagates exit 1"
if grep -q 'omarchy-osd' "$call_log"; then
  fail "failed write does not show OSD"
fi
pass "failed write exits 1 without showing OSD"

reset_fixture
FAIL_OSD=1 invoke set 50
assert_status 0 "OSD failure keeps exit 0 after successful write"
[[ -z $result && $error == *"OSD failed"* ]] || fail "OSD failure warns on stderr" "stdout=$result stderr=$error"
pass "OSD failure warns on stderr without failing the write"

# Read-only LED drivers (e.g. HP OmniBook 5 16 with brightness_get but no
# brightness_set) accept writes with exit 0 while leaving brightness unchanged.
reset_fixture
printf '%s\n' 2 >"$led_root/kbd_backlight-a/max"
printf '%s\n' 0 >"$led_root/kbd_backlight-a/brightness"
READONLY_LED=1 invoke set 50
assert_status 1 "read-only LED driver fails instead of claiming false success on set"
if grep -q 'omarchy-osd' "$call_log"; then
  fail "read-only LED set failure must not show OSD" "$(<"$call_log")"
fi
pass "read-only LED set exits 1 without showing fake OSD"

: >"$call_log"
READONLY_LED=1 invoke up
assert_status 1 "read-only LED driver fails instead of claiming false success on up"
if grep -q 'omarchy-osd' "$call_log"; then
  fail "read-only LED up failure must not show OSD" "$(<"$call_log")"
fi
pass "read-only LED up exits 1 without showing fake OSD"
