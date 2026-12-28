#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/dell/fix-dell-g15-5515-hibernate.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_X86:-1} == "1" ]]
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
printf '%s\n' "${TEST_PRODUCT:-Dell G15 5515}" | grep -qi -- "$1"
SH
chmod +x "$mock_bin"/*

# 1. Matching x86 Dell G15 5515 writes HibernateMode=shutdown and is idempotent.
sleep_dir="$test_tmp/sleep.conf.d"
PATH="$mock_bin:$PATH" OMARCHY_SLEEP_CONFIG_DIR="$sleep_dir" \
  bash -c 'source "$1"' _ "$leaf"

conf="$sleep_dir/dell-g15-5515-hibernate.conf"
expected=$'[Sleep]\nHibernateMode=shutdown'
[[ -f $conf && $(<"$conf") == "$expected" ]] ||
  fail "leaf writes HibernateMode=shutdown drop-in on Dell G15 5515" "$(cat "$conf" 2>/dev/null || true)"

PATH="$mock_bin:$PATH" OMARCHY_SLEEP_CONFIG_DIR="$sleep_dir" \
  bash -c 'source "$1"' _ "$leaf"
[[ $(<"$conf") == "$expected" ]] ||
  fail "leaf stays idempotent when re-run" "$(<"$conf")"
pass "leaf writes HibernateMode=shutdown on Dell G15 5515"

# 2. Non-matching sibling model (Dell G15 5530) writes nothing.
other_dir="$test_tmp/other-model"
PATH="$mock_bin:$PATH" TEST_PRODUCT="Dell G15 5530" OMARCHY_SLEEP_CONFIG_DIR="$other_dir" \
  bash -c 'source "$1"' _ "$leaf"
[[ ! -e $other_dir ]] || fail "leaf skips Dell G15 5530"
pass "leaf skips other Dell G15 models"

# 3. Non-x86 platform writes nothing.
arm_dir="$test_tmp/non-x86"
PATH="$mock_bin:$PATH" TEST_X86=0 OMARCHY_SLEEP_CONFIG_DIR="$arm_dir" \
  bash -c 'source "$1"' _ "$leaf"
[[ ! -e $arm_dir ]] || fail "leaf skips non-x86 platforms"
pass "leaf skips non-x86 platforms"

# 4. Wiring: all.sh runs the leaf and logging.sh scopes it to x86.
grep -Fxq 'run_logged "$OMARCHY_INSTALL/hardware/dell/fix-dell-g15-5515-hibernate.sh"' \
  "$ROOT/install/hardware/all.sh" ||
  fail "install/hardware/all.sh wires fix-dell-g15-5515-hibernate.sh"

platform=""
source "$ROOT/install/helpers/logging.sh"
omarchy_leaf_platform "hardware/dell/fix-dell-g15-5515-hibernate.sh" platform ||
  fail "omarchy_leaf_platform maps fix-dell-g15-5515-hibernate.sh"
[[ $platform == "x86" ]] ||
  fail "omarchy_leaf_platform maps fix-dell-g15-5515-hibernate.sh to x86" "$platform"
pass "all.sh and logging.sh wire fix-dell-g15-5515-hibernate.sh for x86"
