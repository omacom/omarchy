#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Reverting the switch on an ESP that another installation already boots
# through systemd-boot gives that installation back its loader, its
# loader.conf and its boot entry, and takes away only what the switch made.
# Finishing it takes over only Limine's fallback loader, and a finish that
# can't start leaves the switch revertible.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-switch" >"$test_tmp/functions"

echo 0123456789abcdef0123456789abcdef >"$test_tmp/machine-id"
echo 11111111-1111-1111-1111-111111111111 >"$test_tmp/boot-id"
machine=01234567

run() {
  bash -c '
    set -euo pipefail
    source "$1/functions"
    LIMINE_GUARD=$1/limine-entry-tool.d/zz-omarchy-boot-switch.conf
    LIMINE_SYSTEM_DIR=$1/limine-entry-tool.d.system LIMINE_CONFIG_FILE=$1/limine-entry-tool.conf
    LIMINE_CONFIG_DIR=$1/limine-entry-tool.d LIMINE_DEFAULTS=$1/default-limine
    STORE=$1/store ESP=$1/esp EFI_ARCH=x64 LOADER_PATH="\\EFI\\systemd\\systemd-bootx64.efi" LOADER_LABEL="Omarchy Boot"
    SNAPSHOTS=$1/snapshots MACHINE_ID_FILE=$1/machine-id BOOT_ID_FILE=${BOOT_ID_FILE:-$1/boot-id} FALLBACK=EFI/BOOT/BOOTX64.EFI LOADER_SOURCE=$1/systemd-bootx64.efi
    mkdir -p "$STORE"
    eval "$2"
  ' _ "$test_tmp" "$1"
}

new_esp() {
  rm -rf "$test_tmp/esp" "$test_tmp/store" "$test_tmp/limine-entry-tool.d" "$test_tmp/limine-entry-tool.d.system"
  rm -f "$test_tmp/limine-entry-tool.conf" "$test_tmp/default-limine"
  mkdir -p "$test_tmp/esp/EFI/Linux"
}

# Another installation's systemd-boot, there before the switch.
new_esp
mkdir -p "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader"
printf 'theirs\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
printf 'default theirs\n' >"$test_tmp/esp/loader/loader.conf"
printf 'theirs\n' >"$test_tmp/esp/EFI/Linux/other-os.efi"
run 'backup_esp
  printf "ours\n" >"$ESP/EFI/systemd/systemd-bootx64.efi"
  printf "default omarchy\n" >"$ESP/loader/loader.conf"
  printf "ours\n" >"$ESP/EFI/Linux/omarchy-'"$machine"'-linux-omarchy-abc.efi"
  # A second staging, after a failed trial, must not back up the switch'"'"'s own files.
  backup_esp
  restore_esp' || fail "the revert restores the ESP"
[[ $(<"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi") == theirs ]] || fail "the other installation's loader comes back"
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default theirs" ]] || fail "the other installation's loader.conf comes back"
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$machine-linux-omarchy-abc.efi ]] || fail "this machine's boot images go"
[[ -f $test_tmp/esp/EFI/Linux/other-os.efi ]] || fail "the other installation's boot image stays"
pass "a revert gives another installation back its systemd-boot files"

# Nothing there before: the revert leaves no systemd-boot behind.
new_esp
run 'backup_esp
  mkdir -p "$ESP/EFI/systemd" "$ESP/loader"
  printf "ours\n" >"$ESP/EFI/systemd/systemd-bootx64.efi"
  printf "default omarchy\n" >"$ESP/loader/loader.conf"
  restore_esp' || fail "the revert cleans a fresh ESP"
[[ ! -e $test_tmp/esp/EFI/systemd && ! -e $test_tmp/esp/loader/loader.conf ]] || fail "systemd-boot's files leave an ESP that had none"
pass "a revert takes systemd-boot off an ESP that had none"

# Staging stopped before it backed up the ESP (the command line didn't
# convert): the switch put nothing there, so revert takes nothing away.
new_esp
mkdir -p "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader"
printf 'theirs\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
printf 'default theirs\n' >"$test_tmp/esp/loader/loader.conf"
run 'state_set backend limine; restore_esp' || fail "the revert runs before anything was staged"
[[ $(<"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi") == theirs && $(<"$test_tmp/esp/loader/loader.conf") == "default theirs" ]] ||
  fail "another installation's systemd-boot stays when staging stopped early"
pass "a revert after staging stopped early leaves another installation's systemd-boot alone"

# The boot entry: one the firmware already had is reused and not marked as
# the switch's, so revert leaves it; one the switch creates is marked.
new_esp
run 'boot_entry_for() { echo 0004; }
  efibootmgr() { echo "efibootmgr must not run" >&2; return 1; }
  [[ $(loader_entry) == 0004 ]]
  [[ -z $(state_get loader_entry_created) ]]' || fail "an existing entry is reused without being marked"
pass "a boot entry another installation made isn't marked for deletion"

new_esp
run 'created=$1/created
  boot_entry_for() { [[ -f $created ]] && echo 0007 || true; }
  findmnt() { echo /dev/nvme0n1p1; }
  lsblk() { case $2 in PKNAME) echo nvme0n1 ;; PARTN) echo 1 ;; esac; }
  efibootmgr() { touch "$created"; }
  [[ $(loader_entry) == 0007 ]]
  [[ $(state_get loader_entry_created) == 1 ]]' || fail "a created entry is marked"
pass "a boot entry the switch creates is marked as its own"

# A call without active still takes only an active entry at the exact path:
# an inactive entry or a stale .bak beside it is not a working boot route.
new_esp
run 'esp_partuuid() { echo abcd-1234; }
  efibootmgr() { printf "%s\n" "BootOrder: 0001,0004" \
    "Boot0001* Limine HD(1,GPT,abcd-1234,0,1)/File(\\EFI\\limine\\limine_x64.efi.bak)" \
    "Boot0002  Limine HD(1,GPT,abcd-1234,0,1)/File(\\EFI\\limine\\limine_x64.efi)" \
    "Boot0004* Limine HD(1,GPT,abcd-1234,0,1)/File(\\EFI\\limine\\limine_x64.efi)"; }
  [[ $(boot_entry_for "\\EFI\\limine\\limine_x64.efi") == 0004 ]]' ||
  fail "boot_entry_for accepted an inactive entry or a stale .bak path"
pass "boot_entry_for requires an active entry at the exact path without active"

# Cleanup may delete the old Limine entry even when disabled, while a disabled
# entry still never counts as a boot route.
new_esp
run 'esp_partuuid() { echo abcd-1234; }
  efibootmgr() { printf "%s\n" "BootOrder: 0004" \
    "Boot0004  Limine HD(1,GPT,abcd-1234,0,1)/File(\\EFI\\limine\\limine_x64.efi)"; }
  [[ $(boot_entry_for "\\EFI\\limine\\limine_x64.efi" any) == 0004 ]]
  [[ -z $(boot_entry_for "\\EFI\\limine\\limine_x64.efi" active) ]]
  [[ -z $(boot_entry_for "\\EFI\\limine\\limine_x64.efi") ]]' ||
  fail "inactive Limine entries were not limited to the cleanup lookup"
pass "inactive Limine entries are returned only for cleanup, never as boot routes"

# A finish that finds no package to install hasn't started: revert still
# works, and the user is told.
new_esp
status=0
run 'state_set phase promoted; finalize' 2>/dev/null || status=$?
((status == 1)) || fail "a finish without the package stops" "exit $status"
[[ -z $(run 'state_get final_step') && $(run 'state_get notice_key') == finishNoPackage ]] ||
  fail "a finish without the package records no step and leaves a notice" "$(cat "$test_tmp/store/state")"
pass "a finish that can't find its package leaves the switch revertible"

# The finish's last step takes over the fallback loader when it is Limine's,
# whatever version that is now, and leaves another system's.
printf 'systemd-boot\n' >"$test_tmp/systemd-bootx64.efi"
finish_esp() {
  new_esp
  mkdir -p "$test_tmp/esp/EFI/BOOT"
  printf '%s\n' "$1" >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  run 'state_set final_step snapshot
    boot_entry_for() { :; }
    notice() { :; }
    finalize' || fail "the finish's last step runs"
  cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
}
[[ $(finish_esp 'Limine 10.1 (upgraded since staging)') == systemd-boot ]] || fail "Limine's fallback loader becomes systemd-boot"
[[ $(finish_esp 'Windows Boot Manager') == "Windows Boot Manager" ]] || fail "another system's fallback loader stays"
pass "the finish replaces Limine's fallback loader and only Limine's"

