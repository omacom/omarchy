#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
if (( EUID == 0 )); then
  skip "running as root, where boot wrappers ignore test fixtures; skipping"
  exit 0
fi
source "$SHELL_TEST_DIR/boot-core.sh"

# omarchy-boot-sync's sync publishes one boot image per installed kernel and a
# profile per snapshot, from the boot store to the ESP. Run whole here, against
# a store, a btrfs top level and an ESP in directories, with ukify stubbed.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/ukify" <<'SH'
#!/bin/bash
for arg; do
  case $arg in
  --output=*) out=${arg#--output=} ;;
  --cmdline=@*) { cat "${arg#--cmdline=@}"; echo; } >>"$UKIFY_LOG.cmdlines" ;;
  esac
done
[[ " $* " != *" --linux="* ]] || echo "$*" >>"$UKIFY_LOG"
printf 'uki\n' >"$out"
SH
cat >"$test_tmp/bin/pacman" <<'SH'
#!/bin/bash
path=${@: -1}
[[ $1 == "--root" && " $* " == *" --dbpath ${2%/}/var/lib/pacman -Qo -- "* && $path == "$2"/usr/lib/modules/*/modules.builtin && -f ${path%modules.builtin}.owned ]]
SH
chmod +x "$test_tmp/bin/ukify" "$test_tmp/bin/pacman"

ns=01234567
file_of() { echo "omarchy-$ns-$1.efi"; }

# An image in the store: name, pkgbase, kernel version.
add_image() {
  mkdir -p "$test_tmp/store/images/$1"
  printf 'k\n' >"$test_tmp/store/images/$1/vmlinuz"
  printf 'i\n' >"$test_tmp/store/images/$1/initramfs.img"
  printf 'PKGBASE=%s\nKVER=%s\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n' "$2" "$3" >"$test_tmp/store/images/$1/manifest"
}

# A kernel installed in a root.
install_kernel() {
  mkdir -p "$1/usr/lib/modules/$3/kernel/fs/btrfs"
  printf 'mod' >"$1/usr/lib/modules/$3/kernel/fs/btrfs/btrfs.ko.zst"
  echo "$2" >"$1/usr/lib/modules/$3/pkgbase"
  printf 'kernel/fs/btrfs/btrfs.ko.zst:\n' >"$1/usr/lib/modules/$3/modules.dep"
  printf 'bin' >"$1/usr/lib/modules/$3/modules.dep.bin"
  touch "$1/usr/lib/modules/$3/modules.builtin" "$1/usr/lib/modules/$3/.owned"
}

# A snapshot of a root, pinned to an image.
add_snapshot() {
  mkdir -p "$1/.snapshots/$2/snapshot"
  echo "$3" >"$1/.snapshots/$2/omarchy-boot-image"
  printf '<snapshot><description>test</description><date>2026-11-01 10:00:00</date></snapshot>\n' >"$1/.snapshots/$2/info.xml"
}

new_machine() {
  rm -rf "$test_tmp/store" "$test_tmp/top" "$test_tmp/esp" "$test_tmp/next" "$test_tmp/ukify.log" "$test_tmp/ukify.log.cmdlines"
  mkdir -p "$test_tmp/store/current" "$test_tmp/esp"
  echo "${ns}89abcdef0123456789abcdef" >"$test_tmp/machine-id"
  : >"$test_tmp/store/state"
  add_image live linux-omarchy 7.2
  ln -s ../images/live "$test_tmp/store/current/linux-omarchy"
  install_kernel "$test_tmp/top/@" linux-omarchy 7.2
}

sync_boot() {
  env PATH="$test_tmp/bin:$PATH" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1 \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    "$@" bash "$ROOT/bin/omarchy-boot-sync" sync >>"$test_tmp/sync.log" 2>"$test_tmp/sync.err" ||
    fail "the sync runs" "$(cat "$test_tmp/sync.log" "$test_tmp/sync.err")"
}

builds() { [[ -f $test_tmp/ukify.log ]] && wc -l <"$test_tmp/ukify.log" || echo 0; }

# A kernel removed while the switch was on trial (no removal hook ran) is
# still the preferred kernel and still has a current image. The sync drops
# both instead of pointing loader.conf at an image it no longer publishes.
new_machine
add_image lts linux-lts 6.6
ln -s ../images/lts "$test_tmp/store/current/linux-lts"
echo preferred=linux-lts >"$test_tmp/store/state"
sync_boot
[[ ! -e $test_tmp/store/current/linux-lts ]] || fail "a kernel that isn't installed loses its current image"
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of live)" && -s $test_tmp/esp/EFI/Linux/$(file_of live) ]] ||
  fail "loader.conf points at a published image of an installed kernel" "$(cat "$test_tmp/esp/loader/loader.conf"; ls "$test_tmp/esp/EFI/Linux")"
[[ ! -d $test_tmp/store/images/lts ]] || fail "the removed kernel's unpinned image goes"
pass "a kernel that is no longer installed leaves the default and the store"

# The live system comes with Tiny Omarchy: the same image and command line
# with omarchy.tiny, never resuming a hibernated desktop, after the system and
# before its snapshots.
new_machine
sed -i 's/^CMDLINE=.*/& resume=UUID=2 resume_offset=9/' "$test_tmp/store/images/live/manifest"
add_snapshot "$test_tmp/top/@" 12 live
sync_boot
order=$(cut -f3 "$test_tmp/store/entries" | cut -c1-12 | tr '\n' '|')
[[ $order == "Omarchy|Tiny Omarchy|Snapshot 12 |" ]] ||
  fail "Tiny Omarchy follows the live system and comes before its snapshots" "$(cat "$test_tmp/store/entries")"
grep -qx "root=UUID=1 rootflags=subvol=@ rw resume_offset=9 noresume omarchy.tiny" "$test_tmp/ukify.log.cmdlines" ||
  fail "Tiny Omarchy boots the live command line with omarchy.tiny" "$(cat "$test_tmp/ukify.log.cmdlines")"
pass "the live system comes with a Tiny Omarchy entry"

new_machine
sync_boot
add_snapshot "$test_tmp/top/@" 12 live
add_image replacement linux-omarchy 7.1
ln -sfn ../images/replacement "$test_tmp/store/current/linux-omarchy"
rm "$test_tmp/top/@/usr/lib/modules/7.2/.owned"
install_kernel "$test_tmp/top/@" linux-omarchy 7.1
sync_boot
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of replacement)" ]] ||
  fail "loader.conf follows the installed kernel, not the snapshot-only image" "$(cat "$test_tmp/esp/loader/loader.conf")"
[[ $(awk '$1 == "omarchy" { print $2 }' "$test_tmp/store/entries") == "$(file_of replacement)" ]] ||
  fail "the replacement image has exactly one live entry" "$(cat "$test_tmp/store/entries")"
pass "a restored running kernel does not keep the loader default on the old image"

# A database that owns no kernel at all can't tell installed from restored, so
# every kernel stays rather than none.
new_machine
rm "$test_tmp/top/@/usr/lib/modules/7.2/.owned"
sync_boot
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of live)" ]] ||
  fail "a root whose database owns no kernel keeps its kernel" "$(cat "$test_tmp/esp/loader/loader.conf")"
pass "a root whose database owns no kernel keeps every kernel"

# A root that shows no kernels is a mount gone wrong: nothing is dropped.
new_machine
rm -rf "$test_tmp/top/@/usr/lib/modules"
sync_boot
[[ -L $test_tmp/store/current/linux-omarchy ]] || fail "a root without kernels drops no current image"
pass "a root that shows no kernels keeps every current image"

# A pending restore of a snapshot on another image: the restored root's entry
# is that image's second profile while the snapshot is listed on it, and its
# first once the snapshot is gone. The journal follows.
new_machine
add_image old linux-omarchy 7.1
add_snapshot "$test_tmp/top/@" 12 old
mkdir -p "$test_tmp/store/restore"
printf 'TX=1\nSTATE=pending\nSOURCE=12\nIMAGE=old\nPREVIOUS_IMAGE=live\nONESHOT=stale\n' >"$test_tmp/store/restore/journal"
sync_boot
[[ $(sed -n 's/^ONESHOT=//p' "$test_tmp/store/restore/journal") == "$(file_of old)@omarchy-restored" ]] ||
  fail "the journal names the restored root's entry" "$(cat "$test_tmp/store/restore/journal" "$test_tmp/store/entries")"
rm -rf "$test_tmp/top/@/.snapshots/12"
sync_boot
[[ $(sed -n 's/^ONESHOT=//p' "$test_tmp/store/restore/journal") == "$(file_of old)" ]] ||
  fail "the journal follows the restored root's entry when the image's profiles change" "$(cat "$test_tmp/store/restore/journal" "$test_tmp/store/entries")"
pass "a pending restore's journal names the restored root's entry as last published"

# A factory reset publishes the root it builds: the old owner's snapshots,
# still in @ while it runs, are not that root's.
new_machine
add_snapshot "$test_tmp/top/@" 5 live
install_kernel "$test_tmp/next" linux-omarchy 7.2
add_snapshot "$test_tmp/next" 3 live
sync_boot OMARCHY_BOOT_LIVE_ROOT="$test_tmp/next"
! grep -q '^snapshot-5' "$test_tmp/store/entries" || fail "the old owner's snapshot gets no entry" "$(cat "$test_tmp/store/entries")"
grep -q '^snapshot-3' "$test_tmp/store/entries" || fail "the new root's snapshot gets its entry" "$(cat "$test_tmp/store/entries")"
pass "a sync for another root lists that root's snapshots, not @'s"

