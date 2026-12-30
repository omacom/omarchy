#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/boot-core.sh"

# omarchy-boot-sync's boot images take /etc/kernel/cmdline, Omarchy's defaults
# and every /etc/cmdline.d drop-in. A machine with no drop-ins (no
# hibernation, no hardware quirks) still gets its command line.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

sync_cmd=("$ROOT/bin/omarchy-boot-sync")
if (( EUID == 0 )); then
  # The root wrapper ignores the fixture's core override and PATH.
  sync_cmd=("$OMARCHY_BOOT_CORE" sync)
fi

assemble() {
  OMARCHY_BOOT_ESP="$tmp" OMARCHY_BOOT_CMDLINE_ROOT="$tmp/root" \
    OMARCHY_BOOT_CMDLINE_DEFAULTS="$tmp/defaults" \
    "${sync_cmd[@]}" cmdline
}

mkdir -p "$tmp/root/etc/kernel"
echo "root=/dev/mapper/root rw" >"$tmp/root/etc/kernel/cmdline"
echo "quiet splash" >"$tmp/defaults"

out=$(assemble) && [[ $out == "root=/dev/mapper/root rw quiet splash" ]] ||
  fail "a machine without drop-ins gets its command line" "$(assemble 2>&1; echo "exit $?")"
pass "a machine without drop-ins gets its command line"

printf '%s' "root=/dev/mapper/root rw" >"$tmp/root/etc/kernel/cmdline"
out=$(assemble) && [[ $out == "root=/dev/mapper/root rw quiet splash" ]] ||
  fail "defaults start a new argument when the base has no trailing newline" "$out"
pass "defaults start a new argument when the base has no trailing newline"

mkdir -p "$tmp/root/etc/cmdline.d"
printf '# only a comment\n' >"$tmp/root/etc/cmdline.d/zz-empty.conf"
printf 'resume=/dev/mapper/root\n' >"$tmp/root/etc/cmdline.d/resume.conf"
out=$(assemble) && [[ $out == "root=/dev/mapper/root rw quiet splash resume=/dev/mapper/root" ]] ||
  fail "drop-ins follow in name order, comments dropped" "$(assemble 2>&1; echo "exit $?")"
pass "drop-ins follow in name order, and one of only comments is no failure"

# Internal image derivation and Secure Boot switch helpers live in omarchy-boot-core.
run_boot_go_test '^TestDeriveImageVerbatimCmdline$' \
  "a derived image's manifest carries its command line verbatim"
run_boot_go_test '^TestCmdlineWithSecureBoot$' \
  "cmdline_with_secure_boot inserts switches before -- without touching init args or expanding globs"
