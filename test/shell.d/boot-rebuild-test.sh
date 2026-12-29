#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-rebuild on systemd-boot builds an initramfs per installed kernel
# and stores it as a boot image. --initramfs PKGBASE=FILE stores a given one
# for that kernel instead (the installer's, from its root image) and touches
# $STORE/prebuilt-initramfs so --prebuilt rebuilds it in the background after
# the first boot; every other kernel still builds, and so does that one when the
# file is missing. omarchy-boot-switch install passes --initramfs through, and
# confirm schedules --prebuilt on active live boots.

# Query with a PATH that cannot discover or build anything. A legacy helper
# rejects the invalid import operand, rather than interpreting a new flag as a
# kernel selection and post-hoc recording untouched inputs.
[[ $(PATH=/nonexistent /bin/bash "$ROOT/bin/omarchy-boot-rebuild" --initramfs --capabilities) == mica-input-tracking-v1 ]] || fail "rebuild ABI query must work without discovery/build tools"
pass "rebuild ABI query is read-only before backend discovery"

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
printf 'built for %s\n' "$kver" >"$out"
SH
cat >"$test_tmp/bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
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

# A Googlebook boots neither loader: the board tool rebuilds and writes its
# images directly, then compares the partitions with what it built.
googlebook_bin="$test_tmp/googlebook-bin"
mkdir -p "$googlebook_bin"
cat >"$googlebook_bin/omarchy-googlebook-boot" <<'SH'
#!/bin/bash
echo "googlebook-boot $*" >>"$CALLS"
if [[ $1 == "rebuild" && ${MUTATE_INPUTS:-0} == 1 ]]; then
  echo 'HOOKS=(base changed)' >"$OMARCHY_INITCPIO_ROOT/etc/mkinitcpio.conf.d/test.conf"
fi
[[ $1 != "verify" ]] || exit "${GOOGLEBOOK_VERIFY_STATUS:-0}"
SH
cat >"$googlebook_bin/omarchy-lifecycle-dispatch" <<'SH'
#!/bin/bash
[[ $1 != --resolve ]] || exit "${MISSING_GOOGLEBOOK_BOOT:-0}"
echo "dispatch $*" >>"$CALLS"
SH
cat >"$googlebook_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
exit_status=${BACKEND_STATUS:-0}
(( exit_status == 0 )) || exit "$exit_status"
echo none
SH
cat >"$googlebook_bin/omarchy-hw-platform" <<'SH'
#!/bin/bash
exit_status=${DISCOVERY_STATUS:-0}
(( exit_status == 0 )) || exit "$exit_status"
echo aarch64-googlebook
SH
cat >"$googlebook_bin/omarchy-hw-aarch64-googlebook" <<'SH'
#!/bin/bash
platform=$(omarchy-hw-platform) || exit $?
[[ $platform == "aarch64-googlebook" ]]
SH
chmod +x "$googlebook_bin/"*
ln -s "$ROOT/bin/omarchy-boot-sync-initcpio" "$googlebook_bin/omarchy-boot-sync-initcpio"
mkdir -p "$test_tmp/initcpio/etc/mkinitcpio.conf.d"
echo 'HOOKS=(base)' >"$test_tmp/initcpio/etc/mkinitcpio.conf.d/test.conf"
input_state="$test_tmp/initcpio/var/lib/omarchy/initcpio.sha256"
check_inputs() {
  OMARCHY_INITCPIO_ROOT="$test_tmp/initcpio" "$ROOT/bin/omarchy-boot-sync-initcpio" --check
}
rebuild_googlebook() {
  : >"$test_tmp/calls"
  env PATH="$googlebook_bin:$test_tmp/bin:$PATH" CALLS="$test_tmp/calls" OMARCHY_BOOT_MODULES="$test_tmp/modules" \
    OMARCHY_BOOT_MKINITCPIO="$googlebook_bin/mkinitcpio" OMARCHY_BOOT_HOOKS_DIR="$test_tmp/hooks" \
    OMARCHY_INITCPIO_ROOT="$test_tmp/initcpio" OMARCHY_BOOT_REBUILD_LOCK="$test_tmp/googlebook-rebuild.lock" \
    bash "$ROOT/bin/omarchy-boot-rebuild" "$@" >"$test_tmp/out" 2>&1
}
rebuild_googlebook || fail "a Googlebook rebuild runs" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == $'googlebook-boot rebuild\ngooglebook-boot verify' ]] || fail "a Googlebook invokes the board rebuild tool only" "$(cat "$test_tmp/calls")"
check_inputs || fail "a successful Mica build records its consumed input digest"
old_hash=$(<"$input_state")
if MUTATE_INPUTS=1 rebuild_googlebook; then
  fail "Mica must reject inputs edited after the board tool reads them" "$(cat "$test_tmp/out")"