# uki.conf and the device trees it names are inputs of the published image.
new_machine
printf 'tree-1\n' >"$test_tmp/laptop.dtb"
printf '[UKI]\nDeviceTree=%s/laptop.dtb\n' "$test_tmp" >"$test_tmp/uki.conf"
sync_boot
[[ $(builds) == 1 ]] || fail "the first sync builds the image" "$(builds)"
sync_boot
[[ $(builds) == 1 ]] || fail "an unchanged image isn't rebuilt" "$(builds)"
printf 'tree-2\n' >"$test_tmp/laptop.dtb"
sync_boot
[[ $(builds) == 2 ]] || fail "a changed device tree rebuilds the image" "$(builds)"
rm -f "$test_tmp/uki.conf"
pass "a published image is rebuilt when a device tree it carries changes"

# Boot images carry no splash: the firmware hands over straight to the boot
# splash's unlock screen. A splash a store kept from before goes.
new_machine
printf 'BM-old-splash\n' >"$test_tmp/store/splash.bmp"
sync_boot
[[ $(builds) == 1 ]] || fail "the sync builds the image" "$(builds)"
! grep -q -- '--splash' "$test_tmp/ukify.log" || fail "the image is built without a splash" "$(cat "$test_tmp/ukify.log")"
[[ ! -e $test_tmp/store/splash.bmp ]] || fail "an old splash leaves the store"
pass "boot images carry no splash"

new_machine
echo signing=required >"$test_tmp/store/state"
mkdir -p "$test_tmp/store/keys"
touch "$test_tmp/store/keys/db.key" "$test_tmp/store/keys/db.crt"
sync_boot
[[ $(<"$test_tmp/ukify.log") == *" --signtool=systemd-sbsign "* &&
   $(<"$test_tmp/ukify.log") == *" --secureboot-private-key=$test_tmp/store/keys/db.key "* &&
   $(<"$test_tmp/ukify.log") == *" --secureboot-certificate=$test_tmp/store/keys/db.crt "* &&
   $(<"$test_tmp/ukify.log") == *" --no-sign-kernel "* &&
   -s $test_tmp/esp/EFI/Linux/$(file_of live) ]] ||
  fail "required signing requests signing for the UKI, not the embedded kernel" "$(<"$test_tmp/ukify.log")"
pass "required signing requests signing for the UKI, not the embedded kernel"

# A pending restore keeps the live image it replaces: the commit records it
# as "Before restore".
new_machine
add_image restored linux-omarchy 7.1
mkdir -p "$test_tmp/store/restore"
printf 'TX=1\nSTATE=swapped\nIMAGE=restored\nPREVIOUS_IMAGE=live\n' >"$test_tmp/store/restore/journal"
ln -sfn ../images/restored "$test_tmp/store/current/linux-omarchy"
sync_boot
[[ -d $test_tmp/store/images/live ]] || fail "the image a pending restore replaces is kept"
pass "a pending restore keeps the image it replaces"

# A restore staged, then the live image rebuilt before the reboot: the
# maintenance profile moves to the new image, and the firmware's one-shot boot
# follows it.
new_machine
add_image old linux-omarchy 7.1
add_snapshot "$test_tmp/top/@" 12 old
mkdir -p "$test_tmp/store/restore" "$test_tmp/efivars"
printf 'TX=1\nSTATE=pending\nSOURCE=12\nIMAGE=old\nPREVIOUS_IMAGE=live\n' >"$test_tmp/store/restore/journal"
cat >"$test_tmp/bin/bootctl" <<SH
#!/bin/bash
echo "\$*" >>"$test_tmp/bootctl.log"
SH
chmod +x "$test_tmp/bin/bootctl"
oneshot() { { printf '\7\0\0\0'; printf '%s' "$1" | sed 's/./&\x00/g'; } >"$test_tmp/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"; }
oneshot "omarchy-${ns}-old-image.efi@omarchy-restore"
rm -f "$test_tmp/bootctl.log"
sync_boot env OMARCHY_BOOT_EFIVARS="$test_tmp/efivars"
[[ $(<"$test_tmp/bootctl.log") == "set-oneshot $(file_of live)@omarchy-restore" ]] ||
  fail "the one-shot boot follows the maintenance profile" "$(cat "$test_tmp/bootctl.log" 2>/dev/null; cat "$test_tmp/store/entries")"
oneshot "$(file_of live)@omarchy-restore"
rm -f "$test_tmp/bootctl.log"
sync_boot env OMARCHY_BOOT_EFIVARS="$test_tmp/efivars"
[[ ! -e $test_tmp/bootctl.log ]] || fail "a one-shot boot already right is left alone" "$(cat "$test_tmp/bootctl.log")"
oneshot "$(file_of old)@snapshot-12"
sync_boot env OMARCHY_BOOT_EFIVARS="$test_tmp/efivars"
[[ ! -e $test_tmp/bootctl.log ]] || fail "a snapshot boot the user chose stays armed" "$(cat "$test_tmp/bootctl.log")"
rm -f "$test_tmp/bin/bootctl"
pass "a pending restore's maintenance boot follows the rebuilt live image"

# Import must never flush the root filesystem. Publishing flushes only the boot filesystems.
new_machine
cat >"$test_tmp/bin/cp" <<'SH'
#!/bin/bash
echo "cp $*" >>"$OP_LOG"
exec /usr/bin/cp "$@"
SH
cat >"$test_tmp/bin/sync" <<'SH'
#!/bin/bash
echo "sync $*" >>"$OP_LOG"
if [[ $1 == "-f" && ${FAIL_SYNCFS:-} == "1" ]]; then
  echo "simulated writeback failure on $2" >&2
  exit 1
fi
exec /usr/bin/sync "$@"
SH
chmod +x "$test_tmp/bin/cp" "$test_tmp/bin/sync"
printf 'k2\n' >"$test_tmp/vmlinuz"
printf 'i2\n' >"$test_tmp/initramfs.img"
mkdir -p "$test_tmp/root/etc/kernel"
printf 'root=UUID=1 rootflags=subvol=@ rw\n' >"$test_tmp/root/etc/kernel/cmdline"
: >"$test_tmp/op.log"
env PATH="$test_tmp/bin:$PATH" OP_LOG="$test_tmp/op.log" OMARCHY_BOOT_TEST=1 \
  OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
  OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
  OMARCHY_BOOT_CMDLINE_ROOT="$test_tmp/root" OMARCHY_BOOT_CMDLINE_DEFAULTS=/dev/null \
  bash "$ROOT/bin/omarchy-boot-sync" import linux-omarchy 7.2 "$test_tmp/vmlinuz" "$test_tmp/initramfs.img" >>"$test_tmp/sync.log" 2>&1 ||
  fail "import runs" "$(cat "$test_tmp/sync.log")"
grep -qx 'CMDLINE=root=UUID=1 rootflags=subvol=@ rw' "$test_tmp/store/current/linux-omarchy/manifest" ||
  fail "import reads the controlled command line fixture" "$(cat "$test_tmp/store/current/linux-omarchy/manifest")"
! grep -q '^sync -f ' "$test_tmp/op.log" ||
  fail "import does not call whole-filesystem sync -f" "$(cat "$test_tmp/op.log")"
sync_boot env OP_LOG="$test_tmp/op.log"
grep -q '^cp --reflink=auto .*/initramfs\.img$' "$test_tmp/op.log" ||
  fail "import copies initramfs with --reflink=auto" "$(cat "$test_tmp/op.log")"
[[ $(grep '^sync -f ' "$test_tmp/op.log") == "sync -f $test_tmp/esp" ]] ||
  fail "sync flushes only the boot partition" "$(cat "$test_tmp/op.log")"
pass "import uses --reflink=auto and only publishing flushes the boot partition"

mkdir -p "$test_tmp/xbootldr"
: >"$test_tmp/op.log"
sync_boot env OP_LOG="$test_tmp/op.log" OMARCHY_BOOT_XBOOTLDR="$test_tmp/xbootldr"
grep -qxF "sync -f $test_tmp/xbootldr" "$test_tmp/op.log" ||
  fail "sync flushes XBOOTLDR" "$(cat "$test_tmp/op.log")"
grep -qxF "sync -f $test_tmp/esp" "$test_tmp/op.log" ||
  fail "sync flushes the separate ESP" "$(cat "$test_tmp/op.log")"
pass "sync flushes both XBOOTLDR and ESP when separate"

: >"$test_tmp/op.log"
sync_boot env OP_LOG="$test_tmp/op.log" FAIL_SYNCFS=1
grep -qxF "sync $test_tmp/esp" "$test_tmp/op.log" ||
  fail "sync falls back to plain sync when sync -f fails" "$(cat "$test_tmp/op.log")"
grep -qxF "simulated writeback failure on $test_tmp/esp" "$test_tmp/sync.err" ||
  fail "the fallback keeps the filesystem error on stderr" "$(cat "$test_tmp/sync.err")"
pass "sync reports a failed filesystem flush and tries plain sync"
rm -f "$test_tmp/bin/cp"

# --- Secure Boot Type 1 publishing ---
cat >"$test_tmp/bin/sbverify" <<'SH'
#!/bin/bash
target="${@: -1}"
if [[ $1 == "--list" ]]; then
  [[ -f $target ]] || exit 1
  grep -q "SIGNED-BY-OMARCHY-CA" "$target" && echo "signature 1"
  grep -q "RESIGNED-BY-SBCTL" "$target" && echo "signature 2"
  exit 0
fi
[[ -f $target ]] && grep -q "SIGNED-BY-OMARCHY-CA" "$target"
SH
chmod +x "$test_tmp/bin/sbverify"

