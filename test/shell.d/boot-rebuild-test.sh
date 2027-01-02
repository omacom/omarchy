#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/boot-core.sh"

# omarchy-boot-rebuild on systemd-boot builds an initramfs per installed kernel
# and stores it as a boot image. --initramfs PKGBASE=FILE stores a given one
# for that kernel instead (the installer's, from its root image) and touches
# $STORE/prebuilt-initramfs so --prebuilt rebuilds it in the background after
# the first boot; every other kernel still builds, and so does that one when the
# file is missing. omarchy-boot-switch install passes --initramfs through, and
# confirm schedules --prebuilt on active live boots.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/hooks" "$test_tmp/store" "$test_tmp/pacman-local"
cat >"$test_tmp/bin/mkinitcpio" <<'SH'
#!/bin/bash
while (($#)); do
  case $1 in
  -k) kver=$2; shift ;;
  -g) out=$2; shift ;;
  esac
  shift
done
echo "mkinitcpio $kver" >>"$CALLS"
[[ ${FAIL_KERNEL:-} != "$kver" ]] || exit 1
printf 'built for %s\n' "$kver" >"$out"
SH
cat >"$test_tmp/bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
[[ ${FAIL_SYNC_STEP:-} != "$1" ]] || exit 1
if [[ $1 == "import" ]]; then
  echo "import $2 $3 $(<"$5")${6:+ signed=$6}" >>"$CALLS"
else
  echo "$1" >>"$CALLS"
fi
SH
cat >"$test_tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo "${TEST_BACKENDS:-systemd-boot}"
SH
cat >"$test_tmp/bin/pacman" <<'SH'
#!/bin/bash
[[ $2 == "--" && $3 == */modules.builtin && -f ${3%modules.builtin}.owned ]] || exit 1
case $1 in
-Qo) exit 0 ;;
-Qqo) cat "${3%modules.builtin}.owned" ;;
*) exit 1 ;;
esac
SH
chmod +x "$test_tmp/bin/"*

for kernel in linux-omarchy:7.2.1 linux-lts:6.12.9; do
  mkdir -p "$test_tmp/modules/${kernel#*:}"
  echo "${kernel%%:*}" >"$test_tmp/modules/${kernel#*:}/pkgbase"
  echo "${kernel%%:*}" >"$test_tmp/modules/${kernel#*:}/.owned"
  touch "$test_tmp/modules/${kernel#*:}/modules.builtin"
  printf 'k\n' >"$test_tmp/modules/${kernel#*:}/vmlinuz"
done
printf 'from the image\n' >"$test_tmp/prebuilt.img"

rebuild() {
  : >"$test_tmp/calls"
  env PATH="$test_tmp/bin:$PATH" CALLS="$test_tmp/calls" OMARCHY_BOOT_MODULES="$test_tmp/modules" \
    OMARCHY_BOOT_ARM_SHIM="$test_tmp/arm-shim" OMARCHY_BOOT_DKMS_HOOK="$test_tmp/dkms" OMARCHY_BOOT_MKINITCPIO="$test_tmp/bin/${TEST_BUILDER:-mkinitcpio}" OMARCHY_BOOT_HOOKS_DIR="$test_tmp/hooks" \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_REBUILD_LOCK="$test_tmp/rebuild.lock" \
    OMARCHY_LIMINE_CONFIG="$test_tmp/limine.conf" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_PACMAN_LOCK="$test_tmp/pacman.lck" OMARCHY_PACMAN_LOCAL_DB="$test_tmp/pacman-local" \
    bash "$ROOT/bin/omarchy-boot-rebuild" "$@" >"$test_tmp/out" 2>&1
}

rebuild || fail "a rebuild runs" "$(cat "$test_tmp/out")"
[[ $(sort "$test_tmp/calls") == $(printf '%s\n' "import linux-lts 6.12.9 built for 6.12.9" "import linux-omarchy 7.2.1 built for 7.2.1" \
  "mkinitcpio 6.12.9" "mkinitcpio 7.2.1" sync | sort) ]] || fail "every kernel builds and is imported" "$(cat "$test_tmp/calls")"
pass "without --initramfs every installed kernel builds its initramfs"

