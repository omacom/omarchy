#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(dirname "$0")/base-test.sh"

unset OMARCHY_PRESENTATION

SCRIPT="${ROOT:?}/bin/omarchy-security-secure-boot"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

stub_bin="$test_dir/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
printf '%s\n' "${FAKE_BACKEND:-systemd-boot}"
STUB

cat >"$stub_bin/omarchy-hw-aarch64" <<'STUB'
#!/bin/bash
[[ ${FAKE_AARCH64:-0} == "1" ]]
STUB

cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
printf 'pacman %s\n' "$*" >>"${CALL_LOG:?}"
root="${OMARCHY_SECURE_BOOT_TEST_ROOT:?}"
state_file="$root/.fake-efi-signed-built"
efi_installed() {
  [[ -f $state_file || ${FAKE_EFI_SIGNED_INSTALLED:-0} == "1" ]]
}
efi_installed_built() {
  if [[ -f $state_file ]]; then
    cat "$state_file"
  else
    printf '%s\n' "${FAKE_EFI_SIGNED_INSTALLED_BUILT_FOR:-${FAKE_KERNEL_VER-7.3.6-32}}"
  fi
}
install_efi_signed() {
  [[ ${FAKE_EFI_SIGNED_INSTALL_FAIL:-0} == "1" ]] && exit 1
  local built="${FAKE_EFI_SIGNED_INSTALLED_AFTER:-${FAKE_EFI_SIGNED_REPO_BUILT_FOR:-${FAKE_KERNEL_VER-7.3.6-32}}}"
  printf '%s\n' "$built" >"$state_file"
  if [[ ${FAKE_EFI_SIGNED_OMIT_FILE:-0} != "1" ]]; then
    mkdir -p "$root/usr/lib/modules/${built}-omarchy"
    printf 'signed-%s\n' "$built" >"$root/usr/lib/modules/${built}-omarchy/vmlinuz.efi.signed"
    if [[ ${FAKE_HOOK_IMPORTS_SIGNED:-1} == "1" ]]; then
      mkdir -p "$root/var/lib/omarchy/boot/current/linux-omarchy"
      cp "$root/usr/lib/modules/${built}-omarchy/vmlinuz.efi.signed" "$root/var/lib/omarchy/boot/current/linux-omarchy/vmlinuz.efi.signed"
    fi
  fi
}
case "${1:-}" in
  -Q)
    case "${2:-}" in
      linux-omarchy)
        [[ -n ${FAKE_KERNEL_VER-7.3.6-32} ]] || exit 1
        printf 'linux-omarchy %s\n' "${FAKE_KERNEL_VER-7.3.6-32}"
        ;;
      linux-omarchy-efi-signed)
        efi_installed || exit 1
        printf 'linux-omarchy-efi-signed 7.3-6\n'
        ;;
      *) exit 1 ;;
    esac
    ;;
  -Ql)
    if [[ ${2:-} == "linux-omarchy" && -n ${FAKE_KERNEL_VER-7.3.6-32} ]]; then
      kver="${FAKE_KERNEL_VER-7.3.6-32}-omarchy"
      printf 'linux-omarchy /usr/lib/modules/%s/vmlinuz\n' "$kver"
    else
      exit 1
    fi
    ;;
  -Qi)
    if [[ ${2:-} == "linux-omarchy-efi-signed" ]] && efi_installed; then
      built=$(efi_installed_built)
      printf 'Name            : linux-omarchy-efi-signed\n'
      printf 'Description     : Omarchy-signed aarch64 EFI kernel image (built from linux-omarchy %s, linux-omarchy-dtbs 7.3-110)\n' "$built"
      printf 'Depends On      : linux-omarchy>=%s\n' "$built"
    else
      exit 1
    fi
    ;;
  -Si)
    if [[ ${2:-} == "linux-omarchy-efi-signed" && ${FAKE_EFI_SIGNED_AVAILABLE:-0} == "1" ]]; then
      built="${FAKE_EFI_SIGNED_REPO_BUILT_FOR:-${FAKE_KERNEL_VER-7.3.6-32}}"
      printf 'Name            : linux-omarchy-efi-signed\n'
      printf 'Description     : Omarchy-signed aarch64 EFI kernel image (built from linux-omarchy %s, linux-omarchy-dtbs 7.3-110)\n' "$built"
      printf 'Depends On      : linux-omarchy>=%s\n' "$built"
    else
      exit 1
    fi
    ;;
  -Qq)
    [[ -n ${FAKE_PACMAN_QQ:-} ]] && printf '%s\n' "$FAKE_PACMAN_QQ"
    exit 0
    ;;
  -S)
    if [[ " $* " == *" linux-omarchy-efi-signed "* ]]; then
      install_efi_signed
    fi
    exit 0
    ;;
esac
STUB

cat >"$stub_bin/omarchy-pkg-add" <<'STUB'
#!/bin/bash
printf 'omarchy-pkg-add %s\n' "$*" >>"${CALL_LOG:?}"
if [[ " $* " == *" linux-omarchy-efi-signed "* ]]; then
  [[ ${FAKE_EFI_SIGNED_INSTALL_FAIL:-0} == "1" ]] && exit 1
  root="${OMARCHY_SECURE_BOOT_TEST_ROOT:?}"
  built="${FAKE_EFI_SIGNED_INSTALLED_AFTER:-${FAKE_EFI_SIGNED_REPO_BUILT_FOR:-${FAKE_KERNEL_VER-7.3.6-32}}}"
  printf '%s\n' "$built" >"$root/.fake-efi-signed-built"
  if [[ ${FAKE_EFI_SIGNED_OMIT_FILE:-0} != "1" ]]; then
    mkdir -p "$root/usr/lib/modules/${built}-omarchy"
    printf 'signed-%s\n' "$built" >"$root/usr/lib/modules/${built}-omarchy/vmlinuz.efi.signed"
    if [[ ${FAKE_HOOK_IMPORTS_SIGNED:-1} == "1" ]]; then
      mkdir -p "$root/var/lib/omarchy/boot/current/linux-omarchy"
      cp "$root/usr/lib/modules/${built}-omarchy/vmlinuz.efi.signed" "$root/var/lib/omarchy/boot/current/linux-omarchy/vmlinuz.efi.signed"
    fi
  fi
fi
STUB

cat >"$stub_bin/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
if (( $# )); then
  printf 'omarchy-boot-rebuild %s\n' "$*" >>"${CALL_LOG:?}"
else
  printf 'omarchy-boot-rebuild\n' >>"${CALL_LOG:?}"
fi
root="${OMARCHY_SECURE_BOOT_TEST_ROOT:?}"
kver="${FAKE_KERNEL_VER-7.3.6-32}-omarchy"
if [[ -s "$root/usr/lib/modules/$kver/vmlinuz.efi.signed" ]]; then
  mkdir -p "$root/var/lib/omarchy/boot/current/linux-omarchy"
  cp "$root/usr/lib/modules/$kver/vmlinuz.efi.signed" "$root/var/lib/omarchy/boot/current/linux-omarchy/vmlinuz.efi.signed"
fi
STUB

cat >"$stub_bin/omarchy-boot-switch" <<'STUB'
#!/bin/bash
printf 'omarchy-boot-switch %s\n' "$*" >>"${CALL_LOG:?}"
if [[ ${1:-} == "--check" && ${FAKE_SWITCH_CHECK_FAIL:-0} == "1" ]]; then
  echo "This machine can't move to systemd-boot yet:"
  exit 1
fi
STUB

cat >"$stub_bin/omarchy-system" <<'STUB'
#!/bin/bash
printf 'omarchy-system %s\n' "$*" >>"${CALL_LOG:?}"
STUB

cat >"$stub_bin/omarchy-provision-next-boot" <<'STUB'
#!/bin/bash
printf 'omarchy-provision-next-boot %s\n' "$*" >>"${CALL_LOG:?}"
STUB

cat >"$stub_bin/omarchy-show-logo" <<'STUB'
#!/bin/bash
printf 'omarchy-show-logo\n' >>"${CALL_LOG:?}"
STUB

# omarchy-boot-confirm: still running for as many checks as FAKE_CONFIRM_BUSY
# holds, after which it has finished the switch. A restart finishes it too
# when FAKE_RESTART_FINISHES is set.
cat >"$stub_bin/systemctl" <<'STUB'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"${CALL_LOG:?}"
state=${OMARCHY_SECURE_BOOT_TEST_ROOT:?}/var/lib/omarchy/boot/state
case $1 in
show)
  [[ -n ${FAKE_CONFIRM_BUSY:-} ]] || exit 0
  left=$(<"$FAKE_CONFIRM_BUSY")
  if (( left > 0 )); then
    echo $(( left - 1 )) >"$FAKE_CONFIRM_BUSY"
    echo activating
  else
    echo "phase=active" >"$state"
  fi
  ;;
restart)
  if [[ -n ${FAKE_RESTART_FINISHES:-} ]]; then
    echo "phase=active" >"$state"
  fi
  ;;
esac
STUB

cat >"$stub_bin/efibootmgr" <<'STUB'
#!/bin/bash
if [[ ${FAKE_WINDOWS_EFIBOOT:-0} == "1" ]]; then
  echo 'Boot0001* Windows Boot Manager	HD(1,GPT,0EF67B06-AA10-4244-8F36-F9EA6BC51D10,0x800,0x82000)/\EFI\Microsoft\Boot\bootmgfw.efi'
  # Emit enough lines to catch grep -q SIGPIPE under pipefail
  for i in $(seq 2 800); do
    printf 'Boot%04d* Extra Boot Entry %d with padding text to fill pipe buffer\n' "$i" "$i"
  done
elif [[ ${FAKE_WINDOWS_EFIBOOT:-0} == "placeholder" ]]; then
  echo 'Boot0001* Windows Boot Manager	VenHw(99e275e7-75a0-4b37-a2e6-c5385e6c00cb)57494e444f5753'
  echo 'Boot0002* Windows Boot Manager	HD(1,GPT,11111111-2222-3333-4444-555555555555,0x800,0x82000)/\EFI\Microsoft\Boot\bootmgfw.efi'
else
  echo "Boot0001* Omarchy Boot"
fi
STUB

cat >"$stub_bin/omarchy-boot-sync" <<'STUB'
#!/bin/bash
printf 'omarchy-boot-sync %s\n' "$*" >>"${CALL_LOG:?}"
if [[ ${1:-} == "preferred" ]]; then
  printf '%s\n' "${FAKE_PREFERRED_KERNEL:-linux-omarchy}"
fi
STUB