ca_der=$ROOT/default/boot/omarchy-secure-boot-ca.der
ca_pem=$ROOT/default/boot/omarchy-secure-boot-ca.pem
pinned_sha=b9b3aef73dd1b80336f2ecd768a96d7697decbc1e22e23c6f9311c069c997307
[[ -s $ca_der && -s $ca_pem ]] || fail "Root CA DER and PEM exist"
[[ $(sha256sum "$ca_der" | awk '{print $1}') == "$pinned_sha" ]] ||
  fail "Root CA DER matches pinned fingerprint"
[[ $(openssl x509 -in "$ca_pem" -outform DER | sha256sum | awk '{print $1}') == "$pinned_sha" ]] ||
  fail "Root CA PEM matches pinned fingerprint"
! grep -q "PRIVATE KEY" "$ca_pem" || fail "Root CA PEM contains no private key"
pass "committed public Root CA matches pinned fingerprint and carries no private key"

mark_signed() { printf 'SIGNED-BY-OMARCHY-CA %s\n' "$1" >"$test_tmp/store/images/$1/vmlinuz"; }

new_sb_machine() {
  new_machine
  printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-hw-aarch64"
  chmod +x "$test_tmp/bin/omarchy-hw-aarch64"
  mkdir -p "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/EFI/BOOT" "$test_tmp/esp/loader/entries" \
    "$test_tmp/top/@/etc" "$test_tmp/efivars"
  printf 'NAME="Omarchy"\n' >"$test_tmp/top/@/etc/os-release"
  printf 'phase=active\npreferred=linux-omarchy\n' >"$test_tmp/store/state"
  : >"$test_tmp/uki.conf"
  printf 'SIGNED-BY-OMARCHY-CA systemd-boot\n' >"$test_tmp/loader.efi"
  printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
  printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  mark_signed live
}

run_sb_sync() {
  local subcmd=${1:-sync}
  shift || true
  env PATH="$test_tmp/bin:$ROOT/bin:$PATH" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1 \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    OMARCHY_BOOT_SIGNED_LOADER="$test_tmp/loader.efi" \
    OMARCHY_BOOT_CA_PEM="${TEST_CA_PEM:-$ca_pem}" \
    OMARCHY_BOOT_EFIVARS="$test_tmp/efivars" \
    OMARCHY_BOOT_CMDLINE_ROOT="$test_tmp/top/@" \
    bash "$ROOT/bin/omarchy-boot-sync" "$subcmd" "$@"
}

# Opt-out invariance: secure_boot unset keeps UKI output untouched.
new_sb_machine
OP_LOG="$test_tmp/op.log" run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/$(file_of live) ]] || fail "opt-out wrote UKI"
[[ -z $(ls -A "$test_tmp/esp/loader/entries") ]] || fail "opt-out wrote no Type 1 entries"
! grep -q "lockdown=integrity" "$test_tmp/ukify.log" || fail "opt-out did not inject Secure Boot cmdline switches"
pass "opt-out omarchy-boot-sync keeps existing UKI output untouched"

# Opt-in Type 1 publishing with signed kernel, hardening switches, and signed loader.
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
: >"$test_tmp/op.log"
OP_LOG="$test_tmp/op.log" run_sb_sync sync >/dev/null
grep -qxF "sync -f $test_tmp/esp" "$test_tmp/op.log" ||
  fail "Secure Boot flushes the boot partition" "$(cat "$test_tmp/op.log")"
rm -f "$test_tmp/bin/sync"
sb_conf=$test_tmp/esp/loader/entries/omarchy-$ns-live.conf
[[ -f $sb_conf ]] || fail "Type 1 entry written"
[[ ! -f $test_tmp/esp/EFI/Linux/$(file_of live) ]] || fail "old UKI removed in Secure Boot mode"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz && -f $test_tmp/esp/omarchy-$ns/live/initramfs.img ]] ||
  fail "signed kernel and initramfs published to ESP"
grep -q "^linux   /omarchy-$ns/live/vmlinuz$" "$sb_conf" || fail "entry linux path"
grep -q "^initrd  /omarchy-$ns/live/initramfs.img$" "$sb_conf" || fail "entry initrd path"
for sw in "lockdown=integrity" "iommu.passthrough=0" "intel_iommu=on" "sysctl.kernel.kexec_load_disabled=1"; do
  grep -q "$sw" "$sb_conf" || fail "entry options include $sw"
done
grep -qx "editor no" "$test_tmp/esp/loader/loader.conf" || fail "loader.conf sets editor no"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" || fail "signed loader installed"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" || fail "signed fallback loader updated"
pass "opt-in omarchy-boot-sync publishes Type 1 signed kernel, hardening switches, and signed loader"

# On x86 a Type 1 entry starts the kernel without systemd-stub, so the boot
# splash's colors reach the initramfs as a second initrd, laid out as the stub
# would.
splash_initrd=$test_tmp/esp/loader/credentials/omarchy-colors.cpio
mkdir -p "$test_tmp/esp/loader/credentials"
printf 'accent=#445566\n' >"$test_tmp/esp/loader/credentials/omarchy-splash.cred"
run_sb_sync sync >/dev/null
[[ $(grep '^initrd ' "$sb_conf") == "initrd  /omarchy-$ns/live/initramfs.img"$'\n'"initrd  /loader/credentials/omarchy-colors.cpio" ]] ||
  fail "Type 1 entry loads the splash colors after the initramfs" "$(cat "$sb_conf")"
[[ $(bsdtar -xOf "$splash_initrd" .extra/global_credentials/omarchy-splash.cred) == "accent=#445566" ]] ||
  fail "splash initrd carries the credential where the splash reads it" "$(bsdtar -tvf "$splash_initrd" 2>&1)"
run_sb_sync verify >/dev/null || fail "verify accepts an entry that loads the splash colors"

# systemd-boot refuses an entry whose initrd is missing, so verify reports one,
# and an entry names an archive that can't be packed only when an older one is
# there.
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-boot-splash-initrd"
chmod +x "$test_tmp/bin/omarchy-boot-splash-initrd"
run_sb_sync sync >/dev/null 2>&1 || fail "sync publishes entries when the splash colors can't be packed again"
grep -qx "initrd  /loader/credentials/omarchy-colors.cpio" "$sb_conf" ||
  fail "an entry keeps the splash initrd it has" "$(cat "$sb_conf")"
rm "$splash_initrd"
! run_sb_sync verify >/dev/null 2>&1 || fail "verify rejects an entry whose splash initrd is missing"
run_sb_sync sync >/dev/null 2>&1 || fail "sync publishes entries when the splash colors can't be packed"
[[ $(grep '^initrd ' "$sb_conf") == "initrd  /omarchy-$ns/live/initramfs.img" ]] ||
  fail "an entry names no splash initrd that isn't there" "$(cat "$sb_conf")"
rm "$test_tmp/bin/omarchy-boot-splash-initrd"
pass "Type 1 entries load the boot splash colors as a second initrd, and never name a missing one"

