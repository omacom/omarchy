#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

command="$ROOT/bin/omarchy-update-nvidia-modules"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

mkdir -p "$scratch/bin" "$scratch/modules" "$scratch/state"

export PATH="$scratch/bin:$ROOT/bin:$PATH"
export CALL_LOG="$scratch/calls"
export OMARCHY_KERNEL_MODULES_DIR="$scratch/modules"
export OMARCHY_NVIDIA_REBUILD_MARKER="$scratch/state/linux-omarchy-nvidia-open.rebuild"
export STATE_DIR="$scratch/state"

cat >"$scratch/bin/uname" <<'SH'
#!/bin/bash
case "${1:-}" in
  -m) printf '%s\n' "${FAKE_ARCH:-x86_64}" ;;
  -r) printf '%s\n' "${FAKE_UNAME_R:-7.3.6-arch1-2}" ;;
  *) exec /usr/bin/uname "$@" ;;
esac
SH

cat >"$scratch/bin/sudo" <<'SH'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$CALL_LOG"
exec "$@"
SH

cat >"$scratch/bin/pacman-conf" <<'SH'
#!/bin/bash
if [[ ${1:-} == "IgnorePkg" && -n ${FAKE_IGNORE_PKG:-} ]]; then
  read -r -a ignored <<<"$FAKE_IGNORE_PKG"
  printf '%s\n' "${ignored[@]}"
fi
SH

cat >"$scratch/bin/pacman" <<'SH'
#!/bin/bash
printf 'pacman %s\n' "$*" >>"$CALL_LOG"
case "${1:-}" in
  -Q)
    shift
    [[ ${1:-} == "--" ]] && shift
    grep -Fxq -- "$1" "$STATE_DIR/installed" 2>/dev/null
    ;;
  -Qq)
    cat "$STATE_DIR/installed" 2>/dev/null || true
    ;;
  -Qoq)
    shift
    [[ ${1:-} == "--" ]] && shift
    path=$1
    if [[ -f $STATE_DIR/owners ]]; then
      awk -v p="$path" '$1 == p { print $2; found=1; exit } END { exit(found ? 0 : 1) }' "$STATE_DIR/owners"
    else
      exit 1
    fi
    ;;
  -T)
    shift
    missing=0
    for dep in "$@"; do
      if ! grep -Fxq -- "$dep" "$STATE_DIR/satisfied" 2>/dev/null; then
        printf '%s\n' "$dep"
        missing=1
      fi
    done
    (( missing == 0 )) || exit 127
    ;;
  -S)
    shift
    [[ ${FAKE_PACMAN_S_FAIL:-0} == "0" ]] || exit 1
    needed=0
    pkgs=()
    for arg in "$@"; do
      [[ $arg == "--needed" ]] && { needed=1; continue; }
      [[ $arg == -* || $arg == "--" ]] && continue
      pkgs+=("$arg")
    done
    for pkg in "${pkgs[@]}"; do
      already=0
      grep -Fxq -- "$pkg" "$STATE_DIR/installed" 2>/dev/null && already=1
      (( needed && already )) && continue
      (( already )) || printf '%s\n' "$pkg" >>"$STATE_DIR/installed"
      if [[ $pkg == "linux-omarchy" && -n ${FAKE_INSTALL_OMARCHY_VER:-} ]]; then
        dir="$OMARCHY_KERNEL_MODULES_DIR/$FAKE_INSTALL_OMARCHY_VER"
        mkdir -p "$dir/extramodules"
        printf 'linux-omarchy\n' >"$dir/pkgbase"
        : >"$dir/modules.builtin"
        printf '%s %s\n' "$dir/modules.builtin" linux-omarchy >>"$STATE_DIR/owners"
      fi
      if [[ $pkg == "linux-omarchy-nvidia-open" && -n ${FAKE_INSTALL_OMARCHY_VER:-} ]]; then
        dir="$OMARCHY_KERNEL_MODULES_DIR/$FAKE_INSTALL_OMARCHY_VER/extramodules"
        mkdir -p "$dir"
        for mod in nvidia nvidia-modeset nvidia-uvm nvidia-drm; do
          : >"$dir/$mod.ko.zst"
          printf '%s %s\n' "$dir/$mod.ko.zst" linux-omarchy-nvidia-open >>"$STATE_DIR/owners"
        done
      fi
    done
    ;;
  *)
    exit 99
    ;;
