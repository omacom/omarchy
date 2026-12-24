#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
export OMARCHY_CAPTURE_TEST_DIR="$test_tmp"
export OMARCHY_ACCEPTANCE_DIR="$test_tmp/artifacts"
source "$ROOT/test/acceptance.d/base-test.sh"

cat >"$test_tmp/bin/grim" <<'SH'
#!/bin/bash
if [[ -e $OMARCHY_CAPTURE_TEST_DIR/fail ]]; then
  touch "${@: -1}"
  exit 7
fi
if [[ -e $OMARCHY_CAPTURE_TEST_DIR/fail-once ]]; then
  rm "$OMARCHY_CAPTURE_TEST_DIR/fail-once"
  exit 7
fi
printf '%s\n' "${2:-}" >"${@: -1}"
SH
cat >"$test_tmp/bin/tesseract" <<'SH'
#!/bin/bash
touch "$OMARCHY_CAPTURE_TEST_DIR/ocr-ran"
read -r scale
printf '%s\n' 'Visible text'
if [[ $scale == "1" ]]; then
  printf '%s\n' 'Native text'
elif [[ $* == *"thresholding_method=2"* ]]; then
  printf '%s\n' 'Thresholded text'
fi
SH
chmod +x "$test_tmp/bin/"*
export PATH="$test_tmp/bin:$PATH"

touch "$test_tmp/fail"
status=0
output=$(screen_contains "Visible text" 2>&1) || status=$?
[[ $status == 2 && $output == *"screen capture failed (grim exit 7)"* && ! -e $test_tmp/ocr-ran ]] ||
  fail "capture failure is distinct from absent content and does not run OCR" "$output"
pass "capture failure is distinct from absent content and does not run OCR"

status=0
output=$(screenshot "broken" 2>&1) || status=$?
[[ $status == 7 && $output == *"could not capture screenshot"* && ! -e $ARTIFACTS/broken.png ]] ||
  fail "diagnostic screenshot failure is reported" "$output"
pass "diagnostic screenshot failure is reported"

status=0
output=$(wait_until "OCR content" 2 screen_contains "Visible text" 2>&1) || status=$?
[[ $status == 1 && $output == *"last exit 2"* &&
  $output == *"screen capture failed (grim exit 7)"* && $output == *"not ok - OCR content"* ]] ||
  fail "polling timeout retains the capture failure diagnostic" "$output"
pass "polling timeout retains the capture failure diagnostic"

rm "$test_tmp/fail"
status=0
output=$(screen_contains "Absent text" 2>&1) || status=$?
[[ $status == 1 && -z $output ]] || fail "missing OCR content remains an ordinary mismatch" "$output"
pass "missing OCR content remains an ordinary mismatch"

screen_contains "Native text" || fail "OCR falls back to the native capture scale"
pass "OCR falls back to the native capture scale"
screen_contains "Thresholded text" || fail "OCR falls back to local thresholding"
pass "OCR falls back to local thresholding"

touch "$test_tmp/fail-once"
wait_until "transient capture failure is retried" 3 screen_contains "Visible text"
[[ -z $(find "$ARTIFACTS" \( -name 'wait.*.log' -o -name 'ocr.*.png' \) -print -quit) ]] ||
  fail "polling and OCR clean their temporary files"
pass "polling and OCR clean their temporary files"

(
  sleep() {
    SECONDS=$((SECONDS + 15))
    touch "$test_tmp/ready"
  }
  wait_until "polling notices a file created during the final sleep" 15 test -f "$test_tmp/ready"
)

# Exercise the real callers in the conditional context used by their runners.
source <(sed -n '/^launch_and_verify() {$/,/^}$/p' "$ROOT/test/acceptance.d/apps-test.sh")
source <(sed -n '/^open_and_capture_panel() {$/,/^}$/p' "$ROOT/test/acceptance.d/panels-test.sh")
(
  sleep() { :; }
  launch_app() { touch "$test_tmp/window"; }
  window_present() { [[ -e $test_tmp/window ]]; }
  close_windows() { rm -f "$test_tmp/window"; }
  layer_present() { [[ -e $test_tmp/panel ]]; }
  layer_absent() { [[ ! -e $test_tmp/panel ]]; }
  omarchy-shell() {
    if [[ $2 == "summon" ]]; then
      touch "$test_tmp/panel"
    else
      rm -f "$test_tmp/panel"
    fi
  }

  for capture in failed successful; do
    if [[ $capture == "failed" ]]; then
      touch "$test_tmp/fail"
    else
      rm "$test_tmp/fail"
    fi
    for check in launch_and_verify open_and_capture_panel; do
      status=0
      ("$check" fixture fixture fixture >"$test_tmp/caller.log" 2>&1) || status=$?
      [[ ! -e $test_tmp/window && ! -e $test_tmp/panel ]] ||
        fail "$check cleans up after a $capture capture" "$(cat "$test_tmp/caller.log")"
      if [[ $capture == "failed" ]]; then
        ((status == 7)) || fail "$check rejects a failed capture" "$(cat "$test_tmp/caller.log")"
      else
        ((status == 0)) || fail "$check accepts a successful capture" "$(cat "$test_tmp/caller.log")"
      fi
      pass "$check preserves cleanup and the $capture capture result"
    done
  done
) || exit 1
