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
# The XBOOTLDR partition's type is $PARTTYPE, every other partition an ESP;
# the disk lists both.
esp=c12a7328-f81f-11d2-ba4b-00a0c93ec93b
case $2 in
PARTUUID) echo "$PARTUUID" ;;
PKNAME) echo nvme0n1 ;;
PARTN) echo 1 ;;
PARTTYPE)
  case ${@: -1} in
  *xbootldr*) echo "${PARTTYPE:-}" ;;
  /dev/nvme0n1) echo "$esp"; [[ -z ${PARTTYPE:-} ]] || echo "$PARTTYPE" ;;
  *) echo "$esp" ;;
  esac
  ;;
esac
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
# /efi and an XBOOTLDR partition at /boot. The reset reads them with the same
# omarchy-boot-partitions a running system uses, mounts both apart, names them
# to the install in the factory root, and stages its default on the ESP before
# the root is activated. mount and chroot are recorded; the install writes
# where the binds would have taken it.
mkdir -p "$test_tmp/dev" "$test_tmp/disk/by-uuid"
for part in esp xbootldr; do : >"$test_tmp/dev/$part"; done
ln -sfn "$test_tmp/dev/esp" "$test_tmp/disk/by-uuid/E"
ln -sfn "$test_tmp/dev/xbootldr" "$test_tmp/disk/by-uuid/B"
xbootldr_type=bc13c2ff-59e6-4262-a352-b275fd6f7172

new_split() {
  rm -rf "$test_tmp/esp" "$test_tmp/xbootldr" "$test_tmp/top" "$test_tmp/next"
  mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot" "$test_tmp/esp/EFI/BOOT" "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader" \
    "$test_tmp/xbootldr/EFI/Linux" "$test_tmp/top" "$test_tmp/next/etc" "$test_tmp/next/usr/lib/snapper/plugins"
  printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
  printf 'windows\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  printf 'old\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
  printf 'timeout 0\ndefault omarchy-11111111-linux-omarchy-abc.efi\n' >"$test_tmp/esp/loader/loader.conf"
  printf 'old\n' >"$test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi"
  printf 'UUID=R / btrfs subvol=/@ 0 0\nUUID=B /boot vfat umask=0077 0 2\nUUID=E /efi vfat umask=0077 0 0\n' >"$test_tmp/next/etc/fstab"
  : >"$test_tmp/next/usr/lib/snapper/plugins/20-omarchy-boot"
  echo 22222222222222222222222222222222 >"$test_tmp/next/etc/machine-id"
  : >"$test_tmp/mounts.log"
}
# rebuild_next_boot as the reset runs it, then $1.
split_reset() {
  PARTTYPE=${PARTTYPE-$xbootldr_type} OMARCHY_BOOT_DISK_BY="$test_tmp/disk" BIN="$ROOT/bin" run_reset '
    PATH=$BIN:$PATH T=$1
    TOP_MNT=$1/top NEXT_NAME=@omarchy-reset-next XBOOTLDR_MNT=$1/xbootldr RESET_BOOT=efi
    esp_old_id=11111111111111111111111111111111
    mount() { echo "mount $*" >>"$T/mounts.log"; }
    umount() { :; }; mountpoint() { return 1; }; swapoff() { :; }
    btrfs() { [[ $2 == create ]] && mkdir -p "$3"; return 0; }
    cat() { [[ $1 == /etc/machine-id ]] && echo "$esp_old_id" || command cat "$@"; }
    chroot() {
      echo "chroot $*" >>"$T/mounts.log"
      # What omarchy-boot-switch install writes through the binds.
      printf "new\n" >"$ESP_MNT/EFI/systemd/systemd-bootx64.efi"
      printf "new\n" >"$xbootldr_mnt/EFI/Linux/omarchy-22222222-linux-omarchy-def.efi"
      [[ -n ${NO_DEFAULT:-} ]] || echo omarchy-22222222-linux-omarchy-def.efi >"$TOP_MNT/@omarchy-boot-next/pending-default"
    }
    rebuild_next_boot "$1/next"
    '"$1"
}