rebuild --initramfs "linux-omarchy=$test_tmp/prebuilt.img" || fail "a rebuild with a pre-built initramfs runs" "$(cat "$test_tmp/out")"
grep -qx "import linux-omarchy 7.2.1 from the image" "$test_tmp/calls" || fail "the given initramfs is stored for its kernel" "$(cat "$test_tmp/calls")"
! grep -qx "mkinitcpio 7.2.1" "$test_tmp/calls" || fail "the kernel with a given initramfs doesn't build one" "$(cat "$test_tmp/calls")"
grep -qx "import linux-lts 6.12.9 built for 6.12.9" "$test_tmp/calls" || fail "another kernel still builds" "$(cat "$test_tmp/calls")"
[[ $(tail -1 "$test_tmp/calls") == sync ]] || fail "the images are published" "$(cat "$test_tmp/calls")"
[[ -s $test_tmp/prebuilt.img ]] || fail "the given initramfs is left in place"
pass "--initramfs stores the given initramfs for that kernel only"

rebuild --initramfs "linux-omarchy=$test_tmp/prebuilt.img" linux-omarchy || fail "a rebuild of one kernel runs" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == $(printf '%s\n' "import linux-omarchy 7.2.1 from the image" sync) ]] ||
  fail "a rebuild of one kernel with a given initramfs only imports it" "$(cat "$test_tmp/calls")"
pass "--initramfs works with a kernel list"

rebuild --initramfs "linux-omarchy=$test_tmp/missing.img" || fail "a rebuild with a missing initramfs runs" "$(cat "$test_tmp/out")"
grep -qx "import linux-omarchy 7.2.1 built for 7.2.1" "$test_tmp/calls" || fail "a missing initramfs is built instead" "$(cat "$test_tmp/calls")"
grep -q "missing; building one" "$test_tmp/out" || fail "a missing initramfs is reported" "$(cat "$test_tmp/out")"
pass "a missing pre-built initramfs falls back to mkinitcpio"

rebuild --initramfs "linux-zen=$test_tmp/prebuilt.img" || fail "a rebuild naming a kernel that isn't installed runs" "$(cat "$test_tmp/out")"
[[ $(grep -c '^mkinitcpio' "$test_tmp/calls") == 2 ]] && ! grep -q 'from the image' "$test_tmp/calls" ||
  fail "a kernel that isn't installed gets nothing and the rest build" "$(cat "$test_tmp/calls")"
grep -q "linux-zen isn't installed" "$test_tmp/out" || fail "the unused initramfs is reported" "$(cat "$test_tmp/out")"
pass "a pre-built initramfs for a kernel that isn't installed is ignored"

for bad in "" linux-omarchy "=$test_tmp/prebuilt.img" "linux-omarchy="; do
  if rebuild --initramfs "$bad"; then
    fail "--initramfs '$bad' is refused"
  fi
done
pass "--initramfs needs PKGBASE=FILE"

mkdir -p "$test_tmp/modules/7.2.2"
echo linux-omarchy >"$test_tmp/modules/7.2.2/pkgbase"
printf 'old kernel\n' >"$test_tmp/modules/7.2.2/vmlinuz"
rebuild --pacman-install <<<"usr/lib/modules/7.2.1/vmlinuz" ||
  fail "the pacman rebuild runs after a kernel downgrade" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == $(printf '%s\n' "mkinitcpio 7.2.1" "import linux-omarchy 7.2.1 built for 7.2.1" sync) ]] ||
  fail "the pacman rebuild imports only the installed version, not the restored running kernel" "$(cat "$test_tmp/calls")"
pass "the pacman rebuild imports only the installed kernel after a downgrade"

for failure in FAIL_KERNEL=6.12.9 FAIL_SYNC_STEP=import FAIL_SYNC_STEP=sync; do
  if (
    export "$failure"
    rebuild --pacman-install </dev/null
  ); then
    fail "a failed pacman rebuild exits successfully ($failure)"
  fi
  grep -qx 'omarchy-boot-rebuild: pacman install hook failed' "$test_tmp/out" ||
    fail "a failed pacman rebuild produces no failure marker ($failure)" "$(<"$test_tmp/out")"
done
pass "the pacman rebuild reports build, import and sync failures"

# omarchy-boot-switch install hands its --initramfs options to the rebuild.
run_boot_go_test '^TestInstallFreshAndRevert$' \
  "omarchy-boot-switch install passes --initramfs to the rebuild"

