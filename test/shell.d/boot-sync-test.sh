#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-sync's sync publishes one boot image per installed kernel and a
# profile per snapshot, from the boot store to the ESP. Run whole here, against
# a store, a btrfs top level and an ESP in directories, with ukify stubbed.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/ukify" <<'SH'
#!/bin/bash
for arg; do
  case $arg in --output=*) out=${arg#--output=} ;; esac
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
  mkdir -p "$1/usr/lib/modules/$3"
  echo "$2" >"$1/usr/lib/modules/$3/pkgbase"
  touch "$1/usr/lib/modules/$3/.owned"
}

# A snapshot of a root, pinned to an image.
add_snapshot() {
  mkdir -p "$1/.snapshots/$2/snapshot"
  echo "$3" >"$1/.snapshots/$2/omarchy-boot-image"
  printf '<snapshot><description>test</description><date>2026-11-01 10:00:00</date></snapshot>\n' >"$1/.snapshots/$2/info.xml"
}

new_machine() {
  rm -rf "$test_tmp/store" "$test_tmp/top" "$test_tmp/esp" "$test_tmp/next" "$test_tmp/ukify.log"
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
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    "$@" bash "$ROOT/bin/omarchy-boot-sync" sync >>"$test_tmp/sync.log" 2>&1 ||
    fail "the sync runs" "$(cat "$test_tmp/sync.log")"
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

# import clones kernel/initramfs with --reflink=auto and neither import nor sync
# calls sync -f (whole-filesystem syncfs).
new_machine
cat >"$test_tmp/bin/cp" <<'SH'
#!/bin/bash
echo "cp $*" >>"$OP_LOG"
exec /usr/bin/cp "$@"
SH
cat >"$test_tmp/bin/sync" <<'SH'
#!/bin/bash
echo "sync $*" >>"$OP_LOG"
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
sync_boot env OP_LOG="$test_tmp/op.log"
grep -q '^cp --reflink=auto .*/initramfs\.img$' "$test_tmp/op.log" ||
  fail "import copies initramfs with --reflink=auto" "$(cat "$test_tmp/op.log")"
! grep -q '^sync -f ' "$test_tmp/op.log" ||
  fail "neither import nor sync calls whole-filesystem sync -f" "$(cat "$test_tmp/op.log")"
rm -f "$test_tmp/bin/cp" "$test_tmp/bin/sync"
pass "import uses --reflink=auto and boot-sync avoids whole-filesystem sync -f"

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
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/$(file_of live) ]] || fail "opt-out wrote UKI"
[[ -z $(ls -A "$test_tmp/esp/loader/entries") ]] || fail "opt-out wrote no Type 1 entries"
! grep -q "lockdown=integrity" "$test_tmp/ukify.log" || fail "opt-out did not inject Secure Boot cmdline switches"
pass "opt-out omarchy-boot-sync keeps existing UKI output untouched"

# Opt-in Type 1 publishing with signed kernel, hardening switches, and signed loader.
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
run_sb_sync sync >/dev/null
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

# Kernel upgrade keeps previous signed kernel bootable.
add_image live2 linux-omarchy 7.3
mark_signed live2
ln -sfn ../images/live2 "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3
rm -rf "$test_tmp/top/@/usr/lib/modules/7.2"
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2.conf ]] || fail "new kernel Type 1 entry written"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live-previous.conf ]] || fail "previous kernel Type 1 entry kept"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] || fail "previous signed kernel kept on ESP"
pass "kernel upgrade keeps previous signed kernel bootable"

# Unsigned and dual-signed (signature 2) kernels are refused in Secure Boot mode.
add_image badimg linux-omarchy 7.4
ln -sfn ../images/badimg "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.4
rm -rf "$test_tmp/top/@/usr/lib/modules/7.3"
! run_sb_sync sync >/dev/null 2>&1 || fail "unsigned kernel refused when secure_boot=enabled"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2.conf ]] || fail "previous signed entry kept after refusal"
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
env PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" TEST_ESP="$test_tmp/esp" TEST_OTHER_ESP="$test_tmp/other-esp" \
  BOOTCTL_LOG="$test_tmp/bootctl.log" "$ROOT/bin/omarchy-snapshot" boot 12 >/dev/null ||
  fail "omarchy snapshot boot works with Type 1 entry"
