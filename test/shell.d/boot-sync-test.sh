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
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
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

# While Windows is on the ESP, the menu Omarchy hides shows and BitLocker goes
# through the firmware where systemd-boot 262 can send it to this Windows; a
# setting the user made is never changed, and only the lines this set go back.
efi_global=8be4df61-93ca-11d2-aa0d-00e098032b8c
esp_guid=0a1b2c3d-4e5f-4061-8728-394a5b6c7d8e
boot_option() { # number, description, partition GUID, file path
  python3 - "$test_tmp/efivars/Boot$1-$efi_global" "$2" "${3:-$esp_guid}" "${4:-\\EFI\\Microsoft\\Boot\\bootmgfw.efi}" <<'PY'
import struct, sys, uuid
out, desc, guid, path = sys.argv[1:]
hd = struct.pack("<BBHIQQ", 4, 1, 42, 1, 2048, 204800) + uuid.UUID(guid).bytes_le + bytes([2, 2])
name = (path + "\0").encode("utf-16-le")
dp = hd + struct.pack("<BBH", 4, 4, 4 + len(name)) + name + bytes([0x7F, 0xFF, 4, 0])
open(out, "wb").write(b"\x07\0\0\0" + struct.pack("<IH", 1, len(dp)) + (desc + "\0").encode("utf-16-le") + dp)
PY
}
boot_order() { # numbers in hex; "+" adds a stray byte
  python3 - "$test_tmp/efivars/BootOrder-$efi_global" "$@" <<'PY'
import struct, sys
data = b"".join(b"\0" if n == "+" else struct.pack("<H", int(n, 16)) for n in sys.argv[2:])
open(sys.argv[1], "wb").write(b"\x07\0\0\0" + data)
PY
}
mkdir -p "$test_tmp/winbin"
cat >"$test_tmp/winbin/findmnt" <<'SH'
#!/bin/bash
echo /dev/esp
SH
cat >"$test_tmp/winbin/lsblk" <<'SH'
#!/bin/bash
case "${*: -2}" in
"PARTUUID /dev/esp") echo "${ESP_GUID^^}" ;;
"PKNAME /dev/esp") echo sda ;;
"PKNAME $BITLOCKER") echo "$BITLOCKER_DISK" ;;
esac
SH
printf '#!/bin/bash\necho "$BITLOCKER"\n' >"$test_tmp/winbin/blkid"
chmod +x "$test_tmp/winbin/"*
new_windows() {
  rm -rf "$test_tmp/esp" "$test_tmp/efivars" "$test_tmp/tpm0"
  mkdir -p "$test_tmp/esp/EFI/Microsoft/Boot" "$test_tmp/esp/loader" "$test_tmp/efivars"
  printf 'windows\n' >"$test_tmp/esp/EFI/Microsoft/Boot/bootmgfw.efi"
  printf 'timeout 0\neditor no\ndefault omarchy.efi\n' >"$test_tmp/esp/loader/loader.conf"
  echo phase=active >"$test_tmp/store/state"
  printf 'xyz-FVE-FS-\n' >"$test_tmp/bitlocker"
  bitlocker_disk=sda
}
# Everything reboot-for-bitlocker needs, for the cases below to take one away.
bitlocker_ready() {
  touch "$test_tmp/tpm0"
  boot_option 0001 "Windows Boot Manager"
  boot_order 0001
}
windows() {
  env PATH="$test_tmp/winbin:$test_tmp/bin:$PATH" BITLOCKER="$test_tmp/bitlocker" BITLOCKER_DISK="$bitlocker_disk" ESP_GUID="$esp_guid" \
    OMARCHY_BOOT_TEST=1 OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_EFIVARS="$test_tmp/efivars" OMARCHY_BOOT_TPM="$test_tmp/tpm0" \
    bash "$ROOT/bin/omarchy-boot-sync" windows >>"$test_tmp/sync.log" 2>&1 || fail "windows runs" "$(cat "$test_tmp/sync.log")"
}
conf() { cat "$test_tmp/esp/loader/loader.conf"; }
timeout_mark="# omarchy-boot-sync: the hidden menu shows while Windows is on this ESP"
bitlocker_mark="# omarchy-boot-sync: BitLocker's Windows starts through the firmware"

new_windows
windows
[[ $(conf) == "$timeout_mark"$'\ntimeout 5\neditor no\ndefault omarchy.efi' ]] ||
  fail "Windows raises the hidden menu's timeout in place, its comment on its own line, and no BitLocker without a TPM" "$(conf)"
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
bitlocker_ready
windows
[[ $(conf) == "$timeout_mark"$'\ntimeout 5\ndefault omarchy.efi\n'"$bitlocker_mark"$'\nreboot-for-bitlocker yes' ]] ||
  fail "a last line without a newline keeps its value" "$(conf)"
rm -rf "$test_tmp/esp/EFI/Microsoft"
windows
[[ $(conf) == $'timeout 0\ndefault omarchy.efi' ]] || fail "and comes back whole" "$(conf)"
pass "Windows on the ESP shows the menu until it is gone, changing only the line it set and never the user's"

new_windows
bitlocker_ready
windows
grep -qx 'reboot-for-bitlocker yes' <(conf) || fail "a TPM, a BitLocker drive on this disk and this ESP's Windows first in BootOrder turn it on" "$(conf)"
for case in \
  "rm -f $test_tmp/tpm0|without a TPM" \
  "boot_order 0001 +|with a BootOrder of odd length" \
  "boot_option 000A 'Windows Boot Manager'; boot_order 000A|under a number with letters, which systemd-boot looks up as Boot000a" \
  "boot_option 0002 'Windows Boot Manager' 11111111-2222-3333-4444-555555555555; boot_order 0002 0001|when the first Windows Boot Manager in BootOrder is another ESP's" \
  "boot_option 0001 'Windows Boot Manager' $esp_guid '\\EFI\\Other\\boot.efi'|when the entry starts another file" \
  "boot_option 0001 'Windows Boot Manager (old)'|with another description" \
  "bitlocker_disk=sdb|with the BitLocker drive on another disk" \
  "printf 'BitLocker To Go\\n' >$test_tmp/bitlocker|without the -FVE-FS- signature"; do
  IFS='|' read -r change label <<<"$case"
  new_windows
  bitlocker_ready
  windows
  eval "$change"
  windows
  ! grep -q 'reboot-for-bitlocker' <(conf) || fail "reboot-for-bitlocker goes off $label" "$(conf)"
  grep -qx 'timeout 5' <(conf) || fail "the menu still shows $label" "$(conf)"
done
new_windows
bitlocker_ready
printf 'timeout 0\nreboot-for-bitlocker no\n' >"$test_tmp/esp/loader/loader.conf"
windows
grep -qx 'reboot-for-bitlocker no' <(conf) && ! grep -q 'reboot-for-bitlocker yes' <(conf) || fail "the user's reboot-for-bitlocker stays" "$(conf)"
pass "reboot-for-bitlocker is on only where systemd-boot 262 sends BitLocker to this ESP's Windows"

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
