#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command setsid

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
fake_home="$test_tmp/home"
mkdir -p "$mock_bin" "$fake_home/.config/omarchy/branding"

cat >"$mock_bin/plain" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$mock_bin/omarchy-launch-app" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >"$TEST_APP_STARTED"
while [[ -e $TEST_HOLD ]]; do
  sleep 0.05
done
exit "${TEST_APP_EXIT:-0}"
STUB

cat >"$mock_bin/omarchy-launch-about" <<'STUB'
#!/bin/bash
printf 'about\n' >"$TEST_PREVIEW"
STUB

cat >"$mock_bin/omarchy-launch-screensaver" <<'STUB'
#!/bin/bash
printf 'screensaver:%s\n' "$*" >"$TEST_PREVIEW"
STUB

chmod +x "$mock_bin"/*

wait_for_file() {
  local path=$1
  for _ in $(seq 80); do
    # The stubs use `printf >file`, which creates/truncates the file before
    # writing, so -f can pass on an empty file. Wait for content (-s).
    [[ -s $path ]] && return 0
    sleep 0.05
  done
  return 1
}

check_branding_text() {
  local name=$1 expected_file=$2 expected_preview=$3
  local hold="$test_tmp/$name.hold"
  local started="$test_tmp/$name.started"
  local preview="$test_tmp/$name.preview"
  : >"$hold"

  # Command substitution + timeout proves both immediate return and closed stdio.
  local out
  out=$(timeout 5 env \
    HOME="$fake_home" \
    WAYLAND_DISPLAY=wayland-1 \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    TEST_HOLD="$hold" \
    TEST_APP_STARTED="$started" \
    TEST_PREVIEW="$preview" \
    "$ROOT/bin/omarchy-branding-$name" text 2>&1) ||
    fail "omarchy-branding-$name text returns immediately without blocking the caller" "$out"

  wait_for_file "$started" ||
    fail "omarchy-branding-$name text launches the editor in the background"
  [[ $(<"$started") == "-- plain -- $fake_home/.config/omarchy/branding/$expected_file" ]] ||
    fail "omarchy-branding-$name text opens $expected_file in the default editor" "$(<"$started")"

  sleep 0.2
  [[ ! -e $preview ]] ||
    fail "omarchy-branding-$name text waits for the editor to close before previewing" "$(<"$preview")"

  rm -f "$hold"
  wait_for_file "$preview" ||
    fail "omarchy-branding-$name text previews after the editor closes"
  [[ $(<"$preview") == "$expected_preview" ]] ||
    fail "omarchy-branding-$name text launches the expected preview" "$(<"$preview")"
  pass "omarchy-branding-$name text detaches from the terminal and previews after the editor closes"
}

check_branding_text about about.txt about
check_branding_text screensaver screensaver.txt screensaver:force

# A failing editor must not trigger the preview.
fail_hold="$test_tmp/fail.hold"
fail_started="$test_tmp/fail.started"
fail_preview="$test_tmp/fail.preview"
: >"$fail_hold"

timeout 5 env \
  HOME="$fake_home" \
  WAYLAND_DISPLAY=wayland-1 \
  PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_HOLD="$fail_hold" \
  TEST_APP_STARTED="$fail_started" \
  TEST_PREVIEW="$fail_preview" \
  TEST_APP_EXIT=1 \
  "$ROOT/bin/omarchy-branding-screensaver" text >/dev/null ||
  fail "omarchy-branding-screensaver text detaches cleanly even if the editor later fails"

wait_for_file "$fail_started" ||
  fail "failed-editor check started the editor"
rm -f "$fail_hold"
sleep 0.25
[[ ! -e $fail_preview ]] ||
  fail "omarchy-branding-screensaver text skips the preview when the editor exits non-zero"
pass "omarchy-branding-screensaver text skips the preview when the editor fails"
