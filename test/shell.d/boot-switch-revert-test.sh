#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The switch to systemd-boot, with Limine kept as the fallback: what revert
# takes away, how confirm reads each boot, the boot orders it writes, and the
# guard that sends a restored root back to Limine.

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
    STORE=$1/store ESP=$1/esp BOOT=$1/esp BOOT_DEFAULTS=$2 EFI_ARCH=x64 PACMAN_HOOKS_DIR=$1/hooks INITCPIO=$1/initcpio EFIVARS=${EFI_LOG:-$1/efi.log}.vars LOADER_PATH="\\EFI\\systemd\\systemd-bootx64.efi" LOADER_LABEL="Omarchy Boot"
    SNAPSHOTS=$1/snapshots MACHINE_ID_FILE=$1/machine-id BOOT_ID_FILE=${BOOT_ID_FILE:-$1/boot-id} FALLBACK=EFI/BOOT/BOOTX64.EFI LOADER_SOURCE=$1/systemd-bootx64.efi
    mkdir -p "$STORE"
    # Never the machine'"'"'s own package manager or snapshots.
    pacman() { echo "pacman $* (not stubbed)" >&2; return 1; }
    snapper() { echo "snapper $* (not stubbed)" >&2; return 1; }
    eval "$3"
  ' _ "$test_tmp" "$ROOT/default/boot" "$1"
}

new_esp() {
  rm -rf "$test_tmp/esp" "$test_tmp/store"
  mkdir -p "$test_tmp/esp/EFI/Linux"
}

# The live image the switch published as systemd-boot's default.
live=omarchy-$machine-linux-omarchy-abc.efi
publish_default() {
  mkdir -p "$test_tmp/esp/loader"
  echo "default $live" >"$test_tmp/esp/loader/loader.conf"
  echo image >"$test_tmp/esp/EFI/Linux/$live"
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

# --- confirm, at every boot ----------------------------------------------------

# systemd-boot's variables for a boot of this machine's own image from its own
# loader on the ESP (PARTUUID afb14d5f-…); LOADER_INFO, LOADER_UUID,
# LOADER_IMAGE, LOADER_ENTRY and LOADER_STUB change one. The firmware is
# $test_tmp/bin's efibootmgr: EFI_CURRENT, EFI_ORDER and EFI_NEXT are what it
# starts with, every write goes to EFI_LOG and is kept, unless EFI_DROP has it
# ignore boot orders.
ours='efivar_string() {
    case $1 in
    LoaderInfo) printf "%s" "${LOADER_INFO-systemd-boot 262.2-1-arch}" ;;
    LoaderDevicePartUUID) printf "%s" "${LOADER_UUID-AFB14D5F-1582-4EC5-8A76-A32BC3D163D5}" ;;
    LoaderImageIdentifier) printf "%s" "${LOADER_IMAGE-\EFI\systemd\systemd-bootx64.efi}" ;;
    LoaderEntrySelected) printf "%s" "${LOADER_ENTRY-'"$live"'}" ;;
    StubImageIdentifier) printf "%s" "${LOADER_STUB-\EFI\Linux\'"$live"'}" ;;
    esac
  }
  findmnt() { [[ $* == *FSROOT* ]] && echo /@ || echo /dev/nvme0n1p2; }
  lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }
  omarchy-boot-sync() { :; }
'
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/efibootmgr" <<'SH'
#!/bin/bash
# BootNext lives in efivarfs, as the firmware's variable; efibootmgr 18 can't
# delete it where Boot0001 doesn't exist.
next=$EFI_LOG.vars/BootNext-8be4df61-93ca-11d2-aa0d-00e098032b8c
mkdir -p "$EFI_LOG.vars"
[[ -f $EFI_LOG.order ]] || { echo "${EFI_ORDER-0001,0002}" >"$EFI_LOG.order"; [[ -z ${EFI_NEXT:-} ]] || echo "$EFI_NEXT" >"$next"; }
if [[ ${1:-} == --quiet ]]; then
  echo "$*" >>"$EFI_LOG"
  case $2 in
  --bootorder) [[ -n ${EFI_DROP:-} ]] || echo "$3" >"$EFI_LOG.order" ;;
  --bootnext) echo "$3" >"$next" ;;
  --delete-bootnext) exit 1 ;;
  --delete-bootnum) exit 1 ;;
  esac
  exit 0
