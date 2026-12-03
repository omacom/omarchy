#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(dirname "$0")/base-test.sh"

SCRIPT="${ROOT:?}/bin/omarchy-setup-security-secure-boot"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

stub_bin="$test_dir/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
printf '%s\n' "${FAKE_BACKEND:-systemd-boot}"
STUB

cat >"$stub_bin/omarchy-update-secure-bootloader" <<'STUB'
#!/bin/bash
printf 'omarchy-update-secure-bootloader %s\n' "$*" >>"${CALL_LOG:?}"
STUB

cat >"$stub_bin/omarchy-system" <<'STUB'
#!/bin/bash
printf 'omarchy-system %s\n' "$*" >>"${CALL_LOG:?}"
STUB

cat >"$stub_bin/efibootmgr" <<'STUB'
#!/bin/bash
if [[ ${FAKE_WINDOWS_EFIBOOT:-0} == "1" ]]; then
  echo "Boot0001* Windows Boot Manager"
  # Emit enough lines to catch grep -q SIGPIPE under pipefail
  for i in $(seq 2 800); do
    printf 'Boot%04d* Extra Boot Entry %d with padding text to fill pipe buffer\n' "$i" "$i"
  done
else
  echo "Boot0001* Omarchy Boot"
fi
STUB

cat >"$stub_bin/omarchy-boot-secure" <<'STUB'
#!/bin/bash
printf 'omarchy-boot-secure %s\n' "$*" >>"${CALL_LOG:?}"
case "${1:-}" in
  --check)
    if [[ ${FAKE_CHECK_FAIL:-0} == "1" ]]; then
      echo "Omarchy Secure Boot cannot be enabled on this machine:" >&2
      echo "  - No TPM 2.0 device found (/dev/tpmrm0)." >&2
      exit 1
    fi
    ;;
  status)
    case "${FAKE_STATUS_MODE:-pass}" in
      pass)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "PASS  firmware secure boot   SecureBoot=1 SetupMode=0"
        echo "PASS  omarchy CA in db       SHA-256 9f3c1e74..."
        exit 0
        ;;
      sb-off)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "FAIL  firmware secure boot   SecureBoot=0 SetupMode=0"
        echo "PASS  omarchy CA in db       SHA-256 9f3c1e74..."
        exit 1
        ;;
      wiped)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "FAIL  firmware secure boot   SecureBoot=0 SetupMode=1"
        echo "FAIL  omarchy CA in db       SHA-256 9f3c1e74..."
        exit 1
        ;;
      attention)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "PASS  firmware secure boot   SecureBoot=1 SetupMode=0"
        echo "FAIL  IOMMU                  0/0 DMA groups"
        exit 1
        ;;
      error)
        echo "omarchy-boot-secure: failed to read store" >&2
        exit 2
        ;;
    esac
    ;;
  enable)
    echo "Omarchy Secure Boot is configured."
    ;;
  disable)
    echo "Omarchy Secure Boot entries removed."
    ;;
esac
STUB

cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "-v" ]]; then
  [[ ${FAKE_SUDO_FAIL:-0} == "1" ]] && exit 1
  exit 0
fi
exec "$@"
STUB

cat >"$stub_bin/gum" <<'STUB'
#!/bin/bash
sub=${1:-}
shift || true
printf 'gum %s %s\n' "$sub" "$*" >>"${CALL_LOG:?}"
case "$sub" in
  style)
    while (( $# > 0 )); do
      case "$1" in
        --border|--padding|--width|--foreground|--background|--border-foreground) shift 2 ;;
        --bold) shift ;;
        *) printf '%s\n' "$1"; shift ;;
      esac
    done
    ;;
  confirm)
    local_idx_file="${GUM_CONFIRM_IDX_FILE:?}"
    idx=0
    [[ -f $local_idx_file ]] && idx=$(<"$local_idx_file")
    echo $(( idx + 1 )) >"$local_idx_file"
    IFS=',' read -ra answers <<<"${FAKE_CONFIRM_ANSWERS:-yes}"
    ans=${answers[$idx]:-yes}
    case "$ans" in
      yes) exit 0 ;;
      no) exit 1 ;;
      cancel) exit 130 ;;
    esac
    ;;
  choose)
    if [[ ${FAKE_CHOOSE:-} == "__CANCEL__" ]]; then
      exit 130
    elif [[ ${FAKE_CHOOSE:-} == "__ERROR__" ]]; then
      exit 1
    fi
    printf '%s\n' "${FAKE_CHOOSE:-Done}"
    ;;
esac
STUB

