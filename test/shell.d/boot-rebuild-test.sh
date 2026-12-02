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
  echo "import $2 $3 $(<"$5")" >>"$CALLS"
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

# The switch's lock comes before the rebuild's own: a rebuild never holds its
# lock while it waits for a switch, and a switch's own rebuild doesn't wait.
exec 6>"$test_tmp/switch.lock"
flock 6
status=0
OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_REBUILD_LOCK_WAIT=1 rebuild || status=$?
((status != 0)) && grep -q "switch to systemd-boot is busy" "$test_tmp/out" || fail "a rebuild waits for a switch holding its lock" "$(cat "$test_tmp/out")"
OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_TRANSITION=1 OMARCHY_BOOT_REBUILD_LOCK_WAIT=1 rebuild || fail "the switch's own rebuild doesn't wait for the lock it holds" "$(cat "$test_tmp/out")"
flock -u 6
exec 6>&-
pass "a rebuild takes the switch's lock before its own, and a switch's own rebuild doesn't wait"

# Limine's rebuild too, before the backend is even chosen: it rewrites the
# config and route the switch inventories.
printf '#!/bin/bash\necho "limine-mkinitcpio $*" >>"$CALLS"\n' >"$test_tmp/bin/limine-mkinitcpio"
chmod +x "$test_tmp/bin/limine-mkinitcpio"
exec 6>"$test_tmp/switch.lock"
flock 6
status=0
OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_REBUILD_LOCK_WAIT=1 OMARCHY_BOOT_REBUILD_BACKENDS=limine rebuild || status=$?
((status != 0)) && ! grep -q limine-mkinitcpio "$test_tmp/calls" || fail "Limine's rebuild waits for a switch holding its lock" "$(cat "$test_tmp/calls" "$test_tmp/out")"
flock -u 6
exec 6>&-
OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_REBUILD_BACKENDS=limine rebuild || fail "Limine's rebuild runs once the switch is done" "$(cat "$test_tmp/out")"
grep -q limine-mkinitcpio "$test_tmp/calls" || fail "and calls limine-mkinitcpio"
pass "Limine's rebuild takes the switch's lock before the backend is chosen"

# From the switch's package handoff until it has tidied, no rebuild runs on
# either backend, not even one started by a holder of the switch's lock.
for backend in limine systemd-boot; do
  printf 'format=2\nphase=promoted\ncleanup_step=handoff\n' >"$test_tmp/store/state"
  status=0
  OMARCHY_BOOT_TRANSITION=1 OMARCHY_BOOT_REBUILD_BACKENDS=$backend rebuild || status=$?
  ((status != 0)) && [[ ! -s $test_tmp/calls ]] && grep -q "finishing" "$test_tmp/out" || fail "a $backend rebuild in the handoff window is refused" "$(cat "$test_tmp/calls" "$test_tmp/out")"
done
status=0
rebuild --pacman-install <<<"usr/lib/modules/7.2.1/vmlinuz" || status=$?
((status != 0)) && [[ ! -s $test_tmp/calls ]] || fail "a pacman hook's rebuild in the handoff window is refused" "$(cat "$test_tmp/calls")"
printf 'format=2\nphase=active\ncleanup_step=retired\n' >"$test_tmp/store/state"
! rebuild || fail "a rebuild before the finished switch has tidied is refused"
printf 'format=2\nphase=active\ncleanup_step=retired\ntidy=1\n' >"$test_tmp/store/state"
rebuild || fail "a rebuild after the switch has tidied runs" "$(cat "$test_tmp/out")"
# A rebuilt live image that failed its own boot waits for a new one, which a
# rebuild brings.
printf 'format=2\nphase=active\ncleanup_step=retired\nlive_trial_failed=1\n' >"$test_tmp/store/state"
rebuild || fail "a rebuild after the rebuilt live image failed its own boot runs" "$(cat "$test_tmp/out")"
rm -f "$test_tmp/store/state"
pass "no rebuild runs from the switch's handoff until it has tidied"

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

# A kernel removed: its pkgbase is gone with it, so nothing builds, but the
# published entries still change, so boot-sync syncs (a pending switch then
# withholds and re-arms).
rebuild --pacman-install <<<"usr/lib/modules/9.9.9/vmlinuz" || fail "the pacman rebuild runs after a kernel removal" "$(cat "$test_tmp/out")"
[[ $(<"$test_tmp/calls") == sync ]] || fail "a kernel removal only syncs" "$(cat "$test_tmp/calls")"
pass "a kernel removal syncs the published entries without building anything"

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
    STORE=$1/store SWITCH_LOCK=$1/switch.lock ROLLBACK=$1/rollback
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