# Importing a pre-built initramfs touches $STORE/prebuilt-initramfs; --prebuilt
# rebuilds and clears the marker, and is a no-op once cleared or while pacman runs.
rm -f "$test_tmp/store/prebuilt-initramfs"
rebuild --initramfs "linux-omarchy=$test_tmp/prebuilt.img" || fail "rebuild with pre-built initramfs runs" "$(cat "$test_tmp/out")"
[[ -e $test_tmp/store/prebuilt-initramfs ]] || fail "importing a pre-built initramfs creates the marker"
touch "$test_tmp/pacman.lck"
rebuild --prebuilt || fail "--prebuilt defers cleanly while pacman holds db.lck" "$(cat "$test_tmp/out")"
[[ ! -s $test_tmp/calls && -e $test_tmp/store/prebuilt-initramfs ]] ||
  fail "--prebuilt skips rebuild and preserves marker while pacman runs" "$(cat "$test_tmp/calls")"
rm -f "$test_tmp/pacman.lck"
rebuild --prebuilt || fail "--prebuilt rebuilds when marker is present" "$(cat "$test_tmp/out")"
[[ ! -e $test_tmp/store/prebuilt-initramfs ]] || fail "--prebuilt clears marker after rebuilding"
rebuild --prebuilt || fail "--prebuilt is a no-op once marker is cleared" "$(cat "$test_tmp/out")"
[[ ! -s $test_tmp/calls ]] || fail "--prebuilt skips work when marker is absent" "$(cat "$test_tmp/calls")"
pass "pre-built initramfs marker is set on import, deferred on pacman, and cleared by --prebuilt"

# If a pacman transaction starts while mkinitcpio runs, --prebuilt discards the
# image without importing and keeps the marker for the next boot.
touch "$test_tmp/store/prebuilt-initramfs"
cat >"$test_tmp/bin/mkinitcpio-overlap" <<SH
#!/bin/bash
touch "$test_tmp/pacman.lck"
exec "$test_tmp/bin/mkinitcpio" "\$@"
SH
chmod +x "$test_tmp/bin/mkinitcpio-overlap"
: >"$test_tmp/calls"
env PATH="$test_tmp/bin:$PATH" CALLS="$test_tmp/calls" OMARCHY_BOOT_MODULES="$test_tmp/modules" \
  OMARCHY_BOOT_MKINITCPIO="$test_tmp/bin/mkinitcpio-overlap" OMARCHY_BOOT_HOOKS_DIR="$test_tmp/hooks" \
  OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_REBUILD_LOCK="$test_tmp/rebuild.lock" \
  OMARCHY_PACMAN_LOCK="$test_tmp/pacman.lck" OMARCHY_PACMAN_LOCAL_DB="$test_tmp/pacman-local" \
  bash "$ROOT/bin/omarchy-boot-rebuild" --prebuilt >"$test_tmp/out" 2>&1 ||
  fail "--prebuilt defers cleanly when pacman starts mid-build" "$(cat "$test_tmp/out")"
rm -f "$test_tmp/pacman.lck"
! grep -q '^import ' "$test_tmp/calls" && [[ -e $test_tmp/store/prebuilt-initramfs ]] ||
  fail "--prebuilt discards build and preserves marker when pacman overlaps mkinitcpio" "$(cat "$test_tmp/calls")"
pass "--prebuilt discards build and keeps marker when pacman overlaps mkinitcpio"

# confirm() schedules a background rebuild on the first live boot when the
# pre-built marker is present, and skips snapshots and unprovisioned roots.
run_boot_go_test '^TestConfirmPrebuiltRebuildScheduling$' \
  "omarchy-boot-switch confirm schedules background rebuild for pre-built initramfs"

# aarch64 signed kernel (linux-omarchy-efi-signed): vmlinuz.efi.signed beside
# raw vmlinuz is passed as the optional 5th import argument and triggers
# --pacman-install for that kernel alone.
printf 'signed-systemd-stub-pe\n' >"$test_tmp/modules/7.2.1/vmlinuz.efi.signed"
rebuild --pacman-install <<<"usr/lib/modules/7.2.1/vmlinuz.efi.signed" ||
  fail "pacman rebuild runs on vmlinuz.efi.signed trigger" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == $(printf '%s\n' "mkinitcpio 7.2.1" "import linux-omarchy 7.2.1 built for 7.2.1 signed=$test_tmp/modules/7.2.1/vmlinuz.efi.signed" sync) ]] ||
  fail "vmlinuz.efi.signed trigger rebuilds only that kernel and passes signed kernel to import" "$(cat "$test_tmp/calls")"
