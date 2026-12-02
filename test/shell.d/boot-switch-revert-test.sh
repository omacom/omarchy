#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The switch to systemd-boot against a fake firmware that starts BootNext or
# the first loader in BootOrder it can find, refuses writes when told to, and
# keeps each disk's entries apart. The switch arms one trial, promotes only on
# proof, cleans up only after an ordinary boot proves the boot order, rolls
# back to Limine without pacman when Limine runs instead, and resumes from its
# record after a cut injected into the step itself.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-switch" >"$test_tmp/functions"

echo 0123456789abcdef0123456789abcdef >"$test_tmp/machine-id"
machine=01234567
mid=0123456789abcdef0123456789abcdef
LOADER_GUID=4a67b082-0a4c-41cf-b6c7-440b29bb8c4f
GLOBAL_GUID=8be4df61-93ca-11d2-aa0d-00e098032b8c
OMARCHY_GUID=c3cd5a8e-0b1d-4ab4-9b8e-6f6d61726368
PARTUUID=aaaa-bbbb
LIVE=omarchy-$machine-linux-omarchy-abc.efi
CAND=omarchy-$machine-linux-omarchy-def.efi

mkdir -p "$test_tmp/bin"
# Entries are "NUM PARTUUID PATH LABEL" lines; BootCurrent, BootNext and
# BootOrder are files. refuse-bootorder holds how many order writes fail.
cat >"$test_tmp/bin/efibootmgr" <<'SH'
#!/bin/bash
fw=$FW
# HD() for a GPT partition GUID, a File() path and the end node, as the hex
# efibootmgr 18 prints under an entry.
dp_bytes() {
  python3 -I -c '
import sys, uuid
hd = bytes([4, 1, 42, 0]) + (1).to_bytes(4, "little") + (2048).to_bytes(8, "little") + (1048576).to_bytes(8, "little") + uuid.UUID(sys.argv[1]).bytes_le + bytes([2, 2])
nodes = [hd]
for part in sys.argv[2:]:
    name = (part + "\0").encode("utf-16-le")
    nodes.append(bytes([4, 4]) + (4 + len(name)).to_bytes(2, "little") + name)
nodes.append(bytes([0x7f, 0xff, 4, 0]))
print(" / ".join(" ".join("%02x" % b for b in n) for n in nodes))
' "$@"
}
log() { echo "$*" >>"$fw/log"; }
verbose=0 write=0 create="" delete="" activate="" bootnum=""
while (($#)); do
  case $1 in
  -v) verbose=1 ;;
  --bootorder)
    write=1
    left=$(cat "$fw/refuse-bootorder" 2>/dev/null || echo 0)
    if ((left > 0)); then echo $((left - 1)) >"$fw/refuse-bootorder"; exit 1; fi
    # As efibootmgr 18 does: an order naming a missing entry is refused.
    for n in ${2//,/ }; do grep -q "^$n " "$fw/entries" || { echo "efibootmgr: Boot$n doesn't exist" >&2; exit 1; }; done
    log "bootorder $2"; echo "$2" >"$fw/order"; shift ;;
  --bootnext) write=1; log "bootnext $2"; [[ -f $fw/drop-bootnext ]] || echo "$2" >"$fw/next"; shift ;;
  --delete-bootnext) write=1; log "delete-bootnext"; rm -f "$fw/next" ;;
  --delete-bootnum) delete=1 ;;
  --active) activate=1; [[ ! -f $fw/refuse-activate ]] || exit 1 ;;
  --bootnum) write=1; bootnum=$2; shift ;;
  --create-only) create=1 ;;
  --disk | --part) shift ;;
  --label) label=$2; shift ;;
  --loader) loader=$2; shift ;;
  esac
  shift
done
if [[ -n $bootnum && -n $delete ]]; then
  [[ ! -f $fw/refuse-delete ]] || exit 1
  log "delete $bootnum"
  grep -v "^$bootnum " "$fw/entries" >"$fw/entries.new" || true; mv "$fw/entries.new" "$fw/entries"
  tr ',' '\n' <"$fw/order" | grep -vx "$bootnum" | paste -sd, - >"$fw/order.new" || true; mv "$fw/order.new" "$fw/order"
fi
# Entries listed in $fw/inactive aren't LOAD_OPTION_ACTIVE: no "*".
if [[ -n $bootnum && -n $activate ]]; then
  log "activate $bootnum"
  { grep -vx "$bootnum" "$fw/inactive" 2>/dev/null || true; } >"$fw/inactive.new"; mv "$fw/inactive.new" "$fw/inactive"
fi
if [[ -n $create ]]; then
  num=${bootnum:-$(printf '%04X' $(( $(wc -l <"$fw/entries") + 16 )))}
  echo "$num $PARTUUID $loader $label" >>"$fw/entries"
  log "create $num $loader"
  exit 0
fi
((write)) && exit 0
listing() {
[[ -f $fw/current ]] && echo "BootCurrent: $(cat "$fw/current")"
[[ -f $fw/next ]] && echo "BootNext: $(cat "$fw/next")"
echo "BootOrder: $(cat "$fw/order")"
while read -r num uuid path label; do
  if ((verbose)) && [[ $path == DISK ]]; then
    printf 'Boot%s* %s\tPciRoot(0x0)/Pci(0x1,0x0){auto_created_boot_option}\n' "$num" "$label"
  elif ((verbose)) && [[ $path == DISK:* ]]; then
    printf 'Boot%s* %s\tPciRoot(0x0)/Pci(0x1,0x0)/File(%s)\n' "$num" "$label" "${path#DISK:}"
  elif ((verbose)) && [[ $path == FILE:* ]]; then
    printf 'Boot%s* %s\tHD(1,GPT,%s,0x800,0x100000)/File(%s)\n' "$num" "$label" "$uuid" "${path#FILE:}"
  elif ((verbose)) && [[ $path == OPT:* ]]; then
    printf 'Boot%s* %s\tHD(1,GPT,%s,0x800,0x100000)/File(%s)RC\n' "$num" "$label" "$uuid" "${path#OPT:}"
  elif ((verbose)); then
    printf 'Boot%s* %s\tHD(1,GPT,%s,0x800,0x100000)/%s\n' "$num" "$label" "$uuid" "$path"
  else
    printf 'Boot%s* %s\n' "$num" "$label"
  fi
done <"$fw/entries"
}
listing | while IFS= read -r line; do
  if [[ $line =~ ^Boot([0-9A-F]{4})\* ]] && grep -qx "${BASH_REMATCH[1]}" "$fw/inactive" 2>/dev/null; then line=${line/\*/}; fi
  printf '%s\n' "$line"
done
SH
# pacman's local database and the packages' files under $PKG_ROOT, made to
# match $PKGS: an entry and its payload for each package listed, gone for
# each that isn't. Entries already there are left alone, so a test can damage
# one.
cat >"$test_tmp/bin/materialize-pkgs" <<'SH'
#!/bin/bash
for name in omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync omarchy-boot-systemd; do
  entry=$PACMAN_LOCAL_DIR/$name-1-1
  if grep -qx "$name" "$PKGS"; then
    compgen -G "$PACMAN_LOCAL_DIR/$name-[0-9]*" >/dev/null && continue
    mkdir -p "$entry" "$PKG_ROOT/usr/share/$name"
    printf '%s payload\n' "$name" >"$PKG_ROOT/usr/share/$name/payload"
    printf '%%NAME%%\n%s\n\n%%VERSION%%\n1-1\n\n' "$name" >"$entry/desc"
    printf '%%FILES%%\nusr/\nusr/share/\nusr/share/%s/\nusr/share/%s/payload\n\n' "$name" "$name" >"$entry/files"
    printf '#mtree\n/set type=file\n./.PKGINFO size=1\n./usr/share/%s/payload size=%s sha256digest=%s\n' "$name" \
      "$(stat -c %s "$PKG_ROOT/usr/share/$name/payload")" "$(sha256sum "$PKG_ROOT/usr/share/$name/payload" | cut -d' ' -f1)" | gzip >"$entry/mtree"
  else
    rm -rf "$PACMAN_LOCAL_DIR/$name"-[0-9]* "$PKG_ROOT/usr/share/$name"
  fi
done
SH
# Package state: one name per line in $PKGS, with omarchy-boot-systemd's
# version. A pacman -U of the cached package swaps the Limine stack out and
# installs its hook and plugin; pacman-fails fails before any change,
# pacman-cut after all of it.
cat >"$test_tmp/bin/pacman" <<'SH'
#!/bin/bash
echo "pacman $*" >>"$FW/pacman.log"
materialize-pkgs
case $1 in
-U)
  [[ ! -f $FW/pacman-fails ]] || exit 1
  echo "pacman -U" >>"$FW/seq"
  ls "$ESP_DIR"/EFI/Linux/*.reserve >>"$FW/reserve-at-handoff" 2>/dev/null || true
  grep -vxE 'omarchy-boot|limine|limine-mkinitcpio-hook|limine-snapper-sync' "$PKGS" >"$PKGS.new" || true
  echo omarchy-boot-systemd >>"$PKGS.new"; mv "$PKGS.new" "$PKGS"; materialize-pkgs
  mkdir -p "$ETC_DIR/pacman.d/hooks"; echo omarchy-boot-systemd >"$ETC_DIR/pacman.d/hooks/90-mkinitcpio-install.hook"
  touch "$FW/marker"
  [[ ! -f $FW/pacman-cut ]] || exit 1
  ;;
-Q)
  if grep -qx "$2" "$PKGS"; then d=$(compgen -G "$PACMAN_LOCAL_DIR/$2-[0-9]*" | head -1); echo "$2 ${d##*/$2-}"
  elif [[ $2 == omarchy-boot ]] && grep -qx omarchy-boot-systemd "$PKGS"; then echo "omarchy-boot-systemd 1-1"
  else exit 1; fi ;;
-Qqo) cat "$2" 2>/dev/null ;;
-Qq)
  # Answers for a provider too, as pacman does.
  if grep -qx "$2" "$PKGS"; then echo "$2"
  elif [[ $2 == omarchy-boot ]] && grep -qx omarchy-boot-systemd "$PKGS"; then echo omarchy-boot-systemd
  else exit 1; fi ;;
-Qi) echo "Required By     : $(cat "$FW/limine-required" 2>/dev/null || echo None)" ;;
-R) grep -vx "$3" "$PKGS" >"$PKGS.new" || true; mv "$PKGS.new" "$PKGS"; materialize-pkgs ;;
*) exit 0 ;;
esac
SH
cat >"$test_tmp/bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
# pacman -Q underneath: a provider answers too.
for p; do grep -qx "$p" "$PKGS" || { [[ $p == omarchy-boot ]] && grep -qx omarchy-boot-systemd "$PKGS"; } || exit 1; done
SH
cat >"$test_tmp/bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
if [[ $1 == limine-entry-tool ]]; then grep -qx limine-mkinitcpio-hook "$PKGS"; else command -v "$1" >/dev/null; fi
SH
# snapper: snapshots are directories; create prints the next number, or
# creates it and fails with snapper-cut.
cat >"$test_tmp/bin/snapper" <<'SH'
#!/bin/bash
echo "snapper $*" >>"$FW/snapper.log"
args=" $* "
if [[ $args == *" create "* ]]; then
  echo "snapper create" >>"$FW/seq"
  n=$(( $(ls "$SNAPSHOTS_DIR" | sort -n | tail -1) + 1 ))
  mkdir -p "$SNAPSHOTS_DIR/$n/snapshot/usr/lib/modules/7.3.6" "$SNAPSHOTS_DIR/$n/snapshot/usr/lib/modules/7.3.7"
  echo "$n,$(sed -n 's/.*--userdata \([^ ]*\).*/\1/p' <<<"$args")" >>"$FW/snapper-tags"
  if [[ -f $FW/snapper-cut ]]; then rm "$FW/snapper-cut"; exit 1; fi
  echo "$n"
elif [[ $args == *" delete "* ]]; then
  for n in ${args##* delete }; do rm -rf "${SNAPSHOTS_DIR:?}/$n"; done
elif [[ $args == *" list "* ]]; then
  echo "number,userdata"; cat "$FW/snapper-tags" 2>/dev/null || true
fi
SH
# boot-sync: the generation is loader.conf's default and a key; sync
# publishes an entry for every pinned snapshot, unless sync-fails.
cat >"$test_tmp/bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
echo "omarchy-boot-sync $*" >>"$FW/sync.log"
case $1 in
verify)
  [[ ! -f $FW/verify-fails ]] || exit 1
  # Fails once Limine is retired: a cleanup cut at its last step.
  ! { [[ -f $FW/verify-fails-after-retire ]] && grep -qx cleanup_step=retired "$STORE_DIR/state"; } ;;
generation)
  # The store's current link, when something set one, names the live image.
  if [[ -L $STORE_DIR/current/linux-omarchy ]]; then
    image=$(basename "$(readlink "$STORE_DIR/current/linux-omarchy")")
    echo "omarchy-01234567-$image.efi $(cat "$FW/key-$image" 2>/dev/null || cat "$FW/genkey")"
  else
    echo "$(cat "$FW/live") $(cat "$FW/genkey")"
  fi ;;
pin) echo linux-omarchy-abc >"$SNAPSHOTS_DIR/$2/omarchy-boot-image" ;;
sync)
  [[ ! -f $FW/sync-fails ]] || exit 1
  ls "$ESP_DIR"/EFI/Linux/*.reserve >>"$FW/reserve-at-sync" 2>/dev/null || true
  # Publication: the live image's file, then loader.conf's default (the
  # proved image while a switch keeps one), then the snapshot entries.
  live=$(cat "$FW/live")
  if [[ ! -s $ESP_DIR/EFI/Linux/$live ]]; then
    printf 'image %s\n' "$live" >"$ESP_DIR/EFI/Linux/$live"
    mkdir -p "$STORE_DIR/published"; sha256sum "$ESP_DIR/EFI/Linux/$live" | cut -d' ' -f1 >"$STORE_DIR/published/$live.sha"
  fi
  proved=$(sed -n 's/^proved_file=//p' "$STORE_DIR/state" | tail -1)
  default=$live
  [[ -z $proved || ! -s $ESP_DIR/EFI/Linux/$proved ]] || default=$proved
  { grep -v '^default ' "$ESP_DIR/loader/loader.conf" || true; echo "default $default"; } >"$ESP_DIR/loader/loader.conf.new"
  mv "$ESP_DIR/loader/loader.conf.new" "$ESP_DIR/loader/loader.conf"
  for f in "$ESP_DIR"/EFI/Linux/omarchy-01234567-*.efi; do
    n=$(basename "$f"); [[ $n == "$live" || $n == "$proved" ]] || rm -f "$f"
  done
  for d in "$SNAPSHOTS_DIR"/*/omarchy-boot-image; do
    [[ -f $d ]] || continue
    n=$(basename "$(dirname "$d")"); printf 'snapshot-%s\t%s@snapshot-%s\tSnapshot %s\n' "$n" "$live" "$n" "$n"
  done >"$STORE_DIR/entries" ;;
esac
SH
cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
echo "systemctl $*" >>"$FW/systemctl.log"
[[ ${2:-} == --quiet ]] && set -- "$1" "${@:3}"
case $1 in
is-active) grep -qx "$2" "$FW/active" 2>/dev/null ;;
is-enabled) [[ $2 != display-manager.service ]] ;;
*) exit 0 ;;
esac
SH
cat >"$test_tmp/bin/journalctl" <<'SH'
#!/bin/bash
id=$2
if [[ " $* " == *MESSAGE_ID=* ]]; then cat "$FW/journal-$id-failed" 2>/dev/null || true; fi
if [[ " $* " == *UNIT=emergency.target* ]]; then cat "$FW/journal-$id-emergency" 2>/dev/null || true; fi
SH
# With $FW/automount the ESP sits behind systemd's automount: findmnt lists
# the autofs mount under the vfat one.
cat >"$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
case " $* " in
*" FSROOT "*) cat "$FW/fsroot" ;;
*" UUID "*) echo root-uuid ;;
*" SOURCE "*) [[ ! -f $FW/automount ]] || echo systemd-1; echo /dev/vda1 ;;
*) [[ ! -f $FW/automount ]] || echo autofs; echo vfat ;;
esac
SH
# bootctl: list reads the entries the published images carry; set-oneshot
# writes the variable systemd-boot consumes.
cat >"$test_tmp/bin/bootctl" <<'SH'
#!/bin/bash
case $1 in
list)
  awk -F'\t' '{ printf "{\"id\":\"%s\"}\n", $2 }' "$STORE_DIR/entries" 2>/dev/null
  # More than a pipe holds after the entries, when a test asks.
  [[ ! -f $FW/bootctl-pad ]] || for ((i = 0; i < 2000; i++)); do printf '{"id":"padding-entry-%05d-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"}\n' "$i"; done ;;
set-oneshot)
  # Firmware that won't take the variable, when a test asks.
  [[ ! -f $FW/oneshot-refused ]] || exit 1
  { printf '\x06\x00\x00\x00'; printf '%s' "$2" | iconv -t UTF-16LE; printf '\x00\x00'; } >"$EFIVARS_DIR/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f" ;;
esac
SH
cat >"$test_tmp/bin/lsblk" <<'SH'
#!/bin/bash
# One device per call, as lsblk reads it.
[[ ${*: -1} != *$'\n'* ]] || { echo "lsblk: not a block device" >&2; exit 32; }
case " $* " in
*PKNAME*) echo vda ;;
*PARTTYPE*) cat "$FW/parttypes" 2>/dev/null || echo c12a7328-f81f-11d2-ba4b-00a0c93ec93b ;;
*" UUID "* | *",UUID "*) echo esp-fsuuid ;;
*) echo "$PARTUUID" ;;
esac
SH
mkdir -p "$test_tmp/sys/devices/pci0000:00/0000:00:01.0/virtio0/block/vda" "$test_tmp/sys/block"
ln -s ../devices/pci0000:00/0000:00:01.0/virtio0/block/vda "$test_tmp/sys/block/vda"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/mountpoint"
printf '#!/bin/bash\necho "systemd-run $*" >>"$FW/systemd-run.log"\n' >"$test_tmp/bin/systemd-run"
# pacman runs while $FW/pacman-running exists.
printf '#!/bin/bash\n[[ -f $FW/pacman-running ]]\n' >"$test_tmp/bin/pgrep"
# The ESP's free space, when a test sets it.
# The ESP is full when $FW/esp-full exists: allocations on it fail.
# $FW/esp-limit holds how many bytes fit: a larger allocation fails, and a
# write stops there.
printf '#!/bin/bash\n[[ ! -f $FW/esp-full ]] || exit 1\nif [[ -f $FW/esp-limit && $1 == -l && $2 -gt $(cat $FW/esp-limit) ]]; then exit 1; fi\nexec /usr/bin/fallocate "$@"\n' >"$test_tmp/bin/fallocate"
printf '#!/bin/bash\nif [[ $1 == -c && $3 == /dev/zero ]]; then\n  [[ ! -f $FW/esp-full ]] || exit 1\n  if [[ -f $FW/esp-limit && $2 -gt $(cat $FW/esp-limit) ]]; then /usr/bin/head -c "$(cat $FW/esp-limit)" /dev/zero; exit 1; fi\nfi\nexec /usr/bin/head "$@"\n' >"$test_tmp/bin/head"
printf '#!/bin/bash\nif [[ $1 == -s && -f $FW/esp-limit && $2 -gt $(cat $FW/esp-limit) ]]; then exit 1; fi\nexec /usr/bin/truncate "$@"\n' >"$test_tmp/bin/truncate"
printf '#!/bin/bash\nif [[ -f $FW/esp-free && " $* " == *" $ESP_DIR"* ]]; then echo Avail; cat "$FW/esp-free"; else exec /usr/bin/df "$@"; fi\n' >"$test_tmp/bin/df"
printf '#!/bin/bash\ncat "$FW/uname"\n' >"$test_tmp/bin/uname"
chmod +x "$test_tmp/bin/"*

run() {
  PATH="$test_tmp/bin:$PATH" FW=$test_tmp/fw PKGS=$test_tmp/fw/pkgs PACMAN_LOCAL_DIR=$test_tmp/fw/local PKG_ROOT=$test_tmp/root PARTUUID=$PARTUUID ESP_DIR=$test_tmp/esp ETC_DIR=$test_tmp/etc \
    SNAPSHOTS_DIR=$test_tmp/snapshots STORE_DIR=$test_tmp/store EFIVARS_DIR=$test_tmp/efivars bash -c '
    set -euo pipefail
    source "$1/functions"
    STORE=$1/store ESP=$1/esp BOOT=$1/esp PARTITIONS_ERROR="" LOADER_PATH="\\EFI\\systemd\\systemd-bootx64.efi" LOADER_LABEL="Omarchy Boot"
    SNAPSHOTS=$1/snapshots MACHINE_ID_FILE=$1/machine-id FALLBACK=EFI/BOOT/BOOTX64.EFI LOADER_SOURCE=$1/systemd-bootx64.efi
    EFI_ARCH=x64 LOADER_GUID='"$LOADER_GUID"' GLOBAL_GUID='"$GLOBAL_GUID"' OMARCHY_GUID='"$OMARCHY_GUID"' EFIVARS=$1/efivars
    ROLLBACK=$1/rollback NOTICE_FILE=$1/notice SWITCH_LOCK=$1/lock ETC=$1/etc BOOT_DEFAULTS=$1/defaults/boot
    LIMINE_PACKAGES="omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync" TOP=$1/top
    SYSHOOKS=$1/syshooks MODULES=$1/modules PACMAN_LOCK=$1/fw/db.lck PACMAN_LOCAL=$1/fw/local PACKAGE_ROOT=$1/root
    PROFILE_DELTA=$((1024 * 1024)) HEADROOM=$((8 * 1024 * 1024))
    LEGACY_UNFINISHED="A switch to systemd-boot from an earlier Omarchy version didn'"'"'t finish. Run omarchy-boot-switch revert to go back to Limine, then switch again."
    LEGACY_FINISHING="A switch to systemd-boot from an earlier Omarchy version is finishing; it completes by itself at the next boot."
    export OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_ID_FILE=$1/fw/boot-id OMARCHY_BOOT_PROC_CMDLINE=$1/fw/cmdline OMARCHY_BOOT_SYSTEMD_MARKER=$1/fw/marker
    KEXEC_DISABLED=$1/fw/kexec-disabled KEXEC_LOADED=$1/fw/kexec-loaded
    export OMARCHY_BOOT_SYSFS=$1/sys OMARCHY_BOOT_PACMAN_WAIT=${OMARCHY_BOOT_PACMAN_WAIT:-1}
    mkdir -p "$STORE"
    eval "$2"
  ' _ "$test_tmp" "$1"
}

st() { sed -n "s/^$1=//p" "$test_tmp/store/state" 2>/dev/null | tail -1; }
fwfile() { cat "$test_tmp/fw/$1" 2>/dev/null || true; }

set_var() { # name value [guid]
  mkdir -p "$test_tmp/efivars"
  { printf '\x06\x00\x00\x00'; printf '%s' "$2" | iconv -t UTF-16LE; printf '\x00\x00'; } >"$test_tmp/efivars/$1-${3:-$LOADER_GUID}"
}

# What a loader writes at every boot; one-shots and overrides are the
# firmware's to keep.
clear_loader_vars() {
  local var
  for var in LoaderInfo LoaderEntrySelected LoaderDevicePartUUID LoaderImageIdentifier StubImageIdentifier StubDevicePartUUID StubProfile; do
    rm -f "$test_tmp/efivars/$var-$LOADER_GUID"
  done
}

# systemd-boot starting an entry: the live one unless told otherwise.
systemd_boot_vars() { # entry [loader path]
  local entry=${1:-$LIVE}
  clear_loader_vars
  set_var LoaderInfo "systemd-boot 262.2"
  set_var LoaderEntrySelected "$entry"
  set_var LoaderDevicePartUUID "${PARTUUID^^}"
  set_var LoaderImageIdentifier "${2:-\\EFI\\systemd\\systemd-bootx64.efi}"
  [[ $entry == auto-* ]] && return 0
  set_var StubImageIdentifier "\\EFI\\Linux\\${entry%%@*}"
  set_var StubDevicePartUUID "${PARTUUID^^}"
  if [[ $entry == *@* ]]; then set_var StubProfile 1; else set_var StubProfile 0; fi
}

# Limine writes its own values over systemd-boot's.
limine_vars() {
  clear_loader_vars
  set_var LoaderInfo "Limine 12.11.3"
  set_var LoaderEntrySelected "Omarchy.linux-omarchy"
  set_var LoaderImageIdentifier '\EFI\Linux\omarchy_linux-omarchy.efi'
}

