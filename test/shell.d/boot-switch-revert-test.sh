#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The switch to systemd-boot, with Limine kept as the fallback: what revert
# takes away, how confirm reads each boot, the boot orders it writes, and
# retiring Limine when asked.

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
    STORE=$1/store ESP=$1/esp LOADER_PATH="\\EFI\\systemd\\systemd-bootx64.efi" LOADER_LABEL="Omarchy Boot"
    SNAPSHOTS=$1/snapshots MACHINE_ID_FILE=$1/machine-id BOOT_ID_FILE=${BOOT_ID_FILE:-$1/boot-id} FALLBACK=EFI/BOOT/BOOTX64.EFI LOADER_SOURCE=$1/systemd-bootx64.efi
    mkdir -p "$STORE"
    eval "$2"
  ' _ "$test_tmp" "$1"
}

new_esp() {
  rm -rf "$test_tmp/esp" "$test_tmp/store"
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

# Retiring Limine that can't install omarchy-boot-systemd changed nothing while
# Limine's tools are there: no step is recorded, so revert still works.
new_esp
status=0
run 'state_set phase promoted
  pacman() { return 1; }
  omarchy-cmd-present() { :; }
  retire_limine' 2>/dev/null || status=$?
((status == 1)) && [[ -z $(run 'state_get final_step') ]] ||
  fail "a retirement whose install fails records no step" "exit=$status $(cat "$test_tmp/store/state")"
pass "retiring Limine when omarchy-boot-systemd can't be installed leaves the switch revertible"

# Its last step takes over the fallback loader when it is Limine's, whatever
# version that is now, and leaves another system's.
printf 'systemd-boot\n' >"$test_tmp/systemd-bootx64.efi"
finish_esp() {
  new_esp
  mkdir -p "$test_tmp/esp/EFI/BOOT"
  printf '%s\n' "$1" >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  run 'state_set final_step snapshot
    boot_entry_for() { :; }
    retire_limine' || fail "retiring Limine's last step runs"
  cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
}
[[ $(finish_esp 'Limine 10.1 (upgraded since staging)') == systemd-boot ]] || fail "Limine's fallback loader becomes systemd-boot"
[[ $(finish_esp 'Windows Boot Manager') == "Windows Boot Manager" ]] || fail "another system's fallback loader stays"
pass "retiring Limine replaces Limine's fallback loader and only Limine's"

# --- confirm, at every boot ----------------------------------------------------

# systemd-boot's variables for a boot of this machine's own image from its own
# loader on the ESP (PARTUUID afb14d5f-…); LOADER_INFO, LOADER_UUID,
# LOADER_IMAGE and LOADER_ENTRY change one. The firmware is $test_tmp/bin's
# efibootmgr: EFI_CURRENT, EFI_ORDER and EFI_NEXT are what it reports, and
# every write goes to EFI_LOG.
ours='efivar_string() {
    case $1 in
    LoaderInfo) printf "%s" "${LOADER_INFO-systemd-boot 262.2-1-arch}" ;;
    LoaderDevicePartUUID) printf "%s" "${LOADER_UUID-AFB14D5F-1582-4EC5-8A76-A32BC3D163D5}" ;;
    LoaderImageIdentifier) printf "%s" "${LOADER_IMAGE-\EFI\systemd\systemd-bootx64.efi}" ;;
    LoaderEntrySelected) printf "%s" "${LOADER_ENTRY-omarchy-'"$machine"'-linux-omarchy-abc.efi}" ;;
    esac
  }
  findmnt() { [[ $* == *FSROOT* ]] && echo /@ || echo /dev/nvme0n1p2; }
  lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
  omarchy-boot-sync() { :; }
'
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/efibootmgr" <<'SH'
#!/bin/bash
if [[ ${1:-} == --quiet ]]; then
  echo "$*" >>"$EFI_LOG"
  exit 0
fi
[[ -z ${EFI_FAIL:-} ]] || exit 1
printf 'BootCurrent: %s\nBootOrder: %s\n' "${EFI_CURRENT:-0000}" "${EFI_ORDER:-0001,0002}"
[[ -z ${EFI_NEXT:-} ]] || printf 'BootNext: %s\n' "$EFI_NEXT"
SH
# The journal's boots ($BOOTS, --list-boots JSON) and units that failed ($FAILED).
cat >"$test_tmp/bin/journalctl" <<'SH'
#!/bin/bash
if [[ $1 == --list-boots ]]; then cat "$BOOTS"; else cat "$FAILED" 2>/dev/null || true; fi
SH
chmod +x "$test_tmp/bin/efibootmgr" "$test_tmp/bin/journalctl"

