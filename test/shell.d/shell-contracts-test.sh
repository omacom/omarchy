#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

SCAN="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/shell-contracts-scan.py"

if violations=$(python3 "$SCAN" "$ROOT" 2>&1); then
  pass "shell QML files satisfy async Image, bash -c, FileView, and Timer contracts"
else
  printf '%s\n' "$violations" >&2
  fail "shell QML files satisfy async Image, bash -c, FileView, and Timer contracts"
fi

if self_out=$(python3 "$SCAN" --self-test 2>&1); then
  pass "shell contract scanner self-tests pass"
else
  printf '%s\n' "$self_out" >&2
  fail "shell contract scanner self-tests pass"
fi
