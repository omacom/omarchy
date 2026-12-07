#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Switching from Limine to systemd-boot requires a GPT partition table on the
# ESP disk; preflight refuses MBR (dos), other non-GPT tables, and unreadable
# partition table types before staging writes to the boot store, ESP, or NVRAM.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-switch" >"$test_tmp/functions"

mkdir -p "$test_tmp/esp" "$test_tmp/store"
touch "$test_tmp/systemd-bootx64.efi"

run_preflight_case() {
  local esp_mounts=$1 lsblk_body=$2
  ESP_MOUNTS=$esp_mounts LSBLK_BODY=$lsblk_body bash -c '
    set -euo pipefail
    source "$1/functions"
    STORE=$1/store ESP=$1/esp BOOT=$1/esp PARTITIONS_ERROR=""
    LOADER_SOURCE=$1/systemd-bootx64.efi
    OMARCHY_PROVISIONING_KEY=$1/no-provisioning-key
    problems=()
    notes=()
    machine_fits() { :; }
    check_cmdline() { :; }
    snapshot_boot() { return 1; }
    df() { printf "Avail\n%d\n" $((10 * 1024 * 1024 * 1024)); }
    findmnt() {
      case $* in
      *"--mountpoint /") printf "btrfs /@\n" ;;
      *"-o FSTYPE,SOURCE --mountpoint $ESP")
        [[ -n $ESP_MOUNTS ]] || return 1
        printf "%s\n" "$ESP_MOUNTS"
        ;;
      *"-o FSTYPE --mountpoint $ESP")
        [[ -n $ESP_MOUNTS ]] || return 1
        awk "{ print \$1 }" <<<"$ESP_MOUNTS"
        ;;
      *) return 1 ;;
      esac
    }
    lsblk() { eval "$LSBLK_BODY"; }
    preflight
    printf "%s\n" "${problems[@]}"
  ' _ "$test_tmp"
}

# 1. MBR (dos) ESP is refused upfront with a clear GPT message.
out=$(run_preflight_case "vfat /dev/vda1" 'printf "dos\n"')
if ! grep -Fq "isn't on a GPT disk (found MBR/dos)" <<<"$out" ||
  ! grep -Fq "systemd-boot requires GPT" <<<"$out"; then
  fail "preflight refuses an MBR (dos) ESP upfront" "$out"
fi
pass "preflight refuses an MBR (dos) ESP with an actionable GPT message"

# 2. Empty PTTYPE (unpartitioned raw vfat) and failed lsblk are refused fail-closed.
for lsblk_cmd in 'printf "\n"' 'return 1'; do
  out=$(run_preflight_case "vfat /dev/vda1" "$lsblk_cmd")
  grep -Fq "isn't on a GPT disk (found unknown)" <<<"$out" ||
    fail "preflight fails closed when PTTYPE is empty or unreadable ($lsblk_cmd)" "$out"
done
pass "preflight fails closed when ESP partition table type is empty or unreadable"

# 3. Other non-GPT partition table types are refused fail-closed.
out=$(run_preflight_case "vfat /dev/vda1" 'printf "mac\n"')
grep -Fq "isn't on a GPT disk (found mac)" <<<"$out" ||
  fail "preflight refuses non-GPT partition table types" "$out"
pass "preflight refuses non-GPT partition table types"

# 4. GPT ESP passes, stripping any bind-mount [subvol] suffix before probing lsblk.
out=$(run_preflight_case "vfat /dev/vda1[/subdir]" '
  [[ ${*: -1} == "/dev/vda1" ]] || { echo "unexpected lsblk target: $*" >&2; return 1; }
  printf "gpt\n"
')
if grep -qE "GPT|isn't mounted" <<<"$out"; then
  fail "preflight accepts a GPT ESP and strips bind-mount suffix" "$out"
fi
pass "preflight accepts a GPT ESP and strips bind-mount suffix"

# 5. Unmounted, non-vfat, or stacked multiline ESP mounts report only the mount
# error and do not invoke lsblk.
for mounts in "" "ext4 /dev/vda1" $'autofs systemd-1\nvfat /dev/vda1'; do
  out=$(run_preflight_case "$mounts" 'echo "lsblk must not run when ESP is not a single vfat mount" >&2; return 99')
  grep -Fq "The EFI system partition isn't mounted at $test_tmp/esp." <<<"$out" ||
    fail "preflight reports missing single vfat ESP ($mounts)" "$out"
  if grep -Fq "GPT" <<<"$out"; then
    fail "preflight must not emit a GPT error when ESP is not a single vfat mount ($mounts)" "$out"
  fi
done
pass "preflight skips the GPT check when the ESP is not a single vfat mount"