# On a shared Windows ESP, a Limine fallback left in place would boot nothing
# once the finish deletes Limine's config and images: it becomes systemd-boot
# too, while a Windows fallback stays Windows'.
new_esp
mkdir -p "$test_tmp/esp/EFI/BOOT" "$test_tmp/esp/EFI/Microsoft/Boot"
printf 'Limine 12.12.0\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
run 'state_set final_step snapshot
  boot_entry_for() { :; }
  notice() { :; }
  finalize' || fail "the finish runs on a shared ESP with Limine's fallback"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == systemd-boot ]] ||
  fail "Limine's fallback on a shared ESP stays after its config and images go" "$(cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI")"
new_esp
mkdir -p "$test_tmp/esp/EFI/BOOT" "$test_tmp/esp/EFI/Microsoft"
printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
run 'state_set final_step snapshot
  boot_entry_for() { :; }
  notice() { :; }
  finalize' || fail "the finish runs on a shared ESP with Windows' fallback"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == "Windows Boot Manager" ]] ||
  fail "another system's fallback stays on a shared ESP" "$(cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI")"
pass "the finish replaces Limine's fallback on a shared ESP and leaves Windows' fallback"

# A disabled Limine boot entry still points at the loader the finish deletes.
# The cleanup lookup must find it and remove its NVRAM record.
new_esp
mkdir -p "$test_tmp/esp/EFI/limine"
printf 'Limine 12.12.0\n' >"$test_tmp/esp/EFI/limine/limine_x64.efi"
run 'state_set final_step snapshot
  notice() { :; }
  esp_partuuid() { echo abcd-1234; }
  efibootmgr() {
    if [[ ${2:-} == --delete-bootnum ]]; then echo "$*" >"$STORE/deleted"
    else printf "%s\n" "BootOrder: 0004" "Boot0004  Limine HD(1,GPT,abcd-1234,0,1)/File(\\EFI\\limine\\limine_x64.efi)"; fi
  }
  finalize' || fail "the finish runs with a disabled Limine entry"
[[ $(<"$test_tmp/store/deleted") == "--quiet --delete-bootnum --bootnum 0004" ]] ||
  fail "finalization left the disabled Limine boot entry behind" "$(cat "$test_tmp/store/deleted" 2>&1)"
[[ ! -e $test_tmp/esp/EFI/limine && $(sed -n 's/^phase=//p' "$test_tmp/store/state" | tail -1) == active ]] ||
  fail "finalization did not remove Limine's files or set active" "$(cat "$test_tmp/store/state")"
pass "finalization deletes a disabled Limine boot entry after removing its files"

# The finish deletes the snapshots taken on Limine, which have no boot image,
# and keeps the ones systemd-boot can start.
new_esp
mkdir -p "$test_tmp"/snapshots/{7,8,12}/snapshot
echo image >"$test_tmp/snapshots/8/omarchy-boot-image"
run 'state_set final_step snapshot
  boot_entry_for() { :; }
  notice() { :; }
  snapper() { echo "$*" >"$STORE/snapper"; }
  finalize' || fail "the finish deletes the Limine snapshots"
[[ $(cat "$test_tmp/store/snapper") == "-c root delete 12 7" ]] ||
  fail "only snapshots without a boot image are deleted" "$(cat "$test_tmp/store/snapper")"
pass "the finish deletes the snapshots systemd-boot can't start"

# A trial that came up puts its entry first, also when the boot order has
# nothing else in it.
new_esp
run 'state_set phase trial; state_set loader_entry 0001
  started_by_systemd_boot() { :; }
  boot_current() { echo 0001; }
  live_root() { :; }
  omarchy-boot-sync() { :; }
  efibootmgr() { if [[ ${2:-} == --bootorder ]]; then echo "$3" >"$STORE/order"; else printf "BootOrder: 0001\nBoot0001* Omarchy Boot\n"; fi; }
  confirm' || fail "the trial is confirmed"
[[ $(<"$test_tmp/store/order") == 0001 ]] || fail "the boot order has no empty entry" "$(cat "$test_tmp/store/order")"
pass "promoting the trial sets a boot order without a trailing comma"

# Firmware that keeps its own boot order goes on starting the fallback loader
# on the ESP. Promoting takes over Limine's fallback copy so the next boot
# starts systemd-boot on that path; revert puts Limine's copy back. Another
# system's fallback loader is left alone.
fallback=$test_tmp/esp/EFI/BOOT/BOOTX64.EFI
trial_esp() {
  new_esp
  mkdir -p "$test_tmp/esp/EFI/"{BOOT,limine,systemd}
  printf 'Limine 12.12.0\n' >"$fallback"
  cp "$fallback" "$test_tmp/esp/EFI/limine/limine_x64.efi"
  cp "$test_tmp/systemd-bootx64.efi" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
}

trial_esp
run 'state_set phase trial; state_set loader_entry 0001; state_set esp_backed_up 1
  boot_entry_for() { echo 0004; }
  started_by_systemd_boot() { :; }
  boot_current() { echo 0001; }
  live_root() { :; }
  omarchy-boot-sync() { :; }
  efibootmgr() { if [[ ${2:-} == --bootorder ]]; then echo "$3" >"$STORE/order"; else printf "BootOrder: 0001\nBoot0001* Omarchy Boot\n"; fi; }
  confirm' || fail "promoting the trial takes over Limine's fallback loader"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == systemd-boot &&
  $(<"$test_tmp/store/backup/limine-fallback") == "Limine 12.12.0" &&
  $(run 'state_get fallback_taken') == "$(sha256sum <"$fallback" | cut -d" " -f1)" ]] ||
  fail "promotion puts systemd-boot at the fallback path and keeps Limine's copy" "$(cat "$test_tmp/store/state")"
grep -qx ENABLE_LIMINE_FALLBACK=no "$test_tmp/limine-entry-tool.d/zz-omarchy-boot-switch.conf" || fail "Limine updates must leave the fallback alone"
run 'restore_esp' || fail "the revert restores the ESP"
[[ ! -L $test_tmp/limine-entry-tool.d/zz-omarchy-boot-switch.conf ]] || fail "revert lets Limine update its fallback again"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == "Limine 12.12.0" ]] || fail "revert puts Limine's fallback loader back"
pass "promoting takes over Limine's fallback loader and revert puts it back"

# A higher-priority owner setting (/etc/default/limine, as a pre-mounted ISO
# install writes) leaves ENABLE_LIMINE_FALLBACK=yes above our drop-in: Limine
# reclaims the fallback on upgrade, so promotion leaves the configured file
# alone and removes its temporary drop-in rather than overriding the owner.
trial_esp
mkdir -p "$test_tmp/limine-entry-tool.d"
printf 'ENABLE_LIMINE_FALLBACK=no\n' >"$test_tmp/limine-entry-tool.d/omarchy-defaults.conf"
printf 'ENABLE_LIMINE_FALLBACK=yes\n' >"$test_tmp/default-limine"
run 'state_set esp_backed_up 1; boot_entry_for() { echo 0004; }; take_over_fallback' ||
  fail "promotion runs with an effective Limine fallback setting"
[[ $(<"$fallback") == "Limine 12.12.0" &&
  ! -e $test_tmp/store/backup/limine-fallback &&
  ! -e $test_tmp/store/backup/limine-switch.conf &&
  -z $(run 'state_get fallback_taken') &&
  ! -e $test_tmp/limine-entry-tool.d/zz-omarchy-boot-switch.conf ]] ||
  fail "promotion took over a fallback Limine still reclaims" "$(cat "$test_tmp/store/state")"
pass "promotion skips fallback takeover when the effective ENABLE_LIMINE_FALLBACK stays yes"

# With the effective setting unset, explicitly no, or yes only below our
# drop-in, takeover proceeds and the guard keeps Limine's updater off it.
for case in unset no lower-yes; do
  trial_esp
  case $case in
  no) printf 'ENABLE_LIMINE_FALLBACK=no\n' >"$test_tmp/default-limine" ;;
  lower-yes)
    mkdir -p "$test_tmp/limine-entry-tool.d"
    printf 'ENABLE_LIMINE_FALLBACK=yes\n' >"$test_tmp/limine-entry-tool.d/omarchy-defaults.conf"
    ;;
  esac
  run 'state_set esp_backed_up 1; boot_entry_for() { echo 0004; }; take_over_fallback' ||
    fail "promotion takes over the fallback when ENABLE_LIMINE_FALLBACK is $case"
  [[ $(<"$fallback") == systemd-boot && -n $(run 'state_get fallback_taken') &&
    $(readlink "$test_tmp/limine-entry-tool.d/zz-omarchy-boot-switch.conf") == "$test_tmp/store/backup/limine-switch.conf" ]] ||
    fail "promotion did not take over a fallback Limine leaves alone ($case)" "$(cat "$test_tmp/store/state")"
done
pass "promotion takes over the fallback when ENABLE_LIMINE_FALLBACK is unset or no"