cat >"$stub_bin/sbctl" <<'STUB'
#!/bin/bash
printf 'sbctl %s\n' "$*" >>"${CALL_LOG:?}"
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
    if [[ -n ${FAKE_CHECK_SBCTL_MODE:-} ]]; then
      check_count_file="${OMARCHY_SECURE_BOOT_TEST_ROOT:?}/.fake-check-calls"
      check_calls=0
      [[ -f $check_count_file ]] && check_calls=$(<"$check_count_file")
      echo $(( check_calls + 1 )) >"$check_count_file"
      if (( check_calls == 0 )); then
        echo "Omarchy Secure Boot cannot be enabled on this machine:" >&2
        case "$FAKE_CHECK_SBCTL_MODE" in
          kernel)
            echo "  - Stored kernel image has an extra signature (likely re-signed by sbctl): /var/lib/omarchy/boot/images/abc/vmlinuz. Run 'sudo omarchy-boot-secure guard-sbctl', untrack it from sbctl if tracked, reinstall linux-omarchy, and run omarchy-boot-rebuild." >&2
            ;;
          loader)
            echo "  - Signed systemd-boot loader has an extra signature (likely re-signed by sbctl): /usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed. Untrack it from sbctl and reinstall systemd-boot-omarchy-signed." >&2
            ;;
          both)
            echo "  - Stored kernel image has an extra signature (likely re-signed by sbctl): /var/lib/omarchy/boot/images/abc/vmlinuz. Run 'sudo omarchy-boot-secure guard-sbctl', untrack it from sbctl if tracked, reinstall linux-omarchy, and run omarchy-boot-rebuild." >&2
            echo "  - Signed systemd-boot loader has an extra signature (likely re-signed by sbctl): /usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed. Untrack it from sbctl and reinstall systemd-boot-omarchy-signed." >&2
            ;;
          aarch64)
            echo "  - Stored kernel image has an extra signature (likely re-signed by sbctl): /var/lib/omarchy/boot/images/abc/vmlinuz.efi.signed. Untrack it from sbctl, reinstall linux-omarchy-efi-signed, and run omarchy-boot-rebuild." >&2
            ;;
          mixed)
            echo "  - No TPM 2.0 device found (/dev/tpmrm0)." >&2
            echo "  - Stored kernel image has an extra signature (likely re-signed by sbctl): /var/lib/omarchy/boot/images/abc/vmlinuz. Run 'sudo omarchy-boot-secure guard-sbctl', untrack it from sbctl if tracked, reinstall linux-omarchy, and run omarchy-boot-rebuild." >&2
            ;;
        esac
        exit 1
      fi
    fi
    ;;
  --check-hardware)
    if [[ ${FAKE_HW_CHECK_UNSUPPORTED:-0} == "1" ]]; then
      echo "Usage: omarchy-boot-secure --check | enable [--yes] | disable [--yes] [--force] | guard-sbctl | status | --version" >&2
      exit 2
    fi
    if [[ ${FAKE_HW_CHECK_FAIL:-0} == "1" ]]; then
      echo "Omarchy Secure Boot cannot be enabled on this machine:" >&2
      printf "  - %s\n" "${FAKE_HW_CHECK_MSG:-No TPM 2.0 device found (/dev/tpmrm0).}" >&2
      exit 1
    fi
    ;;
  status)
    case "${FAKE_STATUS_MODE:-not-enrolled}" in
      not-enrolled)
        echo "FAIL  omarchy config         secure_boot=off"
        echo "FAIL  firmware secure boot   SecureBoot=0 SetupMode=0"
        echo "FAIL  omarchy CA in db       not enrolled"
        if [[ ${FAKE_SBCTL_TRACK_ERR:-0} == "1" ]]; then
          echo "FAIL  sbctl tracking         parse /var/lib/sbctl/files.json: invalid JSON"
        elif [[ -n ${FAKE_SBCTL_TRACKED:-} ]]; then
          echo "FAIL  sbctl tracking         tracked by sbctl (untrack with sbctl remove-file or re-run omarchy-boot-secure enable --yes): $FAKE_SBCTL_TRACKED"
        else
          echo "PASS  sbctl tracking         none of Omarchy's Secure Boot binaries are tracked by sbctl"
        fi
        exit 1
        ;;
      ca-enrolled)
        echo "FAIL  omarchy config         secure_boot=off"
        echo "FAIL  firmware secure boot   SecureBoot=0 SetupMode=0"
        echo "PASS  omarchy CA in db       SHA-256 9f3c1e74..."
        exit 1
        ;;
      pass)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "PASS  firmware secure boot   SecureBoot=1 SetupMode=0"
        echo "PASS  omarchy CA in db       SHA-256 9f3c1e74..."
        echo "PASS  ESP loader             /boot/EFI/systemd/systemd-bootx64.efi"
        echo "PASS  ESP kernel             /boot/omarchy-a1b2c3d4/live/vmlinuz"
        exit 0
        ;;
      sb-off)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "FAIL  firmware secure boot   SecureBoot=0 SetupMode=0"
        echo "PASS  omarchy CA in db       SHA-256 9f3c1e74..."
        echo "PASS  ESP loader             /boot/EFI/systemd/systemd-bootx64.efi"
        echo "PASS  ESP kernel             /boot/omarchy-a1b2c3d4/live/vmlinuz"
        exit 1
        ;;
      sb-off-unsigned)
        echo "PASS  omarchy config         secure_boot=enabled"
        echo "FAIL  firmware secure boot   SecureBoot=0 SetupMode=0"
        echo "PASS  omarchy CA in db       SHA-256 9f3c1e74..."
        echo "PASS  ESP loader             /boot/EFI/systemd/systemd-bootx64.efi"
        echo "FAIL  ESP kernel             /boot/omarchy-a1b2c3d4/live/vmlinuz"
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
    if [[ ${FAKE_ENABLE_SETUP_MODE_FAIL:-0} == "1" ]]; then
      echo "omarchy-boot-secure: firmware is still in Setup Mode after sbctl enroll-keys; PK enrollment did not complete" >&2
      exit 1
    fi
    echo "Omarchy Secure Boot is configured."
    ;;
  disable)
    echo "Omarchy Secure Boot entries removed."
    ;;
  guard-sbctl)
    if [[ ${FAKE_GUARD_SBCTL_FAIL:-0} == "1" ]]; then
      echo "omarchy-boot-secure: refusing to overwrite custom /etc/initcpio/post/sbctl (missing \"# omarchy-boot-secure managed sbctl post hook\" marker)" >&2
      exit 1
    fi
    echo "Installed /etc/initcpio/post/sbctl to keep sbctl from re-signing Omarchy kernels."
    ;;
esac
STUB

cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "-n" && ${2:-} == "true" ]]; then
  [[ ${FAKE_SUDO_CACHED:-0} == "1" ]] && exit 0
  exit 1
fi
printf 'sudo %s\n' "$*" >>"${CALL_LOG:?}"
if [[ ${1:-} == "-v" ]]; then
  [[ -n ${FAKE_SUDO_RC:-} ]] && exit "$FAKE_SUDO_RC"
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

write_pk() {
  local root=$1
  local dir="$root/sys/firmware/efi/efivars"
  mkdir -p "$dir"
  printf 'PK' >"$dir/PK-8be4df61-93ca-11d2-aa0d-00e098032b8c"
}

run_case() {
  local name=$1
  shift
  local root="$test_dir/$name/root"
  mkdir -p "$root/var/lib/omarchy/boot" "$root/sys/class/dmi/id" "$root/proc/sys/kernel/random" "$root/dev/disk/by-partuuid"
  : >"$root/dev/disk/by-partuuid/0ef67b06-aa10-4244-8f36-f9ea6bc51d10"
  echo "boot-id-1" >"$root/proc/sys/kernel/random/boot_id"
  : >"$test_dir/$name.calls"
  rm -f "$test_dir/$name.idx"

  OMARCHY_SECURE_BOOT_TEST_ROOT="$root" \
    OMARCHY_SYS_ROOT="$root/sys" \
    CALL_LOG="$test_dir/$name.calls" \
    GUM_CONFIRM_IDX_FILE="$test_dir/$name.idx" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    env "$@" bash "$SCRIPT"
}

# 1. Limine moves to systemd-boot as step 1; the switch itself queues the reopen
out=$(run_case limine FAKE_BACKEND=limine FAKE_CONFIRM_ANSWERS=yes,yes)
grep -q "Step 1 of 3" <<<"$out" || fail "Limine state introduces step 1"
grep -q "can't be undone" <<<"$out" || fail "step 1 warns the switch is one-way"
diff <(grep -E '^omarchy-(boot-switch|provision-next-boot|system) ' "$test_dir/limine.calls") - <<'EOF' ||
omarchy-boot-switch --check
omarchy-boot-switch --yes
omarchy-system reboot
EOF
  fail "Limine state checks, switches and reboots, in that order"
grep -qx "omarchy-boot-secure --check-hardware" "$test_dir/limine.calls" ||
  fail "Limine state checks hardware eligibility via omarchy-boot-secure --check-hardware before switching"
! grep -q "^sudo " "$test_dir/limine.calls" ||
  fail "x86 Limine pre-switch hardware check does not require sudo" "$(cat "$test_dir/limine.calls")"
! grep -qE "^omarchy-boot-secure (--check$|enable|disable|status)" "$test_dir/limine.calls" ||
  fail "Limine state must not touch Secure Boot beyond --check-hardware before the switch"

run_case limine-declined FAKE_BACKEND=limine FAKE_CONFIRM_ANSWERS=no >/dev/null
! grep -qE "omarchy-boot-switch --yes|omarchy-provision-next-boot" "$test_dir/limine-declined.calls" ||
  fail "declining the switch changes nothing and does not reopen the setup"

if run_case limine-blocked FAKE_BACKEND=limine FAKE_SWITCH_CHECK_FAIL=1 >/dev/null; then
  fail "a failed switch check exits non-zero"
fi
! grep -qE "gum confirm|omarchy-boot-switch --yes|omarchy-provision-next-boot" "$test_dir/limine-blocked.calls" ||
  fail "a failed switch check stops before asking"
pass "Limine moves to systemd-boot as step 1"

# 2. Switch mid-flight (trial on limine AND the trial boot on systemd-boot) prompts reboot; missing state delegates to --check
root="$test_dir/trial-limine/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "phase=trial" >"$root/var/lib/omarchy/boot/state"
out=$(run_case trial-limine FAKE_BACKEND=limine FAKE_CONFIRM_ANSWERS=yes)
grep -q "Reboot to start the systemd-boot trial" <<<"$out" ||
  fail "trial phase while still on limine offers reboot instead of restarting switch"
! grep -q "omarchy-boot-switch" "$test_dir/trial-limine.calls" ||
  fail "trial phase must not re-run the switch"
grep -qx "omarchy-system reboot" "$test_dir/trial-limine.calls" ||
  fail "trial phase triggers reboot on confirm"

