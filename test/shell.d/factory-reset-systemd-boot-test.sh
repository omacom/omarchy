#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A machine that switched to systemd-boot goes back to Limine with its factory
# root: the reset puts Limine's binary and boot entry back next to systemd-boot,
# leaves systemd-boot first until the factory root is in place, and only then
# hands the boot order, the fallback loader and the ESP to Limine.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-system-factory-reset" >"$test_tmp/functions"

PARTUUID=bd3f1a3e-749d-43f1-b47b-eb683c17b230
mkdir -p "$test_tmp/bin"

# NVRAM lives in two files: the entries (number, label, loader) and the order.
cat >"$test_tmp/bin/efibootmgr" <<'SH'
#!/bin/bash
nv=$NVRAM
args=()
for a in "$@"; do [[ $a == --quiet ]] || args+=("$a"); done
set -- "${args[@]}"
case ${1:-} in
-v | "")
  printf 'BootCurrent: 0001\nBootOrder: %s\n' "$(<"$nv/order")"
  while IFS=$'\t' read -r num label loader; do
    printf 'Boot%s* %s\tHD(1,GPT,%s,0x800,0x400000)/%s\n' "$num" "$label" "$PARTUUID" "$loader"
  done <"$nv/entries"
  ;;
--bootorder) echo "$2" >"$nv/order" ;;
--delete-bootnum)
  grep -v "^$3"$'\t' "$nv/entries" >"$nv/entries.new" || true
  mv "$nv/entries.new" "$nv/entries"
  tr ',' '\n' <"$nv/order" | grep -vx "$3" | paste -sd, - >"$nv/order.new"
  mv "$nv/order.new" "$nv/order"
  ;;
--create | --create-only)
  [[ -z ${REFUSE_CREATE:-} ]] || exit 1
  create=$1
  while (( $# )); do
    case $1 in --label) label=$2 ;; --loader) loader=$2 ;; esac
    shift
  done
  printf '0007\t%s\t%s\n' "$label" "$loader" >>"$nv/entries"
  [[ $create == --create-only ]] || echo "0007,$(<"$nv/order")" >"$nv/order"
  ;;
esac
SH
cat >"$test_tmp/bin/lsblk" <<'SH'
#!/bin/bash
case $2 in PARTUUID) echo "$PARTUUID" ;; PKNAME) echo nvme0n1 ;; PARTN) echo 1 ;; PARTTYPE) echo "${PARTTYPE:-}" ;; esac
SH
# limine-install lays Limine's binary down as the real one does, and with the
# factory root's ENABLE_LIMINE_FALLBACK=yes makes it the fallback loader,
# whatever was there.
cat >"$test_tmp/bin/chroot" <<'SH'
#!/bin/bash
[[ $2 == /usr/bin/limine-install && $3 == --no-efi-register ]] || exit 1
mkdir -p "$ESP_MNT/EFI/limine" "$ESP_MNT/EFI/BOOT"
printf 'limine\n' >"$ESP_MNT/EFI/limine/limine_x64.efi"
cp "$ESP_MNT/EFI/limine/limine_x64.efi" "$ESP_MNT/EFI/BOOT/BOOTX64.EFI"
SH
chmod +x "$test_tmp/bin/"*

new_machine() {
  local nv=$test_tmp/nvram esp=$test_tmp/esp
  rm -rf "$nv" "$esp"
  mkdir -p "$nv" "$esp/EFI/systemd" "$esp/EFI/BOOT" "$esp/EFI/Linux" "$esp/loader"
  printf '0003\tsystemd-boot\t\\EFI\\systemd\\systemd-bootx64.efi\n0000\tUEFI Shell\tFvFile(shell)\n' >"$nv/entries"
  echo 0003,0000 >"$nv/order"
  printf 'systemd-boot\n' >"$esp/EFI/systemd/systemd-bootx64.efi"
  printf 'systemd-boot\n' >"$esp/EFI/BOOT/BOOTX64.EFI"
  printf 'default omarchy\n' >"$esp/loader/loader.conf"
  printf 'old\n' >"$esp/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi"
  printf 'other\n' >"$esp/EFI/Linux/other-os.efi"
  # What limine-update writes while systemd-boot is still on the ESP.
  cat >"$esp/limine.conf" <<'EOF'
default_entry: 2

/+Omarchy
comment: machine-id=22222222222222222222222222222222 order-priority=50
  //linux-omarchy
  path: boot():/EFI/Linux/omarchy_linux-omarchy.efi#abc

/Systemd-boot
comment: Systemd bootloader
protocol: efi
path: boot():/EFI/systemd/systemd-bootx64.efi

/Windows
protocol: efi
path: boot():/EFI/Microsoft/Boot/bootmgfw.efi

/EFI fallback
comment: Default EFI loader
protocol: efi
path: boot():/EFI/BOOT/BOOTX64.EFI
EOF
}