fi
[[ -z ${EFI_FAIL:-} ]] || exit 1
printf 'BootCurrent: %s\nBootOrder: %s\n' "${EFI_CURRENT:-0000}" "$(<"$EFI_LOG.order")"
for n in ${EFI_ENTRIES:-0000 0001 0002 0003 0004 0005 0006 3E00}; do echo "Boot$n* entry $n"; done
[[ ! -s $next ]] || printf 'BootNext: %s\n' "$(<"$next")"
SH
# The journal's boots ($BOOTS, --list-boots JSON) and units that failed ($FAILED).
cat >"$test_tmp/bin/journalctl" <<'SH'
#!/bin/bash
if [[ $1 == --list-boots ]]; then cat "$BOOTS"; else cat "$FAILED" 2>/dev/null || true; fi
SH
chmod +x "$test_tmp/bin/efibootmgr" "$test_tmp/bin/journalctl"

mkdir -p "$test_tmp/initcpio/install"
touch "$test_tmp/initcpio/install/omarchy-boot-guard"
confirm_with() {
  new_esp
  publish_default
  : >"$test_tmp/efi.log"
  rm -rf "$test_tmp/efi.log".*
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
  state_set boot_order 0004,0001,0002; state_set limine_entry 0001; state_set limine_route 0001' || fail "confirm runs on a Windows-first trial"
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
  'LOADER_ENTRY=omarchy-01234567-linux-lts-def.efi|another kernel'"'"'s image' \
  'LOADER_STUB=\EFI\Linux\omarchy-01234567-linux-lts-def.efi|a stub that started another image' \
  'LOADER_UUID=|missing loader variables'; do
  IFS="|" read -r bad_var bad_label <<<"$bad_case"
  (export "$bad_var"; EFI_CURRENT=0000 EFI_ORDER=0001,0002 confirm_with 'state_set phase trial; state_set loader_entry 0003') ||
    fail "confirm runs with $bad_label"
  [[ $(state phase) == trial && ! -s $test_tmp/efi.log ]] ||
    fail "stale BootCurrent with $bad_label must not promote" "$(cat "$test_tmp/store/state") $(cat "$test_tmp/efi.log")"
done
pass "stale BootCurrent promotes nothing but the published default image from its own loader on this ESP"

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
    [[ ! -e $test_tmp/efi.log.vars/BootNext-8be4df61-93ca-11d2-aa0d-00e098032b8c ]] || fail "a BootNext the firmware skipped is dropped, past efibootmgr"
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
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0003 run "$ours confirm" || fail "confirm runs on systemd-boot again"
[[ -z $(state limine_noticed) ]] || fail "a boot of systemd-boot lets the next fallback be said again"
LOADER_INFO="Limine 12.11.3" EFI_CURRENT=0003 confirm_with "$promoted" || fail "confirm runs on Limine picked from systemd-boot's menu"
[[ -z $(state notice_key) ]] || fail "Limine picked from systemd-boot's menu says nothing" "$(cat "$test_tmp/store/state")"
pass "after promotion, the firmware choosing Limine is said once and changes nothing"

mb=$((1024 * 1024))
# A 2 GB ESP, one 100 MB kernel, Limine stopping at 85%: its image, three more
# writes or the room under the limit plus Limine's next copy, whichever is more.
[[ $(run "esp_space_needed $((2048 * mb)) 0 1 $((100 * mb)) 85") == $((100 * mb + 2048 * mb * 15 / 100 + 100 * mb)) ]] ||
  fail "Limine's usage limit leaves room for its next snapshot copy"
[[ $(run "esp_space_needed $((2048 * mb)) $((100 * mb)) 1 $((100 * mb)) 99") == $((3 * 100 * mb)) ]] ||
  fail "an image an earlier attempt staged counts, and both loaders' next writes fit"
pass "the ESP space check counts both loaders' next images, Limine's usage limit, and what is staged"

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

# register_trial puts Limine's own entry first (ahead of Windows on a
# Windows-first machine) and appends the trial entry once at the end, so
# firmware that ignores BootNext for an entry absent from BootOrder still
# honours it; each write is read back.
trial_with() {
  new_esp
  : >"$test_tmp/efi.log"
  rm -rf "$test_tmp/efi.log".*
  PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" run "$1
    loader_entry() { echo 0003; }
    register_trial"
}
for order_case in \
  '0001,0002|0001|0001,0002,0003|appends the trial entry after the original order' \
  '0001,0003,0002|0001|0001,0002,0003|moves an existing trial entry to the end without duplicating' \
  '3E00,0002|0002|0002,3E00,0003|keeps hex entries like 3E00 that compare numerically equal to 0003' \
  '0004,0001,0002|0001|0001,0004,0002,0003|puts Limine ahead of Windows' \
  '0004,0002|0005|0005,0004,0002,0003|puts an entry made for Limine first' \
  '|0005|0005,0003|gives a machine without a boot order one'; do
  IFS="|" read -r orig_order route expected_order order_label <<<"$order_case"
  EFI_ORDER=$orig_order trial_with 'state_set boot_order "'"$orig_order"'"; limine_route() { echo '"$route"'; }' ||
    fail "register_trial runs ($order_label)"
  grep -qx -- "--quiet --bootorder $expected_order" "$test_tmp/efi.log" && grep -qx -- "--quiet --bootnext 0003" "$test_tmp/efi.log" ||
    fail "register_trial $order_label" "$(cat "$test_tmp/efi.log")"
done
[[ $(run 'state_get armed_boot_id') == "$(<"$test_tmp/boot-id")" ]] || fail "register_trial records the boot that armed it"
status=0
EFI_DROP=1 trial_with 'state_set boot_order 0001,0002; limine_route() { echo 0001; }' 2>/dev/null || status=$?
((status != 0)) && ! grep -q -- --bootnext "$test_tmp/efi.log" || fail "a boot order the firmware didn't keep arms nothing" "$(cat "$test_tmp/efi.log")"
pass "register_trial puts Limine first and the trial entry once at the end of BootOrder, read back"

# Promotion puts Omarchy Boot where Limine started the machine, and an entry
# made for Limine right behind it; Windows ahead of Limine stays ahead.
for promoted_case in \
  '0001,0002|0001|0001|0003,0001,0002' \
  '0004,0002|0002|0005|0003,0005,0004,0002' \
  '0004,0005,0002|0002|0005|0004,0003,0005,0002' \
  '0004,0005,0002|0004|0005|0004,0003,0005,0002'; do
  IFS="|" read -r orig_order current route expected_order <<<"$promoted_case"
  [[ $(run "state_set boot_order $orig_order; state_set limine_entry $current; state_set limine_route $route; promoted_order 0003") == "$expected_order" ]] ||
    fail "promotion from $orig_order started by $current, Limine's entry $route, is $expected_order"
done
pass "promotion puts Omarchy Boot where Limine's own entry was, never where a stale BootCurrent points"

# revert takes the firmware back first, each write read back, and stops
# before it removes anything when one doesn't hold.
new_esp
mkdir -p "$test_tmp/esp/EFI/systemd"
: >"$test_tmp/efi.log"
rm -rf "$test_tmp/efi.log".*
status=0
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_ORDER=0003,0001,0002 EFI_DROP=1 \
  run 'state_set phase promoted; state_set boot_order 0001,0002; state_set loader_entry 0003; state_set loader_entry_created 1
    state_set esp_backed_up 1; live_root() { :; }; revert' 2>/dev/null || status=$?
((status != 0)) && [[ -d $test_tmp/esp/EFI/systemd ]] && ! grep -q -- --delete-bootnum "$test_tmp/efi.log" ||
  fail "a boot order the firmware didn't keep stops revert before it deletes anything" "$(cat "$test_tmp/efi.log")"
pass "revert stops before removing anything when the firmware doesn't keep the boot order"

# Revert runs from the live root only, checked before it writes anything: a
# snapshot's root has none of the switch's files.
new_esp
status=0
run 'state_set phase promoted; live_root() { return 1; }; revert' >/dev/null 2>"$test_tmp/err" || status=$?
((status != 0)) && grep -q "live system" "$test_tmp/err" || fail "revert from a snapshot refuses" "$(cat "$test_tmp/err")"
pass "revert refuses outside the live root"

# An entry the firmware no longer has counts as deleted, so an interrupted
# revert resumes; one it still lists doesn't.
: >"$test_tmp/efi.log"
rm -rf "$test_tmp/efi.log".*
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" run 'delete_entry 0007' || fail "an entry already gone counts as deleted"
! PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" run 'efibootmgr() { [[ ${1:-} != --quiet ]] || return 1; echo "Boot0007* Omarchy Boot"; }; delete_entry 0007' ||
  fail "an entry the firmware keeps isn't counted as deleted"
pass "deleting a firmware entry that is already gone succeeds"

# Revert puts back what the switch found and takes away only what it wrote.
new_esp
mkdir -p "$test_tmp/etc"
echo theirs >"$test_tmp/etc/existing.conf"
run 'claim "$1/etc/existing.conf"; echo ours >"$1/etc/existing.conf"
  claim "$1/etc/new.conf"; echo ours >"$1/etc/new.conf"
  claim "$1/etc/existing.conf"
  unwrite' || fail "claimed files are put back"
[[ $(<"$test_tmp/etc/existing.conf") == theirs && ! -e $test_tmp/etc/new.conf ]] || fail "revert restores a file the switch replaced and removes one it created"
# Written through a fresh file, a symlink there is replaced, never written
# through, and comes back as it was.
echo target >"$test_tmp/etc/target.conf"
ln -sfn target.conf "$test_tmp/etc/link.conf"
run 'echo ours | write_claimed "$1/etc/link.conf"' || fail "a claimed write over a symlink runs"
[[ $(<"$test_tmp/etc/target.conf") == target && ! -L $test_tmp/etc/link.conf && $(<"$test_tmp/etc/link.conf") == ours ]] ||
  fail "a write over a symlink leaves what it pointed at alone"
run unwrite
[[ $(readlink "$test_tmp/etc/link.conf") == target.conf ]] || fail "revert puts the symlink back"
# A staging that stopped before it wrote anything leaves a trial hook that was
# already there (another attempt's, or a record from before the list) alone.
new_esp
mkdir -p "$test_tmp/hooks"
echo theirs >"$test_tmp/hooks/95-omarchy-boot-trial.hook"
run 'state_set phase staged; unwrite' || fail "nothing written is taken away"
[[ -f $test_tmp/hooks/95-omarchy-boot-trial.hook ]] || fail "a trial hook the switch didn't write stays"
pass "files the switch writes are recorded, with what was there before, and never written through a symlink"

# Limine's command line as limine-entry-tool reads it: "=" in
# /etc/default/limine, as older installers wrote it, starts over, dropping
# the drop-ins before it and Omarchy's defaults with them.
mkdir -p "$test_tmp/limine/default"
echo 'KERNEL_CMDLINE[default]+=" quiet splash"' >"$test_tmp/limine/omarchy-defaults.conf"
echo 'KERNEL_CMDLINE[default]+=" resume=UUID=1"' >"$test_tmp/limine/resume.conf"
echo 'KERNEL_CMDLINE[default]="root=UUID=2 rw"' >"$test_tmp/limine/default/limine"
[[ $(run 'limine_cmdline "$1"/limine/*.conf "$1/limine/default/limine"') == $'default\troot=UUID=2 rw\n!omarchy-defaults' ]] ||
  fail "an = in /etc/default/limine starts Limine's command line over" "$(run 'limine_cmdline "$1"/limine/*.conf "$1/limine/default/limine"')"
echo 'KERNEL_CMDLINE[default]+="root=UUID=2 rw"' >"$test_tmp/limine/default/limine"
[[ $(run 'limine_cmdline "$1"/limine/*.conf "$1/limine/default/limine" | params') == "quiet splash resume=UUID=1 root=UUID=2 rw" ]] ||
  fail "+= adds to Limine's command line"
pass "Limine's command line follows its = and += assignments"

# systemd-boot's images carry omarchy-boot-guard while Limine is the fallback,
# run here as the initramfs runs it: in a root of its own, with the system's
# root mounted at /sysroot. A root the image wasn't built for (no boot store in
# its fstab, as before the switch, or no modules for this kernel) moves
# Limine's entry to the front of the boot order, every other entry kept, and
# restarts; a root it was built for, Limine's entry already first, or one
# that's gone changes nothing.
guard=$test_tmp/guard
efivars=$guard/sys/firmware/efi/efivars
mkdir -p "$guard/usr" "$guard/dev" "$guard/sysroot" "$efivars" "$guard/fakebin" "$guard/build"
for link in bin:usr/bin sbin:usr/bin lib:usr/lib lib64:usr/lib; do ln -s "${link#*:}" "$guard/${link%%:*}"; done
cp "$ROOT/default/boot/initcpio/hooks/omarchy-boot-guard" "$guard/hook"
printf '#!/bin/sh\necho rebooted >/rebooted\n' >"$guard/fakebin/reboot"
chmod +x "$guard/fakebin/reboot"
printf 'limine_route=0005\nloader_entry=0006\n' >"$guard/state"
BUILDROOT=$guard OMARCHY_BOOT_STORE=$guard bash -c 'add_binary() { :; }; add_runscript() { :; }; . "$1"; build' _ "$ROOT/default/boot/initcpio/install/omarchy-boot-guard"
order_var=$efivars/BootOrder-8be4df61-93ca-11d2-aa0d-00e098032b8c
guard_boot() {
  rm -f "$guard/rebooted" "$order_var"
  [[ $2 == none ]] || printf "$2" >"$order_var"
  unshare -Urm bash -c '
    set -e
    mount --bind /usr "$1/usr"
    mount --rbind /dev "$1/dev"
    mount -t tmpfs root "$1/sysroot"
    mkdir -p "$1/sysroot/etc"
    printf "%b" "$2" >"$1/sysroot/etc/fstab"
    [[ $3 == 0 ]] || mkdir -p "$1/sysroot/usr/lib/modules/$(uname -r)"
    chroot "$1" /usr/bin/env PATH=/fakebin:/usr/bin bash -c ". /hook; run_latehook" >/dev/null
  ' _ "$guard" "$1" "${3:-1}"
}
order() { hexdump -v -e '1/1 "%02x"' "$order_var"; }
store='UUID=1 / btrfs subvol=/@ 0 0\nUUID=1 /var/lib/omarchy/boot btrfs subvol=/@omarchy-boot 0 0\n'
tried=$efivars/OmarchyBootGuard-0f6b5a8e-6a0b-4d55-9c5e-3a7f2b1c9d40
old='UUID=1 / btrfs subvol=/@ 0 0\n'
touch "$efivars/Boot0005-8be4df61-93ca-11d2-aa0d-00e098032b8c"
guard_boot "$old" '\007\000\000\000\004\000\006\000\002\000\005\000'
[[ $(order) == 070000000500040006000200 && -f $guard/rebooted && -e $tried ]] ||
  fail "a root from before the switch puts Limine first, keeping every entry, records the attempt and restarts" "$(order)"
# Firmware that put its own order back starts systemd-boot again: the recorded
# attempt is cleared and the boot goes on, rather than restarting again.
guard_boot "$old" '\007\000\000\000\006\000\005\000'
[[ ! -e $guard/rebooted && ! -e $tried && $(order) == 0700000006000500 ]] || fail "a second attempt goes on instead of restarting" "$(order)"
guard_boot "$store" '\007\000\000\000\006\000\005\000'
[[ $(order) == 0700000006000500 && ! -e $guard/rebooted ]] || fail "a root the image was built for boots" "$(order)"
guard_boot "$store" '\007\000\000\000\006\000\005\000' 0
[[ $(order) == 0700000005000600 && -f $guard/rebooted ]] || fail "a root without this kernel's modules goes back to Limine" "$(order)"
guard_boot "$store" '\007\000\000\000\005\000\006\000'
[[ ! -e $tried ]] || fail "a root the image was built for clears an earlier attempt"
guard_boot "$old" '\007\000\000\000\005\000\006\000'
[[ ! -e $guard/rebooted ]] || fail "with Limine already first, a boot that came here past it goes on"
guard_boot "$old" none
[[ ! -e $guard/rebooted && ! -e $order_var ]] || fail "a boot order that can't be read is never replaced"
rm "$efivars/Boot0005-8be4df61-93ca-11d2-aa0d-00e098032b8c"
guard_boot "$old" '\007\000\000\000\006\000\005\000'
[[ ! -e $guard/rebooted && $(order) == 0700000006000500 ]] || fail "without Limine's entry nothing changes"
pass "systemd-boot's image sends a root it wasn't built for back to Limine, once, and only then"

# systemd-boot's menu has a way into Limine and its snapshots of its own, whoever
# owns the firmware's fallback path; revert takes it away, and preflight knows it
# as the switch's.
new_esp
mkdir -p "$test_tmp/esp/EFI/limine"
touch "$test_tmp/esp/EFI/limine/limine_x64.efi"
run 'EFI_ARCH=x64; add_limine_menu_entry' || fail "the Limine menu entry is written"
entry=$test_tmp/esp/loader/entries/omarchy-limine-$machine.conf
grep -qx 'title Limine (snapshots)' "$entry" && grep -qx 'efi /EFI/limine/limine_x64.efi' "$entry" || fail "the menu entry starts Limine's loader" "$(cat "$entry")"
[[ $(run 'state_set phase trial; problems=(); esp_is_ours; echo ${#problems[@]}') == 0 ]] || fail "preflight takes the menu entry the switch recorded writing for its own"
run unwrite
[[ ! -e $entry ]] || fail "revert takes the Limine menu entry away"
# One the switch didn't write is another system's, or left by an earlier one.
new_esp
mkdir -p "$test_tmp/esp/loader/entries"
touch "$entry"
[[ $(run 'problems=(); esp_is_ours; echo ${#problems[@]}') == 1 ]] || fail "preflight refuses a Limine entry the switch didn't write"
run 'state_set esp_backed_up 1; restore_esp; unwrite'
[[ -e $entry ]] || fail "revert leaves a Limine entry the switch didn't write"
pass "systemd-boot's menu starts Limine through an entry the switch owns"

# A boot order the machine had before the switch is written without entries
# the firmware no longer has.
new_esp
: >"$test_tmp/efi.log"
rm -rf "$test_tmp/efi.log".*
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_ENTRIES="0001 0002" run 'set_order 0001,0009,0002' || fail "a boot order with a missing entry is written"
grep -qx -- '--quiet --bootorder 0001,0002' "$test_tmp/efi.log" || fail "an entry the firmware dropped is left out" "$(cat "$test_tmp/efi.log")"
pass "boot orders the switch writes leave out entries the firmware no longer has"

# Revert deletes an entry it created only while it still starts the switch's
# loader on this ESP: a number a firmware reset gave another loader stays.
verbose='efibootmgr() {
    echo "Boot0005* Omarchy Boot	HD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\EFI\systemd\systemd-bootx64.efi"
    echo "Boot0007* Other	HD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\EFI\other\x.efi"
  }
  findmnt() { echo /dev/nvme0n1p2; }; lsblk() { echo afb14d5f-1582-4ec5-8a76-a32bc3d163d5; }'