rm -f "$test_tmp/bin/omarchy-boot-partitions"
grep -qx "set-oneshot omarchy-$ns-snap_signed-snapshot-12.conf" "$test_tmp/bootctl.log" ||
  fail "bootctl set-oneshot armed Type 1 snapshot entry"
# Until a finished switch to systemd-boot has tidied, the one-time boot is
# the switch's own.
cp "$test_tmp/store/state" "$test_tmp/state.saved"
printf 'format=2\nphase=active\ncleanup_step=retired\n' >"$test_tmp/store/state"
: >"$test_tmp/bootctl.log"
printf '#!/bin/bash\nprintf "%%s\\t%%s\\n" "$TEST_OTHER_ESP" "$TEST_ESP"\n' >"$test_tmp/bin/omarchy-boot-partitions"
chmod +x "$test_tmp/bin/omarchy-boot-partitions"
env PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" TEST_ESP="$test_tmp/esp" TEST_OTHER_ESP="$test_tmp/other-esp" \
  BOOTCTL_LOG="$test_tmp/bootctl.log" "$ROOT/bin/omarchy-snapshot" boot 12 >/dev/null 2>&1 &&
  fail "omarchy snapshot boot waits while the switch tidies"
rm -f "$test_tmp/bin/omarchy-boot-partitions"
[[ ! -s $test_tmp/bootctl.log ]] || fail "and arms nothing" "$(cat "$test_tmp/bootctl.log")"
mv "$test_tmp/state.saved" "$test_tmp/store/state"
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
run_sb_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/$(file_of live) ]] || fail "UKI restored after disabling secure_boot"
[[ -z $(ls -A "$test_tmp/esp/loader/entries") ]] || fail "Type 1 entries removed after disabling secure_boot"
[[ ! -d $test_tmp/esp/omarchy-$ns ]] || fail "Type 1 kernel directory cleaned up"
pass "disabling secure_boot preserves deferred Type 1 entries and cleans up after default switches"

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

# Until a finished switch to systemd-boot has tidied, the menu stays hidden: a
# pick there would take the rebuilt live image's one-time boot.
new_windows
printf 'format=2\nphase=active\ncleanup_step=retired\n' >"$test_tmp/store/state"
windows
[[ $(conf) == $'timeout 0\neditor no\ndefault omarchy.efi' ]] || fail "the menu stays hidden while the switch tidies" "$(conf)"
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
check_esp_with() { # ESP BOOT, refuse?
  bash -c '
    die() { echo "$*" >&2; exit 1; }
    eval "$(sed -n "/^check_esp() {\$/,/^}\$/p" "$1")"
    ESP=$2 BOOT=$3 REFUSE=$4 ASKED=$5
    stat() { [[ $1 == -f ]] && echo msdos || echo "$RANDOM"; }
    omarchy-boot-partitions() { echo "$*" >>"$ASKED"; [[ -z $REFUSE ]]; }
    check_esp
  ' _ "$ROOT/bin/omarchy-boot-sync" "$1" "$2" "${3:-}" "$test_tmp/asked"
}
: >"$test_tmp/asked"
check_esp_with /efi /boot 2>/dev/null || fail "a split layout the helper agrees with passes"
grep -qx -- '--expect /efi /boot' "$test_tmp/asked" || fail "the sync asks the helper about the named partitions" "$(cat "$test_tmp/asked")"
! check_esp_with /efi /boot refuse 2>/dev/null || fail "the sync refuses partitions the helper refuses"
! check_esp_with /boot /efi refuse 2>/dev/null || fail "the sync refuses roles named the other way round"
check_esp_with /boot/efi /boot/efi refuse 2>/dev/null || fail "an ESP at another mountpoint keeps its old check"
pass "the sync checks partitions the installer names before writing"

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