esac
SH

cat >"$scratch/bin/expac" <<'SH'
#!/bin/bash
mode=$1
shift
[[ ${1:-} == "-l" ]] && shift 2
fmt=$1
pkg=${2:-}

case "$mode:$fmt" in
  -Q:%v)
    awk -v p="$pkg" '$1 == p { print $2; found=1; exit } END { exit(found ? 0 : 1) }' "$STATE_DIR/installed_versions" 2>/dev/null
    ;;
  -S1:%v)
    awk -v p="$pkg" '$1 == p { print $2; found=1; exit } END { exit(found ? 0 : 1) }' "$STATE_DIR/repo_versions" 2>/dev/null
    ;;
  -S1:%D)
    awk -v p="$pkg" '$1 == p { for (i = 2; i <= NF; i++) print $i }' "$STATE_DIR/repo_deps" 2>/dev/null
    ;;
  *)
    exit 99
    ;;
esac
SH

cat >"$scratch/bin/modinfo" <<'SH'
#!/bin/bash
kver=""
mod=""
while (( $# )); do
  case "$1" in
    -k) kver=$2; shift 2 ;;
    -n) shift ;;
    *) mod=$1; shift ;;
  esac
done
for sub in updates/dkms extramodules kernel/drivers/video; do
  for ext in .ko.zst .ko .ko.xz .ko.gz; do
    f="$OMARCHY_KERNEL_MODULES_DIR/$kver/$sub/$mod$ext"
    if [[ -f $f ]]; then
      printf '%s\n' "$f"
      exit 0
    fi
  done
done
exit 1
SH

cat >"$scratch/bin/depmod" <<'SH'
#!/bin/bash
printf 'depmod %s\n' "$*" >>"$CALL_LOG"
SH

cat >"$scratch/bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
printf 'omarchy-boot-rebuild %s\n' "$*" >>"$CALL_LOG"
[[ ${FAKE_REBUILD_FAIL:-0} == "0" ]]
SH

cat >"$scratch/bin/omarchy-state" <<'SH'
#!/bin/bash
printf 'omarchy-state %s\n' "$*" >>"$CALL_LOG"
SH

cat >"$scratch/bin/limine-mkinitcpio" <<'SH'
#!/bin/bash
printf 'limine-mkinitcpio %s\n' "$*" >>"$CALL_LOG"
printf 'Omarchy\n├─ %s\n' "$1" >"$STATE_DIR/menu"
SH

cat >"$scratch/bin/limine-entry-tool" <<'SH'
#!/bin/bash
cat "$STATE_DIR/menu" 2>/dev/null || true
SH

chmod +x "$scratch/bin/"*

reset_fixture() {
  : >"$CALL_LOG"
  : >"$STATE_DIR/installed"
  : >"$STATE_DIR/installed_versions"
  : >"$STATE_DIR/repo_versions"
  : >"$STATE_DIR/repo_deps"
  : >"$STATE_DIR/satisfied"
  : >"$STATE_DIR/owners"
  : >"$STATE_DIR/menu"
  rm -rf "$scratch/modules/"* "$OMARCHY_NVIDIA_REBUILD_MARKER" "$scratch/limine.conf" "$scratch/kernel-marker"
  unset FAKE_ARCH FAKE_UNAME_R FAKE_IGNORE_PKG FAKE_INSTALL_OMARCHY_VER FAKE_REBUILD_FAIL FAKE_PACMAN_S_FAIL
}

add_installed() {
  local pkg=$1 ver=${2:-1.0-1}
  printf '%s\n' "$pkg" >>"$STATE_DIR/installed"
  printf '%s %s\n' "$pkg" "$ver" >>"$STATE_DIR/installed_versions"
}

