#!/bin/bash

set -euo pipefail

# shellcheck source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "running as root, where omarchy-update-firmware ignores its fixture"
  exit 0
fi

script="$ROOT/bin/omarchy-update-firmware"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'omarchy-pkg-add %s\n' "$*" >>"$TEST_LOG"
SH

cat >"$stub_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
[[ ${TEST_FWUPDMGR_MISSING:-0} == "1" ]]
SH

cat >"$stub_bin/fwupdmgr" <<'SH'
#!/bin/bash
printf 'fwupdmgr %s\n' "$*" >>"$TEST_LOG"
if [[ ${1:-} == "get-updates" ]]; then
  exit "${TEST_GET_UPDATES_STATUS:-0}"
fi
SH

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$TEST_LOG"
exec "$@"
SH

cat >"$stub_bin/install" <<'SH'
#!/bin/bash
printf 'install %s\n' "$*" >>"$TEST_LOG"
SH

chmod +x "$stub_bin/"*

run_fw() {
  local root_dir=$1
  shift
  : >"$test_tmp/log"
  TEST_LOG="$test_tmp/log" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_UPDATE_FIRMWARE_TEST_ROOT="$root_dir" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$@" "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

# 1. Non-Secure-Boot install: skips signed helper, shim config, and legacy /boot copy.
r1="$test_tmp/r1"
mkdir -p "$r1/var/lib/omarchy/boot"
printf 'secure_boot=off\n' >"$r1/var/lib/omarchy/boot/state"

run_fw "$r1" env TEST_FWUPDMGR_MISSING=0 || fail "non-SB run exits 0"
if grep -Fq 'fwupd-efi-omarchy-signed' "$test_tmp/log"; then
  fail "non-SB must not install fwupd-efi-omarchy-signed" "$(cat "$test_tmp/log")"
fi
if grep -Fq 'modify-config' "$test_tmp/log"; then
  fail "non-SB must not call fwupdmgr modify-config" "$(cat "$test_tmp/log")"
fi
if grep -Fq '/boot/EFI/arch/fwupdx64.efi' "$test_tmp/log"; then
  fail "must not copy unsigned fwupdx64.efi to /boot/EFI/arch" "$(cat "$test_tmp/log")"
fi
grep -Fq 'fwupdmgr refresh --force' "$test_tmp/log" ||
  fail "non-SB refreshes firmware metadata" "$(cat "$test_tmp/log")"
grep -Fq 'sudo fwupdmgr update' "$test_tmp/log" ||
  fail "non-SB runs sudo fwupdmgr update" "$(cat "$test_tmp/log")"
pass "non-Secure-Boot path leaves fwupd config untouched and skips /boot copy"

# 2. Missing boot state file behaves as non-Secure-Boot without failing.
r_missing="$test_tmp/r_missing"
mkdir -p "$r_missing"
run_fw "$r_missing" env TEST_FWUPDMGR_MISSING=0 || fail "missing boot state exits 0"
if grep -Fq 'fwupd-efi-omarchy-signed' "$test_tmp/log"; then
  fail "missing boot state must not install fwupd-efi-omarchy-signed" "$(cat "$test_tmp/log")"
fi
pass "missing boot state file skips Secure Boot setup cleanly"

# 3. Last-value-wins in boot state: secure_boot=enabled then secure_boot=off stays off.
r_off="$test_tmp/r_off"
mkdir -p "$r_off/var/lib/omarchy/boot"
printf 'secure_boot=enabled\nsecure_boot=off\n' >"$r_off/var/lib/omarchy/boot/state"
run_fw "$r_off" env TEST_FWUPDMGR_MISSING=0 || fail "re-disabled boot state exits 0"
if grep -Fq 'modify-config' "$test_tmp/log"; then
  fail "last-value-wins secure_boot=off must skip Secure Boot setup" "$(cat "$test_tmp/log")"
fi
pass "boot state uses last-value-wins semantics"

# 4. Omarchy Secure Boot enabled: installs fwupd + fwupd-efi-omarchy-signed and disables shim via fwupdmgr.
r2="$test_tmp/r2"
mkdir -p "$r2/var/lib/omarchy/boot"
printf 'secure_boot=enabled\n' >"$r2/var/lib/omarchy/boot/state"

run_fw "$r2" env TEST_FWUPDMGR_MISSING=1 || fail "SB run exits 0"
grep -Fxq 'omarchy-pkg-add fwupd' "$test_tmp/log" ||
  fail "SB installs missing fwupd" "$(cat "$test_tmp/log")"
grep -Fxq 'omarchy-pkg-add fwupd-efi-omarchy-signed' "$test_tmp/log" ||
  fail "SB installs fwupd-efi-omarchy-signed" "$(cat "$test_tmp/log")"
grep -Fq 'sudo fwupdmgr modify-config -y uefi_capsule DisableShimForSecureBoot true' "$test_tmp/log" ||
  fail "SB disables shim via fwupdmgr modify-config" "$(cat "$test_tmp/log")"
grep -Fq 'fwupdmgr refresh --force' "$test_tmp/log" ||
  fail "SB refreshes metadata" "$(cat "$test_tmp/log")"
grep -Fq 'fwupdmgr get-updates --no-unreported-check --no-metadata-check' "$test_tmp/log" ||
  fail "SB checks for updates before elevating" "$(cat "$test_tmp/log")"
grep -Fq 'sudo fwupdmgr update' "$test_tmp/log" ||
  fail "SB runs sudo fwupdmgr update" "$(cat "$test_tmp/log")"
pass "Secure Boot installs signed helper and disables shim via fwupdmgr"

# 5. No firmware updates available (exit code 2): exits 0 without invoking sudo or fwupdmgr update.
run_fw "$r1" env TEST_FWUPDMGR_MISSING=0 TEST_GET_UPDATES_STATUS=2 ||
  fail "no-updates run exits 0" "$(cat "$test_tmp/log")"
grep -Fq 'fwupdmgr refresh --force' "$test_tmp/log" ||
  fail "no-updates run refreshes metadata" "$(cat "$test_tmp/log")"
grep -Fq 'fwupdmgr get-updates --no-unreported-check --no-metadata-check' "$test_tmp/log" ||
  fail "no-updates run checks for updates" "$(cat "$test_tmp/log")"
if grep -Fq 'sudo ' "$test_tmp/log"; then
  fail "no-updates run must not invoke sudo" "$(cat "$test_tmp/log")"
fi
if grep -Fq 'fwupdmgr update' "$test_tmp/log"; then
  fail "no-updates run must not run fwupdmgr update" "$(cat "$test_tmp/log")"
fi
pass "skips sudo and fwupdmgr update when no firmware updates are available"

# 6. Update check errors and Ctrl-C propagate without invoking sudo or fwupdmgr update.
for code in 1 130; do
  status=0
  run_fw "$r1" env TEST_FWUPDMGR_MISSING=0 TEST_GET_UPDATES_STATUS="$code" || status=$?
  (( status == code )) ||
    fail "get-updates exit $code propagates (got $status)" "$(cat "$test_tmp/log")"
  if grep -Fq 'sudo ' "$test_tmp/log"; then
    fail "failed get-updates ($code) must not invoke sudo" "$(cat "$test_tmp/log")"
  fi
done
pass "propagates get-updates errors and interrupts without invoking sudo"
