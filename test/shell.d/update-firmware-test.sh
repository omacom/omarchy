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
SH

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$TEST_LOG"
exec "$@"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "${TEST_FWUPD_STARTED_AT:-}"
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
grep -Fq 'sudo fwupdmgr update' "$test_tmp/log" ||
  fail "SB runs sudo fwupdmgr update" "$(cat "$test_tmp/log")"
pass "Secure Boot installs signed helper and disables shim via fwupdmgr"

system_config="$r2/etc/fwupd/fwupd.conf"
local_config="$r2/var/etc/fwupd/fwupd.conf"
mkdir -p "${system_config%/*}" "${local_config%/*}"

printf '[uefi_capsule]\nDisableShimForSecureBoot=true\n' >"$local_config"
run_fw "$r2" env || fail "configured SB run exits 0"
if grep -Fq 'modify-config' "$test_tmp/log"; then
  fail "already-configured Secure Boot must not call modify-config" "$(cat "$test_tmp/log")"
fi
grep -Fxq 'fwupdmgr refresh --force' "$test_tmp/log" || fail "configured SB refreshes metadata"
grep -Fxq 'sudo fwupdmgr update' "$test_tmp/log" || fail "configured SB updates firmware"
pass "already-configured Secure Boot skips the daemon restart and still checks for firmware updates"

printf '[uefi_capsule]\nDisableShimForSecureBoot=true\n' >"$system_config"
printf '[another_section]\nDisableShimForSecureBoot=false\n' >"$local_config"
run_fw "$r2" env || fail "SB with a system setting exits 0"
if grep -Fq 'modify-config' "$test_tmp/log"; then
  fail "local settings in another section must not mask the system setting" "$(cat "$test_tmp/log")"
fi
pass "Secure Boot falls back to the system setting when the local key is missing"

printf '[uefi_capsule]\nDisableShimForSecureBoot=false\n' >"$local_config"
run_fw "$r2" env || fail "SB with a disabled local setting exits 0"
grep -Fxq 'sudo fwupdmgr modify-config -y uefi_capsule DisableShimForSecureBoot true' "$test_tmp/log" ||
  fail "SB applies the setting when the local override disables it" "$(cat "$test_tmp/log")"
pass "Secure Boot reapplies the setting when the local override is false"

printf '[uefi_capsule]\nDisableShimForSecureBoot=true\n' >"$local_config"
run_fw "$r2" env TEST_FWUPD_STARTED_AT="Sat 2000-01-01 00:00:00.000000 UTC" ||
  fail "SB with a newer saved setting exits 0"
grep -Fxq 'sudo fwupdmgr modify-config -y uefi_capsule DisableShimForSecureBoot true' "$test_tmp/log" ||
  fail "SB restarts fwupd if the saved setting changed since the daemon started" "$(cat "$test_tmp/log")"
pass "Secure Boot applies the saved setting after a deferred fwupd restart"