add_kernel_tree() {
  local pkgbase=$1 release=$2 owner=${3-$1}
  local dir="$scratch/modules/$release"
  mkdir -p "$dir/extramodules"
  printf '%s\n' "$pkgbase" >"$dir/pkgbase"
  : >"$dir/modules.builtin"
  if [[ -n $owner ]]; then
    printf '%s %s\n' "$dir/modules.builtin" "$owner" >>"$STATE_DIR/owners"
  fi
}

add_nvidia_modules() {
  local release=$1 owner=$2 subdir=${3:-extramodules}
  local dir="$scratch/modules/$release/$subdir"
  mkdir -p "$dir"
  local mod
  for mod in nvidia nvidia-modeset nvidia-uvm nvidia-drm; do
    : >"$dir/$mod.ko.zst"
    if [[ -n $owner ]]; then
      printf '%s %s\n' "$dir/$mod.ko.zst" "$owner" >>"$STATE_DIR/owners"
    fi
  done
}

set_repo_open() {
  local kver=${1:-1:7.3.6-16} uver=${2:-620.85.02}
  printf 'linux-omarchy %s\n' "$kver" >"$STATE_DIR/repo_versions"
  printf 'linux-omarchy-nvidia-open linux-omarchy=%s nvidia-utils=%s\n' "$kver" "$uver" >"$STATE_DIR/repo_deps"
}

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    unshare --user --map-root-user "$@"
  fi
}

root_prefix=""
(( EUID == 0 )) || root_prefix="sudo "

# 1. Non-NVIDIA system: plan is ok, verify succeeds, repair is zero-sudo no-op.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_kernel_tree linux 7.3.6-arch1-2
[[ $("$command" --kernel-migration-plan) == "ok" ]] || fail "non-NVIDIA machine plans ok"
"$command" --verify-kernel linux-omarchy || fail "non-NVIDIA machine skips NVIDIA verification"
"$command" || fail "non-NVIDIA machine repair is a no-op"
! grep -q '^sudo ' "$CALL_LOG" || fail "non-NVIDIA machine never invokes sudo" "$(cat "$CALL_LOG")"
pass "non-NVIDIA machine passes without changes or sudo"

# 2. Stock nvidia-open and nvidia-open-lts plan install-open; closed nvidia combo skips.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux 7.3.6-arch1-2
add_nvidia_modules 7.3.6-arch1-2 nvidia-open
set_repo_open 1:7.3.6-16 620.85.02
printf 'nvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
[[ $("$command" --kernel-migration-plan) == "install-open" ]] || fail "stock nvidia-open plans install-open"
reset_fixture
add_installed linux-lts 6.18.66-1
add_installed nvidia-open-lts 1:620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux-lts 6.18.66-1-lts
add_nvidia_modules 6.18.66-1-lts nvidia-open-lts
set_repo_open 1:7.3.6-16 620.85.02
printf 'nvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
[[ $("$command" --kernel-migration-plan) == "install-open" ]] || fail "stock nvidia-open-lts plans install-open"
add_installed nvidia 580.196.11-1
[[ $("$command" --kernel-migration-plan 2>/dev/null) == "skip" ]] ||
  fail "nvidia-open-lts combined with closed nvidia skips"
pass "stock nvidia-open and nvidia-open-lts plan install-open unless closed nvidia is present"

# 3. Lagging repo metadata or duplicate owned linux-omarchy trees defer with exit 75.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia-open 620.73.04-3
add_installed nvidia-utils 620.73.04-1
add_kernel_tree linux 7.3.6-arch1-2
add_nvidia_modules 7.3.6-arch1-2 nvidia-open
set_repo_open 1:7.3.6-16 620.85.02
rc=0
"$command" --kernel-migration-plan >/dev/null 2>&1 || rc=$?
(( rc == 75 )) || fail "mismatched nvidia-utils defers with 75 (got $rc)"
: >"$STATE_DIR/repo_deps"
rc=0
"$command" --kernel-migration-plan >/dev/null 2>&1 || rc=$?
(( rc == 75 )) || fail "missing linux-omarchy-nvidia-open in repo defers with 75 (got $rc)"
add_installed linux-omarchy 1:7.3.6-16
add_kernel_tree linux-omarchy 7.3.6-15-omarchy linux-omarchy
add_kernel_tree linux-omarchy 7.3.6-16-omarchy linux-omarchy
rc=0
"$command" --verify-kernel linux-omarchy >/dev/null 2>&1 || rc=$?
(( rc == 75 )) || fail "duplicate owned linux-omarchy trees defer with 75 in --verify-kernel (got $rc)"
rc=0
"$command" >/dev/null 2>&1 || rc=$?
(( rc == 75 )) || fail "duplicate owned linux-omarchy trees defer with 75 in repair (got $rc)"
pass "lagging repo metadata and duplicate kernel trees defer with exit 75"