rebuild --initramfs "linux-omarchy=$test_tmp/prebuilt.img" linux-omarchy ||
  fail "prebuilt import passes signed kernel when present" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == $(printf '%s\n' "import linux-omarchy 7.2.1 from the image signed=$test_tmp/modules/7.2.1/vmlinuz.efi.signed" sync) ]] ||
  fail "prebuilt import forwards vmlinuz.efi.signed as 5th argument" "$(cat "$test_tmp/calls")"
rm -f "$test_tmp/modules/7.2.1/vmlinuz.efi.signed"
pass "omarchy-boot-rebuild passes vmlinuz.efi.signed to import and handles its pacman trigger"

cat >"$test_tmp/bin/depmod" <<'SH'
#!/bin/bash
echo "depmod $1" >>"$CALLS"
printf 'index\n' | tee "$OMARCHY_BOOT_MODULES/$1/modules.dep.bin" >"$OMARCHY_BOOT_MODULES/$1/modules.alias.bin"
SH
cat >"$test_tmp/bin/limine-mkinitcpio" <<'SH'
#!/bin/bash
echo "limine-mkinitcpio $*" >>"$CALLS"
[[ ${TEST_LIMINE_FAIL:-0} == 0 ]] || exit 1
cat "$OMARCHY_LIMINE_CONFIG.rebuilt" >"$OMARCHY_LIMINE_CONFIG"
SH
cat >"$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
if [[ $2 == "PARTUUID" ]]; then
  [[ ${TEST_BOOT_UNMOUNTED:-0} == 0 ]] || exit 1
  echo abcd-1234
else
  echo btrfs
fi
SH
chmod +x "$test_tmp/bin/depmod" "$test_tmp/bin/limine-mkinitcpio" "$test_tmp/bin/findmnt"
export TEST_BACKENDS=limine TARGET_OS_NAME=Omarchy
for image in omarchy.efi vmlinuz initramfs; do
  echo image >"$test_tmp/$image"
done
echo 0123456789abcdef0123456789abcdef >"$test_tmp/machine-id"
cat >"$test_tmp/limine.conf" <<'CONF'
/+Omarchy
comment: machine-id=0123456789abcdef0123456789abcdef order-priority=50
  //linux-omarchy
  comment: Kernel version: 7.2.1
  comment: kernel-id=linux-omarchy
  protocol: efi
  path: boot():/omarchy.efi#abc
  //linux-lts
  comment: Kernel version: 6.12.9
  comment: kernel-id=linux-lts
  protocol: linux
  path: boot():/vmlinuz
  module_path: boot():/initramfs
  //Snapshots
    ///linux-omarchy
    comment: Kernel version: 7.2.2
    comment: kernel-id=linux-omarchy
    protocol: efi
    path: boot():/omarchy.efi
/+Omarchy
comment: machine-id=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
  //Other Linux
  comment: Kernel version: 7.2.3
  comment: kernel-id=linux-omarchy
  protocol: efi
  path: boot():/omarchy.efi
CONF
cp "$test_tmp/limine.conf" "$test_tmp/limine.conf.rebuilt"
echo different-pkgbase >"$test_tmp/modules/6.12.9/pkgbase"
for index in modules.dep.bin modules.alias.bin; do
  printf 'index\n' >"$test_tmp/modules/6.12.9/$index"
done

cat >"$test_tmp/dkms" <<'SH'
#!/bin/bash
echo "dkms $*" >>"$CALLS"
cat >>"$CALLS"
echo "==> ERROR: Missing 6.12.9 kernel headers for module wifi/1." >&2
[[ ${TEST_DKMS_FAIL:-0} == 0 ]] || echo "==> WARNING: dkms install exited 10" >&2
SH
chmod +x "$test_tmp/dkms"
sed -i 's/Kernel version: 7\.2\.1/Kernel version: 7.2.0/' "$test_tmp/limine.conf"
if (export TEST_DKMS_FAIL=1; rebuild --recover-limine); then
  fail "a failed driver build must still be reported when the hook exits successfully"
