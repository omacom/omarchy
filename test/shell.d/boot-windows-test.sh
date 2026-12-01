#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-windows keeps a copy of Windows' EFI/Microsoft on Omarchy's ESP,
# so systemd-boot lists Windows, and shows the menu while it does. Run whole,
# with the ESP, the boot store and Windows' ESP in directories.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-windows" >"$test_tmp/functions"

mkdir -p "$test_tmp/bin"
printf '#!/bin/bash\necho "${BACKEND:-systemd-boot}"\n' >"$test_tmp/bin/omarchy-boot-backend"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/findmnt"
printf '#!/bin/bash\necho 0f0f0f0f-0000-4000-8000-000000000001\n' >"$test_tmp/bin/lsblk"
chmod +x "$test_tmp/bin/"*

# Windows' ESP is $T/windows when it holds a boot manager, as find_windows
# leaves it; UNREADABLE_ESP=1 is an ESP that wouldn't mount, BITLOCKER=1 a
# machine where systemd-boot can send Windows through the firmware.
sync_windows() {
  PATH="$test_tmp/bin:$PATH" bash -c '
    set -euo pipefail
    source "$1/functions"
    T=$1
    ESP=$T/esp STORE=$T/store LOCK=$T/lock WINDOWS_TIMEOUT=5 MOUNT="" SOURCE="" WINDOWS_DEVICE="" UNREADABLE=0
    COPY=$ESP/EFI/Microsoft MARKER=$COPY/.omarchy-copy STAGING=$ESP/EFI/.omarchy-windows-new OLD=$ESP/EFI/.omarchy-windows-old RECORD=$ESP/loader/omarchy-windows
    find_windows() {
      UNREADABLE=${UNREADABLE_ESP:-0}
      [[ -f $T/windows/EFI/Microsoft/Boot/bootmgfw.efi ]] || return 1
      SOURCE=$T/windows/EFI/Microsoft WINDOWS_DEVICE=/dev/fake2
    }
    bitlocker_through_firmware() { [[ ${BITLOCKER:-0} == 1 ]]; }
    [[ -z ${HUGE_IMAGES:-} ]] || largest_boot_image() { echo $((1024 * 1024 * 1024 * 1024)); }
    cmd_sync
  ' _ "$test_tmp" >"$test_tmp/out" 2>&1
}

new_machine() {
  rm -rf "$test_tmp/esp" "$test_tmp/store" "$test_tmp/windows"
  mkdir -p "$test_tmp/esp/loader" "$test_tmp/esp/EFI/systemd" "$test_tmp/store" "$test_tmp/windows/EFI/Microsoft/Boot"
  echo phase=active >"$test_tmp/store/state"
  printf 'timeout 0\neditor no\ndefault omarchy-0123-linux-omarchy-abc.efi\n' >"$test_tmp/esp/loader/loader.conf"
  printf 'bootmgr-1\n' >"$test_tmp/windows/EFI/Microsoft/Boot/bootmgfw.efi"
  printf 'bcd-1\n' >"$test_tmp/windows/EFI/Microsoft/Boot/BCD"
}

conf() { cat "$test_tmp/esp/loader/loader.conf"; }

new_machine
sync_windows || fail "sync runs" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == bootmgr-1 && -f $test_tmp/esp/EFI/Microsoft/Boot/BCD ]] ||
  fail "Windows' boot files are copied onto Omarchy's ESP" "$(cat "$test_tmp/out")"
grep -qx 'source=0f0f0f0f-0000-4000-8000-000000000001' "$test_tmp/esp/EFI/Microsoft/.omarchy-copy" || fail "the copy names where it came from"
grep -qx 'timeout 5' <(conf) || fail "the menu shows while Windows is in it" "$(conf)"
! grep -q 'reboot-for-bitlocker' <(conf) || fail "without BitLocker, systemd-boot starts Windows itself" "$(conf)"
grep -qx 'default omarchy-0123-linux-omarchy-abc.efi' <(conf) || fail "Omarchy stays the default" "$(conf)"
pass "Windows on an ESP of its own is copied into systemd-boot's menu"

before=$(stat -c %i:%Y "$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi")
loader_before=$(stat -c %i:%Y "$test_tmp/esp/loader/loader.conf" "$test_tmp/esp/loader")
sleep 1
sync_windows
[[ $(stat -c %i:%Y "$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == "$before" ]] || fail "an unchanged Windows writes nothing to the ESP"
[[ $(stat -c %i:%Y "$test_tmp/esp/loader/loader.conf" "$test_tmp/esp/loader") == "$loader_before" ]] || fail "an unchanged menu writes nothing to the ESP"
printf 'bootmgr-2\n' >"$test_tmp/windows/EFI/Microsoft/Boot/bootmgfw.efi"
sync_windows
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == bootmgr-2 && ! -e $test_tmp/esp/EFI/.omarchy-windows-old ]] ||
  fail "an updated Windows boot manager is swapped in" "$(cat "$test_tmp/out")"
pass "the copy follows Windows' updates and is left alone otherwise"

# A power loss between the swap's renames left only the old copy aside.
mv "$test_tmp/esp/EFI/Microsoft" "$test_tmp/esp/EFI/.omarchy-windows-old"
printf 'bootmgr-3\n' >"$test_tmp/windows/EFI/Microsoft/Boot/bootmgfw.efi"
HUGE_IMAGES=1 sync_windows
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == bootmgr-2 && ! -e $test_tmp/esp/EFI/.omarchy-windows-old ]] ||
  fail "a swap cut short puts the last good copy back, and a refresh without room keeps it" "$(cat "$test_tmp/out")"