# While a switch to systemd-boot is under way, a sync takes the switch's lock
# first, lets it put Limine's route back before anything is published, and
# hands it the new image after. The switch's own syncs do neither.
new_machine
printf '#!/bin/bash\necho "$* ${OMARCHY_BOOT_SYNC_HELD:-} $(sed -n "s/^default //p" "%s/esp/loader/loader.conf" 2>/dev/null)" >>"%s/switch.log"\n' "$test_tmp" "$test_tmp" >"$test_tmp/bin/omarchy-boot-switch"
chmod +x "$test_tmp/bin/omarchy-boot-switch"
rm -f "$test_tmp/switch.log"
printf 'format=2\nphase=switching\n' >"$test_tmp/store/state"
sync_boot env OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock"
# Both are told the sync holds its lock, so neither publishes again.
[[ $(sed -n 1p "$test_tmp/switch.log") == "withhold 1 " && $(sed -n 2p "$test_tmp/switch.log") == "retrial 1 $(file_of live)" ]] ||
  fail "a sync during a switch withholds before it publishes and hands over after" "$(cat "$test_tmp/switch.log")"
rm -f "$test_tmp/switch.log"
sync_boot env OMARCHY_BOOT_TRANSITION=1 OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock"
[[ $(wc -l <"$test_tmp/switch.log") == 2 ]] || fail "the switch's own syncs still ask, without the lock"
rm -f "$test_tmp/switch.log"
echo phase=active >"$test_tmp/store/state"
sync_boot
[[ ! -e $test_tmp/switch.log ]] || fail "a finished switch has no generation to check"
rm "$test_tmp/bin/omarchy-boot-switch"
pass "a sync during a switch to systemd-boot withholds a new live image until the switch has put Limine's route back"

# Until a switch finishes, the default is the image it proved: its own file,
# never rebuilt or pruned here, while a new image is published beside it.
new_machine
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/omarchy-boot-switch"
chmod +x "$test_tmp/bin/omarchy-boot-switch"
sync_boot
proved=omarchy-$ns-proved-0123456789ab.efi
printf 'proved bytes\n' >"$test_tmp/esp/EFI/Linux/$proved"
printf 'format=2\nphase=promoted\nproved_file=%s\n' "$proved" >"$test_tmp/store/state"
add_image newer linux-omarchy 7.2
ln -sfn ../images/newer "$test_tmp/store/current/linux-omarchy"
sync_boot
[[ $(<"$test_tmp/esp/loader/loader.conf") == "default $proved" && $(<"$test_tmp/esp/EFI/Linux/$proved") == "proved bytes" ]] ||
  fail "the proved image stays the default, byte for byte" "$(cat "$test_tmp/esp/loader/loader.conf")"
[[ -s $test_tmp/esp/EFI/Linux/$(file_of newer) ]] || fail "the new image is published beside it"
rm "$test_tmp/bin/omarchy-boot-switch"
pass "until a switch finishes, its proved image stays the default, untouched, and a new one waits beside it"