new_split
split_reset 'activate_next_default && commit_next_boot' || fail "the reset runs beside an XBOOTLDR partition"
grep -qx "mount $test_tmp/dev/esp $test_tmp/esp" "$test_tmp/mounts.log" &&
  grep -qx "mount $test_tmp/dev/xbootldr $test_tmp/xbootldr" "$test_tmp/mounts.log" &&
  grep -qx "mount --bind $test_tmp/esp $test_tmp/next/efi" "$test_tmp/mounts.log" &&
  grep -qx "mount --bind $test_tmp/xbootldr $test_tmp/next/boot" "$test_tmp/mounts.log" ||
  fail "the reset mounts Windows' ESP at /efi and the XBOOTLDR partition at /boot in the factory root" "$(cat "$test_tmp/mounts.log")"
grep -q "chroot $test_tmp/next env .*OMARCHY_BOOT_ESP=/efi OMARCHY_BOOT_XBOOTLDR=/boot /usr/bin/omarchy-boot-switch install" "$test_tmp/mounts.log" ||
  fail "the install in the factory root is told both partitions" "$(cat "$test_tmp/mounts.log")"
[[ $(sed -n 's/^default //p' "$test_tmp/esp/loader/loader.conf") == omarchy-22222222-linux-omarchy-def.efi && ! -e $test_tmp/esp/loader/loader.conf.omarchy-reset ]] ||
  fail "the factory system's staged default becomes the ESP's loader.conf" "$(cat "$test_tmp/esp/loader/loader.conf")"
grep -qx 'timeout 0' "$test_tmp/esp/loader/loader.conf" || fail "the rest of loader.conf stays"
[[ ! -e $test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi && -f $test_tmp/xbootldr/EFI/Linux/omarchy-22222222-linux-omarchy-def.efi ]] ||
  fail "the old owner's images leave the XBOOTLDR partition" "$(ls "$test_tmp/xbootldr/EFI/Linux")"
[[ ! -e $test_tmp/top/@omarchy-boot-next/pending-default ]] || fail "the pending default goes once loader.conf has it"
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == windows && $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == windows ]] ||
  fail "Windows' files on its ESP are untouched"
pass "a reset beside an XBOOTLDR partition mounts both, hands the factory system its images there and its default on the ESP"

# An XBOOTLDR partition the reset can't be sure of stops it before anything is mounted.
new_split
status=0
PARTTYPE="" split_reset ':' 2>/dev/null || status=$?
((status != 0)) && [[ ! -s $test_tmp/mounts.log ]] || fail "a /boot whose type can't be read stops the reset before mounting" "$(cat "$test_tmp/mounts.log")"
new_split
status=0
PARTTYPE=c12a7328-f81f-11d2-ba4b-00a0c93ec93b split_reset ':' 2>/dev/null || status=$?
((status != 0)) && [[ ! -s $test_tmp/mounts.log ]] || fail "a /boot that isn't an XBOOTLDR partition stops the reset"
pass "the reset refuses a factory root whose boot partitions it can't be sure of"

# A full ESP fails the reset while staging the default, before the root is
# activated; and a default that doesn't take keeps the old images and the
# pending default for the next attempt.
new_split
chmod 555 "$test_tmp/esp/loader"
status=0
split_reset ':' 2>/dev/null || status=$?
chmod 755 "$test_tmp/esp/loader"
chmod -R u+w "$test_tmp/esp-backup" 2>/dev/null || true
((status != 0)) && [[ -f $test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi ]] ||
  fail "a default that can't be staged fails the reset before activation"
new_split
status=0
NO_DEFAULT=1 split_reset ':' 2>/dev/null || status=$?
((status != 0)) && [[ ! -e $test_tmp/esp/loader/loader.conf.omarchy-reset ]] ||
  fail "an install that left no default fails the reset before activation"