# An interrupted copy must leave the last complete loader in place, including
# when the user reverts immediately after a failed backup.
for stop in backup promote restore; do
  trial_esp
  STOP=$stop run 'state_set esp_backed_up 1
    boot_entry_for() { echo 0004; }
    if [[ $STOP == "restore" ]]; then take_over_fallback; fi
    install() {
      local dst=${@: -1}
      if [[ $STOP == "backup" && $dst == "$STORE"/backup/* || $STOP != "backup" && $dst == "$ESP"/EFI/BOOT/* ]]; then
        printf "partial" >"$dst"
        return 1
      fi
      command install "$@"
    }
    if [[ $STOP == "restore" ]]; then restore_esp; else take_over_fallback; fi' &&
    fail "a failed $stop copy stops the switch"
  if [[ $stop == "backup" ]]; then run 'restore_esp'; fi
  expected="Limine 12.12.0"
  if [[ $stop == "restore" ]]; then expected=systemd-boot; fi
  [[ $(<"$fallback") == "$expected" ]] || fail "a failed $stop keeps the working fallback loader"
done
pass "incomplete backups, promotions and restores never replace a working loader"

# The interrupted restore above left the last free space in its staging file.
run 'df() { if [[ -e $ESP/$FALLBACK.new ]]; then echo 0; else command df "$@"; fi; }
  restore_esp' || fail "revert can retry on an ESP with room for only one staged copy"
[[ $(<"$fallback") == "Limine 12.12.0" ]] || fail "retry did not restore Limine"
pass "a retry reclaims the interrupted restore before checking free space"

trial_esp
run 'state_set esp_backed_up 1; boot_entry_for() { echo 0004; }; take_over_fallback'
printf 'Windows Boot Manager\n' >"$fallback"
run 'restore_esp'
[[ $(<"$fallback") == "Windows Boot Manager" ]] || fail "revert overwrote another system’s replacement"
pass "revert leaves a fallback another system replaced after promotion"

trial_esp
run 'esp_partuuid() { echo abcd-1234; }
  efibootmgr() {
    printf "%s\n" "BootOrder: 0001,0002,0003" \
      "Boot0001  Limine HD(1,GPT,abcd-1234,0,1)/\EFI\limine\limine_x64.efi" \
      "Boot0002* Limine HD(1,GPT,abcd-1234,0,1)/\EFI\limine\limine_x64.efi.bak" \
      "Boot0004* Limine HD(1,GPT,abcd-1234,0,1)/\EFI\limine\limine_x64.efi"
    if [[ -n ${valid:-} ]]; then echo "Boot0003* Limine HD(1,GPT,ABCD-1234,0,1)/File(\EFI\LIMINE\LIMINE_X64.EFI)"; fi
  }
  take_over_fallback
  cmp "$ESP/$FALLBACK" "$ESP/EFI/limine/limine_x64.efi"
  valid=1
  take_over_fallback
  cmp "$ESP/$FALLBACK" "$LOADER_SOURCE"' || fail "takeover requires a usable Limine entry in BootOrder"
pass "inactive, stale and unordered entries do not count as a second route to Limine"

trial_esp
run 'state_set esp_backed_up 1; boot_entry_for() { echo 0004; }; take_over_fallback
  echo updated >"$LOADER_SOURCE.signed"
  cp "$LOADER_SOURCE.signed" "$ESP/$FALLBACK"
  if fallback_is_ours; then exit 1; fi
  cp "$LOADER_SOURCE.signed" "$ESP/EFI/systemd/systemd-bootx64.efi"
  fallback_is_ours
  restore_esp' || fail "both updated copies must match the packaged loader"
[[ $(<"$fallback") == "Limine 12.12.0" ]] || fail "revert restores Limine after a loader update"
pass "a systemd-boot update between boots preserves confirmation and revert"

# With BootCurrent naming the fallback after bootctl refreshed both copies,
# confirm still recognizes the updated fallback as ours and finishes.
echo 22222222-2222-2222-2222-222222222222 >"$test_tmp/boot-id-updated"
trial_esp
BOOT_ID_FILE="$test_tmp/boot-id-updated" \
  run 'state_set phase promoted; state_set loader_entry 0003
    state_set trial_boot_id 11111111-1111-1111-1111-111111111111
    state_set esp_backed_up 1
    boot_entry_for() { echo 0004; }
    take_over_fallback
    echo updated >"$LOADER_SOURCE.signed"
    cp "$LOADER_SOURCE.signed" "$ESP/$FALLBACK"
    cp "$LOADER_SOURCE.signed" "$ESP/EFI/systemd/systemd-bootx64.efi"
    started_by_systemd_boot() { :; }
    boot_current() { echo 0009; }
    efivar_string() {
      case $1 in
      LoaderDevicePartUUID) printf "%s" "afb14d5f-1582-4ec5-8a76-a32bc3d163d5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\BOOT\BOOTX64.EFI" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    finalize() { touch "$STORE/finalized"; }
    confirm' || fail "confirm runs on a promoted boot from an updated fallback loader"
[[ -e $test_tmp/store/finalized ]] ||
  fail "an updated fallback loader matching the live and packaged loader paused confirmation"
pass "an updated fallback loader with fallback BootCurrent confirms the promoted boot"

trial_esp
run 'boot_entry_for() { :; }; take_over_fallback'
[[ $(<"$fallback") == "Limine 12.12.0" ]] || fail "the only Limine boot path must stay"
mkdir "$test_tmp/esp/EFI/Microsoft"
run 'boot_entry_for() { echo 0004; }; take_over_fallback'
[[ $(<"$fallback") == "Limine 12.12.0" ]] || fail "leave the fallback on a Windows ESP alone"
pass "early takeover needs a separate Limine boot entry and a dedicated ESP"

trial_esp
printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
run 'boot_entry_for() { echo 0004; }; take_over_fallback' || fail "take_over_fallback runs on another system's fallback loader"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == "Windows Boot Manager" &&
  ! -e $test_tmp/store/backup/limine-fallback &&
  -z $(run 'state_get fallback_taken') ]] ||
  fail "another system's fallback loader stays, with nothing recorded"
pass "promoting leaves a fallback loader that isn't Limine's alone"

# A second boot from our ESP's fallback loader confirms the switch once the
# switch took that path over, even when BootCurrent still names the fallback
# entry rather than the Omarchy Boot entry. Without the takeover it does not.
echo 22222222-2222-2222-2222-222222222222 >"$test_tmp/boot-id-fallback"
for fallback_taken in 1 ""; do
  trial_esp
  if [[ -n $fallback_taken ]]; then
    run 'boot_entry_for() { echo 0004; }; take_over_fallback'
  else
    cp "$test_tmp/systemd-bootx64.efi" "$fallback"
  fi
  BOOT_ID_FILE="$test_tmp/boot-id-fallback" \
    run 'state_set phase promoted; state_set loader_entry 0003
      state_set trial_boot_id 11111111-1111-1111-1111-111111111111
      started_by_systemd_boot() { :; }
      boot_current() { echo 0009; }
      efivar_string() {
        case $1 in
        LoaderDevicePartUUID) printf "%s" "afb14d5f-1582-4ec5-8a76-a32bc3d163d5" ;;
        LoaderImageIdentifier) printf "%s" "\EFI\BOOT\BOOTX64.EFI" ;;
        esac
      }
      findmnt() { echo /dev/nvme0n1p2; }
      lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
      live_root() { :; }
      finalize() { touch "$STORE/finalized"; }
      confirm' || fail "confirm runs on a promoted boot from the fallback loader"
  if [[ -n $fallback_taken ]]; then
    [[ -e $test_tmp/store/finalized ]] || fail "a promoted fallback-loader boot finalizes once the switch took it over" "$(cat "$test_tmp/store/state")"
  else
    [[ ! -e $test_tmp/store/finalized ]] || fail "a promoted fallback-loader boot without the takeover must not finalize"
  fi
done
pass "only a fallback loader the switch took over confirms a promoted boot"

# Some firmwares keep numbers in BootOrder that have no Boot#### entry, and
# efibootmgr refuses an order naming one: setting the order drops them.
run 'efibootmgr() {
    if [[ ${2:-} == --bootorder ]]; then echo "$3" >"$STORE/order"
    else printf "BootOrder: 0002,2002,0001\nBoot0001* EFI Hard Drive\nBoot0002* Limine\n"; fi
  }
  set_boot_order 0002,0001,2001,3002,2002,2004,0000' || fail "a boot order with dangling entries is set"
[[ $(<"$test_tmp/store/order") == 0002,0001 ]] || fail "dangling boot entries are dropped" "$(cat "$test_tmp/store/order")"
pass "a boot order leaves out entries the firmware no longer has"

[[ $(run 'esp_space_needed 1 100') == $((3 * 100 + 32 * 1024 * 1024)) ]] || fail "one kernel needs room for three images"
[[ $(run 'esp_space_needed 3 100') == $((4 * 100 + 32 * 1024 * 1024)) ]] || fail "each kernel past two needs room for another image"
pass "the ESP space check counts the installed kernels"

[[ -z $(run 'cmdline_values "$1/no-such-file"') ]] || fail "a missing Limine config has no command line"
pass "a missing Limine config reads as no command line"

# Preflight requires a GPT partition table on the ESP disk: MBR (dos), other
# non-GPT schemes, and unreadable partition table types are refused before
# staging writes to the boot store, ESP, or NVRAM.
run_gpt_preflight() {
  new_esp
  touch "$test_tmp/systemd-bootx64.efi"
  ESP_MOUNTS=$1 LSBLK_BODY=$2 run '
    BOOT=$ESP PARTITIONS_ERROR="" OMARCHY_PROVISIONING_KEY=$1/no-provisioning-key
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
  '
}

out=$(run_gpt_preflight "vfat /dev/vda1" 'printf "dos\n"')
if ! grep -Fq "isn't on a GPT disk (found MBR/dos)" <<<"$out" ||
  ! grep -Fq "systemd-boot requires GPT" <<<"$out"; then
  fail "preflight refuses an MBR (dos) ESP upfront" "$out"
fi
pass "preflight refuses an MBR (dos) ESP with an actionable GPT message"

for lsblk_cmd in 'printf "\n"' 'return 1'; do
  out=$(run_gpt_preflight "vfat /dev/vda1" "$lsblk_cmd")
  grep -Fq "isn't on a GPT disk (found unknown)" <<<"$out" ||
    fail "preflight fails closed when PTTYPE is empty or unreadable ($lsblk_cmd)" "$out"
done
pass "preflight fails closed when ESP partition table type is empty or unreadable"

out=$(run_gpt_preflight "vfat /dev/vda1" 'printf "mac\n"')
grep -Fq "isn't on a GPT disk (found mac)" <<<"$out" ||
  fail "preflight refuses non-GPT partition table types" "$out"
pass "preflight refuses non-GPT partition table types"

out=$(run_gpt_preflight "vfat /dev/vda1[/subdir]" '
  [[ ${*: -1} == "/dev/vda1" ]] || { echo "unexpected lsblk target: $*" >&2; return 1; }
  printf "gpt\n"
')
if grep -qE "GPT|isn't mounted" <<<"$out"; then
  fail "preflight accepts a GPT ESP and strips bind-mount suffix" "$out"
fi
pass "preflight accepts a GPT ESP and strips bind-mount suffix"

for mounts in "" "ext4 /dev/vda1" $'autofs systemd-1\nvfat /dev/vda1'; do
  out=$(run_gpt_preflight "$mounts" 'echo "lsblk must not run when ESP is not a single vfat mount" >&2; return 99')
  grep -Fq "The EFI system partition isn't mounted at $test_tmp/esp." <<<"$out" ||
    fail "preflight reports missing single vfat ESP ($mounts)" "$out"
  if grep -Fq "GPT" <<<"$out"; then
    fail "preflight must not emit a GPT error when ESP is not a single vfat mount ($mounts)" "$out"
  fi
done
pass "preflight skips the GPT check when the ESP is not a single vfat mount"

# The boot store's fstab entry copies the root's, naming @omarchy-boot; a
# subvolid= the root's carries would select the root instead, so it goes.
for root_options in subvolid=256,subvol=/@ rw,subvolid=256,subvol=/@,compress=zstd subvol=@,subvolid=256 rw,subvol=/@; do
  entry=$(run 'store_fstab_entry <<<"UUID=x / btrfs '"$root_options"' 0 0"')
  options=$(awk '{ print $4 }' <<<"$entry")
  [[ $(awk '{ print $2 }' <<<"$entry") == /var/lib/omarchy/boot && ,$options, == *,subvol=/@omarchy-boot,* && $options != *subvolid=* ]] ||
    fail "the store's entry selects @omarchy-boot from root options $root_options" "$entry"
done
pass "the boot store's fstab entry selects @omarchy-boot, never the root's subvolid"

# backup_esp flushes the backed-up loader files and directories before
# recording esp_backed_up=1, so a power loss never leaves the flag ahead of the
# backups revert relies on.
new_esp
mkdir -p "$test_tmp/bin" "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader"
cat >"$test_tmp/bin/sync" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >>"$SYNC_LOG"
SH
chmod +x "$test_tmp/bin/sync"
printf 'theirs\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
printf 'default theirs\n' >"$test_tmp/esp/loader/loader.conf"
: >"$test_tmp/sync.log"
PATH="$test_tmp/bin:$PATH" SYNC_LOG="$test_tmp/sync.log" run 'backup_esp' || fail "backup_esp runs with sync logged"
backup_loader_line=$(grep -n 'backup/esp/systemd/systemd-bootx64\.efi$' "$test_tmp/sync.log" | cut -d: -f1 | head -1)
backup_conf_line=$(grep -n 'backup/esp/loader\.conf$' "$test_tmp/sync.log" | cut -d: -f1 | head -1)
backup_esp_dir_line=$(grep -n 'backup/esp$' "$test_tmp/sync.log" | cut -d: -f1 | head -1)
backup_dir_line=$(grep -n 'store/backup$' "$test_tmp/sync.log" | cut -d: -f1 | head -1)
state_line=$(grep -n 'store/state\.' "$test_tmp/sync.log" | cut -d: -f1 | head -1)
[[ -n $backup_loader_line && -n $backup_conf_line && -n $backup_esp_dir_line && -n $backup_dir_line && -n $state_line ]] &&
  ((backup_loader_line < state_line && backup_conf_line < state_line && backup_esp_dir_line < state_line && backup_dir_line < state_line)) ||
  fail "backup_esp syncs the backup files and directories before writing esp_backed_up" "$(cat "$test_tmp/sync.log")"
pass "backup_esp flushes loader backups before recording esp_backed_up"

# A Limine boot while promoted fails the switch back to Limine, unless the
# finish has begun removing Limine: then systemd-boot goes first again.
mkdir -p "$test_tmp/bin"
printf '#!/bin/bash\nif [[ $# == 0 ]]; then printf "Boot0001* A\\nBoot0002* B\\nBoot0004* Omarchy Boot\\n"; else echo "$*" >>"$EFI_LOG"; fi\n' >"$test_tmp/bin/efibootmgr"
chmod +x "$test_tmp/bin/efibootmgr"
for final_step in "" packages; do
  new_esp
  : >"$test_tmp/efi.log"
  run 'export PATH='"$test_tmp/bin"':$PATH EFI_LOG='"$test_tmp/efi.log"'
    state_set phase promoted; state_set loader_entry 0004; state_set boot_order 0001,0002
    [[ -z "'"$final_step"'" ]] || state_set final_step "'"$final_step"'"
    started_by_systemd_boot() { return 1; }; boot_current() { echo 0001; }; boot_order() { echo 0001,0004,0002; }
    confirm' || fail "confirm runs on a Limine boot while promoted (final_step=$final_step)"
  phase=$(sed -n 's/^phase=//p' "$test_tmp/store/state" | tail -1)
  notice=$(sed -n 's/^notice_key=//p' "$test_tmp/store/state" | tail -1)
  if [[ -z $final_step ]]; then
    [[ $phase == trial-failed && $notice == firmwareKeptLimine ]] || fail "before the finish, a Limine boot fails the switch" "$phase $notice"
    grep -qx -- '--quiet --bootorder 0001,0002' "$test_tmp/efi.log" || fail "the machine's boot order comes back" "$(cat "$test_tmp/efi.log")"
  else
    [[ $phase == promoted && $notice == finishInterrupted ]] || fail "after the finish began, the switch stays promoted" "$phase $notice"
    grep -qx -- '--quiet --bootorder 0004,0001,0002' "$test_tmp/efi.log" || fail "systemd-boot goes first again" "$(cat "$test_tmp/efi.log")"
  fi
done
pass "a Limine boot while promoted fails the switch only before the finish began removing Limine"

# Some firmware (Dell XPS 16 BIOS 1.12.0) honours BootNext into systemd-boot
# but reports BootCurrent: 0000. Matching LoaderDevicePartUUID and
# LoaderImageIdentifier against this ESP and loader path confirms the trial
# boot, while a promoted state without a recorded trial_boot_id still requires
# BootCurrent to match before Limine goes.
cat >"$test_tmp/bin/efibootmgr" <<'SH'
#!/bin/bash
if [[ ${2:-} == --bootorder ]]; then
  echo "$*" >>"$EFI_LOG"
  exit 0
fi
if [[ -n ${EFI_FAIL:-} ]]; then
  exit 1
fi
printf 'BootCurrent: %s\nBootOrder: %s\n' "${EFI_CURRENT:-0000}" "${EFI_ORDER:-0001,0002}"
for n in ${EFI_ENTRIES-0000 0001 0002 0003 0004}; do printf 'Boot%s* Entry\n' "$n"; done
SH
chmod +x "$test_tmp/bin/efibootmgr"

new_esp
: >"$test_tmp/efi.log"
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0000 EFI_ORDER=0001,0002 \
  run 'state_set phase trial; state_set loader_entry 0003
    efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "AFB14D5F-1582-4EC5-8A76-A32BC3D163D5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    omarchy-boot-sync() { :; }
    confirm' || fail "confirm runs on a trial boot with stale BootCurrent"
[[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == promoted &&
  $(sed -n "s/^notice_key=//p" "$test_tmp/store/state" | tail -1) == trialUp ]] ||
  fail "a trial boot from our ESP and loader promotes despite BootCurrent 0000" "$(cat "$test_tmp/store/state")"
grep -qx -- "--quiet --bootorder 0003,0001,0002" "$test_tmp/efi.log" ||
  fail "promoting with stale BootCurrent puts the loader entry first" "$(cat "$test_tmp/efi.log")"
pass "a trial boot from our ESP and loader promotes even when firmware reports BootCurrent 0000"

# If the saved systemd-boot entry disappeared after boot, stale BootCurrent must
# not promote the trial with a BootOrder that omits it.
new_esp
: >"$test_tmp/efi.log"
status=0
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0000 EFI_ORDER=0001,0002 EFI_ENTRIES="0000 0001 0002" \
  run 'state_set phase trial; state_set loader_entry 0003
    efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "AFB14D5F-1582-4EC5-8A76-A32BC3D163D5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    omarchy-boot-sync() { :; }
    confirm' 2>/dev/null || status=$?
((status != 0)) && [[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == trial && ! -s $test_tmp/efi.log ]] ||
  fail "a missing loader entry fails before writing BootOrder or promoting" "exit=$status $(cat "$test_tmp/store/state") $(cat "$test_tmp/efi.log")"
pass "a trial boot with stale BootCurrent refuses to promote when firmware dropped its loader entry"

new_esp
PATH="$test_tmp/bin:$PATH" EFI_CURRENT=0000 \
  run 'state_set phase promoted; state_set loader_entry 0003
    efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "afb14d5f-1582-4ec5-8a76-a32bc3d163d5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    finalize() { touch "$STORE/finalized"; }
    confirm' || fail "confirm runs on a promoted boot with stale BootCurrent"
[[ ! -e $test_tmp/store/finalized && $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == promoted ]] ||
  fail "a promoted boot without trial_boot_id and with stale BootCurrent must not finalize"
pass "a promoted boot without trial_boot_id still requires BootCurrent to match before removing Limine"

new_esp
: >"$test_tmp/efi.log"
status=0
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_FAIL=1 \
  run 'state_set phase trial; state_set loader_entry 0003
    efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "afb14d5f-1582-4ec5-8a76-a32bc3d163d5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    omarchy-boot-sync() { :; }
    confirm' 2>/dev/null || status=$?
((status != 0)) && [[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == trial && ! -s $test_tmp/efi.log ]] ||
  fail "a failed efibootmgr read stops trial confirmation without promoting" "exit=$status $(cat "$test_tmp/store/state")"
pass "a failed efibootmgr read stops trial confirmation without falling back"

for bad_case in \
  '11111111-2222-3333-4444-555555555555|\EFI\systemd\systemd-bootx64.efi|another ESP' \
  'afb14d5f-1582-4ec5-8a76-a32bc3d163d5|\EFI\BOOT\BOOTX64.EFI|fallback loader' \
  'afb14d5f-1582-4ec5-8a76-a32bc3d163d5|/EFI/systemd/systemd-bootx64.efi|leading forward-slash loader path' \
  'afb14d5f-1582-4ec5-8a76-a32bc3d163d5|EFI/systemd/systemd-bootx64.efi|forward-slash loader path' \
  '||missing loader variables'; do
  IFS="|" read -r bad_uuid bad_image bad_label <<<"$bad_case"
  new_esp
  : >"$test_tmp/efi.log"
  PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0000 EFI_ORDER=0001,0002 \
    BAD_UUID="$bad_uuid" BAD_IMAGE="$bad_image" \
    run 'state_set phase trial; state_set loader_entry 0003
      efivar_string() {
        case $1 in
        LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
        LoaderDevicePartUUID) printf "%s" "$BAD_UUID" ;;
        LoaderImageIdentifier) printf "%s" "$BAD_IMAGE" ;;
        esac
      }
      findmnt() { echo /dev/nvme0n1p2; }
      lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
      live_root() { :; }
      omarchy-boot-sync() { :; }
      confirm' || fail "confirm runs on mismatched loader ($bad_label)"
  [[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == trial && ! -s $test_tmp/efi.log ]] ||
    fail "stale BootCurrent with $bad_label must not promote" "$(cat "$test_tmp/store/state") $(cat "$test_tmp/efi.log")"
done
pass "stale BootCurrent does not promote another ESP, the fallback loader, or missing loader variables"

# An install beside an XBOOTLDR partition puts systemd-boot on Windows' ESP and
# never takes the firmware's fallback path there, even where it is empty.
new_esp
rm -rf "$test_tmp/xbootldr"
mkdir -p "$test_tmp/xbootldr"
printf 'systemd-boot\n' >"$test_tmp/systemd-bootx64.efi"
run 'OMARCHY_BOOT_ESP=$1/esp OMARCHY_BOOT_XBOOTLDR=$1/xbootldr OMARCHY_BOOT_STORE=$STORE
  eval "$(sed -n "/^set -euo pipefail\$/,/^die() {\$/p" "$ROOT/bin/omarchy-boot-switch" | sed "\$d")"
  LOADER_SOURCE=$1/systemd-bootx64.efi
  findmnt() { [[ $* == *FSTYPE* ]] && echo vfat || echo "dev${*: -1}"; }; stat() { echo btrfs; }; mountpoint() { return 1; }
  omarchy-boot-backend() { echo systemd-boot; }; omarchy-boot-partitions() { [[ -z ${PARTITIONS_REFUSE:-} ]]; }
  create_store() { :; }; adopt_cmdline() { :; }; systemctl() { :; }; systemd-detect-virt() { return 1; }
  install_loader() { install -Dm644 "$LOADER_SOURCE" "$ESP/EFI/systemd/systemd-bootx64.efi"; }
  omarchy-boot-rebuild() { :; }
  omarchy-boot-sync() { echo "$*" >>"$STORE/sync"; }
  install_fresh --no-efi-register' || fail "the install runs beside an XBOOTLDR partition"
[[ ! -e $test_tmp/esp/EFI/BOOT ]] || fail "the fallback path on Windows' ESP stays untouched" "$(find "$test_tmp/esp")"
grep -qx windows "$test_tmp/store/sync" || fail "the install shows Windows in the menu from the first boot" "$(cat "$test_tmp/store/sync")"
pass "an install beside an XBOOTLDR partition leaves Windows' fallback loader path alone"

# Another system's systemd-boot already on Windows' ESP is kept before the
# install's loader and loader.conf replace it, once per installation.
install_split() {
  run 'OMARCHY_BOOT_ESP=$1/esp OMARCHY_BOOT_XBOOTLDR=$1/xbootldr OMARCHY_BOOT_STORE=$STORE
    eval "$(sed -n "/^set -euo pipefail\$/,/^die() {\$/p" "$ROOT/bin/omarchy-boot-switch" | sed "\$d")"
    LOADER_SOURCE=$1/systemd-bootx64.efi
    findmnt() { [[ $* == *FSTYPE* ]] && echo vfat || echo "dev${*: -1}"; }; stat() { echo btrfs; }; mountpoint() { return 1; }
    omarchy-boot-backend() { echo systemd-boot; }; omarchy-boot-partitions() { [[ -z ${PARTITIONS_REFUSE:-} ]]; }
    create_store() { :; }; adopt_cmdline() { :; }; systemctl() { :; }; systemd-detect-virt() { return 1; }
    install_loader() {
      install -Dm644 "$LOADER_SOURCE" "$ESP/EFI/systemd/systemd-bootx64.efi"
      printf "# omarchy-boot-switch\ntimeout 0\n" >"$ESP/loader/loader.conf"
    }
    omarchy-boot-rebuild() { :; }; omarchy-boot-sync() { :; }
    install_fresh --no-efi-register' >/dev/null
}
new_esp
rm -rf "$test_tmp/xbootldr"
mkdir -p "$test_tmp/xbootldr" "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader"
printf 'theirs\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
printf 'default theirs\n' >"$test_tmp/esp/loader/loader.conf"
install_split || fail "the install runs over another system's systemd-boot"
[[ $(<"$test_tmp/store/backup/esp/systemd/systemd-bootx64.efi") == theirs && $(<"$test_tmp/store/backup/esp/loader.conf") == "default theirs" ]] ||
  fail "another system's loader and loader.conf are kept" "$(find "$test_tmp/store")"
# The same installation running again keeps the first backup, not its own files.
install_split || fail "the install runs again in the same store"
[[ $(<"$test_tmp/store/backup/esp/loader.conf") == "default theirs" ]] || fail "a second run doesn't back up the install's own loader.conf over the other system's"
# Another Omarchy's loader.conf carries the same comment as this one's, but a
# fresh store still keeps it: it's another installation's.
rm -rf "$test_tmp/store"
printf '# Written by omarchy-boot-switch\ndefault omarchy-89abcdef-linux.efi\n' >"$test_tmp/esp/loader/loader.conf"
install_split || fail "the install runs over another Omarchy's systemd-boot"
grep -qx 'default omarchy-89abcdef-linux.efi' "$test_tmp/store/backup/esp/loader.conf" ||
  fail "another Omarchy installation's loader.conf is kept" "$(find "$test_tmp/store")"
pass "an install over another system's systemd-boot on the ESP keeps it in the store, even another Omarchy's"

# Windows' fallback is safe even where the layout reads as one ESP: an ESP with
# Windows' boot manager on it never gets the firmware's fallback loader.
new_esp
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"
printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
run 'OMARCHY_BOOT_ESP=$1/esp OMARCHY_BOOT_STORE=$STORE
  eval "$(sed -n "/^set -euo pipefail\$/,/^die() {\$/p" "$ROOT/bin/omarchy-boot-switch" | sed "\$d")"
  LOADER_SOURCE=$1/systemd-bootx64.efi
  findmnt() { [[ $* == *FSTYPE* ]] && echo vfat || echo "dev${*: -1}"; }; stat() { echo btrfs; }; mountpoint() { return 1; }
  omarchy-boot-backend() { echo systemd-boot; }; omarchy-boot-partitions() { [[ -z ${PARTITIONS_REFUSE:-} ]]; }
  create_store() { :; }; adopt_cmdline() { :; }; systemctl() { :; }; systemd-detect-virt() { return 1; }
  install_loader() { :; }; omarchy-boot-rebuild() { :; }; omarchy-boot-sync() { :; }
  install_fresh --no-efi-register' >/dev/null || fail "the install runs on an ESP with Windows on it"
[[ ! -e $test_tmp/esp/EFI/BOOT ]] || fail "no fallback loader goes onto an ESP with Windows' boot manager" "$(find "$test_tmp/esp")"
pass "an install never writes the fallback loader onto an ESP with Windows' boot manager, however the layout read"

# The install writes nothing until omarchy-boot-partitions agrees the named
# partitions are the ESP and the XBOOTLDR partition beside it.
new_esp
rm -rf "$test_tmp/xbootldr"
mkdir -p "$test_tmp/xbootldr"
status=0
PARTITIONS_REFUSE=1 run 'OMARCHY_BOOT_ESP=$1/esp OMARCHY_BOOT_XBOOTLDR=$1/xbootldr OMARCHY_BOOT_STORE=$STORE
  eval "$(sed -n "/^set -euo pipefail\$/,/^die() {\$/p" "$ROOT/bin/omarchy-boot-switch" | sed "\$d")"
  LOADER_SOURCE=$1/systemd-bootx64.efi
  findmnt() { [[ $* == *FSTYPE* ]] && echo vfat || echo "dev${*: -1}"; }; stat() { echo btrfs; }; mountpoint() { return 1; }
  omarchy-boot-backend() { echo systemd-boot; }
  omarchy-boot-partitions() { echo "$*" >"$STORE/asked"; [[ -z ${PARTITIONS_REFUSE:-} ]]; }
  create_store() { mkdir -p "$STORE"; }; adopt_cmdline() { :; }; systemctl() { :; }; systemd-detect-virt() { return 1; }
  install_loader() { touch "$ESP/written"; }; omarchy-boot-rebuild() { :; }; omarchy-boot-sync() { :; }
  install_fresh --no-efi-register' >/dev/null 2>&1 || status=$?
((status != 0)) && [[ ! -e $test_tmp/esp/written ]] || fail "the install refuses before writing"
[[ $(<"$test_tmp/store/asked") == "--expect $test_tmp/esp $test_tmp/xbootldr" ]] || fail "it asks about the partitions it was named" "$(cat "$test_tmp/store/asked")"
pass "an install beside an XBOOTLDR partition writes nothing until the partitions named are the ones there"

# register_trial keeps the original BootOrder first (Limine #1), appends the
# trial entry once at the end so firmwares that ignore BootNext entries absent
# from BootOrder still honour it, and leaves BootOrder untouched when empty.
for order_case in \
  '0001,0002|0001,0002,0003|appends trial entry after original order' \
  '0001,0003,0002|0001,0002,0003|moves existing trial entry to end without duplicating' \
  '3E00,0002|3E00,0002,0003|preserves hex entries like 3E00 that compare numerically equal to 0003'; do
  IFS="|" read -r orig_order expected_order order_label <<<"$order_case"
  new_esp
  : >"$test_tmp/efi.log"
  ORIG_ORDER="$orig_order" EFI_LOG="$test_tmp/efi.log" \
    run 'state_set boot_order "$ORIG_ORDER"
      loader_entry() { echo 0003; }
      efibootmgr() { if (($#)); then echo "$*" >>"$EFI_LOG"; else printf "Boot%s* Entry\n" 0001 0002 0003 3E00; fi; }
      register_trial' || fail "register_trial runs ($order_label)"
  grep -qx -- "--quiet --bootorder $expected_order" "$test_tmp/efi.log" ||
    fail "register_trial $order_label" "$(cat "$test_tmp/efi.log")"
  grep -qx -- "--quiet --bootnext 0003" "$test_tmp/efi.log" ||
    fail "register_trial sets BootNext ($order_label)" "$(cat "$test_tmp/efi.log")"
done
new_esp
: >"$test_tmp/efi.log"
EFI_LOG="$test_tmp/efi.log" \
  run 'loader_entry() { echo 0003; }
    efibootmgr() { echo "$*" >>"$EFI_LOG"; }
    register_trial' || fail "register_trial runs with empty original BootOrder"
! grep -q -- "--bootorder" "$test_tmp/efi.log" && grep -qx -- "--quiet --bootnext 0003" "$test_tmp/efi.log" ||
  fail "register_trial leaves BootOrder untouched when original order is empty" "$(cat "$test_tmp/efi.log")"
pass "register_trial appends the trial entry once at the end of BootOrder while keeping Limine first"

# Repeating confirm on the trial boot itself must never finalize before a reboot,
# even when BootCurrent matches. An unreadable boot_id also refuses stale-BootCurrent
# finalization. Once a new boot starts (boot_id changed), promoted finalizes even
# if firmware still reports stale BootCurrent: 0000.
echo 22222222-2222-2222-2222-222222222222 >"$test_tmp/boot-id-2"
new_esp
: >"$test_tmp/efi.log"
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0003 EFI_ORDER=0001,0002 \
  run 'state_set phase trial; state_set loader_entry 0003
    efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "afb14d5f-1582-4ec5-8a76-a32bc3d163d5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    omarchy-boot-sync() { :; }
    finalize() { touch "$STORE/finalized"; }
    confirm
    # Same boot: repeat confirm must stay promoted even with exact BootCurrent.
    confirm' || fail "repeat confirm runs on the trial boot"
[[ ! -e $test_tmp/store/finalized &&
  $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == promoted &&
  $(sed -n "s/^trial_boot_id=//p" "$test_tmp/store/state" | tail -1) == 11111111-1111-1111-1111-111111111111 ]] ||
  fail "repeat confirm on the same boot must not finalize" "$(cat "$test_tmp/store/state")"
pass "repeat confirm on the trial boot records trial_boot_id and never finalizes early"

PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0000 BOOT_ID_FILE="$test_tmp/no-such-boot-id" \
  run 'efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "AFB14D5F-1582-4EC5-8A76-A32BC3D163D5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    finalize() { touch "$STORE/finalized"; }
    confirm' || fail "confirm runs when boot_id file is unreadable"
[[ ! -e $test_tmp/store/finalized ]] ||
  fail "an unreadable boot_id must not finalize via stale BootCurrent fallback"
pass "an unreadable boot_id refuses stale-BootCurrent finalization"

PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0000 BOOT_ID_FILE="$test_tmp/boot-id-2" \
  run 'efivar_string() {
      case $1 in
      LoaderInfo) printf "%s" "systemd-boot 262.2-1-arch" ;;
      LoaderDevicePartUUID) printf "%s" "AFB14D5F-1582-4EC5-8A76-A32BC3D163D5" ;;
      LoaderImageIdentifier) printf "%s" "\EFI\systemd\systemd-bootx64.efi" ;;
      esac
    }
    findmnt() { echo /dev/nvme0n1p2; }
    lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
    live_root() { :; }
    finalize() { touch "$STORE/finalized"; }
    confirm' || fail "confirm runs on the second boot with stale BootCurrent"
[[ -e $test_tmp/store/finalized ]] ||
  fail "a new promoted boot from our ESP and loader finalizes despite stale BootCurrent 0000" "$(cat "$test_tmp/store/state")"
pass "a new promoted boot from our ESP and loader finalizes even when firmware reports stale BootCurrent 0000"

# finalize keeps the trial pacman hook on disk until pacman -U finishes
# installing omarchy-boot-systemd's replacement hook, so killing pacman or
# losing power mid-transaction never leaves a Limine fallback without it.
new_esp
rm -rf "$test_tmp/snapshots"
mkdir -p "$test_tmp/hooks" "$test_tmp/store/packages" "$test_tmp/snapshots"
printf 'trial-hook\n' >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
printf 'pkg\n' >"$test_tmp/store/packages/omarchy-boot-systemd-4.6.0-1-any.pkg.tar.zst"
status=0
run 'PACMAN_HOOKS_DIR=$1/hooks
  pacman() {
    kill -9 $$
  }
  finalize' 2>/dev/null || status=$?
((status != 0)) && [[ -f $test_tmp/hooks/95-omarchy-boot-trial.hook ]] ||
  fail "interrupting pacman -U keeps 95-omarchy-boot-trial.hook on disk" "exit=$status"
pass "finalize keeps 95-omarchy-boot-trial.hook on disk if pacman -U is killed"

new_esp
rm -rf "$test_tmp/snapshots"
mkdir -p "$test_tmp/hooks" "$test_tmp/store/packages" "$test_tmp/snapshots"
printf 'trial-hook\n' >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
printf 'pkg\n' >"$test_tmp/store/packages/omarchy-boot-systemd-4.6.0-1-any.pkg.tar.zst"
run 'PACMAN_HOOKS_DIR=$1/hooks
  pacman() {
    if [[ $1 == -U ]]; then
      [[ -f $PACMAN_HOOKS_DIR/95-omarchy-boot-trial.hook ]] || { echo "trial hook missing during pacman -U" >&2; return 1; }
    fi
  }
  omarchy-pkg-present() { return 1; }
  snapper() {
    if [[ ${3:-} == create ]]; then
      mkdir -p "$SNAPSHOTS/42/snapshot"
      echo 42
    fi
  }
  omarchy-boot-sync() {
    case $1 in
    pin) printf "img\n" >"$SNAPSHOTS/$2/omarchy-boot-image" ;;
    sync) printf "snapshot-42\tomarchy.efi@snapshot-42\tSnapshot 42\n" >"$STORE/entries" ;;
    esac
  }
  boot_entry_for() { :; }
  notice() { :; }
  finalize' || fail "finalize keeps the trial hook through pacman -U and completes"
[[ ! -e $test_tmp/hooks/95-omarchy-boot-trial.hook ]] || fail "the trial hook is removed once pacman -U succeeds"
pass "finalize keeps 95-omarchy-boot-trial.hook during pacman -U and removes it after"

# Retrying finalize at step=packages after a failed sync reuses the recorded
# recovery snapshot instead of creating duplicate snapshots.
new_esp
rm -rf "$test_tmp/snapshots"
mkdir -p "$test_tmp/snapshots" "$test_tmp/store/images/img"
status=0
run 'state_set final_step packages
  snapper() {
    echo "$*" >>"$STORE/snapper.log"
    mkdir -p "$SNAPSHOTS/24/snapshot"
    echo 24
  }
  omarchy-boot-sync() {
    case $1 in
    pin) printf "img\n" >"$SNAPSHOTS/$2/omarchy-boot-image" ;;
    sync) return 1 ;;
    esac
  }
  finalize' 2>/dev/null || status=$?
((status != 0)) || fail "first finalize attempt stops when omarchy-boot-sync sync fails"
run 'snapper() {
    echo "$*" >>"$STORE/snapper.log"
    mkdir -p "$SNAPSHOTS/25/snapshot"
    echo 25
  }
  omarchy-boot-sync() {
    case $1 in
    pin) echo "unexpected pin" >>"$STORE/snapper.log" ;;
    sync) printf "snapshot-24\tomarchy.efi@snapshot-24\tSnapshot 24\n" >"$STORE/entries" ;;
    esac
  }
  boot_entry_for() { :; }
  notice() { :; }
  finalize' || fail "second finalize attempt succeeds using the recorded recovery snapshot"
[[ $(wc -l <"$test_tmp/store/snapper.log") == 1 && $(<"$test_tmp/store/snapper.log") == "-c root create -c number -p -d Switched to systemd-boot" ]] ||
  fail "retrying finalize at step=packages reuses the existing recovery snapshot without re-creating or re-pinning" "$(cat "$test_tmp/store/snapper.log")"
pass "retrying finalize at step=packages reuses its recorded recovery snapshot"

# If a recorded recovery snapshot's pinned image is gone and re-pinning fails,
# finalize creates a fresh recovery snapshot instead of getting stuck.
new_esp
rm -rf "$test_tmp/snapshots"
mkdir -p "$test_tmp/snapshots/24/snapshot" "$test_tmp/store/images/fresh"
printf 'gone-img\n' >"$test_tmp/snapshots/24/omarchy-boot-image"
run 'state_set final_step packages
  state_set recovery_snapshot 24
  snapper() {
    if [[ ${3:-} == create ]]; then
      mkdir -p "$SNAPSHOTS/26/snapshot"
      echo 26
    fi
  }
  omarchy-boot-sync() {
    case $1 in
    pin)
      if [[ $2 == 24 ]]; then return 1; fi
      printf "fresh\n" >"$SNAPSHOTS/$2/omarchy-boot-image"
      ;;
    sync) printf "snapshot-26\tomarchy.efi@snapshot-26\tSnapshot 26\n" >"$STORE/entries" ;;
    esac
  }
  boot_entry_for() { :; }
  notice() { :; }
  finalize' || fail "finalize replaces an unpinnable recovery snapshot with a fresh one"
[[ $(sed -n "s/^recovery_snapshot=//p" "$test_tmp/store/state" | tail -1) == 26 ]] ||
  fail "recovery_snapshot updates to the replacement snapshot" "$(cat "$test_tmp/store/state")"
pass "finalize replaces a stale recovery snapshot whose image is gone and cannot be re-pinned"

# Firmware can drop saved Boot#### entries between runs (#21771) or keep
# phantom numbers like 2001,2002,2004 in BootOrder (#21794); efibootmgr rejects
# any BootOrder naming a missing entry (exit 8).
efibootmgr_table_stub() {
  mkdir -p "$test_tmp/bin"
  cat >"$test_tmp/bin/efibootmgr" <<'SH'
#!/bin/bash
if (( $# == 0 )); then
  if [[ -n ${EFI_LIST_FAIL:-} ]]; then
    exit 1
  fi
  printf '%s\n' "$EFI_TABLE"
  exit 0
fi
echo "$*" >>"$EFI_LOG"
SH
  chmod +x "$test_tmp/bin/efibootmgr"
}

run_with_efi_table() {
  local script=$1
  shift
  PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_TABLE="$(printf '%s\n' "$@")" run "$script"
}

# Retried registration (#21771): saved 0000,0003,0001,0002,0004, firmware now
# lists 0000, 0003 and the new trial entry 0005.
new_esp
: >"$test_tmp/efi.log"
efibootmgr_table_stub
table=('BootCurrent: 0000' 'BootOrder: 0000,0003,0005' 'Boot0000* Windows Boot Manager'
  'Boot0003* Linux Boot Manager' 'Boot0005* Omarchy Boot')
run_with_efi_table 'state_set boot_order 0000,0003,0001,0002,0004
    loader_entry() { echo 0005; }
    register_trial' "${table[@]}" || fail "register_trial runs when firmware dropped saved entries"
grep -qx -- "--quiet --bootorder 0000,0003,0005" "$test_tmp/efi.log" ||
  fail "register_trial drops saved entries firmware no longer lists" "$(cat "$test_tmp/efi.log")"
grep -qx -- "--quiet --bootnext 0005" "$test_tmp/efi.log" ||
  fail "register_trial still sets BootNext on retry" "$(cat "$test_tmp/efi.log")"
pass "register_trial writes back a boot order without entries firmware dropped"

# Keep a live fallback when every saved entry is gone. A trial must leave
# another boot option available.
new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0000' 'BootOrder: 0000' 'Boot0000* Limine' 'Boot0005* Omarchy Boot')
run_with_efi_table 'state_set boot_order 0001,0002
    loader_entry() { echo 0005; }
    register_trial' "${table[@]}" || fail "register_trial runs when every saved entry is gone and Limine moved"
grep -qx -- "--quiet --bootorder 0000,0005" "$test_tmp/efi.log" ||
  fail "register_trial keeps the live fallback ahead of the trial entry" "$(cat "$test_tmp/efi.log")"

new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0005' 'BootOrder: 0005' 'Boot0005* Omarchy Boot')
status=0
run_with_efi_table 'state_set boot_order 0001,0002
    loader_entry() { echo 0005; }
    register_trial' "${table[@]}" 2>/dev/null || status=$?
((status != 0)) && [[ ! -s $test_tmp/efi.log ]] ||
  fail "register_trial leaves firmware settings alone when no fallback survives" "exit=$status $(cat "$test_tmp/efi.log")"
pass "register_trial keeps a live fallback or stops before arming the trial"

# Phantom BootOrder numbers like 2001,2002,2004 (#21794) are dropped both when
# registering the trial and when promoting it after firmware re-adds them.
new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0001' 'BootOrder: 0001,0003,0000,3001,2001,2002,2004'
  'Boot0000* EFI Hard Drive' 'Boot0001* Limine' 'Boot0002* Omarchy Boot'
  'Boot0003* Windows Boot Manager' 'Boot3001* Internal Hard Disk')
run_with_efi_table 'state_set boot_order 0001,0003,0000,3001,2001,2002,2004
    loader_entry() { echo 0002; }
    register_trial' "${table[@]}" || fail "register_trial runs with phantom BootOrder numbers"
grep -qx -- "--quiet --bootorder 0001,0003,0000,3001,0002" "$test_tmp/efi.log" ||
  fail "register_trial drops phantom BootOrder numbers" "$(cat "$test_tmp/efi.log")"
grep -qx -- "--quiet --bootnext 0002" "$test_tmp/efi.log" ||
  fail "register_trial sets BootNext with phantom BootOrder numbers" "$(cat "$test_tmp/efi.log")"

new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0002' 'BootOrder: 0001,0003,0002,0000,3001,2001,2002,2004'
  'Boot0000* EFI Hard Drive' 'Boot0001* Limine' 'Boot0002* Omarchy Boot'
  'Boot0003* Windows Boot Manager' 'Boot3001* Internal Hard Disk')
run_with_efi_table 'state_set phase trial; state_set loader_entry 0002
    started_by_systemd_boot() { :; }
    live_root() { :; }
    omarchy-boot-sync() { :; }
    confirm' "${table[@]}" || fail "confirm promotes the trial when firmware re-added phantom BootOrder numbers"
[[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == promoted ]] ||
  fail "confirm marks the trial promoted after dropping phantom BootOrder numbers" "$(cat "$test_tmp/store/state")"
grep -qx -- "--quiet --bootorder 0002,0001,0003,0000,3001" "$test_tmp/efi.log" ||
  fail "confirm writes BootOrder with systemd-boot first and no phantom numbers" "$(cat "$test_tmp/efi.log")"
pass "register_trial and trial confirmation drop phantom BootOrder numbers"

# Trial-failed fallback: drops missing saved entries, and still records
# trial-failed when firmware removed every saved entry.
new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0001' 'BootOrder: 0000,0003,0005' 'Boot0000* Windows Boot Manager'
  'Boot0003* Linux Boot Manager' 'Boot0005* Omarchy Boot')
run_with_efi_table 'state_set phase promoted; state_set loader_entry 0004; state_set boot_order 0000,0003,0001,0002,0004
    started_by_systemd_boot() { return 1; }; boot_current() { echo 0001; }
    confirm' "${table[@]}" || fail "confirm runs on a Limine boot after firmware dropped some saved entries"
[[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == trial-failed ]] ||
  fail "confirm records trial-failed when some saved entries are gone" "$(cat "$test_tmp/store/state")"
grep -qx -- "--quiet --bootorder 0000,0003" "$test_tmp/efi.log" ||
  fail "trial-failed fallback writes only remaining saved entries" "$(cat "$test_tmp/efi.log")"

new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0000' 'BootOrder: 0000,0005' 'Boot0000* Limine' 'Boot0005* Omarchy Boot')
run_with_efi_table 'state_set phase promoted; state_set loader_entry 0005; state_set boot_order 0001,0002
    started_by_systemd_boot() { return 1; }; boot_current() { echo 0000; }
    confirm' "${table[@]}" || fail "confirm runs on a Limine boot when every saved entry is gone"
[[ $(sed -n "s/^phase=//p" "$test_tmp/store/state" | tail -1) == trial-failed &&
  $(sed -n "s/^notice_key=//p" "$test_tmp/store/state" | tail -1) == firmwareKeptLimine &&
  ! -s $test_tmp/efi.log ]] ||
  fail "trial-failed fallback records trial-failed without writing an empty BootOrder" "$(cat "$test_tmp/store/state") $(cat "$test_tmp/efi.log")"
pass "the trial-failed fallback drops missing entries and still records trial-failed when none remain"

# Revert: restores only entries firmware still lists, and stops without wiping
# switch state if listing EFI entries fails.
revert_stubs='
    TOP=$1/top
    mkdir -p "$TOP"
    PACMAN_HOOKS_DIR=$1/hooks
    systemctl() { :; }; readlink() { return 1; }
    sed() { if [[ $1 == -i ]]; then return 0; fi; command sed "$@"; }
    mountpoint() { return 1; }; mount() { :; }; umount() { :; }
    btrfs() { rm -rf "$4"; }; root_device() { echo /dev/null; }
'

trial_esp
status=0
run 'boot_entry_for() { echo 0004; }; take_over_fallback
  state_set phase promoted; state_set loader_entry 0005; state_set esp_backed_up 1
  efibootmgr() { :; }; restore_esp() { exit 42; }
  revert' || status=$?
((status == 42)) || fail "revert reached the interrupted restore" "exit=$status"
run 'started_by_systemd_boot() { :; }; boot_current() { echo 0005; }
  live_root() { :; }; finalize() { touch "$STORE/finalized"; }; confirm'
[[ ! -e $test_tmp/store/finalized ]] || fail "an interrupted revert must not finalize"
pass "a boot during revert never finishes removing Limine"

new_esp
: >"$test_tmp/efi.log"
table=('BootCurrent: 0000' 'BootOrder: 0000,0002,0005' 'Boot0000* Windows Boot Manager'
  'Boot0002* Linux Boot Manager' 'Boot0005* Omarchy Boot')
run_with_efi_table "$revert_stubs"'state_set phase trial
    state_set loader_entry 0005; state_set loader_entry_created 1
    state_set boot_order 0000,0002,0004,0005
    revert' "${table[@]}" || fail "revert runs when firmware dropped saved entries"
grep -qx -- "--quiet --bootorder 0000,0002" "$test_tmp/efi.log" ||
  fail "revert drops saved entries firmware no longer lists" "$(cat "$test_tmp/efi.log")"
grep -qx -- "--quiet --delete-bootnum --bootnum 0005" "$test_tmp/efi.log" ||
  fail "revert still deletes its own trial entry" "$(cat "$test_tmp/efi.log")"
pass "revert restores a boot order the firmware still accepts"

new_esp
: >"$test_tmp/efi.log"
mkdir -p "$test_tmp/esp/EFI/systemd" "$test_tmp/hooks" "$test_tmp/top/@omarchy-boot"
printf 'ours\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
printf 'trial-hook\n' >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
status=0
EFI_LIST_FAIL=1 run_with_efi_table "$revert_stubs"'state_set phase trial
    state_set loader_entry 0005; state_set loader_entry_created 1
    state_set boot_order 0000,0002
    state_set esp_backed_up 1
    revert' "${table[@]}" 2>/dev/null || status=$?
((status != 0)) && [[ -f $test_tmp/esp/EFI/systemd/systemd-bootx64.efi &&
  -f $test_tmp/hooks/95-omarchy-boot-trial.hook &&
  -d $test_tmp/top/@omarchy-boot && ! -s $test_tmp/efi.log ]] ||
  fail "a failed EFI listing stops revert before changing firmware or wiping switch state" "exit=$status $(cat "$test_tmp/efi.log")"
pass "revert keeps switch state when reading EFI entries fails"

# If staging stopped before registering an EFI entry (loader_entry is empty),
# revert does not need to write BootOrder and still cleans up when efibootmgr fails.
new_esp
: >"$test_tmp/efi.log"
mkdir -p "$test_tmp/hooks" "$test_tmp/top/@omarchy-boot"
printf 'trial-hook\n' >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
EFI_LIST_FAIL=1 run_with_efi_table "$revert_stubs"'state_set phase staged
    state_set boot_order 0000,0002
    revert' "${table[@]}" >/dev/null || fail "revert cleans up when staging stopped before touching EFI"
[[ ! -e $test_tmp/hooks/95-omarchy-boot-trial.hook && ! -e $test_tmp/top/@omarchy-boot ]] &&
  ! grep -q -- "--bootorder" "$test_tmp/efi.log" ||
  fail "revert skips BootOrder restore and cleans up when loader_entry was never set" "$(cat "$test_tmp/efi.log")"
pass "revert still cleans up without touching BootOrder when staging stopped before EFI registration"