fi
targets=$'dkms -D install\nusr/lib/modules/6.12.9/modules.order\nusr/lib/modules/7.2.1/modules.order'
repairs="$targets"$'\ndepmod 6.12.9\ndepmod 7.2.1\nlimine-mkinitcpio linux-lts linux-omarchy'
[[ $(<"$test_tmp/calls") == "$repairs" && -s $test_tmp/modules/7.2.1/modules.dep.bin && -e $test_tmp/store/limine-recovery-pending ]] ||
  fail "a failed DKMS install must leave a retry marker but still repair indexes and boot images" "$(cat "$test_tmp/calls")"

cmp -s "$test_tmp/limine.conf" "$test_tmp/limine.conf.rebuilt" || fail "the stale live boot entry was not repaired"

sed -i 's/Kernel version: 7\.2\.1/Kernel version: 7.2.0/' "$test_tmp/limine.conf.rebuilt"
if (export TEST_DKMS_FAIL=1; rebuild --recover-limine); then
  fail "a stale boot entry must fail recovery"
fi
grep -q 'Limine did not publish a boot entry for linux-omarchy 7.2.1' "$test_tmp/out" ||
  fail "a DKMS failure must not skip boot entry verification" "$(cat "$test_tmp/out")"
sed -i 's/Kernel version: 7\.2\.0/Kernel version: 7.2.1/' "$test_tmp/limine.conf.rebuilt"

rebuild --recover-limine || fail "missing headers alone must not block recovery after a successful image build" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == "$repairs" && ! -e $test_tmp/store/limine-recovery-pending ]] ||
  fail "recovery must retry both kernels and clear the marker after verification" "$(cat "$test_tmp/calls")"
grep -Fxq '==> WARNING: Missing 6.12.9 kernel headers for module wifi/1.' "$test_tmp/out" || fail "missing headers must stay visible"
pass "Limine recovery repairs boot images despite a DKMS failure and retries the failed build"

rm "$test_tmp/modules/7.2.1/modules.dep.bin"
if (export TEST_LIMINE_FAIL=1; rebuild --recover-limine); then
  fail "Limine recovery reports a failed image build"
fi
[[ -s $test_tmp/modules/7.2.1/modules.dep.bin && -e $test_tmp/store/limine-recovery-pending ]] ||
  fail "Limine recovery leaves a record after indexing succeeds and the image fails"

rm "$test_tmp/dkms"

rebuild --recover-limine || fail "Limine recovery retries the image build with the indexes already present" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == "limine-mkinitcpio linux-lts linux-omarchy" && ! -e $test_tmp/store/limine-recovery-pending ]] ||
  fail "Limine recovery rebuilds installed kernels only and clears the marker on success" "$(cat "$test_tmp/calls")"
rebuild --recover-limine && [[ ! -s $test_tmp/calls ]] || fail "Limine recovery skips a healthy installation" "$(cat "$test_tmp/calls")"
pass "Limine recovery retries a failed image build even after the missing module indexes are repaired"

sed -i 's/Kernel version: 7.2.1/Kernel version: 7.2.0/' "$test_tmp/limine.conf"
rebuild --recover-limine || fail "Limine recovery repairs a stale boot entry after depmod already ran" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == "limine-mkinitcpio linux-lts linux-omarchy" ]] ||
  fail "Limine recovery rebuilds stale boot entries even when module indexes exist" "$(cat "$test_tmp/calls")"
pass "a stale live entry triggers recovery even when all module indexes exist"

# Leave matching versions in the snapshot and the other installation only.
sed -i -e '/^  \/\/linux-omarchy$/,+4d' -e 's/Kernel version: 7\.2\.[23]/Kernel version: 7.2.1/' "$test_tmp/limine.conf"
rebuild --recover-limine || fail "Limine recovery repairs a missing live entry" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == "limine-mkinitcpio linux-lts linux-omarchy" ]] ||
  fail "snapshot and other installations' entries do not satisfy a missing live boot entry" "$(cat "$test_tmp/calls")"
pass "a missing live entry triggers recovery even with matching snapshot and other installations' entries"