# Kernel upgrade keeps previous signed kernel bootable while its modules remain
# (live or stashed under .omarchy-previous), across same-version rebuilds.
add_image live2 linux-omarchy 7.3
mark_signed live2
ln -sfn ../images/live2 "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3
rm "$test_tmp/top/@/usr/lib/modules/7.2/.owned"
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2.conf ]] || fail "new kernel Type 1 entry written"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live-previous.conf ]] || fail "previous kernel Type 1 entry kept"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] || fail "previous signed kernel kept on ESP"
mkdir -p "$test_tmp/top/@/usr/lib/modules/7.2/build"
printf 'hdr\n' >"$test_tmp/top/@/usr/lib/modules/7.2/build/Makefile"
# Exercise the actual linux-modules-cleanup and systemd-remount-fs drop-in
# commands against the isolated module tree (including a headers-owned build/).
dropin_bin=$test_tmp/dropin-bin
mkdir -p "$dropin_bin"
cat >"$dropin_bin/pacman" <<SH
#!/bin/bash
p=\${@: -1}
[[ \$p == "$test_tmp/top/@/usr/lib/modules/7.2" || \$p == "$test_tmp/top/@/usr/lib/modules/7.2/build" || \$p == "$test_tmp/top/@/usr/lib/modules/7.3"* ]]
SH
chmod +x "$dropin_bin/pacman"
cleanup_cmd=$(sed -n "s|^ExecStart=/bin/bash -ec '\(.*\)'$|\1|p" "$ROOT/etc/systemd/system/linux-modules-cleanup.service.d/10-keep-previous-kernel.conf")
cleanup_cmd=${cleanup_cmd//\$\$/\$}
cleanup_cmd=${cleanup_cmd//%v/7.3}
cleanup_cmd=${cleanup_cmd//\/usr\/lib\/modules/$test_tmp\/top\/@\/usr\/lib\/modules}
cleanup_cmd=${cleanup_cmd//\/var\/lib\/omarchy\/boot/$test_tmp\/store}
PATH="$dropin_bin:$PATH" bash -ec "$cleanup_cmd" || fail "linux-modules-cleanup drop-in failed"
[[ -f $test_tmp/top/@/usr/lib/modules/.omarchy-previous/7.2/kernel/fs/btrfs/btrfs.ko.zst ]] ||
  fail "cleanup drop-in stashed unowned previous kernel modules"
[[ -f $test_tmp/top/@/usr/lib/modules/7.2/build/Makefile && ! -e $test_tmp/top/@/usr/lib/modules/7.2/modules.builtin ]] ||
  fail "cleanup drop-in kept headers-owned build/ while stashing unowned kernel modules"
# Resume cleanup after the kernel directory was removed but pkgbase survived.
prev_modules=$test_tmp/top/@/usr/lib/modules
cp "$prev_modules/.omarchy-previous/7.2/pkgbase" "$prev_modules/7.2/"
PATH="$dropin_bin:$PATH" bash -ec "$cleanup_cmd" || fail "resume cleanup of shared directory"
[[ ! -e $prev_modules/7.2/pkgbase && -f $prev_modules/7.2/build/Makefile ]] || fail "remove downgrade conflicts and preserve headers"
add_image live2b linux-omarchy 7.3
mark_signed live2b
ln -sfn ../images/live2b "$test_tmp/store/current/linux-omarchy"
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live-previous.conf ]] || fail "stashed previous kernel kept across same-version rebuild"
# Simulate booting Omarchy (previous) 7.2 into the headers-only directory:
# systemd-remount-fs drop-in must restore the modules while preserving build/,
# and load zram when zram-generator ran before those modules were restored.
remount_cmd=$(sed -n "s|^ExecStartPost=/bin/bash -ec '\(.*\)'$|\1|p" "$ROOT/etc/systemd/system/systemd-remount-fs.service.d/10-omarchy-previous-modules.conf")
remount_cmd=${remount_cmd//\$\$/\$}
remount_cmd=${remount_cmd//%v/7.2}
remount_cmd=${remount_cmd//\/usr\/lib\/modules/$test_tmp\/top\/@\/usr\/lib\/modules}
mkdir -p "$test_tmp/gen/systemd-zram-setup@zram0.service.d" "$test_tmp/gen/systemd-zram-setup@zram1.service.d" "$test_tmp/sys-block"
remount_cmd=${remount_cmd//\/run\/systemd\/generator/$test_tmp\/gen}
remount_cmd=${remount_cmd//\/sys\/class\/zram-control/$test_tmp\/sys-zram-control}
remount_cmd=${remount_cmd//\/sys\/block/$test_tmp\/sys-block}
cat >"$dropin_bin/modprobe" <<EOF
#!/bin/bash
[[ -s "$test_tmp/top/@/usr/lib/modules/7.2/modules.dep.bin" && -f "$test_tmp/top/@/usr/lib/modules/7.2/kernel/fs/btrfs/btrfs.ko.zst" ]] || exit 1
printf '%s\n' "\$*" >"$test_tmp/modprobe.log"
mkdir -p "$test_tmp/sys-zram-control" "$test_tmp/sys-block/zram0"
: >"$test_tmp/sys-zram-control/hot_add"
EOF
cat >"$dropin_bin/cat" <<EOF
#!/bin/bash
if [[ \$1 == "$test_tmp/sys-zram-control/hot_add" ]]; then
  printf 'hot_add\n' >>"$test_tmp/hot_add.log"
  mkdir -p "$test_tmp/sys-block/zram1"
  printf '1\n'
  exit 0
fi
exec /usr/bin/cat "\$@"
EOF
chmod +x "$dropin_bin/modprobe" "$dropin_bin/cat"
PATH="$dropin_bin:$PATH" bash -ec "$remount_cmd" || fail "systemd-remount-fs drop-in failed"
[[ -f $test_tmp/top/@/usr/lib/modules/7.2/kernel/fs/btrfs/btrfs.ko.zst && -f $test_tmp/top/@/usr/lib/modules/7.2/modules.builtin && -f $test_tmp/top/@/usr/lib/modules/7.2/build/Makefile && ! -e $test_tmp/top/@/usr/lib/modules/.omarchy-previous/7.2 ]] ||
  fail "remount drop-in restored stashed modules into headers-only dir and cleaned up stash"
[[ $(/usr/bin/cat "$test_tmp/modprobe.log" 2>/dev/null) == "-q zram" && -d $test_tmp/sys-block/zram1 && $(/usr/bin/cat "$test_tmp/hot_add.log" 2>/dev/null) == "hot_add" ]] ||
  fail "remount drop-in loads zram and hot-adds secondary devices after restoring previous kernel modules"
rm -rf "$test_tmp/top/@/usr/lib/modules/7.2" "$test_tmp/top/@/usr/lib/modules/.omarchy-previous"
run_sb_sync sync >/dev/null
[[ ! -e $test_tmp/esp/loader/entries/omarchy-$ns-live-previous.conf ]] || fail "previous entry removed when modules are gone"
[[ ! -L $test_tmp/store/previous/linux-omarchy ]] || fail "previous store link released when modules are gone"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2b.conf ]] || fail "live kernel kept when previous modules removed"
pass "kernel upgrade keeps previous signed kernel bootable"

# Unsigned and dual-signed (signature 2) kernels are refused in Secure Boot mode.
add_image badimg linux-omarchy 7.4
ln -sfn ../images/badimg "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.4
rm -rf "$test_tmp/top/@/usr/lib/modules/7.3"
! run_sb_sync sync >/dev/null 2>&1 || fail "unsigned kernel refused when secure_boot=enabled"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2b.conf ]] || fail "previous signed entry kept after refusal"
printf 'SIGNED-BY-OMARCHY-CA\nRESIGNED-BY-SBCTL\n' >"$test_tmp/store/images/badimg/vmlinuz"
! run_sb_sync sync >/dev/null 2>&1 || fail "dual-signed (signature 2) kernel refused when secure_boot=enabled"
pass "omarchy-boot-sync refuses unsigned and dual-signed kernels when secure_boot=enabled"

# Runtime tampered CA certificate is refused against the pinned SHA-256.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
printf 'not-a-valid-ca\n' >"$test_tmp/bad-ca.pem"
! TEST_CA_PEM="$test_tmp/bad-ca.pem" run_sb_sync sync >/dev/null 2>&1 || fail "tampered CA PEM refused at runtime"
pass "omarchy-boot-sync refuses a tampered CA certificate at runtime"

# Snapshots: signed snapshot publishes as Type 1; unsigned snapshot is omitted.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
add_image snap_signed linux-omarchy 7.1
mark_signed snap_signed
add_image snap_unsigned linux-omarchy 7.0
add_snapshot "$test_tmp/top/@" 12 snap_signed
add_snapshot "$test_tmp/top/@" 13 snap_unsigned
run_sb_sync sync >/dev/null
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-snap_signed-snapshot-12.conf ]] || fail "signed snapshot Type 1 entry published"
[[ ! -e $test_tmp/esp/loader/entries/omarchy-$ns-snap_unsigned-snapshot-13.conf ]] || fail "unsigned snapshot omitted"
pass "signed snapshots publish as Type 1 entries and unsigned snapshots are omitted"

# omarchy snapshot boot arms Type 1 snapshot entries from loader/entries/*.conf.
cat >"$test_tmp/bin/sudo" <<'SH'
#!/bin/bash
"$@"
SH
cat >"$test_tmp/bin/bootctl" <<'SH'
#!/bin/bash
echo "$*" >>"$BOOTCTL_LOG"
SH
cat >"$test_tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo "systemd-boot"
SH
cat >"$test_tmp/bin/gum" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$test_tmp/bin/snapper" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$test_tmp/bin/sudo" "$test_tmp/bin/bootctl" "$test_tmp/bin/omarchy-boot-backend" \
  "$test_tmp/bin/gum" "$test_tmp/bin/findmnt" "$test_tmp/bin/snapper"
: >"$test_tmp/bootctl.log"
# Distinct volumes: the entries are on $BOOT, and the ESP holds none of them.
mkdir -p "$test_tmp/other-esp"
printf '#!/bin/bash\nprintf "%%s\\t%%s\\n" "$TEST_OTHER_ESP" "$TEST_ESP"\n' >"$test_tmp/bin/omarchy-boot-partitions"
chmod +x "$test_tmp/bin/omarchy-boot-partitions"
env PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_BOOT_STORE="$test_tmp/store" TEST_ESP="$test_tmp/esp" TEST_OTHER_ESP="$test_tmp/other-esp" \
  BOOTCTL_LOG="$test_tmp/bootctl.log" "$ROOT/bin/omarchy-snapshot" boot 12 >/dev/null ||
  fail "omarchy snapshot boot works with Type 1 entry"
rm -f "$test_tmp/bin/omarchy-boot-partitions"
grep -qx "set-oneshot omarchy-$ns-snap_signed-snapshot-12.conf" "$test_tmp/bootctl.log" ||
  fail "bootctl set-oneshot armed Type 1 snapshot entry"
pass "omarchy snapshot boot arms Type 1 snapshot entries"

# restore-stage refuses a snapshot whose omarchy-boot-sync predates Secure Boot support.
mkdir -p "$test_tmp/top/@/.snapshots/12/snapshot/usr/lib/modules/7.1" \
  "$test_tmp/top/@/.snapshots/12/snapshot/usr/bin"
printf '#!/bin/bash\necho old-sync\n' >"$test_tmp/top/@/.snapshots/12/snapshot/usr/bin/omarchy-boot-sync"
cat >"$test_tmp/bin/lsinitcpio" <<'SH'
#!/bin/bash
echo "hooks/omarchy-restore"
SH
chmod +x "$test_tmp/bin/lsinitcpio"
out=$(run_sb_sync restore-stage 12 2>&1 || true)
[[ $out == *"predates Secure Boot support"* ]] || fail "restore-stage refused pre-Secure-Boot snapshot" "$out"
pass "restore-stage refuses restoring a snapshot that predates Secure Boot support"

# Disabling secure_boot preserves deferred Type 1 entries until default switches.
printf 'phase=active\npreferred=linux-omarchy\n' >"$test_tmp/store/state"
OMARCHY_BOOT_DEFER_DEFAULT=1 run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/$(file_of live) ]] || fail "UKI staged while default deferred"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live.conf ]] || fail "Type 1 entry preserved while default deferred"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] || fail "Type 1 kernel preserved while default deferred"
[[ -f $test_tmp/esp/loader/credentials/omarchy-colors.cpio ]] || fail "splash initrd preserved while a Type 1 entry names it"
oneshot "omarchy-$ns-snap_signed-snapshot-12.conf"
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-snap_signed-snapshot-12.conf ]] ||
  fail "the one-shot Type 1 entry survives disabling secure_boot"
