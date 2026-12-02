#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
calls="$tmpdir/omarchy-shell.calls"
out_file="$tmpdir/stdout"
err_file="$tmpdir/stderr"
mkdir -p "$stub_dir"

cat >"$stub_dir/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SHELL_CALLS"
SH
chmod +x "$stub_dir/omarchy-shell"

usage="Usage: omarchy osd [-i|--icon <icon>] [-m|--message <text>] [-p|--progress <percent>] [-d|--duration <ms>]"

run_osd() {
  SHELL_CALLS="$calls" PATH="$stub_dir:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-osd" "$@"
}

assert_invalid() {
  local expected_error="$1"
  shift

  : >"$calls"
  local status=0
  run_osd "$@" >"$out_file" 2>"$err_file" || status=$?

  (( status == 1 )) ||
    fail "omarchy-osd rejects $*" "expected exit 1, got $status; stderr: $(<"$err_file")"
  [[ ! -s $out_file ]] ||
    fail "omarchy-osd writes no stdout when rejecting $*" "$(<"$out_file")"
  grep -Fxq -- "$expected_error" "$err_file" ||
    fail "omarchy-osd reports error for $*" "$(<"$err_file")"
  grep -Fxq -- "$usage" "$err_file" ||
    fail "omarchy-osd prints usage when rejecting $*" "$(<"$err_file")"
  [[ ! -s $calls ]] ||
    fail "omarchy-osd does not call omarchy-shell when rejecting $*" "$(<"$calls")"
}

assert_valid() {
  local expected_payload="$1"
  shift

  : >"$calls"
  local status=0
  run_osd "$@" >"$out_file" 2>"$err_file" || status=$?

  (( status == 0 )) ||
    fail "omarchy-osd accepts $*" "expected exit 0, got $status; stderr: $(<"$err_file")"
  [[ ! -s $out_file && ! -s $err_file ]] ||
    fail "omarchy-osd writes no output for $*" "stdout: $(<"$out_file") stderr: $(<"$err_file")"
  [[ $(<"$calls") == "-q osd show $expected_payload" ]] ||
    fail "omarchy-osd forwards expected payload for $*" "got: $(<"$calls")"
}

for flag in -i --icon -m --message -p --progress -d --duration; do
  assert_invalid "Missing value for $flag" "$flag"
done
pass "omarchy-osd rejects options with missing values before calling omarchy-shell"

for bad_progress in "" -1 -50 abc 00 000 050 0100 50.5 +50 2147483648 99999999999999999999; do
  assert_invalid "Invalid --progress value: $bad_progress (expected a number from 0 to 2147483647)" --progress "$bad_progress"
done
assert_invalid "Invalid --progress value: -1 (expected a number from 0 to 2147483647)" -p -1
assert_invalid "Invalid --progress value:  (expected a number from 0 to 2147483647)" --progress 50 --progress ""
pass "omarchy-osd rejects invalid --progress values before calling omarchy-shell"

for bad_duration in "" -500 -1 abc 1.5 +500 00 0500 2147483648 99999999999999999999; do
  assert_invalid "Invalid --duration value: $bad_duration (expected a number from 0 to 2147483647 ms)" --duration "$bad_duration"
done
assert_invalid "Invalid --duration value: -10 (expected a number from 0 to 2147483647 ms)" -d -10
assert_invalid "Invalid --duration value:  (expected a number from 0 to 2147483647 ms)" --duration 1200 --duration ""
pass "omarchy-osd rejects invalid --duration values before calling omarchy-shell"

assert_valid '{"icon":"","message":"","value":"0","progressText":"0%","max":"100","duration":""}' --progress 0
assert_valid '{"icon":"","message":"","value":"100","progressText":"100%","max":"100","duration":""}' --progress 100
assert_valid '{"icon":"volume-high","message":"","value":"125","progressText":"125%","max":"100","duration":""}' -i volume-high -p 125
assert_valid '{"icon":"","message":"","value":"150","progressText":"150%","max":"100","duration":""}' --progress 150
assert_valid '{"icon":"","message":"","value":"2147483647","progressText":"2147483647%","max":"100","duration":""}' --progress 2147483647
assert_valid '{"icon":"","message":"","value":"","progressText":"","max":"100","duration":"0"}' --duration 0
assert_valid '{"icon":"","message":"","value":"","progressText":"","max":"100","duration":"2147483647"}' --duration 2147483647
assert_valid '{"icon":"brightness","message":"Display","value":"50","progressText":"50%","max":"100","duration":"2500"}' -i brightness -m Display -p 50 -d 2500
pass "omarchy-osd forwards valid progress (including boosted values) and duration boundary values to omarchy-shell"