root="$test_dir/promoted/root"
mkdir -p "$root/var/lib/omarchy/boot"
printf 'phase=promoted\ntrial_boot_id=boot-id-1\n' >"$root/var/lib/omarchy/boot/state"
out=$(run_case promoted FAKE_BACKEND=systemd-boot FAKE_CONFIRM_ANSWERS=yes)
grep -q "Reboot once more to finish the switch" <<<"$out" ||
  fail "the trial boot instructs user to reboot once more"
grep -qx "omarchy-provision-next-boot add omarchy-setup-security-secure-boot-resume" "$test_dir/promoted.calls" ||
  fail "the trial boot queues the setup to reopen"
grep -qx "omarchy-system reboot" "$test_dir/promoted.calls" ||
  fail "the trial boot triggers reboot on confirm"

if out=$(run_case missing-state FAKE_BACKEND=systemd-boot FAKE_CHECK_FAIL=1 2>&1); then
  fail "missing boot state must fall through to --check failure"
fi
! grep -q "Bootloader switch in progress" <<<"$out" ||
  fail "missing boot state must not claim a switch is in progress"
grep -qx "omarchy-boot-secure --check" "$test_dir/missing-state.calls" ||
  fail "missing boot state delegates diagnosis to omarchy-boot-secure --check"
pass "Mid-flight trial/promoted switches prompt reboot and missing state delegates to --check"

# 2b. The boot after the trial finishes the switch while the setup is already
# open: it waits instead of offering the reboot that would cut the finish short.
root="$test_dir/finishing/root"
mkdir -p "$root/var/lib/omarchy/boot"
printf 'phase=promoted\ntrial_boot_id=boot-id-0\n' >"$root/var/lib/omarchy/boot/state"
echo 2 >"$test_dir/busy"
out=$(run_case finishing FAKE_CONFIRM_BUSY="$test_dir/busy" FAKE_CHECK_FAIL=1 2>&1) || true
grep -q "Don't restart until it's done" <<<"$out" || fail "the setup says it is waiting for the finish"
! grep -q "Reboot now" "$test_dir/finishing.calls" || fail "no reboot is offered while the switch finishes"
! grep -q "failed" <<<"$out" || fail "a finish that completes while waiting is not reported as failed" "$out"

# A finish that failed says why and retries in place; it never asks for another reboot.
root="$test_dir/finish-failed/root"
mkdir -p "$root/var/lib/omarchy/boot"
printf 'phase=promoted\ntrial_boot_id=boot-id-0\nfinal_step=packages-started\nnotice_key=finishInstallFailed\nnotice_boot=boot-id-1\n' >"$root/var/lib/omarchy/boot/state"
mkdir -p "$root/var/lib/pacman"
: >"$root/var/lib/pacman/db.lck"
out=$(run_case finish-failed FAKE_CONFIRM_ANSWERS=yes FAKE_RESTART_FINISHES=1 FAKE_CHECK_FAIL=1 2>&1) || true
grep -q "Installing omarchy-boot-systemd failed" <<<"$out" || fail "a failed finish says what failed" "$out"
grep -q "sudo rm /var/lib/pacman/db.lck" <<<"$out" || fail "a pacman lock left behind is pointed out, for the user to remove" "$out"
! grep -q "omarchy-provision-next-boot" "$test_dir/finish-failed.calls" ||
  fail "a retry that finishes the switch leaves nothing queued for it"
! grep -qE "Reboot now|omarchy-system" "$test_dir/finish-failed.calls" || fail "a failed finish must not offer another reboot"
grep -qx "omarchy-boot-switch --apply" "$test_dir/finish-failed.calls" &&
  grep -qx "systemctl restart omarchy-boot-confirm.service" "$test_dir/finish-failed.calls" ||
  fail "retrying a failed finish refetches the package and runs the confirm again" "$(cat "$test_dir/finish-failed.calls")"
grep -qx "omarchy-boot-secure --check" "$test_dir/finish-failed.calls" ||
  fail "a retry that finishes the switch carries on with the Secure Boot setup"

# A notice an earlier boot left is not this boot's: a stale finishInterrupted
# must not bring the reboot offer back.
root="$test_dir/stale-notice/root"
mkdir -p "$root/var/lib/omarchy/boot"
printf 'phase=promoted\ntrial_boot_id=boot-id-0\nfinal_step=packages\nnotice_key=finishInterrupted\nnotice_boot=boot-id-0\n' >"$root/var/lib/omarchy/boot/state"
out=$(run_case stale-notice FAKE_CONFIRM_ANSWERS=no 2>&1) || true
grep -q "This boot didn't finish it" <<<"$out" || fail "an earlier boot's notice is not given as this boot's reason" "$out"
! grep -q "Reboot now" "$test_dir/stale-notice.calls" || fail "an earlier boot's interrupted finish must not offer a reboot"
grep -qx "omarchy-provision-next-boot add omarchy-setup-security-secure-boot-resume" "$test_dir/stale-notice.calls" ||
  fail "a declined retry keeps the setup queued for the next login"

# A trial that fell back to Limine says so, then offers the switch again.
root="$test_dir/trial-failed/root"
mkdir -p "$root/var/lib/omarchy/boot"
printf 'phase=trial-failed\nnotice_key=trialFailed\n' >"$root/var/lib/omarchy/boot/state"
out=$(OMARCHY_PRESENTATION=1 run_case trial-failed FAKE_BACKEND=limine FAKE_CONFIRM_ANSWERS=no)
grep -q "omarchy-boot-switch revert to clean up" <<<"$out" && grep -q "Step 1 of 3" <<<"$out" ||
  fail "declining a trial retry keeps its cleanup instructions visible" "$out"
pass "The setup waits for the finish, reports a failed one and retries it without a reboot"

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
out=$(OMARCHY_PRESENTATION=1 run_case win-block FAKE_WINDOWS_EFIBOOT=1 FAKE_CONFIRM_ANSWERS=no)
grep -q "manage-bde -protectors -disable C: -RebootCount 0" <<<"$out" ||
  fail "Windows efibootmgr output triggers BitLocker warning without SIGPIPE loss"
! grep -q "omarchy-system firmware" "$test_dir/win-block.calls" ||
  fail "declining BitLocker confirmation must not reboot to firmware"

root="$test_dir/win-stale/root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case win-stale FAKE_WINDOWS_EFIBOOT=placeholder FAKE_CONFIRM_ANSWERS=no)
! grep -q "BitLocker" <<<"$out" ||
  fail "firmware placeholder and removed-drive Windows entries must not count as Windows"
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
grep -qx "omarchy-provision-next-boot add omarchy-setup-security-secure-boot-resume" "$test_dir/enable-setup.calls" ||
  fail "Setup Mode enable queues the setup to reopen after the reboot"
grep -qx "omarchy-system reboot" "$test_dir/enable-setup.calls" ||
  fail "post-enroll confirm reboots"
pass "Setup Mode enables Secure Boot and handles ASUS post-enroll note"

# 6b. Audit Mode (SetupMode absent, no Platform Key) enrolls without sending the user to UEFI Setup Mode
root="$test_dir/enable-audit/root"
mkdir -p "$root/sys/firmware/efi/efivars"
write_efivar "$root" SecureBoot 0
out=$(run_case enable-audit FAKE_CONFIRM_ANSWERS=yes,yes)
grep -q "Audit Mode" <<<"$out" ||
  fail "Audit Mode is recognised without a SetupMode variable"
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/enable-audit.calls" ||
  fail "Audit Mode enrolls keys without entering UEFI Setup Mode"
grep -qx "omarchy-system reboot" "$test_dir/enable-audit.calls" ||
  fail "Audit Mode enrollment uses a normal reboot to activate Secure Boot"
pass "Audit Mode enrolls keys without a SetupMode variable"

# 6c. Audit enrollment requires Secure Boot to be off and no Platform Key
root="$test_dir/no-audit-with-pk/root"
write_efivar "$root" SecureBoot 0
write_pk "$root"
mkdir -p "$root/var/lib/sbctl/keys/PK" "$root/var/lib/sbctl/keys/KEK"
: >"$root/var/lib/sbctl/keys/PK/PK.key"
: >"$root/var/lib/sbctl/keys/KEK/KEK.key"
out=$(run_case no-audit-with-pk FAKE_CONFIRM_ANSWERS=yes)
grep -q "Enter UEFI Setup Mode" <<<"$out" ||
  fail "a PK with local sbctl keys and no SetupMode still requires clearing firmware keys"
! grep -qx "omarchy-boot-secure enable --yes" "$test_dir/no-audit-with-pk.calls" ||
  fail "local sbctl keys cannot enable the User Mode path without SetupMode"

root="$test_dir/no-audit-enforcing/root"
write_efivar "$root" SecureBoot 1
out=$(run_case no-audit-enforcing FAKE_STATUS_MODE=ca-enrolled FAKE_CONFIRM_ANSWERS=yes)
grep -q "Enter UEFI Setup Mode" <<<"$out" ||
  fail "Secure Boot on with no PK or SetupMode cannot enroll even with the CA present"
! grep -qx "omarchy-boot-secure enable --yes" "$test_dir/no-audit-enforcing.calls" ||
  fail "Audit enrollment must not run while Secure Boot is on"
pass "Audit fallback requires Secure Boot off and no Platform Key"

# 6d. Clearing the firmware keys preserves the choice to re-enroll or turn Secure Boot off
root="$test_dir/reenroll-audit/root"
mkdir -p "$root/var/lib/omarchy/boot"
printf 'secure_boot=enabled\n' >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 0
out=$(run_case reenroll-audit FAKE_CHOOSE="Re-enroll Secure Boot keys" FAKE_STATUS_MODE=ca-enrolled FAKE_CONFIRM_ANSWERS=yes,no)
grep -q "Audit Mode" <<<"$out" ||
  fail "re-enrollment with no PK must report Audit Mode when the CA is already present"
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/reenroll-audit.calls" ||
  fail "choosing re-enrollment with no PK must run enrollment"

run_case reenroll-audit FAKE_CHOOSE="Turn off Secure Boot" FAKE_CHECK_FAIL=1 FAKE_CONFIRM_ANSWERS=yes >/dev/null
grep -qE "^gum choose .*Re-enroll Secure Boot keys.*Turn off Secure Boot" "$test_dir/reenroll-audit.calls" ||
  fail "the missing-key menu must offer both recovery options"
grep -qx "omarchy-boot-secure disable --yes" "$test_dir/reenroll-audit.calls" ||
  fail "turning off Secure Boot must work with cleared keys and failed enable prerequisites"
pass "Enabled state with cleared firmware keys offers enrollment and disable"

# 7. Already-enrolled CA (without local sbctl keys) and existing sbctl keys skip UEFI Setup Mode
root="$test_dir/enable-ca-enrolled/root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case enable-ca-enrolled FAKE_STATUS_MODE=ca-enrolled FAKE_CONFIRM_ANSWERS=yes,yes)
grep -q "already enrolled in firmware" <<<"$out" ||
  fail "already-enrolled CA notes firmware trust without asking to clear keys"