[[ -f $test_tmp/esp/loader/credentials/omarchy-colors.cpio ]] ||
  fail "splash initrd preserved for the one-shot Type 1 entry"
oneshot ""
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/$(file_of live) ]] || fail "UKI restored after disabling secure_boot"
[[ -z $(ls -A "$test_tmp/esp/loader/entries") ]] || fail "Type 1 entries removed after disabling secure_boot"
[[ ! -d $test_tmp/esp/omarchy-$ns ]] || fail "Type 1 kernel directory cleaned up"
[[ ! -e $test_tmp/esp/loader/credentials/omarchy-colors.cpio ]] || fail "splash initrd removed with the last Type 1 entry"
pass "disabling secure_boot preserves deferred Type 1 entries and cleans up after default switches"

# The splash initrd comes out of the 8 MB kept free beside a kernel, so it never
# keeps out one that would fit without it: not when both are new, not when it is
# there already, and not the UKI that replaces the entries.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
mkdir -p "$test_tmp/esp/loader/credentials"
head -c 300000 /dev/urandom >"$test_tmp/esp/loader/credentials/omarchy-splash-picture.cred"
cat >"$test_tmp/bin/df" <<'SH'
#!/bin/bash
used=$(stat -c '%b * %B' "$SPLASH_INITRD" 2>/dev/null) || used=0
printf 'Avail\n%s\n' "$((FREE_WITHOUT_SPLASH - (used)))"
SH
chmod +x "$test_tmp/bin/df"
sync_nearly_full() {
  SPLASH_INITRD=$splash_initrd FREE_WITHOUT_SPLASH=$((8 * 1024 * 1024 + $1)) run_sb_sync sync 2>&1
}
out=$(sync_nearly_full 4096) || fail "a first splash initrd leaves the kernel its room" "$out"
[[ -s $splash_initrd ]] || fail "the splash initrd is packed on a nearly full partition"
add_image live2 linux-omarchy 7.3
mark_signed live2
ln -sfn ../images/live2 "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3
rm -rf "$test_tmp/top/@/usr/lib/modules/7.2"
! out=$(sync_nearly_full 0) || fail "a kernel that doesn't fit without the splash initrd is still refused"
[[ $out == *"keeping the published images"* ]] || fail "the kernel is refused for its space" "$out"
[[ ! -e $test_tmp/esp/omarchy-$ns/live2/vmlinuz ]] || fail "a refused kernel isn't published"
out=$(sync_nearly_full 4096) || fail "a splash initrd already there leaves a new kernel its room" "$out"
[[ -s $test_tmp/esp/omarchy-$ns/live2/initramfs.img ]] || fail "the new kernel is published"
printf 'phase=active\npreferred=linux-omarchy\n' >"$test_tmp/store/state"
! sync_nearly_full 0 >/dev/null || fail "a UKI that doesn't fit without the splash initrd is still refused"
out=$(sync_nearly_full 4096) || fail "the splash initrd leaves a UKI its room when Secure Boot goes" "$out"
[[ -s $test_tmp/esp/EFI/Linux/$(file_of live2) ]] || fail "the UKI is published on a nearly full partition"
rm "$test_tmp/bin/df"
pass "the splash initrd never keeps a kernel that would fit off the boot partition"

# Missing sbverify fails with a clear sbsigntools message.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
cat >"$test_tmp/bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
[[ ${1:-} == sbverify ]] && exit 1
command -v -- "$@" &>/dev/null
SH
chmod +x "$test_tmp/bin/omarchy-cmd-present"
out=$(run_sb_sync sync 2>&1 || true)
rm -f "$test_tmp/bin/omarchy-cmd-present"
[[ $out == *"sbsigntools is required"* ]] || fail "missing sbverify reported clear sbsigntools error" "$out"
pass "missing sbsigntools is reported clearly"

# restore-stage also requires sbverify inside the target snapshot root.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
add_image snap_no_sbv linux-omarchy 7.1
mark_signed snap_no_sbv
add_snapshot "$test_tmp/top/@" 14 snap_no_sbv
mkdir -p "$test_tmp/top/@/.snapshots/14/snapshot/usr/lib/modules/7.1" \
  "$test_tmp/top/@/.snapshots/14/snapshot/usr/bin"
printf '#!/bin/bash\neffective_secure_boot() { :; }\n' >"$test_tmp/top/@/.snapshots/14/snapshot/usr/bin/omarchy-boot-sync"
out=$(run_sb_sync restore-stage 14 2>&1 || true)
[[ $out == *"lacks sbsigntools (sbverify)"* ]] || fail "restore-stage refused snapshot missing sbverify" "$out"
pass "restore-stage refuses restoring a snapshot that lacks sbverify"

# secure-check and secure-enable refuse when a UKI one-shot entry is armed.
new_sb_machine
python3 - "$test_tmp/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f" "omarchy-$ns-live.efi@snapshot-12" <<'PY'
import sys
open(sys.argv[1], "wb").write(b"\x07\x00\x00\x00" + (sys.argv[2] + "\x00").encode("utf-16-le"))
PY
out=$(run_sb_sync secure-check 2>&1 || true)
[[ $out == *"one-shot UKI boot entry"* ]] || fail "secure-check refused armed UKI one-shot" "$out"
rm -f "$test_tmp/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
pass "secure-check refuses when an unsigned UKI one-shot is armed"

# Deferred Type 1 staging publishes Type 1 files without replacing the live ESP loader.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
OMARCHY_BOOT_DEFER_DEFAULT=1 run_sb_sync sync >/dev/null
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-live.conf && -s $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] ||
  fail "deferred staging published Type 1 entry and signed kernel"
grep -qx "systemd-boot stock" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" ||
  fail "deferred staging kept live ESP loader untouched"
grep -qx "systemd-boot stock" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" ||
  fail "deferred staging kept fallback ESP loader untouched"
run_sb_sync sync >/dev/null
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" ||
  fail "non-deferred sync installed signed ESP loader on commit"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" ||
  fail "non-deferred sync installed signed fallback loader on commit"
pass "deferred Type 1 staging preserves both live loaders until commit"

# restore-stage also requires a trusted signed loader in the target snapshot root.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
add_image snap_no_ldr linux-omarchy 7.1
mark_signed snap_no_ldr
add_snapshot "$test_tmp/top/@" 15 snap_no_ldr
mkdir -p "$test_tmp/top/@/.snapshots/15/snapshot/usr/lib/modules/7.1" \
  "$test_tmp/top/@/.snapshots/15/snapshot/usr/bin"
printf '#!/bin/bash\neffective_secure_boot() { :; }\n' >"$test_tmp/top/@/.snapshots/15/snapshot/usr/bin/omarchy-boot-sync"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/top/@/.snapshots/15/snapshot/usr/bin/sbverify"
chmod +x "$test_tmp/top/@/.snapshots/15/snapshot/usr/bin/sbverify"
out=$(run_sb_sync restore-stage 15 2>&1 || true)
[[ $out == *"lacks a trusted signed systemd-boot loader"* ]] || fail "restore-stage refused snapshot missing signed loader" "$out"
pass "restore-stage refuses restoring a snapshot that lacks a trusted signed loader"

# Beside Windows' ESP, too small for them, the images go on the XBOOTLDR
# partition: everything published, checked and cleaned up is there, and the
# ESP gets loader.conf alone.
new_machine
rm -rf "$test_tmp/xbootldr"
mkdir -p "$test_tmp/xbootldr/EFI/Linux" "$test_tmp/esp/EFI/Microsoft/Boot"
printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
printf 'stale\n' >"$test_tmp/xbootldr/EFI/Linux/$(file_of gone)"
sync_boot env OMARCHY_BOOT_XBOOTLDR="$test_tmp/xbootldr"
[[ -s $test_tmp/xbootldr/EFI/Linux/$(file_of live) && ! -e $test_tmp/esp/EFI/Linux ]] ||
  fail "the image is published on the XBOOTLDR partition, not the ESP" "$(find "$test_tmp/esp" "$test_tmp/xbootldr")"
[[ ! -e $test_tmp/xbootldr/EFI/Linux/$(file_of gone) ]] || fail "a stale image leaves the XBOOTLDR partition"
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of live)" && ! -e $test_tmp/xbootldr/loader/loader.conf ]] ||
  fail "loader.conf is on the ESP systemd-boot starts from" "$(find "$test_tmp/esp" "$test_tmp/xbootldr")"
[[ $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == windows ]] || fail "Windows' boot manager is untouched"
pass "beside an XBOOTLDR partition the images go there and loader.conf stays on the ESP"

# While Windows is on the ESP, the menu Omarchy hides shows; a setting the user
# made is never changed, and only the line this set goes back.
new_windows() {
  rm -rf "$test_tmp/esp"
  mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot" "$test_tmp/esp/loader"
  printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
  printf 'timeout 0\neditor no\ndefault omarchy.efi\n' >"$test_tmp/esp/loader/loader.conf"
  echo phase=active >"$test_tmp/store/state"
}
windows() {
  env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" bash "$ROOT/bin/omarchy-boot-sync" windows >>"$test_tmp/sync.log" 2>&1 ||
    fail "windows runs" "$(cat "$test_tmp/sync.log")"
}
conf() { cat "$test_tmp/esp/loader/loader.conf"; }
timeout_mark="# omarchy-boot-sync: the hidden menu shows while Windows is on this ESP"

new_windows
windows
[[ $(conf) == "$timeout_mark"$'\ntimeout 5\neditor no\ndefault omarchy.efi' ]] ||
  fail "Windows raises the hidden menu's timeout in place, its comment on its own line" "$(conf)"