# Runs production functions in one shell, so state set by one reaches the next.
run_reset() {
  env PATH="$test_tmp/bin:$PATH" NVRAM="$test_tmp/nvram" PARTUUID="$PARTUUID" \
    ESP_MNT="$test_tmp/esp" OMARCHY_BOOT_STORE="$test_tmp/store" bash -c '
    set -euo pipefail
    source "$1/functions"
    ESP_MNT=$1/esp
    esp_device=/dev/nvme0n1p1
    esp_old_id=11111111111111111111111111111111
    LOG_FILE=$1/reset.log
    log() { printf "%s\n" "$1" >>"$ESP_MNT/../log"; }
    fail() { printf "%s\n" "$1" >&2; exit 1; }
    # rebuild_next_boot copies the ESP before anything touches it.
    esp_backup=$1/esp-backup
    rm -rf "$esp_backup"
    backup_esp "$ESP_MNT" "$esp_backup"
    eval "$2"
  ' _ "$test_tmp" "$1"
}

order() { cat "$test_tmp/nvram/order"; }

new_machine
run_reset 'prepare_limine_return /next' || fail "the reset puts Limine back"
grep -q $'^0007\tLimine\t\\\\EFI\\\\limine\\\\limine_x64.efi$' "$test_tmp/nvram/entries" ||
  fail "Limine gets a boot entry for its binary" "$(cat "$test_tmp/nvram/entries")"
[[ $(order) == 0003,0000 ]] || fail "systemd-boot stays first until the factory root is in place" "$(order)"
pass "the reset gives Limine a boot entry and leaves systemd-boot first"

# The production cleanup trap, after a reset that failed once Limine's entry
# was added: nothing else is mounted or staged, so only NVRAM is undone.
new_machine
run_reset 'prepare_limine_return /next
  TOP_MNT=$1/no-top NEXT_NAME=@omarchy-reset-next reset_committed=0
  cleanup' || fail "the cleanup trap runs after a failed reset"
! grep -q Limine "$test_tmp/nvram/entries" && [[ $(order) == 0003,0000 ]] ||
  fail "a failed reset leaves NVRAM as it was" "$(cat "$test_tmp/nvram/entries"; order)"
pass "a reset that fails before the switch leaves systemd-boot booting"

new_machine
run_reset 'prepare_limine_return /next; commit_systemd_boot_return' || fail "the reset commits the return to Limine"
[[ $(order) == 0007,0000 ]] || fail "Limine goes first and systemd-boot's entry goes" "$(order)"
! grep -q systemd-boot "$test_tmp/nvram/entries" || fail "systemd-boot's boot entry is removed"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == limine ]] || fail "Limine is the fallback loader again"
[[ ! -e $test_tmp/esp/EFI/systemd && ! -e $test_tmp/esp/loader/loader.conf ]] || fail "systemd-boot's files leave the ESP"
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi ]] || fail "the old system's boot images leave the ESP"
[[ -f $test_tmp/esp/EFI/Linux/other-os.efi ]] || fail "another system's boot image stays"
menu=$(grep '^/' "$test_tmp/esp/limine.conf" | paste -sd' ' -)
[[ $menu == "/+Omarchy /Windows" ]] || fail "Limine's menu loses systemd-boot and the fallback that is Limine now" "$menu"
pass "once the factory root is in place, Limine boots it and systemd-boot is gone"

# A fallback that is not systemd-boot's, such as another system's, stays.
new_machine
printf 'windows\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
run_reset 'prepare_limine_return /next; commit_systemd_boot_return' || fail "the reset commits with a foreign fallback"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == windows ]] || fail "another system's fallback loader stays"
grep -q '^/EFI fallback' "$test_tmp/esp/limine.conf" || fail "Limine's menu keeps another system's fallback loader"
pass "the reset leaves a fallback loader that isn't systemd-boot's"

