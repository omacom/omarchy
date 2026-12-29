#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command setsid
require_command pgrep

test_tmp=$(mktemp -d "${TMPDIR:-/tmp}/branding text+.XXXXXXXX")
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
fake_home="$test_tmp/home"
mkdir -p "$mock_bin" "$fake_home/.config/omarchy/branding"

cat >"$mock_bin/omarchy-launch-app" <<'STUB'
#!/bin/bash
printf '<%s>' "$@" >"$TEST_APP_STARTED"
while [[ -e $TEST_HOLD ]]; do
  sleep 0.05
done
exit "${TEST_APP_EXIT:-0}"
STUB

cat >"$mock_bin/omarchy-launch-about" <<'STUB'
#!/bin/bash
printf 'about\n' >"$TEST_PREVIEW"
STUB

cat >"$mock_bin/omarchy-screensaver" <<'STUB'
#!/bin/bash
printf 'screensaver:%s\n' "$*" >"$TEST_PREVIEW"
STUB

# Only Terminal Effects previews the edited text, regardless of the selected screensaver.
sed 's|/usr/lib/omarchy-screensaver/omarchy-screensaver|omarchy-screensaver|g' \
  "$ROOT/bin/omarchy-branding-screensaver" >"$mock_bin/omarchy-branding-screensaver"
chmod +x "$mock_bin"/*
ln -s /usr/bin/true "$mock_bin/plain"
ln -s /usr/bin/false "$mock_bin/omarchy-launch-screensaver"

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

# Polls for the full window wait_for_file allows for expected output, failing
# as soon as a preview appears. A fixed sleep could elapse on a busy runner
# before an early preview stub was even scheduled, letting it pass unseen.
assert_no_preview_while_editor_open() {
  local preview=$1 description=$2
  for _ in $(seq 80); do
    [[ ! -e $preview ]] || fail "$description" "$(<"$preview")"
    sleep 0.05
  done
}

# The detached `bash -c 'omarchy-launch-editor … && omarchy-launch-…'` chain
# waits for its sequential preview command, so once no chain process for this
# branding file remains, a preview that was going to run after the editor
# exited has already run (or not). No fixed sleep is needed to tell which.
wait_for_editor_chain_exit() {
  local branding_file=$1
  for _ in $(seq 80); do
    pgrep -af omarchy-launch-editor | grep -F -- "$branding_file" >/dev/null || return 0
    sleep 0.05
  done
  return 1
}

check_branding_text() {
  local name=$1 expected_file=$2 expected_preview=$3 editor_exit=${4:-0}
  local hold="$test_tmp/$name.$editor_exit.hold"
  local started="$test_tmp/$name.$editor_exit.started"
  local preview="$test_tmp/$name.$editor_exit.preview"
  : >"$hold"

  # Command substitution + timeout proves both immediate return and closed stdio.
  local out
  out=$(timeout 5 env \
    HOME="$fake_home" \
    WAYLAND_DISPLAY=wayland-1 \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    TEST_HOLD="$hold" \
    TEST_APP_EXIT="$editor_exit" \
    TEST_APP_STARTED="$started" \
    TEST_PREVIEW="$preview" \
    "omarchy-branding-$name" text 2>&1) ||
    fail "omarchy-branding-$name text returns immediately without blocking the caller" "$out"

  wait_for_file "$started" ||
    fail "omarchy-branding-$name text launches the editor in the background"
  [[ $(<"$started") == "<--><plain><--><$fake_home/.config/omarchy/branding/$expected_file>" ]] ||
    fail "omarchy-branding-$name text opens $expected_file in the default editor" "$(<"$started")"

  if (( editor_exit )); then
    rm -f "$hold"
    wait_for_editor_chain_exit "$fake_home/.config/omarchy/branding/$expected_file" ||
      fail "omarchy-branding-$name text editor chain exits after the editor fails"
    [[ ! -e $preview ]] ||
      fail "omarchy-branding-$name text skips the preview when the editor exits non-zero"
    pass "omarchy-branding-$name text skips the preview when the editor fails"
    return
  fi

  assert_no_preview_while_editor_open "$preview" \
    "omarchy-branding-$name text waits for the editor to close before previewing"

  rm -f "$hold"
  wait_for_file "$preview" ||
    fail "omarchy-branding-$name text previews after the editor closes"
  [[ $(<"$preview") == "$expected_preview" ]] ||
    fail "omarchy-branding-$name text launches the expected preview" "$(<"$preview")"
  pass "omarchy-branding-$name text detaches from the terminal and previews after the editor closes"
}

check_branding_text about about.txt about
check_branding_text screensaver screensaver.txt screensaver:force
check_branding_text screensaver screensaver.txt "" 1