chmod +x "$stub_bin"/*

write_efivar() {
  local root=$1 name=$2 val=$3
  local dir="$root/sys/firmware/efi/efivars"
  mkdir -p "$dir"
  if [[ $val == "0" ]]; then
    printf '\x06\x00\x00\x00\x00' >"$dir/$name-8be4df61-93ca-11d2-aa0d-00e098032b8c"
  else
    printf '\x06\x00\x00\x00\x01' >"$dir/$name-8be4df61-93ca-11d2-aa0d-00e098032b8c"
  fi
}

run_case() {
  local name=$1
  shift
  local root="$test_dir/$name/root"
  mkdir -p "$root/var/lib/omarchy/boot" "$root/sys/class/dmi/id" "$root/proc/sys/kernel/random"
  echo "boot-id-1" >"$root/proc/sys/kernel/random/boot_id"
  : >"$test_dir/$name.calls"
  rm -f "$test_dir/$name.idx"

  OMARCHY_SECURE_BOOT_TEST_ROOT="$root" \
    CALL_LOG="$test_dir/$name.calls" \
    GUM_CONFIRM_IDX_FILE="$test_dir/$name.idx" \
    PATH="$stub_bin:$PATH" \
    env "$@" bash "$SCRIPT"
}

# 1. Limine hands off directly to omarchy-update-secure-bootloader
out=$(run_case limine FAKE_BACKEND=limine)
grep -q "Step 1 of 3" <<<"$out" || fail "Limine state introduces step 1"
grep -qx "omarchy-update-secure-bootloader " "$test_dir/limine.calls" ||
  fail "Limine state hands off to omarchy-update-secure-bootloader"
pass "Limine hands off to omarchy-update-secure-bootloader"

# 2. Switch mid-flight (promoted) prompts for reboot; missing state falls through to --check
root="$test_dir/promoted/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "phase=promoted" >"$root/var/lib/omarchy/boot/state"
out=$(run_case promoted FAKE_BACKEND=systemd-boot FAKE_CONFIRM_ANSWERS=yes)
grep -q "Reboot once more to finish switching to systemd-boot" <<<"$out" ||
  fail "promoted switch instructs user to reboot once more"
grep -qx "omarchy-system reboot" "$test_dir/promoted.calls" ||
  fail "promoted switch triggers reboot on confirm"

if out=$(run_case missing-state FAKE_BACKEND=systemd-boot FAKE_CHECK_FAIL=1 2>&1); then
  fail "missing boot state must fall through to --check failure"
fi
! grep -q "Bootloader switch in progress" <<<"$out" ||
  fail "missing boot state must not claim a switch is in progress"
grep -qx "omarchy-boot-secure --check" "$test_dir/missing-state.calls" ||
  fail "missing boot state delegates diagnosis to omarchy-boot-secure --check"
pass "Mid-flight switch prompts reboot and missing state delegates to --check"

# 3. Preflight failure surfaces omarchy-boot-secure --check output and exits 1
if out=$(run_case preflight-fail FAKE_CHECK_FAIL=1 2>&1); then
  fail "preflight failure must exit non-zero"
fi
grep -q "No TPM 2.0 device found" <<<"$out" ||
  fail "preflight failure preserves exact omarchy-boot-secure --check output"
! grep -q "omarchy-system" "$test_dir/preflight-fail.calls" ||
  fail "preflight failure must not reboot"
pass "Preflight failure surfaces exact check output without rebooting"

# 4. User Mode DMI vendor guidance (Dell, ASUS, MSI, Gigabyte, generic) + short efivar safety
for spec in \
  "dell:Dell Inc.::Expert Key Management" \
  "asus::ASUSTeK COMPUTER INC.:Clear Secure Boot Keys" \
  "msi::Micro-Star International Co., Ltd.:Delete All Secure Boot Variables" \
  "gigabyte::Gigabyte Technology Co., Ltd.:Reset to Setup Mode" \
  "generic:Unknown Corp.:Unknown Board:Key Management"; do
  IFS=':' read -r slug sys_v board_v expect <<<"$spec"
  root="$test_dir/vendor-$slug/root"
  mkdir -p "$root/sys/class/dmi/id"
  [[ -n $sys_v ]] && printf '%s\n' "$sys_v" >"$root/sys/class/dmi/id/sys_vendor"
  [[ -n $board_v ]] && printf '%s\n' "$board_v" >"$root/sys/class/dmi/id/board_vendor"
  write_efivar "$root" SecureBoot 0
  write_efivar "$root" SetupMode 0
  out=$(run_case "vendor-$slug" FAKE_CONFIRM_ANSWERS=yes)
  grep -q "$expect" <<<"$out" || fail "vendor $slug shows expected UEFI guidance ($expect)"
  grep -qx "omarchy-system firmware" "$test_dir/vendor-$slug.calls" ||
    fail "vendor $slug offers reboot to UEFI firmware"
done

root="$test_dir/short-efivar/root"
mkdir -p "$root/sys/firmware/efi/efivars"
: >"$root/sys/firmware/efi/efivars/SetupMode-8be4df61-93ca-11d2-aa0d-00e098032b8c"
out=$(run_case short-efivar FAKE_CONFIRM_ANSWERS=no)
grep -q "Enter UEFI Setup Mode" <<<"$out" ||
  fail "0-byte SetupMode efivar must not crash under set -e"
pass "User Mode shows vendor UEFI guidance and handles short efivars safely"

# 5. Windows BitLocker guard blocks firmware reboot (including large efibootmgr output under pipefail)
root="$test_dir/win-block/root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case win-block FAKE_WINDOWS_EFIBOOT=1 FAKE_CONFIRM_ANSWERS=no)
grep -q "manage-bde -protectors -disable C: -RebootCount 0" <<<"$out" ||
  fail "Windows efibootmgr output triggers BitLocker warning without SIGPIPE loss"
! grep -q "omarchy-system firmware" "$test_dir/win-block.calls" ||
  fail "declining BitLocker confirmation must not reboot to firmware"
pass "Windows BitLocker guard protects firmware reboot across large efibootmgr output"

# 6. Setup Mode enables Secure Boot and prompts to reboot (with ASUS note)
root="$test_dir/enable-setup/root"
mkdir -p "$root/sys/class/dmi/id"
echo "ASUSTeK COMPUTER INC." >"$root/sys/class/dmi/id/board_vendor"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case enable-setup FAKE_CONFIRM_ANSWERS=yes,yes)
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/enable-setup.calls" ||
  fail "Setup Mode runs omarchy-boot-secure enable --yes"
grep -q "Windows UEFI Mode" <<<"$out" ||
  fail "ASUS board receives post-enroll Windows UEFI Mode note"
grep -qx "omarchy-system reboot" "$test_dir/enable-setup.calls" ||
  fail "post-enroll confirm reboots"
pass "Setup Mode enables Secure Boot and handles ASUS post-enroll note"

# 7. Existing sbctl keys (standard and legacy /usr/share/secureboot) skip UEFI Setup Mode step
for layout in "var/lib/sbctl/keys" "usr/share/secureboot/keys"; do
  slug=${layout//\//-}
  root="$test_dir/enable-$slug/root"
  mkdir -p "$root/$layout/PK" "$root/$layout/KEK"
  : >"$root/$layout/PK/PK.key"
  : >"$root/$layout/KEK/KEK.key"
  write_efivar "$root" SecureBoot 0
  write_efivar "$root" SetupMode 0
  out=$(run_case "enable-$slug" FAKE_CONFIRM_ANSWERS=yes,no)
  grep -q "Existing sbctl keys" <<<"$out" ||
    fail "User Mode with sbctl keys ($layout) notes append behavior"
  grep -qx "omarchy-boot-secure enable --yes" "$test_dir/enable-$slug.calls" ||
    fail "User Mode with sbctl keys ($layout) proceeds directly to enable"
done
pass "Existing sbctl keys (standard and legacy) proceed directly to enable"

# 8. Active status screen renders cleanly
root="$test_dir/active/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case active FAKE_STATUS_MODE=pass FAKE_CHOOSE=Done)
grep -q "Secure Boot is active" <<<"$out" || fail "active state shows active headline"
grep -q "Ready for Easy Anti-Cheat and Fortnite." <<<"$out" || fail "active state shows EAC subtitle"
pass "Active Secure Boot status renders cleanly"

# 9. Configured but SecureBoot=0 with CA enrolled offers UEFI reboot; wiped CA shows needs attention
root="$test_dir/enrolled-off/root"
mkdir -p "$root/var/lib/omarchy/boot" "$root/sys/class/dmi/id"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
echo "ASUSTeK COMPUTER INC." >"$root/sys/class/dmi/id/board_vendor"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case enrolled-off FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Reboot into UEFI settings")
grep -q "Keys are enrolled — turn Secure Boot on in UEFI settings" <<<"$out" ||
  fail "enrolled-but-off state explains firmware toggle"
grep -q "Windows UEFI Mode" <<<"$out" || fail "ASUS note shown when SecureBoot=0"
grep -qx "omarchy-system firmware" "$test_dir/enrolled-off.calls" ||
  fail "Reboot into UEFI settings triggers omarchy-system firmware"

root="$test_dir/wiped-keys/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case wiped-keys FAKE_STATUS_MODE=wiped FAKE_CHOOSE=Done)
grep -q "Secure Boot needs attention" <<<"$out" ||
  fail "wiped keys must show needs attention instead of Keys are enrolled"
! grep -q "Keys are enrolled" <<<"$out" ||
  fail "wiped keys must not claim keys are enrolled"
grep -q "1 of 3 checks passed" <<<"$out" ||
  fail "wiped keys prints pass count"
pass "Enrolled-but-off offers UEFI reboot while wiped keys show needs attention"

# 10. Attention branch (SecureBoot=1 with failing check) and fatal status error propagation
root="$test_dir/attention/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case attention FAKE_STATUS_MODE=attention FAKE_CHOOSE=Done)
grep -q "Secure Boot needs attention" <<<"$out" || fail "attention state shows headline"
grep -q "IOMMU" <<<"$out" || fail "attention state prints failing check verbatim"
grep -q "2 of 3 checks passed" <<<"$out" || fail "attention state prints pass count"

root="$test_dir/status-err/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
rc=0
out=$(run_case status-err FAKE_STATUS_MODE=error 2>&1) || rc=$?
(( rc == 2 )) || fail "status command failure must propagate exit code (got $rc)"
grep -q "failed to read store" <<<"$out" || fail "status error output is preserved"

root="$test_dir/sudo-err/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
if run_case sudo-err FAKE_SUDO_FAIL=1 >/dev/null 2>&1; then
  fail "sudo -v failure must exit non-zero"
fi
pass "Attention diagnostics and fatal status/sudo errors propagate cleanly"

# 11. Pending same-boot reboot after enrollment prompts to reboot
root="$test_dir/pending-reboot/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
echo "boot-id-1" >"$root/var/lib/omarchy/boot/.secure-boot-pending-reboot"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case pending-reboot FAKE_STATUS_MODE=sb-off FAKE_CONFIRM_ANSWERS=yes)
grep -q "Reboot to activate Secure Boot" <<<"$out" ||
  fail "same-boot pending reboot instructs user to reboot first"
grep -qx "omarchy-system reboot" "$test_dir/pending-reboot.calls" ||
  fail "same-boot pending reboot triggers omarchy-system reboot"
pass "Same-boot pending reboot guides user to reboot"

# 12. Disable while SecureBoot=1 directs user to UEFI first; SecureBoot=0 runs disable --yes
root="$test_dir/disable-sbon/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case disable-sbon FAKE_STATUS_MODE=pass FAKE_CHOOSE="Turn off Secure Boot" FAKE_CONFIRM_ANSWERS=yes)
grep -q "Set Secure Boot to Disabled in UEFI settings" <<<"$out" ||
  fail "disable while SecureBoot=1 explains UEFI step"
! grep -q "omarchy-boot-secure disable" "$test_dir/disable-sbon.calls" ||
  fail "disable while SecureBoot=1 must not call omarchy-boot-secure disable"
grep -qx "omarchy-system firmware" "$test_dir/disable-sbon.calls" ||
  fail "disable while SecureBoot=1 offers firmware reboot"

root="$test_dir/disable-sboff/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case disable-sboff FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Turn off Secure Boot" FAKE_CONFIRM_ANSWERS=yes FAKE_WINDOWS_EFIBOOT=1)
grep -q "manage-bde -protectors -disable C: -RebootCount 0" <<<"$out" ||
  fail "disable with Windows warns about BitLocker"
grep -qx "omarchy-boot-secure disable --yes" "$test_dir/disable-sboff.calls" ||
  fail "disable while SecureBoot=0 calls omarchy-boot-secure disable --yes"
pass "Disable respects firmware SecureBoot state"

# 13. Cancel propagates 130 while non-130 gum choose error is not masked as cancel
root="$test_dir/cancel/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
rc=0
run_case cancel FAKE_STATUS_MODE=pass FAKE_CHOOSE=__CANCEL__ >/dev/null || rc=$?
(( rc == 130 )) || fail "cancelling menu must exit 130 (got $rc)"

root="$test_dir/choose-err/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
rc=0
run_case choose-err FAKE_STATUS_MODE=pass FAKE_CHOOSE=__ERROR__ >/dev/null || rc=$?
(( rc == 1 )) || fail "non-130 gum choose error must not be masked as 130 (got $rc)"

rc=0
run_case confirm-cancel FAKE_BACKEND=systemd-boot FAKE_CONFIRM_ANSWERS=cancel >/dev/null || rc=$?
(( rc == 130 )) || fail "cancelling confirm must exit 130 (got $rc)"
pass "Cancel propagates 130 and choose errors stay non-130"