! grep -q "Enter UEFI Setup Mode" <<<"$out" ||
  fail "already-enrolled CA must not send user through UEFI key reset"
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/enable-ca-enrolled.calls" ||
  fail "already-enrolled CA proceeds directly to enable"
grep -q "Reboot into UEFI settings and set Secure Boot to Enabled" <<<"$out" ||
  fail "User Mode re-enable with SecureBoot=0 instructs rebooting into UEFI settings"
grep -qx "omarchy-system firmware" "$test_dir/enable-ca-enrolled.calls" ||
  fail "User Mode re-enable with SecureBoot=0 reboots into UEFI firmware"

root="$test_dir/enable-ca-enrolled-sbon/root"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case enable-ca-enrolled-sbon FAKE_STATUS_MODE=ca-enrolled FAKE_CONFIRM_ANSWERS=yes,yes)
grep -qx "omarchy-system reboot" "$test_dir/enable-ca-enrolled-sbon.calls" ||
  fail "User Mode enable with SecureBoot=1 already on uses a normal reboot"

root="$test_dir/enable-ca-without-setup-mode/root"
write_efivar "$root" SecureBoot 0
write_pk "$root"
out=$(run_case enable-ca-without-setup-mode FAKE_STATUS_MODE=ca-enrolled FAKE_CONFIRM_ANSWERS=yes,no)
grep -q "already enrolled in firmware" <<<"$out" ||
  fail "a present PK and enrolled CA can re-enable with SetupMode missing"
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/enable-ca-without-setup-mode.calls" ||
  fail "missing SetupMode does not block re-enabling with keys already enrolled"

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
pass "Already-enrolled CA and existing sbctl keys proceed directly to enable"

# 8. Active status screen renders cleanly
root="$test_dir/active/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case active FAKE_STATUS_MODE=pass FAKE_CHOOSE=Done)
grep -q "Secure Boot is active" <<<"$out" || fail "active state shows active headline"
grep -q "Ready for Easy Anti-Cheat and Fortnite." <<<"$out" || fail "active state shows EAC subtitle"
pass "Active Secure Boot status renders cleanly"

# 9. Configured but SecureBoot=0 requires CA + ESP loader + ESP kernel PASS before recommending UEFI toggle, and guards BitLocker
root="$test_dir/enrolled-off/root"
mkdir -p "$root/var/lib/omarchy/boot" "$root/sys/class/dmi/id"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
echo "ASUSTeK COMPUTER INC." >"$root/sys/class/dmi/id/board_vendor"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case enrolled-off FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Reboot into UEFI settings")
grep -q "Keys are enrolled — turn Secure Boot on in UEFI settings" <<<"$out" ||
  fail "enrolled-but-off state explains firmware toggle when boot files pass"
grep -q "Windows UEFI Mode" <<<"$out" || fail "ASUS note shown when SecureBoot=0"
grep -qx "omarchy-system firmware" "$test_dir/enrolled-off.calls" ||
  fail "Reboot into UEFI settings triggers omarchy-system firmware"

root="$test_dir/enrolled-off-win/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case enrolled-off-win FAKE_STATUS_MODE=sb-off FAKE_WINDOWS_EFIBOOT=1 FAKE_CHOOSE="Reboot into UEFI settings" FAKE_CONFIRM_ANSWERS=no)
grep -q "manage-bde -protectors -disable C: -RebootCount 0" <<<"$out" ||
  fail "Reboot into UEFI settings on configured-but-off warns about BitLocker"
! grep -q "omarchy-system firmware" "$test_dir/enrolled-off-win.calls" ||
  fail "declining BitLocker confirmation on configured-but-off must not reboot to firmware"

root="$test_dir/enrolled-off-unsigned/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case enrolled-off-unsigned FAKE_STATUS_MODE=sb-off-unsigned FAKE_CHOOSE=Done)
grep -q "Secure Boot needs attention" <<<"$out" ||
  fail "unsigned ESP kernel must show needs attention instead of recommending UEFI toggle"
! grep -q "turn Secure Boot on in UEFI settings" <<<"$out" ||
  fail "unsigned ESP kernel must never recommend enabling Secure Boot in UEFI"

root="$test_dir/wiped-keys/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case wiped-keys FAKE_CHOOSE="Re-enroll Secure Boot keys" FAKE_CONFIRM_ANSWERS=yes,no)
grep -qE "^gum choose .*Re-enroll Secure Boot keys" "$test_dir/wiped-keys.calls" ||
  fail "configured Setup Mode must offer re-enrollment after clearing keys"
grep -q "UEFI Setup Mode is active" <<<"$out" ||
  fail "wiped keys must re-enter Setup Mode enrollment"
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/wiped-keys.calls" ||
  fail "wiped keys must run enrollment again"
pass "Configured-but-off verifies boot files, guards BitLocker, and re-enrolls wiped keys"

# 10. Attention branch (SecureBoot=1 with failing check) and fatal status error propagation
root="$test_dir/attention/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case attention FAKE_STATUS_MODE=attention FAKE_CHOOSE=Done)
grep -q "Secure Boot needs attention" <<<"$out" || fail "attention state shows headline"
grep -q "IOMMU" <<<"$out" || fail "attention state prints failing check verbatim"
grep -q "2 of 3 checks passed" <<<"$out" || fail "attention state prints pass count"

root="$test_dir/status-err/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
rc=0
out=$(run_case status-err FAKE_STATUS_MODE=error 2>&1) || rc=$?
(( rc == 2 )) || fail "status command failure must propagate exit code (got $rc)"
grep -q "failed to read store" <<<"$out" || fail "status error output is preserved"

root="$test_dir/sudo-err/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
if run_case sudo-err FAKE_SUDO_FAIL=1 >/dev/null 2>&1; then
  fail "sudo -v failure must exit non-zero"
fi
pass "Attention diagnostics and fatal status/sudo errors propagate cleanly"

# 11. Pending same-boot reboot after enrollment prompts to reboot
root="$test_dir/pending-reboot/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
echo "boot-id-1" >"$root/var/lib/omarchy/boot/.secure-boot-pending-reboot"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
out=$(run_case pending-reboot FAKE_STATUS_MODE=sb-off FAKE_CONFIRM_ANSWERS=yes)
grep -q "Reboot to activate Secure Boot" <<<"$out" ||
  fail "same-boot pending reboot instructs user to reboot first"
grep -qx "omarchy-system reboot" "$test_dir/pending-reboot.calls" ||
  fail "same-boot pending reboot triggers omarchy-system reboot"

# Firmware that stays in Setup Mode until it restarts still gets the reboot prompt, marker or not
root="$test_dir/pending-setup-mode/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
head -c 64 /dev/zero >"$root/sys/firmware/efi/efivars/PK-8be4df61-93ca-11d2-aa0d-00e098032b8c"
out=$(run_case pending-setup-mode FAKE_STATUS_MODE=sb-off FAKE_CONFIRM_ANSWERS=no)
grep -q "Reboot to activate Secure Boot" <<<"$out" ||
  fail "keys enrolled with Setup Mode still reported instructs user to reboot"

# Enrollment that only fails the Setup Mode readback, with the boot chain in place, is a success
root="$test_dir/enable-setup-mode-lingers/root"
mkdir -p "$root"
write_efivar "$root" SetupMode 1
head -c 64 /dev/zero >"$root/sys/firmware/efi/efivars/PK-8be4df61-93ca-11d2-aa0d-00e098032b8c"
out=$(run_case enable-setup-mode-lingers FAKE_ENABLE_SETUP_MODE_FAIL=1 FAKE_STATUS_MODE=sb-off FAKE_CONFIRM_ANSWERS=yes,no 2>&1) ||
  fail "enrollment with Setup Mode still reported exits cleanly"
grep -q "Secure Boot is configured" <<<"$out" ||
  fail "enrollment with Setup Mode still reported asks for the reboot"
grep -q "did not complete" <<<"$out" &&
  fail "enrollment with Setup Mode still reported hides the readback error"

# The same readback failure without a ready boot chain stays a failure
root="$test_dir/enable-setup-mode-broken/root"
mkdir -p "$root"
write_efivar "$root" SetupMode 1
head -c 64 /dev/zero >"$root/sys/firmware/efi/efivars/PK-8be4df61-93ca-11d2-aa0d-00e098032b8c"
if out=$(run_case enable-setup-mode-broken FAKE_ENABLE_SETUP_MODE_FAIL=1 FAKE_STATUS_MODE=sb-off-unsigned FAKE_CONFIRM_ANSWERS=yes,no 2>&1); then
  fail "failed enrollment without a ready boot chain exits non-zero"
fi
grep -q "did not complete" <<<"$out" ||
  fail "failed enrollment without a ready boot chain shows the error"
pass "Same-boot pending reboot guides user to reboot"

# 12. Disable while SecureBoot=1 directs user to UEFI first; SecureBoot=0 runs disable --yes
root="$test_dir/disable-sbon/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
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
write_pk "$root"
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
write_pk "$root"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
rc=0
run_case cancel FAKE_STATUS_MODE=pass FAKE_CHOOSE=__CANCEL__ >/dev/null || rc=$?
(( rc == 130 )) || fail "cancelling menu must exit 130 (got $rc)"

root="$test_dir/choose-err/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
rc=0
run_case choose-err FAKE_STATUS_MODE=pass FAKE_CHOOSE=__ERROR__ >/dev/null || rc=$?
(( rc == 1 )) || fail "non-130 gum choose error must not be masked as 130 (got $rc)"

rc=0
run_case confirm-cancel FAKE_BACKEND=systemd-boot FAKE_CONFIRM_ANSWERS=cancel >/dev/null || rc=$?
(( rc == 130 )) || fail "cancelling confirm must exit 130 (got $rc)"
pass "Cancel propagates 130 and choose errors stay non-130"

# 14. ARM64 (aarch64) pre-switch guards, opt-in signed kernel install, and active subtitle
setup_aarch64_hw() {
  local root=$1
  mkdir -p "$root/sys/kernel/iommu_groups/0"
}

# Hardware/DKMS failure from omarchy-boot-secure --check-hardware refuses BEFORE switching off Limine
root="$test_dir/arm-hw-fail/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-hw-fail FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_AVAILABLE=0 FAKE_HW_CHECK_FAIL=1 2>&1); then
  fail "aarch64 Limine with failing --check-hardware must exit non-zero"
fi
grep -q "No TPM 2.0 device found" <<<"$out" || fail "aarch64 hardware check preserves omarchy-boot-secure error" "$out"
grep -q "linux-omarchy-efi-signed" <<<"$out" || fail "aarch64 preflight also reports missing signed kernel alongside hardware failure" "$out"
! grep -qE "omarchy-boot-switch|gum confirm" "$test_dir/arm-hw-fail.calls" ||
  fail "aarch64 failing hardware check must stop before switching off Limine"