# A firmware reset: volatile variables go, BootNext is consumed or the first
# entry in BootOrder whose loader is on its disk starts. systemd-boot then
# starts loader.conf's default unless a pick is given (a menu choice).
boots=0
reboot() { # [pick]
  local num="" n uuid path label file
  boots=$((boots + 1))
  echo "boot-$boots" >"$test_tmp/fw/boot-id"
  if [[ -f $test_tmp/fw/next ]]; then
    num=$(cat "$test_tmp/fw/next")
    rm "$test_tmp/fw/next"
    # Like some firmware (a Dell XPS 16), BootNext only for an entry in BootOrder.
    [[ ,$(cat "$test_tmp/fw/order"), == *",$num,"* ]] || num=""
  fi
  for n in $num $(tr ',' ' ' <"$test_tmp/fw/order"); do
    # An inactive entry is skipped in BootOrder, though BootNext still starts it.
    [[ $n == "$num" ]] || ! grep -qx "$n" "$test_tmp/fw/inactive" 2>/dev/null || continue
    read -r _ uuid path label < <(grep "^$n " "$test_tmp/fw/entries") || continue
    [[ $path != DISK ]] || path='\EFI\BOOT\BOOTX64.EFI'
    path=${path#DISK:}; path=${path#FILE:}; path=${path#OPT:}
    file=$test_tmp/esp/$(tr '\\' '/' <<<"${path#\\}")
    [[ $uuid == "$PARTUUID" && -f $file ]] || continue
    num=$n
    break
  done
  echo "$num" >"$test_tmp/fw/current"
  set_var BootCurrent "$num" "$GLOBAL_GUID"
  if [[ $(cat "$file") == systemd-boot* ]]; then
    local pick=${1:-$(sed -n 's/^default //p' "$test_tmp/esp/loader/loader.conf")}
    local oneshot=$test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID
    if [[ -z ${1:-} && -f $oneshot ]]; then
      pick=$(tail -c +5 "$oneshot" | tr -d '\0')
      rm "$oneshot"
    fi
    if [[ $pick == auto-efi-default ]]; then
      limine_vars
    else
      systemd_boot_vars "$pick" "$path"
    fi
  else
    limine_vars
  fi
  # omarchy-boot-attempt.service, early in the boot.
  [[ ! -f $test_tmp/store/state ]] || run 'record_attempt' 2>/dev/null
}

# A Limine machine with the switch staged and its trial armed: the disk's
# fallback entry 0001 starts Limine, Omarchy Boot is 0010, Limine's ESP and
# packages, and an entry 0003 on another disk.
new_machine() {
  rm -rf "$test_tmp"/{esp,store,fw,snapshots,rollback,notice,etc,efivars,lock,defaults,syshooks,modules}
  mkdir -p "$test_tmp/defaults/systemd/system"
  cp "$ROOT/default/systemd/system/omarchy-boot-attempt.service" "$test_tmp/defaults/systemd/system/"
  mkdir -p "$test_tmp"/modules/{7.3.6,7.3.7}
  mkdir -p "$test_tmp"/{fw,store/backup/esp,store/packages,snapshots,etc/default,etc/limine-entry-tool.d,etc/pacman.d/hooks,etc/cmdline.d,etc/kernel}
  mkdir -p "$test_tmp"/esp/{EFI/Linux,EFI/limine,EFI/BOOT,EFI/systemd,loader,$mid/limine_history}
  printf 'systemd-boot\n' >"$test_tmp/systemd-bootx64.efi"
  printf 'Limine 12\n' >"$test_tmp/esp/EFI/limine/limine_x64.efi"
  cp "$test_tmp/esp/EFI/limine/limine_x64.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  cp "$test_tmp/systemd-bootx64.efi" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
  printf 'limine uki\n' >"$test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi"
  printf 'old uki\n' >"$test_tmp/esp/$mid/limine_history/omarchy_linux-omarchy.efi_sha256_1"
  printf 'ours\n' >"$test_tmp/esp/EFI/Linux/$LIVE"
  local h1 h2
  h1=$(b2sum "$test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi" | cut -d' ' -f1)
  h2=$(b2sum "$test_tmp/esp/$mid/limine_history/omarchy_linux-omarchy.efi_sha256_1" | cut -d' ' -f1)
  cat >"$test_tmp/esp/limine.conf" <<EOF
timeout: 0
default_entry: 2
/+Omarchy
comment: machine-id=$mid order-priority=50
  //linux-omarchy
  comment: kernel-id=linux-omarchy
  protocol: efi
  path: boot():/EFI/Linux/omarchy_linux-omarchy.efi#$h1
  cmdline: root=PARTUUID=x rootflags=subvol=@ rw
     //Snapshots
     ///7 │ old
     ////linux-omarchy
     comment: kernel-id=linux-omarchy
     protocol: efi
     path: boot():/$mid/limine_history/omarchy_linux-omarchy.efi_sha256_1#$h2
     cmdline: root=PARTUUID=x rootflags=subvol=/@/.snapshots/7/snapshot rw

/EFI fallback
protocol: efi
path: boot():/EFI/BOOT/BOOTX64.EFI
EOF
  printf '# Written by omarchy-boot-switch.\ndefault %s\nsecure-boot-enroll off\n' "$LIVE" >"$test_tmp/esp/loader/loader.conf"
  echo key-1 >"$test_tmp/fw/genkey"
  echo "$LIVE" >"$test_tmp/fw/live"
  echo 1 >"$test_tmp/fw/kexec-disabled"
  echo 0 >"$test_tmp/fw/kexec-loaded"
  mkdir -p "$test_tmp/store/images/linux-omarchy-abc"
  printf 'PKGBASE=linux-omarchy\nKVER=7.3.6\nCMDLINE=root=PARTUUID=x rootflags=subvol=@ rw quiet\n' >"$test_tmp/store/images/linux-omarchy-abc/manifest"
  printf 'k\n' >"$test_tmp/store/images/linux-omarchy-abc/vmlinuz"
  printf 'i\n' >"$test_tmp/store/images/linux-omarchy-abc/initramfs.img"
  rm -rf "$test_tmp/root" "$test_tmp/pkgbuild"
  mkdir -p "$test_tmp/pkgbuild/usr/share/omarchy-boot-systemd"
  printf 'omarchy-boot-systemd payload\n' >"$test_tmp/pkgbuild/usr/share/omarchy-boot-systemd/payload"
  printf '#mtree\n/set type=file\n./.PKGINFO size=1\n./usr/share/omarchy-boot-systemd/payload size=%s sha256digest=%s\n' \
    "$(stat -c %s "$test_tmp/pkgbuild/usr/share/omarchy-boot-systemd/payload")" "$(sha256sum "$test_tmp/pkgbuild/usr/share/omarchy-boot-systemd/payload" | cut -d' ' -f1)" |
    gzip >"$test_tmp/pkgbuild/.MTREE"
  bsdtar --zstd -cf "$test_tmp/store/packages/omarchy-boot-systemd-1-1-x86_64.pkg.tar.zst" -C "$test_tmp/pkgbuild" .MTREE usr
  mkdir -p "$test_tmp"/snapshots/{7,8}/snapshot
  echo linux-omarchy-abc >"$test_tmp/snapshots/8/omarchy-boot-image"
  printf 'KERNEL_CMDLINE[default]+="root=PARTUUID=x"\n' >"$test_tmp/etc/default/limine"
  printf 'x\n' >"$test_tmp/etc/limine-entry-tool.d/resume.conf"
  printf 'hook\n' >"$test_tmp/etc/pacman.d/hooks/99-omarchy-limine.hook"
  # The fake pacman -Qqo answers with the file's content: its owner.
  echo limine-mkinitcpio-hook >"$test_tmp/etc/pacman.d/hooks/90-mkinitcpio-install.hook"
  printf 'omarchy-boot\nlimine\nlimine-mkinitcpio-hook\nlimine-snapper-sync\n' >"$test_tmp/fw/pkgs"
  rm -rf "$test_tmp/fw/local"
  FW=$test_tmp/fw PKGS=$test_tmp/fw/pkgs PACMAN_LOCAL_DIR=$test_tmp/fw/local PKG_ROOT=$test_tmp/root "$test_tmp/bin/materialize-pkgs"
  # The database entries staging keeps as Limine's manifests.
  mkdir -p "$test_tmp/store/manifests"
  for p in omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync; do cp -a "$test_tmp/fw/local/$p-1-1" "$test_tmp/store/manifests/$p"; done
  {
    printf '0001 %s DISK UEFI Misc Device\n' "$PARTUUID"
    printf '0003 other-disk \\EFI\\BOOT\\BOOTX64.EFI Other disk\n'
    printf '0010 %s \\EFI\\systemd\\systemd-bootx64.efi Omarchy Boot\n' "$PARTUUID"
  } >"$test_tmp/fw/entries"
  echo 0001,0003 >"$test_tmp/fw/order"
  echo /@ >"$test_tmp/fw/fsroot"
  echo 7.3.6 >"$test_tmp/fw/uname"
  echo "root=PARTUUID=x rootflags=subvol=@ rw quiet" >"$test_tmp/fw/cmdline"
  printf 'multi-user.target\nsystemd-logind.service\nboot-complete.target\n' >"$test_tmp/fw/active"
  boots=0
  reboot
  run 'state_set format 2; state_set phase switching; state_set tx tx1; state_set esp_backed_up 1
    state_set loader_entry 0010; state_set boot_order 0001,0003; state_set limine_route 0001
    state_set root_uuid root-uuid; state_set esp_partuuid '"$PARTUUID"'
    state_set limine_files "limine_x64.efi:$(sha "$ESP/EFI/limine/limine_x64.efi")"
    state_set limine_fallback "$(sha "$ESP/EFI/BOOT/BOOTX64.EFI")"
    state_set loader_entry_created 1; state_set fallback_needed 1
    printf "resume=x\n" >"$1/fw/tmp"; write_owned "$ETC/cmdline.d/resume.conf" "$1/fw/tmp"
    printf "root=PARTUUID=x\n" >"$1/fw/tmp"; write_owned "$ETC/kernel/cmdline" "$1/fw/tmp"
    printf "trial\n" >"$1/fw/tmp"; write_owned "$ETC/pacman.d/hooks/95-omarchy-boot-trial.hook" "$1/fw/tmp"
    for f in "$ESP/EFI/systemd/systemd-bootx64.efi" "$ESP/loader/loader.conf"; do record_created "$f"; record_digest "$f"; done
    mkdir -p "$STORE/published"; echo key >"$STORE/published/'"$LIVE"'.key"; sha "$ESP/EFI/Linux/'"$LIVE"'" >"$STORE/published/'"$LIVE"'.sha"
    record_generation; arm_trial'
  : >"$test_tmp/fw/log"
}

confirm() { run 'confirm' 2>>"$test_tmp/fw/confirm.log"; }
prove() { run 'if [[ $(phase) == promoted ]]; then expect proved; else expect trial; fi; prove_boot' 2>/dev/null; }

# A trial that proved itself, and the ordinary boot after it.
promoted_machine() {
  new_machine
  reboot
  confirm
  [[ $(st phase) == promoted ]] || fail "the machine promotes" "$(cat "$test_tmp/fw/confirm.log")"
  reboot
}

# The boot after cleanup: the rebuilt live image's own boot, after which the
# finished switch tidies.
tidy_boot() {
  reboot
  confirm
}

# --- arming ---------------------------------------------------------------------

new_machine
[[ $(fwfile next) == 0010 && $(st init_boot) == boot-1 && $(st armed) == 1 ]] ||
  fail "BootNext is Omarchy Boot and the arming boot is recorded" "$(cat "$test_tmp/store/state")"
[[ $(fwfile order) == 0001,0003,0010 ]] || fail "the boot order stays the machine's" "$(fwfile order)"
pass "arming a trial records its boot, sets BootNext and leaves the boot order alone"

new_machine
rm "$test_tmp/fw/next"
touch "$test_tmp/fw/drop-bootnext"
status=0
run 'arm_trial' 2>/dev/null || status=$?
((status != 0)) && [[ -z $(st armed) ]] || fail "a BootNext the firmware didn't keep leaves the switch unarmed" "status $status"
pass "a BootNext that doesn't read back leaves the switch unarmed"

new_machine
echo 0004 >"$test_tmp/fw/next"
run 'arm_trial' 2>/dev/null
[[ $(fwfile next) == 0004 ]] || fail "somebody else's BootNext stays"
pass "arming never overwrites somebody else's BootNext"

# --- the trial boot and its proof ------------------------------------------------

new_machine
reboot
[[ $(prove) == good ]] || fail "the live entry from Omarchy Boot proves the boot" "$(run 'expect trial; prove_boot' 2>&1)"
pass "systemd-boot starting the recorded live entry from its own loader proves the boot"

check_unknown() {
  [[ $(prove) == unknown ]] || fail "$1 leaves the boot unproved" "$(run 'expect trial; prove_boot' 2>&1)"
  systemd_boot_vars
}
systemd_boot_vars
rm "$test_tmp/efivars/LoaderEntrySelected-$LOADER_GUID"; check_unknown "no LoaderEntrySelected"
systemd_boot_vars "$LIVE@snapshot-8"; check_unknown "a snapshot entry"
set_var LoaderDevicePartUUID other; check_unknown "a loader on another partition"
set_var LoaderImageIdentifier '\EFI\BOOT\BOOTX64.EFI'; check_unknown "systemd-boot started from the fallback path"
rm "$test_tmp/efivars/StubDevicePartUUID-$LOADER_GUID"; check_unknown "a stub that doesn't say which partition"
set_var StubDevicePartUUID xbootldr; check_unknown "an image of the same name on another partition"
rm "$test_tmp/efivars/StubProfile-$LOADER_GUID"; check_unknown "a stub that doesn't say which profile"
set_var StubImageIdentifier '\EFI\Linux\other.efi'; check_unknown "a stub that ran another image"
echo 7.1.0 >"$test_tmp/fw/uname"; check_unknown "another kernel"; echo 7.3.6 >"$test_tmp/fw/uname"
echo "root=PARTUUID=x rootflags=subvol=@ rw" >"$test_tmp/fw/cmdline"; check_unknown "another command line"
echo "root=PARTUUID=x rootflags=subvol=@ rw quiet" >"$test_tmp/fw/cmdline"
echo /@/.snapshots/8/snapshot >"$test_tmp/fw/fsroot"; check_unknown "a snapshot root"; echo /@ >"$test_tmp/fw/fsroot"
printf 'multi-user.target\nsystemd-logind.service\n' >"$test_tmp/fw/active"; check_unknown "a boot-complete.target that didn't come up"
printf 'multi-user.target\nsystemd-logind.service\nboot-complete.target\n' >"$test_tmp/fw/active"
run 'state_unset kexec_boot'; check_unknown "a boot whose early unit didn't see kexec off, whose loader variables may be stale"
run 'state_set kexec_boot "$(boot_id)"'
echo 1 >"$test_tmp/fw/kexec-loaded"; check_unknown "a boot with a kexec image loaded"
echo 0 >"$test_tmp/fw/kexec-loaded"
chmod 000 "$test_tmp/fw/kexec-loaded"; [[ $EUID == 0 ]] || check_unknown "a boot whose loaded-image state can't be read"
chmod 644 "$test_tmp/fw/kexec-loaded"
: >"$test_tmp/fw/boot-id"; check_unknown "no boot ID"; echo boot-x >"$test_tmp/fw/boot-id"
clear_loader_vars; check_unknown "no loader variables at all"
pass "every missing or mismatched piece of evidence leaves the boot unproved"

new_machine
reboot auto-efi-default
[[ $(prove) == chained ]] || fail "Limine run after the firmware started Omarchy Boot was chained"
systemd_boot_vars omarchy_linux-omarchy.efi
[[ $(prove) == chained ]] || fail "systemd-boot starting Limine's own image is a chained Limine"
systemd_boot_vars omarchy_linux-omarchy.efi '\EFI\BOOT\BOOTX64.EFI'
[[ $(prove) == unknown ]] || fail "a chain from a loader that isn't the owned one proves nothing"
echo 0001 >"$test_tmp/fw/current"
limine_vars
[[ $(prove) == limine ]] || fail "Limine from its own route is Limine"
echo 0003 >"$test_tmp/fw/current"
[[ $(prove) == unknown ]] || fail "Limine from a route that isn't its own proves nothing"
pass "Limine chained from systemd-boot, from its own route, and from elsewhere are told apart"

new_machine
confirm
[[ $(st phase) == switching && $(fwfile next) == 0010 && ! -s $test_tmp/fw/log ]] || fail "confirm in the switch's own boot does nothing" "$(fwfile log)"
pass "confirm leaves the trial alone in the boot that armed it"

new_machine
reboot
[[ -z $(fwfile next) && $(fwfile current) == 0010 ]] || fail "the firmware consumed BootNext and started Omarchy Boot"
confirm || fail "confirm promotes a proved trial"
[[ $(st phase) == promoted && $(st promote_boot) == boot-2 ]] || fail "the proved trial is promoted" "$(cat "$test_tmp/store/state")"
proved=$(st proved_file)
[[ -n $proved && $proved != "$LIVE" ]] && cmp -s "$test_tmp/esp/EFI/Linux/$proved" "$test_tmp/esp/EFI/Linux/$LIVE" && grep -qx "default $proved" "$test_tmp/esp/loader/loader.conf" ||
  fail "the image that booted is kept under its own name and made the default" "$proved $(cat "$test_tmp/esp/loader/loader.conf")"
[[ $(fwfile order) == 0010,0001,0003 ]] || fail "Omarchy Boot goes first" "$(fwfile order)"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/limine/limine_x64.efi" && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" ||
  fail "promotion leaves Limine's fallback loader and packages"
pass "a proved trial keeps its image as the default under its own name, puts Omarchy Boot first, and leaves Limine's fallback and packages"

# The firmware refuses the boot order: the trial is armed again.
new_machine
reboot
echo 1 >"$test_tmp/fw/refuse-bootorder"
confirm
[[ $(st phase) == switching && $(fwfile next) == 0010 && $(fwfile order) == 0001,0003,0010 ]] || fail "a refused promotion arms the trial again" "$(st phase) $(fwfile next)"
reboot
confirm
[[ $(st phase) == promoted ]] || fail "the next proved boot promotes"
pass "a firmware that refuses the boot order gets the trial again"

new_machine
reboot auto-efi-default
confirm
[[ $(st phase) == switching && $(fwfile next) == 0010 && $(fwfile order) == 0001,0003,0010 ]] ||
  fail "a chained Limine re-arms the trial" "$(st phase) $(fwfile next) $(fwfile order)"
pass "Limine picked from systemd-boot's menu arms the trial again"

new_machine
reboot "$LIVE@snapshot-8"
confirm
[[ $(st phase) == switching && -z $(fwfile next) ]] || fail "an unproved boot waits without re-arming" "$(cat "$test_tmp/store/state")"
pass "a boot that proves nothing either way leaves the switch waiting"

# --- rollback ----------------------------------------------------------------------

new_machine
run 'echo "kernel.kexec_load_disabled = 1" >"$1/fw/tmp"; write_owned "$ETC/sysctl.d/90-omarchy-boot-switch.conf" "$1/fw/tmp"'
reboot
touch "$test_tmp/fw/pacman-fails"
run 'state_set attempt_boot boot-2'
echo "UNIT=systemd-cryptsetup@root.service" >"$test_tmp/fw/journal-boot-2-failed"
reboot
[[ $(fwfile current) == 0001 ]] || fail "after a trial, the firmware starts Limine again"
confirm || fail "confirm rolls a failed trial back"
[[ ! -e $test_tmp/store/state && ! -d $test_tmp/rollback ]] || fail "the rollback removes the store and its own record" "$(ls -R "$test_tmp/store" "$test_tmp/rollback" 2>&1)"
[[ $(fwfile order) == 0001,0003 && -z $(fwfile next) ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" || fail "Limine's boot order comes back and Omarchy Boot goes"
[[ ! -e $test_tmp/esp/EFI/systemd && ! -e $test_tmp/esp/loader/loader.conf && ! -e $test_tmp/esp/EFI/Linux/$LIVE ]] || fail "systemd-boot's files go"
[[ -f $test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi && -f $test_tmp/esp/limine.conf ]] || fail "Limine's files stay"
[[ ! -e $test_tmp/etc/cmdline.d/resume.conf && ! -e $test_tmp/etc/kernel/cmdline && ! -e $test_tmp/etc/pacman.d/hooks/95-omarchy-boot-trial.hook ]] ||
  fail "the switch's command line files and trial hook go"
[[ ! -e $test_tmp/etc/sysctl.d/90-omarchy-boot-switch.conf ]] || fail "kexec comes back at the next boot"
! grep -qE "pacman -(U|S|R)" "$test_tmp/fw/pacman.log" 2>/dev/null && [[ -d $test_tmp/snapshots/7 && -d $test_tmp/snapshots/8 ]] || fail "the rollback never runs pacman or touches snapshots"
grep -qx 'notice_reason=failedUnit' "$test_tmp/notice" && grep -qx 'notice_arg=systemd-cryptsetup@root.service' "$test_tmp/notice" && grep -qx 'notice_boot=boot2' "$test_tmp/notice" ||
  fail "the notice names the attempt's first failed unit" "$(cat "$test_tmp/notice")"
reboot
[[ $(fwfile current) == 0001 ]] || fail "the machine boots Limine"
pass "Limine starting the boot after a trial rolls back to Limine without pacman, and says why"

for case in emergency noDetails neverReached; do
  new_machine
  reboot
  if [[ $case == neverReached ]]; then run 'state_unset attempt_boot'; else run 'state_set attempt_boot boot-2'; fi
  [[ $case != emergency ]] || echo "Reached target emergency.target" >"$test_tmp/fw/journal-boot-2-emergency"
  reboot
  confirm
  grep -qx "notice_reason=$case" "$test_tmp/notice" || fail "the notice says $case" "$(cat "$test_tmp/notice")"
done
pass "the notice tells emergency mode, no details and an attempt that never got as far as the system apart"

# The notice comes only once the rollback is done: a refused deletion stops
# it halfway, with no notice, and the next boot finishes it.
new_machine
reboot
reboot
touch "$test_tmp/fw/refuse-delete"
confirm || true
[[ -d $test_tmp/rollback && $(sed -n 's/^step=//p' "$test_tmp/rollback/record") == entry && ! -e $test_tmp/notice ]] ||
  fail "a rollback stopped at the entry leaves its record and no notice" "$(cat "$test_tmp/rollback/record" 2>&1)"
[[ $(fwfile order) == 0001,0003 ]] || fail "Limine's route came back first"
rm "$test_tmp/fw/refuse-delete"
reboot
confirm
[[ ! -d $test_tmp/rollback && ! -e $test_tmp/store/state && -f $test_tmp/notice ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" ||
  fail "the interrupted rollback finishes and then says so"
id=$(sed -n 's/^notice_id=//p' "$test_tmp/notice")
pass "a rollback cut halfway finishes from its record, and announces itself only then"

# One notice per switch.
mkdir -p "$test_tmp/rollback"
printf 'reason=firmwareChoseLimine\ntx=tx1\n' >"$test_tmp/rollback/record"
run 'outcome_notice'
[[ $(sed -n 's/^notice_id=//p' "$test_tmp/notice") == "$id" ]] || fail "a switch leaves one notice"
rm -rf "$test_tmp/rollback"
pass "a switch leaves one notice however often it rolls back"

# Limine's route has to verify before systemd-boot's goes.
new_machine
reboot
reboot
printf 'tampered\n' >"$test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi"
confirm || true
[[ -f $test_tmp/esp/EFI/systemd/systemd-bootx64.efi ]] && grep -q '^0010 ' "$test_tmp/fw/entries" && [[ ! -e $test_tmp/notice ]] ||
  fail "a Limine that doesn't verify keeps systemd-boot"
pass "a rollback keeps both loaders when Limine's route doesn't verify"

# A boot order that would be left empty gets Limine's route.
new_machine
echo 0010 >"$test_tmp/fw/order"
run 'put_order_back'
[[ $(fwfile order) == 0001,0010 ]] || fail "an empty boot order gets Limine's route, Omarchy Boot behind it" "$(fwfile order)"
run 'put_order_back drop'
[[ $(fwfile order) == 0001,0003 ]] || fail "and a rollback puts back the order from before the switch, without Omarchy Boot" "$(fwfile order)"
pass "taking Omarchy Boot out of a boot order of its own leaves Limine's route"

new_machine
echo 0003 >"$test_tmp/fw/next"
echo 0003,0001 >"$test_tmp/fw/order"
run 'roll_back manual' 2>/dev/null || fail "a manual rollback runs"
[[ $(fwfile next) == 0003 && $(fwfile order) == 0001,0003 && ! -e $test_tmp/notice ]] || fail "another BootNext stays, and Limine's route goes back in front of what wasn't first before" "$(fwfile next) / $(fwfile order)"
pass "a rollback keeps somebody else's BootNext and puts Limine's route back in front"

# While the switch is pending Limine's route is first, even ahead of what was
# first before (Windows on a same-ESP dual boot), so a hung trial's reset
# comes back to Limine; the other entries keep their order. A rollback puts
# the person's own order back.
new_machine
run 'state_set boot_order 0003,0001'
echo 0003,0010 >"$test_tmp/fw/order"
run 'put_order_back'
[[ $(fwfile order) == 0001,0003,0010 ]] || fail "Limine's route goes first, ahead of what was first before" "$(fwfile order)"
run 'put_order_back drop'
[[ $(fwfile order) == 0003,0001 ]] || fail "a rollback puts the person's order back" "$(fwfile order)"
pass "while pending Limine's route is first whatever was first before, and a rollback puts the person's own order back"

new_machine
reboot
reboot
echo /@/.snapshots/7/snapshot >"$test_tmp/fw/fsroot"
confirm
[[ $(st phase) == switching && -f $test_tmp/esp/EFI/systemd/systemd-bootx64.efi ]] || fail "a snapshot boot on Limine waits"
pass "a rollback waits for the live root"

# A staging run a cut stopped is undone by the next confirm, silently.
new_machine
mkdir -p "$test_tmp/rollback"
printf 'step=route\nkind=staging\n' >"$test_tmp/rollback/record"
reboot
confirm
[[ ! -d $test_tmp/rollback && ! -e $test_tmp/store/state && ! -e $test_tmp/notice && ! -e $test_tmp/esp/EFI/systemd ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" ||
  fail "a cut staging run is undone without a notice"
pass "a staging run cut halfway is undone silently at the next boot"

# The staging record carries the root and ESP it staged on: its rollback waits
# for them, and on them removes an Omarchy Boot entry a cut left before its
# number was recorded.
new_machine
rm -f "$test_tmp/fw/next"
run 'begin_staging_record; state_unset loader_entry loader_entry_created; state_set loader_entry_creating 1'
grep -qx 'root_uuid=root-uuid' "$test_tmp/rollback/record" && grep -qx "esp_partuuid=$PARTUUID" "$test_tmp/rollback/record" || fail "the staging record names its root and ESP" "$(cat "$test_tmp/rollback/record")"
PARTUUID=cccc-dddd run 'confirm' 2>/dev/null
[[ -d $test_tmp/rollback ]] && grep -q '^0010 ' "$test_tmp/fw/entries" || fail "on another ESP the staging rollback waits"
confirm
[[ ! -d $test_tmp/rollback ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" || fail "on its own ESP it removes the entry a cut left unrecorded" "$(cat "$test_tmp/fw/entries")"
pass "a staging rollback waits for its own root and ESP, and finds an entry created before its number was recorded"

# A switch whose arming was cut arms at its next Limine boot instead of rolling back.
new_machine
rm "$test_tmp/fw/next"
run 'state_unset armed'
reboot
confirm
[[ $(st phase) == switching && $(fwfile next) == 0010 && -f $test_tmp/store/state ]] || fail "an unarmed switch arms on Limine"
pass "a switch that never armed arms at its next boot rather than rolling back"

# --- the cleanup boot ---------------------------------------------------------------

promoted_machine
echo boot-2 >"$test_tmp/fw/boot-id"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) ]] || fail "the promoting boot itself doesn't clean up"
pass "the boot that promoted can't also qualify the cleanup"

promoted_machine
confirm || fail "confirm cleans up after an ordinary proved boot"
[[ $(st phase) == active ]] || fail "the switch finishes" "$(cat "$test_tmp/store/state"; cat "$test_tmp/fw/confirm.log")"
grep -qx omarchy-boot-systemd "$test_tmp/fw/pkgs" && ! grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" || fail "the packages hand over"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/systemd-bootx64.efi" || fail "the fallback loader becomes systemd-boot"
[[ ! -e $test_tmp/esp/limine.conf && ! -e $test_tmp/esp/EFI/limine && ! -e $test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi && ! -e $test_tmp/esp/$mid ]] ||
  fail "Limine's identified files go" "$(cd "$test_tmp/esp" && find .)"
[[ -f $test_tmp/esp/EFI/Linux/$LIVE ]] || fail "systemd-boot's image stays"
[[ -d $test_tmp/snapshots/7 && -d $test_tmp/snapshots/8 ]] && ! grep -q "delete" "$test_tmp/fw/snapper.log" || fail "the person's snapshots stay, Limine-only ones included" "$(ls "$test_tmp/snapshots"; cat "$test_tmp/fw/snapper.log")"
recovery=$(st recovery_snapshot)
[[ -n $recovery && -f $test_tmp/snapshots/$recovery/omarchy-boot-image ]] || fail "a recovery snapshot is pinned" "$recovery"
grep -q "create.*--userdata omarchy-switch=tx1" "$test_tmp/fw/snapper.log" && ! grep -q 'create.*-c number' "$test_tmp/fw/snapper.log" ||
  fail "the recovery snapshot is tagged and outside snapper's retention" "$(cat "$test_tmp/fw/snapper.log")"
[[ $(paste -sd' ' "$test_tmp/fw/seq") == "pacman -U snapper create" ]] || fail "the recovery snapshot comes after the package handoff" "$(cat "$test_tmp/fw/seq")"
[[ ! -e $test_tmp/etc/default/limine && ! -e $test_tmp/etc/limine-entry-tool.d && ! -e $test_tmp/etc/pacman.d/hooks/99-omarchy-limine.hook ]] ||
  fail "Limine's leftover config goes"
# The rebuilt live image (now with the recovery profile) hasn't booted: it
# boots once while the proved copy stays the default.
proved=$(st proved_file)
[[ -z $(st tidy) && -n $proved && -f $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $proved" "$test_tmp/esp/loader/loader.conf" ||
  fail "the proved copy stays the default until the rebuilt image proves itself" "$(cat "$test_tmp/esp/loader/loader.conf")"
[[ $(tail -c +5 "$test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID" 2>/dev/null | tr -d '\0') == "$LIVE" ]] || fail "the rebuilt image is armed for one boot"
reboot
confirm
[[ $(st tidy) == 1 && ! -e $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $LIVE" "$test_tmp/esp/loader/loader.conf" ||
  fail "after its own boot proves it, the rebuilt image is the default and the proved copy goes" "$(st repair) $(cat "$test_tmp/esp/loader/loader.conf")"
[[ -z $(st boot_order) && -z $(st frozen_default) ]] || fail "the switch's records of Limine go"
reboot
[[ $(fwfile current) == 0010 && $(cat "$test_tmp/efivars/LoaderInfo-$LOADER_GUID" | tail -c +5 | tr -d '\0') == systemd-boot* ]] || fail "the machine boots systemd-boot"
pass "an ordinary proved boot hands the packages over, snapshots, takes the fallback and retires Limine"

# A manual one-shot of Omarchy Boot with the boot order reverted is no proof
# that the firmware starts it on its own.
promoted_machine
echo 0001,0003,0010 >"$test_tmp/fw/order"
echo 0010 >"$test_tmp/fw/next"
reboot
[[ $(fwfile current) == 0010 ]] || fail "the one-shot starts Omarchy Boot"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" ||
  fail "cleanup waits for Omarchy Boot first in the boot order"
pass "a one-shot boot of Omarchy Boot with the boot order reverted doesn't start cleanup"

promoted_machine
echo 0001,0010,0003 >"$test_tmp/fw/order"
reboot
confirm
[[ ! -e $test_tmp/store/state ]] && grep -qx 'notice_reason=firmwareChoseLimine' "$test_tmp/notice" && [[ $(fwfile order) == 0001,0003 ]] ||
  fail "the cleanup boot on Limine rolls back" "$(fwfile order) $(cat "$test_tmp/notice" 2>&1)"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/limine/limine_x64.efi" || fail "the fallback is Limine's throughout"
pass "a cleanup boot that came up on Limine rolls back and says the firmware keeps choosing it"

# A failed transaction that changed nothing leaves Limine and the rollback.
promoted_machine
touch "$test_tmp/fw/pacman-fails"
confirm
[[ -z $(st cleanup_step) && -n $(st repair) ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" || fail "a handoff that changed nothing records no step"
rm "$test_tmp/fw/pacman-fails"
reboot
confirm
[[ $(st phase) == active ]] || fail "the handoff retries at the next proved boot" "$(st phase) $(st repair) $(tail -5 "$test_tmp/fw/confirm.log")"
pass "a handoff that changed nothing keeps the rollback open and retries"

# A cut inside the transaction, after pacman committed: reconciled from
# pacman, without a second run.
promoted_machine
touch "$test_tmp/fw/pacman-cut"
confirm
[[ $(st cleanup_step) == handoff-started && $(st phase) == promoted ]] || fail "a cut handoff stays recorded as started" "$(cat "$test_tmp/store/state")"
rm "$test_tmp/fw/pacman-cut"
: >"$test_tmp/fw/pacman.log"
reboot
confirm
[[ $(st phase) == active ]] && ! grep -q 'pacman -U' "$test_tmp/fw/pacman.log" || fail "the handoff reconciles from pacman" "$(cat "$test_tmp/fw/pacman.log")"
pass "a handoff cut inside pacman reconciles from the packages pacman committed"

# A cut in the middle of the transaction itself: some Limine packages gone,
# omarchy-boot-systemd not yet installed, and pacman's lock left on disk by
# the handoff, which began in an earlier boot. The lock goes, and the swap
# resumes from the cached package, taking over the files the cut left behind.
cut_handoff() { # packages left
  promoted_machine
  run 'state_set cleanup_step handoff-started; state_set handoff_boot boot-0'
  printf '%s\n' "$@" >"$test_tmp/fw/pkgs"
  touch "$test_tmp/fw/db.lck"
  : >"$test_tmp/fw/pacman.log"
}
cut_handoff omarchy-boot limine-snapper-sync
confirm
[[ $(st phase) == active && ! -e $test_tmp/fw/db.lck ]] || fail "a swap cut halfway resumes past its stale lock" "$(st phase) $(st repair)"
grep -q -- 'pacman -U .*--overwrite' "$test_tmp/fw/pacman.log" || fail "and takes over the files the cut left" "$(cat "$test_tmp/fw/pacman.log")"
cut_handoff omarchy-boot limine-snapper-sync
touch "$test_tmp/fw/pacman-running"
confirm
[[ $(st cleanup_step) == handoff-started && -e $test_tmp/fw/db.lck ]] || fail "a lock some pacman holds stays" "$(st repair)"
rm "$test_tmp/fw/pacman-running"
run 'state_set handoff_boot "$(boot_id)"'
touch -d '2 days ago' "$test_tmp/fw/db.lck"
confirm
[[ $(st cleanup_step) == handoff-started && -e $test_tmp/fw/db.lck ]] || fail "a lock of the boot the handoff began in stays at confirm, however old its clock says it is"
run 'state_unset handoff_boot'
reboot
confirm
[[ -e $test_tmp/fw/db.lck && $(st repair) == *"transaction is running"* ]] || fail "a lock from before any handoff stays"
pass "a package swap cut mid-transaction clears the lock its handoff left in an earlier boot, by boot ID, and resumes; a live lock stays"

# pacman removes a package's files before its record: a Limine package whose
# record is still there but whose files aren't is not untouched, so the swap
# resumes rather than the marker being cleared.
cut_handoff omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync
rm "$test_tmp/root/usr/share/limine/payload"
[[ $(run 'package_state' 2>/dev/null) == partial ]] || fail "a package with files missing isn't untouched"
! run 'revert' >/dev/null 2>&1 || fail "revert refuses a half-removed Limine"
[[ $(st cleanup_step) == handoff-started ]] || fail "and the handoff marker stays"
# Damaged metadata reads as partial too: a Limine entry truncated since
# staging kept its manifest, and omarchy-boot-systemd's entry missing a file
# its package's own .MTREE lists.
cut_handoff omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync
run 'package_state' >/dev/null 2>&1
: >"$test_tmp/fw/local/limine-1-1/files"
[[ $(run 'package_state' 2>/dev/null) == partial ]] || fail "a truncated Limine database entry isn't untouched"
! run 'revert' >/dev/null 2>&1 || fail "and revert refuses it"
promoted_machine
confirm
[[ $(st phase) == active && $(run 'package_state' 2>/dev/null) == verified ]] || fail "a finished handoff verifies"
printf '%%FILES%%\nusr/\n\n' >"$test_tmp/fw/local/omarchy-boot-systemd-1-1/files"
[[ $(run 'package_state' 2>/dev/null) == partial ]] || fail "omarchy-boot-systemd's entry missing a file of its package is partial"
promoted_machine
confirm
printf 'short\n' >"$test_tmp/root/usr/share/omarchy-boot-systemd/payload"
[[ $(run 'package_state' 2>/dev/null) == partial ]] || fail "omarchy-boot-systemd with a file of the wrong size is partial"
new_machine
run 'package_state' >/dev/null 2>&1
printf '#mtree\n/set type=file\n./.PKGINFO size=1\n' | gzip >"$test_tmp/fw/local/omarchy-boot-1-1/mtree"
cp "$test_tmp/fw/local/omarchy-boot-1-1/mtree" "$test_tmp/store/manifests/omarchy-boot/mtree"
[[ $(run 'package_state' 2>/dev/null) == untouched ]] || fail "a meta package with no files of its own is whole"
: >"$test_tmp/fw/local/omarchy-boot-1-1/mtree"; : >"$test_tmp/store/manifests/omarchy-boot/mtree"
[[ $(run 'package_state' 2>/dev/null) == partial ]] || fail "an empty mtree isn't"
# A Limine update before the handoff, complete and verified, keeps rollback
# working: after a fallback to Limine, the automatic rollback and revert both
# go back; the handoff takes that install as its baseline.
update_limine() {
  local entry=$test_tmp/fw/local/limine-1-2
  run 'package_state' >/dev/null 2>&1
  rm -rf "$test_tmp/fw/local/limine-1-1"
  mkdir -p "$entry"
  printf 'limine 2 payload\n' >"$test_tmp/root/usr/share/limine/payload"
  printf '%%NAME%%\nlimine\n\n%%VERSION%%\n1-2\n\n' >"$entry/desc"
  printf '%%FILES%%\nusr/\nusr/share/\nusr/share/limine/\nusr/share/limine/payload\n\n' >"$entry/files"
  printf '#mtree\n/set type=file\n./.PKGINFO size=1\n./usr/share/limine/payload size=%s sha256digest=%s\n' \
    "$(stat -c %s "$test_tmp/root/usr/share/limine/payload")" "$(sha256sum "$test_tmp/root/usr/share/limine/payload" | cut -d' ' -f1)" | gzip >"$entry/mtree"
}
new_machine
update_limine
[[ $(run 'package_state' 2>/dev/null) == untouched ]] || fail "a complete, verified Limine update before the handoff is untouched"
reboot
run 'state_set attempt_boot boot-2'
reboot
confirm
[[ ! -e $test_tmp/store/state && $(fwfile order) == 0001,0003 ]] || fail "a failed trial after a Limine update rolls back" "$(cat "$test_tmp/fw/confirm.log")"
new_machine
update_limine
run 'revert' >/dev/null 2>&1 || fail "revert works after a Limine update" "$(run revert 2>&1)"
promoted_machine
update_limine
touch "$test_tmp/fw/sync-fails"
confirm
rm "$test_tmp/fw/sync-fails"
[[ $(st cleanup_step) == handoff ]] && grep -qx 1-2 "$test_tmp/store/manifests/limine/desc" || fail "the handoff retakes the updated Limine as its baseline" "$(st cleanup_step) $(st repair)"
pass "a complete Limine update before the handoff keeps the automatic rollback and revert working, and becomes the handoff's baseline"

# The kept record's files list has to name everything its mtree does, and a
# backup file pacman records under %BACKUP% in it is the person's to edit.
new_machine
run 'package_state' >/dev/null 2>&1
printf '%%FILES%%\nusr/\n\n' >"$test_tmp/fw/local/limine-1-1/files"
! run 'state_set limine_packages limine; keep_limine_manifests retake' >/dev/null 2>&1 || fail "a files list missing a file of the mtree isn't kept"
new_machine
run 'package_state' >/dev/null 2>&1
entry=$test_tmp/fw/local/limine-snapper-sync-1-1
mkdir -p "$test_tmp/root/etc"
printf 'original\n' >"$test_tmp/root/etc/limine-snapper-sync.conf"
printf '%%FILES%%\netc/\netc/limine-snapper-sync.conf\nusr/\nusr/share/\nusr/share/limine-snapper-sync/\nusr/share/limine-snapper-sync/payload\n\n%%BACKUP%%\netc/limine-snapper-sync.conf\t%s\n\n' \
  "$(md5sum "$test_tmp/root/etc/limine-snapper-sync.conf" | cut -d' ' -f1)" >"$entry/files"
{ zcat "$entry/mtree"; printf './etc/limine-snapper-sync.conf size=%s sha256digest=%s\n' "$(stat -c %s "$test_tmp/root/etc/limine-snapper-sync.conf")" "$(sha256sum "$test_tmp/root/etc/limine-snapper-sync.conf" | cut -d' ' -f1)"; } | gzip >"$entry/mtree.new"
mv "$entry/mtree.new" "$entry/mtree"
rm -rf "$test_tmp/store/manifests/limine-snapper-sync"; cp -a "$entry" "$test_tmp/store/manifests/limine-snapper-sync"
printf 'edited by the person\n' >"$test_tmp/root/etc/limine-snapper-sync.conf"
[[ $(run 'package_state' 2>/dev/null) == untouched ]] || fail "an edited backup file pacman records in its files list passes"
pass "a kept Limine record's files list has to match its mtree, and backup files pacman records there are the person's"

pass "a Limine package missing files, or any package with truncated or damaged metadata, is a partial swap, whatever pacman's records say"

# The same cut before pacman changed anything: the full Limine stack still
# verifies, so the switch is back before the handoff, where revert and the
# automatic rollback work.
cut_handoff omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync
run 'state_set handoff_boot "$(boot_id)"'
run 'revert' >/dev/null 2>&1 || fail "revert works after a handoff that never changed a package, past an idle lock of this very boot" "$(run revert 2>&1)"
[[ ! -e $test_tmp/store/state && $(fwfile order) == 0001,0003 && ! -e $test_tmp/fw/db.lck ]] || fail "and puts Limine back" "$(fwfile order)"
cut_handoff omarchy-boot limine limine-mkinitcpio-hook limine-snapper-sync
echo 0001,0010,0003 >"$test_tmp/fw/order"
reboot
confirm
[[ ! -e $test_tmp/store/state ]] && grep -qx 'notice_reason=firmwareChoseLimine' "$test_tmp/notice" || fail "a Limine boot after such a cut rolls back" "$(cat "$test_tmp/fw/confirm.log")"
pass "a handoff cut before pacman changed anything can be reverted, and rolls back by itself on a Limine boot"

# Windows servicing put Windows first after the handoff, and the person
# picked Omarchy Boot from the firmware's menu: Omarchy Boot goes first again,
# Windows kept, read back, and cleanup finishes.
promoted_machine
touch "$test_tmp/fw/sync-fails"
confirm
rm "$test_tmp/fw/sync-fails"
[[ $(st cleanup_step) == handoff ]] || fail "the cleanup stops after the handoff"
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
printf '0005 %s \\EFI\\Microsoft\\Boot\\bootmgfw.efi Windows Boot Manager\n' "$PARTUUID" >>"$test_tmp/fw/entries"
echo 0005,0010,0001,0003 >"$test_tmp/fw/order"
echo 0010 >"$test_tmp/fw/next"
reboot
confirm
[[ $(fwfile order) == 0010,0005,0001,0003 && $(st phase) == active ]] || fail "Omarchy Boot first again, and cleanup finishes" "$(fwfile order) $(st phase) $(st repair)"
tidy_boot
[[ $(fwfile order) == 0010,0001,0003,0005 && $(st phase) == active ]] || fail "the verified order comes back, cleanup finishes, and the order from before the switch settles with Omarchy Boot in Limine's place" "$(fwfile order) $(st phase) $(st repair)"
grep -q '^0005 ' "$test_tmp/fw/entries" && [[ -f $test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi ]] || fail "Windows stays"
pass "after the handoff, a proved boot picked from the firmware's menu puts Omarchy Boot first again ahead of Windows, and cleanup finishes"

# Not enough room for what the switch still writes after the handoff: it
# stops before the handoff, where revert still works, and says how much.
promoted_machine
touch "$test_tmp/fw/esp-full"
echo $((3 * 1024 * 1024)) >"$test_tmp/fw/esp-free"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) && $(st repair) == *"3 MB free"*"needs 9 MB"* ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" ||
  fail "a handoff whose recovery write can't be reserved waits before the packages change" "$(st repair)"
rm "$test_tmp/fw/esp-full" "$test_tmp/fw/esp-free"
reboot
confirm
[[ $(st phase) == active ]] || fail "and goes ahead once there is room"
grep -q 'recovery.reserve' "$test_tmp/fw/reserve-at-handoff" && ! grep -q . "$test_tmp/fw/reserve-at-sync" 2>/dev/null && ! ls "$test_tmp"/esp/EFI/Linux/*.reserve >/dev/null 2>&1 ||
  fail "the recovery write's room is held through the handoff and given back for that write" "$(cat "$test_tmp/fw/reserve-at-handoff" "$test_tmp/fw/reserve-at-sync" 2>&1)"
# The reservation is the switch's only while it is the file and size the
# state records: anything else at that name stays, and the handoff waits.
promoted_machine
printf 'somebody else\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-recovery.reserve"
confirm
[[ $(cat "$test_tmp/esp/EFI/Linux/omarchy-$machine-recovery.reserve") == "somebody else" && -z $(st cleanup_step) ]] || fail "a file the switch didn't reserve stays, and the handoff waits"
run 'state_set recovery_reserve "omarchy-'"$machine"'-recovery.reserve:999"; drop_recovery_reserve' 2>/dev/null
[[ -f $test_tmp/esp/EFI/Linux/omarchy-$machine-recovery.reserve ]] || fail "one whose size isn't the recorded one stays"
# A reservation counts only when all of it is allocated: with 90.25 MB free
# and 90.5 MB asked, the handoff waits, saying why, and nothing is left.
promoted_machine
truncate -s $((81 * 1024 * 1024 + 512 * 1024)) "$test_tmp/esp/EFI/Linux/$LIVE"
echo $((90 * 1024 * 1024 + 256 * 1024)) >"$test_tmp/fw/esp-limit"
echo $((90 * 1024 * 1024 + 256 * 1024)) >"$test_tmp/fw/esp-free"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) && -z $(st recovery_reserve) && $(st repair) == *"90 MB free"*"needs 90 MB"* ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" ||
  fail "a reservation that can't be allocated in full waits before the handoff" "$(st repair)"
! ls "$test_tmp"/esp/EFI/Linux/*.reserve >/dev/null 2>&1 || fail "and leaves nothing behind" "$(ls -la "$test_tmp/esp/EFI/Linux")"
rm "$test_tmp/fw/esp-limit" "$test_tmp/fw/esp-free"
pass "the recovery write's room is reserved on the ESP before the handoff, held through it, given back for that write, and only ever the switch's own"

# A cleanup step whose own command fails (snapper here) still leaves a reason
# in status.
promoted_machine
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/snapper.fail"
mv "$test_tmp/bin/snapper" "$test_tmp/bin/snapper.ok"; mv "$test_tmp/bin/snapper.fail" "$test_tmp/bin/snapper"; chmod +x "$test_tmp/bin/snapper"
confirm
mv "$test_tmp/bin/snapper.ok" "$test_tmp/bin/snapper"
[[ $(st cleanup_step) == handoff && $(st repair) == *"after its handoff step"* ]] || fail "a cleanup stopped by a failing command says where" "$(st repair)"
reboot
confirm
[[ $(st phase) == active ]] || fail "and resumes at the next boot"
pass "a cleanup stopped by a failing command says where, and resumes at the next boot"

# A snapshot created by a cut run is found again by its tag.
promoted_machine
touch "$test_tmp/fw/snapper-cut"
confirm
[[ $(st cleanup_step) == handoff ]] || fail "a cut snapshot step stays at the handoff" "$(cat "$test_tmp/store/state")"
created=$(ls "$test_tmp/snapshots" | sort -n | tail -1)
reboot
confirm
[[ $(st phase) == active && $(st recovery_snapshot) == "$created" && $(grep -c create "$test_tmp/fw/snapper.log") == 1 ]] ||
  fail "the tagged snapshot is reused" "$(cat "$test_tmp/fw/snapper.log")"
pass "a recovery snapshot cut before its number was recorded is found by its tag"

# Before the handoff, a new image while promoted goes back through an
# ordinary trial: Limine's route first, the proved copy no longer the default,
# and the new image armed.
new_image() { # entry key kver
  mkdir -p "$test_tmp/store/images/$(sed 's/^omarchy-01234567-//; s/\.efi$//' <<<"$1")"
  printf 'PKGBASE=linux-omarchy\nKVER=%s\nCMDLINE=root=PARTUUID=x rootflags=subvol=@ rw quiet\n' "$3" >"$test_tmp/store/images/$(sed 's/^omarchy-01234567-//; s/\.efi$//' <<<"$1")/manifest"
  echo "$1" >"$test_tmp/fw/live"
  echo "$2" >"$test_tmp/fw/genkey"
}

promoted_machine
proved=$(st proved_file)
new_image "$CAND" key-2 7.3.7
run 'withhold; OMARCHY_BOOT_SWITCH_SYNC=1 omarchy-boot-sync sync; retrial' 2>/dev/null
[[ $(st phase) == switching && $(st armed) == 1 && $(fwfile next) == 0010 && $(fwfile order) == 0001,0003,0010 && $(st gen_entry) == "$CAND" ]] ||
  fail "a new image before the handoff goes back to a trial behind Limine" "$(st phase) $(fwfile order)"
[[ -z $(st proved_file) && ! -e $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $CAND" "$test_tmp/esp/loader/loader.conf" ||
  fail "the proved copy of the old image goes, and the new one is the trial's default"
pass "a new image before the handoff, even while promoted, goes back through an ordinary trial"

# From the handoff until the finished switch has tidied, pacman's hold refuses
# every transaction, except the one that names this switch's transaction.
promoted_machine
touch "$test_tmp/fw/sync-fails"
confirm
rm "$test_tmp/fw/sync-fails"
[[ $(st cleanup_step) == handoff ]] || fail "the cleanup stops after the handoff" "$(cat "$test_tmp/store/state")"
! run 'hold_pacman' 2>/dev/null || fail "a transaction during the handoff window is refused"
out=$(run 'hold_pacman' 2>&1 || true)
[[ $out == *"Reboot first"* ]] || fail "the refusal says to reboot first" "$out"
run 'OMARCHY_BOOT_HANDOFF=tx1 hold_pacman' || fail "the switch's own transaction passes"
! run 'OMARCHY_BOOT_TRANSITION=1 hold_pacman' 2>/dev/null || fail "a transaction run by any other holder of the switch's lock is refused"
! run 'OMARCHY_BOOT_HANDOFF=tx0 hold_pacman' 2>/dev/null || fail "a transaction naming another switch is refused"
hook=$ROOT/default/boot/pacman/00-omarchy-boot-switch-hold.hook
grep -q '^When = PreTransaction' "$hook" && grep -q '^AbortOnFail' "$hook" || fail "the hold hook aborts the transaction before it runs"
grep -qx 'Type = Package' "$hook" && grep -qx 'Target = \*' "$hook" && ! grep -q '^Type = Path' "$hook" || fail "the hold hook triggers on every package, omarchy-settings included"
run 'state_set phase active'
! run 'hold_pacman' 2>/dev/null || fail "the hold stays until the finished switch has tidied"
run 'state_set phase promoted'
reboot
confirm
[[ $(st phase) == active ]] || fail "the next proved boot finishes on the proved image" "$(cat "$test_tmp/fw/confirm.log")"
! run 'hold_pacman' 2>/dev/null || fail "the hold stays while the rebuilt image has its own boot"
tidy_boot
[[ $(st tidy) == 1 ]] || fail "the rebuilt image's boot tidies" "$(cat "$test_tmp/fw/confirm.log")"
run 'hold_pacman' || fail "the hold lets transactions through once the switch is finished"
pass "from the handoff until the switch has tidied, every transaction but the switch's own is refused, and the switch finishes on the image that booted"

# The hold is installed where --hookdir can't leave it out: pacman's system
# hook directory, as well as /etc/pacman.d/hooks, under the same name.
new_machine
mkdir -p "$test_tmp/defaults/boot/pacman"
cp "$ROOT/default/boot/pacman/00-omarchy-boot-switch-hold.hook" "$test_tmp/defaults/boot/pacman/"
grep -q 'write_owned "$SYSHOOKS/00-omarchy-boot-switch-hold.hook"' "$ROOT/bin/omarchy-boot-switch" &&
  grep -q 'write_owned "$ETC/pacman.d/hooks/00-omarchy-boot-switch-hold.hook"' "$ROOT/bin/omarchy-boot-switch" ||
  fail "staging installs the hold in both hook directories"
mkdir -p "$test_tmp/syshooks"; touch "$test_tmp/syshooks/00-omarchy-boot-switch-hold.hook" "$test_tmp/etc/pacman.d/hooks/00-omarchy-boot-switch-hold.hook"
run 'remove_transition_files'
[[ ! -e $test_tmp/syshooks/00-omarchy-boot-switch-hold.hook && ! -e $test_tmp/etc/pacman.d/hooks/00-omarchy-boot-switch-hold.hook ]] || fail "both copies go with the transition files"
pass "the hold goes into pacman's system hook directory and /etc/pacman.d/hooks, and leaves both"

# Resuming at the fallback step checks the packages, the route and the
# recovery entry again before the fallback goes.
promoted_machine
touch "$test_tmp/fw/sync-fails"
confirm
rm "$test_tmp/fw/sync-fails"
run 'state_set cleanup_step snapshot; state_set recovery_snapshot 99'
reboot
confirm
[[ $(st cleanup_step) == snapshot && $(st repair) == *"recovery snapshot"* ]] || fail "a lost recovery entry stops cleanup at the fallback step" "$(st repair)"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/limine/limine_x64.efi" || fail "and Limine's fallback stays"
pass "cleanup resumed at the fallback step rechecks the recovery entry and packages before the fallback goes"

# Housekeeping keeps the proved copy as the default, and the hold, until the
# live image of that generation is published, made the default and read back.
promoted_machine
cp "$test_tmp/bin/omarchy-boot-sync" "$test_tmp/sync.real"
printf '#!/bin/bash\n[[ $1 == sync && $(grep -c "^phase=active" "$STORE_DIR/state") -gt 0 ]] && exit 1\nexec %s "$@"\n' "$test_tmp/sync.real" >"$test_tmp/bin/omarchy-boot-sync"
confirm
proved=$(st proved_file)
[[ $(st phase) == active && -z $(st tidy) && -n $proved && -s $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $proved" "$test_tmp/esp/loader/loader.conf" ||
  fail "a housekeeping that can't publish keeps the proved copy as the default" "$proved $(cat "$test_tmp/esp/loader/loader.conf")"
! run 'hold_pacman' 2>/dev/null || fail "and keeps the hold"
cp "$test_tmp/sync.real" "$test_tmp/bin/omarchy-boot-sync"
reboot
confirm
tidy_boot
[[ $(st tidy) == 1 && -z $(st proved_file) && ! -e $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $LIVE" "$test_tmp/esp/loader/loader.conf" ||
  fail "the next boot publishes the live image as the default, then drops the proved copy" "$(cat "$test_tmp/esp/loader/loader.conf")"
pass "the proved copy and the hold stay until the live image of the same generation is the default, read back"

# The rebuilt live image (with the recovery profile) that doesn't come up in
# its one-time boot: the firmware's next boot starts the default, the proved
# copy, which stays the default and stays on disk. The hold goes so an update
# can bring a new image, which gets its own one-time boot.
promoted_machine
confirm
proved=$(st proved_file)
[[ $(st live_trial_entry) == "$LIVE" && -z $(st tidy) ]] || fail "cleanup arms the rebuilt image once" "$(cat "$test_tmp/store/state")"
rm "$test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID"
reboot
! confirm 2>/dev/null || true
[[ -z $(st tidy) && $(st repair) == *"didn't prove itself"* && -f $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $proved" "$test_tmp/esp/loader/loader.conf" ||
  fail "a rebuilt image that didn't boot leaves the proved copy the default" "$(st repair) $(cat "$test_tmp/esp/loader/loader.conf")"
run 'hold_pacman' && [[ -z $(st live_trial_armed) ]] || fail "and releases the hold and the armed image, so an update can bring a new one"
[[ ! -e $test_tmp/etc/sysctl.d/90-omarchy-boot-switch.conf && ! -e $test_tmp/etc/systemd/sleep.conf.d/90-omarchy-boot-switch.conf && ! -e $test_tmp/etc/systemd/system/omarchy-boot-attempt.service ]] ||
  fail "and gives up the kexec and hibernation blocks and the attempt recorder, the proved copy being the default for good"
reboot
! confirm 2>/dev/null || true
[[ $(st live_trial_failed) == 1 && ! -f $test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID ]] ||
  fail "the same image isn't tried again"
# boot-sync publishing a new image asks the switch at once.
printf 'ours, rebuilt\n' >"$test_tmp/esp/EFI/Linux/$LIVE"
run 'retrial' 2>>"$test_tmp/fw/confirm.log"
[[ -z $(st live_trial_failed) && $(st live_trial_armed) == 1 && $(tail -c +5 "$test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID" 2>/dev/null | tr -d '\0') == "$LIVE" ]] ||
  fail "a new live image gets its own one-time boot as soon as it is published" "$(grep -E "^(live_trial|repair)" "$test_tmp/store/state"; tail -4 "$test_tmp/fw/confirm.log")"
[[ -e $test_tmp/etc/sysctl.d/90-omarchy-boot-switch.conf && -e $test_tmp/etc/systemd/system/omarchy-boot-attempt.service ]] || fail "with what its proof needs back"
grep -q 'switch_pending || live_trial_waiting' "$ROOT/bin/omarchy-boot-sync" || fail "boot-sync asks the switch after publishing while it waits for a new image"
tidy_boot
[[ $(st tidy) == 1 && ! -e $test_tmp/esp/EFI/Linux/$proved ]] && grep -qx "default $LIVE" "$test_tmp/esp/loader/loader.conf" ||
  fail "and once it proves itself, it is the default and the proved copy goes" "$(st repair) $(cat "$test_tmp/esp/loader/loader.conf")"
pass "the rebuilt live image becomes the default only after a boot of its own proves it; one that fails leaves the proved copy the default"

# A cut after the rebuilt image's boot was recorded but before its one-time
# boot was armed: the next boot arms it again rather than failing it.
promoted_machine
run 'arm_live() { local entry=$1; state_set live_trial_entry "$entry"; state_set live_trial_digest "$(sha "$BOOT/EFI/Linux/$entry")"; state_set live_trial_boot "$(boot_id)"; exit 1; }; confirm' 2>/dev/null || true
[[ $(st live_trial_entry) == "$LIVE" && -z $(st live_trial_armed) && ! -f $test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID ]] || fail "the cut leaves the image recorded, unarmed" "$(grep live_trial "$test_tmp/store/state")"
reboot
confirm
[[ -z $(st live_trial_failed) && $(st live_trial_armed) == 1 && $(tail -c +5 "$test_tmp/efivars/LoaderEntryOneShot-$LOADER_GUID" 2>/dev/null | tr -d '\0') == "$LIVE" ]] ||
  fail "the next boot arms it again, not failing it" "$(st repair) $(grep live_trial "$test_tmp/store/state")"
tidy_boot
[[ $(st tidy) == 1 ]] && grep -qx "default $LIVE" "$test_tmp/esp/loader/loader.conf" || fail "and its own boot then proves it" "$(st repair)"
pass "a cut before the rebuilt image's one-time boot was armed arms it again at the next boot"

# Firmware that won't take the rebuilt image's one-time boot hasn't failed
# the image: the proved copy stays the default, nothing is held meanwhile, and
# every boot arms it again; once the firmware takes it, its own boot proves it
# and the switch tidies, with no new image needed.
promoted_machine
touch "$test_tmp/fw/oneshot-refused"
confirm || true
proved=$(st proved_file)
[[ $(st phase) == active && $(st live_trial_refused) == 1 && -z $(st live_trial_failed) && -z $(st live_trial_armed) && $(st repair) == *"one-time boot"* ]] && grep -qx "default $proved" "$test_tmp/esp/loader/loader.conf" ||
  fail "a refused one-time boot leaves the proved copy the default, the image not failed" "$(st phase) $(st repair)"
run 'hold_pacman' || fail "and holds nothing meanwhile"
reboot
confirm || true
[[ $(st live_trial_refused) == 1 && -z $(st live_trial_failed) ]] || fail "a boot that wasn't the image's own doesn't fail it" "$(st repair)"
rm "$test_tmp/fw/oneshot-refused"
reboot
confirm
[[ $(st live_trial_armed) == 1 && -z $(st live_trial_refused) && -z $(st repair) ]] || fail "the next boot arms it again" "$(st repair)"
tidy_boot
[[ $(st tidy) == 1 ]] && grep -qx "default $LIVE" "$test_tmp/esp/loader/loader.conf" || fail "and its own boot proves it and the switch tidies" "$(st repair)"
pass "a one-time boot the firmware refuses is armed again at later boots, holding nothing, and the same image then proves itself"

# Every file the switch writes goes through a temporary file it creates fresh
# and journals: the person's own PATH.new beside it survives, the Omarchy
# defaults mask included.
lroot=$test_tmp/limine-root2
mkdir -p "$lroot/etc/default" "$lroot/etc/limine-entry-tool.d"
printf 'KERNEL_CMDLINE[default]+=" quiet"\n' >"$lroot/etc/limine-entry-tool.d/omarchy-defaults.conf"
printf 'KERNEL_CMDLINE[default]="root=PARTUUID=x rw"\n' >"$lroot/etc/default/limine"
new_machine
printf 'mine\n' >"$test_tmp/etc/cmdline.d/omarchy-defaults.conf.new"
printf 'mine too\n' >"$test_tmp/etc/kernel/cmdline.new"
OMARCHY_BOOT_LIMINE_ROOT=$lroot run 'limine-entry-tool() { echo "root=PARTUUID=x rw"; }; omarchy-boot-sync() { cat "$ETC/kernel/cmdline"; }; convert_cmdline' 2>/dev/null || fail "the conversion runs"
[[ $(cat "$test_tmp/etc/cmdline.d/omarchy-defaults.conf.new") == mine && $(cat "$test_tmp/etc/kernel/cmdline.new") == "mine too" ]] &&
  grep -q '^#' "$test_tmp/etc/cmdline.d/omarchy-defaults.conf" || fail "the person's .new files survive" "$(ls -a "$test_tmp/etc/cmdline.d")"
[[ -z $(ls -a "$test_tmp/etc/cmdline.d" "$test_tmp/etc/kernel" | grep omarchy-boot-switch) && -z $(st owned_tmp) ]] || fail "and no temporary file stays"
# One a cut left is removed by its record.
run 'tmp=$(mktemp "$ETC/kernel/.omarchy-boot-switch.XXXXXX"); state_set owned_tmp "$tmp"; drop_owned_temp'
[[ -z $(ls -a "$test_tmp/etc/kernel" | grep omarchy-boot-switch) ]] || fail "a cut's temporary file goes by its record"
pass "the switch writes through fresh, journaled temporary files, never a fixed .new"

# A temporary file that doesn't sync isn't renamed into place, and stays
# journaled; a rollback whose writeback fails that way stops before it
# removes its store.
new_machine
printf 'before\n' >"$test_tmp/etc/kernel/cmdline"
printf 'after\n' >"$test_tmp/new-cmdline"
run 'sync() { [[ $1 == */.omarchy-boot-switch.* ]] && return 1; command sync "$@"; }; write_owned "$ETC/kernel/cmdline" "$1/new-cmdline"' >/dev/null 2>&1 &&
  fail "a write whose temporary file doesn't sync fails"
[[ $(cat "$test_tmp/etc/kernel/cmdline") == before && -n $(st owned_tmp) ]] || fail "and renames nothing, its temporary file journaled" "$(cat "$test_tmp/etc/kernel/cmdline") $(st owned_tmp)"
run 'drop_owned_temp'
new_machine
reboot
echo boot-limine >"$test_tmp/fw/boot-id"
echo 0001 >"$test_tmp/fw/current"; set_var BootCurrent 0001 "$GLOBAL_GUID"
limine_vars
set_var LoaderDevicePartUUID "${PARTUUID^^}"
run 'record_attempt' 2>/dev/null
run 'mkdir -p "$STORE/backup/files$ETC/kernel"; printf "theirs\n" >"$STORE/backup/files$ETC/kernel/cmdline"; state_set replaced_files "$ETC/kernel/cmdline"; record_digest "$ETC/kernel/cmdline"'
run 'sync() { [[ $1 == */.omarchy-boot-switch.* ]] && return 1; command sync "$@"; }; confirm' >/dev/null 2>&1 || true
[[ -f $test_tmp/store/state && -f $test_tmp/rollback/record && $(cat "$test_tmp/etc/kernel/cmdline") != theirs ]] ||
  fail "a rollback whose writeback doesn't sync keeps its store and record" "$(ls "$test_tmp"; cat "$test_tmp/rollback/record" 2>/dev/null)"
confirm || true
[[ ! -e $test_tmp/store/state && $(cat "$test_tmp/etc/kernel/cmdline") == theirs ]] || fail "and the next run finishes it" "$(tail -3 "$test_tmp/fw/confirm.log")"
pass "a write that doesn't sync isn't renamed or counted, and a rollback stops before its store goes"

# A state write whose temporary file can't be opened for the copy fails, and
# the state stays whole (noclobber makes that open fail while >> works).
new_machine
before=$(cat "$test_tmp/store/state")
run 'set -o noclobber; kv_set "$STORE/state" probe 1 || echo refused' >"$test_tmp/kv.out" 2>&1 || true
[[ $(cat "$test_tmp/kv.out") == *refused* && $(cat "$test_tmp/store/state") == "$before" ]] ||
  fail "a state write that can't copy the state fails and leaves it whole" "$(cat "$test_tmp/kv.out") $(wc -l <"$test_tmp/store/state")"
pass "a state write whose copy can't be opened fails and leaves the state whole"

# A rollback that can't remove what the switch wrote (a read-only ESP) keeps
# its records and resumes; boot-sync's loader.conf temporary a cut left goes
# by its journal before the store does.
limine_return() {
  reboot
  echo boot-limine >"$test_tmp/fw/boot-id"
  echo 0001 >"$test_tmp/fw/current"; set_var BootCurrent 0001 "$GLOBAL_GUID"
  limine_vars
  set_var LoaderDevicePartUUID "${PARTUUID^^}"
  run 'record_attempt' 2>/dev/null
}
new_machine
limine_return
: >"$test_tmp/esp/loader/loader.conf.Ab12Cd"
echo "$test_tmp/esp/loader/loader.conf.Ab12Cd" >"$test_tmp/store/loader-conf-tmp"
run 'rm() { [[ $* == *"$ESP/loader/loader.conf" ]] && return 1; command rm "$@"; }; confirm' >/dev/null 2>&1 || true
[[ -f $test_tmp/store/state && -f $test_tmp/rollback/record && -f $test_tmp/esp/loader/loader.conf ]] ||
  fail "a rollback that can't remove the switch's files keeps its store and record" "$(ls "$test_tmp" "$test_tmp/esp/loader")"
confirm || true
[[ ! -e $test_tmp/store/state && ! -e $test_tmp/esp/loader/loader.conf && ! -e $test_tmp/esp/loader/loader.conf.Ab12Cd ]] ||
  fail "the next run finishes it, boot-sync's journaled temporary included" "$(ls -a "$test_tmp/esp/loader" 2>&1)"
pass "a rollback that can't remove what the switch wrote resumes later, and removes boot-sync's journaled loader.conf temporary"

# An update while the firmware refused the rebuilt image's one-time boot: the
# new image (a new generation) is armed, proves itself, becomes the default
# and the proved generation, and the switch tidies with pacman open.
promoted_machine
touch "$test_tmp/fw/oneshot-refused"
confirm || true
[[ $(st live_trial_refused) == 1 ]] || fail "the one-time boot is refused"
rm "$test_tmp/fw/oneshot-refused"
echo key-2 >"$test_tmp/fw/genkey"
printf 'ours, updated\n' >"$test_tmp/esp/EFI/Linux/$LIVE"
run 'retrial' 2>/dev/null
[[ $(st live_trial_armed) == 1 && $(st live_trial_key) == key-2 ]] || fail "the update's image is armed with its generation" "$(grep live_trial "$test_tmp/store/state")"
grep -q 'state_get live_trial_key' <<<"$(sed -n '/if switch_finishing; then/,/fi$/p' "$ROOT/bin/omarchy-boot-sync")" || fail "boot-sync's freeze lets the armed image's generation through"
reboot
confirm
[[ $(st tidy) == 1 ]] && grep -qx "default $LIVE" "$test_tmp/esp/loader/loader.conf" && run 'hold_pacman' || fail "it proves itself and the switch tidies, holding nothing" "$(st repair)"
pass "an update while the one-time boot was refused is armed, proves itself and finishes the switch"

# Everything that acts on the default or the one-time boot waits until the
# switch has tidied, a failed rebuilt image included: snapshot restores,
# Secure Boot, the Windows menu timeout and booting a snapshot.
sync_body=$(cat "$ROOT/bin/omarchy-boot-sync")
for cmd in secure-check secure-enable secure-disable restore-stage; do
  grep -qE "^$cmd\).*refuse_while_untidied" <<<"$sync_body" || fail "$cmd waits for the switch to tidy"
done
sed -n '/^switch_untidied() {/,/^}/p' <<<"$sync_body" | grep -q live_trial_failed && fail "a failed rebuilt image doesn't release the untidied gate"
sed -n '/^cmd_windows() {/,/^}/p' <<<"$sync_body" | grep -q 'switch_untidied' || fail "the Windows timeout waits"
sed -n '/^boot)/,/;;/p' "$ROOT/bin/omarchy-snapshot" | grep -q 'tidy=' || fail "booting a snapshot waits"
pass "restore, Secure Boot, the Windows menu and snapshot boots wait until the switch has tidied"

# A live image that changed in the handoff window anyway (a transaction run
# around the hold) goes back to the proved image while it and its kernel's
# modules are still here; the switch finishes, then rebuilds.
drift() {
  promoted_machine
  touch "$test_tmp/fw/sync-fails"
  confirm
  rm "$test_tmp/fw/sync-fails"
  mkdir -p "$test_tmp/store/images/linux-omarchy-def" "$test_tmp/store/current"
  cp "$test_tmp/store/images/linux-omarchy-abc/"* "$test_tmp/store/images/linux-omarchy-def/"
  ln -sfn ../images/linux-omarchy-def "$test_tmp/store/current/linux-omarchy"
  echo key-2 >"$test_tmp/fw/key-linux-omarchy-def"
  reboot
}
drift
confirm
[[ $(st phase) == active && $(readlink "$test_tmp/store/current/linux-omarchy") == ../images/linux-omarchy-abc ]] ||
  fail "a drifted live image goes back to the proved one and the switch finishes" "$(st phase) $(st repair)"
tidy_boot
grep -q 'omarchy-boot-rebuild' "$test_tmp/fw/systemd-run.log" && [[ -z $(st rebuild_after) ]] || fail "and the images are rebuilt once it has"
pass "a live image that drifted in the handoff window goes back to the proved one, and is rebuilt after the switch"

drift
rm -rf "$test_tmp/modules/7.3.6"
confirm
[[ $(st phase) == promoted && $(st repair) == *"7.3.6"*"gone"* ]] || fail "a drift whose kernel is gone waits, naming it" "$(st repair)"
pass "a drift that can't go back, because the proved image's kernel is gone, waits with the reason in status"

new_machine
run 'hold_pacman' || fail "before the handoff, transactions pass"
pass "before the handoff, the hold lets transactions through"

# active is committed before the proof goes: a failure after it leaves a
# finished switch.
promoted_machine
run 'build_manifest'
cp "$test_tmp/bin/omarchy-boot-sync" "$test_tmp/sync.real"
printf '#!/bin/bash\n[[ $1 == sync && -f $FW/late-sync-fails && $(grep -c "^phase=active" "$STORE_DIR/state") -gt 0 ]] && exit 1\nexec %s "$@"\n' "$test_tmp/sync.real" >"$test_tmp/bin/omarchy-boot-sync"
touch "$test_tmp/fw/late-sync-fails"
confirm
[[ $(st phase) == active && -z $(st tidy) ]] || fail "a cut after active leaves the switch finished, untidied"
cp "$test_tmp/sync.real" "$test_tmp/bin/omarchy-boot-sync"
reboot
confirm
tidy_boot
[[ $(st tidy) == 1 && ! -e $test_tmp/etc/systemd/sleep.conf.d/90-omarchy-boot-switch.conf && -z $(st proved_file) ]] || fail "the next boot replays the housekeeping"
pass "a cleanup cut after it committed active leaves a finished switch whose housekeeping the next boot replays"

# Only what the manifest recorded, still byte for byte, goes; Windows' loader
# on the fallback path stays.
promoted_machine
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"
printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
cp "$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
run 'state_unset limine_fallback'
run 'build_manifest'
printf 'rebuilt since\n' >"$test_tmp/esp/$mid/limine_history/omarchy_linux-omarchy.efi_sha256_1"
confirm
[[ $(st phase) == active && $(cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == "Windows Boot Manager" ]] || fail "Windows on the fallback path stays"
[[ -f $test_tmp/esp/$mid/limine_history/omarchy_linux-omarchy.efi_sha256_1 ]] || fail "a file changed since the manifest stays"
pass "cleanup retires only what is still as recorded, and leaves Windows' fallback"

[[ $(run 'safe_esp_path "EFI/Linux/a.efi" && echo ok') == ok ]] || fail "a plain path is safe"
for bad in "EFI/../../etc/passwd" "/etc/passwd" "EFI/Linux/a b" "./EFI"; do
  [[ -z $(run 'safe_esp_path "'"$bad"'" && echo ok' 2>/dev/null) ]] || fail "$bad is refused"
done
pass "retirement refuses paths that leave the ESP"

# --- generations before cleanup -----------------------------------------------------

# During a trial, a new image is withheld before boot-sync publishes it:
# BootNext dropped and Limine's route first, both read back. A cut before
# the new file is renamed into place, or after it but before loader.conf
# names it, leaves an unarmed switch; the next boot finishes the publication,
# records what is there and arms its trial.
for cut in before-rename before-default; do
  new_machine
  mkdir -p "$test_tmp/store/images/linux-omarchy-def"
  printf 'PKGBASE=linux-omarchy\nKVER=7.3.7\nCMDLINE=root=PARTUUID=x rootflags=subvol=@ rw quiet\n' >"$test_tmp/store/images/linux-omarchy-def/manifest"
  echo "$CAND" >"$test_tmp/fw/live"
  echo key-2 >"$test_tmp/fw/genkey"
  run 'withhold' 2>/dev/null
  [[ -z $(st armed) && -z $(fwfile next) && $(fwfile order) == 0001,0003,0010 ]] || fail "withholding drops BootNext and keeps Limine's route first ($cut)" "$(fwfile next) $(fwfile order)"
  [[ $cut == before-rename ]] || printf 'new\n' >"$test_tmp/esp/EFI/Linux/$CAND"
  reboot
  [[ $(fwfile current) == 0001 ]] || fail "the firmware starts Limine, never the untried image ($cut)"
  confirm
  [[ $(st phase) == switching && $(st armed) == 1 && $(fwfile next) == 0010 && $(st gen_entry) == "$CAND" && $(st gen_key) == key-2 ]] ||
    fail "the next boot finishes publishing and arms the new image's trial ($cut)" "$(cat "$test_tmp/store/state")"
  grep -qx "default $CAND" "$test_tmp/esp/loader/loader.conf" && [[ $(st gen_digest) == "$(sha256sum <"$test_tmp/esp/EFI/Linux/$CAND" | cut -d' ' -f1)" ]] ||
    fail "the trial is armed for the file and default that are there ($cut)"
  echo 7.3.7 >"$test_tmp/fw/uname"
  reboot
  confirm
  [[ $(st phase) == promoted && $(st proved_key) == key-2 ]] || fail "the new image earns its promotion ($cut)"
done
pass "a new image during a trial is withheld first, and a cut before or after its file lands arms its trial at the next boot"

# From boot-sync's own hook, which holds its lock, arming publishes nothing:
# a sync from there would wait on that lock.
new_machine
echo key-2 >"$test_tmp/fw/genkey"
touch "$test_tmp/fw/sync-fails"
run 'OMARCHY_BOOT_SYNC_HELD=1 withhold; OMARCHY_BOOT_SYNC_HELD=1 retrial' 2>/dev/null || fail "boot-sync's hook arms without syncing again"
rm "$test_tmp/fw/sync-fails"
[[ $(st armed) == 1 && $(st gen_key) == key-2 ]] || fail "the hook arms the new generation"
pass "arming from boot-sync's hook doesn't sync again under the lock boot-sync holds"

new_machine
echo key-2 >"$test_tmp/fw/genkey"
run 'withhold; retrial' 2>/dev/null
[[ $(st phase) == switching && $(fwfile next) == 0010 && $(st gen_key) == key-2 ]] ||
  fail "a changed stub or device tree under the same name gets its own trial"
pass "a new generation under the same file name gets its own trial"

new_machine
run 'withhold; retrial' 2>/dev/null
[[ ! -s $test_tmp/fw/log ]] || fail "an unchanged generation changes nothing" "$(fwfile log)"
pass "the same generation needs no new trial"

# Firmware that starts the trial but leaves BootCurrent stale (a Dell XPS 16
# reports 0000): the loader's own variables still prove it.
new_machine
reboot
echo 0000 >"$test_tmp/fw/current"
confirm
[[ $(st phase) == promoted ]] || fail "a trial with a stale BootCurrent still promotes" "$(cat "$test_tmp/fw/confirm.log")"
pass "a trial the firmware reports under a stale BootCurrent still proves itself by the loader's variables"

# An ambiguous boot after promotion moves Omarchy Boot back behind Limine and
# starts the trial over, with the reason in status.
promoted_machine
reboot auto-efi-default
confirm
[[ $(st phase) == switching && $(fwfile order) == 0001,0003,0010 && -n $(st repair) ]] || fail "an ambiguous promoted boot backs off" "$(st phase) $(fwfile order)"
reboot
confirm
[[ $(st phase) == switching && $(fwfile next) == 0010 ]] || fail "the next boot, on Limine, arms the trial again"
pass "an ambiguous boot after promotion backs off behind Limine and the trial starts over"

# A menu override or Secure Boot turned on since: the trial isn't re-armed,
# and status says why.
new_machine
reboot auto-efi-default
set_var LoaderEntryPreferred "$LIVE"
confirm
[[ -z $(fwfile next) && $(st repair) == *override* ]] || fail "a menu override stops a re-arm" "$(st repair)"
pass "every arm checks the menu overrides first"

new_machine
chmod 000 "$test_tmp/fw/kexec-loaded"
if [[ $EUID != 0 ]]; then
  [[ $(run 'problems=(); arm_problems; printf "%s\n" "${problems[@]}"' 2>/dev/null) == *kexec* ]] || fail "a kexec state that can't be read stops an arm"
fi
chmod 644 "$test_tmp/fw/kexec-loaded"
pass "every arm fails closed when the kexec state can't be read"

# Positive ownership only: a file another firmware entry still starts stays,
# and so do the NVRAM entries under systemd-boot's path the switch didn't make.
promoted_machine
printf '0005 %s \\EFI\\Linux\\omarchy_linux-omarchy.efi Someone else\n' "$PARTUUID" >>"$test_tmp/fw/entries"
confirm
[[ $(st phase) == active && -f $test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "a Limine image another entry starts stays" "$(cat "$test_tmp/fw/confirm.log")"
pass "cleanup keeps a file another firmware entry still starts"

# An entry in Limine's menu that isn't this machine's, gained since staging,
# would lose Limine's binaries, its NVRAM entry and the fallback with them:
# cleanup stops before the handoff, says which, and finishes once it is gone.
other_entry() {
  printf 'other\n' >"$test_tmp/esp/EFI/Linux/omarchy_other.efi"
  sed -i "/^  \/\/linux-omarchy$/i\\  //Other Linux\\n  protocol: efi\\n  path: boot():/EFI/Linux/omarchy_other.efi" "$test_tmp/esp/limine.conf"
}
promoted_machine
other_entry
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) && $(st repair) == *"Other Linux"* ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" ||
  fail "a foreign entry gained since staging stops cleanup before the handoff" "$(st repair)"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/limine/limine_x64.efi" && [[ -f $test_tmp/esp/limine.conf ]] || fail "Limine stays whole"
sed -i '/^  \/\/Other Linux$/,/^  path: boot():\/EFI\/Linux\/omarchy_other.efi$/d' "$test_tmp/esp/limine.conf"
reboot
confirm
[[ $(st phase) == active ]] || fail "cleanup finishes once the entry is gone" "$(cat "$test_tmp/fw/confirm.log")"
pass "cleanup stops before the handoff while Limine's menu holds another system's entry, and finishes once it is gone"

# The same entry gained after the handoff: the fallback and Limine's files
# wait, the hold stays, and status says why.
promoted_machine
touch "$test_tmp/fw/sync-fails"
confirm
rm "$test_tmp/fw/sync-fails"
[[ $(st cleanup_step) == handoff ]] || fail "the cleanup stops after the handoff"
other_entry
reboot
confirm
[[ $(st phase) == promoted && $(st cleanup_step) == handoff && $(st repair) == *"Other Linux"* ]] || fail "a foreign entry after the handoff stops cleanup before the fallback" "$(st cleanup_step) $(st repair)"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/limine/limine_x64.efi" && [[ -f $test_tmp/esp/EFI/limine/limine_x64.efi ]] || fail "the fallback and Limine's binary stay"
[[ $(run 'status' 2>/dev/null) == *"Needs attention: "*"Other Linux"* ]] || fail "status names the entry" "$(run status 2>&1)"
pass "an entry of another system's gained after the handoff keeps Limine's fallback and files, with the reason in status"

new_machine
printf '0006 %s \\EFI\\systemd\\systemd-bootx64.efi Older systemd-boot\n' "$PARTUUID" >>"$test_tmp/fw/entries"
run 'state_set preexisting_entries "0006 -"'
reboot
reboot
confirm
grep -q '^0006 ' "$test_tmp/fw/entries" && ! grep -q '^0010 ' "$test_tmp/fw/entries" || fail "a rollback deletes only the entries the switch created"
pass "a rollback deletes only the NVRAM entries the switch created"

# A Limine stack that lost one package isn't untouched: no rollback by
# reinstalling, the switch says what is wrong.
promoted_machine
grep -vx limine-snapper-sync "$test_tmp/fw/pkgs" >"$test_tmp/fw/pkgs.new"; mv "$test_tmp/fw/pkgs.new" "$test_tmp/fw/pkgs"
[[ $(run 'package_state' 2>/dev/null) == partial ]] || fail "a Limine stack missing a package is partial"
pass "the package state counts the whole Limine stack, not one tool"


# The route names the ESP's disk by its PCI path when it has no HD() node;
# another disk's path doesn't verify.
new_machine
run 'route_ok' || fail "the disk-only route to this ESP's disk verifies"
rm "$test_tmp/sys/block/vda"
mkdir -p "$test_tmp/sys/devices/pci0000:00/0000:00:1d.0/0000:3a:00.0/nvme/vda"
ln -s ../devices/pci0000:00/0000:00:1d.0/0000:3a:00.0/nvme/vda "$test_tmp/sys/block/vda"
! run 'route_ok' 2>/dev/null || fail "a disk-only route to another disk doesn't verify"
rm "$test_tmp/sys/block/vda"
ln -s ../devices/pci0000:00/0000:00:01.0/virtio0/block/vda "$test_tmp/sys/block/vda"
pass "a disk-only firmware route verifies only for the ESP's own disk"

# A disk-only route is this ESP only when exactly one disk sits behind that
# PCI path and it has exactly one EFI system partition.
new_machine
mkdir -p "$test_tmp/sys/devices/pci0000:00/0000:00:01.0/virtio0/block/vdb"
ln -s ../devices/pci0000:00/0000:00:01.0/virtio0/block/vdb "$test_tmp/sys/block/vdb"
! run 'route_ok' 2>/dev/null || fail "two disks behind the route's PCI path don't verify"
rm "$test_tmp/sys/block/vdb"
printf 'c12a7328-f81f-11d2-ba4b-00a0c93ec93b\nc12a7328-f81f-11d2-ba4b-00a0c93ec93b\n' >"$test_tmp/fw/parttypes"
! run 'route_ok' 2>/dev/null || fail "a disk with two EFI system partitions doesn't verify"
rm "$test_tmp/fw/parttypes"
run 'route_ok' || fail "the single disk with a single ESP still verifies"
pass "a disk-only route verifies only for exactly one disk with exactly one ESP"

# Limine's default has to boot the live root: a snapshot entry with a valid
# hash, picked by number, doesn't.
new_machine
sed -i 's/^default_entry: 2$/default_entry: 5/' "$test_tmp/esp/limine.conf"
! run 'route_ok' 2>/dev/null || fail "a default entry that boots a snapshot doesn't verify"
pass "the route verifies only when Limine's default boots the live root"

# Device paths are read node by node: a File() anywhere names the file the
# entry starts, a disk-only entry naming one starts that file, and with none
# the fallback.
for case in 'Boot0001* a\tHD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/File(\EFI\limine\limine_x64.efi)|0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/limine/limine_x64.efi -' \
  'Boot0001* a\tHD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/\EFI\limine\limine_x64.efi|0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/limine/limine_x64.efi -' \
  'Boot0001* a\tHD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/File(\EFI\BOOT\BOOTX64.EFI)RC|0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/boot/bootx64.efi -' \
  'Boot0001* a\tHD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/\EFI\Microsoft\Boot\bootmgfw.efiWINDOWS.x|0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/microsoft/boot/bootmgfw.efi -' \
  'Boot0001* a\tPciRoot(0x0)/Pci(0x1,0x0)/File(\startup.efi)|- startup.efi 1.0' \
  'Boot0001* a\tPciRoot(0x0)/Pci(0x1,0x0){auto_created_boot_option}|- - 1.0'; do
  line=${case%|*}
  line=${line/\\t/$'\t'}
  export OMARCHY_TEST_LISTING=$line
  got=$(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1)
  [[ $got == "${case##*|}" ]] || fail "the device path ${case%|*} is ${case##*|}" "$got"
done
# The bytes efibootmgr 18 prints under an entry decide over its text.
listing=$(printf 'BootCurrent: 0001\nBootOrder: 0001\nBoot0001* a\tHD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/File(\\EFI\\BOOT\\BOOTX64.EFI)RC\n      dp: %s\n' \
  "$(PATH="$test_tmp/bin:$PATH" bash -c "$(sed -n '/^dp_bytes()/,/^}/p' "$test_tmp/bin/efibootmgr"); dp_bytes 0b0849a2-61b5-4cae-86b6-d910caf91e1c '\\EFI\\BOOT\\BOOTX64.EFI'")")
export OMARCHY_TEST_LISTING=$listing
[[ $(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1) == "0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/boot/bootx64.efi -" ]] || fail "the dp: bytes decode" "$(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1) $listing"
# Limine's directory and file in consecutive File() nodes join with the
# separator UEFI puts between them, in the bytes and in the text.
listing=$(printf 'BootCurrent: 0001\nBootOrder: 0001\nBoot0001* a\tHD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/File(\\EFI\\limine)/File(limine_x64.efi)\n      dp: %s\n' \
  "$(PATH="$test_tmp/bin:$PATH" bash -c "$(sed -n '/^dp_bytes()/,/^}/p' "$test_tmp/bin/efibootmgr"); dp_bytes 0b0849a2-61b5-4cae-86b6-d910caf91e1c '\\EFI\\limine' 'limine_x64.efi'")")
export OMARCHY_TEST_LISTING=$listing
[[ $(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1) == "0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/limine/limine_x64.efi -" ]] || fail "split file nodes join in the bytes" "$(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1)"
for text in 'File(\EFI\limine)/File(limine_x64.efi)' 'File(\EFI\limine\)/File(\limine_x64.efi)' '\EFI\limine/limine_x64.efi'; do
  export OMARCHY_TEST_LISTING="Boot0001* a"$'\t'"HD(1,GPT,0b0849a2-61b5-4cae-86b6-d910caf91e1c,0x800,0x1)/$text"
  [[ $(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1) == "0b0849a2-61b5-4cae-86b6-d910caf91e1c efi/limine/limine_x64.efi -" ]] || fail "split file nodes join in the text $text" "$(run 'entry_target 0001 "$OMARCHY_TEST_LISTING"' 2>&1)"
done
unset OMARCHY_TEST_LISTING
new_machine
sed -i 's/^0001 .*/0001 '"$PARTUUID"' DISK:\\startup.efi UEFI Misc Device/' "$test_tmp/fw/entries"
cp "$test_tmp/esp/EFI/limine/limine_x64.efi" "$test_tmp/esp/startup.efi"
! run 'route_ok' 2>/dev/null || fail "a disk-only route naming another file doesn't verify as the fallback"
sed -i 's/^0001 .*/0001 '"$PARTUUID"' DISK:\\EFI\\limine\\limine_x64.efi UEFI Misc Device/' "$test_tmp/fw/entries"
run 'route_ok' || fail "a disk-only route naming Limine's binary verifies"
! run 'fallback_needed' || fail "and doesn't need the fallback"
sed -i 's/^0001 .*/0001 '"$PARTUUID"' FILE:\\EFI\\BOOT\\BOOTX64.EFI Limine/' "$test_tmp/fw/entries"
run 'route_ok && fallback_needed' || fail "a named route to the fallback file verifies and needs the fallback"
# efibootmgr 18 prints optional data right after the path's text.
sed -i 's/^0001 .*/0001 '"$PARTUUID"' OPT:\\EFI\\BOOT\\BOOTX64.EFI Limine/' "$test_tmp/fw/entries"
run 'route_ok && fallback_needed' || fail "a route with optional data after File() verifies"
pass "device paths are read node by node, apart from optional data, and a disk-only route naming a file is that file's route"

# Every change of the boot order checks the mounted ESP is the recorded one.
new_machine
echo 0010,0001,0003 >"$test_tmp/fw/order"
status=0
PARTUUID=cccc-dddd run 'put_order_back' 2>/dev/null || status=$?
((status != 0)) && [[ $(fwfile order) == 0010,0001,0003 ]] || fail "the boot order stays when another ESP is mounted" "$(fwfile order)"
pass "the boot order changes only with the recorded ESP mounted"

# Limine's default entry decides: a directory, or an entry of another
# system's, doesn't autoboot this machine.
new_machine
sed -i 's/^default_entry: 2$/default_entry: 1/' "$test_tmp/esp/limine.conf"
! run 'route_ok' 2>/dev/null || fail "a default entry that is a directory doesn't verify"
sed -i '/^default_entry:/d' "$test_tmp/esp/limine.conf"
! run 'route_ok' 2>/dev/null || fail "no default_entry means entry 1, a directory here"
pass "the route verifies only when Limine's default entry autoboots this machine"

# Limine's config lookup: beside its binary first, then /boot/limine,
# /boot, /limine and the root, as CONFIG.md lists them.
new_machine
mkdir -p "$test_tmp/esp/boot/limine" "$test_tmp/esp/limine"
touch "$test_tmp/esp/limine/limine.conf" "$test_tmp/esp/boot/limine/limine.conf"
[[ $(run 'limine_effective_config EFI/BOOT/BOOTX64.EFI') == boot/limine/limine.conf ]] || fail "boot/limine comes before limine/ and the root"
touch "$test_tmp/esp/EFI/BOOT/limine.conf"
[[ $(run 'limine_effective_config EFI/BOOT/BOOTX64.EFI') == EFI/BOOT/limine.conf ]] || fail "beside the binary comes first"
pass "Limine's config is found in Limine's own lookup order"

# A named Limine route with no fallback file doesn't strand cleanup on it.
promoted_machine
run 'state_unset fallback_needed'
rm "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
confirm
[[ $(st phase) == active ]] || fail "cleanup finishes without a fallback it never needed" "$(cat "$test_tmp/fw/confirm.log")"
pass "a fallback Limine's route never needed doesn't stop cleanup when it is missing"

# Restoring the recovery snapshot brings the transition files back; the next
# confirm removes them again.
promoted_machine
confirm
tidy_boot
[[ $(st tidy) == 1 ]] || fail "the switch finishes and tidies"
mkdir -p "$test_tmp/etc/sysctl.d" "$test_tmp/etc/systemd/sleep.conf.d"
echo x >"$test_tmp/etc/sysctl.d/90-omarchy-boot-switch.conf"
echo x >"$test_tmp/etc/systemd/sleep.conf.d/90-omarchy-boot-switch.conf"
echo x >"$test_tmp/etc/pacman.d/hooks/00-omarchy-boot-switch-hold.hook"
reboot
confirm
[[ ! -e $test_tmp/etc/sysctl.d/90-omarchy-boot-switch.conf && ! -e $test_tmp/etc/systemd/sleep.conf.d/90-omarchy-boot-switch.conf && ! -e $test_tmp/etc/pacman.d/hooks/00-omarchy-boot-switch-hold.hook ]] ||
  fail "a restored root's transition files go"
pass "a restored recovery snapshot loses the transition files it carried"

# --- revert, preflight, legacy ---------------------------------------------------------

promoted_machine
run 'state_set phase active'
status=0
run 'revert' >/dev/null 2>&1 || status=$?
((status != 0)) || fail "revert refuses a finished switch"
pass "revert refuses once the switch is finished"

# A shared ESP is refused before anything changes.
shared() { # setup
  new_machine
  rm -rf "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/loader" "$test_tmp/esp/EFI/Linux/$LIVE"
  run 'state_unset format phase'
  eval "$1"
  run 'problems=(); esp_exclusive; printf "%s\n" "${problems[@]}"' 2>/dev/null
}
[[ -z $(shared ':') ]] || fail "this machine's own ESP passes" "$(shared ':')"
[[ -z $(shared 'mkdir -p "$test_tmp/esp/EFI/fwupd" "$test_tmp/esp/EFI/Dell"') ]] || fail "firmware-update and OEM directories stay, untouched"
[[ -n $(shared 'mkdir -p "$test_tmp/esp/EFI/systemd"') ]] || fail "another systemd-boot is refused"
[[ -n $(shared 'mkdir -p "$test_tmp/esp/loader"; echo x >"$test_tmp/esp/loader/loader.conf"') ]] || fail "another loader.conf is refused"
[[ -n $(shared 'echo x >"$test_tmp/esp/EFI/Linux/arch-linux.efi"') ]] || fail "another system's image is refused"
# What the switch writes and a rollback deletes by name has to start out empty.
[[ $(shared 'echo x >"$test_tmp/esp/EFI/Linux/omarchy-01234567-linux-omarchy-old.efi"') == *"earlier switch"* ]] || fail "a boot image already in the switch's own namespace is refused"
[[ -z $(shared 'mkdir -p "$test_tmp/esp/loader/credentials"; echo x >"$test_tmp/esp/loader/random-seed"; echo x >"$test_tmp/esp/loader/boot-secret-mixin"; echo x >"$test_tmp/esp/loader/credentials/omarchy-splash.cred"') ]] ||
  fail "systemd's random seed and the splash credential a stock Limine install has in loader/ pass"
[[ -n $(shared 'mkdir -p "$test_tmp/esp/ffffffffffffffffffffffffffffffff"') ]] || fail "another installation's Limine snapshots are refused"
[[ -n $(shared 'printf "/Arch\nprotocol: efi\npath: boot():/EFI/arch/grubx64.efi\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "another system in limine.conf is refused"
[[ -n $(shared 'printf "/+Omarchy\ncomment: machine-id=ffffffffffffffffffffffffffffffff\n  //linux-omarchy\n  comment: kernel-id=linux-omarchy\n  path: boot():/EFI/Linux/omarchy_linux-omarchy.efi\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "another Omarchy in limine.conf is refused"
# A sub-entry under this machine's own entry that limine-entry-tool didn't
# write (no kernel-id of its own) is another system's, not this machine's.
[[ -n $(shared 'sed -i "/^  \/\/linux-omarchy$/i\\  //Other Linux\\n  protocol: efi\\n  path: boot():/EFI/Linux/omarchy_other.efi" "$test_tmp/esp/limine.conf"') ]] || fail "an untagged sub-entry under this machine's entry is refused"
[[ -z $(shared 'printf "other loader\n" >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"') ]] || fail "another loader at the fallback path, which the switch leaves alone, passes"
[[ -n $(shared 'printf "/Firmware entry\nprotocol: efi_boot_entry\nentry: 0005\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "an efi_boot_entry entry, which names no path, is refused"
[[ -n $(shared 'sed -i "s#path: boot():/EFI/Linux/omarchy_linux-omarchy.efi#path: uuid(aaaa-bbbb):/EFI/Linux/omarchy_linux-omarchy.efi#" "$test_tmp/esp/limine.conf"') ]] || fail "a partition-qualified path, even back to this ESP, is refused"
[[ -n $(shared 'printf "/Arch\nprotocol: linux\npath: boot(2):/vmlinuz-linux\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "a path on another partition is refused"
[[ -z $(shared 'mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; touch "$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"; printf "/Windows\nprotocol: efi\npath: boot():/EFI/Microsoft/Boot/bootmgfw.efi\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "Windows beside it passes"
pass "the switch refuses an ESP shared with another installation or a conflicting loader, and leaves firmware and OEM files alone"

# Limine reads option names in any case: this machine's own entries in mixed
# case are still its own, and an efi_boot_entry, another protocol, or a line
# that isn't an option is refused whatever case it is written in.
mixed='sed -i -e "s/^default_entry:/DEFAULT_ENTRY:/" -e "s/^\\( *\\)protocol:/\\1PROTOCOL:/" -e "s/^\\( *\\)path:/\\1Path:/" -e "s/^\\( *\\)comment:/\\1COMMENT:/" -e "s/^\\( *\\)cmdline:/\\1CmdLine:/" "$test_tmp/esp/limine.conf"'
[[ -z $(shared "$mixed") ]] || fail "this machine's entries in mixed case pass" "$(shared "$mixed")"
new_machine
eval "$mixed"
run 'route_ok' || fail "Limine's route verifies with mixed-case options"
[[ -n $(shared 'printf "/Firmware entry\nPROTOCOL: efi_boot_entry\nENTRY: 0005\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "an efi_boot_entry in capitals is refused"
[[ -n $(shared 'printf "/Arch\nProtocol: linux\nKernel_Path: boot():/vmlinuz-linux\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "a linux entry on this ESP is refused"
[[ -n $(shared 'printf "/Odd\nprotocol efi\npath: boot():/EFI/odd.efi\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "a line that isn't an option is refused"
[[ -n $(shared 'printf "/Macro\nprotocol: efi\npath: boot():/\${OS}/odd.efi\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "a path through a macro is refused"
# Limine takes the first of two protocols; the switch refuses rather than
# guess, and the parser's failure reaches the gate as a non-zero status.
[[ -n $(shared 'printf "/Two\nprotocol: efi\nPROTOCOL: linux\npath: boot():/EFI/BOOT/BOOTX64.EFI\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "an entry with two protocols is refused"
[[ -n $(shared 'printf "/Two\nprotocol:\nprotocol: efi\npath: boot():/EFI/BOOT/BOOTX64.EFI\n" >>"$test_tmp/esp/limine.conf"') ]] || fail "an empty protocol followed by another is refused"
new_machine
printf '/Two\nprotocol: efi\nProtocol: efi_boot_entry\npath: boot():/EFI/BOOT/BOOTX64.EFI\n' >>"$test_tmp/esp/limine.conf"
! run 'limine_entries "$ESP/limine.conf" >/dev/null' 2>/dev/null || fail "the parser fails on an entry with two protocols"
! run 'retained_references >/dev/null' 2>/dev/null || fail "and so does retirement's inventory"
pass "Limine's options are read in any case, and an entry of any other protocol, two protocols, or one that doesn't parse, is refused"

# The same efi_boot_entry gained after staging stops cleanup before anything
# of Limine's goes.
promoted_machine
printf '/Firmware entry\nPROTOCOL: efi_boot_entry\nENTRY: 0005\n' >>"$test_tmp/esp/limine.conf"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) && $(st repair) == *"Firmware entry"* && -f $test_tmp/esp/EFI/limine/limine_x64.efi ]] ||
  fail "an efi_boot_entry gained after staging stops cleanup" "$(st repair)"
pass "an efi_boot_entry written in capitals after staging stops cleanup before Limine is touched"

# Windows as limine-scan writes it (Omarchy's documented dual boot): from this
# ESP it passes, since systemd-boot lists it by itself; from another ESP it is
# refused for now.
windows='mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; touch "$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
  printf "/Windows Boot Manager\ncomment: Auto-generated by limine-scan\nprotocol: efi\npath: uuid(%s):/EFI/Microsoft/Boot/bootmgfw.efi\n" '
[[ -z $(shared "$windows $PARTUUID >>\"\$test_tmp/esp/limine.conf\"") ]] || fail "limine-scan's Windows entry on this ESP passes" "$(shared "$windows $PARTUUID >>\"\$test_tmp/esp/limine.conf\"")"
shared "$windows 1234-abcd >>\"\$test_tmp/esp/limine.conf\"" | grep -q "another EFI system partition" || fail "Windows on another ESP is refused with a reason"
pass "limine-scan's Windows entry passes from this ESP and is refused, with a reason, from another"

# The unlock forms Omarchy's installer writes: cryptdevice= with rd.luks.name
# and rd.luks.options for the same volume, and crypttab.initramfs for an
# encrypted free-space install. Each resolves to the root's LUKS volume.
LUKS=9c8f1d2e-3b4a-4c5d-8e6f-7a8b9c0d1e2f
luks() { # cmdline [crypttab line]
  echo "$1" >"$test_tmp/fw/luks-cmdline"
  rm -f "$test_tmp/etc/crypttab.initramfs"
  [[ -z ${2:-} ]] || echo "$2" >"$test_tmp/etc/crypttab.initramfs"
  run 'findmnt() { echo /dev/mapper/root; }
    lsblk() { printf "/dev/mapper/root btrfs fsuuid\n/dev/nvme0n1p2 crypto_LUKS '"$LUKS"'\n/dev/nvme0n1 \n"; }
    blkid() { case "$*" in *"-t PARTUUID=p-2"*) echo /dev/nvme0n1p2 ;; *nvme0n1p2*) echo '"$LUKS"' ;; esac; }
    OMARCHY_BOOT_PROC_CMDLINE=$1/fw/luks-cmdline luks_devices' 2>/dev/null
}
[[ $(luks "cryptdevice=PARTUUID=p-2:root:allow-discards root=/dev/mapper/root rd.luks.name=$LUKS=root rd.luks.options=$LUKS=discard rootflags=subvol=@ rw") == "/dev/nvme0n1p2 $LUKS" ]] ||
  fail "the installer's cryptdevice= with rd.luks.* resolves to the root's volume"
[[ $(luks "cryptdevice=UUID=$LUKS:omarchy_root:allow-discards root=/dev/mapper/omarchy_root rootflags=subvol=@ rw" "omarchy_root  UUID=$LUKS  none  luks,discard,no-read-workqueue") == "/dev/nvme0n1p2 $LUKS" ]] ||
  fail "an encrypted free-space install's crypttab.initramfs resolves to the root's volume"
! luks "root=/dev/mapper/root rd.luks.name=00000000-0000-0000-0000-000000000000=data rootflags=subvol=@" >/dev/null || fail "an unlock for another volume is refused"
! luks "cryptdevice=PARTUUID=unknown:root root=/dev/mapper/root" >/dev/null || fail "an unlock that can't be resolved is refused"
pass "the installer's unlock forms resolve to the root's LUKS volume, and anything else is refused"

# Before staging: no Omarchy Boot entry yet.
fresh_firmware() {
  new_machine
  rm -f "$test_tmp/fw/next"
  grep -v '^0010 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
  run 'state_unset format phase loader_entry loader_entry_created limine_route'
}
fw_problems() { run 'problems=(); firmware_clean; printf "%s\n" "${problems[@]}"' 2>/dev/null; }
fresh_firmware
fw_problems >"$test_tmp/problems"
! grep -q . "$test_tmp/problems" || fail "a clean firmware passes" "$(cat "$test_tmp/problems")"
echo 0004 >"$test_tmp/fw/next"
run 'problems=(); firmware_clean; printf "%s\n" "${problems[@]}"' 2>/dev/null | grep -q "one-time boot" || fail "a foreign BootNext is refused"
rm "$test_tmp/fw/next"
set_var LoaderEntryDefault x
run 'problems=(); firmware_clean; printf "%s\n" "${problems[@]}"' 2>/dev/null | grep -q "override" || fail "a boot menu override is refused"
pass "the switch refuses a pending one-time boot and boot menu overrides"

# A firmware entry already pointing at systemd-boot's path would be in the
# boot order the moment staging writes the loader, even first while its file
# is missing; so would one ahead of Limine's route starting this ESP's
# fallback. Each is refused, named with the command that removes it.
fresh_firmware
printf '0006 %s \\EFI\\systemd\\systemd-bootx64.efi Stale systemd-boot\n' "$PARTUUID" >>"$test_tmp/fw/entries"
echo 0006,0001,0003 >"$test_tmp/fw/order"
[[ $(fw_problems) == *"Boot0006 starts systemd-boot"*"efibootmgr -b 0006 -B"* ]] || fail "a stale systemd-boot entry first in the order is refused, by name" "$(fw_problems)"
echo 0001,0003,0006 >"$test_tmp/fw/order"
[[ $(fw_problems) == *"Boot0006"* ]] || fail "a systemd-boot entry is refused wherever it is in the order"
fresh_firmware
printf '0007 %s \\EFI\\BOOT\\BOOTX64.EFI Fallback\n' "$PARTUUID" >>"$test_tmp/fw/entries"
echo 0007,0001,0003 >"$test_tmp/fw/order"
# A second route that starts this same Limine (the fallback is Limine's) is
# one more way back to it, not a stale route.
[[ -z $(fw_problems) ]] || fail "a second working Limine route ahead of the first passes" "$(fw_problems)"
printf 'other loader\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
[[ $(fw_problems) != *Boot0007* ]] || fail "an entry ahead of Limine's route starting a fallback that isn't Limine isn't refused: Limine goes first while the switch is pending" "$(fw_problems)"
cp "$test_tmp/esp/EFI/limine/limine_x64.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
echo 0001,0007,0003 >"$test_tmp/fw/order"
[[ -z $(fw_problems) ]] || fail "this ESP's fallback behind Limine's route passes" "$(fw_problems)"
printf '0009 %s DISK Same disk again\n' "$PARTUUID" >>"$test_tmp/fw/entries"
echo 0009,0001,0003 >"$test_tmp/fw/order"
[[ -z $(fw_problems) ]] || fail "a disk-only entry starting this same Limine ahead of the route passes" "$(fw_problems)"
grep -v '^0009 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
printf '0008 other-disk \\EFI\\BOOT\\BOOTX64.EFI Other fallback\n' >>"$test_tmp/fw/entries"
echo 0008,0001,0003 >"$test_tmp/fw/order"
[[ -z $(fw_problems) ]] || fail "another disk's fallback ahead of Limine passes" "$(fw_problems)"
# Windows Boot Manager at the fallback path, which cleanup keeps, isn't a
# stale route ahead of Limine, whether its entry names the file on this ESP's
# partition or by the disk.
fresh_firmware
sed -i 's/^0001 .*/0001 '"$PARTUUID"' FILE:\\EFI\\limine\\limine_x64.efi Limine/' "$test_tmp/fw/entries"
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
cp "$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
reboot
printf '0007 %s FILE:\\EFI\\BOOT\\BOOTX64.EFI Windows fallback\n0009 %s DISK:\\EFI\\BOOT\\BOOTX64.EFI Disk\n' "$PARTUUID" "$PARTUUID" >>"$test_tmp/fw/entries"
echo 0007,0009,0001,0003 >"$test_tmp/fw/order"
echo 0001 >"$test_tmp/fw/current"
[[ -z $(fw_problems) ]] || fail "Windows at the fallback path ahead of Limine isn't refused" "$(fw_problems)"
pass "a firmware entry that would reach systemd-boot or this ESP's fallback ahead of Limine is refused, by name"

# Omarchy Boot never stays ahead of Limine in a boot order the switch puts
# back, whoever made the entry; one it didn't make is kept, last.
new_machine
run 'state_unset loader_entry_created'
echo 0010,0001,0003 >"$test_tmp/fw/order"
run 'state_set boot_order 0010,0001,0003; put_order_back' 2>/dev/null
[[ $(fwfile order) == 0001,0003,0010 ]] || fail "a found Omarchy Boot goes behind Limine even when it was first before" "$(fwfile order)"
grep -q '^0010 ' "$test_tmp/fw/entries" || fail "and stays, since the switch didn't make it"
pass "putting the boot order back places Omarchy Boot behind Limine whoever made it, and deletes only its own"

# Older records (no format=2) aren't translated. They are what the older
# switch wrote: its state keys, its backup layout, and Limine's packages until
# its finish began.
legacy() {
  new_machine
  rm -f "$test_tmp/fw/next"
  echo 0001,0003 >"$test_tmp/fw/order"
  rm -f "$test_tmp/store/state"
  rm -rf "$test_tmp/store/manifests"
  printf 'backend=limine\nboot_order=0001,0003\nlimine_entry=0001\nloader_entry=0010\nloader_entry_created=1\nesp_backed_up=1\ncreated_cmdline=/etc/cmdline.d/resume.conf\nphase=%s\n' "$1" >"$test_tmp/store/state"
}

# Nothing tears an older record down by itself: confirm leaves it, and status,
# Secure Bootloader and the switch say to run revert.
for old in staged trial trial-failed promoted; do
  legacy "$old"
  [[ $old != promoted ]] || echo 0010,0001,0003 >"$test_tmp/fw/order"
  order=$(fwfile order)
  reboot
  confirm
  [[ $(st phase) == "$old" && $(fwfile order) == "$order" && -e $test_tmp/esp/EFI/systemd ]] && grep -q '^0010 ' "$test_tmp/fw/entries" ||
    fail "an older $old record is left for revert" "$(fwfile order) $(cat "$test_tmp/store/state" 2>&1)"
  [[ $(run 'status' 2>/dev/null) == *"earlier Omarchy version didn't finish"*"omarchy-boot-switch revert"* ]] || fail "status says to revert ($old)" "$(run status 2>&1)"
  [[ $(run 'problems=(); machine_fits; printf "%s\n" "${problems[@]}"' 2>/dev/null) == *"omarchy-boot-switch revert"* ]] || fail "the switch's check says to revert ($old)"
done
grep -q 'omarchy-boot-switch --earlier-unfinished' "$ROOT/bin/omarchy-update-secure-bootloader" || fail "Secure Bootloader asks about an earlier switch first"
pass "an older record that didn't finish is left as it is, and status and the switch say to run revert"

# Revert, with no confirm unit, puts Limine back only after its route and the
# ESP verify, and then reads the boot order back before systemd-boot goes.
for old in staged trial promoted; do
  legacy "$old"
  [[ $old != promoted ]] || echo 0010,0001,0003 >"$test_tmp/fw/order"
  reboot
  run 'revert' >/dev/null 2>&1 || fail "revert puts an older $old record back" "$(run revert 2>&1)"
  [[ ! -e $test_tmp/store/state && $(fwfile order) == 0001,0003 && ! -e $test_tmp/esp/EFI/systemd ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" ||
    fail "an older $old record goes back to Limine" "$(fwfile order) $(cat "$test_tmp/store/state" 2>&1)"
  [[ ! -e $test_tmp/etc/cmdline.d/resume.conf ]] || fail "and its command line files go ($old)"
  reboot
  [[ $(fwfile current) == 0001 ]] || fail "and the machine boots Limine ($old)"
done
legacy promoted
echo 0010,0001,0003 >"$test_tmp/fw/order"
reboot
sed -i 's/^default_entry: 2$/default_entry: 1/' "$test_tmp/esp/limine.conf"
! run 'revert' >/dev/null 2>&1 || fail "revert refuses when Limine's route doesn't verify"
[[ $(fwfile order) == 0010,0001,0003 && -e $test_tmp/esp/EFI/systemd && $(st phase) == promoted ]] || fail "and changes nothing"
sed -i 's/^default_entry: 1$/default_entry: 2/' "$test_tmp/esp/limine.conf"
set_var LoaderDevicePartUUID FFFF-0000
! run 'revert' >/dev/null 2>&1 || fail "revert refuses when this boot's loader ran from another ESP"
[[ $(fwfile order) == 0010,0001,0003 && -e $test_tmp/esp/EFI/systemd ]] || fail "and changes nothing there either"
pass "revert puts an older record back to Limine without a confirm unit, only once Limine's route and the ESP verify"

# With no loader saying where it ran from, the firmware's entry for this boot
# has to resolve to the mounted ESP before revert touches anything.
legacy staged
reboot
[[ ! -e $test_tmp/efivars/LoaderDevicePartUUID-$LOADER_GUID ]] || fail "Limine's boot left no LoaderDevicePartUUID"
echo 0003 >"$test_tmp/fw/current"
! run 'revert' >/dev/null 2>&1 || fail "revert refuses when this boot's firmware entry is on another disk"
[[ -e $test_tmp/esp/EFI/systemd && $(st phase) == staged ]] || fail "and changes nothing"
echo 0001 >"$test_tmp/fw/current"
run 'revert' >/dev/null 2>&1 || fail "revert goes ahead when this boot's firmware entry is the ESP's" "$(run revert 2>&1)"
pass "revert with no LoaderDevicePartUUID requires this boot's firmware entry to resolve to the mounted ESP"

# An older finish that already removed Limine's packages finishes, but
# retires only what this machine's own Limine entries name: an image nothing
# of this machine's names and a snapshot Limine never listed stay.
legacy_finish_machine() {
  legacy promoted
  run 'state_set final_step packages'
  printf 'omarchy-boot-systemd\n' >"$test_tmp/fw/pkgs"
  echo omarchy-boot-systemd >"$test_tmp/etc/pacman.d/hooks/90-mkinitcpio-install.hook"
  echo 0010,0001,0003 >"$test_tmp/fw/order"
  printf 'shared\n' >"$test_tmp/esp/EFI/Linux/omarchy_shared.efi"
  mkdir -p "$test_tmp/snapshots/9/snapshot"
}
legacy_finish_machine
reboot
confirm
[[ $(st phase) == active && -z $(st format) && ! -e $test_tmp/esp/limine.conf && ! -e $test_tmp/esp/EFI/limine && ! -e $test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi ]] ||
  fail "an older finish completes" "$(cat "$test_tmp/store/state"; cat "$test_tmp/fw/confirm.log")"
[[ -f $test_tmp/esp/EFI/Linux/omarchy_shared.efi && -d $test_tmp/snapshots/9 && -d $test_tmp/snapshots/7 ]] ||
  fail "only what this machine's Limine entries named goes" "$(ls "$test_tmp/esp/EFI/Linux" "$test_tmp/snapshots")"
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/systemd-bootx64.efi" || fail "the fallback that was Limine becomes systemd-boot"
pass "an older finish whose Limine packages are gone completes, retiring only what this machine's own Limine entries name"

legacy_finish_machine
printf '/Other\nprotocol: efi\npath: boot():/EFI/Linux/omarchy_shared.efi\n' >>"$test_tmp/esp/limine.conf"
reboot
confirm
[[ $(st phase) == promoted && $(st final_step) == snapshot && $(st repair) == *Other* && -f $test_tmp/esp/EFI/limine/limine_x64.efi ]] ||
  fail "an older finish stops while Limine's menu holds another system's entry" "$(cat "$test_tmp/store/state")"
pass "an older finish leaves Limine whole while its menu holds another system's entry"

legacy_finish_machine
echo 0001,0010,0003 >"$test_tmp/fw/order"
reboot
confirm
[[ $(fwfile order) == 0001,0010,0003 && $(st phase) == promoted && -f $test_tmp/esp/limine.conf ]] || fail "an older finish booted on Limine waits, and changes nothing" "$(fwfile order)"
! run 'revert' >/dev/null 2>&1 || fail "revert refuses an older finish whose Limine packages are gone"
pass "an older finish booted on Limine waits without changing the boot order, and can't be reverted"

legacy active
printf 'phase=active\n' >"$test_tmp/store/state"
reboot
confirm
[[ $(cat "$test_tmp/store/state") == "phase=active" ]] || fail "an older finished record is left as it is"
pass "an older finished record is left as it is"

# --- the BootOrder and BootCurrent firmware quirks (#21261) -------------------------

# The untried trial entry sits once at the end of BootOrder, Limine first:
# firmware that ignores BootNext for an entry absent from BootOrder still
# starts the trial. A machine with no boot order before the switch keeps none.
new_machine
[[ $(fwfile order) == 0001,0003,0010 && $(fwfile next) == 0010 ]] || fail "arming appends the trial entry at the end" "$(fwfile order)"
run 'withhold; state_set armed ""; arm_trial' 2>/dev/null
[[ $(fwfile order) == 0001,0003,0010 && $(grep -o 0010 <<<"$(fwfile order)" | wc -l) == 1 ]] || fail "and only once, however often it is armed" "$(fwfile order)"
reboot
[[ $(fwfile current) == 0010 ]] || fail "the firmware starts the trial it only honours BootNext for when it is in BootOrder"
new_machine
run 'state_unset boot_order'
echo 0001,0003 >"$test_tmp/fw/order"
run 'put_order_back' 2>/dev/null
[[ $(fwfile order) == 0001,0003,0010 ]] || fail "an empty original boot order still gets the trial entry, for firmware that needs it there" "$(fwfile order)"
pass "the untried trial entry is appended once at the end of BootOrder with Limine first, whatever the original order was"

# A promoted switch finishes on a new boot proved by the loader's and the
# stub's own variables, even with BootCurrent stuck at 0000; never in the boot
# that promoted, and never without a readable boot ID.
promoted_machine
echo 0000 >"$test_tmp/fw/current"
confirm
[[ $(st phase) == active ]] || fail "a new promoted boot finalizes with a stale BootCurrent" "$(st phase) $(st repair)"
promoted_machine
echo "$(st promote_boot)" >"$test_tmp/fw/boot-id"
echo 0000 >"$test_tmp/fw/current"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) ]] || fail "a repeat confirm in the promoting boot never finalizes"
promoted_machine
: >"$test_tmp/fw/boot-id"
echo 0000 >"$test_tmp/fw/current"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) ]] || fail "an unreadable boot ID refuses to finalize"
pass "a promoted switch finishes on a new boot proved by its loader whatever BootCurrent says, never twice in one boot, never without a boot ID"

# Limine running with a stale BootCurrent can't be told from Limine chained
# from Omarchy Boot: the switch waits rather than rolling back or re-arming.
new_machine
reboot
reboot
echo 0000 >"$test_tmp/fw/current"
limine_vars
[[ $(prove) == unknown ]] || fail "Limine with a stale BootCurrent proves nothing"
pass "Limine behind a stale BootCurrent is unknown, and the switch waits"

# The switch moves only machines that boot from one ESP, and refuses where
# omarchy-boot-partitions can't tell.
new_machine
[[ -z $(run 'partitions_problem') ]] || fail "one ESP is the layout the switch moves"
run 'BOOT=$1/xbootldr; partitions_problem' | grep -q "XBOOTLDR partition is mounted" || fail "an XBOOTLDR layout is refused"
run 'PARTITIONS_ERROR="the boot partitions can'"'"'t be told apart"; partitions_problem' | grep -q "can't be told apart" ||
  fail "a layout omarchy-boot-partitions can't decide is refused, with its reason"
grep -q 'layout=$(partitions_problem)' "$ROOT/bin/omarchy-boot-switch" || fail "preflight asks it first"
pass "the switch refuses an XBOOTLDR layout and one omarchy-boot-partitions can't decide"

# --- review round: races, reservations, firmware identity -------------------------

# While a switch is pending, a transaction waits for whatever holds the
# switch's lock: cleanup may be between its last check and the handoff.
new_machine
exec 7>"$test_tmp/lock"
flock 7
! run 'hold_while_busy' 2>/dev/null || fail "a transaction while the switch holds its lock is refused"
[[ $(run 'hold_while_busy' 2>&1 || true) == *busy* ]] || fail "and says the switch is busy"
run 'OMARCHY_BOOT_HANDOFF=tx1 hold_while_busy' || fail "the switch's own transaction passes"
flock -u 7; exec 7>&-
run 'hold_while_busy' || fail "a transaction passes once the lock is free"
grep -q 'hold_while_busy' <(sed -n '/^hold-pacman)/,/;;/p' "$ROOT/bin/omarchy-boot-switch") || fail "the hold hook asks it"
grep -q -- '-Sw --noconfirm --ask=4' "$ROOT/bin/omarchy-boot-switch" || fail "the download answers the conflict question as the handoff does"
pass "a transaction waits while the switch holds its lock, and the package download answers the conflict question"

# A cut while the reservation was written leaves a pending record that owns
# the zeros it got: the next attempt replaces it, and a rollback removes it.
promoted_machine
reserve=$test_tmp/esp/EFI/Linux/omarchy-$machine-recovery.reserve
head -c 4096 /dev/zero >"$reserve"
run 'state_set recovery_reserve "omarchy-'"$machine"'-recovery.reserve:99999999:pending"'
run 'own_recovery_reserve' || fail "a pending reservation's zeros are the switch's"
printf 'not zeros\n' >"$reserve"
! run 'own_recovery_reserve' || fail "a pending reservation with other bytes isn't"
head -c 4096 /dev/zero >"$reserve"
confirm
[[ $(st phase) == active && ! -e $reserve ]] || fail "the next boot completes past a pending reservation" "$(st phase) $(st repair)"
new_machine
head -c 4096 /dev/zero >"$reserve"
run 'state_set recovery_reserve "omarchy-'"$machine"'-recovery.reserve:99999999:pending"'
run 'revert' >/dev/null 2>&1 || fail "revert runs with a pending reservation"
[[ ! -e $reserve ]] || fail "revert removes a pending reservation"
pass "a reservation cut while it was written is the switch's to replace or remove"

# A staging run cut before the Limine packages were recorded still rolls back,
# on a machine with only some of them; revert fails while anything remains.
new_machine
grep -vx limine-snapper-sync "$test_tmp/fw/pkgs" >"$test_tmp/fw/pkgs.new"; mv "$test_tmp/fw/pkgs.new" "$test_tmp/fw/pkgs"
run 'begin_staging_record; state_unset limine_packages'
rm -rf "$test_tmp/store/manifests"
confirm
[[ ! -d $test_tmp/rollback && ! -e $test_tmp/store/state ]] || fail "a staging rollback doesn't wait on Limine's packages" "$(cat "$test_tmp/fw/confirm.log" | tail -3)"
grep -q 'state_set limine_packages "$(pacman -Qq $LIMINE_PACKAGES' <(sed -n '/^stage() {/,/^}/p' "$ROOT/bin/omarchy-boot-switch") || fail "staging records Limine's packages before anything else"
new_machine
run 'begin_staging_record; sed -i "s/^root_uuid=.*/root_uuid=elsewhere/" "$ROLLBACK/record"'
status=0
run 'revert' >/dev/null 2>&1 || status=$?
((status != 0)) || fail "revert fails while its rollback waits"
pass "a staging rollback never waits on Limine's packages, and revert fails while anything is left"

# Windows first on a same-ESP dual boot: Limine's route goes first while the
# switch is pending, so a hung trial comes back to Limine, not Windows; a
# rollback puts Windows first again.
new_machine
rm -f "$test_tmp/fw/next"
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
printf '0005 %s \\EFI\\Microsoft\\Boot\\bootmgfw.efi Windows Boot Manager\n' "$PARTUUID" >>"$test_tmp/fw/entries"
echo 0005,0001,0003 >"$test_tmp/fw/order"
run 'state_set boot_order 0005,0001,0003; arm_trial' 2>/dev/null
[[ $(fwfile order) == 0001,0005,0003,0010 && $(fwfile next) == 0010 ]] || fail "arming puts Limine's route ahead of Windows" "$(fwfile order)"
reboot
run 'state_set attempt_boot boot-2'
reboot
[[ $(fwfile current) == 0001 ]] || fail "a reset after the trial comes back to Limine"
confirm
[[ ! -e $test_tmp/store/state && $(fwfile order) == 0005,0001,0003 ]] || fail "the rollback puts Windows first again" "$(fwfile order)"
pass "with Windows first, a pending switch puts Limine's route first and a rollback restores the person's order"

# BootCurrent stale on the Limine boot preflight runs in, naming Windows or
# nothing: Limine's route is found by what it starts.
fresh_firmware
printf '0005 %s \\EFI\\Microsoft\\Boot\\bootmgfw.efi Windows Boot Manager\n' "$PARTUUID" >>"$test_tmp/fw/entries"
for stale in 0005 0099; do
  echo "$stale" >"$test_tmp/fw/current"
  [[ $(run 'find_limine_route' 2>/dev/null) == 0001 ]] || fail "Limine's route is found with BootCurrent $stale"
  ! fw_problems | grep -q "route to Limine" || fail "preflight passes with BootCurrent $stale" "$(fw_problems)"
done
pass "preflight finds Limine's route by what it starts when BootCurrent is stale"

# No room for the proved copy: no promotion and nothing left on the ESP; a
# staging copy a cut left is the switch's.
new_machine
reboot
echo 1024 >"$test_tmp/fw/esp-free"
confirm
rm "$test_tmp/fw/esp-free"
[[ $(st phase) == switching && -z $(st proved_file) && $(st repair) == *"no room"* ]] || fail "a proved copy that doesn't fit doesn't promote" "$(st phase) $(st repair)"
! ls "$test_tmp"/esp/EFI/Linux/*proved* >/dev/null 2>&1 || fail "and leaves no copy" "$(ls "$test_tmp/esp/EFI/Linux")"
# A file beside it under a fixed .new name isn't the switch's: promotion and
# its cleanup leave it, and remove only the temporary copy they journaled.
printf 'theirs\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-proved-abc.efi.new"
run 'tmp=$(mktemp "$BOOT/EFI/Linux/.omarchy-boot-switch.XXXXXX"); state_set owned_tmp "$tmp"; remove_proved_copies'
[[ $(cat "$test_tmp/esp/EFI/Linux/omarchy-$machine-proved-abc.efi.new") == theirs && -z $(ls -a "$test_tmp/esp/EFI/Linux" | grep '^\.omarchy-boot-switch') ]] ||
  fail "only the switch's own journaled copy in progress goes" "$(ls -a "$test_tmp/esp/EFI/Linux")"
new_machine
reboot
printf 'theirs\n' >"$test_tmp/esp/EFI/Linux/$(run 'proved_name "$(sha "$BOOT/EFI/Linux/$(state_get gen_entry)")"').new"
confirm
[[ $(st phase) == promoted && $(cat "$test_tmp/esp/EFI/Linux/$(st proved_file).new") == theirs ]] || fail "promotion leaves a .new beside the proved copy alone" "$(ls -a "$test_tmp/esp/EFI/Linux")"
pass "a proved copy that doesn't fit doesn't promote, and nothing but its own journaled copy is ever removed"

# Omarchy Boot's entry has to be active and start its loader before the
# handoff: a disabled one picked from the firmware's menu doesn't qualify.
promoted_machine
echo 0010 >"$test_tmp/fw/inactive"
echo 0010 >"$test_tmp/fw/next"
reboot
[[ $(fwfile current) == 0010 ]] || fail "the firmware's menu starts the disabled entry"
confirm
[[ $(st phase) == promoted && -z $(st cleanup_step) ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" || fail "a disabled Omarchy Boot doesn't start cleanup"
rm -f "$test_tmp/fw/inactive"
pass "cleanup starts only with Omarchy Boot's entry active and starting its loader"

# After the fallback became systemd-boot, a cut, and the firmware dropping
# Omarchy Boot: the boot through the switch's own fallback copy proves itself,
# the entry is created again and put first, and cleanup finishes.
promoted_machine
touch "$test_tmp/fw/verify-fails-after-retire"
confirm
rm "$test_tmp/fw/verify-fails-after-retire"
[[ $(st cleanup_step) == retired ]] && cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/systemd-bootx64.efi" || fail "cleanup stopped after retiring Limine" "$(st cleanup_step)"
grep -v '^0010 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
echo 0001,0003 >"$test_tmp/fw/order"
reboot
[[ $(fwfile current) == 0001 ]] || fail "the firmware starts the fallback"
confirm
num=$(st loader_entry)
[[ $(st phase) == active && $num != 0010 && $(fwfile order | cut -d, -f1) == "$num" ]] && grep -q "^$num .*systemd-bootx64.efi" "$test_tmp/fw/entries" ||
  fail "the entry is created again, first, and cleanup finishes" "$(st phase) $(st repair) $num $(fwfile order)"
pass "a boot through the switch's own fallback copy after a cut recreates Omarchy Boot's entry and finishes"

# The firmware renumbers Limine's entry during the trial: the Limine boot is
# still Limine's by what it starts, and rolls back.
new_machine
reboot
sed -i 's/^0001 /0007 /' "$test_tmp/fw/entries"
echo 0007,0003,0010 >"$test_tmp/fw/order"
run 'state_set attempt_boot boot-2'
reboot
[[ $(fwfile current) == 0007 ]] || fail "the renumbered entry starts Limine"
confirm
[[ ! -e $test_tmp/store/state ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" && [[ $(fwfile order) == 0007,0003 ]] || fail "a renumbered Limine route still rolls back" "$(fwfile order) $(tail -3 "$test_tmp/fw/confirm.log")"
pass "a Limine route the firmware renumbered is found again by what it starts, and the rollback finishes"

# The DGX Spark's Limine boots its kernel directly: refused as not yet
# supported, never as another system's.
shared_dgx=$(shared 'sed -i "s#^  protocol: efi\$#  protocol: linux#" "$test_tmp/esp/limine.conf"')
[[ $shared_dgx == *"DGX Spark"* && $shared_dgx != *"isn't this machine's"* ]] || fail "a direct-kernel Limine of this machine is refused as not yet supported" "$shared_dgx"
pass "the DGX Spark's direct-kernel Limine is refused as not yet supported, not as another system"

# --- review round two ----------------------------------------------------------------

# After a limine upgrade the fallback path keeps an older Limine: still
# Limine's, by its content, so preflight passes and the route verifies.
shared_stale=$(shared 'printf "Limine 11 older\n" >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"')
[[ -z $shared_stale ]] || fail "an older Limine at the fallback path passes" "$shared_stale"
new_machine
run 'state_unset limine_fallback'
printf 'Limine 11 older\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
run 'route_ok' || fail "a disk route through an older Limine fallback verifies"
pass "an older Limine left at the fallback path by a limine upgrade is still Limine's"

# /boot behind systemd's automount: the vfat mount on top is the ESP.
new_machine
touch "$test_tmp/fw/automount"
[[ $(run 'esp_device') == /dev/vda1 && $(run 'esp_partuuid') == "$PARTUUID" ]] || fail "the ESP's device under an automount is the vfat one"
run 'route_ok' || fail "and Limine's route verifies through it"
rm "$test_tmp/fw/automount"
pass "an ESP behind systemd's automount is read from its top mount"

# A package other than Limine's own that needs limine is refused up front.
new_machine
echo foo-tool >"$test_tmp/fw/limine-required"
[[ $(run 'limine_dependent_problems') == *"foo-tool needs the limine package"* ]] || fail "a package needing limine is refused"
echo limine-snapper-sync >"$test_tmp/fw/limine-required"
[[ -z $(run 'limine_dependent_problems') ]] || fail "Limine's own packages needing it pass"
rm "$test_tmp/fw/limine-required"
pass "a package outside Limine's own that needs limine is refused before the switch"

# A limine upgrade before the handoff: the records of Limine's files are
# taken again with its manifest, so the fallback is replaced and the new
# binary retired.
promoted_machine
printf 'Limine 13\n' >"$test_tmp/esp/EFI/limine/limine_x64.efi"
confirm
[[ $(st phase) == active ]] && cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/systemd-bootx64.efi" && [[ ! -e $test_tmp/esp/EFI/limine/limine_x64.efi ]] ||
  fail "an upgraded Limine binary and its fallback are retired" "$(st phase) $(st repair) $(ls "$test_tmp/esp/EFI/limine" 2>&1)"
pass "Limine's file records are taken again before the handoff, so an upgraded Limine is still retired"

# The rollback directory goes in one rename; one left without a record, or
# a removal's leftover, is pruned before anything reads it.
new_machine
run 'remove_store'
rm -f "$test_tmp/store/state"
mkdir -p "$test_tmp/rollback" "$test_tmp/rollback.done"
confirm
[[ ! -e $test_tmp/rollback && ! -e $test_tmp/rollback.done ]] || fail "a recordless rollback directory is pruned"
grep -q 'mv "$ROLLBACK" "$ROLLBACK.done"' "$ROOT/bin/omarchy-boot-switch" || fail "the rollback directory goes in one rename"
pass "a rollback directory without a record, or a removal's leftover, is pruned"

# Housekeeping records tidy before the hold goes.
promoted_machine
confirm
tidy_boot
run 'state_unset tidy; remove_transition_files() { exit 1; }; housekeeping' 2>/dev/null || true
[[ $(st tidy) == 1 ]] || fail "tidy is recorded before the transition files go"
pass "housekeeping records tidy before it takes the hold away"

# While anything about a switch is pending, a transaction waits for the lock
# holder, in staging and while going back too.
for ph in staging reverting; do
  new_machine
  run "state_set phase $ph"
  exec 7>"$test_tmp/lock"; flock 7
  ! run 'hold_while_busy' 2>/dev/null || fail "a transaction waits in $ph"
  flock -u 7; exec 7>&-
done
new_machine
run 'state_unset format phase'
run 'begin_staging_record'
exec 7>"$test_tmp/lock"; flock 7
! run 'hold_while_busy' 2>/dev/null || fail "a transaction waits while a rollback record is there"
flock -u 7; exec 7>&-
# And confirm waits for a pacman that is running before it reads anything.
new_machine
reboot
touch "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
( sleep 2; rm -f "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck" ) &
OMARCHY_BOOT_PACMAN_WAIT=10 confirm
wait
[[ $(st phase) == promoted ]] || fail "confirm waits for the running transaction, then promotes" "$(st phase) $(st repair)"
pass "a transaction waits for the switch's lock in every pending phase, and confirm waits for a running transaction"

# Rollback makes Limine's entry active before Omarchy Boot goes.
new_machine
echo 0001 >"$test_tmp/fw/inactive"
run 'revert' >/dev/null 2>&1 || fail "revert runs with Limine's entry disabled" "$(run revert 2>&1)"
[[ ! -e $test_tmp/store/state ]] && ! grep -qx 0001 "$test_tmp/fw/inactive" && ! grep -q '^0010 ' "$test_tmp/fw/entries" ||
  fail "Limine's entry is active again before Omarchy Boot goes"
rm -f "$test_tmp/fw/inactive"
pass "a rollback makes Limine's entry active before it deletes Omarchy Boot"

# The person's Windows-first order comes back only as the last step: a cut
# before it leaves Omarchy Boot first, and the next boot settles it.
promoted_machine
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
printf '0005 %s \\EFI\\Microsoft\\Boot\\bootmgfw.efi Windows Boot Manager\n' "$PARTUUID" >>"$test_tmp/fw/entries"
run 'state_set boot_order 0005,0001,0003'
echo 0010,0001,0003,0005 >"$test_tmp/fw/order"
confirm
echo 2 >"$test_tmp/fw/refuse-bootorder"
tidy_boot
[[ $(st phase) == active && $(st tidy) == 1 && $(fwfile order | cut -d, -f1) == 0010 && -n $(st boot_order) ]] || fail "a refused final order leaves the finished switch with Omarchy Boot first" "$(st phase) $(fwfile order)"
reboot
confirm
[[ $(fwfile order) == 0005,0010,0001,0003 && -z $(st boot_order) ]] || fail "the next boot settles the person's order" "$(fwfile order)"
pass "the person's own boot order comes back as the last step, after a cut too"

# --- review round three --------------------------------------------------------------

# The lock order is pacman's, then the switch's: confirm waits for a running
# transaction without the switch's lock, so the transaction's own hooks, which
# take it, aren't left waiting on confirm.
new_machine
reboot
touch "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
( OMARCHY_BOOT_PACMAN_WAIT=20 run 'confirm' 2>/dev/null ) &
confirm_pid=$!
sleep 1
if flock -w 3 "$test_tmp/lock" true; then echo hook-ok >"$test_tmp/fw/hook"; else echo hook-timeout >"$test_tmp/fw/hook"; fi
rm -f "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
wait "$confirm_pid"
[[ $(fwfile hook) == hook-ok ]] || fail "a transaction's hook gets the switch's lock while confirm waits for the transaction"
[[ $(st phase) == promoted ]] || fail "and confirm goes on once the transaction is done" "$(st phase)"
pass "confirm waits for a running transaction before it takes the switch's lock, so the transaction's hooks never wait on it"

# Before the handoff the proved kernel's modules are still there and the
# published images match the installed kernels.
promoted_machine
rm -rf "$test_tmp/modules/7.3.6"
confirm
[[ -z $(st cleanup_step) ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" || fail "no handoff once the proved kernel's modules are gone"
promoted_machine
touch "$test_tmp/fw/verify-fails"
confirm
rm "$test_tmp/fw/verify-fails"
[[ -z $(st cleanup_step) ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" || fail "no handoff while the images don't verify"
pass "the handoff waits for the proved kernel's modules and images that verify"

# Long output from bootctl or a Limine menu with many snapshots doesn't make
# a check fail on its own SIGPIPE.
promoted_machine
touch "$test_tmp/fw/bootctl-pad"
confirm
rm "$test_tmp/fw/bootctl-pad"
[[ $(st phase) == active ]] || fail "the recovery entry is found ahead of 64 KB more of bootctl's list" "$(st repair)"
new_machine
for ((i = 0; i < 400; i++)); do printf '     ///%d │ old\n     ////linux-omarchy\n     comment: kernel-id=linux-omarchy\n     protocol: efi\n     path: boot():/%s/limine_history/omarchy_linux-omarchy.efi_sha256_%d#%064d\n     cmdline: root=PARTUUID=x rootflags=subvol=/@/.snapshots/%d/snapshot rw\n' "$((100 + i))" "$mid" "$i" 0 "$((100 + i))"; done >>"$test_tmp/esp/limine.conf"
run 'route_ok' || fail "the route verifies with a Limine menu longer than a pipe holds"
pass "checks read long bootctl and Limine output to the end"

# Limine listing the staged systemd-boot by itself (FIND_BOOTLOADERS=yes) is
# the switch's own loader: no stall, and no refusal after a revert.
promoted_machine
printf '/Linux Boot Manager\nprotocol: efi\npath: boot():/EFI/systemd/systemd-bootx64.efi\n' >>"$test_tmp/esp/limine.conf"
confirm
[[ $(st phase) == active ]] || fail "Limine's entry for the staged systemd-boot doesn't stall cleanup" "$(st repair)"
[[ -z $(shared 'printf "/Linux Boot Manager\nprotocol: efi\npath: boot():/EFI/systemd/systemd-bootx64.efi\n" >>"$test_tmp/esp/limine.conf"') ]] ||
  fail "a leftover entry for systemd-boot after a revert doesn't refuse the next switch"
pass "Limine's own entry for the staged systemd-boot is the switch's loader, not another system"

# Windows at the fallback path, its boot manager serviced since: preflight
# passes, and after the handoff cleanup leaves the fallback alone.
promoted_machine
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"
printf 'Windows Boot Manager 1\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
printf 'Windows Boot Manager 2\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
run 'state_unset limine_fallback fallback_needed'
confirm
[[ $(st phase) == active && $(cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI") == "Windows Boot Manager 1" ]] || fail "a serviced Windows fallback is left alone and cleanup finishes" "$(st phase) $(st repair)"
pass "a Windows fallback that no longer matches its boot manager is left alone, before and after the handoff"

# The firmware drops Omarchy Boot after the handoff, and the next boot is
# Limine's: Omarchy Boot comes back first, and cleanup finishes after a boot
# through it.
promoted_machine
touch "$test_tmp/fw/sync-fails"
confirm
rm "$test_tmp/fw/sync-fails"
[[ $(st cleanup_step) == handoff ]] || fail "the cleanup stopped after the handoff"
grep -v '^0010 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
echo 0001,0003 >"$test_tmp/fw/order"
reboot
[[ $(fwfile current) == 0001 ]] || fail "the firmware starts Limine"
confirm
num=$(st loader_entry)
[[ $(fwfile order | cut -d, -f1) == "$num" && $num != 0010 && $(st phase) == promoted ]] || fail "Omarchy Boot is made again, first" "$(fwfile order) $(st repair)"
reboot
confirm
[[ $(st phase) == active ]] || fail "and the next boot through it finishes" "$(st phase) $(st repair)"
pass "Omarchy Boot dropped after the handoff comes back first from a Limine boot, and cleanup finishes after it proves itself"

# A rollback whose Limine entry can't be made active keeps Omarchy Boot.
new_machine
echo 0001 >"$test_tmp/fw/inactive"
touch "$test_tmp/fw/refuse-activate"
! run 'revert' >/dev/null 2>&1 || fail "revert stops when Limine's entry can't be made active"
grep -q '^0010 ' "$test_tmp/fw/entries" && [[ ,$(fwfile order), == *,0010,* ]] || fail "and Omarchy Boot stays, in the order" "$(fwfile order)"
rm -f "$test_tmp/fw/inactive" "$test_tmp/fw/refuse-activate"
pass "a rollback keeps Omarchy Boot until Limine's entry is active"

# A Limine backup holding another system's entries stays.
promoted_machine
cp "$test_tmp/esp/limine.conf" "$test_tmp/esp/limine.conf.bak"
printf '/Arch\nprotocol: efi\npath: boot():/EFI/arch/grubx64.efi\n' >>"$test_tmp/esp/limine.conf.bak"
cp "$test_tmp/esp/limine.conf" "$test_tmp/esp/limine.conf.old"
confirm
[[ $(st phase) == active && -f $test_tmp/esp/limine.conf.bak && ! -e $test_tmp/esp/limine.conf.old ]] || fail "a mixed backup stays and a pure one goes" "$(ls "$test_tmp/esp")"
pass "Limine's backups are read each by itself: one with another system's entries stays"

# A Limine booting through the fallback path alone, with no entry and no
# BootCurrent: its running fallback is the route, and staging gives it an
# entry of its own before anything is armed.
fresh_firmware
grep -v '^0001 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
echo 0003 >"$test_tmp/fw/order"
rm -f "$test_tmp/fw/current"
! fw_problems | grep -q "route to Limine" || fail "a fallback-only Limine passes preflight" "$(fw_problems)"
run 'establish_limine_route' 2>/dev/null || fail "staging gives Limine an entry"
num=$(st limine_route)
[[ -n $num && $(st limine_route_created) == 1 ]] && grep -q "^$num .*limine" "$test_tmp/fw/entries" || fail "the entry is Limine's, recorded as the switch's" "$num $(cat "$test_tmp/fw/entries")"
run 'route_ok' || fail "and it verifies as the route"
pass "a fallback-only Limine passes preflight, and staging gives it an entry of its own"

# --- review round four ---------------------------------------------------------------

# Promoted, the proved image boots first: every transaction waits for the
# next reboot. And a proved image that no longer matches what is installed
# before the handoff (a kernel update got past) puts Limine first again.
promoted_machine
! run 'hold_pacman' 2>/dev/null || fail "a transaction while promoted waits for the reboot"
rm -rf "$test_tmp/modules/7.3.6"
confirm
[[ $(st phase) == switching && $(fwfile order) == 0001,0003,0010 && -z $(st proved_file) ]] || fail "a proved kernel gone before the handoff demotes" "$(st phase) $(fwfile order)"
pass "a promoted switch holds every transaction, and one whose proved kernel went before the handoff goes back to a trial"

# A first handoff starts only from Limine whole; Limine's mkinitcpio hook has
# to be Limine's at preflight.
promoted_machine
grep -vx limine-snapper-sync "$test_tmp/fw/pkgs" >"$test_tmp/fw/pkgs.new"; mv "$test_tmp/fw/pkgs.new" "$test_tmp/fw/pkgs"
: >"$test_tmp/fw/pacman.log"
confirm
[[ -z $(st cleanup_step) && $(st repair) == *"packages changed"* ]] && ! grep -q 'pacman -U' "$test_tmp/fw/pacman.log" || fail "a first handoff from a partial Limine is refused" "$(st repair)"
# Back behind Limine, nothing held, so the reinstall the reason asks for runs.
[[ $(st phase) == switching && $(fwfile order | cut -d, -f1) == 0001 ]] && run 'hold_pacman' 2>/dev/null || fail "and the switch goes back behind Limine, holding nothing" "$(st phase) $(fwfile order)"
new_machine
echo something-else >"$test_tmp/etc/pacman.d/hooks/90-mkinitcpio-install.hook"
[[ $(run 'mkinitcpio_hook_problem') == *"isn't limine-mkinitcpio-hook's"* ]] || fail "a mkinitcpio hook that isn't Limine's is refused"
pass "the first handoff needs Limine whole, and preflight needs Limine's mkinitcpio hook to be its own"

# Limine changed while the trial was pending (a transaction is allowed then):
# a trial that proves itself isn't promoted, nothing is held, and the trial
# is armed again only once Limine is whole; revert still works meanwhile.
new_machine
grep -vx limine-snapper-sync "$test_tmp/fw/pkgs" >"$test_tmp/fw/pkgs.new"; mv "$test_tmp/fw/pkgs.new" "$test_tmp/fw/pkgs"
reboot
confirm
[[ $(st phase) == switching && -z $(st proved_file) && -z $(st armed) && $(st repair) == *"packages changed"* ]] || fail "a trial over a changed Limine isn't promoted" "$(st phase) $(st repair)"
run 'hold_pacman' 2>/dev/null || fail "and holds nothing"
reboot
[[ $(fwfile current) == 0001 ]] || fail "the next boot is Limine's"
confirm
[[ -f $test_tmp/store/state && $(st phase) == switching && -z $(st armed) ]] || fail "a Limine boot then waits rather than rolling back or arming" "$(st phase) $(st armed)"
echo limine-snapper-sync >>"$test_tmp/fw/pkgs"
reboot
confirm
[[ $(st phase) == switching && $(st armed) == 1 ]] || fail "once Limine is whole, the trial is armed again" "$(st phase) $(st repair)"
pass "a trial that proves itself over a changed Limine isn't promoted, holds nothing, and is armed again once Limine is whole"

# A BootOrder slot naming no entry is left out of every order the switch
# writes, so firmware that refuses it doesn't stop arming or revert.
new_machine
echo 0001,2002,0003,0010 >"$test_tmp/fw/order"
run 'put_order_back' 2>/dev/null || fail "an order with a dangling slot is written without it"
[[ $(fwfile order) == 0001,0003,0010 ]] || fail "the dangling slot goes" "$(fwfile order)"
echo 0001,2002,0003,0010 >"$test_tmp/fw/order"
run 'revert' >/dev/null 2>&1 || fail "revert works past a dangling slot" "$(run revert 2>&1)"
pass "every boot order the switch writes leaves out slots that name no entry"

# The firmware dropped Limine's entry, and Limine boots from the fallback: it
# is Limine's return, and the rollback gives Limine an active entry first.
new_machine
reboot
grep -v '^0001 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
echo 0003,0010 >"$test_tmp/fw/order"
echo boot-limine >"$test_tmp/fw/boot-id"
: >"$test_tmp/fw/current"
limine_vars
set_var LoaderDevicePartUUID "${PARTUUID^^}"
run 'record_attempt' 2>/dev/null
[[ $(prove) == limine ]] || fail "Limine from the fallback, its entry gone, is Limine's return"
confirm
[[ ! -e $test_tmp/store/state ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" && grep -q 'limine_x64.efi Limine' "$test_tmp/fw/entries" ||
  fail "the rollback recreates Limine's entry and removes Omarchy Boot" "$(cat "$test_tmp/fw/entries") / $(fwfile order) / $(tail -3 "$test_tmp/fw/confirm.log")"
pass "a Limine return through the fallback after its entry was dropped rolls back, with Limine given an entry again"

# The same rollback cut between its record of the old route and Limine's new
# entry: the next run takes the route from its record, gives Limine its entry,
# and only then removes Omarchy Boot. A cut that resumes at the entry step
# with Limine's route out of the boot order keeps both loaders.
new_machine
reboot
grep -v '^0001 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
echo 0003,0010 >"$test_tmp/fw/order"
echo boot-limine >"$test_tmp/fw/boot-id"
: >"$test_tmp/fw/current"
limine_vars
set_var LoaderDevicePartUUID "${PARTUUID^^}"
run 'record_attempt' 2>/dev/null
run 'establish_limine_route() { exit 1; }; confirm' 2>/dev/null || true
grep -q '^0010 ' "$test_tmp/fw/entries" || fail "a rollback that couldn't give Limine an entry keeps Omarchy Boot"
# What an older version left at that cut: the route cleared.
run 'state_set limine_route_was "$(state_get limine_route)"; state_unset limine_route'
confirm || true
[[ ! -e $test_tmp/store/state ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" && grep -q 'limine_x64.efi Limine' "$test_tmp/fw/entries" ||
  fail "the resumed rollback recreates Limine's entry before Omarchy Boot goes" "$(cat "$test_tmp/fw/entries") / $(fwfile order) / $(tail -3 "$test_tmp/fw/confirm.log")"
new_machine
reboot
echo boot-limine >"$test_tmp/fw/boot-id"
echo 0001 >"$test_tmp/fw/current"; set_var BootCurrent 0001 "$GLOBAL_GUID"
limine_vars
set_var LoaderDevicePartUUID "${PARTUUID^^}"
run 'record_attempt' 2>/dev/null
run 'put_order_back() { exit 1; }; confirm' 2>/dev/null || true
[[ -f $test_tmp/rollback/record ]] || fail "the rollback is recorded" "$(prove) $(ls "$test_tmp") $(tail -3 "$test_tmp/fw/confirm.log")"
run 'kv_set "$ROLLBACK/record" step entry'
echo 0003,0010 >"$test_tmp/fw/order"
confirm || true
[[ ! -e $test_tmp/store/state && ,$(fwfile order), == *,0001,* ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" ||
  fail "a rollback resumed at the entry step puts Limine's route back in the order before Omarchy Boot goes" "$(fwfile order) $(cat "$test_tmp/fw/entries")"
# The same resume after the firmware reused Limine's slot for something else:
# the slot doesn't pass for Limine's route, and Limine gets an entry again.
new_machine
reboot
echo boot-limine >"$test_tmp/fw/boot-id"
echo 0001 >"$test_tmp/fw/current"; set_var BootCurrent 0001 "$GLOBAL_GUID"
limine_vars
set_var LoaderDevicePartUUID "${PARTUUID^^}"
run 'record_attempt' 2>/dev/null
run 'put_order_back() { exit 1; }; confirm' 2>/dev/null || true
run 'kv_set "$ROLLBACK/record" step entry'
mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"; printf 'Windows Boot Manager\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
sed -i 's/^0001 .*/0001 '"$PARTUUID"' \\EFI\\Microsoft\\Boot\\bootmgfw.efi Windows Boot Manager/' "$test_tmp/fw/entries"
confirm || true
num=$(grep 'limine_x64.efi Limine' "$test_tmp/fw/entries" | cut -d' ' -f1)
[[ ! -e $test_tmp/store/state && -n $num && ,$(fwfile order), == *,$num,* ]] && ! grep -q '^0010 ' "$test_tmp/fw/entries" ||
  fail "a reused slot doesn't pass for Limine's route; Limine gets an entry before Omarchy Boot goes" "$(fwfile order) / $(cat "$test_tmp/fw/entries") / $(tail -3 "$test_tmp/fw/confirm.log")"
pass "an interrupted rollback keeps Limine's old route recorded, repairs it again when resumed, and removes Omarchy Boot only with Limine's verified route in the order"

# A cut after the rollback deleted Omarchy Boot, before it recorded the next
# step: the resume repairs Limine's route without naming the deleted slot, and
# finishes.
new_machine
reboot
echo boot-limine >"$test_tmp/fw/boot-id"
echo 0001 >"$test_tmp/fw/current"; set_var BootCurrent 0001 "$GLOBAL_GUID"
limine_vars
set_var LoaderDevicePartUUID "${PARTUUID^^}"
run 'record_attempt' 2>/dev/null
run 'put_order_back() { exit 1; }; confirm' 2>/dev/null || true
run 'kv_set "$ROLLBACK/record" step entry'
grep -v '^0010 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
echo 0001,0003 >"$test_tmp/fw/order"
confirm || true
[[ ! -e $test_tmp/store/state && ! -e $test_tmp/rollback && $(fwfile order) == 0001,0003 ]] ||
  fail "a rollback resumed after Omarchy Boot was deleted finishes" "$(fwfile order) / $(tail -3 "$test_tmp/fw/confirm.log")"
pass "a rollback resumed after it deleted Omarchy Boot treats it as gone and finishes"

# Rollback records and notices are written whole or not at all: a value that
# can't be read leaves no record.
new_machine
run 'findmnt() { return 1; }; begin_staging_record' >/dev/null 2>&1 || true
[[ ! -e $test_tmp/rollback/record ]] || fail "a staging record whose root can't be read isn't written" "$(cat "$test_tmp/rollback/record")"
! grep -nE '\| *write_(atomically|lines)' "$ROOT/bin/omarchy-boot-switch" || fail "nothing is written at the end of a pipeline"
pass "rollback records and notices are never written from a pipeline"

# The rollback directory is pruned only under the switch's lock: before it,
# another run may be between creating it and committing its record.
new_machine
mkdir -p "$test_tmp/rollback"
touch "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
confirm || true
[[ -d $test_tmp/rollback ]] || fail "confirm without the lock leaves a recordless rollback directory alone"
rm "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
confirm || true
[[ ! -e $test_tmp/rollback ]] || fail "and prunes it once it holds the lock"
pass "the rollback directory is pruned only under the switch's lock"

# The fallback is replaced through a file of the switch's own, created fresh:
# one already beside it under the old fixed name is left alone.
promoted_machine
printf 'somebody else\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI.new"
confirm
[[ $(cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI.new") == "somebody else" ]] && cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" ||
  fail "the fallback is replaced without touching another file" "$(ls "$test_tmp/esp/EFI/BOOT")"
[[ -z $(ls "$test_tmp/esp/EFI/BOOT" | grep omarchy-boot-switch) && -z $(st fallback_tmp) ]] || fail "and its own temporary file is gone"
pass "the fallback is replaced through a fresh temporary file, never a fixed name"

# Limine's command line from v3.4.2's installer: KERNEL_CMDLINE[default]="..."
# in /etc/default/limine, read last, starts over, so drop-ins before it
# (Omarchy's defaults among them) don't reach Limine's command line, and they
# don't reach systemd-boot's either.
lroot=$test_tmp/limine-root
mkdir -p "$lroot/etc/default" "$lroot/etc/limine-entry-tool.d"
printf 'KERNEL_CMDLINE[default]+=" quiet loglevel=0"\n' >"$lroot/etc/limine-entry-tool.d/omarchy-defaults.conf"
printf 'KERNEL_CMDLINE[default]+=" fred=on"\n' >"$lroot/etc/limine-entry-tool.d/fred.conf"
printf 'KERNEL_CMDLINE[default]="root=PARTUUID=x rw"\nKERNEL_CMDLINE[default]+=" quiet splash"\n' >"$lroot/etc/default/limine"
parts=$(OMARCHY_BOOT_LIMINE_ROOT=$lroot run 'limine_cmdline_parts' | cut -f2- | paste -sd' ')
[[ $parts == "root=PARTUUID=x rw  quiet splash" ]] || fail "= in /etc/default/limine starts Limine's command line over" "$parts"
new_machine
OMARCHY_BOOT_LIMINE_ROOT=$lroot run 'limine-entry-tool() { echo "root=PARTUUID=x rw quiet splash"; }; omarchy-boot-sync() { cat "$ETC/kernel/cmdline"; }; convert_cmdline' 2>"$test_tmp/convert.err" ||
  fail "the converted command line matches Limine's" "$(cat "$test_tmp/convert.err")"
[[ $(cat "$test_tmp/etc/kernel/cmdline") == "root=PARTUUID=x rw quiet splash" && ! -e $test_tmp/etc/cmdline.d/fred.conf ]] &&
  ! grep -v '^#' "$test_tmp/etc/cmdline.d/omarchy-defaults.conf" | grep -q . ||
  fail "only what reached Limine's command line is carried over, Omarchy's defaults left out" "$(ls "$test_tmp/etc/cmdline.d"; cat "$test_tmp/etc/kernel/cmdline")"
printf 'KERNEL_CMDLINE[default]+="root=PARTUUID=x rw"\n' >"$lroot/etc/default/limine"
parts=$(OMARCHY_BOOT_LIMINE_ROOT=$lroot run 'limine_cmdline_parts' | cut -f2- | paste -sd' ')
[[ $parts == " fred=on  quiet loglevel=0 root=PARTUUID=x rw" ]] || fail "+= everywhere keeps every part, in Limine's order" "$parts"
pass "Limine's command line is read with its own precedence, = in /etc/default/limine included"

# systemd-boot chain-loaded from Limine's menu writes every value a boot
# through Omarchy Boot would: BootCurrent naming Limine's entry says it wasn't,
# and cleanup waits. A stale BootCurrent naming no entry doesn't stop it.
promoted_machine
echo 0001 >"$test_tmp/fw/current"; set_var BootCurrent 0001 "$GLOBAL_GUID"
confirm || true
[[ -z $(st cleanup_step) ]] && grep -qx limine-mkinitcpio-hook "$test_tmp/fw/pkgs" || fail "a systemd-boot Limine chain-loaded doesn't start cleanup" "$(st cleanup_step)"
promoted_machine
echo 0000 >"$test_tmp/fw/current"; set_var BootCurrent 0000 "$GLOBAL_GUID"
confirm
[[ $(st phase) == active ]] || fail "a stale BootCurrent still finishes" "$(st phase) $(st repair) $(tail -3 "$test_tmp/fw/confirm.log")"
pass "a systemd-boot chain-loaded from Limine's menu doesn't qualify cleanup; a stale BootCurrent does"

# Limine's default_entry by name, and by number over the entries the menu
# shows: a collapsed directory hides its children.
new_machine
conf=$test_tmp/esp/limine.conf
[[ $(run 'limine_default_image "$ESP/limine.conf"' | cut -d' ' -f1) == EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "entry 2 in the expanded menu is the live entry"
sed -i 's|^default_entry: 2$|default_entry: Omarchy/linux-omarchy|' "$conf"
[[ $(run 'limine_default_image "$ESP/limine.conf"' | cut -d' ' -f1) == EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "a default named by its path of titles resolves" "$(run 'limine_default_image "$ESP/limine.conf"' 2>&1)"
run 'route_ok' || fail "and the route verifies"
sed -i 's|^default_entry: .*|default_entry: Omarchy/Snapshots/7 │ old/linux-omarchy|' "$conf"
! run 'limine_default_image "$ESP/limine.conf"' >/dev/null 2>&1 || fail "a default named for a snapshot doesn't verify"
sed -i 's|^default_entry: .*|default_entry: Omarchy/linux-other|' "$conf"
! run 'limine_default_image "$ESP/limine.conf"' >/dev/null 2>&1 || fail "a name no entry has doesn't verify"
sed -i 's|^default_entry: .*|default_entry: 2|; s|^/+Omarchy$|/Omarchy|' "$conf"
[[ $(run 'limine_default_image "$ESP/limine.conf"' | cut -d' ' -f1) == EFI/BOOT/BOOTX64.EFI ]] || fail "entry 2 with Omarchy collapsed is the next visible one" "$(run 'limine_default_image "$ESP/limine.conf"' 2>&1)"
! run 'route_ok' 2>/dev/null || fail "which isn't the live entry, and doesn't verify"
sed -i 's|^default_entry: .*|default_entry: Omarchy/linux-omarchy|' "$conf"
run 'route_ok' || fail "a collapsed directory's entry still resolves by name"
pass "Limine's default entry resolves by name, and by number over the visible menu"

# Without the switch's lock (a transaction still running), confirm writes
# nothing to the state.
promoted_machine
touch "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
before=$(cat "$test_tmp/store/state")
confirm || true
rm "$test_tmp/fw/pacman-running" "$test_tmp/fw/db.lck"
[[ $(cat "$test_tmp/store/state") == "$before" ]] || fail "confirm without the lock leaves the state alone" "$(diff <(echo "$before") "$test_tmp/store/state")"
pass "confirm without the switch's lock writes nothing"

# Staging installs the hold right after its transaction is named, before its
# own package transactions, which name it.
order=$(sed -n '/^stage() {/,/^}/p' "$ROOT/bin/omarchy-boot-switch" | grep -n 'state_set tx\|00-omarchy-boot-switch-hold.hook\|stage_package\|record_limine' | cut -d: -f2- | sed 's/^ *//')
[[ $(head -1 <<<"$order") == *"state_set tx"* && $(sed -n 2p <<<"$order") == *"hold.hook"* && $(tail -1 <<<"$order") == *"OMARCHY_BOOT_HANDOFF="*"stage_package"* ]] ||
  fail "the hold goes in right after the transaction is named, before staging's own transactions" "$order"
pass "staging installs the hold before anything else it does"

# Staging's own install of systemd-ukify runs under the hold it just put in
# place, as pacman run by the switch with its transaction named; omarchy-pkg-add
# (through sudo, which resets the environment) would be held.
new_machine
run 'state_set phase staging; state_set tx tx1; transition_lock
  pacman() { if [[ $1 == -S && $* == *systemd-ukify* ]]; then hold_pacman && hold_while_busy || exit 9; echo "$*" >>"$FW/ukify"; return 0; fi; command pacman "$@"; }
  omarchy-pkg-add() { (unset OMARCHY_BOOT_HANDOFF OMARCHY_BOOT_TRANSITION; pacman -S --noconfirm "$@"); }
  OMARCHY_BOOT_HANDOFF=tx1 stage_package' >/dev/null 2>&1 || fail "the hold doesn't stop staging's own install of systemd-ukify"
grep -q systemd-ukify "$test_tmp/fw/ukify" 2>/dev/null || fail "systemd-ukify is installed"
pass "staging's own install of systemd-ukify passes the hold"

# Staging keeps the staged systemd-boot out of Limine's menu (limine-install
# adds one with FIND_BOOTLOADERS=yes, Omarchy's default); a menu that has one
# anyway qualifies cleanup only when the firmware's BootCurrent names Omarchy
# Boot, since its variables can't tell a chain-load from Limine apart.
stage_body=$(sed -n '/^stage() {/,/^}/p' "$ROOT/bin/omarchy-boot-switch")
[[ $stage_body == *'FIND_BOOTLOADERS=no'*'limine-entry-tool.d/zz-omarchy-boot-switch.conf'* ]] || fail "staging turns off limine-install's search for other loaders"
grep -q 'limine-entry-tool.d/zz-omarchy-boot-switch.conf' <<<"$(sed -n '/^remove_transition_files() {/,/^}/p' "$ROOT/bin/omarchy-boot-switch")" || fail "and the override goes with the transition files"
[[ zz-omarchy-boot-switch.conf > omarchy-defaults.conf ]] || fail "after Omarchy's defaults, which limine-entry-tool reads in order"
promoted_machine
cat >>"$test_tmp/esp/limine.conf" <<'CONF'

/Systemd-boot
comment: Systemd bootloader
protocol: efi
path: boot():/EFI/systemd/systemd-bootx64.efi
CONF
echo 0000 >"$test_tmp/fw/current"; set_var BootCurrent 0000 "$GLOBAL_GUID"
confirm || true
[[ -z $(st cleanup_step) ]] || fail "with Limine's menu offering systemd-boot, a stale BootCurrent doesn't qualify cleanup" "$(st cleanup_step)"
echo 0010 >"$test_tmp/fw/current"; set_var BootCurrent 0010 "$GLOBAL_GUID"
echo boot-again >"$test_tmp/fw/boot-id"
run 'record_attempt' 2>/dev/null
confirm
[[ $(st phase) == active ]] || fail "BootCurrent naming Omarchy Boot does" "$(st phase) $(st repair) $(tail -3 "$test_tmp/fw/confirm.log")"
pass "systemd-boot stays out of Limine's menu during the switch, and a menu offering it needs BootCurrent to name Omarchy Boot"

# The fallback becomes the loader staging wrote and the trial booted, not
# whatever a package update has since put under /usr/lib.
promoted_machine
printf 'systemd-boot, updated\n' >"$test_tmp/systemd-bootx64.efi"
confirm
cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" && ! cmp -s "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" "$test_tmp/systemd-bootx64.efi" ||
  fail "the fallback is the staged loader" "$(cat "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI")"
pass "the fallback is populated from the staged loader that booted"

# A promotion a cut stopped resumes only while what it stood on holds;
# otherwise the trial runs again.
new_machine
reboot
confirm
[[ $(st phase) == promoted ]] || fail "the trial promotes"
run 'state_set phase switching; state_set promoting 1'
printf 'damaged\n' >"$test_tmp/esp/EFI/Linux/$(st proved_file)"
confirm || true
[[ $(st phase) == switching && -z $(st promoting) && -z $(st proved_file) && $(st repair) == *"couldn't be finished"* ]] ||
  fail "a promotion resumed over a damaged proved copy re-arms the trial" "$(st phase) $(st repair)"
pass "a promotion a cut stopped resumes only over an intact proved copy and its entry, else the trial runs again"

# A fallback-only Limine on firmware with neither BootOrder nor BootCurrent.
fresh_firmware
grep -v '^0001 ' "$test_tmp/fw/entries" >"$test_tmp/fw/entries.new"; mv "$test_tmp/fw/entries.new" "$test_tmp/fw/entries"
: >"$test_tmp/fw/order"
rm -f "$test_tmp/fw/current" "$test_tmp/efivars/BootCurrent-$GLOBAL_GUID" "$test_tmp/efivars/BootOrder-$GLOBAL_GUID"
! fw_problems | grep -qE "can't be read|route to Limine" || fail "it passes preflight" "$(fw_problems)"
run 'establish_limine_route' 2>/dev/null && run 'route_ok' || fail "and gets an entry that verifies"
pass "a fallback-only Limine with neither BootOrder nor BootCurrent passes preflight and gets an entry"

# An old systemd-boot entry for a disk that's gone isn't this ESP's.
fresh_firmware
printf '0006 other-disk \\EFI\\systemd\\systemd-bootx64.efi Old disk\n' >>"$test_tmp/fw/entries"
[[ $(fw_problems) != *Boot0006* ]] || fail "a systemd-boot entry for another disk passes" "$(fw_problems)"
pass "only a systemd-boot entry that can reach this ESP is refused"

# A cut inside promotion, after the proved copy and before the boot order:
# the next boot (through Limine) finishes the promotion, not a rollback.
new_machine
reboot
run 'expect trial; state_set promote_boot "$(boot_id)"; keep_proved "$(state_get gen_entry)" "$(state_get gen_digest)" "$(state_get gen_kver)" "$(state_get gen_cmdline)" "$(state_get gen_key)"; state_set promoting 1' 2>/dev/null
reboot
[[ $(fwfile current) == 0001 ]] || fail "the next boot is Limine's"
confirm
[[ $(st phase) == promoted && $(fwfile order | cut -d, -f1) == 0010 && -e $test_tmp/store/state ]] || fail "the promotion is finished, not rolled back" "$(st phase) $(fwfile order)"
pass "a promotion a cut stopped is finished at the next boot rather than rolled back"

# --- unchanged pieces ---------------------------------------------------------------

new_esp() {
  rm -rf "$test_tmp/esp" "$test_tmp/store"
  mkdir -p "$test_tmp/esp/EFI/Linux"
}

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


# A rollback puts back exactly what the switch wrote: a file it created goes
# while it is still what it wrote, one changed since stays, one it replaced
# comes back from its copy, file by file.
new_esp
mkdir -p "$test_tmp/esp/loader/credentials" "$test_tmp/etc/cmdline.d"
printf 'theirs\n' >"$test_tmp/esp/loader/credentials/omarchy-splash.cred"
printf 'mine\n' >"$test_tmp/etc/cmdline.d/person.conf"
run 'printf "ours\n" >"$1/new"
  write_owned "$ESP/EFI/systemd/systemd-bootx64.efi" "$1/new"
  write_owned "$ESP/loader/credentials/omarchy-splash.cred" "$1/new"
  write_owned "$ETC/cmdline.d/created.conf" "$1/new"
  write_owned "$ETC/cmdline.d/person.conf" "$1/new"
  printf "edited\n" >"$ETC/cmdline.d/created.conf"
  restore_owned_files' 2>/dev/null || fail "the rollback restores what it recorded"
[[ ! -e $test_tmp/esp/EFI/systemd ]] || fail "a created loader goes, and its empty directory"
[[ $(<"$test_tmp/esp/loader/credentials/omarchy-splash.cred") == theirs && $(<"$test_tmp/etc/cmdline.d/person.conf") == mine ]] || fail "replaced files come back from their copies"
[[ $(<"$test_tmp/etc/cmdline.d/created.conf") == edited ]] || fail "a created file changed since stays"
pass "a rollback removes what the switch created, restores what it replaced, and keeps what changed since"

# The digest is journaled before the rename: a cut right after it still
# leaves a file the rollback knows, and a cut before it leaves only the
# temporary copy, which goes too.
new_esp
run 'printf "ours\n" >"$1/new"
  mv() { command mv "$@"; [[ ${*: -1} == "$STORE"/* ]] || exit 1; }
  write_owned "$ESP/EFI/systemd/systemd-bootx64.efi" "$1/new"' 2>/dev/null || true
[[ -f $test_tmp/esp/EFI/systemd/systemd-bootx64.efi ]] || fail "the cut came after the rename"
run 'printf "ours\n" >"$1/new"
  mv() { [[ ${*: -1} == "$STORE"/* ]] || exit 1; command mv "$@"; }
  write_owned "$ESP/loader/loader.conf" "$1/new"' 2>/dev/null || true
[[ -n $(ls -a "$test_tmp/esp/loader" | grep '^\.omarchy-boot-switch\.') && ! -e $test_tmp/esp/loader/loader.conf ]] || fail "the cut came before the rename" "$(ls -a "$test_tmp/esp/loader")"
run 'restore_owned_files' 2>/dev/null
[[ ! -e $test_tmp/esp/EFI/systemd && -z $(ls -a "$test_tmp/esp/loader" | grep '^\.omarchy-boot-switch\.') ]] || fail "a rollback after either cut removes what the switch wrote" "$(cd "$test_tmp/esp" && find .)"
pass "a write cut before or after its rename is still recognised and removed by the rollback"

# boot-sync's images go by the digest journaled before each was published;
# one changed since, or named by Limine's menu, stays. Proved copies go by the
# digest in their names.
new_esp
mkdir -p "$test_tmp/store/published"
printf 'published\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-a.efi"
sha256sum "$test_tmp/esp/EFI/Linux/omarchy-$machine-a.efi" | cut -d' ' -f1 >"$test_tmp/store/published/omarchy-$machine-a.efi.sha"
printf 'half\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-b.efi.new"
echo 0000 >"$test_tmp/store/published/omarchy-$machine-b.efi.sha"
printf 'changed since\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-c.efi"
echo 0000 >"$test_tmp/store/published/omarchy-$machine-c.efi.sha"
printf 'proved\n' >"$test_tmp/esp/EFI/Linux/proved.tmp"
d=$(sha256sum "$test_tmp/esp/EFI/Linux/proved.tmp" | cut -d' ' -f1)
mv "$test_tmp/esp/EFI/Linux/proved.tmp" "$test_tmp/esp/EFI/Linux/omarchy-$machine-proved-${d:0:12}.efi"
printf 'not ours\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-proved-000000000000.efi"
run 'restore_owned_files' 2>/dev/null
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$machine-a.efi && ! -e $test_tmp/esp/EFI/Linux/omarchy-$machine-b.efi.new && ! -e $test_tmp/esp/EFI/Linux/omarchy-$machine-proved-${d:0:12}.efi ]] ||
  fail "published images and proved copies that are still the switch's go" "$(ls "$test_tmp/esp/EFI/Linux")"
[[ -f $test_tmp/esp/EFI/Linux/omarchy-$machine-c.efi && -f $test_tmp/esp/EFI/Linux/omarchy-$machine-proved-000000000000.efi ]] ||
  fail "a file whose bytes aren't what was journaled stays" "$(ls "$test_tmp/esp/EFI/Linux")"
pass "a rollback deletes boot-sync's images and the proved copies only by their journaled or named digests"

# A path recorded with no digest journal at all is an intent that never
# reached its write: nothing to undo, and the rollback carries on.
new_esp
mkdir -p "$test_tmp/esp/EFI/systemd"; printf 'not ours\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
run 'record_created "$ESP/EFI/systemd/systemd-bootx64.efi"; rm -f "$STORE/owned-digests"; restore_owned_files' 2>/dev/null ||
  fail "a rollback with no digest journal runs to the end"
[[ -f $test_tmp/esp/EFI/systemd/systemd-bootx64.efi ]] || fail "and leaves a file the switch never wrote"
pass "a path recorded before its digest journal existed is nothing to undo"

# A publication journal names both versions while one replaces the other, so
# a cut on either side of the rename is still recognised.
new_esp
mkdir -p "$test_tmp/store/published"
printf 'old version\n' >"$test_tmp/esp/EFI/Linux/omarchy-$machine-a.efi"
{ printf 'new version\n' | sha256sum | cut -d' ' -f1; sha256sum <"$test_tmp/esp/EFI/Linux/omarchy-$machine-a.efi" | cut -d' ' -f1; } >"$test_tmp/store/published/omarchy-$machine-a.efi.sha"
run 'restore_owned_files' 2>/dev/null
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$machine-a.efi ]] || fail "the version being replaced is recognised"
pass "a rollback recognises either version a publication journal names"

new_esp
run 'boot_entry_for() { echo 0004; }
  efibootmgr() { echo "efibootmgr must not run" >&2; return 1; }
  [[ $(loader_entry) == 0004 ]]
  [[ -z $(state_get loader_entry_created) ]]' || fail "an existing entry is reused without being marked"
pass "a boot entry another installation made isn't marked for deletion"

new_esp
# A created entry takes a number neither an entry nor BootOrder names: a
# stale BootOrder slot (0000 here, with no entry) would otherwise put the
# untried loader first.
run 'created=$1/created
  rm -f "$created"
  boot_entry_for() { cat "$created" 2>/dev/null || true; }
  findmnt() { echo /dev/nvme0n1p1; }
  lsblk() { case $2 in PKNAME) echo nvme0n1 ;; PARTN) echo 1 ;; esac; }
  efibootmgr() {
    if [[ " $* " == *" --create-only "* ]]; then
      while (($#)); do [[ $1 == --bootnum ]] && echo "$2" >"$created"; shift; done
    else
      printf "BootOrder: 0000,0001\nBoot0001* Limine\n"
    fi
  }
  [[ $(loader_entry) == 0002 ]]
  [[ $(state_get loader_entry_creating) == 0002 && $(state_get loader_entry_created) == 1 ]]' || fail "a created entry takes a free number and is marked"
pass "a boot entry the switch creates takes a number no entry or BootOrder slot names, and is marked as its own"

MiB=$((1024 * 1024))
# Measured from what will be written: Limine's 80 MB image of each kernel
# bounds systemd-boot's (plus a profile's few kilobytes), the proved copy is
# the live image, the recovery rebuild one more profile, and boot-sync's
# headroom counts once.
new_machine
echo linux-omarchy >"$test_tmp/modules/7.3.6/pkgbase"
truncate -s 80M "$test_tmp/esp/EFI/Linux/omarchy_linux-omarchy.efi"
loader=$(stat -c %s "$test_tmp/systemd-bootx64.efi")
[[ $(run 'esp_space_needed') == $((loader + 81 * MiB + 81 * MiB + 82 * MiB + 8 * MiB)) ]] || fail "one kernel's peak is its image, the proved copy and the recovery rebuild, with headroom once" "$(run esp_space_needed)"
echo $((256 * MiB)) >"$test_tmp/fw/esp-free"
[[ -z $(run 'esp_space_problem') ]] || fail "one 80 MB kernel fits in 256 MB free" "$(run esp_space_problem)"
echo $((240 * MiB)) >"$test_tmp/fw/esp-free"
[[ -n $(run 'esp_space_problem') ]] || fail "but not in 240 MB"
# Two 80 MB kernels with 280 MB free don't fit.
echo linux-lts >"$test_tmp/modules/7.3.7/pkgbase"
truncate -s 80M "$test_tmp/esp/EFI/Linux/omarchy_linux-lts.efi"
echo $((280 * MiB)) >"$test_tmp/fw/esp-free"
[[ -n $(run 'esp_space_problem') ]] || fail "two 80 MB kernels need more than 280 MB"
rm -f "$test_tmp/fw/esp-free"
pass "the ESP space check counts every image at its fullest point"

# Preflight refuses an ESP that can't hold that peak, naming both numbers and
# the small shared Windows ESP it can't handle yet.
new_machine
echo $((5 * 1024 * 1024)) >"$test_tmp/fw/esp-free"
out=$(run 'esp_space_problem' 2>/dev/null)
[[ $out == *"needs "*" MB free"*"has 5 MB"*XBOOTLDR* ]] || fail "a small ESP is refused with the space needed and free" "$out"
echo $((900 * 1024 * 1024)) >"$test_tmp/fw/esp-free"
[[ -z $(run 'esp_space_problem' 2>/dev/null) ]] || fail "an ESP with room passes"
rm "$test_tmp/fw/esp-free"
pass "preflight refuses an ESP that can't hold the switch at its fullest, saying how much it needs and has"

[[ -z $(run 'cmdline_values "$1/no-such-file"') ]] || fail "a missing Limine config has no command line"
pass "a missing Limine config reads as no command line"

for root_options in subvolid=256,subvol=/@ rw,subvolid=256,subvol=/@,compress=zstd subvol=@,subvolid=256 rw,subvol=/@; do
  entry=$(run 'store_fstab_entry <<<"UUID=x / btrfs '"$root_options"' 0 0"')
  options=$(awk '{ print $4 }' <<<"$entry")
  [[ $(awk '{ print $2 }' <<<"$entry") == /var/lib/omarchy/boot && ,$options, == *,subvol=/@omarchy-boot,* && $options != *subvolid=* ]] ||
    fail "the store's entry selects @omarchy-boot from root options $root_options" "$entry"
done
pass "the boot store's fstab entry selects @omarchy-boot, never the root's subvolid"

# Secure Boot: off or unsupported passes; on, or unreadable, stops the switch.
mkdir -p "$test_tmp/efivars"
sb=$test_tmp/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c
rm -f "$sb"
run 'secure_boot_off' || fail "firmware without Secure Boot passes"
printf '\x06\x00\x00\x00\x00' >"$sb"
run 'secure_boot_off' || fail "Secure Boot off passes"
printf '\x06\x00\x00\x00\x01' >"$sb"
! run 'secure_boot_off' || fail "Secure Boot on stops the switch"
printf '\x06\x00' >"$sb"
! run 'secure_boot_off' || fail "an unreadable Secure Boot state stops the switch"
pass "the switch runs only with Secure Boot off or unsupported"