run "$verbose"'
  entry_starts 0005 "$LOADER_PATH" && ! entry_starts 0007 "$LOADER_PATH" && ! entry_starts 0005 ""' ||
  fail "an entry counts as the switch's only while it starts the switch's loader"
pass "revert deletes only entries that still start the switch's loaders"

# Before any switch, a boot image in the switch's namespace is an earlier one's.
new_esp
touch "$test_tmp/esp/EFI/Linux/omarchy-$machine-linux-omarchy-old.efi"
[[ $(run 'problems=(); esp_is_ours; echo ${#problems[@]}') == 1 ]] || fail "preflight refuses a boot image no switch on record wrote"
[[ $(run 'state_set phase trial-failed; problems=(); esp_is_ours; echo ${#problems[@]}') == 0 ]] || fail "a retry knows its own images"
pass "preflight refuses images in the switch's namespace that no switch on record wrote"

# A switch an earlier version staged, without the guard, isn't promoted: a trial
# that proves itself leaves a note to revert and switch again, said once.
new_esp
publish_default
: >"$test_tmp/efi.log"
rm -rf "$test_tmp/efi.log".* "$test_tmp/initcpio"
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_CURRENT=0003 run "$ours"'
  state_set phase trial; state_set loader_entry 0003; confirm; state_set notice_key ""; confirm' || fail "confirm runs on a legacy trial"