# Limine's entry survived from before the switch: the reset reuses it.
new_machine
printf '0005\tLimine\t\\EFI\\limine\\limine_x64.efi\n' >>"$test_tmp/nvram/entries"
echo 0003,0000,0005 >"$test_tmp/nvram/order"
run_reset 'prepare_limine_return /next; [[ $limine_entry == 0005 && -z ${limine_entry_created:-} ]]
  commit_systemd_boot_return' || fail "the reset reuses Limine's entry"
[[ $(grep -c Limine "$test_tmp/nvram/entries") == 1 && $(order) == 0005,0000 ]] ||
  fail "Limine's old entry goes first, with no second one" "$(cat "$test_tmp/nvram/entries"; order)"
pass "the reset reuses a Limine boot entry that survived the switch"

new_machine
status=0
REFUSE_CREATE=1 run_reset 'prepare_limine_return /next' 2>"$test_tmp/err" || status=$?
(( status == 1 )) && grep -q 'refused a boot entry' "$test_tmp/err" ||
  fail "firmware that refuses the entry stops the reset" "$(cat "$test_tmp/err")"
pass "the reset stops when the firmware refuses Limine's boot entry"

# Another installation booted through systemd-boot on this ESP before the
# switch, which saved its loader and loader.conf and reused its entry: the
# reset gives all three back.
new_machine
rm -rf "$test_tmp/store"
mkdir -p "$test_tmp/store/backup/esp/systemd"
printf 'theirs\n' >"$test_tmp/store/backup/esp/systemd/systemd-bootx64.efi"
printf 'default theirs\n' >"$test_tmp/store/backup/esp/loader.conf"
printf 'esp_backed_up=1\n' >"$test_tmp/store/state"
run_reset 'prepare_limine_return /next; commit_systemd_boot_return' || fail "the reset commits next to another installation"
grep -q $'^0003\tsystemd-boot' "$test_tmp/nvram/entries" || fail "the other installation's boot entry stays" "$(cat "$test_tmp/nvram/entries")"
[[ $(order) == 0007,0003,0000 ]] || fail "Limine goes first and the other installation's entry stays in the order" "$(order)"
[[ $(<"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi") == theirs && $(<"$test_tmp/esp/loader/loader.conf") == "default theirs" ]] ||
  fail "the other installation's systemd-boot comes back"
rm -rf "$test_tmp/store"
pass "the reset gives another installation back its systemd-boot"

# Factory reset refuses when Omarchy Secure Boot is enabled, without blocking
# non-opted-in users who enrolled their own keys.
run_reset_main() {
  (
    source "$test_tmp/functions"
    boot_store() { echo "$test_tmp/store"; }
    omarchy-cmd-present() { return 1; }
    gum() { printf "%s\n" "$*"; }
    export LOG_FILE="$test_tmp/reset.log"
    main
  ) 2>&1 || true
}
mkdir -p "$test_tmp/store"
printf 'phase=active\nsecure_boot=enabled\n' >"$test_tmp/store/state"
out=$(run_reset_main)
[[ $out == *"Omarchy Secure Boot is enabled"* ]] || fail "factory reset refused when secure_boot=enabled" "$out"
printf 'phase=active\n' >"$test_tmp/store/state"
out=$(run_reset_main)
[[ $out != *"Omarchy Secure Boot is enabled"* ]] || fail "factory reset must not block non-opted-in users" "$out"
rm -rf "$test_tmp/store"
pass "factory reset refuses only when Omarchy secure_boot=enabled"

# Installed beside Windows, the factory root's fstab mounts Windows' ESP at
# /efi and an XBOOTLDR partition at /boot. The reset finds both, whichever
# comes first, and only a partition of XBOOTLDR's type holds the boot images.
xbootldr_type=bc13c2ff-59e6-4262-a352-b275fd6f7172
printf 'UUID=R / btrfs subvol=/@ 0 0\nUUID=B /boot vfat umask=0077 0 2\nUUID=E /efi vfat umask=0077 0 2\n' >"$test_tmp/fstab-split"
[[ $(PARTTYPE=$xbootldr_type run_reset 'next_boot_partitions "$1/fstab-split"') == "UUID=E /efi /dev/disk/by-uuid/B" ]] ||
  fail "the ESP is /efi and the XBOOTLDR partition /boot" "$(PARTTYPE=$xbootldr_type run_reset 'next_boot_partitions "$1/fstab-split"')"