# 4. IgnorePkg skips for linux-omarchy, nvidia-utils, and linux-omarchy-nvidia-open.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
set_repo_open 1:7.3.6-16 620.85.02
for held in "linux-omarchy" "nvidia-*" "linux-omarchy-nvidia-open"; do
  [[ $(FAKE_IGNORE_PKG="$held" "$command" --kernel-migration-plan 2>/dev/null) == "skip" ]] ||
    fail "IgnorePkg=$held skips kernel migration"
  : >"$CALL_LOG"
  FAKE_IGNORE_PKG="$held" "$command" >/dev/null || fail "IgnorePkg=$held skips repair cleanly"
  ! grep -q '^sudo ' "$CALL_LOG" || fail "IgnorePkg=$held repair never invokes sudo"
done
pass "IgnorePkg for kernel, nvidia-utils, or linux-omarchy-nvidia-open skips without stalling"

# 5. Unsupported prebuilt NVIDIA skips; unowned stale backup trees are ignored.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia 580.196.11-1
add_kernel_tree linux 7.3.6-arch1-2
add_nvidia_modules 7.3.6-arch1-2 nvidia
[[ $("$command" --kernel-migration-plan 2>/dev/null) == "skip" ]] ||
  fail "legacy prebuilt nvidia skips linux-omarchy switch"
"$command" || fail "repair is a no-op for legacy prebuilt nvidia"
! grep -q '^sudo ' "$CALL_LOG" || fail "legacy prebuilt nvidia never invokes sudo"
reset_fixture
add_installed linux-cachyos 7.3.6-1
add_kernel_tree linux-cachyos 7.3.6-cachyos linux-cachyos
add_nvidia_modules 7.3.6-cachyos linux-cachyos-nvidia
[[ $("$command" --kernel-migration-plan 2>/dev/null) == "skip" ]] ||
  fail "owned custom kernel prebuilt nvidia skips linux-omarchy switch"
reset_fixture
add_installed linux 7.3.6.arch1-2
add_kernel_tree linux 7.3.6-arch1-2 linux
add_kernel_tree linux 7.3.6-old-backup ""
add_nvidia_modules 7.3.6-old-backup ""
[[ $("$command" --kernel-migration-plan) == "ok" ]] ||
  fail "unowned stale kernel-modules-hook tree does not trigger false skip"
pass "unsupported owned NVIDIA modules skip while unowned backup trees are ignored"

# 6. DKMS NVIDIA plans ok, skips repair, and --verify-kernel enforces all 4 modules.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open-dkms 620.85.02-3
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
add_nvidia_modules 7.3.6-arch1-2 "" updates/dkms
[[ $("$command" --kernel-migration-plan) == "ok" ]] || fail "DKMS plans ok"
"$command" || fail "repair leaves DKMS installs to DKMS migrations"
! grep -q '^sudo ' "$CALL_LOG" || fail "DKMS repair no-op never invokes sudo"
if "$command" --verify-kernel linux-omarchy 2>/dev/null; then
  fail "--verify-kernel must fail when linux-omarchy is missing NVIDIA modules"
fi
add_nvidia_modules 7.3.6-16-omarchy "" updates/dkms
"$command" --verify-kernel linux-omarchy || fail "--verify-kernel passes when all 4 modules resolve"
rm -f "$scratch/modules/7.3.6-16-omarchy/updates/dkms/nvidia-drm.ko.zst"
if "$command" --verify-kernel linux-omarchy 2>/dev/null; then
  fail "--verify-kernel must fail when nvidia-drm is missing"
fi
pass "DKMS path verifies all four NVIDIA modules before allowing boot switch"