# From the switch's package handoff until it finishes, a different live image
# isn't published: the image that booted is the only one.
new_machine
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/omarchy-boot-switch"
chmod +x "$test_tmp/bin/omarchy-boot-switch"
sync_boot
key=$(env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" bash "$ROOT/bin/omarchy-boot-sync" generation | cut -d' ' -f2)
printf 'format=2\nphase=promoted\ncleanup_step=handoff\nproved_key=%s\n' "$key" >"$test_tmp/store/state"
sync_boot
add_image newer linux-omarchy 7.2
ln -sfn ../images/newer "$test_tmp/store/current/linux-omarchy"
out=$(env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
  bash "$ROOT/bin/omarchy-boot-sync" sync 2>&1) && fail "a sync during the handoff window publishes nothing new"
[[ $out == *"reboot first"* && ! -e $test_tmp/esp/EFI/Linux/$(file_of newer) ]] || fail "the refusal says to reboot first, and the new image isn't published" "$out"
# Neither does anything import or prefer another image in that window, until
# the finished switch has tidied: an import would move the live image before
# the sync refused it.
bs() {
  env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    OMARCHY_BOOT_CMDLINE_ROOT="$test_tmp/top/@" bash "$ROOT/bin/omarchy-boot-sync" "$@"
}
before=$(readlink "$test_tmp/store/current/linux-omarchy")
printf 'k\n' >"$test_tmp/vmlinuz"; printf 'i\n' >"$test_tmp/initramfs"
out=$(bs import linux-omarchy 7.3 "$test_tmp/vmlinuz" "$test_tmp/initramfs" 2>&1) && fail "an import during the handoff window is refused"
[[ $out == *"reboot first"* && $(readlink "$test_tmp/store/current/linux-omarchy") == "$before" ]] || fail "and the live image doesn't move" "$out"
out=$(bs prefer linux-omarchy 2>&1) && fail "a kernel preference during the handoff window is refused"
[[ $out == *"reboot first"* ]] || fail "the preference refusal says to reboot first" "$out"
for cmd in "restore-stage 1" secure-enable secure-disable; do
  out=$(bs $cmd 2>&1) && fail "$cmd during the handoff window is refused"
  [[ $out == *"switch to systemd-boot is finishing"* ]] || fail "$cmd says the switch is finishing" "$out"
done
# So do they after the handoff until the switch has tidied, a rebuilt live
# image that failed its own boot included: the default is the proved copy.
printf 'format=2\nphase=active\ncleanup_step=retired\nproved_key=%s\nproved_file=omarchy-%s-proved-abc.efi\nlive_trial_failed=1\n' "$key" "$ns" >"$test_tmp/store/state"
for cmd in "restore-stage 1" secure-check secure-enable secure-disable; do
  out=$(bs $cmd 2>&1) && fail "$cmd before the switch has tidied is refused"
  [[ $out == *"switch to systemd-boot is finishing"* ]] || fail "$cmd says the switch is finishing" "$out"
done
printf 'format=2\nphase=active\ncleanup_step=retired\nproved_key=%s\n' "$key" >"$test_tmp/store/state"
bs import linux-omarchy 7.3 "$test_tmp/vmlinuz" "$test_tmp/initramfs" >/dev/null 2>&1 && fail "an import before the finished switch has tidied is refused"
# A newer live image armed for its own boot (after a refused or failed one)
# is the one the freeze lets through, and its sync publishes.
newkey=$(bs generation | cut -d' ' -f2)
printf 'format=2\nphase=active\ncleanup_step=retired\nproved_key=%s\nlive_trial_key=%s\n' "$key" "$newkey" >"$test_tmp/store/state"
out=$(bs sync 2>&1) || fail "a sync of the live image armed for its own boot runs" "$out"
printf 'format=2\nphase=active\ncleanup_step=retired\nproved_key=%s\n' "$newkey" >"$test_tmp/store/state"
out=$(bs sync 2>&1) || fail "and of it once it is the proved generation" "$out"
printf 'format=2\nphase=active\ncleanup_step=retired\ntidy=1\n' >"$test_tmp/store/state"
mkdir -p "$test_tmp/top/@/etc/kernel"; echo "root=UUID=x rw" >"$test_tmp/top/@/etc/kernel/cmdline"
out=$(bs import linux-omarchy 7.3 "$test_tmp/vmlinuz" "$test_tmp/initramfs" 2>&1) || fail "an import after the switch has tidied runs" "$out"
rm "$test_tmp/bin/omarchy-boot-switch"
pass "between the switch's handoff and its end, boot-sync refuses to publish a different live image"

# loader.conf is written through a temporary file named in the store first:
# a cut's leftover goes at the next write, and a sync that fails stops it.
new_machine
sync_boot
conf=$test_tmp/esp/loader/loader.conf
printf 'mine\n' >"$conf.new"
leftover=$conf.abc123; : >"$leftover"; echo "$leftover" >"$test_tmp/store/loader-conf-tmp"
printf 'timeout 3\n' >>"$conf"
out=$(env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
  bash -c 'source <(sed "/^case \${1:-} in\$/,\$d" "$1"); set_loader_default foo.efi' _ "$ROOT/bin/omarchy-boot-sync" 2>&1) || fail "loader.conf's default is written" "$out"
grep -qx 'default foo.efi' "$conf" && [[ $(cat "$conf.new") == mine && ! -e $leftover && ! -e $test_tmp/store/loader-conf-tmp ]] ||
  fail "through a journaled temporary file: the person's .new stays and a cut's leftover goes" "$(ls -a "$test_tmp/esp/loader")"
out=$(env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
  bash -c 'source <(sed "/^case \${1:-} in\$/,\$d" "$1"); sync() { [[ $1 == */loader.conf.* ]] && return 1; command sync "$@"; }; set_loader_default bar.efi' _ "$ROOT/bin/omarchy-boot-sync" 2>&1) &&
  fail "a temporary loader.conf that doesn't sync stops the write"
grep -qx 'default foo.efi' "$conf" || fail "and loader.conf stays as it was"
# A copy cut short (a full ESP) never replaces a working loader.conf: the
# callers use ||, so each step is checked by itself.
out=$(env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
  bash -c 'source <(sed "/^case \${1:-} in\$/,\$d" "$1"); cat() { command head -c 5 "$@"; return 1; }; set_loader_default baz.efi || echo refused' _ "$ROOT/bin/omarchy-boot-sync" 2>&1)
[[ $out == *refused* ]] && grep -qx 'default foo.efi' "$conf" || fail "a failed copy leaves loader.conf as it was" "$out $(cat "$conf")"
pass "boot-sync writes loader.conf through a fresh temporary file it journals, and stops on a failed sync"

# Handoff cleanup removes only staging copies boot-sync journaled: a .new
# beside a proved copy isn't its own.
new_machine
sync_boot
printf 'theirs\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-proved-abc.efi.new"
printf 'half\n' >"$test_tmp/esp/EFI/Linux/$(file_of live).new"
sync_boot
[[ -f $test_tmp/esp/EFI/Linux/omarchy-$ns-proved-abc.efi.new && ! -e $test_tmp/esp/EFI/Linux/$(file_of live).new ]] ||
  fail "an unjournaled .new stays, a journaled one's staging copy goes" "$(ls "$test_tmp/esp/EFI/Linux")"
pass "boot-sync removes only the staging copies it journaled"

# An obsolete image a cut left with its staging copy beside it: the staging
# copy goes while the journal still names it, then the image and the journal,
# so none is left without the other.
new_machine
sync_boot
printf 'old\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi"
printf 'half\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi.new"
sha256sum <"$test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi" | cut -d' ' -f1 >"$test_tmp/store/published/omarchy-$ns-gone.efi.sha"
sync_boot
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi && ! -e $test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi.new && ! -e $test_tmp/store/published/omarchy-$ns-gone.efi.sha ]] ||
  fail "an obsolete image, its staging copy and its journal all go" "$(ls "$test_tmp/esp/EFI/Linux" "$test_tmp/store/published")"