[[ $(run 'state_get phase') == trial && -n $(run 'state_get repair') && -z $(run 'state_get notice_key') && ! -s $test_tmp/efi.log ]] ||
  fail "a legacy trial stays a trial, with a note said once and nothing written to the firmware" "$(cat "$test_tmp/store/state")"
mkdir -p "$test_tmp/initcpio/install"
touch "$test_tmp/initcpio/install/omarchy-boot-guard"
pass "a switch an earlier version staged isn't promoted, only told to start over"

# An earlier version that stopped while removing Limine left a step behind:
# revert goes ahead once Limine's packages are back with all their files and
# its loader is still on the ESP, and says what to do otherwise.
for intact in 1 0; do
  new_esp
  mkdir -p "$test_tmp/esp/EFI/limine"
  touch "$test_tmp/esp/EFI/limine/limine_x64.efi"
  status=0
  : >"$test_tmp/efi.log"
  rm -rf "$test_tmp/efi.log".*
  INTACT=$intact PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_ORDER=0004 run 'state_set phase promoted; state_set final_step packages
    live_root() { :; }; omarchy-pkg-present() { return 1; }; pacman() { ((INTACT)); }
    limine_route() { echo 0004; }; restore_esp() { exit 3; }
    revert' >/dev/null 2>"$test_tmp/err" || status=$?
  if ((intact)); then
    ((status == 3)) || fail "revert goes ahead past an earlier version's step with Limine whole" "exit=$status $(cat "$test_tmp/err")"
  else
    ((status == 1)) && [[ $(run 'state_get final_step') == packages ]] && grep -q "Reinstall Limine's packages" "$test_tmp/err" ||
      fail "revert refuses while Limine's files are missing, and says what to do" "exit=$status $(cat "$test_tmp/err")"
  fi