# 7. Repair installs linux-omarchy-nvidia-open without --needed, rebuilds, and is idempotent.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
add_nvidia_modules 7.3.6-arch1-2 nvidia-open
set_repo_open 1:7.3.6-16 620.85.02
printf 'linux-omarchy=1:7.3.6-16\nnvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy "$command" || fail "repair installs linux-omarchy-nvidia-open"
grep -Fxq "${root_prefix}pacman -S --asexplicit --noconfirm linux-omarchy-nvidia-open" "$CALL_LOG" ||
  fail "repair installs linux-omarchy-nvidia-open explicitly without --needed" "$(cat "$CALL_LOG")"
grep -Fxq "${root_prefix}depmod 7.3.6-16-omarchy" "$CALL_LOG" || fail "repair runs depmod" "$(cat "$CALL_LOG")"
grep -Fxq "${root_prefix}omarchy-boot-rebuild linux-omarchy" "$CALL_LOG" || fail "repair rebuilds linux-omarchy boot image" "$(cat "$CALL_LOG")"
grep -Fxq "omarchy-state set reboot-required" "$CALL_LOG" || fail "repair sets reboot-required" "$(cat "$CALL_LOG")"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "repair clears transient rebuild marker"
: >"$CALL_LOG"
"$command" || fail "rerun after repair succeeds"
! grep -q '^sudo ' "$CALL_LOG" || fail "rerun after repair is zero-sudo no-op" "$(cat "$CALL_LOG")"
pass "repair installs prebuilt modules without --needed and is idempotent"

# 8. Missing .ko files on an already-recorded package reinstall cleanly without --needed.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_installed linux-omarchy-nvidia-open 1:7.3.6-16
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
set_repo_open 1:7.3.6-16 620.85.02
printf 'linux-omarchy=1:7.3.6-16\nnvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
: >"$OMARCHY_NVIDIA_REBUILD_MARKER"
FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy "$command" || fail "missing .ko reinstall succeeds"
grep -Fxq "${root_prefix}pacman -S --asexplicit --noconfirm linux-omarchy-nvidia-open" "$CALL_LOG" ||
  fail "missing .ko reinstall avoids --needed" "$(cat "$CALL_LOG")"
[[ -f $scratch/modules/7.3.6-16-omarchy/extramodules/nvidia.ko.zst ]] || fail "missing .ko files restored"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "missing .ko recovery clears marker"
pass "missing module files reinstall cleanly without --needed"

# 9. Failed pacman -S leaves no pending marker; failed boot rebuild keeps marker and clears on retry.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
set_repo_open 1:7.3.6-16 620.85.02
printf 'linux-omarchy=1:7.3.6-16\nnvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
if FAKE_PACMAN_S_FAIL=1 "$command" 2>/dev/null; then
  fail "pacman -S failure must abort repair"
fi
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "pacman -S failure must not create pending marker"
if FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy FAKE_REBUILD_FAIL=1 "$command" 2>/dev/null; then
  fail "failed omarchy-boot-rebuild must abort repair"