# Root-only ACPI IORT without iommu_groups authenticates sudo and runs sudo omarchy-boot-secure --check-hardware
root="$test_dir/arm-iort-smmu/root"
mkdir -p "$root/sys/firmware/acpi/tables"
: >"$root/sys/firmware/acpi/tables/IORT"
chmod 000 "$root/sys/firmware/acpi/tables/IORT"
out=$(run_case arm-iort-smmu FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_CONFIRM_ANSWERS=no)
chmod 644 "$root/sys/firmware/acpi/tables/IORT"
grep -q "Step 1 of 3" <<<"$out" || fail "aarch64 root-only ACPI IORT passes preflight via sudo --check-hardware" "$out"
grep -qx "sudo -v" "$test_dir/arm-iort-smmu.calls" ||
  fail "aarch64 root-only ACPI IORT authenticates sudo before calling --check-hardware" "$(cat "$test_dir/arm-iort-smmu.calls")"
grep -qx "sudo omarchy-boot-secure --check-hardware" "$test_dir/arm-iort-smmu.calls" ||
  fail "aarch64 root-only ACPI IORT runs omarchy-boot-secure --check-hardware via sudo" "$(cat "$test_dir/arm-iort-smmu.calls")"

# Populated iommu_groups on aarch64 skips sudo even when IORT is root-only
root="$test_dir/arm-iommu-no-sudo/root"
mkdir -p "$root/sys/kernel/iommu_groups/0" "$root/sys/firmware/acpi/tables"
: >"$root/sys/firmware/acpi/tables/IORT"
chmod 000 "$root/sys/firmware/acpi/tables/IORT"
out=$(run_case arm-iommu-no-sudo FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_CONFIRM_ANSWERS=no)
chmod 644 "$root/sys/firmware/acpi/tables/IORT"
grep -q "Step 1 of 3" <<<"$out" || fail "aarch64 with populated iommu_groups enters step 1" "$out"
! grep -q "^sudo " "$test_dir/arm-iommu-no-sudo.calls" ||
  fail "aarch64 with populated iommu_groups does not require sudo for --check-hardware" "$(cat "$test_dir/arm-iommu-no-sudo.calls")"

# Missing linux-omarchy-efi-signed in configured repos (e.g. rc/stable before promotion) refuses before switching
root="$test_dir/arm-no-repo-pkg/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-no-repo-pkg FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_INSTALLED=0 FAKE_EFI_SIGNED_AVAILABLE=0 2>&1); then
  fail "aarch64 Limine without linux-omarchy-efi-signed in repos must exit non-zero"
fi
grep -q "linux-omarchy-efi-signed" <<<"$out" || fail "aarch64 missing repo package reports clear error" "$out"
! grep -q "omarchy-boot-switch" "$test_dir/arm-no-repo-pkg.calls" ||
  fail "aarch64 missing repo package must not invoke omarchy-boot-switch"

# Stale repo linux-omarchy-efi-signed (built for an older kernel than installed linux-omarchy) refuses before switching
root="$test_dir/arm-stale-repo-pkg/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-stale-repo-pkg FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_KERNEL_VER=7.3.6-33 FAKE_EFI_SIGNED_INSTALLED=0 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_EFI_SIGNED_REPO_BUILT_FOR=7.3.6-32 2>&1); then
  fail "aarch64 Limine with stale repo linux-omarchy-efi-signed must exit non-zero"
fi
grep -q "built for linux-omarchy 7.3.6-32, not installed linux-omarchy 7.3.6-33" <<<"$out" ||
  fail "aarch64 stale repo package reports exact version mismatch" "$out"
! grep -q "omarchy-boot-switch" "$test_dir/arm-stale-repo-pkg.calls" ||
  fail "aarch64 stale repo package must not invoke omarchy-boot-switch"

# Stale installed linux-omarchy-efi-signed (built for an older kernel) refuses before switching when repo also lags
root="$test_dir/arm-stale-installed-pkg/root"
setup_aarch64_hw "$root"
mkdir -p "$root/usr/lib/modules/7.3.6-32-omarchy"
echo "signed" >"$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed"
if out=$(run_case arm-stale-installed-pkg FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_KERNEL_VER=7.3.6-33 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_EFI_SIGNED_INSTALLED_BUILT_FOR=7.3.6-32 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_EFI_SIGNED_REPO_BUILT_FOR=7.3.6-32 2>&1); then
  fail "aarch64 Limine with stale installed linux-omarchy-efi-signed must exit non-zero"
fi
grep -q "built for linux-omarchy 7.3.6-32, not installed linux-omarchy 7.3.6-33" <<<"$out" ||
  fail "aarch64 stale installed package reports exact version mismatch" "$out"
! grep -q "omarchy-boot-switch" "$test_dir/arm-stale-installed-pkg.calls" ||
  fail "aarch64 stale installed package must not invoke omarchy-boot-switch"

# Missing linux-omarchy kernel refuses before switching (Limine) AND prints error cleanly on systemd-boot
root="$test_dir/arm-no-kernel/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-no-kernel FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_KERNEL_VER= FAKE_EFI_SIGNED_AVAILABLE=1 2>&1); then
  fail "aarch64 Limine without linux-omarchy installed must exit non-zero"
fi
grep -q "Installed linux-omarchy kernel not found" <<<"$out" || fail "aarch64 missing linux-omarchy reports clear error" "$out"
! grep -q "omarchy-boot-switch" "$test_dir/arm-no-kernel.calls" ||
  fail "aarch64 missing linux-omarchy must not invoke omarchy-boot-switch"

root="$test_dir/arm-sdboot-no-kernel/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-sdboot-no-kernel FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_KERNEL_VER= FAKE_EFI_SIGNED_AVAILABLE=1 2>&1); then
  fail "aarch64 systemd-boot without linux-omarchy installed must exit non-zero"
fi
grep -q "Installed linux-omarchy kernel not found" <<<"$out" ||
  fail "aarch64 systemd-boot missing linux-omarchy prints clear error instead of silent set -e exit" "$out"
! grep -q "omarchy-pkg-add" "$test_dir/arm-sdboot-no-kernel.calls" ||
  fail "aarch64 systemd-boot missing linux-omarchy must not install linux-omarchy-efi-signed"

# Matching installed linux-omarchy-efi-signed already in boot store skips install prompt and rebuild even when repo lacks it
root="$test_dir/arm-matching-installed/root"
setup_aarch64_hw "$root"
mkdir -p "$root/usr/lib/modules/7.3.6-32-omarchy" "$root/var/lib/omarchy/boot/current/linux-omarchy"
echo "signed" >"$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed"
cp "$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed" "$root/var/lib/omarchy/boot/current/linux-omarchy/vmlinuz.efi.signed"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case arm-matching-installed FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_KERNEL_VER=7.3.6-32 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_EFI_SIGNED_INSTALLED_BUILT_FOR=7.3.6-32 FAKE_EFI_SIGNED_AVAILABLE=0 FAKE_CONFIRM_ANSWERS=yes,no)
! grep -q "Install signed ARM64 kernel" <<<"$out" || fail "matching installed linux-omarchy-efi-signed skips install prompt"
! grep -q "omarchy-pkg-add" "$test_dir/arm-matching-installed.calls" || fail "matching installed linux-omarchy-efi-signed must not call omarchy-pkg-add"
! grep -q "omarchy-boot-rebuild" "$test_dir/arm-matching-installed.calls" || fail "already-imported signed kernel must not run redundant omarchy-boot-rebuild"
grep -qx "omarchy-boot-secure --check" "$test_dir/arm-matching-installed.calls" || fail "matching installed linux-omarchy-efi-signed proceeds straight to --check"

# HP OmniBook Ultra firmware drops the newly enrolled keys on a normal reboot while Secure Boot is off.
mkdir -p "$root/sys/firmware/devicetree/base"
printf 'hp,omnibook-ultra-kg0xxx\0' >"$root/sys/firmware/devicetree/base/compatible"
out=$(run_case arm-matching-installed FAKE_AARCH64=1 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_CONFIRM_ANSWERS=yes,yes)
grep -q "set Secure Boot to Enabled" <<<"$out" || fail "HP OmniBook explains how to enable Secure Boot in UEFI"
diff <(grep -E '^omarchy-(boot-secure enable|provision-next-boot|system) ' "$test_dir/arm-matching-installed.calls") - <<'EOF' ||
omarchy-boot-secure enable --yes
omarchy-provision-next-boot add omarchy-setup-security-secure-boot-resume
omarchy-system firmware
EOF
  fail "HP OmniBook goes straight to UEFI after enrolling keys"

echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
echo "boot-id-1" >"$root/var/lib/omarchy/boot/.secure-boot-pending-reboot"
write_pk "$root"
write_efivar "$root" SetupMode 0
out=$(run_case arm-matching-installed FAKE_AARCH64=1 FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Reboot into UEFI settings")
grep -q "turn Secure Boot on in UEFI settings" <<<"$out" ||
  fail "HP OmniBook sees the UEFI activation screen when setup is reopened before reboot"
grep -qx "omarchy-system firmware" "$test_dir/arm-matching-installed.calls" ||
  fail "HP OmniBook still goes straight to UEFI when setup is reopened before reboot"

# HP OmniBook returning in SetupMode=1 after its first post-clear wipe offers direct re-enrollment into UEFI
rm -f "$root/var/lib/omarchy/boot/.secure-boot-pending-reboot" "$root/sys/firmware/efi/efivars/PK-8be4df61-93ca-11d2-aa0d-00e098032b8c"
write_efivar "$root" SetupMode 1
out=$(run_case arm-matching-installed FAKE_AARCH64=1 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_STATUS_MODE=wiped FAKE_CHOOSE="Re-enroll Secure Boot keys" FAKE_CONFIRM_ANSWERS=yes,yes)
grep -q "Re-enroll keys to finish setup" <<<"$out" ||
  fail "HP OmniBook in SetupMode=1 explains post-clear re-enrollment" "$out"
diff <(grep -E '^omarchy-(boot-secure (--check|enable)|provision-next-boot|system)' "$test_dir/arm-matching-installed.calls") - <<'EOF' ||
omarchy-boot-secure --check
omarchy-boot-secure enable --yes
omarchy-provision-next-boot add omarchy-setup-security-secure-boot-resume
omarchy-system firmware
EOF
  fail "HP OmniBook re-enrolls keys and reboots straight to UEFI from SetupMode=1"

# Matching installed linux-omarchy-efi-signed missing from boot store (e.g. older 90-mkinitcpio-install.hook) rebuilds before --check
root="$test_dir/arm-matching-unimported/root"
setup_aarch64_hw "$root"
mkdir -p "$root/usr/lib/modules/7.3.6-32-omarchy" "$root/var/lib/omarchy/boot/current/linux-omarchy"
echo "signed" >"$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case arm-matching-unimported FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_KERNEL_VER=7.3.6-32 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_EFI_SIGNED_INSTALLED_BUILT_FOR=7.3.6-32 FAKE_EFI_SIGNED_AVAILABLE=0 FAKE_CONFIRM_ANSWERS=yes,no)
diff <(grep -E '^(omarchy-boot-rebuild|omarchy-boot-secure) ' "$test_dir/arm-matching-unimported.calls") - <<'EOF' ||
omarchy-boot-secure --check-hardware
omarchy-boot-rebuild linux-omarchy
omarchy-boot-secure --check
omarchy-boot-secure enable --yes
EOF
  fail "unimported signed kernel runs omarchy-boot-rebuild linux-omarchy before --check"

# Stale installed linux-omarchy-efi-signed on systemd-boot upgrades via pacman -S when matching repo build exists
root="$test_dir/arm-upgrade-efi-signed/root"
setup_aarch64_hw "$root"
mkdir -p "$root/usr/lib/modules/7.3.6-31-omarchy"
echo "signed" >"$root/usr/lib/modules/7.3.6-31-omarchy/vmlinuz.efi.signed"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case arm-upgrade-efi-signed FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_KERNEL_VER=7.3.6-32 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_EFI_SIGNED_INSTALLED_BUILT_FOR=7.3.6-31 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_EFI_SIGNED_REPO_BUILT_FOR=7.3.6-32 FAKE_CONFIRM_ANSWERS=yes,yes,no)
grep -q "Install signed ARM64 kernel" <<<"$out" || fail "stale installed linux-omarchy-efi-signed prompts to install matching build"
grep -qx "pacman -S --noconfirm -- linux-omarchy-efi-signed" "$test_dir/arm-upgrade-efi-signed.calls" ||
  fail "stale installed linux-omarchy-efi-signed upgrades via pacman -S" "$(cat "$test_dir/arm-upgrade-efi-signed.calls")"