done
pass "revert past an earlier version's retirement needs Limine's packages with every file, and says so"

# Revert removes nothing of systemd-boot's until a Limine entry is in the boot
# order, made and put there if it isn't; one the firmware won't take stops it.
for routable in 1 0; do
  new_esp
  : >"$test_tmp/efi.log"
  rm -rf "$test_tmp/efi.log".*
  status=0
  ROUTABLE=$routable PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_ORDER=0005,0002 EFI_ENTRIES="0002 0005 0009" \
    run 'state_set phase promoted; state_set boot_order 0002; state_set loader_entry 0005; state_set loader_entry_created 1
      live_root() { :; }; limine_route() { ((ROUTABLE)) && echo 0009; }; restore_esp() { exit 3; }
      revert' >/dev/null 2>&1 || status=$?
  if ((routable)); then
    ((status == 3)) && grep -qx -- '--quiet --bootorder 0009,0002' "$test_tmp/efi.log" ||
      fail "revert puts a Limine entry in the boot order before it removes anything" "exit=$status $(cat "$test_tmp/efi.log")"
  else
    ((status == 1)) && ! grep -q -- --delete-bootnum "$test_tmp/efi.log" || fail "without a Limine entry revert removes nothing" "$(cat "$test_tmp/efi.log")"
  fi