chmod -R u+w "$test_tmp/esp-backup" 2>/dev/null || true
new_split
split_reset ':' || fail "staging runs"
[[ -f $test_tmp/esp/loader/loader.conf.omarchy-reset && $(sed -n 's/^default //p' "$test_tmp/esp/loader/loader.conf") == omarchy-11111111-linux-omarchy-abc.efi &&
  -f $test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi ]] ||
  fail "until activation, loader.conf and the images still boot this system"
pass "the factory system's default is staged and read back before activation, or the reset fails"

# A reset that fails before the switch puts both partitions back, and of
# Windows' ESP only systemd-boot's files: a Windows file that changed meanwhile stays.
new_split
split_reset 'printf "updated\n" >"$ESP_MNT/EFI/BOOT/BOOTX64.EFI"
  mkdir -p "$TOP_MNT/$NEXT_NAME"; reset_committed=0
  cleanup' || fail "the cleanup trap runs beside an XBOOTLDR partition"
[[ $(<"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi") == old && ! -e $test_tmp/esp/loader/loader.conf.omarchy-reset ]] ||
  fail "this system's systemd-boot and loader.conf come back on the ESP" "$(find "$test_tmp/esp/loader")"
[[ -f $test_tmp/xbootldr/EFI/Linux/omarchy-11111111-linux-omarchy-abc.efi && ! -e $test_tmp/xbootldr/EFI/Linux/omarchy-22222222-linux-omarchy-def.efi ]] ||
  fail "the XBOOTLDR partition gets this system's images back" "$(ls "$test_tmp/xbootldr/EFI/Linux")"