raised=$(conf)
windows
[[ $(conf) == "$raised" ]] || fail "a second boot changes nothing" "$(conf)"
rm -rf "$test_tmp/esp/EFI/Microsoft"
windows
[[ $(conf) == $'timeout 0\neditor no\ndefault omarchy.efi' ]] || fail "Windows gone, loader.conf is as it was" "$(conf)"

new_windows
printf 'timeout 3\ndefault omarchy.efi\n' >"$test_tmp/esp/loader/loader.conf"
windows
[[ $(conf) == $'timeout 3\ndefault omarchy.efi' ]] || fail "a timeout the user set stays" "$(conf)"

# A user's timeout after Omarchy's own is the user's: nothing is raised over
# it, and nothing duplicates or rewrites it when Windows goes.
new_windows
printf 'timeout 0\ndefault omarchy.efi\ntimeout 5\n' >"$test_tmp/esp/loader/loader.conf"
windows
rm -rf "$test_tmp/esp/EFI/Microsoft"
windows
[[ $(conf) == $'timeout 0\ndefault omarchy.efi\ntimeout 5' ]] || fail "a later timeout the user wrote is left exactly as it was" "$(conf)"
new_windows
windows
printf 'timeout 2\n' >>"$test_tmp/esp/loader/loader.conf"
rm -rf "$test_tmp/esp/EFI/Microsoft"
windows
[[ $(conf) == $'timeout 0\neditor no\ndefault omarchy.efi\ntimeout 2' ]] || fail "undoing the raise changes only the line it set" "$(conf)"
new_windows
windows
sed -i 's/^timeout 5$/timeout 7/' "$test_tmp/esp/loader/loader.conf"
windows
rm -rf "$test_tmp/esp/EFI/Microsoft"
windows
[[ $(conf) == $'timeout 7\neditor no\ndefault omarchy.efi' ]] || fail "a raised timeout the user changed is theirs from then on" "$(conf)"

# A loader.conf without its last newline keeps its last line whole.
new_windows
printf 'timeout 0\ndefault omarchy.efi' >"$test_tmp/esp/loader/loader.conf"
windows
[[ $(conf) == "$timeout_mark"$'\ntimeout 5\ndefault omarchy.efi' ]] || fail "a last line without a newline keeps its value" "$(conf)"
rm -rf "$test_tmp/esp/EFI/Microsoft"
windows
[[ $(conf) == $'timeout 0\ndefault omarchy.efi' ]] || fail "and comes back whole" "$(conf)"
pass "Windows on the ESP shows the menu until it is gone, changing only the line it set and never the user's"

# reboot-for-bitlocker is never set automatically: what earlier versions set,
# after either of their comments, goes at the next boot, while Windows is there
# or not, and a line the user wrote stays.
for mark in "# omarchy-boot-sync: BitLocker's Windows starts through the firmware" "# omarchy-boot-sync set for Windows: reboot-for-bitlocker"; do
  new_windows
  printf '%s\nreboot-for-bitlocker yes\n' "$mark" >>"$test_tmp/esp/loader/loader.conf"
  windows
  ! grep -q 'reboot-for-bitlocker\|BitLocker' <(conf) || fail "what Omarchy set for BitLocker goes ($mark)" "$(conf)"
done
new_windows
windows
! grep -q 'reboot-for-bitlocker' <(conf) || fail "nothing sets reboot-for-bitlocker" "$(conf)"
for setting in 'reboot-for-bitlocker yes' 'reboot-for-bitlocker no'; do
  new_windows
  printf '%s\n' "$setting" >>"$test_tmp/esp/loader/loader.conf"
  windows
  rm -rf "$test_tmp/esp/EFI/Microsoft"
  windows
  grep -qx "$setting" <(conf) || fail "the user's $setting stays" "$(conf)"
done
pass "reboot-for-bitlocker is the user's alone: Omarchy's old settings go, theirs stay"

new_windows
echo phase=trial >"$test_tmp/store/state"
windows
[[ $(conf) == $'timeout 0\neditor no\ndefault omarchy.efi' ]] || fail "loader.conf isn't changed before the switch is finished" "$(conf)"
pass "Windows' menu waits for the switch to finish"

# Secure Boot's Type 1 entries beside Windows' ESP go on the XBOOTLDR partition
# with the kernels they name, whose paths are relative to it; the ESP gets the
# signed loader and loader.conf, never a fallback loader, and the UKIs leave
# the XBOOTLDR partition.
new_sb_machine
rm -rf "$test_tmp/xbootldr"
mkdir -p "$test_tmp/xbootldr/EFI/Linux" "$test_tmp/esp/EFI/Microsoft/Boot"
rm -rf "$test_tmp/esp/loader/entries"
printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
# No fallback loader at all, the one case the old guard let through.
rm -f "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
printf 'old\n' >"$test_tmp/xbootldr/EFI/Linux/$(file_of live)"
OMARCHY_BOOT_XBOOTLDR="$test_tmp/xbootldr" run_sb_sync sync >/dev/null || fail "the Type 1 sync runs beside an XBOOTLDR partition"
sb_conf=$test_tmp/xbootldr/loader/entries/omarchy-$ns-live.conf
[[ -f $sb_conf && -f $test_tmp/xbootldr/omarchy-$ns/live/vmlinuz && -f $test_tmp/xbootldr/omarchy-$ns/live/initramfs.img ]] ||
  fail "the Type 1 entry and its kernel go on the XBOOTLDR partition" "$(find "$test_tmp/xbootldr")"
grep -q "^linux   /omarchy-$ns/live/vmlinuz$" "$sb_conf" || fail "the entry names its kernel on its own partition"
[[ -s $test_tmp/xbootldr/loader/credentials/omarchy-colors.cpio && ! -e $test_tmp/esp/loader/credentials/omarchy-colors.cpio ]] &&
  grep -qx "initrd  /loader/credentials/omarchy-colors.cpio" "$sb_conf" || fail "the splash initrd goes on the entry's own partition"
[[ ! -e $test_tmp/esp/loader/entries && ! -e $test_tmp/esp/omarchy-$ns ]] ||
  fail "nothing of the Type 1 entries is on Windows' ESP" "$(find "$test_tmp/esp")"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" || fail "the signed loader goes on the ESP"
grep -qx "default omarchy-$ns-live.conf" "$test_tmp/esp/loader/loader.conf" || fail "loader.conf on the ESP defaults to the Type 1 entry"
[[ ! -e $test_tmp/esp/EFI/BOOT/BOOTX64.EFI && $(<"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi") == windows ]] ||
  fail "no fallback loader goes onto Windows' ESP, and Windows' boot manager is untouched" "$(find "$test_tmp/esp")"
[[ ! -e $test_tmp/xbootldr/EFI/Linux/$(file_of live) ]] || fail "the UKI leaves the XBOOTLDR partition once Type 1 is the default"
OMARCHY_BOOT_XBOOTLDR="$test_tmp/xbootldr" run_sb_sync verify || fail "verify finds the Type 1 entry on the XBOOTLDR partition"
pass "beside an XBOOTLDR partition Type 1 entries and kernels go there and the ESP gets only the signed loader and loader.conf"

# Beside an XBOOTLDR partition the ESP isn't Omarchy's own, Windows' boot
# manager on it or not: the split guard alone keeps the fallback off it.
new_sb_machine
rm -rf "$test_tmp/xbootldr" "$test_tmp/esp/loader/entries"
mkdir -p "$test_tmp/xbootldr/EFI/Linux"
rm -f "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
OMARCHY_BOOT_XBOOTLDR="$test_tmp/xbootldr" run_sb_sync sync >/dev/null || fail "the Type 1 sync runs beside an XBOOTLDR partition without Windows"
[[ ! -e $test_tmp/esp/EFI/BOOT/BOOTX64.EFI && ! -e $test_tmp/esp/EFI/Microsoft ]] ||
  fail "no signed fallback goes onto an ESP beside an XBOOTLDR partition" "$(find "$test_tmp/esp")"
pass "the signed fallback loader never goes onto the ESP beside an XBOOTLDR partition, without Windows on it too"

# Even read as one ESP, an ESP with Windows' boot manager on it never gets the
# signed fallback loader, whether nothing or a systemd-boot is at that path.
for fallback in absent stock; do
  new_sb_machine
  mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot"
  printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
  [[ $fallback == stock ]] || rm -f "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
  printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
  run_sb_sync sync >/dev/null || fail "the Type 1 sync runs on an ESP with Windows on it"
  if [[ $fallback == absent ]]; then
    [[ ! -e $test_tmp/esp/EFI/BOOT/BOOTX64.EFI ]] || fail "no signed fallback appears beside Windows' boot manager"
  else
    grep -qx "systemd-boot stock" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" || fail "the fallback beside Windows' boot manager is left as it was"
  fi
  run_sb_sync verify >/dev/null 2>&1 || fail "verify doesn't ask for a fallback beside Windows' boot manager ($fallback)"
done
pass "the signed fallback loader never goes onto an ESP with Windows' boot manager, however the layout read"

# Named by the installer or a reset, the partitions still have to be the ones
# fstab, the mounts and the partition types say before the sync writes.
run_boot_go_test '^TestCheckESPValidation$' "the sync checks partitions the installer names before writing"

# Secure Boot publishing inserts switches before --, and verify rejects switches after --.
new_sb_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
printf 'PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw lockdown=none -- init-arg lockdown=keep\n' \
  >"$test_tmp/store/images/live/manifest"
run_sb_sync sync >/dev/null
sb_conf=$test_tmp/esp/loader/entries/omarchy-$ns-live.conf
expected_opts="options root=UUID=1 rootflags=subvol=@ rw lockdown=integrity iommu.passthrough=0 intel_iommu=on sysctl.kernel.kexec_load_disabled=1 -- init-arg lockdown=keep"
grep -Fqx "$expected_opts" "$sb_conf" ||
  fail "Type 1 options place Secure Boot switches before --" "$(cat "$sb_conf")"