fi
[[ -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "failed omarchy-boot-rebuild keeps pending marker"
: >"$CALL_LOG"
"$command" || fail "retry after failed boot rebuild succeeds"
! grep -q 'pacman -S' "$CALL_LOG" || fail "retry skips pacman -S when modules are present" "$(cat "$CALL_LOG")"
grep -Fxq "${root_prefix}omarchy-boot-rebuild linux-omarchy" "$CALL_LOG" || fail "retry runs boot rebuild"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "retry clears pending marker"
pass "pacman failure leaves no marker while rebuild failure retries cleanly"

# 10. Stale pending marker clears cleanly when user switches to DKMS or removes linux-omarchy.
reset_fixture
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open-dkms 620.85.02-3
: >"$OMARCHY_NVIDIA_REBUILD_MARKER"
"$command" || fail "stale marker clears after switching to nvidia-open-dkms"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "DKMS switch removes stale marker"
! grep -q 'omarchy-boot-rebuild' "$CALL_LOG" || fail "DKMS stale marker cleanup skips rebuild"
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia-open 620.85.02-1
: >"$OMARCHY_NVIDIA_REBUILD_MARKER"
"$command" || fail "stale marker clears when linux-omarchy is removed"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "removed linux-omarchy removes stale marker"
pass "stale pending marker cleans up when user switches to DKMS or removes linux-omarchy"

# 11. Leftover shadowing module fails ownership check and keeps pending marker.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed linux-omarchy-nvidia-open 1:7.3.6-16
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
add_nvidia_modules 7.3.6-16-omarchy linux-omarchy-nvidia-open
mkdir -p "$scratch/modules/7.3.6-16-omarchy/updates/dkms"
: >"$scratch/modules/7.3.6-16-omarchy/updates/dkms/nvidia.ko.zst"
: >"$OMARCHY_NVIDIA_REBUILD_MARKER"
if "$command" 2>/dev/null; then
  fail "shadowed module must fail ownership check"
fi
[[ -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "failed ownership check keeps pending marker"
! grep -q 'omarchy-boot-rebuild' "$CALL_LOG" || fail "failed ownership check skips boot rebuild"
pass "shadowed unowned module fails safely and preserves retry marker"

# 12. Non-x86_64 behaves consistently across plan and repair with zero sudo.
reset_fixture
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
[[ $(FAKE_ARCH=aarch64 "$command" --kernel-migration-plan) == "ok" ]] || fail "non-x86_64 plans ok"
FAKE_ARCH=aarch64 "$command" || fail "non-x86_64 repair exits 0"
! grep -q '^sudo ' "$CALL_LOG" || fail "non-x86_64 never invokes sudo"
pass "non-x86_64 exits cleanly across plan and repair with zero sudo"

# 13. Direct migration integration: 1789325478.sh and 1796778403.sh.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux 7.3.6-arch1-2
add_nvidia_modules 7.3.6-arch1-2 nvidia-open
set_repo_open 1:7.3.6-16 620.85.02
printf 'nvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
printf 'BOOT_ORDER="linux, *"\n' >"$scratch/limine.conf"
FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy \
  OMARCHY_KERNEL_LIMINE_CONF="$scratch/limine.conf" \
  OMARCHY_KERNEL_REBUILD_MARKER="$scratch/kernel-marker" \
  bash -euo pipefail "$ROOT/migrations/1789325478.sh" >/dev/null ||
  fail "1789325478.sh succeeds on stock nvidia-open"
grep -q 'pacman -S --noconfirm --needed -- linux-omarchy linux-omarchy-headers linux-omarchy-nvidia-open' "$CALL_LOG" ||
  fail "1789325478.sh installs linux-omarchy-nvidia-open in the same transaction" "$(cat "$CALL_LOG")"
grep -q 'BOOT_ORDER="linux-omarchy,' "$scratch/limine.conf" || fail "1789325478.sh updates BOOT_ORDER"
[[ -f $scratch/kernel-marker ]] || fail "1789325478.sh writes rebuild marker"

# 1789325478.sh skips unsupported prebuilt NVIDIA without touching BOOT_ORDER or marker.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia 580.196.11-1
add_kernel_tree linux 7.3.6-arch1-2
add_nvidia_modules 7.3.6-arch1-2 nvidia
printf 'BOOT_ORDER="linux, *"\n' >"$scratch/limine.conf"
OMARCHY_KERNEL_LIMINE_CONF="$scratch/limine.conf" \
  OMARCHY_KERNEL_REBUILD_MARKER="$scratch/kernel-marker" \
  bash -euo pipefail "$ROOT/migrations/1789325478.sh" >/dev/null 2>&1 ||
  fail "1789325478.sh exits 0 on unsupported prebuilt NVIDIA"
grep -Fxq 'BOOT_ORDER="linux, *"' "$scratch/limine.conf" || fail "skip leaves BOOT_ORDER untouched"
[[ ! -e $scratch/kernel-marker ]] || fail "skip leaves rebuild marker absent"
! grep -q 'pacman -S' "$CALL_LOG" || fail "skip does not install linux-omarchy"

# 1789325478.sh refuses to rewrite BOOT_ORDER when --verify-kernel fails (broken DKMS).
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia-open-dkms 620.85.02-3
add_kernel_tree linux 7.3.6-arch1-2
add_nvidia_modules 7.3.6-arch1-2 "" updates/dkms
printf 'BOOT_ORDER="linux, *"\n' >"$scratch/limine.conf"
if FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy \
  OMARCHY_KERNEL_LIMINE_CONF="$scratch/limine.conf" \
  OMARCHY_KERNEL_REBUILD_MARKER="$scratch/kernel-marker" \
  bash -euo pipefail "$ROOT/migrations/1789325478.sh" >/dev/null 2>&1; then
  fail "1789325478.sh must fail when linux-omarchy lacks NVIDIA modules"
fi
grep -Fxq 'BOOT_ORDER="linux, *"' "$scratch/limine.conf" || fail "failed verify leaves BOOT_ORDER untouched"
[[ ! -e $scratch/kernel-marker ]] || fail "failed verify leaves rebuild marker absent"

# 1789325478.sh propagates exit 75 when repo metadata lags.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed nvidia-open 620.73.04-3
add_installed nvidia-utils 620.73.04-1
set_repo_open 1:7.3.6-16 620.85.02
printf 'BOOT_ORDER="linux, *"\n' >"$scratch/limine.conf"
rc=0
OMARCHY_KERNEL_LIMINE_CONF="$scratch/limine.conf" \
  OMARCHY_KERNEL_REBUILD_MARKER="$scratch/kernel-marker" \
  bash -euo pipefail "$ROOT/migrations/1789325478.sh" >/dev/null 2>&1 || rc=$?
(( rc == 75 )) || fail "1789325478.sh propagates exit 75 (got $rc)"
grep -Fxq 'BOOT_ORDER="linux, *"' "$scratch/limine.conf" || fail "exit 75 leaves BOOT_ORDER untouched"
[[ ! -e $scratch/kernel-marker ]] || fail "exit 75 leaves rebuild marker absent"

# 1796778403.sh repairs already-migrated linux-omarchy + stock nvidia-open.
reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
set_repo_open 1:7.3.6-16 620.85.02
printf 'linux-omarchy=1:7.3.6-16\nnvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy bash -euo pipefail "$ROOT/migrations/1796778403.sh" >/dev/null ||
  fail "1796778403.sh repairs stock nvidia-open machine"
grep -Fxq "${root_prefix}omarchy-boot-rebuild linux-omarchy" "$CALL_LOG" || fail "1796778403.sh triggers boot rebuild"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "1796778403.sh clears rebuild marker"
pass "migrations 1789325478.sh and 1796778403.sh enforce all NVIDIA paths"

# 14. Root execution (EUID == 0) runs without sudo.
if (( EUID != 0 )) && ! unshare --user --map-root-user true 2>/dev/null; then
  skip "root half needs a user namespace"
  exit 0
fi

reset_fixture
add_installed linux 7.3.6.arch1-2
add_installed linux-omarchy 1:7.3.6-16
add_installed nvidia-open 620.85.02-1
add_installed nvidia-utils 620.85.02-2
add_kernel_tree linux 7.3.6-arch1-2
add_kernel_tree linux-omarchy 7.3.6-16-omarchy
add_nvidia_modules 7.3.6-arch1-2 nvidia-open
set_repo_open 1:7.3.6-16 620.85.02
printf 'linux-omarchy=1:7.3.6-16\nnvidia-utils=620.85.02\n' >"$STATE_DIR/satisfied"
FAKE_INSTALL_OMARCHY_VER=7.3.6-16-omarchy as_root "$command" || fail "root repair succeeds"
! grep -q '^sudo ' "$CALL_LOG" || fail "root repair never invokes sudo" "$(cat "$CALL_LOG")"
grep -Fxq "pacman -S --asexplicit --noconfirm linux-omarchy-nvidia-open" "$CALL_LOG" ||
  fail "root repair installs package directly without --needed" "$(cat "$CALL_LOG")"
grep -Fxq "omarchy-boot-rebuild linux-omarchy" "$CALL_LOG" || fail "root repair rebuilds boot image"
[[ ! -e $OMARCHY_NVIDIA_REBUILD_MARKER ]] || fail "root repair clears marker"
pass "repair runs directly without sudo under EUID == 0"