fi
[[ $(<"$input_state") == "$old_hash" && -e $input_state.pending ]] || fail "a changed-input build cannot acknowledge the new hash"
if check_inputs 2>/dev/null; then fail "a changed-input build cannot verify"; fi
# Even returning the source files to the previously recorded bytes cannot hide
# a failed attempt; only a new successful rebuild clears its pending marker.
echo 'HOOKS=(base)' >"$test_tmp/initcpio/etc/mkinitcpio.conf.d/test.conf"
if check_inputs 2>/dev/null; then fail "reverted inputs cannot hide an unfinished build"; fi
rebuild_googlebook || fail "a stable retry succeeds" "$(cat "$test_tmp/out")"
check_inputs && [[ ! -e $input_state.pending ]] || fail "a successful retry clears the pending marker"
pass "Mica records only pre-build inputs and leaves failed or changed-input builds unverified"
if MISSING_GOOGLEBOOK_BOOT=3 rebuild_googlebook; then
  fail "a Googlebook without its required verification entrypoint cannot rebuild"
fi
[[ ! -s $test_tmp/calls ]] || fail "a missing boot package stops before the board tool"
if GOOGLEBOOK_VERIFY_STATUS=1 rebuild_googlebook; then
  fail "an unverified Googlebook partition rebuild fails"
fi
if check_inputs 2>/dev/null; then fail "a failed partition verification leaves the build unverified"; fi
rebuild_googlebook || fail "a verified retry succeeds" "$(cat "$test_tmp/out")"
check_inputs || fail "the retry restores input verification"
for discovery_status in 1 126 127; do
  if BACKEND_STATUS=$discovery_status rebuild_googlebook; then
    fail "failed backend discovery cannot report a successful rebuild ($discovery_status)"
  fi
  [[ ! -s $test_tmp/calls ]] || fail "failed backend discovery must run no image writer"
  if DISCOVERY_STATUS=$discovery_status rebuild_googlebook; then
    fail "failed platform discovery on backend none cannot report success ($discovery_status)"
  fi
  [[ ! -s $test_tmp/calls ]] || fail "failed platform discovery must run no image writer"
done
if env PATH="$test_tmp/no-commands" /bin/bash "$ROOT/bin/omarchy-boot-rebuild" >"$test_tmp/out" 2>&1; then
  fail "a missing backend discovery command cannot report a successful rebuild"
fi
rebuild_googlebook linux-lts || fail "a Googlebook rebuild of another kernel runs" "$(cat "$test_tmp/out")"
[[ ! -s $test_tmp/calls ]] || fail "a Googlebook builds nothing for a kernel its firmware doesn't boot" "$(cat "$test_tmp/calls")"
printf '#!/bin/bash\necho "googlebook-boot $*" >>"$CALLS"\nexit 1\n' >"$googlebook_bin/omarchy-googlebook-boot"
if rebuild_googlebook; then
  fail "a failed Googlebook rebuild fails" "$(cat "$test_tmp/out")"
fi
printf '#!/bin/bash\necho x86\n' >"$googlebook_bin/omarchy-hw-platform"
rebuild_googlebook || fail "a machine with no loader that isn't a Googlebook runs" "$(cat "$test_tmp/out")"
[[ ! -s $test_tmp/calls ]] || fail "a machine with no loader that isn't a Googlebook builds nothing" "$(cat "$test_tmp/calls")"
pass "a Googlebook rebuilds through its board tool and verifies the partitions afterward"