# An old sealed image with a matching title must not mask the live menu.
sed '/machine-id=0123456789abcdef/d' "$test_tmp/limine.conf" >"$test_tmp/clone"
sed -i 's/7.2.1/7.2.0/' "$test_tmp/limine.conf"
cat "$test_tmp/clone" >>"$test_tmp/limine.conf"
rebuild --recover-limine && [[ -s $test_tmp/calls ]] || fail "explicit machine id takes priority over a matching VM menu"
sed -i '/machine-id=0123456789abcdef/d' "$test_tmp/limine.conf"
rebuild --recover-limine && [[ ! -s $test_tmp/calls ]] || fail "a sealed VM uses its named menu without rebuilding"
rm "$test_tmp/limine.conf"
rebuild --recover-limine && [[ -s $test_tmp/limine.conf ]] || fail "rebuild an interrupted menu replacement"
for image in omarchy.efi vmlinuz initramfs; do
  : >"$test_tmp/$image"
  if rebuild --recover-limine || [[ ! -e $test_tmp/store/limine-recovery-pending ]]; then
    fail "an empty $image must fail even when the hook refreshes the menu"
  fi
  echo image >"$test_tmp/$image"
  rebuild --recover-limine || fail "retry after restoring $image"
done
pass "Limine checks the referenced UKI or both split images and can replace a lost menu"

# A microcode module is not the initramfs. A separate boot partition uses
# uuid() on current installations and guid() on earlier ones.
export OMARCHY_LIMINE_BOOT_PATH="$test_tmp/boot"
mkdir "$test_tmp/boot"
for image in vmlinuz initramfs microcode.img; do
  echo image >"$test_tmp/boot/$image"
done
sed -i -e 's|boot():/vmlinuz|uuid(abcd-1234):/vmlinuz|' -e 's|boot():/initramfs|guid(abcd-1234):/microcode.img|' "$test_tmp/limine.conf"
cp "$test_tmp/limine.conf" "$test_tmp/limine.conf.rebuilt"
if rebuild --recover-limine; then
  fail "microcode alone must not satisfy the split image check"
fi
sed -i '/microcode.img/a\  module_path: uuid(other):/initramfs' "$test_tmp/limine.conf.rebuilt"
if rebuild --recover-limine; then
  fail "the initramfs must be on the referenced partition"
fi
sed -i 's/uuid(other)/uuid(abcd-1234)/' "$test_tmp/limine.conf.rebuilt"
rebuild --recover-limine || fail "split images on the configured boot partition" "$(cat "$test_tmp/out")"
pass "Limine checks the initramfs and resolves the separate boot partition"

export MKINITCPIO_FALLBACK=linux-omarchy
if rebuild --recover-limine; then
  fail "the normal kernel cannot stand in for its enabled fallback"
fi
echo image >"$test_tmp/fallback.efi"
sed -i '/^  \/\/Snapshots/i\  //Fallback\n  comment: Kernel version: 7.2.1 fallback\n  comment: kernel-id=linux-omarchy-fallback\n  protocol: efi\n  path: boot():/fallback.efi' "$test_tmp/limine.conf.rebuilt"
rebuild --recover-limine || fail "the configured fallback was not recognized" "$(cat "$test_tmp/out")"
rebuild --recover-limine && [[ ! -s $test_tmp/calls ]] || fail "a healthy fallback needs no rebuild"
sed -i 's/7.2.1 fallback/7.2.0 fallback/' "$test_tmp/limine.conf"
export TEST_BACKENDS=$'limine\nsystemd-boot'
if (export FAIL_SYNC_STEP=sync; rebuild --recover-limine) || [[ ! -e $test_tmp/store/limine-recovery-pending ]]; then
  fail "a stale fallback triggers both builds and failure to publish the trial leaves a retry pending"
fi
rebuild --recover-limine && grep -qx sync "$test_tmp/calls" && [[ ! -e $test_tmp/store/limine-recovery-pending ]] ||
  fail "trial recovery republishes the systemd-boot images before clearing the marker" "$(cat "$test_tmp/calls")"
pass "recovery covers the selected fallback and the managed systemd-boot trial"