# Without a journal naming the image, a .new beside it isn't boot-sync's.
new_machine
sync_boot
printf 'old\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-stray.efi"
printf 'theirs\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-stray.efi.new"
sync_boot
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$ns-stray.efi && $(cat "$test_tmp/esp/EFI/Linux/omarchy-$ns-stray.efi.new") == theirs ]] ||
  fail "a .new beside an unjournaled image stays" "$(ls "$test_tmp/esp/EFI/Linux")"
# While a finished switch waits for a new live image (its rebuilt one failed
# its own boot), a sync that publishes asks the switch to give it its boot.
new_machine
sync_boot
printf '#!/bin/bash\necho "$*" >>"$SWITCH_LOG"\n' >"$test_tmp/bin/omarchy-boot-switch"
chmod +x "$test_tmp/bin/omarchy-boot-switch"
printf 'format=2\nphase=active\ncleanup_step=retired\nlive_trial_failed=1\n' >"$test_tmp/store/state"
: >"$test_tmp/switch.log"
SWITCH_LOG=$test_tmp/switch.log sync_boot
grep -qx retrial "$test_tmp/switch.log" || fail "a sync while the switch waits for a new image asks it" "$(cat "$test_tmp/switch.log")"
printf 'format=2\nphase=active\ncleanup_step=retired\ntidy=1\n' >"$test_tmp/store/state"
: >"$test_tmp/switch.log"
SWITCH_LOG=$test_tmp/switch.log sync_boot
[[ ! -s $test_tmp/switch.log ]] || fail "and none once it has tidied" "$(cat "$test_tmp/switch.log")"
rm "$test_tmp/bin/omarchy-boot-switch"
pass "an obsolete image's staging copy goes before its journal"

# A derived image's manifest is read whole: a source without PKGBASE derives
# nothing, and a failed read publishes nothing.
new_machine
sync_boot
src=$(ls "$test_tmp/store/images" | sed -n 1p)
sed -i '/^PKGBASE=/d' "$test_tmp/store/images/$src/manifest"
out=$(env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
  OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
  bash -c 'source <(sed "/^case \${1:-} in\$/,\$d" "$1"); derive_image "$2" "root=x rw" || echo refused' _ "$ROOT/bin/omarchy-boot-sync" "$src" 2>&1)