# omarchy-boot-switch install hands its --initramfs options to the rebuild.
awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-switch" >"$test_tmp/functions"

install_fresh_with() {
  bash -c '
    set -euo pipefail
    source "$1/functions"
    dir=$1
    ESP=$1/esp BOOT=$1/esp STORE=$1/store TOP=$1/top LOADER_SOURCE=$1/loader.efi FALLBACK=EFI/BOOT/BOOTX64.EFI
    findmnt() { [[ $* != *FSTYPE* ]] || echo vfat; }
    stat() { echo btrfs; }
    mountpoint() { return 1; }
    omarchy-boot-backend() { echo systemd-boot; }
    omarchy-boot-partitions() { :; }
    create_store() { :; }
    adopt_cmdline() { :; }
    install_loader() { :; }
    state_get() { :; }
    state_set() { :; }
    systemctl() { :; }
    systemd-detect-virt() { return 1; }
    omarchy-boot-sync() { :; }
    omarchy-boot-rebuild() { printf "%s\n" "rebuild $*" >"$dir/rebuild"; }
    shift
    install_fresh --no-efi-register --no-fallback "$@"
  ' _ "$test_tmp" "$@"
}

mkdir -p "$test_tmp/esp"
printf 'loader\n' >"$test_tmp/loader.efi"
install_fresh_with || fail "an install without --initramfs runs"
[[ $(<"$test_tmp/rebuild") == "rebuild " ]] || fail "an install without --initramfs rebuilds every kernel" "$(cat "$test_tmp/rebuild")"
install_fresh_with --initramfs "linux-omarchy=/var/lib/omarchy-iso/prebuilt-initramfs.img" --prefer linux-lts ||
  fail "an install with --initramfs runs"
[[ $(<"$test_tmp/rebuild") == "rebuild --initramfs linux-omarchy=/var/lib/omarchy-iso/prebuilt-initramfs.img" ]] ||
  fail "an install passes --initramfs to the rebuild" "$(cat "$test_tmp/rebuild")"
if install_fresh_with --initramfs linux-omarchy 2>/dev/null; then
  fail "an install refuses --initramfs without a file"
fi
pass "omarchy-boot-switch install passes --initramfs to the rebuild"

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
run_confirm() {
  local is_live=$1 prov_key=$2
  rm -f "$test_tmp/scheduled"
  IS_LIVE=$is_live PROV_KEY=$prov_key bash -c '
    set -euo pipefail
    source "$1/functions"
    dir=$1
    STORE=$1/store
    OMARCHY_PROVISIONING_KEY=$PROV_KEY
    live_root() { ((IS_LIVE)); }
    omarchy-boot-sync() { :; }
    systemd-run() { printf "%s\n" "$*" >"$dir/scheduled"; }
    confirm
  ' _ "$test_tmp"
}

printf 'phase=active\n' >"$test_tmp/store/state"
touch "$test_tmp/store/prebuilt-initramfs"
run_confirm 0 "$test_tmp/no-key"
[[ ! -e $test_tmp/scheduled ]] || fail "snapshot boots do not schedule pre-built initramfs rebuild" "$(cat "$test_tmp/scheduled")"
touch "$test_tmp/prov-key"
run_confirm 1 "$test_tmp/prov-key"
[[ ! -e $test_tmp/scheduled ]] || fail "unprovisioned roots do not schedule pre-built initramfs rebuild" "$(cat "$test_tmp/scheduled")"
run_confirm 1 "$test_tmp/no-key"
grep -q -- '/usr/bin/omarchy-boot-rebuild --prebuilt' "$test_tmp/scheduled" ||
  fail "active live boot schedules background --prebuilt rebuild" "$(cat "$test_tmp/scheduled" 2>/dev/null || true)"
pass "omarchy-boot-switch confirm schedules background rebuild for pre-built initramfs"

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
