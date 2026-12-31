#!/bin/bash

set -euo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
SCRIPT="$ROOT/install/hardware/apple/fix-ssubx-ahci-ncq.sh"

TMPDIR_TEST=$(mktemp -d)
trap 'rm -rf "$TMPDIR_TEST"' EXIT

fail() {
  printf 'not ok - %s\n' "$1" >&2
  exit 1
}

pass() {
  printf 'ok - %s\n' "$1"
}

cat >"$TMPDIR_TEST/omarchy-hw-pci" <<'STUB'
#!/bin/bash
[[ ${MOCK_PCI_MATCH:-0} == "1" && $1 == "144d:a801" ]]
STUB

cat >"$TMPDIR_TEST/omarchy-boot-cmdline" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >> "$MOCK_CMDLINE_LOG"
STUB
chmod +x "$TMPDIR_TEST/omarchy-hw-pci" "$TMPDIR_TEST/omarchy-boot-cmdline"

: >"$TMPDIR_TEST/calls.log"
MOCK_PCI_MATCH=0 MOCK_CMDLINE_LOG="$TMPDIR_TEST/calls.log" PATH="$TMPDIR_TEST:$PATH" \
  bash -c 'source "$1"' _ "$SCRIPT"
[[ ! -s $TMPDIR_TEST/calls.log ]] ||
  fail "fix-ssubx-ahci-ncq skips machines without 144d:a801"
pass "fix-ssubx-ahci-ncq skips machines without 144d:a801"

: >"$TMPDIR_TEST/calls.log"
MOCK_PCI_MATCH=1 MOCK_CMDLINE_LOG="$TMPDIR_TEST/calls.log" PATH="$TMPDIR_TEST:$PATH" \
  bash -c 'source "$1"' _ "$SCRIPT" >/dev/null
[[ $(<"$TMPDIR_TEST/calls.log") == "set apple-ssubx-ahci-ncq libata.force=noncq" ]] ||
  fail "fix-ssubx-ahci-ncq writes libata.force=noncq when 144d:a801 is present"
pass "fix-ssubx-ahci-ncq writes libata.force=noncq when 144d:a801 is present"