done
# A machine whose only saved entry was Limine's, since gone: the saved order
# filters to nothing, so Limine's new entry is part of the first order written.
new_esp
: >"$test_tmp/efi.log"
rm -rf "$test_tmp/efi.log".*
status=0
PATH="$test_tmp/bin:$PATH" EFI_LOG="$test_tmp/efi.log" EFI_ORDER=0005 EFI_ENTRIES="0005 0009" \
  run 'state_set phase promoted; state_set boot_order 0004; state_set loader_entry 0005; state_set loader_entry_created 1
    live_root() { :; }; limine_route() { echo 0009; }; restore_esp() { exit 3; }
    revert' >/dev/null 2>&1 || status=$?
((status == 3)) && [[ $(grep -c -- --bootorder "$test_tmp/efi.log") == 1 ]] && grep -qx -- '--quiet --bootorder 0009' "$test_tmp/efi.log" ||
  fail "a saved order with only Limine's lost entry becomes Limine's new entry" "exit=$status $(cat "$test_tmp/efi.log")"
pass "revert keeps a Limine entry in the boot order before systemd-boot's go"

# After Limine restored a snapshot from before the switch, the root doesn't
# mount the boot store: revert finds it on the root's btrfs when the ESP
# names this machine's images, and leaves another machine's alone.
for ns in "$machine" 89abcdef; do
  new_esp
  mkdir -p "$test_tmp/top/@omarchy-boot" "$test_tmp/esp/loader"
  echo phase=promoted >"$test_tmp/top/@omarchy-boot/state"
  echo "default omarchy-$ns-linux-omarchy-abc.efi" >"$test_tmp/esp/loader/loader.conf"
  rm -f "$test_tmp/mounted"
  run 'TOP=$1/top; mountpoint() { [[ $2 == "$TOP" ]]; }; root_device() { echo /dev/root; }
    log=$1/mounted; mount() { echo "$*" >"$log"; }
    mount_orphan_store'
  if [[ $ns == "$machine" ]]; then
    grep -q 'subvol=/@omarchy-boot /dev/root' "$test_tmp/mounted" || fail "revert mounts this machine's boot store" "$(cat "$test_tmp/mounted" 2>&1)"
  else
    [[ ! -e $test_tmp/mounted ]] || fail "another machine's boot store isn't taken"
  fi
done
pass "revert finds the boot store after Limine restored a root from before the switch"
