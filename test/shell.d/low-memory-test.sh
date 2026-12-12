#!/bin/bash

set -euo pipefail

# shellcheck source-path=SCRIPTDIR source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# install/hardware/low-memory.sh only removes the fixed overrides earlier versions
# wrote; the profile itself is covered by memory-profile-test.sh. It names absolute
# paths, so run it against a rewritten copy that points at the test directory.
legacy_zram="$test_tmp/zram-generator.conf.d/95-omarchy-low-memory.conf"
legacy_sysctl="$test_tmp/sysctl.d/zz-omarchy-low-memory.conf"
mkdir -p "$test_tmp/zram-generator.conf.d" "$test_tmp/sysctl.d"
sed -e "s#/etc/systemd/zram-generator.conf.d#$test_tmp/zram-generator.conf.d#g" \
  -e "s#/etc/sysctl.d#$test_tmp/sysctl.d#g" \
  "$ROOT/install/hardware/low-memory.sh" >"$test_tmp/low-memory.sh"

printf '[zram0]\nzram-size = ram\n' >"$legacy_zram"
printf 'vm.swappiness=100\n' >"$legacy_sysctl"
printf 'vm.page-cluster=0\n' >"$test_tmp/sysctl.d/99-omarchy-sysctl.conf"
bash "$test_tmp/low-memory.sh"
[[ ! -e $legacy_zram && ! -e $legacy_sysctl ]] ||
  fail "install removes the fixed low-memory zram and sysctl overrides"
[[ -f $test_tmp/sysctl.d/99-omarchy-sysctl.conf ]] ||
  fail "install leaves unrelated sysctl files alone"
pass "install removes the legacy low-memory overrides and nothing else"

bash "$test_tmp/low-memory.sh"
pass "install is a no-op when the legacy overrides are already gone"