confirm_with() {
  new_esp
  : >"$test_tmp/efi.log"
  PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" run "$ours $1
    confirm"
}
state() { sed -n "s/^$1=//p" "$test_tmp/store/state" | tail -1; }

# A trial that came up puts its entry first, also when the boot order has
# nothing else in it.
EFI_CURRENT=0001 EFI_ORDER=0001 confirm_with 'state_set phase trial; state_set loader_entry 0001' || fail "the trial is confirmed"
[[ $(state phase) == promoted && $(state notice_key) == switched ]] || fail "the trial is promoted" "$(cat "$test_tmp/store/state")"
grep -qx -- '--quiet --bootorder 0001' "$test_tmp/efi.log" || fail "the boot order has no empty entry" "$(cat "$test_tmp/efi.log")"
pass "promoting the trial sets a boot order without a trailing comma"

# Some firmware (Dell XPS 16 BIOS 1.12.0) honours BootNext into systemd-boot
# but reports BootCurrent: 0000. Its loader and stub variables naming this
# ESP's loader and one of this machine's images prove the trial instead.
EFI_CURRENT=0000 EFI_ORDER=0001,0002 confirm_with 'state_set phase trial; state_set loader_entry 0003' ||
  fail "confirm runs on a trial boot with stale BootCurrent"
[[ $(state phase) == promoted ]] || fail "a trial from our ESP, loader and image promotes despite BootCurrent 0000" "$(cat "$test_tmp/store/state")"
grep -qx -- "--quiet --bootorder 0003,0001,0002" "$test_tmp/efi.log" || fail "the loader entry goes first" "$(cat "$test_tmp/efi.log")"
pass "a trial boot from our ESP, loader and image promotes even when firmware reports BootCurrent 0000"

# On a Windows-first machine Limine went first for the trial; promotion gives
# Windows its place back, with Omarchy Boot in Limine's, Limine behind it.
EFI_CURRENT=0003 EFI_ORDER=0001,0004,0002,0003 confirm_with 'state_set phase trial; state_set loader_entry 0003
  state_set boot_order 0004,0001,0002; state_set limine_entry 0001' || fail "confirm runs on a Windows-first trial"
grep -qx -- "--quiet --bootorder 0004,0003,0001,0002" "$test_tmp/efi.log" ||
  fail "Windows goes back ahead, Omarchy Boot in Limine's place" "$(cat "$test_tmp/efi.log")"
pass "promotion on a Windows-first machine puts Windows back first and Omarchy Boot where Limine was"

status=0
EFI_FAIL=1 confirm_with 'state_set phase trial; state_set loader_entry 0003' 2>/dev/null || status=$?
[[ $(state phase) == trial && ! -s $test_tmp/efi.log ]] ||
  fail "a failed efibootmgr read neither promotes nor falls back" "exit=$status $(cat "$test_tmp/store/state")"
pass "a failed efibootmgr read leaves the trial as it is"

for bad_case in \
  'LOADER_UUID=11111111-2222-3333-4444-555555555555|another ESP' \
  'LOADER_IMAGE=\EFI\BOOT\BOOTX64.EFI|the fallback loader' \
  'LOADER_IMAGE=/EFI/systemd/systemd-bootx64.efi|a leading forward-slash loader path' \
  'LOADER_IMAGE=EFI/systemd/systemd-bootx64.efi|a forward-slash loader path' \
  'LOADER_ENTRY=omarchy_linux-omarchy.efi|Limine'"'"'s own image' \
  'LOADER_UUID=|missing loader variables'; do
  IFS="|" read -r bad_var bad_label <<<"$bad_case"
  (export "$bad_var"; EFI_CURRENT=0000 EFI_ORDER=0001,0002 confirm_with 'state_set phase trial; state_set loader_entry 0003') ||
    fail "confirm runs with $bad_label"
  [[ $(state phase) == trial && ! -s $test_tmp/efi.log ]] ||
    fail "stale BootCurrent with $bad_label must not promote" "$(cat "$test_tmp/store/state") $(cat "$test_tmp/efi.log")"
done
pass "stale BootCurrent promotes nothing but this machine's image from its own loader on this ESP"