[[ $(PARTTYPE=c12a7328-f81f-11d2-ba4b-00a0c93ec93b run_reset 'next_boot_partitions "$1/fstab-split"') == "UUID=E /efi " ]] ||
  fail "a /boot that isn't an XBOOTLDR partition holds no boot images"
[[ $(PARTTYPE="" run_reset 'next_boot_partitions "$1/fstab-split"') == "UUID=E /efi /dev/disk/by-uuid/B" ]] ||
  fail "a /boot whose type can't be read still holds the boot images, never Windows' ESP"
printf 'UUID=R / btrfs subvol=/@ 0 0\nUUID=X /boot vfat umask=0077 0 2\n' >"$test_tmp/fstab-single"
[[ $(run_reset 'next_boot_partitions "$1/fstab-single"') == "UUID=X /boot " ]] || fail "one ESP at /boot is the ESP"
pass "the reset finds the ESP and an XBOOTLDR partition beside it in the factory root's fstab"

# Windows' ESP and the XBOOTLDR partition beside it.
new_split() {
  rm -rf "$test_tmp/esp" "$test_tmp/xbootldr" "$test_tmp/top"
  mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot" "$test_tmp/esp/EFI/BOOT" "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader" \
    "$test_tmp/xbootldr/EFI/Linux" "$test_tmp/top/@omarchy-boot-next"
  printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
  printf 'windows\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  printf 'old\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
  printf 'timeout 0\ndefault omarchy-11111111-linux-omarchy-abc.efi\n' >"$test_tmp/esp/loader/loader.conf"
  printf 'old\n' >"$test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi"
}
split_reset() {
  run_reset 'xbootldr_mnt=$1/xbootldr TOP_MNT=$1/top NEXT_NAME=@omarchy-reset-next
    esp_paths=loader esp_new_id=22222222222222222222222222222222
    umount() { :; }
    rm -rf "$esp_backup"; backup_esp "$ESP_MNT" "$esp_backup" loader
    xbootldr_backup=$1/xbootldr-backup; rm -rf "$xbootldr_backup"; backup_esp "$xbootldr_mnt" "$xbootldr_backup"
    esp_restore=$ESP_MNT
    # What the install in the factory root writes.
    printf "new\n" >"$ESP_MNT/EFI/systemd/systemd-bootx64.efi"
    printf "new\n" >"$xbootldr_mnt/EFI/Linux/omarchy-22222222-linux-omarchy-def.efi"
    echo omarchy-22222222-linux-omarchy-def.efi >"$TOP_MNT/@omarchy-boot-next/pending-default"
    '"$1"
}

new_split
split_reset 'commit_next_boot' || fail "the reset commits beside an XBOOTLDR partition"
[[ $(sed -n 's/^default //p' "$test_tmp/esp/loader/loader.conf") == omarchy-22222222-linux-omarchy-def.efi ]] ||
  fail "the factory system's default goes into the ESP's loader.conf" "$(cat "$test_tmp/esp/loader/loader.conf")"
[[ ! -e $test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi && -f $test_tmp/xbootldr/EFI/Linux/omarchy-22222222-linux-omarchy-def.efi ]] ||
  fail "the old owner's images leave the XBOOTLDR partition" "$(ls "$test_tmp/xbootldr/EFI/Linux")"
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == windows && $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == windows ]] ||
  fail "Windows' files on its ESP are untouched"
pass "a reset beside an XBOOTLDR partition hands the factory system its images there and its default on the ESP"

# A reset that fails before the switch puts both partitions back, and of
# Windows' ESP only systemd-boot's files: a Windows file that changed meanwhile stays.
new_split
split_reset 'printf "updated\n" >"$ESP_MNT/EFI/BOOT/BOOTX64.EFI"
  mkdir -p "$TOP_MNT/$NEXT_NAME"; reset_committed=0
  cleanup' || fail "the cleanup trap runs beside an XBOOTLDR partition"
[[ $(<"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi") == old ]] || fail "this system's systemd-boot comes back on the ESP"
[[ -f $test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi && ! -e $test_tmp/xbootldr/EFI/Linux/omarchy-22222222-linux-omarchy-def.efi ]] ||
  fail "the XBOOTLDR partition gets this system's images back" "$(ls "$test_tmp/xbootldr/EFI/Linux")"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == updated ]] || fail "Windows' fallback loader isn't rewritten"
pass "a reset that fails beside an XBOOTLDR partition restores both partitions and leaves Windows' files alone"
