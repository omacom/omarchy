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
if [[ ${INTERRUPT_BUILD:-} == "1" ]]; then
  kill -TERM "$PPID"
  exit 1
fi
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
echo systemd-boot
SH
cat >"$test_tmp/bin/pacman" <<'SH'
#!/bin/bash
[[ $1 == "-Qo" && $2 == "--" && $3 == */modules.builtin && -f ${3%modules.builtin}.owned ]]
SH
chmod +x "$test_tmp/bin/"*

for kernel in linux-omarchy:7.2.1 linux-lts:6.12.9; do
  mkdir -p "$test_tmp/modules/${kernel#*:}"
  echo "${kernel%%:*}" >"$test_tmp/modules/${kernel#*:}/pkgbase"
  touch "$test_tmp/modules/${kernel#*:}/.owned"
  printf 'k\n' >"$test_tmp/modules/${kernel#*:}/vmlinuz"
done
printf 'from the image\n' >"$test_tmp/prebuilt.img"

rebuild() {
  : >"$test_tmp/calls"
  env PATH="$test_tmp/bin:$PATH" CALLS="$test_tmp/calls" OMARCHY_BOOT_MODULES="$test_tmp/modules" \
    OMARCHY_BOOT_MKINITCPIO="$test_tmp/bin/mkinitcpio" OMARCHY_BOOT_HOOKS_DIR="$test_tmp/hooks" \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_REBUILD_LOCK="$test_tmp/rebuild.lock" \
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

# Failed systemd-boot rebuilds persist $STORE/rebuild-failed (per-kernel or *)
# until the affected kernel or all kernels rebuild cleanly; --prebuilt deferral
# never creates or clears it.
failed_marker="$test_tmp/store/rebuild-failed"
rm -f "$failed_marker"

for hook in --pacman-install --pacman-remove; do
  (
    flock 9
    if OMARCHY_BOOT_REBUILD_LOCK_WAIT=0 rebuild "$hook" </dev/null; then
      fail "$hook must fail when another rebuild holds the lock"
    fi
  ) 9>"$test_tmp/rebuild.lock"
  rebuild linux-lts || fail "a targeted rebuild after lock contention succeeds"
  [[ -f $failed_marker && $(<"$failed_marker") == "*" ]] || fail "a targeted rebuild lost the missed $hook"
  rebuild || fail "a full rebuild recovers after lock contention"
  [[ ! -e $failed_marker && ! -e $test_tmp/store/rebuild-missed ]] || fail "full rebuild left $hook pending"
done
pass "a missed pacman hook requires a full rebuild after the lock is released"

if INTERRUPT_BUILD=1 rebuild --pacman-install </dev/null; then
  fail "an interrupted install hook must fail"
fi
[[ -s $failed_marker ]] || fail "an interrupted rebuild must block a retry from accepting the old image"
rebuild || fail "a full rebuild recovers after interruption" "$(cat "$test_tmp/out")"
[[ ! -e $failed_marker ]] || fail "a successful rebuild clears the interrupted build"

# Single kernel mkinitcpio failure records that kernel; rebuilding that kernel clears it.
if FAIL_KERNEL=6.12.9 rebuild --pacman-install </dev/null; then
  fail "mkinitcpio failure must exit non-zero"
fi
[[ -f $failed_marker && $(<"$failed_marker") == "linux-lts" ]] ||
  fail "mkinitcpio failure must persist the failed kernel" "$(cat "$failed_marker" 2>/dev/null || echo missing)"

# A subsequent import failure on linux-omarchy accumulates alongside linux-lts.
if FAIL_SYNC_STEP=import rebuild linux-omarchy; then
  fail "import failure must exit non-zero"
fi
[[ $(<"$failed_marker") == $(printf "%s\n" linux-lts linux-omarchy) ]] ||
  fail "import failure must accumulate failed kernels" "$(cat "$failed_marker" 2>/dev/null || echo missing)"

# Rebuilding only linux-lts removes linux-lts and leaves linux-omarchy pending.
rebuild linux-lts || fail "rebuilding linux-lts succeeds" "$(cat "$test_tmp/out")"
[[ $(<"$failed_marker") == "linux-omarchy" ]] ||
  fail "rebuilding one failed kernel must keep the other pending" "$(cat "$failed_marker" 2>/dev/null || echo missing)"

# Rebuilding linux-omarchy removes the marker completely.
rebuild linux-omarchy || fail "rebuilding linux-omarchy succeeds" "$(cat "$test_tmp/out")"
[[ ! -e $failed_marker ]] ||
  fail "rebuilding the last failed kernel must clear rebuild-failed" "$(cat "$failed_marker")"

# sync failure records "*"; single-kernel rebuild keeps "*"; full rebuild clears it.
if FAIL_SYNC_STEP=sync rebuild linux-omarchy; then
  fail "sync failure must exit non-zero"
fi
[[ $(<"$failed_marker") == "*" ]] ||
  fail "sync failure must record *" "$(cat "$failed_marker" 2>/dev/null || echo missing)"
rebuild linux-omarchy || fail "single-kernel rebuild after sync failure runs" "$(cat "$test_tmp/out")"
[[ $(<"$failed_marker") == "*" ]] ||
  fail "single-kernel rebuild must not clear * marker" "$(cat "$failed_marker" 2>/dev/null || echo missing)"
rebuild || fail "full rebuild after sync failure runs" "$(cat "$test_tmp/out")"
[[ ! -e $failed_marker ]] ||
  fail "full rebuild must clear * marker" "$(cat "$failed_marker")"

if FAIL_SYNC_STEP=sync rebuild --pacman-remove; then
  fail "a failed kernel removal sync must fail the hook"
fi
[[ -f $failed_marker && $(<"$failed_marker") == "*" ]] || fail "a failed removal sync must require a full rebuild"
rebuild || fail "a full rebuild recovers after a failed removal sync" "$(cat "$test_tmp/out")"

# Pre-hook failure (exit >= 100) persists the marker too.
cat >"$test_tmp/hooks/50-fail" <<'HOOK'
#!/bin/bash
exit 100
HOOK
chmod +x "$test_tmp/hooks/50-fail"
if rebuild linux-lts; then
  fail "pre-hook failure for one kernel must exit non-zero"
fi
[[ $(<"$failed_marker") == "linux-lts" ]] ||
  fail "pre-hook failure for one kernel must record that kernel" "$(cat "$failed_marker" 2>/dev/null || echo missing)"
if rebuild; then
  fail "pre-hook failure for full rebuild must exit non-zero"
fi
[[ $(<"$failed_marker") == "*" ]] ||
  fail "pre-hook failure for full rebuild must record *" "$(cat "$failed_marker" 2>/dev/null || echo missing)"
rm -f "$test_tmp/hooks/50-fail"
rebuild || fail "full rebuild after removing failing hook succeeds" "$(cat "$test_tmp/out")"
[[ ! -e $failed_marker ]] ||
  fail "full rebuild clears pre-hook failure marker" "$(cat "$failed_marker")"

# --prebuilt deferring on pacman lock or mid-build overlap does not create rebuild-failed.
touch "$test_tmp/store/prebuilt-initramfs" "$test_tmp/pacman.lck"
rebuild --prebuilt || fail "--prebuilt defers cleanly on pacman.lck" "$(cat "$test_tmp/out")"
[[ ! -e $failed_marker ]] || fail "--prebuilt deferral on lock must not create rebuild-failed"
rm -f "$test_tmp/pacman.lck"
cat >"$test_tmp/bin/mkinitcpio-overlap-fail" <<SH
#!/bin/bash
touch "$test_tmp/pacman.lck"
exit 1
SH
chmod +x "$test_tmp/bin/mkinitcpio-overlap-fail"
env PATH="$test_tmp/bin:$PATH" CALLS="$test_tmp/calls" OMARCHY_BOOT_MODULES="$test_tmp/modules" \
  OMARCHY_BOOT_MKINITCPIO="$test_tmp/bin/mkinitcpio-overlap-fail" OMARCHY_BOOT_HOOKS_DIR="$test_tmp/hooks" \
  OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_REBUILD_LOCK="$test_tmp/rebuild.lock" \
  OMARCHY_PACMAN_LOCK="$test_tmp/pacman.lck" OMARCHY_PACMAN_LOCAL_DB="$test_tmp/pacman-local" \
  bash "$ROOT/bin/omarchy-boot-rebuild" --prebuilt >"$test_tmp/out" 2>&1 ||
  fail "--prebuilt defers cleanly when pacman overlaps a failing mkinitcpio" "$(cat "$test_tmp/out")"
rm -f "$test_tmp/pacman.lck" "$test_tmp/store/prebuilt-initramfs"
[[ ! -e $failed_marker ]] || fail "--prebuilt overlap must not create rebuild-failed"
# Marker without trailing newline and whitespace-only marker are preserved on partial rebuilds.
printf 'linux-omarchy' >"$failed_marker"
rebuild linux-lts || fail "rebuilding linux-lts with unterminated marker runs" "$(cat "$test_tmp/out")"
[[ -f $failed_marker && $(<"$failed_marker") == "linux-omarchy" ]] ||
  fail "unterminated rebuild-failed entry must not be dropped on partial rebuild" "$(cat "$failed_marker" 2>/dev/null || echo missing)"
printf '\n' >"$failed_marker"
rebuild linux-lts || fail "rebuilding linux-lts with newline-only marker runs" "$(cat "$test_tmp/out")"
[[ -f $failed_marker && $(<"$failed_marker") == "*" ]] ||
  fail "newline-only rebuild-failed marker must be treated as * on partial rebuild" "$(cat "$failed_marker" 2>/dev/null || echo missing)"
rebuild || fail "full rebuild clears normalized * marker" "$(cat "$test_tmp/out")"
[[ ! -e $failed_marker ]] ||
  fail "full rebuild must clear normalized * marker" "$(cat "$failed_marker")"
pass "omarchy-boot-rebuild persists rebuild-failed across failures and clears it only when rebuilt"