# Limine during the trial: the boot order goes back to the machine's own and
# the next login says why, from the boot after the one that armed the trial.
armed=aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa
attempt=bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
printf '[{"boot_id":"%s"},{"boot_id":"%s"},{"boot_id":"11111111111111111111111111111111"}]\n' "${armed//-/}" "$attempt" >"$test_tmp/boots-attempt"
printf '[{"boot_id":"%s"},{"boot_id":"11111111111111111111111111111111"}]\n' "${armed//-/}" >"$test_tmp/boots-none"
printf '{"UNIT":"display-manager.service"}\n{"UNIT":"later.service"}\n' >"$test_tmp/failed-unit"
: >"$test_tmp/failed-none"
for fallback_case in \
  "boots-attempt|failed-unit||trialFailedUnit|display-manager.service|$attempt" \
  "boots-attempt|failed-none||trialNoDetails||$attempt" \
  "boots-none|failed-none||trialNeverReached||" \
  "boots-attempt|failed-unit|0003|trialSkipped||"; do
  IFS="|" read -r boots failed next key arg boot <<<"$fallback_case"
  LOADER_INFO="Limine 12.11.3" EFI_CURRENT=0001 EFI_ORDER=0001,0002,0003 EFI_NEXT=$next \
    BOOTS="$test_tmp/$boots" FAILED="$test_tmp/$failed" \
    confirm_with 'state_set phase trial; state_set loader_entry 0003; state_set boot_order 0001,0002
      state_set armed_boot_id '"$armed" || fail "confirm runs on Limine during the trial ($key)"
  [[ $(state phase) == trial-failed && $(state notice_key) == "$key" && $(state notice_arg) == "$arg" && $(state notice_boot) == "$boot" ]] ||
    fail "Limine during the trial records $key" "$(cat "$test_tmp/store/state")"
  grep -qx -- '--quiet --bootorder 0001,0002' "$test_tmp/efi.log" || fail "the machine's boot order comes back ($key)" "$(cat "$test_tmp/efi.log")"
  if [[ -n $next ]]; then
    grep -qx -- '--quiet --delete-bootnext' "$test_tmp/efi.log" || fail "a BootNext the firmware skipped is dropped" "$(cat "$test_tmp/efi.log")"
  fi
done
pass "Limine during the trial puts the boot order back and records why, with the attempt's boot"

# The boot that armed the trial is Limine's: confirm run by hand right after
# the switch changes nothing.
LOADER_INFO="Limine 12.11.3" EFI_CURRENT=0001 confirm_with 'state_set phase trial; state_set loader_entry 0003
  state_set armed_boot_id "$(cat "$1/boot-id")"' || fail "confirm runs in the boot that armed the trial"
[[ $(state phase) == trial && ! -s $test_tmp/efi.log ]] || fail "the arming boot isn't a failed trial" "$(cat "$test_tmp/store/state")"
pass "confirm in the boot that armed the trial leaves it armed"

# Promoted is the end of the switch. The firmware starting Limine's own entry
# is said once, with revert offered; Limine chain-loaded through Omarchy Boot
# is somebody's choice. Nothing is written to the firmware either way.
promoted='state_set phase promoted; state_set loader_entry 0003; state_set boot_order 0001,0002; state_set limine_entry 0001'
LOADER_INFO="Limine 12.11.3" EFI_CURRENT=0001 confirm_with "$promoted" || fail "confirm runs on Limine after promotion"
[[ $(state phase) == promoted && $(state notice_key) == limineChosen && ! -s $test_tmp/efi.log ]] ||
  fail "the firmware choosing Limine is noticed, and nothing else changes" "$(cat "$test_tmp/store/state") $(cat "$test_tmp/efi.log")"
LOADER_INFO="Limine 12.11.3" EFI_CURRENT=0001 PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" \
  run "$ours state_set notice_key restored; confirm" || fail "confirm runs on Limine again"
[[ $(state notice_key) == restored ]] || fail "the firmware choosing Limine is said once" "$(cat "$test_tmp/store/state")"
PATH="$test_tmp/bin:$PATH" EFI_CURRENT=0003 run "$ours confirm" || fail "confirm runs on systemd-boot again"
[[ -z $(state limine_noticed) ]] || fail "a boot of systemd-boot lets the next fallback be said again"
LOADER_INFO="Limine 12.11.3" EFI_CURRENT=0003 confirm_with "$promoted" || fail "confirm runs on Limine picked from systemd-boot's menu"
[[ -z $(state notice_key) ]] || fail "Limine picked from systemd-boot's menu says nothing" "$(cat "$test_tmp/store/state")"
pass "after promotion, the firmware choosing Limine is said once and changes nothing"

[[ $(run 'esp_space_needed 1 100') == $((2 * 100 + 64 * 1024 * 1024)) ]] || fail "one kernel needs room for its image and one more"
[[ $(run 'esp_space_needed 3 100') == $((4 * 100 + 64 * 1024 * 1024)) ]] || fail "each kernel needs room for its own image"
pass "the ESP space check counts the installed kernels"

[[ -z $(run 'cmdline_values "$1/no-such-file"') ]] || fail "a missing Limine config has no command line"
pass "a missing Limine config reads as no command line"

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