grep -qx "omarchy-boot-secure --check" "$test_dir/arm-upgrade-efi-signed.calls" ||
  fail "upgraded linux-omarchy-efi-signed proceeds to --check"

# Eligible Limine aarch64 machine installs matching linux-omarchy-efi-signed BEFORE calling omarchy-boot-switch --yes
root="$test_dir/arm-limine-ok/root"
setup_aarch64_hw "$root"
out=$(run_case arm-limine-ok FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_CONFIRM_ANSWERS=yes,yes)
grep -q "Step 1 of 3" <<<"$out" || fail "eligible aarch64 Limine enters step 1"
diff <(grep -E '^(omarchy-boot-switch|omarchy-pkg-add|omarchy-system) ' "$test_dir/arm-limine-ok.calls") - <<'EOF' ||
omarchy-boot-switch --check
omarchy-pkg-add linux-omarchy-efi-signed
omarchy-boot-switch --yes
omarchy-system reboot
EOF
  fail "eligible aarch64 Limine installs signed kernel before omarchy-boot-switch --yes"

# Eligible Limine aarch64 machine does NOT install linux-omarchy-efi-signed if user declines switch confirmation
root="$test_dir/arm-limine-cancel/root"
setup_aarch64_hw "$root"
out=$(run_case arm-limine-cancel FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_CONFIRM_ANSWERS=no)
! grep -q "omarchy-pkg-add" "$test_dir/arm-limine-cancel.calls" ||
  fail "declined aarch64 Limine switch must not install linux-omarchy-efi-signed"
! grep -q "omarchy-boot-switch --yes" "$test_dir/arm-limine-cancel.calls" ||
  fail "declined aarch64 Limine switch must not call omarchy-boot-switch --yes"

# Eligible Limine aarch64 machine aborts BEFORE omarchy-boot-switch --yes if signed kernel install fails
root="$test_dir/arm-limine-install-fail/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-limine-install-fail FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_EFI_SIGNED_INSTALL_FAIL=1 FAKE_CONFIRM_ANSWERS=yes 2>&1); then
  fail "aarch64 Limine must fail if installing linux-omarchy-efi-signed fails"
fi
! grep -q "omarchy-boot-switch --yes" "$test_dir/arm-limine-install-fail.calls" ||
  fail "failed signed kernel install must not call omarchy-boot-switch --yes"

# Eligible Limine aarch64 machine aborts BEFORE omarchy-boot-switch --yes if installed build doesn't match kernel
root="$test_dir/arm-limine-install-mismatch/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-limine-install-mismatch FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_KERNEL_VER=7.3.6-32 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_EFI_SIGNED_REPO_BUILT_FOR=7.3.6-32 FAKE_EFI_SIGNED_INSTALLED_AFTER=7.3.6-31 FAKE_CONFIRM_ANSWERS=yes 2>&1); then
  fail "aarch64 Limine must fail if installed linux-omarchy-efi-signed does not match kernel"
fi
grep -q "does not match linux-omarchy 7.3.6-32" <<<"$out" ||
  fail "mismatched post-install signed kernel prints clear error" "$out"
! grep -q "omarchy-boot-switch --yes" "$test_dir/arm-limine-install-mismatch.calls" ||
  fail "mismatched post-install signed kernel must not call omarchy-boot-switch --yes"

# systemd-boot aarch64 without linux-omarchy-efi-signed installed checks hardware first, then installs it
root="$test_dir/arm-install-efi-signed/root"
setup_aarch64_hw "$root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case arm-install-efi-signed FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_EFI_SIGNED_INSTALLED=0 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_CONFIRM_ANSWERS=yes,yes,no)
grep -q "Install signed ARM64 kernel" <<<"$out" || fail "aarch64 systemd-boot prompts to install linux-omarchy-efi-signed"
diff <(grep -E '^(omarchy-pkg-add|omarchy-boot-rebuild|omarchy-boot-secure) ' "$test_dir/arm-install-efi-signed.calls") - <<'EOF' ||
omarchy-boot-secure --check-hardware
omarchy-pkg-add linux-omarchy-efi-signed
omarchy-boot-secure --check
omarchy-boot-secure enable --yes
EOF
  fail "aarch64 installs linux-omarchy-efi-signed before running --check and enable"

# systemd-boot aarch64 where older 90-mkinitcpio-install.hook didn't import vmlinuz.efi.signed rebuilds before --check
root="$test_dir/arm-install-efi-signed-old-hook/root"
setup_aarch64_hw "$root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
out=$(run_case arm-install-efi-signed-old-hook FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_EFI_SIGNED_INSTALLED=0 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_HOOK_IMPORTS_SIGNED=0 FAKE_CONFIRM_ANSWERS=yes,yes,no)
diff <(grep -E '^(omarchy-pkg-add|omarchy-boot-rebuild|omarchy-boot-secure) ' "$test_dir/arm-install-efi-signed-old-hook.calls") - <<'EOF' ||
omarchy-boot-secure --check-hardware
omarchy-pkg-add linux-omarchy-efi-signed
omarchy-boot-secure --check-hardware
omarchy-boot-rebuild linux-omarchy
omarchy-boot-secure --check
omarchy-boot-secure enable --yes
EOF
  fail "aarch64 rebuilds linux-omarchy before --check when pacman hook did not import vmlinuz.efi.signed"

# systemd-boot aarch64 failing --check-hardware refuses BEFORE installing linux-omarchy-efi-signed
root="$test_dir/arm-sdboot-no-tpm/root"
setup_aarch64_hw "$root"
if out=$(run_case arm-sdboot-no-tpm FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_EFI_SIGNED_INSTALLED=0 FAKE_EFI_SIGNED_AVAILABLE=1 FAKE_HW_CHECK_FAIL=1 2>&1); then
  fail "aarch64 systemd-boot with failing --check-hardware must exit non-zero"
fi
! grep -q "omarchy-pkg-add" "$test_dir/arm-sdboot-no-tpm.calls" ||
  fail "aarch64 systemd-boot without eligible hardware must not install linux-omarchy-efi-signed"

# A signed image missing from the store still requires eligible hardware before rebuilding.
root="$test_dir/arm-sdboot-no-tpm-signed/root"
setup_aarch64_hw "$root"
mkdir -p "$root/usr/lib/modules/7.3.6-32-omarchy"
echo "signed" >"$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed"
if out=$(run_case arm-sdboot-no-tpm-signed FAKE_AARCH64=1 FAKE_BACKEND=systemd-boot FAKE_EFI_SIGNED_INSTALLED=1 FAKE_HW_CHECK_FAIL=1 2>&1); then
  fail "aarch64 systemd-boot without eligible hardware must exit non-zero"
fi
grep -q "No TPM 2.0 device found" <<<"$out" || fail "aarch64 systemd-boot explains missing TPM 2.0"
! grep -q "^omarchy-boot-rebuild " "$test_dir/arm-sdboot-no-tpm-signed.calls" ||
  fail "aarch64 systemd-boot without TPM 2.0 must leave the boot store alone"

# Active Secure Boot on aarch64 does not promise x86-only EAC/Fortnite yet
root="$test_dir/arm-active/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
out=$(run_case arm-active FAKE_AARCH64=1 FAKE_STATUS_MODE=pass FAKE_CHOOSE=Done)
grep -q "Secure Boot is active" <<<"$out" || fail "aarch64 active state shows active headline"
grep -q "Bootloader and kernel signatures are verified." <<<"$out" || fail "aarch64 active state shows neutral subtitle"
! grep -q "Ready for Easy Anti-Cheat and Fortnite." <<<"$out" || fail "aarch64 active state must not claim EAC/Fortnite ready"
pass "ARM64 pre-switch guards, opt-in signed kernel install, and active subtitle work cleanly"

# 16. Presentation windows close on cancellation and pause for firmware instructions.
rc=0
OMARCHY_PRESENTATION=1 run_case active FAKE_STATUS_MODE=pass FAKE_CHOOSE=Done >/dev/null || rc=$?
(( rc == 130 )) || fail "presentation Done selection exits 130 so window closes without Done! pause" "rc=$rc"

rc=0
OMARCHY_PRESENTATION=1 run_case limine-declined FAKE_BACKEND=limine FAKE_CONFIRM_ANSWERS=no >/dev/null || rc=$?
(( rc == 130 )) || fail "presentation declined confirmation exits 130" "rc=$rc"

rc=0
OMARCHY_PRESENTATION=1 run_case limine FAKE_BACKEND=limine FAKE_CONFIRM_ANSWERS=yes,no >/dev/null || rc=$?
(( rc == 0 )) && grep -qx "omarchy-boot-switch --yes" "$test_dir/limine.calls" ||
  fail "deferring the trial reboot after switching keeps the remaining instructions visible" "rc=$rc"