# Pacman can stop between the two hooks, leaving only the trial image stale.
mkdir -p "$test_tmp/store/current"/{linux-omarchy,different-pkgbase}
echo KVER=7.2.1 >"$test_tmp/store/current/linux-omarchy/manifest"
echo KVER=6.12.8 >"$test_tmp/store/current/different-pkgbase/manifest"
if (export FAIL_SYNC_STEP=sync; rebuild --recover-limine) || [[ -e $test_tmp/store/limine-recovery-pending ]]; then
  fail "failed trial publication does not mark Limine for a rebuild"
fi
rebuild --recover-limine && grep -qx sync "$test_tmp/calls" && ! grep -q limine-mkinitcpio "$test_tmp/calls" ||
  fail "a stale trial alone rebuilds systemd-boot without touching healthy Limine images" "$(cat "$test_tmp/calls")"
echo KVER=6.12.9 >"$test_tmp/store/current/different-pkgbase/manifest"
rebuild --recover-limine && [[ ! -s $test_tmp/calls ]] || fail "healthy dual loaders skip both rebuilds"
pass "trial recovery catches an interruption between boot hooks"

if (export TEST_BOOT_UNMOUNTED=1; rebuild --recover-limine) ||
  ! grep -Fq "$test_tmp/boot" "$test_tmp/out" || [[ -s $test_tmp/calls ]]; then
  fail "a missing boot partition is identified before attempting repairs" "$(cat "$test_tmp/out")"
fi
pass "recovery names an unavailable split boot partition"

echo KVER=6.12.8 >"$test_tmp/store/current/different-pkgbase/manifest"
if (export TEST_BUILDER=mkinitcpio-overlap; rebuild --recover-limine) || grep -Eq '^(import |sync$)' "$test_tmp/calls"; then
  fail "a concurrent package change must stop trial recovery before import or publication" "$(cat "$test_tmp/calls")"
fi
rm "$test_tmp/pacman.lck"
pass "trial recovery discards a build that overlaps pacman"

export TEST_BACKENDS=limine
echo linux-aarch64 >"$test_tmp/modules/6.12.9/.owned"
rm "$test_tmp/modules/6.12.9"/{pkgbase,vmlinuz}
sed -i 's/linux-lts/linux-aarch64/g' "$test_tmp/limine.conf.rebuilt"
cat >"$test_tmp/arm-shim" <<'SH'
#!/bin/bash
read -r target
echo "shim $target" >>"$CALLS"
[[ ${TEST_SHIM_SKIP:-0} == 0 ]] || exit 0
echo linux-aarch64 >"$OMARCHY_BOOT_MODULES/6.12.9/pkgbase"
echo image >"$OMARCHY_BOOT_MODULES/6.12.9/vmlinuz"
exit "${TEST_SHIM_EXIT:-0}"
SH
chmod +x "$test_tmp/arm-shim"
if (export TEST_SHIM_SKIP=1; rebuild --recover-limine) || grep -q limine-mkinitcpio "$test_tmp/calls"; then
  fail "an ARM kernel without a usable image must stop before rebuilding"
fi
rebuild --recover-limine && [[ $(head -1 "$test_tmp/calls") == "shim usr/lib/modules/6.12.9/" ]] ||
  fail "an interrupted ARM install must finish the shim before the image build" "$(cat "$test_tmp/calls")"
pass "ARM recovery replays the kernel metadata hook and checks its output"

rm "$test_tmp/modules/6.12.9"/{pkgbase,vmlinuz,modules.dep.bin}
(export TEST_SHIM_EXIT=1; rebuild --recover-limine) && grep -qx 'depmod 6.12.9' "$test_tmp/calls" &&
  grep -q '^limine-mkinitcpio ' "$test_tmp/calls" || fail "retry the shim's early rebuild after repairing indexes" "$(cat "$test_tmp/calls")"
pass "ARM recovery finishes the rebuild after the hook writes metadata but fails to build"

# load_config falls back to ESP_PATH when the boot UUID lookup fails.
if (unset OMARCHY_LIMINE_BOOT_PATH; rebuild --recover-limine) ||
  ! grep -Fq 'partition UUID' "$test_tmp/out" || [[ -s $test_tmp/calls ]]; then
  fail "a split boot menu must not be rebuilt on the ESP after the partition lookup failed" "$(cat "$test_tmp/out")"
fi
pass "recovery rejects an unresolved boot partition in the live menu"