grep -q "no room" "$test_tmp/out" || fail "a refresh without room says so" "$(cat "$test_tmp/out")"
sync_windows
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == bootmgr-3 ]] || fail "with room again, the refresh happens"
pass "a swap cut short is undone, and no refresh takes the room boot images need"

BITLOCKER=1 sync_windows
grep -qx 'reboot-for-bitlocker yes' <(conf) || fail "with BitLocker, a TPM and Windows' firmware entry, Windows goes through the firmware" "$(conf)"
sync_windows
! grep -q 'reboot-for-bitlocker' <(conf) || fail "BitLocker gone takes the firmware detour along" "$(conf)"
pass "BitLocker goes through the firmware only where systemd-boot can do it"

rm -rf "$test_tmp/windows"
UNREADABLE_ESP=1 sync_windows
[[ -f $test_tmp/esp/EFI/Microsoft/.omarchy-copy ]] || fail "an ESP that couldn't be read keeps the copy"
sync_windows
[[ ! -e $test_tmp/esp/EFI/Microsoft ]] || fail "Windows gone takes its copy along"
grep -qx 'timeout 0' <(conf) || fail "the menu goes back to hidden" "$(conf)"
[[ ! -e $test_tmp/esp/loader/omarchy-windows ]] || fail "nothing left to record leaves no record"
pass "Windows gone takes its copy and the visible menu along, an unreadable ESP doesn't"

new_machine
sed -i 's/^timeout 0$/timeout 3/' "$test_tmp/esp/loader/loader.conf"
sync_windows
grep -qx 'timeout 3' <(conf) || fail "a timeout the user set stays while Windows is there" "$(conf)"
rm -rf "$test_tmp/windows"
sync_windows
grep -qx 'timeout 3' <(conf) || fail "a timeout the user set stays once Windows is gone" "$(conf)"
pass "a timeout the user set is never changed"

for theirs in "Boot/bootmgfw.efi" "Recovery/BCD"; do
  new_machine
  mkdir -p "$test_tmp/esp/EFI/Microsoft/${theirs%/*}"
  printf 'theirs\n' >"$test_tmp/esp/EFI/Microsoft/$theirs"
  sync_windows
  [[ $(<"$test_tmp/esp/EFI/Microsoft/$theirs") == theirs && ! -e $test_tmp/esp/EFI/Microsoft/.omarchy-copy ]] ||
    fail "Windows files on Omarchy's own ESP are left alone ($theirs)"
done
pass "an EFI/Microsoft this didn't make is never touched"

new_machine
BACKEND=limine sync_windows
echo phase=promoted >"$test_tmp/store/state"
sync_windows
[[ ! -e $test_tmp/esp/EFI/Microsoft ]] && grep -qx 'timeout 0' <(conf) || fail "Limine, or a switch not yet finished, is left alone"
pass "nothing happens on Limine or before the switch has finished"

# The firmware's own variables decide reboot-for-bitlocker, compared exactly as
# systemd-boot compares them: a description of "Windows Boot Manager" and
# nothing else, in an entry BootOrder lists.
efivars=$test_tmp/efivars
g=8be4df61-93ca-11d2-aa0d-00e098032b8c
boot_entry() { # number description
  { printf '\x07\x00\x00\x00\x01\x00\x00\x00\x04\x00'; printf '%s' "$2" | iconv -f UTF-8 -t UTF-16LE; printf '\x00\x00\x7f\xff\x04\x00'; } >"$efivars/Boot$1-$g"
}
boot_order() { # numbers
  local n
  { printf '\x07\x00\x00\x00'; for n; do printf "\\x${n:2:2}\\x${n:0:2}"; done; } >"$efivars/BootOrder-$g"
}
in_order() {
  bash -c 'source "$1/functions"; EFIVARS=$2 EFI_GLOBAL=8be4df61-93ca-11d2-aa0d-00e098032b8c; windows_in_boot_order' _ "$test_tmp" "$efivars"
}
rm -rf "$efivars"; mkdir -p "$efivars"
boot_entry 0001 "Omarchy Boot"
boot_entry 0007 "Windows Boot Manager"
boot_order 0001 0007
in_order || fail "a Windows Boot Manager entry in BootOrder is found"
boot_order 0001
! in_order || fail "a Windows Boot Manager entry outside BootOrder doesn't count"
boot_entry 000A "Windows Boot Manager"
boot_order 0001 000A
! in_order || fail "an entry systemd-boot asks for in lower case, Boot000a, doesn't count"
boot_order 0001 0007
for description in "Windows Boot Manager (2)" " Windows Boot Manager" "Windows Boot Manager	" $'Windows Boot Manager\nx'; do
  boot_entry 0007 "$description"
  ! in_order || fail "only the exact description counts, as systemd-boot compares it: '$description'"
done
pass "reboot-for-bitlocker follows the firmware entry systemd-boot itself would find"
