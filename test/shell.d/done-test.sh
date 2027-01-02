#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp"

for action in mark ensure check; do
  if "$ROOT/bin/omarchy-done" "$action" "" 2>/dev/null; then
    fail "$action rejects an empty setup task name"
  fi
done
[[ ! -e $HOME/.local/state/omarchy/done ]] || fail "invalid names leave setup state alone"
pass "empty names cannot mark the setup directory itself"

"$ROOT/bin/omarchy-done" ensure setup || fail "the first caller claims setup"
"$ROOT/bin/omarchy-done" check setup || fail "setup is marked"
if "$ROOT/bin/omarchy-done" ensure setup; then
  fail "a second caller cannot claim setup"
fi
pass "a named setup task is claimed once"