rc=0
OMARCHY_PRESENTATION=1 run_case promoted FAKE_CONFIRM_ANSWERS=no >/dev/null || rc=$?
(( rc == 0 )) || fail "deferring the reboot after the trial keeps the completion instructions visible" "rc=$rc"

rc=0
out=$(OMARCHY_PRESENTATION=1 run_case disable-sbon FAKE_STATUS_MODE=pass FAKE_CHOOSE="Turn off Secure Boot" FAKE_WINDOWS_EFIBOOT=1 FAKE_CONFIRM_ANSWERS=no) || rc=$?
(( rc == 0 )) && grep -q "Suspend BitLocker in Windows" <<<"$out" ||
  fail "declining a firmware reboot while disabling keeps the BitLocker instructions visible" "rc=$rc"

rc=0
out=$(OMARCHY_PRESENTATION=1 run_case disable-sboff FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Turn off Secure Boot" FAKE_WINDOWS_EFIBOOT=1 FAKE_CONFIRM_ANSWERS=no) || rc=$?
(( rc == 0 )) && grep -q "manage-bde -protectors -disable C: -RebootCount 0" <<<"$out" ||
  fail "declining to disable while Windows is present keeps the BitLocker instructions visible" "rc=$rc"

rc=0
out=$(OMARCHY_PRESENTATION=1 run_case vendor-asus FAKE_CONFIRM_ANSWERS=no) || rc=$?
(( rc == 0 )) && grep -q "Clear Secure Boot Keys" <<<"$out" ||
  fail "declining a firmware reboot during setup keeps the vendor instructions visible" "rc=$rc"

# Confirming an actual action (e.g. completing disable) still exits 0 so the user sees the result
root="$test_dir/pres-disable-ok/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_pk "$root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 0
rc=0
OMARCHY_PRESENTATION=1 run_case pres-disable-ok FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Turn off Secure Boot" FAKE_CONFIRM_ANSWERS=yes >/dev/null || rc=$?
(( rc == 0 )) || fail "completing disable in presentation window still exits 0" "rc=$rc"
grep -qE "^gum choose .*Reboot into UEFI settings.*Turn off Secure Boot" "$test_dir/pres-disable-ok.calls" ||
  fail "presentation disable must start from the enrolled keys menu"

root="$test_dir/pres-post-enroll-no/root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
rc=0
OMARCHY_PRESENTATION=1 run_case pres-post-enroll-no FAKE_CONFIRM_ANSWERS=yes,no >/dev/null || rc=$?
(( rc == 0 )) || fail "declining post-enroll reboot keeps exit 0 so firmware guidance stays visible" "rc=$rc"
pass "Presentation mode dismisses cancellations and preserves follow-up instructions"

# 17. Presentation windows redraw the logo after interactive sudo and before UEFI disable guidance
root="$test_dir/redraw-auth/root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
rc=0; OMARCHY_PRESENTATION=1 run_case redraw-auth FAKE_SUDO_CACHED=0 FAKE_CONFIRM_ANSWERS=no >/dev/null || rc=$?; (( rc == 0 || rc == 130 ))
grep -qx "omarchy-show-logo" "$test_dir/redraw-auth.calls" ||
  fail "presentation mode redraws logo after interactive sudo prompt" "$(cat "$test_dir/redraw-auth.calls")"

root="$test_dir/redraw-cli/root"
write_efivar "$root" SecureBoot 0
write_efivar "$root" SetupMode 1
OMARCHY_PRESENTATION="" run_case redraw-cli FAKE_SUDO_CACHED=0 FAKE_CONFIRM_ANSWERS=no >/dev/null
! grep -qx "omarchy-show-logo" "$test_dir/redraw-cli.calls" ||
  fail "CLI run must not call omarchy-show-logo and wipe scrollback" "$(cat "$test_dir/redraw-cli.calls")"

root="$test_dir/redraw-disable/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 1
write_efivar "$root" SetupMode 0
rc=0; OMARCHY_PRESENTATION=1 run_case redraw-disable FAKE_SUDO_CACHED=1 FAKE_STATUS_MODE=pass FAKE_CHOOSE="Turn off Secure Boot" FAKE_CONFIRM_ANSWERS=no >/dev/null || rc=$?; (( rc == 0 || rc == 130 ))
grep -qx "omarchy-show-logo" "$test_dir/redraw-disable.calls" ||
  fail "presentation mode redraws logo before Turn off Secure Boot in UEFI first" "$(cat "$test_dir/redraw-disable.calls")"
pass "Presentation mode redraws header after sudo and before disable instructions"

# 18. Configured install with hidden EFI variables (e.g. Insyde #21798: PK,
# SecureBoot and SetupMode all absent) falls through to status diagnostics
# instead of claiming keys are missing or bypassing the SecureBoot disable guard.
root="$test_dir/hidden-efivars-configured/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
out=$(run_case hidden-efivars-configured FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Done")
! grep -q "Secure Boot keys are missing" <<<"$out" ||
  fail "hidden EFI variables must not be reported as missing keys" "$out"
grep -q "Secure Boot needs attention" <<<"$out" ||
  fail "hidden EFI variables fall through to status diagnostics" "$out"
pass "Configured install with hidden EFI variables falls through to status"

# 19. Explicit AuditMode=1 with SetupMode=0, SecureBoot=0 and no PK is writable.
root="$test_dir/audit-explicit/root"
mkdir -p "$root/var/lib/omarchy/boot"
write_efivar "$root" SetupMode 0
write_efivar "$root" AuditMode 1
write_efivar "$root" SecureBoot 0
out=$(run_case audit-explicit FAKE_CONFIRM_ANSWERS=yes,no)
grep -q "Ready to enable Secure Boot" <<<"$out" ||
  fail "explicit AuditMode=1 without PK reaches enrollment" "$out"
grep -qx "omarchy-boot-secure enable --yes" "$test_dir/audit-explicit.calls" ||
  fail "explicit AuditMode=1 runs omarchy-boot-secure enable --yes" "$(cat "$test_dir/audit-explicit.calls")"
printf '\x06\x00\x00\x00' >"$root/sys/firmware/efi/efivars/SetupMode-8be4df61-93ca-11d2-aa0d-00e098032b8c"
out=$(run_case audit-explicit FAKE_CONFIRM_ANSWERS=yes,no)
grep -q "Enter UEFI Setup Mode" <<<"$out" ||
  fail "a truncated SetupMode variable cannot qualify for Audit enrollment" "$out"
! grep -qx "omarchy-boot-secure enable --yes" "$test_dir/audit-explicit.calls" ||
  fail "a truncated SetupMode variable must not invoke enrollment"
pass "Explicit AuditMode=1 requires a valid SetupMode=0 before enrollment"

# 20. PK-only clear (db/loader/kernel still PASS in status, SecureBoot=0, no PK)
# must offer key re-enrollment instead of claiming keys are already enrolled.
root="$test_dir/pk-only-cleared/root"
mkdir -p "$root/var/lib/omarchy/boot"
echo "secure_boot=enabled" >"$root/var/lib/omarchy/boot/state"
write_efivar "$root" SecureBoot 0
out=$(run_case pk-only-cleared FAKE_STATUS_MODE=sb-off FAKE_CHOOSE="Done")
grep -q "Secure Boot keys are missing" <<<"$out" ||
  fail "PK-only clear must not claim keys are enrolled" "$out"
pass "PK-only clear with ready boot chain offers key re-enrollment"

# 21. x86 Limine delegates hardware/DKMS eligibility to omarchy-boot-secure --check-hardware
if out=$(run_case x86-hw-fail FAKE_BACKEND=limine FAKE_HW_CHECK_FAIL=1 FAKE_HW_CHECK_MSG="Active DKMS modules (foo-dkms) cannot load under lockdown=integrity." 2>&1); then
  fail "x86 Limine with failing --check-hardware must exit non-zero"
fi
grep -q "foo-dkms" <<<"$out" || fail "x86 Limine surfaces omarchy-boot-secure --check-hardware output" "$out"
! grep -qE "omarchy-boot-switch|gum confirm|^sudo " "$test_dir/x86-hw-fail.calls" ||
  fail "x86 Limine hardware failure must stop before sudo, confirm, and switching" "$(cat "$test_dir/x86-hw-fail.calls")"

if out=$(run_case x86-old-boot-secure FAKE_BACKEND=limine FAKE_HW_CHECK_UNSUPPORTED=1 2>&1); then
  fail "older omarchy-boot-secure without --check-hardware must exit non-zero before switching"
fi
grep -q "Update omarchy-boot-secure before enabling Secure Boot" <<<"$out" ||
  fail "older omarchy-boot-secure reports update guidance" "$out"
! grep -q "Usage:" <<<"$out" || fail "older omarchy-boot-secure hides raw usage text" "$out"
! grep -qE "omarchy-boot-switch|gum confirm" "$test_dir/x86-old-boot-secure.calls" ||
  fail "older omarchy-boot-secure must not invoke omarchy-boot-switch"
pass "x86 Limine delegates pre-switch eligibility to omarchy-boot-secure --check-hardware"

# Cancelling sudo auth during aarch64 root-only IORT preflight must preserve exit 130.
root="$test_dir/arm-iort-auth-cancel/root"
mkdir -p "$root/sys/firmware/acpi/tables"
: >"$root/sys/firmware/acpi/tables/IORT"
chmod 000 "$root/sys/firmware/acpi/tables/IORT"
rc=0
run_case arm-iort-auth-cancel FAKE_AARCH64=1 FAKE_BACKEND=limine FAKE_SUDO_CACHED=0 FAKE_SUDO_RC=130 >/dev/null 2>&1 || rc=$?
chmod 644 "$root/sys/firmware/acpi/tables/IORT"
[[ $rc -eq 130 ]] || fail "aarch64 IORT preflight auth cancel must exit 130, got $rc"
! grep -qE "omarchy-boot-secure|omarchy-boot-switch" "$test_dir/arm-iort-auth-cancel.calls" ||
  fail "aarch64 IORT auth cancel must stop before running omarchy-boot-secure"
pass "aarch64 IORT preflight preserves Ctrl-C exit 130 on sudo cancellation"

# 22. Interactive remediation when --check fails only due to sbctl extra signatures
root="$test_dir/sbctl-remediate-both/root"
write_efivar "$root" SetupMode 1
write_efivar "$root" SecureBoot 0
out=$(run_case sbctl-remediate-both \
  FAKE_CHECK_SBCTL_MODE=both \
  FAKE_SBCTL_TRACKED="/usr/lib/modules/7.3.10-5-omarchy/vmlinuz,/usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed" \
  FAKE_CONFIRM_ANSWERS=yes,yes,no 2>&1)
grep -q "Clean up existing sbctl signatures" <<<"$out" ||
  fail "sbctl extra signature offers interactive cleanup" "$out"
grep -q "Ready to enable Secure Boot" <<<"$out" ||
  fail "successful sbctl remediation continues to Secure Boot enrollment" "$out"
diff <(grep -E '^(omarchy-boot-secure|sbctl|pacman|omarchy-boot-rebuild)( |$)' "$test_dir/sbctl-remediate-both.calls") - <<'EOF' ||
omarchy-boot-secure --check
omarchy-boot-secure guard-sbctl
omarchy-boot-secure status
sbctl remove-file /usr/lib/modules/7.3.10-5-omarchy/vmlinuz
sbctl remove-file /usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed
pacman -S --noconfirm -- linux-omarchy systemd-boot-omarchy-signed
omarchy-boot-rebuild
omarchy-boot-secure --check
omarchy-boot-secure enable --yes
EOF
  fail "sbctl remediation runs guard, untrack, reinstall, rebuild, recheck, and enable in order" "$(cat "$test_dir/sbctl-remediate-both.calls")"
pass "sbctl extra signature remediation guards, untracks, reinstalls, rebuilds, and proceeds"

# 23. Loader-only sbctl extra signature with no tracked files skips sbctl remove-file and omarchy-boot-rebuild
root="$test_dir/sbctl-remediate-loader/root"
write_efivar "$root" SetupMode 1
write_efivar "$root" SecureBoot 0
out=$(run_case sbctl-remediate-loader FAKE_CHECK_SBCTL_MODE=loader FAKE_CONFIRM_ANSWERS=yes,no 2>&1)
grep -q "Ready to enable Secure Boot" <<<"$out" ||
  fail "loader-only sbctl remediation continues to enrollment" "$out"
diff <(grep -E '^(omarchy-boot-secure|sbctl|pacman|omarchy-boot-rebuild)( |$)' "$test_dir/sbctl-remediate-loader.calls") - <<'EOF' ||
omarchy-boot-secure --check
omarchy-boot-secure guard-sbctl
omarchy-boot-secure status
pacman -S --noconfirm -- systemd-boot-omarchy-signed
omarchy-boot-secure --check
EOF
  fail "loader-only remediation skips sbctl remove-file and omarchy-boot-rebuild" "$(cat "$test_dir/sbctl-remediate-loader.calls")"
pass "Loader-only sbctl remediation skips untrack when clean and skips kernel rebuild"

# 24. ARM64 sbctl extra signature reinstalls linux-omarchy-efi-signed
root="$test_dir/sbctl-remediate-aarch64/root"
mkdir -p "$root/usr/lib/modules/7.3.6-32-omarchy" "$root/var/lib/omarchy/boot/current/linux-omarchy"
printf 'signed-7.3.6-32\n' >"$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed"
cp "$root/usr/lib/modules/7.3.6-32-omarchy/vmlinuz.efi.signed" "$root/var/lib/omarchy/boot/current/linux-omarchy/vmlinuz.efi.signed"
write_efivar "$root" SetupMode 1
write_efivar "$root" SecureBoot 0
out=$(run_case sbctl-remediate-aarch64 FAKE_AARCH64=1 FAKE_EFI_SIGNED_INSTALLED=1 FAKE_CHECK_SBCTL_MODE=aarch64 FAKE_CONFIRM_ANSWERS=yes,no 2>&1)
grep -qx "pacman -S --noconfirm -- linux-omarchy-efi-signed" "$test_dir/sbctl-remediate-aarch64.calls" ||
  fail "ARM64 remediation reinstalls linux-omarchy-efi-signed" "$(cat "$test_dir/sbctl-remediate-aarch64.calls")"
grep -qx "omarchy-boot-rebuild" "$test_dir/sbctl-remediate-aarch64.calls" ||
  fail "ARM64 remediation runs omarchy-boot-rebuild" "$(cat "$test_dir/sbctl-remediate-aarch64.calls")"
pass "ARM64 sbctl remediation reinstalls linux-omarchy-efi-signed and rebuilds"

# 25. Declining sbctl remediation exits cleanly without mutating anything
root="$test_dir/sbctl-remediate-decline/root"
write_efivar "$root" SetupMode 1
write_efivar "$root" SecureBoot 0
out=$(run_case sbctl-remediate-decline FAKE_CHECK_SBCTL_MODE=kernel FAKE_CONFIRM_ANSWERS=no 2>&1)
grep -q "Clean up existing sbctl signatures" <<<"$out" ||
  fail "declined run still prompted for sbctl cleanup" "$out"
! grep -qE "guard-sbctl|sbctl remove-file|pacman -S|omarchy-boot-rebuild|enable" "$test_dir/sbctl-remediate-decline.calls" ||
  fail "declining sbctl remediation must not mutate anything" "$(cat "$test_dir/sbctl-remediate-decline.calls")"
pass "Declining sbctl remediation exits cleanly without mutating anything"

# 26. Unrelated --check failure (alone or mixed with sbctl extra signature) never triggers remediation
if out=$(run_case sbctl-remediate-mixed FAKE_CHECK_SBCTL_MODE=mixed 2>&1); then
  fail "mixed --check failure must exit non-zero"
fi
grep -q "No TPM 2.0 device found" <<<"$out" ||
  fail "mixed --check failure preserves preflight output" "$out"
! grep -q "Clean up existing sbctl signatures" <<<"$out" ||
  fail "mixed --check failure must not offer sbctl remediation" "$out"
! grep -qE "gum confirm|guard-sbctl|sbctl remove-file|pacman -S|omarchy-boot-rebuild" "$test_dir/sbctl-remediate-mixed.calls" ||
  fail "mixed --check failure must not invoke remediation commands" "$(cat "$test_dir/sbctl-remediate-mixed.calls")"
pass "Unrelated preflight failure alongside sbctl extra signature skips remediation"

# 27. Custom non-managed sbctl hook or unreadable sbctl database stops cleanly before reinstalling
root="$test_dir/sbctl-guard-fail/root"
write_efivar "$root" SecureBoot 0
if out=$(run_case sbctl-guard-fail FAKE_CHECK_SBCTL_MODE=kernel FAKE_GUARD_SBCTL_FAIL=1 FAKE_CONFIRM_ANSWERS=yes 2>&1); then
  fail "failing guard-sbctl must exit non-zero"
fi
grep -q "refusing to overwrite custom /etc/initcpio/post/sbctl" <<<"$out" ||
  fail "guard-sbctl error is surfaced" "$out"
! grep -qE "sbctl remove-file|pacman -S|omarchy-boot-rebuild|enable" "$test_dir/sbctl-guard-fail.calls" ||
  fail "failing guard-sbctl must stop before untracking or reinstalling" "$(cat "$test_dir/sbctl-guard-fail.calls")"

root="$test_dir/sbctl-track-err/root"
write_efivar "$root" SecureBoot 0
if out=$(run_case sbctl-track-err FAKE_CHECK_SBCTL_MODE=kernel FAKE_SBCTL_TRACK_ERR=1 FAKE_CONFIRM_ANSWERS=yes 2>&1); then
  fail "unreadable sbctl tracking status must exit non-zero"
fi
grep -q "parse /var/lib/sbctl/files.json" <<<"$out" ||
  fail "sbctl tracking parse error is surfaced" "$out"
! grep -qE "sbctl remove-file|pacman -S|omarchy-boot-rebuild|enable" "$test_dir/sbctl-track-err.calls" ||
  fail "unreadable sbctl tracking status must stop before reinstalling" "$(cat "$test_dir/sbctl-track-err.calls")"
pass "Custom sbctl hook and unreadable sbctl DB stop cleanly before reinstalling"

# 28. Enforcing SecureBoot=1 or unreadable SecureBoot efivar never rebuilds unsigned UKIs during sbctl cleanup
root="$test_dir/sbctl-enforcing-sb/root"
write_efivar "$root" SecureBoot 1
out=$(run_case sbctl-enforcing-sb FAKE_CHECK_SBCTL_MODE=kernel FAKE_CONFIRM_ANSWERS=yes 2>&1)
grep -q "Turn off Secure Boot in UEFI first" <<<"$out" ||
  fail "SecureBoot=1 asks the user to disable Secure Boot in UEFI before cleanup" "$out"
grep -qx "omarchy-provision-next-boot add omarchy-setup-security-secure-boot-resume" "$test_dir/sbctl-enforcing-sb.calls" ||
  fail "SecureBoot=1 queues setup resume before UEFI reboot" "$(cat "$test_dir/sbctl-enforcing-sb.calls")"
grep -qx "omarchy-system firmware" "$test_dir/sbctl-enforcing-sb.calls" ||
  fail "SecureBoot=1 reboots into UEFI settings on confirm" "$(cat "$test_dir/sbctl-enforcing-sb.calls")"
! grep -qE "guard-sbctl|sbctl remove-file|pacman -S|omarchy-boot-rebuild|enable" "$test_dir/sbctl-enforcing-sb.calls" ||
  fail "SecureBoot=1 must not run cleanup mutations" "$(cat "$test_dir/sbctl-enforcing-sb.calls")"

if out=$(run_case sbctl-unknown-sb FAKE_CHECK_SBCTL_MODE=kernel 2>&1); then
  fail "unreadable SecureBoot efivar must exit non-zero without cleanup"
fi
! grep -qE "gum confirm|guard-sbctl|sbctl remove-file|pacman -S|omarchy-boot-rebuild" "$test_dir/sbctl-unknown-sb.calls" ||
  fail "unreadable SecureBoot efivar must not run cleanup mutations" "$(cat "$test_dir/sbctl-unknown-sb.calls")"
pass "Enforcing or unreadable SecureBoot blocks destructive sbctl cleanup"

# 29. Preferred non-default Omarchy kernel (e.g. linux-omarchy-eevdf) is reinstalled instead of linux-omarchy
root="$test_dir/sbctl-remediate-eevdf/root"
write_efivar "$root" SetupMode 1
write_efivar "$root" SecureBoot 0
out=$(run_case sbctl-remediate-eevdf   FAKE_CHECK_SBCTL_MODE=kernel   FAKE_PREFERRED_KERNEL=linux-omarchy-eevdf   FAKE_CONFIRM_ANSWERS=yes,no 2>&1)
grep -qx "pacman -S --noconfirm -- linux-omarchy-eevdf" "$test_dir/sbctl-remediate-eevdf.calls" ||
  fail "remediation reinstalls preferred linux-omarchy-eevdf package" "$(cat "$test_dir/sbctl-remediate-eevdf.calls")"
! grep -q "pacman -S --noconfirm -- linux-omarchy$" "$test_dir/sbctl-remediate-eevdf.calls" ||
  fail "remediation must not reinstall linux-omarchy when linux-omarchy-eevdf is preferred" "$(cat "$test_dir/sbctl-remediate-eevdf.calls")"
pass "sbctl remediation reinstalls the preferred Omarchy kernel variant"
