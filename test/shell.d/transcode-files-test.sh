#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"

export OMARCHY_TEST_TRANSCODE_LOG="$test_tmp/transcode.log"
cat >"$test_tmp/bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
exec bash -c "$1"
SH
cat >"$test_tmp/bin/omarchy-transcode" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >>"$OMARCHY_TEST_TRANSCODE_LOG"
case $1 in
  fail) exit 7 ;;
  cancel) exit 130 ;;
esac
SH
chmod +x "$test_tmp/bin/omarchy-launch-floating-terminal-with-presentation" "$test_tmp/bin/omarchy-transcode"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"

if omarchy-transcode-files good fail later; then
  fail "a failed conversion reports failure"
else
  status=$?
  (( status != 0 )) || fail "a failed conversion reports failure" "$status"
fi
[[ $(<"$OMARCHY_TEST_TRANSCODE_LOG") == $'good\nfail\nlater' ]] || fail "later files are attempted after a failed conversion" "$(cat "$OMARCHY_TEST_TRANSCODE_LOG")"

: >"$OMARCHY_TEST_TRANSCODE_LOG"
if omarchy-transcode-files fail; then
  fail "a single failed conversion reports failure"
else
  status=$?
  (( status != 0 )) || fail "a single failed conversion reports failure" "$status"
fi

: >"$OMARCHY_TEST_TRANSCODE_LOG"
if omarchy-transcode-files cancel later; then
  fail "cancellation keeps its interrupt status"
else
  status=$?
  (( status == 130 )) || fail "cancellation keeps its interrupt status" "$status"
fi
[[ $(<"$OMARCHY_TEST_TRANSCODE_LOG") == "cancel" ]] || fail "cancellation stops later conversions" "$(cat "$OMARCHY_TEST_TRANSCODE_LOG")"

pass "transcode reports failed conversions and cancellation"