# register_trial puts Limine first (ahead of Windows on a Windows-first
# machine), appends the trial entry once at the end so firmware that ignores
# BootNext for an entry absent from BootOrder still honours it, and leaves an
# empty BootOrder alone.
for order_case in \
  '0001,0002||0001,0002,0003|appends the trial entry after the original order' \
  '0001,0003,0002||0001,0002,0003|moves an existing trial entry to the end without duplicating' \
  '3E00,0002||3E00,0002,0003|keeps hex entries like 3E00 that compare numerically equal to 0003' \
  '0004,0001,0002|0001|0001,0004,0002,0003|puts Limine ahead of Windows' \
  '0004,0002|0000|0004,0002,0003|ignores a stale BootCurrent that names no entry in the order'; do
  IFS="|" read -r orig_order limine expected_order order_label <<<"$order_case"
  new_esp
  : >"$test_tmp/efi.log"
  ORIG_ORDER="$orig_order" LIMINE="$limine" EFI_LOG="$test_tmp/efi.log" \
    run 'state_set boot_order "$ORIG_ORDER"; state_set limine_entry "$LIMINE"
      loader_entry() { echo 0003; }
      efibootmgr() { echo "$*" >>"$EFI_LOG"; }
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
[[ $(run 'state_get armed_boot_id') == "$(<"$test_tmp/boot-id")" ]] || fail "register_trial records the boot that armed it"
pass "register_trial puts Limine first and the trial entry once at the end of BootOrder"

# Retiring Limine keeps the trial pacman hook on disk until pacman finishes
# installing omarchy-boot-systemd's replacement hook, so killing pacman or
# losing power mid-transaction never leaves systemd-boot's images unkept.
new_esp
rm -rf "$test_tmp/snapshots"
mkdir -p "$test_tmp/hooks" "$test_tmp/snapshots/7/snapshot"
printf 'trial-hook\n' >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
status=0
run 'PACMAN_HOOKS_DIR=$1/hooks
  pacman() {
    kill -9 $$
  }
  retire_limine' 2>/dev/null || status=$?
((status != 0)) && [[ -f $test_tmp/hooks/95-omarchy-boot-trial.hook ]] ||
  fail "interrupting pacman keeps 95-omarchy-boot-trial.hook on disk" "exit=$status"
pass "retiring Limine keeps 95-omarchy-boot-trial.hook on disk if pacman is killed"

new_esp
rm -rf "$test_tmp/snapshots"
mkdir -p "$test_tmp/hooks" "$test_tmp/snapshots/7/snapshot"
printf 'trial-hook\n' >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
run 'PACMAN_HOOKS_DIR=$1/hooks
  pacman() {
    if [[ $1 == -S ]]; then
      [[ -f $PACMAN_HOOKS_DIR/95-omarchy-boot-trial.hook ]] || { echo "trial hook missing during pacman -S" >&2; return 1; }
    fi
  }
  omarchy-pkg-present() { return 1; }
  snapper() {
    echo "$*" >>"$STORE/snapper.log"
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
  retire_limine' || fail "retiring Limine keeps the trial hook through pacman and completes"
[[ ! -e $test_tmp/hooks/95-omarchy-boot-trial.hook ]] || fail "the trial hook is removed once pacman succeeds"
[[ -d $test_tmp/snapshots/7/snapshot ]] && ! grep -q delete "$test_tmp/store/snapper.log" ||
  fail "snapshots taken while Limine was the fallback stay" "$(cat "$test_tmp/store/snapper.log")"
pass "retiring Limine keeps the trial hook until pacman is done, and every snapshot"

# Retrying retire_limine at step=packages after a failed sync reuses the recorded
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
  retire_limine' 2>/dev/null || status=$?
((status != 0)) || fail "first retire_limine attempt stops when omarchy-boot-sync sync fails"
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
  retire_limine' || fail "second retire_limine attempt succeeds using the recorded recovery snapshot"
[[ $(wc -l <"$test_tmp/store/snapper.log") == 1 && $(<"$test_tmp/store/snapper.log") == "-c root create -c number -p -d Switched to systemd-boot" ]] ||
  fail "retrying retire_limine at step=packages reuses the existing recovery snapshot without re-creating or re-pinning" "$(cat "$test_tmp/store/snapper.log")"
pass "retrying retire_limine at step=packages reuses its recorded recovery snapshot"

# If a recorded recovery snapshot's pinned image is gone and re-pinning fails,
# retire_limine creates a fresh recovery snapshot instead of getting stuck.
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
  retire_limine' || fail "retire_limine replaces an unpinnable recovery snapshot with a fresh one"
[[ $(sed -n "s/^recovery_snapshot=//p" "$test_tmp/store/state" | tail -1) == 26 ]] ||
  fail "recovery_snapshot updates to the replacement snapshot" "$(cat "$test_tmp/store/state")"
pass "retire_limine replaces a stale recovery snapshot whose image is gone and cannot be re-pinned"
