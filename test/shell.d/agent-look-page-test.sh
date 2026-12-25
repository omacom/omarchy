#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ ! -x /usr/bin/node ]]; then
  skip "look page needs Arch's Node"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
printf '<!doctype html><title>look</title>\n' >"$test_tmp/page.html"
printf 'stale screenshot\n' >"$test_tmp/look.png"

# A browser that exits before answering on the DevTools pipe. Every launch
# is recorded so a second attempt after startup failure fails this test.
cat >"$test_tmp/bin/google-chrome-stable" <<SH
#!/bin/bash
echo started >>"$test_tmp/starts"
exit 1
SH
chmod +x "$test_tmp/bin/google-chrome-stable"

if output=$(PATH="$test_tmp/bin:$PATH" TMPDIR=$test_tmp "$ROOT/bin/omarchy-agent-look-page" \
  "$test_tmp/page.html" --after 0 --out "$test_tmp/look.png" 2>&1); then
  fail "look page fails when Chrome cannot start" "$output"
fi
[[ $(<"$test_tmp/starts") == "started" ]] || fail "look page does not retry after Chrome startup fails"
[[ ! -e $test_tmp/look.png ]] || fail "look page does not retain stale screenshots"
[[ $output == *"Page previews require"* && $output == *"Chrome's sandbox"* ]] || fail "look page explains the sandbox requirement" "$output"
pass "look page fails closed when Chrome cannot start"