run_sb_sync verify >/dev/null || fail "verify accepts Secure Boot switches before --"

cat >"$sb_conf" <<CONF
title   Omarchy (7.2)
version 7.2
linux   /omarchy-$ns/live/vmlinuz
initrd  /omarchy-$ns/live/initramfs.img
options root=UUID=1 rw -- lockdown=integrity iommu.passthrough=0 intel_iommu=on sysctl.kernel.kexec_load_disabled=1
CONF
! run_sb_sync verify >/dev/null 2>&1 || fail "verify rejects Secure Boot switches after --"

cat >"$sb_conf" <<CONF
title   Omarchy (7.2)
version 7.2
linux   /omarchy-$ns/live/vmlinuz
initrd  /omarchy-$ns/live/initramfs.img
options root=UUID=1 rw --
options lockdown=integrity iommu.passthrough=0 intel_iommu=on sysctl.kernel.kexec_load_disabled=1
CONF
! run_sb_sync verify >/dev/null 2>&1 || fail "verify rejects switches on a second options line after --"

cat >"$sb_conf" <<CONF
title   Omarchy (7.2)
version 7.2
linux   /omarchy-$ns/live/vmlinuz
initrd  /omarchy-$ns/live/initramfs.img
options root=UUID=1 rw foo--bar lockdown=integrity iommu.passthrough=0 intel_iommu=on sysctl.kernel.kexec_load_disabled=1 --
CONF
run_sb_sync verify >/dev/null || fail "verify ignores -- embedded in a token and trailing --"
pass "Secure Boot sync places switches before -- and verify enforces kernel-side switches"

# aarch64 Secure Boot publishes aa64 loaders, omits intel_iommu=on, and checks
# systemd-bootaa64.efi.signed on snapshot restore-stage.
new_sb_machine
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/omarchy-hw-aarch64"
chmod +x "$test_tmp/bin/omarchy-hw-aarch64"
rm -f "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/systemd/systemd-bootaa64.efi"
printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/BOOT/BOOTAA64.EFI"
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
# The signed kernel brings systemd-stub, which hands over the splash's colors
# itself: no archive is packed, and not even one that is there is named.
mkdir -p "$test_tmp/esp/loader/credentials"
printf 'accent=#445566\n' >"$test_tmp/esp/loader/credentials/omarchy-splash.cred"
run_sb_sync sync >/dev/null
[[ ! -e $test_tmp/esp/loader/credentials/omarchy-colors.cpio ]] || fail "aarch64 packs no splash initrd"
printf 'archive\n' >"$test_tmp/esp/loader/credentials/omarchy-colors.cpio"
run_sb_sync sync >/dev/null
sb_conf=$test_tmp/esp/loader/entries/omarchy-$ns-live.conf
for sw in "lockdown=integrity" "iommu.passthrough=0" "sysctl.kernel.kexec_load_disabled=1"; do
  grep -q "$sw" "$sb_conf" || fail "aarch64 entry options include $sw" "$(cat "$sb_conf")"
done
! grep -q "intel_iommu=on" "$sb_conf" || fail "aarch64 entry omits intel_iommu=on" "$(cat "$sb_conf")"
[[ $(grep '^initrd ' "$sb_conf") == "initrd  /omarchy-$ns/live/initramfs.img" ]] ||
  fail "aarch64 entry names no splash initrd" "$(cat "$sb_conf")"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/systemd/systemd-bootaa64.efi" || fail "aarch64 signed loader installed"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/BOOT/BOOTAA64.EFI" || fail "aarch64 signed fallback loader installed"
[[ ! -e $test_tmp/esp/EFI/systemd/systemd-bootx64.efi ]] || fail "aarch64 sync does not write systemd-bootx64.efi"
run_sb_sync verify >/dev/null || fail "aarch64 Secure Boot verify passes"
add_image snap_aa64 linux-omarchy 7.1
mark_signed snap_aa64
add_snapshot "$test_tmp/top/@" 16 snap_aa64
mkdir -p "$test_tmp/top/@/.snapshots/16/snapshot/usr/lib/modules/7.1" \
  "$test_tmp/top/@/.snapshots/16/snapshot/usr/bin" \
  "$test_tmp/top/@/.snapshots/16/snapshot/usr/lib/systemd/boot/efi"
printf '#!/bin/bash\neffective_secure_boot() { :; }\n' >"$test_tmp/top/@/.snapshots/16/snapshot/usr/bin/omarchy-boot-sync"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/top/@/.snapshots/16/snapshot/usr/bin/sbverify"
chmod +x "$test_tmp/top/@/.snapshots/16/snapshot/usr/bin/sbverify"
printf 'SIGNED-BY-OMARCHY-CA x64 only\n' >"$test_tmp/top/@/.snapshots/16/snapshot/usr/lib/systemd/boot/efi/systemd-bootx64.efi.signed"
out=$(run_sb_sync restore-stage 16 2>&1 || true)
[[ $out == *"lacks a trusted signed systemd-boot loader"* ]] ||
  fail "aarch64 restore-stage requires systemd-bootaa64.efi.signed, not x64" "$out"
rm -f "$test_tmp/bin/omarchy-hw-aarch64"
pass "aarch64 Secure Boot publishes aa64 loaders, omits intel_iommu=on and the splash initrd, and validates aa64 restore loader"

# aarch64 vmlinuz.efi.signed beside raw vmlinuz: UKI mode keeps raw vmlinuz,
# Secure Boot Type 1 verifies and publishes vmlinuz.efi.signed, and x86_64
# ignores any stray vmlinuz.efi.signed.
new_sb_machine
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/omarchy-hw-aarch64"
chmod +x "$test_tmp/bin/omarchy-hw-aarch64"
rm -f "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/systemd/systemd-bootaa64.efi"
printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/BOOT/BOOTAA64.EFI"
mkdir -p "$test_tmp/top/@/etc/kernel"
printf 'root=UUID=1 rw\n' >"$test_tmp/top/@/etc/kernel/cmdline"
printf 'RAW-ARM64-IMAGE\n' >"$test_tmp/raw-vmlinuz"
printf 'SIGNED-BY-OMARCHY-CA SYSTEMD-STUB-AA64\n' >"$test_tmp/signed-vmlinuz"
printf 'initramfs-aa64\n' >"$test_tmp/initramfs-aa64.img"
run_sb_sync import linux-omarchy 7.2 "$test_tmp/raw-vmlinuz" "$test_tmp/initramfs-aa64.img" "$test_tmp/signed-vmlinuz" >/dev/null
aa_img=$(basename "$(readlink "$test_tmp/store/current/linux-omarchy")")
cmp -s "$test_tmp/raw-vmlinuz" "$test_tmp/store/images/$aa_img/vmlinuz" || fail "import preserves raw vmlinuz for UKI mode"
cmp -s "$test_tmp/signed-vmlinuz" "$test_tmp/store/images/$aa_img/vmlinuz.efi.signed" || fail "import stores vmlinuz.efi.signed beside vmlinuz"
: >"$test_tmp/ukify.log"
run_sb_sync sync >/dev/null
grep -q -- "--linux=$test_tmp/store/images/$aa_img/vmlinuz " "$test_tmp/ukify.log" ||
  fail "UKI mode builds from raw vmlinuz, not vmlinuz.efi.signed" "$(cat "$test_tmp/ukify.log")"
run_sb_sync secure-check >/dev/null || fail "aarch64 secure-check validates vmlinuz.efi.signed"
run_sb_sync secure-enable >/dev/null || fail "aarch64 secure-enable switches to Type 1 using vmlinuz.efi.signed"
cmp -s "$test_tmp/signed-vmlinuz" "$test_tmp/esp/omarchy-$ns/$aa_img/vmlinuz" ||
  fail "aarch64 Type 1 publishes vmlinuz.efi.signed to ESP as vmlinuz"
run_sb_sync verify >/dev/null || fail "aarch64 verify compares ESP vmlinuz against stored vmlinuz.efi.signed"
run_sb_sync prefer linux-omarchy >/dev/null || fail "aarch64 prefer validates vmlinuz.efi.signed under Secure Boot"
add_image unsigned_aa64 linux-lts 6.12
ln -s ../images/unsigned_aa64 "$test_tmp/store/current/linux-lts"
install_kernel "$test_tmp/top/@" linux-lts 6.12
! run_sb_sync prefer linux-lts >/dev/null 2>&1 ||
  fail "aarch64 prefer still refuses an unsigned kernel without vmlinuz.efi.signed"
rm -f "$test_tmp/store/current/linux-lts"
rm -rf "$test_tmp/top/@/usr/lib/modules/6.12"
run_sb_sync secure-disable >/dev/null || fail "aarch64 secure-disable cleanly returns to UKI mode"
# x86_64 ignores vmlinuz.efi.signed and refuses unsigned vmlinuz.
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-hw-aarch64"
chmod +x "$test_tmp/bin/omarchy-hw-aarch64"
! run_sb_sync secure-check >/dev/null 2>&1 ||
  fail "x86_64 ignores stray vmlinuz.efi.signed and fails closed on unsigned vmlinuz"
rm -f "$test_tmp/bin/omarchy-hw-aarch64"
pass "aarch64 stores vmlinuz.efi.signed beside raw vmlinuz for Type 1 while UKI keeps raw vmlinuz"

