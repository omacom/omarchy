#!/bin/bash

set -euo pipefail
source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export PATH="$ROOT/bin:$PATH"
export OMARCHY_NVIDIA_SECURE_BOOT_EFIVAR="$test_tmp/SecureBoot"
export OMARCHY_NVIDIA_REBUILD_PENDING="$test_tmp/rebuild"
export calls="$test_tmp/calls"
export fixture_dkms=nvidia-open-dkms fixture_prebuilt=linux-omarchy-nvidia-open

pacman() {
  case $1 in
    -Q)
      [[ $3 == "linux" || $3 == "linux-omarchy" ]] ||
        [[ $3 == "$fixture_dkms" && ! -s $calls ]] ||
        [[ $3 == "$fixture_prebuilt" && -s $calls ]]
      ;;
    -Si)
      printf 'Depends On      : linux-omarchy=1:7.3.6-10\n                  nvidia-utils=620.73.04\n'
      ;;
    -T)
      [[ $* == "-T linux-omarchy=1:7.3.6-10 nvidia-utils=620.73.04" ]] || return 1
      return "${dep_status:-0}"
      ;;
    -S) printf '%s\n' "$*" >>"$calls" ;;
    *) return 1 ;;
  esac
}

sudo() {
  "$@"
}

omarchy-boot-rebuild() {
  printf 'rebuild %s\n' "$*" >>"$calls"
  [[ ${rebuild_fails:-0} == 0 ]]
}

omarchy-state() {
  printf 'state %s\n' "$*" >>"$calls"
}

export -f pacman sudo omarchy-boot-rebuild omarchy-state

run_update() {
  bash "$ROOT/bin/omarchy-update-nvidia-secure-boot" >"$test_tmp/out" 2>&1
}

for variant in open 580xx; do
  if [[ $variant == "580xx" ]]; then
    fixture_dkms=nvidia-580xx-dkms
    fixture_prebuilt=linux-omarchy-nvidia-580xx
  fi
  : >"$calls"
  printf '\007\000\000\000\001' >"$OMARCHY_NVIDIA_SECURE_BOOT_EFIVAR"
  run_update || fail "switch $variant on a dual-kernel Secure Boot system" "$(<"$test_tmp/out")"
  [[ $(<"$calls") == "-S --noconfirm --ask 4 $fixture_prebuilt"$'\nrebuild linux-omarchy\nstate set reboot-required' ]] ||
    fail "switch $variant and rebuild the linux-omarchy image before requesting a reboot"
  pass "switch $variant and rebuild linux-omarchy when the Arch fallback is installed"
done

: >"$calls"
printf '\007\000\000\000\000' >"$OMARCHY_NVIDIA_SECURE_BOOT_EFIVAR"
run_update || fail "leave DKMS alone with Secure Boot disabled"
[[ ! -s $calls ]] || fail "leave DKMS alone with Secure Boot disabled"
pass "keep DKMS on both kernels when Secure Boot is off"

printf '\007\000\000\000\001' >"$OMARCHY_NVIDIA_SECURE_BOOT_EFIVAR"
status=0
dep_status=127 run_update || status=$?
[[ $status == 75 && ! -s $calls ]] || fail "do not upgrade dependencies to match a newer prebuilt package"
pass "defer the swap when the prebuilt package does not match installed dependencies"

rebuild_fails=1 run_update && fail "report a failed boot rebuild"
[[ -f $OMARCHY_NVIDIA_REBUILD_PENDING ]] || fail "leave a failed boot rebuild pending"
run_update || fail "retry the boot rebuild after DKMS has already been replaced"
[[ $(<"$calls") == "-S --noconfirm --ask 4 $fixture_prebuilt"$'\nrebuild linux-omarchy\nrebuild linux-omarchy\nstate set reboot-required' &&
   ! -e $OMARCHY_NVIDIA_REBUILD_PENDING ]] || fail "retry only the boot rebuild and clear the marker"
pass "retry a failed boot rebuild without repeating the swap"