[[ $(<"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == updated ]] || fail "Windows' fallback loader isn't rewritten"
pass "a reset that fails beside an XBOOTLDR partition restores both partitions and leaves Windows' files alone"

# Factory roots can predate boot-cmdline as well as the top-level layout.
# Reject a call to a missing helper, rather than allowing a chroot stub to
# hide that incompatibility. The fallback's two formats must be consumable.
for helper in old modern; do
  factory=$test_tmp/factory-$helper
  mkdir -p "$test_tmp/top/@swap" "$factory/etc" "$factory/usr/bin"
  : >"$test_tmp/top/@swap/swapfile"
  if [[ $helper == modern ]]; then
    touch "$factory/usr/bin/omarchy-boot-cmdline"
    chmod +x "$factory/usr/bin/omarchy-boot-cmdline"
  fi
  printf 'UUID=factory / btrfs subvol=@ 0 0\nUUID=old /swap btrfs subvol=/@/swap,subvolid=257 0 0\n/swap/swapfile none swap defaults 0 0\n' >"$factory/etc/fstab"
  bash -c '
    set -euo pipefail
    source "$1/functions"
    TOP_MNT=$1/top
    findmnt() { if [[ $2 == SOURCE ]]; then echo "/dev/mapper/root[/@swap]"; else echo root-uuid; fi; }
    btrfs() { [[ ${@: -1} == "$TOP_MNT/@swap/swapfile" ]] || return 1; echo 4242; }
    mount() { printf "%s\n" "$*" >"$TOP_MNT/mount"; }
    chroot() {
      [[ -x $1/usr/bin/omarchy-boot-cmdline ]] || return 127
      printf "%s\n" "$*" >"$TOP_MNT/chroot"
    }
    prepare_shared_hibernation_swap "$2"
    [[ $next_swap_mounted == 1 ]]
    if [[ ! -x $2/usr/bin/omarchy-boot-cmdline ]]; then
      declare -A KERNEL_CMDLINE=()
      source "$2/etc/limine-entry-tool.d/resume.conf"
      [[ ${KERNEL_CMDLINE[default]} == " resume=/dev/mapper/root resume_offset=4242" ]]
      [[ $(<"$2/etc/cmdline.d/resume.conf") == "resume=/dev/mapper/root resume_offset=4242" ]]
    fi
  ' _ "$test_tmp" "$factory" || fail "$helper factory root reuses top-level hibernation swap"
  grep -Fxq 'UUID=root-uuid /swap btrfs subvol=@swap 0 0' "$factory/etc/fstab" &&
    ! grep -q 'subvolid=\|subvol=/@/swap' "$factory/etc/fstab" &&
    grep -Fxq 'UUID=factory / btrfs subvol=@ 0 0' "$factory/etc/fstab" &&
    grep -Fxq '/swap/swapfile none swap defaults 0 0' "$factory/etc/fstab" &&
    [[ -f $factory/etc/mkinitcpio.conf.d/omarchy_resume.conf ]] ||
    fail "$helper factory root keeps its own activation policy but receives the live mount and offset"
done
grep -q 'resume=/dev/mapper/root resume_offset=4242' "$test_tmp/top/chroot" || fail "modern factory root uses boot-cmdline"
pass "factory reset supports shared swap with and without boot-cmdline in the factory image"

# Run main through the real header guard. Any attempt to confirm, stage a root
# or mask a service leaves a marker. Saved or malformed headers must stop
# before all three, including with a clean file in the other layout.
reset_with_swap() {
  PAGE_SIZE=$1 bash -c '
    set -euo pipefail
    source "$1/functions"
    TOP_MNT=$1/guard LOG_FILE=$1/guard.log
    boot_state() { :; }; boot_store() { echo "$TOP_MNT/no-store"; }
    omarchy-cmd-present() { return 0; }; root_is_btrfs_at() { return 0; }
    root_device() { echo /dev/test; }; mountpoint() { return 0; }
    require_factory_snapshot() { :; }; reset_boot_owner() { return 0; }
    getconf() { echo "$PAGE_SIZE"; }
    fail() { echo "$*" >&2; exit 1; }
    confirm_reset() { touch "$TOP_MNT/reached-confirm"; exit 0; }
    systemctl() { touch "$TOP_MNT/mutated"; }
    stage_full_reset() { touch "$TOP_MNT/mutated"; }
    main
  ' _ "$test_tmp"
}
mkdir -p "$test_tmp/guard/@swap" "$test_tmp/guard/@/swap"
for page_size in 4096 16384 65536; do
  for layout in @swap @/swap; do
    for magic in SWAPSPACE2 S1SUSPEND truncated; do
      rm -f "$test_tmp/guard/reached-confirm"
      for file in "$test_tmp/guard/@swap/swapfile" "$test_tmp/guard/@/swap/swapfile"; do
        dd if=/dev/zero of="$file" bs="$page_size" count=1 status=none
        printf SWAPSPACE2 | dd of="$file" bs=1 seek=$((page_size - 10)) conv=notrunc status=none
      done
      file=$test_tmp/guard/$layout/swapfile
      if [[ $magic == truncated ]]; then
        : >"$file"
      else
        printf '%s' "$magic" | dd of="$file" bs=1 seek=$((page_size - 10)) conv=notrunc status=none
      fi
      status=0
      reset_with_swap "$page_size" 2>"$test_tmp/header.err" || status=$?
      if [[ $magic == SWAPSPACE2 ]]; then
        (( status == 0 )) && [[ -f $test_tmp/guard/reached-confirm ]] || fail "clean $layout swap allows reset ($page_size)" "$(cat "$test_tmp/header.err")"
      else
        (( status != 0 )) && [[ ! -e $test_tmp/guard/reached-confirm && ! -e $test_tmp/guard/mutated ]] &&
          grep -q 'hibernation image' "$test_tmp/header.err" || fail "saved or malformed $layout swap blocks reset before staging ($page_size)" "$(cat "$test_tmp/header.err")"
      fi
    done
  done
done
pass "factory reset checks both layouts and rejects saved/truncated images before confirmation or mutation for all page sizes"