[[ $out == *refused* && -z $(ls -d "$test_tmp"/store/images/-* 2>/dev/null) ]] || fail "a source without PKGBASE derives nothing" "$out $(ls "$test_tmp/store/images")"
pass "a derived image's manifest is read whole and always names its kernel package"

# A snapshot taken while the finishing switch's live image is armed for its
# own boot: that image stays the bytes it was armed with, its entries as they
# were, until the boot is checked; the next sync after the switch has tidied
# adds the snapshot.
new_machine
sync_boot
live=$(file_of live)
key=$(bs generation | cut -d' ' -f2)
digest=$(sha256sum <"$test_tmp/esp/EFI/Linux/$live" | cut -d' ' -f1)
published=$(cat "$test_tmp/store/published/$live.key")
printf 'format=2\nphase=active\ncleanup_step=retired\nproved_key=%s\nlive_trial_entry=%s\nlive_trial_digest=%s\nlive_trial_armed=1\n' "$key" "$live" "$digest" >"$test_tmp/store/state"
add_snapshot "$test_tmp/top/@" 21 live
sync_boot
[[ $(cat "$test_tmp/store/published/$live.key") == "$published" && $(sha256sum <"$test_tmp/esp/EFI/Linux/$live" | cut -d' ' -f1) == "$digest" ]] && ! grep -q 'snapshot-21' "$test_tmp/store/entries" &&
  grep -q "^omarchy	$live	" "$test_tmp/store/entries" || fail "the armed live image and its entries stay as they were armed" "$(cat "$test_tmp/store/entries")"
printf 'format=2\nphase=active\ncleanup_step=retired\ntidy=1\n' >"$test_tmp/store/state"
sync_boot
[[ $(cat "$test_tmp/store/published/$live.key") != "$published" ]] && grep -q 'snapshot-21' "$test_tmp/store/entries" ||
  fail "once the switch has tidied, the snapshot is added" "$(cat "$test_tmp/store/entries")"
# One whose boot failed is rebuilt as usual (a stub update, say, at the same
# file name), so the update's bytes are published and get a boot of their own;
# a state from before fail_live cleared armed included.
printf 'format=2\nphase=active\ncleanup_step=retired\nproved_key=%s\nlive_trial_entry=%s\nlive_trial_digest=%s\nlive_trial_armed=1\nlive_trial_failed=1\n' "$key" "$live" "$(sha256sum <"$test_tmp/esp/EFI/Linux/$live" | cut -d' ' -f1)" >"$test_tmp/store/state"
published=$(cat "$test_tmp/store/published/$live.key")
add_snapshot "$test_tmp/top/@" 22 live
sync_boot
[[ $(cat "$test_tmp/store/published/$live.key") != "$published" ]] && grep -q 'snapshot-22' "$test_tmp/store/entries" ||
  fail "a failed armed image is rebuilt at the same file name" "$(cat "$test_tmp/store/entries")"
pass "the live image armed for its own boot keeps its bytes until that boot is checked, and gains new snapshots after"

# Every image's digest is journaled before it is published, for a rolled-back
# switch to recognise it by its bytes; pruning drops the journal with it.
new_machine
sync_boot
live=$(file_of live)
[[ $(<"$test_tmp/store/published/$live.sha") == "$(sha256sum "$test_tmp/esp/EFI/Linux/$live" | cut -d' ' -f1)" ]] || fail "the published image's digest is journaled" "$(ls "$test_tmp/store/published")"
pass "boot-sync journals each image's digest"