# Tight ESP multi-kernel rebuilds: publish the preferred live image first,
# move loader.conf to it, and reclaim superseded non-default UKIs so peak extra
# space stays at one staging UKI instead of every kernel at once.
cat >"$test_tmp/bin/ukify" <<'SH'
#!/bin/bash
for arg; do
  case $arg in --output=*) out=${arg#--output=} ;; esac
done
[[ " $* " != *" --linux="* ]] || echo "$*" >>"$UKIFY_LOG"
if [[ -n ${UKI_SIZE_BYTES:-} ]]; then
  truncate -s "$UKI_SIZE_BYTES" "$out"
else
  printf 'uki\n' >"$out"
fi
SH
cat >"$test_tmp/bin/df" <<'SH'
#!/bin/bash
target=${@: -1}
if [[ -n ${ESP_CAP_BYTES:-} && $target == "$TEST_ESP" ]]; then
  used=$(find "$TEST_ESP" -type f -exec stat -c %s {} + 2>/dev/null | awk '{ s += $1 } END { print s + 0 }')
  avail=$((ESP_CAP_BYTES - used))
  ((avail < 0)) && avail=0
  printf 'Avail\n%s\n' "$avail"
  exit 0
fi
exec /usr/bin/df "$@"
SH
chmod +x "$test_tmp/bin/ukify" "$test_tmp/bin/df"

sync_tight_esp() {
  env PATH="$test_tmp/bin:$PATH" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1 \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" OMARCHY_BOOT_EFIVARS="$test_tmp/efivars" \
    TEST_ESP="$test_tmp/esp" UKI_SIZE_BYTES="$uki_bytes" ESP_CAP_BYTES="$esp_cap" \
    "$@" bash "$ROOT/bin/omarchy-boot-sync" sync
}

uki_bytes=$((10 * 1024 * 1024))

# Three 10 MB kernels on a 50 MB ESP (30 MB used, 20 MB free — room for one
# 10 MB staging UKI + 8 MB headroom, not three new UKIs at once).
new_machine
mkdir -p "$test_tmp/efivars"
add_image old_b linux-lts 6.12
add_image old_c linux-zen 7.2-zen
ln -s ../images/old_b "$test_tmp/store/current/linux-lts"
ln -s ../images/old_c "$test_tmp/store/current/linux-zen"
install_kernel "$test_tmp/top/@" linux-lts 6.12
install_kernel "$test_tmp/top/@" linux-zen 7.2-zen
esp_cap=$((100 * 1024 * 1024))
sync_tight_esp >/dev/null || fail "initial three-kernel sync runs"

add_image new_a linux-omarchy 7.3
add_image new_b linux-lts 6.13
add_image new_c linux-zen 7.3-zen
ln -sfn ../images/new_a "$test_tmp/store/current/linux-omarchy"
ln -sfn ../images/new_b "$test_tmp/store/current/linux-lts"
ln -sfn ../images/new_c "$test_tmp/store/current/linux-zen"
esp_cap=$((50 * 1024 * 1024))
out=$(sync_tight_esp 2>&1) || fail "three-kernel rebuild fits when ESP has room for one staging UKI" "$out"
[[ -s $test_tmp/esp/EFI/Linux/$(file_of new_a) && -s $test_tmp/esp/EFI/Linux/$(file_of new_b) && -s $test_tmp/esp/EFI/Linux/$(file_of new_c) ]] ||
  fail "all three rebuilt UKIs are published" "$(ls -la "$test_tmp/esp/EFI/Linux")"
[[ ! -e $test_tmp/esp/EFI/Linux/$(file_of live) && ! -e $test_tmp/esp/EFI/Linux/$(file_of old_b) && ! -e $test_tmp/esp/EFI/Linux/$(file_of old_c) ]] ||
  fail "superseded UKIs are removed" "$(ls -la "$test_tmp/esp/EFI/Linux")"
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of new_a)" ]] ||
  fail "loader.conf points to the new preferred live UKI" "$(cat "$test_tmp/esp/loader/loader.conf")"
pass "multi-kernel rebuild succeeds on an ESP with room for one staging UKI"

# Self-healing when orphaned UKIs from an interrupted sync already pushed free
# space below one UKI + headroom: obsolete non-default UKIs are reclaimed first.
truncate -s "$uki_bytes" "$test_tmp/esp/EFI/Linux/$(file_of orphan1)"
truncate -s "$uki_bytes" "$test_tmp/esp/EFI/Linux/$(file_of orphan2)"
add_image v2_a linux-omarchy 7.4
add_image v2_b linux-lts 6.14
add_image v2_c linux-zen 7.4
ln -sfn ../images/v2_a "$test_tmp/store/current/linux-omarchy"
ln -sfn ../images/v2_b "$test_tmp/store/current/linux-lts"
ln -sfn ../images/v2_c "$test_tmp/store/current/linux-zen"
esp_cap=$((60 * 1024 * 1024))
out=$(sync_tight_esp 2>&1) || fail "sync recovers when orphaned UKIs leave less than one UKI free" "$out"
[[ -s $test_tmp/esp/EFI/Linux/$(file_of v2_a) && -s $test_tmp/esp/EFI/Linux/$(file_of v2_b) && -s $test_tmp/esp/EFI/Linux/$(file_of v2_c) &&
  ! -e $test_tmp/esp/EFI/Linux/$(file_of orphan1) && ! -e $test_tmp/esp/EFI/Linux/$(file_of orphan2) ]] ||
  fail "orphaned UKIs are reclaimed and all new UKIs are published" "$(ls -la "$test_tmp/esp/EFI/Linux")"
pass "sync reclaims orphaned UKIs when free space starts below one UKI"

# Genuine ENOSPC: when reclaiming cannot free enough space, active default,
# armed one-shot, and even obsolete UKIs are left untouched.
new_machine
mkdir -p "$test_tmp/efivars"
esp_cap=$((100 * 1024 * 1024))
sync_tight_esp >/dev/null || fail "initial single-kernel sync runs"
truncate -s "$uki_bytes" "$test_tmp/esp/EFI/Linux/$(file_of shot)"
truncate -s $((4 * 1024 * 1024)) "$test_tmp/esp/EFI/Linux/$(file_of small_stale)"
python3 - "$test_tmp/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f" "$(file_of shot)" <<'PY'
import sys
open(sys.argv[1], "wb").write(b"\x07\x00\x00\x00" + (sys.argv[2] + "\x00").encode("utf-16-le"))
PY
add_image too_big linux-omarchy 7.3
ln -sfn ../images/too_big "$test_tmp/store/current/linux-omarchy"
esp_cap=$((35 * 1024 * 1024))
out=$(sync_tight_esp 2>&1 || true)
[[ $out == *"keeping the published images"* ]] || fail "genuine ENOSPC refuses and reports keeping published images" "$out"
[[ -s $test_tmp/esp/EFI/Linux/$(file_of live) && -s $test_tmp/esp/EFI/Linux/$(file_of shot) && -s $test_tmp/esp/EFI/Linux/$(file_of small_stale) ]] ||
  fail "genuine ENOSPC keeps active default, one-shot, and unreclaimable stale UKIs intact" "$(ls -la "$test_tmp/esp/EFI/Linux")"
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of live)" ]] ||
  fail "genuine ENOSPC keeps loader.conf default unchanged" "$(cat "$test_tmp/esp/loader/loader.conf")"
rm -f "$test_tmp/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
pass "genuine ENOSPC preserves active default, one-shot, and existing published UKIs"

# Deferred default (factory reset / mode staging) keeps the active loader.conf
# default UKI on disk instead of removing it before loader.conf moves.
new_machine
esp_cap=$((100 * 1024 * 1024))
sync_tight_esp >/dev/null || fail "initial sync before deferred sync runs"
add_image deferred_next linux-omarchy 7.3
ln -sfn ../images/deferred_next "$test_tmp/store/current/linux-omarchy"
sync_tight_esp env OMARCHY_BOOT_DEFER_DEFAULT=1 >/dev/null || fail "deferred sync runs"
[[ -s $test_tmp/esp/EFI/Linux/$(file_of live) && -s $test_tmp/esp/EFI/Linux/$(file_of deferred_next) ]] ||
  fail "deferred sync keeps the active loader.conf default UKI alongside the staged one" "$(ls -la "$test_tmp/esp/EFI/Linux")"
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $(file_of live)" && $(<"$test_tmp/store/pending-default") == "$(file_of deferred_next)" ]] ||
  fail "deferred sync leaves loader.conf alone and records pending-default" "$(cat "$test_tmp/esp/loader/loader.conf"; cat "$test_tmp/store/pending-default")"
pass "deferred sync keeps the active loader.conf default UKI on disk"

# An unfinished switch keeps its recorded recovery_snapshot published even when
# MAX_SNAPSHOTS newer pinned snapshots exist; once active, MAX_SNAPSHOTS applies.
new_machine
printf 'phase=promoted\nrecovery_snapshot=1\n' >"$test_tmp/store/state"
for n in 1 2 3 4 5 6 7; do
  add_snapshot "$test_tmp/top/@" "$n" live
done
esp_cap=$((100 * 1024 * 1024))
sync_tight_esp >/dev/null || fail "sync runs with recovery_snapshot older than MAX_SNAPSHOTS"
grep -q '^snapshot-1	' "$test_tmp/store/entries" ||
  fail "recovery_snapshot stays published while phase is not active" "$(cat "$test_tmp/store/entries")"
printf 'phase=active\nrecovery_snapshot=1\n' >"$test_tmp/store/state"
sync_tight_esp >/dev/null || fail "sync runs once switch is active"
! grep -q '^snapshot-1	' "$test_tmp/store/entries" ||
  fail "once active, snapshot publishing returns to MAX_SNAPSHOTS" "$(cat "$test_tmp/store/entries")"
pass "unfinished switch keeps recovery_snapshot published past MAX_SNAPSHOTS until active"
