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

# Limine can skip a kernel after the NVIDIA build fails, blocking the update
# that would replace DKMS with prebuilt drivers. Keep these stubs separate.
(
  test_tmp="$test_tmp/limine"
  mkdir -p "$test_tmp/bin" "$test_tmp/modules/"{6.12.9,7.2.1}/build/include
  printf '#!/bin/bash\necho limine\n' >"$test_tmp/bin/omarchy-boot-backend"
  cat >"$test_tmp/bin/pacman" <<'SH'
#!/bin/bash
[[ $1 == -Qo ]] && exit 0
[[ $1 == -Qql ]] && echo /usr/src/nvidia-620.73.04/dkms.conf
exit 1 # Only one of the two driver packages is installed.
SH
  cat >"$test_tmp/bin/limine-mkinitcpio" <<'SH'
#!/bin/bash
echo "limine $*" >>"$CALLS"
status=0
for kernel in ${SKIPPED:-6.12.9}; do
  if [[ -z ${STILL_FAILS:-} ]] && modinfo -k "$kernel" nvidia; then continue; fi
  echo "==> ERROR: module not found: 'nvidia'" >&2
  echo "ERROR: mkinitcpio failed for kernel $kernel, skipping." >&2
  status=${LIMINE_STATUS:-0}
done
exit "$status"
SH
  cat >"$test_tmp/bin/dkms" <<'SH'
#!/bin/bash
[[ -f $OMARCHY_PACMAN_LOCK ]] || exit 1
if [[ -n ${SURVIVOR:-} ]]; then
  (
    for _ in {1..500}; do
      if [[ -e $CALLS.release ]]; then touch "$CALLS.done"; exit; fi
      sleep 0.02
    done
  ) &
  exit 1
fi
if [[ -n ${INTERRUPT:-} ]]; then
  kill -s "$INTERRUPT" "$PPID"
  exit 1
fi
echo "dkms $* jobs=$OMP_THREAD_LIMIT" >>"$CALLS"
[[ -z ${DKMS_FAIL:-} ]] || exit 10
touch "$CALLS.built-$4"
SH
  printf '#!/bin/bash\n[[ -f $CALLS.built-$2 ]]\n' >"$test_tmp/bin/modinfo"
  chmod +x "$test_tmp/bin/"*
  ln -s /bin/true "$test_tmp/bin/omarchy-boot-sync-initcpio"

  touch "$test_tmp/pacman.lck"
  if rebuild linux-lts || [[ $(<"$test_tmp/calls") != "limine linux-lts" ]]; then
    fail "the pacman hook must report the skip without starting DKMS"
  fi
  rm "$test_tmp/pacman.lck"
  # A power loss leaves both links behind but releases the build's flock.
  lock="$test_tmp/pacman.lck"
  for signal in TERM HUP KILL; do
    if INTERRUPT=$signal rebuild; then fail "interrupted DKMS fails the rebuild"; fi
    if [[ $signal == KILL ]]; then
      [[ $lock -ef $lock.omarchy-nvidia ]] || fail "abrupt exit leaves an identifiable retry lock"
      rebuild --clear-stale-nvidia-lock || fail "recover an abandoned retry lock"
    fi
    [[ ! -e $lock ]] || fail "DKMS interruption leaves no package lock after recovery ($signal)"
  done
  if SURVIVOR=1 rebuild || [[ ! -e $lock ]]; then
    fail "a surviving DKMS child keeps the lock after the parent exits"
  fi
  touch "$test_tmp/calls.release"
  rebuild --clear-stale-nvidia-lock
  [[ -f $test_tmp/calls.done && ! -e $lock ]] || fail "wait for the last driver process before cleanup"
  touch "$lock.omarchy-nvidia"
  ln "$lock.omarchy-nvidia" "$lock"
  (
    flock 9
    if OMARCHY_BOOT_REBUILD_LOCK_WAIT=0 rebuild --clear-stale-nvidia-lock; then
      fail "a busy retry must not let the update proceed"
    fi
    [[ -e $lock ]] || fail "a running driver build keeps its lock"
  ) 9<"$lock"
  rm "$lock"
  touch "$lock"
  rebuild --clear-stale-nvidia-lock
  [[ -e $lock ]] || fail "never remove a replacement pacman lock"
  rm "$lock" "$lock.omarchy-nvidia"
  if DKMS_FAIL=1 rebuild || [[ -e $test_tmp/pacman.lck ]]; then
    fail "a failed driver build must stop the rebuild and release the package lock"
  fi
  rebuild linux-lts || fail "rebuild retries the missing driver for the skipped kernel" "$(<"$test_tmp/out")"
  [[ $(<"$test_tmp/calls") == $(printf '%s\n' "limine linux-lts" "dkms install nvidia/620.73.04 -k 6.12.9 -j 2 jobs=2" "limine linux-lts") ]] ||
    fail "only the skipped kernel is repaired and the original selection is rebuilt" "$(<"$test_tmp/calls")"

  rm "$test_tmp/calls.built-6.12.9"
  SKIPPED="6.12.9 7.2.1" LIMINE_STATUS=1 rebuild || fail "repair both images when Limine exits nonzero"
  grep -q ' -k 6.12.9 ' "$test_tmp/calls" && grep -q ' -k 7.2.1 ' "$test_tmp/calls" ||
    fail "both skipped releases need a driver" "$(<"$test_tmp/calls")"
  rm "$test_tmp"/calls.built-*
  mkdir -p "$test_tmp/modules/6.12.8"
  if SKIPPED="6.12.8 7.2.1" rebuild || [[ ! -f $test_tmp/calls.built-7.2.1 ]] || (( $(grep -c '^limine' "$test_tmp/calls") != 2 )); then
    fail "a kernel without headers still fails but another kernel gets its image" "$(<"$test_tmp/calls")"
  fi
  if STILL_FAILS=1 rebuild || (( $(grep -c '^limine' "$test_tmp/calls") != 2 )); then
    fail "a second skip fails the rebuild without retrying again"
  fi
)
pass "Limine retries a missing NVIDIA driver once outside pacman"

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