# The journal is committed and flushed before the image is renamed, naming
# both the version being replaced and the one replacing it; after the rename
# it names the one in place. A cut on either side leaves a file it names.
new_machine
sync_boot
live=$(file_of live)
old=$(sha256sum "$test_tmp/esp/EFI/Linux/$live" | cut -d' ' -f1)
add_snapshot "$test_tmp/top/@" 1 live
cp "$test_tmp/bin/ukify" "$test_tmp/ukify.constant"
# Every build its own bytes, so the version replaced and the one replacing
# it differ.
sed -i 's/^printf .uki.n. >"$out"$/date +%s%N >"$out"/' "$test_tmp/bin/ukify"
printf '#!/bin/bash\necho "$*" >>"$SYNC_LOG"\nif [[ -n ${CUT_AT:-} && "$*" == *"$CUT_AT" ]]; then kill -9 $PPID; exit 1; fi\nexec /usr/bin/sync "$@"\n' >"$test_tmp/bin/sync"
chmod +x "$test_tmp/bin/sync"
cut_sync() {
  : >"$test_tmp/sync-calls"
  env PATH="$test_tmp/bin:$PATH" SYNC_LOG="$test_tmp/sync-calls" CUT_AT="$1" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1 \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" bash "$ROOT/bin/omarchy-boot-sync" sync >/dev/null 2>&1 || true
}
cut_sync ".efi.new"
[[ -f $test_tmp/esp/EFI/Linux/$live.new ]] || fail "the cut came before the rename" "$(cat "$test_tmp/sync-calls")"
new=$(sha256sum "$test_tmp/esp/EFI/Linux/$live.new" | cut -d' ' -f1)
[[ $new != "$old" ]] || fail "the new build differs from the published one"
grep -qx "$new" "$test_tmp/store/published/$live.sha" && grep -qx "$old" "$test_tmp/store/published/$live.sha" ||
  fail "before the rename the journal names both versions" "$(cat "$test_tmp/store/published/$live.sha")"
[[ $(grep -n "$live.sha.new" "$test_tmp/sync-calls" | head -1 | cut -d: -f1) -lt $(grep -n "$live.new" "$test_tmp/sync-calls" | grep -v sha | head -1 | cut -d: -f1) ]] ||
  fail "the journal is flushed before the image is written" "$(cat "$test_tmp/sync-calls")"
cut_sync "/esp/EFI/Linux"
grep -qx "$(sha256sum "$test_tmp/esp/EFI/Linux/$live" | cut -d' ' -f1)" "$test_tmp/store/published/$live.sha" || fail "after the rename the journal names the image in place"
rm "$test_tmp/bin/sync"
mv "$test_tmp/ukify.constant" "$test_tmp/bin/ukify"
pass "a cut on either side of an image's rename leaves a journal that names it"

# An obsolete image goes from the ESP, flushed there, before its journal does:
# a cut right after the removal leaves the journal naming what is gone, never
# a staging copy or image that nothing names.
new_machine
sync_boot
printf 'old\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi"
printf 'half\n' >"$test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi.new"
sha256sum <"$test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi" | cut -d' ' -f1 >"$test_tmp/store/published/omarchy-$ns-gone.efi.sha"
printf '#!/bin/bash\necho "$*" >>"$SYNC_LOG"\nif [[ -n ${CUT_AT:-} && "$*" == *"$CUT_AT" ]]; then kill -9 $PPID; exit 1; fi\nexec /usr/bin/sync "$@"\n' >"$test_tmp/bin/sync"
chmod +x "$test_tmp/bin/sync"
cut_sync "/esp/EFI/Linux"
rm "$test_tmp/bin/sync"
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi && ! -e $test_tmp/esp/EFI/Linux/omarchy-$ns-gone.efi.new && -f $test_tmp/store/published/omarchy-$ns-gone.efi.sha ]] ||
  fail "the cut leaves the journal, the files it named gone" "$(ls "$test_tmp/esp/EFI/Linux" "$test_tmp/store/published"; cat "$test_tmp/sync-calls")"
pass "an obsolete image is removed and flushed before its journal goes"

# A cut after the recovery rebuild's staging copy was flushed leaves it on a
# tight ESP: the next sync counts that copy toward the room it needs, so an
# ESP with 276 MB free and an 80 MB image, which fit before the cut, still
# completes.
new_machine
cp "$test_tmp/bin/ukify" "$test_tmp/ukify.constant"
sed -i 's/^printf .uki.n. >"$out"$/date +%s%N >"$out"; truncate -s 80M "$out"/' "$test_tmp/bin/ukify"
# Free space on the ESP: a capacity less what its files take.
printf '#!/bin/bash\nif [[ " $* " == *" %s/esp"* ]]; then echo Avail; echo $(( $(cat %s/esp-capacity) - $(du -sb --apparent-size %s/esp | cut -f1) )); else exec /usr/bin/df "$@"; fi\n' "$test_tmp" "$test_tmp" "$test_tmp" >"$test_tmp/bin/df"
chmod +x "$test_tmp/bin/df"
echo $(( $(du -sb --apparent-size "$test_tmp/esp" | cut -f1) + 276 * 1024 * 1024 )) >"$test_tmp/esp-capacity"
sync_boot
live=$(file_of live)
cp --sparse=always "$test_tmp/esp/EFI/Linux/$live" "$test_tmp/esp/EFI/Linux/omarchy-$ns-proved-000000000000.efi"
printf 'proved_file=omarchy-%s-proved-000000000000.efi\n' "$ns" >"$test_tmp/store/state"
add_snapshot "$test_tmp/top/@" 1 live
printf '#!/bin/bash\nif [[ -n ${CUT_AT:-} && "$*" == *"$CUT_AT" ]]; then kill -9 $PPID; exit 1; fi\nexec /usr/bin/sync "$@"\n' >"$test_tmp/bin/sync"
chmod +x "$test_tmp/bin/sync"
cut_sync ".efi.new"
[[ -f $test_tmp/esp/EFI/Linux/$live.new ]] || fail "the cut left the staging copy"
rm "$test_tmp/bin/sync"
sync_boot
[[ ! -e $test_tmp/esp/EFI/Linux/$live.new ]] && grep -q "^snapshot-1	" "$test_tmp/store/entries" || fail "the next sync completes the recovery write" "$(tail -3 "$test_tmp/sync.log")"
rm "$test_tmp/bin/df" "$test_tmp/esp-capacity"
mv "$test_tmp/ukify.constant" "$test_tmp/bin/ukify"
pass "a recovery write cut after its staging copy was flushed completes at the next sync on an ESP it fit before"

# A switch's recovery snapshot stays published beyond the profile cap.
new_machine
for n in 1 2 3; do add_snapshot "$test_tmp/top/@" "$n" live; done
printf 'recovery_snapshot=1\n' >"$test_tmp/store/state"
sync_boot env OMARCHY_BOOT_MAX_SNAPSHOTS=2
grep -q '^snapshot-1	' "$test_tmp/store/entries" && grep -q '^snapshot-3	' "$test_tmp/store/entries" || fail "the recovery snapshot is published beyond the cap" "$(cat "$test_tmp/store/entries")"
pass "a switch's recovery snapshot stays published whatever the profile cap"

# The generation changes with what goes into the image under the same name.
new_machine
gen() {
  env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    bash "$ROOT/bin/omarchy-boot-sync" generation
}
first=$(gen)
[[ ${first%% *} == "$(file_of live)" ]] || fail "the generation names the live image" "$first"
mkdir -p "$test_tmp/dtbs"; echo tree >"$test_tmp/dtbs/a.dtb"
echo "DeviceTree=$test_tmp/dtbs/a.dtb" >"$test_tmp/uki.conf"
[[ $(gen) != "$first" ]] || fail "a device tree changes the generation"
rm -f "$test_tmp/uki.conf"
echo stub-a >"$test_tmp/stub"
first=$(OMARCHY_BOOT_STUB="$test_tmp/stub" gen)
echo stub-b >"$test_tmp/stub"
[[ $(OMARCHY_BOOT_STUB="$test_tmp/stub" gen) != "$first" ]] || fail "a new stub changes the generation"
# And the publication: the same inputs decide when the image is rebuilt.
sync_boot env OMARCHY_BOOT_STUB="$test_tmp/stub"
before=$(builds)
echo stub-c >"$test_tmp/stub"
sync_boot env OMARCHY_BOOT_STUB="$test_tmp/stub"
(($(builds) > before)) || fail "a new stub rebuilds the published image"
pass "the generation and the publication cover the same inputs, the stub included, not only the image's name"

# The snapshot entries' command line is checked before a switch commits.
check_cmdline() {
  env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" \
    bash "$ROOT/bin/omarchy-boot-sync" check-snapshot-cmdline >/dev/null 2>&1
}
new_machine
check_cmdline || fail "a subvol= command line builds snapshot entries"
sed -i 's/^CMDLINE=.*/CMDLINE=root=UUID=1 rootflags=subvolid=256 rw/' "$test_tmp/store/images/live/manifest"
! check_cmdline || fail "a subvolid= command line fails the check"
sed -i 's/^CMDLINE=.*/CMDLINE=root=UUID=1 rw/' "$test_tmp/store/images/live/manifest"
! check_cmdline || fail "a command line without rootflags=subvol= fails the check"
pass "a command line snapshot entries can't be built from fails before the switch commits"
