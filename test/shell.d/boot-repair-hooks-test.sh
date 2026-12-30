#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-repair-hooks safely adopts omarchy_hooks.conf.pacnew only when
# omarchy_hooks.conf matches an unmodified pre-package Omarchy file and the
# resulting config is clean, rebuilds boot images with a retry marker, and
# never touches user-customized drop-ins.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

STOCK_HOOKS="HOOKS=(base udev plymouth keyboard autodetect microcode modconf kms keymap consolefont block encrypt filesystems fsck btrfs-overlayfs)"
PACKAGED_ADJUSTER=$'# Packaged adjuster\nif [[ " ${MODULES[*]:-} " == *" nvidia_drm "* ]]; then\n  :\nfi\n'
BASELINE_46="HOOKS=(base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf kms keymap consolefont block encrypt filesystems fsck omarchy-snapshot-overlay omarchy-restore)"

make_env() {
  local dir=$1
  rm -rf "$dir"
  mkdir -p "$dir/etc/mkinitcpio.conf.d" "$dir/initcpio" "$dir/bin" "$dir/state"
  printf "HOOKS=(base udev autodetect block filesystems fsck)\n" >"$dir/etc/mkinitcpio.conf"
  printf "%s\n" "$BASELINE_46" >"$dir/etc/mkinitcpio.conf.d/00-omarchy-hooks.conf"
  printf "%s" "$PACKAGED_ADJUSTER" >"$dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew"
  printf "MODULES+=(thunderbolt)\n" >"$dir/etc/mkinitcpio.conf.d/thunderbolt_module.conf"

  cat >"$dir/bin/sudo" <<"SH"
#!/bin/bash
printf "sudo %s\n" "$*" >>"$LOG_FILE"
if [[ $1 == -n ]]; then
  [[ ${FAKE_SUDO_LOCKED:-0} == 0 ]] || exit 1
  shift
fi
"$@"
SH
  cat >"$dir/bin/omarchy-boot-backend" <<"SH"
#!/bin/bash
printf "%s\n" "${FAKE_BACKEND:-systemd-boot}"
SH
  cat >"$dir/bin/omarchy-boot-rebuild" <<"SH"
#!/bin/bash
printf "rebuild %s\n" "$*" >>"$LOG_FILE"
exit "${FAKE_REBUILD_EXIT:-0}"
SH
  chmod +x "$dir/bin/sudo" "$dir/bin/omarchy-boot-backend" "$dir/bin/omarchy-boot-rebuild"
  : >"$dir/actions.log"
}

run_repair() {
  local dir=$1
  shift
  env PATH="$dir/bin:$ROOT/bin:$PATH" \
    LOG_FILE="$dir/actions.log" \
    OMARCHY_MKINITCPIO_CONF="$dir/etc/mkinitcpio.conf" \
    OMARCHY_MKINITCPIO_CONF_DIR="$dir/etc/mkinitcpio.conf.d" \
    OMARCHY_INITCPIO_INSTALL_DIRS="$dir/initcpio" \
    OMARCHY_HOOKS_REBUILD_PENDING="$dir/state/rebuild-pending" \
    "$@" \
    "$ROOT/bin/omarchy-boot-repair-hooks"
}

# 1. All 4 unmodified pre-package variants are adopted and trigger a rebuild.
for variant in base vconsole thunderbolt thunderbolt-vconsole; do
  env_dir="$test_tmp/$variant"
  make_env "$env_dir"
  case $variant in
  base)
    printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
    ;;
  vconsole)
    printf "%s\nFILES+=(/etc/vconsole.conf)\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
    ;;
  thunderbolt)
    printf "MODULES=(thunderbolt)\n%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
    ;;
  thunderbolt-vconsole)
    printf "MODULES=(thunderbolt)\n%s\nFILES+=(/etc/vconsole.conf)\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
    ;;
  esac

  run_repair "$env_dir" >/dev/null || fail "variant $variant repairs cleanly"
  [[ $(cat "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf") == "${PACKAGED_ADJUSTER%$'\n'}" ]] ||
    fail "variant $variant installs packaged omarchy_hooks.conf"
  [[ ! -e $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew ]] ||
    fail "variant $variant removes consumed .pacnew"
  [[ ! -e $env_dir/state/rebuild-pending ]] ||
    fail "variant $variant clears rebuild-pending marker after rebuild"
  grep -qx "rebuild " "$env_dir/actions.log" ||
    fail "variant $variant invokes omarchy-boot-rebuild" "$(cat "$env_dir/actions.log")"

  # Second run is an idempotent no-op with zero sudo calls.
  : >"$env_dir/actions.log"
  run_repair "$env_dir" >/dev/null || fail "second run for $variant succeeds"
  [[ ! -s $env_dir/actions.log ]] ||
    fail "second run for $variant does not call sudo or rebuild" "$(cat "$env_dir/actions.log")"
done
pass "all four unmodified pre-package omarchy_hooks.conf variants adopt .pacnew, rebuild, and stay idempotent"

# 2. MODULES=(thunderbolt) variant is NOT replaced when thunderbolt_module.conf is absent.
env_dir="$test_tmp/no-thunderbolt"
make_env "$env_dir"
rm -f "$env_dir/etc/mkinitcpio.conf.d/thunderbolt_module.conf"
printf "MODULES=(thunderbolt)\n%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
err=$(run_repair "$env_dir" 2>&1 >/dev/null) || fail "missing thunderbolt_module.conf exits 0"
grep -q "MODULES=(thunderbolt)" "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf" ||
  fail "thunderbolt variant stays intact when thunderbolt_module.conf is missing"
[[ -f $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew ]] ||
  fail ".pacnew stays intact when thunderbolt variant is skipped"
[[ $err == *"btrfs-overlayfs"* ]] || fail "missing thunderbolt_module.conf warns when btrfs-overlayfs is absent" "$err"
pass "thunderbolt pre-package variant is preserved when thunderbolt_module.conf is absent"

# 3. User-customized omarchy_hooks.conf is NEVER overwritten.
env_dir="$test_tmp/custom-absent"
make_env "$env_dir"
printf "# my custom boot hooks\n%s\nFILES+=(/crypto_keyfile.bin)\n" "$STOCK_HOOKS" \
  >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
before=$(cat "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf")
err=$(run_repair "$env_dir" 2>&1 >/dev/null) || fail "custom file with absent btrfs-overlayfs exits 0"
[[ $(cat "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf") == "$before" ]] ||
  fail "user-customized omarchy_hooks.conf must never be overwritten"
[[ -f $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew ]] ||
  fail ".pacnew stays intact beside custom omarchy_hooks.conf"
[[ $err == *"not replaced automatically"* && $err == *"omarchy_hooks.conf.pacnew"* ]] ||
  fail "custom file warns with .pacnew guidance when btrfs-overlayfs is absent" "$err"
[[ ! -s $env_dir/actions.log ]] || fail "custom file runs neither sudo nor rebuild" "$(cat "$env_dir/actions.log")"
pass "user-customized omarchy_hooks.conf is preserved and warned when btrfs-overlayfs is absent"

# 4. User-customized omarchy_hooks.conf on Limine (btrfs-overlayfs present) is a quiet no-op.
env_dir="$test_tmp/custom-limine"
make_env "$env_dir"
touch "$env_dir/initcpio/btrfs-overlayfs"
printf "# my custom boot hooks\n%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
out=$(run_repair "$env_dir" 2>&1) || fail "custom file on Limine exits 0"
[[ -z $out && ! -s $env_dir/actions.log ]] || fail "custom file on Limine is a quiet no-op" "$out"
pass "user-customized omarchy_hooks.conf on Limine is left alone quietly"

# 5. A later drop-in still naming btrfs-overlayfs prevents consuming .pacnew.
env_dir="$test_tmp/later-dropin"
make_env "$env_dir"
printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
printf "HOOKS+=(btrfs-overlayfs)\n" >"$env_dir/etc/mkinitcpio.conf.d/zz-custom.conf"
err=$(run_repair "$env_dir" 2>&1 >/dev/null) || fail "later drop-in exits 0 with warning"
[[ -f $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew ]] ||
  fail ".pacnew is not consumed when a later drop-in still adds btrfs-overlayfs"
[[ $err == *"btrfs-overlayfs"* && ! -s $env_dir/actions.log ]] ||
  fail "later drop-in warns instead of failing rebuild" "$err $(cat "$env_dir/actions.log")"
pass "a later drop-in adding btrfs-overlayfs prevents consuming .pacnew"

if ((EUID != 0)); then
  chmod 000 "$env_dir/etc/mkinitcpio.conf.d/zz-custom.conf"
  err=$(run_repair "$env_dir" 2>&1 >/dev/null) || fail "an unreadable drop-in exits 0"
  [[ -f $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew && ! -s $env_dir/actions.log ]] ||
    fail "an unreadable drop-in must prevent consuming .pacnew"
  [[ $err == *"Could not check the effective mkinitcpio HOOKS"* ]] ||
    fail "an unreadable drop-in warns why .pacnew was left in place" "$err"
  pass "an unreadable drop-in prevents promoting .pacnew"
fi

# 6. Failed rebuild leaves rebuild-pending marker and succeeds on retry.
env_dir="$test_tmp/retry"
make_env "$env_dir"
printf "%s\nFILES+=(/etc/vconsole.conf)\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
status=0
run_repair "$env_dir" FAKE_REBUILD_EXIT=1 >/dev/null 2>&1 || status=$?
((status == 1)) || fail "failed rebuild exits 1" "exit $status"
[[ -f $env_dir/state/rebuild-pending ]] || fail "failed rebuild keeps rebuild-pending marker"
: >"$env_dir/actions.log"
run_repair "$env_dir" FAKE_REBUILD_EXIT=0 >/dev/null || fail "retry after failed rebuild succeeds"
[[ ! -e $env_dir/state/rebuild-pending ]] || fail "successful retry clears rebuild-pending marker"
grep -qx "rebuild " "$env_dir/actions.log" || fail "retry runs omarchy-boot-rebuild" "$(cat "$env_dir/actions.log")"
pass "a failed rebuild keeps the pending marker and retries cleanly"

# 7. Symlink omarchy_hooks.conf, symlink .pacnew, and stale .pacnew naming btrfs-overlayfs are refused.
env_dir="$test_tmp/symlinks"
make_env "$env_dir"
printf "%s\n" "$STOCK_HOOKS" >"$env_dir/real-hooks"
ln -s "$env_dir/real-hooks" "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
run_repair "$env_dir" >/dev/null 2>&1 || fail "symlink omarchy_hooks.conf exits 0"
[[ -L $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf ]] || fail "symlink omarchy_hooks.conf is not replaced"

make_env "$env_dir"
printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
printf "%s" "$PACKAGED_ADJUSTER" >"$env_dir/real-pacnew"
rm -f "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew"
ln -s "$env_dir/real-pacnew" "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew"
run_repair "$env_dir" >/dev/null 2>&1 || fail "symlink .pacnew exits 0"
grep -q "btrfs-overlayfs" "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf" ||
  fail "symlink .pacnew is not promoted"

make_env "$env_dir"
printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew"
run_repair "$env_dir" >/dev/null 2>&1 || fail "stale .pacnew exits 0"
grep -q "btrfs-overlayfs" "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf" ||
  fail "stale .pacnew naming btrfs-overlayfs is not promoted"
pass "symlinks and stale .pacnew files naming btrfs-overlayfs are never promoted"

# 8. Clean 4.6 machine is an instant no-op without calling sudo.
env_dir="$test_tmp/clean"
make_env "$env_dir"
printf "%s" "$PACKAGED_ADJUSTER" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
rm -f "$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew"
out=$(run_repair "$env_dir" 2>&1) || fail "clean 4.6 machine exits 0"
[[ -z $out && ! -s $env_dir/actions.log ]] || fail "clean 4.6 machine runs no sudo or rebuild" "$out $(cat "$env_dir/actions.log")"
pass "clean 4.6 install is a zero-sudo no-op"

env_dir="$test_tmp/unmanaged"
make_env "$env_dir"
printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
run_repair "$env_dir" FAKE_BACKEND=none OMARCHY_BOOT_MKINITCPIO="$env_dir/bin/omarchy-boot-rebuild" >/dev/null ||
  fail "an unmanaged boot loader skips repair"
[[ $(<"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf") == "$STOCK_HOOKS" &&
  -f $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew && ! -s $env_dir/actions.log ]] ||
  fail "an unmanaged boot loader preserves the configuration and skips rebuilding"
pass "an unmanaged boot loader skips hook repair and rebuild"

if ((EUID != 0)); then
  env_dir="$test_tmp/no-sudo-ticket"
  make_env "$env_dir"
  printf "%s\n" "$STOCK_HOOKS" >"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf"
  if run_repair "$env_dir" FAKE_SUDO_LOCKED=1 >/dev/null 2>&1; then
    fail "repair without a sudo ticket leaves the migration pending"
  fi
  [[ $(<"$env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf") == "$STOCK_HOOKS" &&
    -f $env_dir/etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew && ! -e $env_dir/state/rebuild-pending ]] ||
    fail "repair without a sudo ticket leaves the configuration intact"
  pass "repair without a sudo ticket fails before promotion"
fi

# 9. Drop-ins lacking a trailing newline are still separated when computing effective hooks.
env_dir="$test_tmp/no-trailing-newline"
mkdir -p "$env_dir/etc/mkinitcpio.conf.d"
printf "HOOKS=(base udev)" >"$env_dir/etc/mkinitcpio.conf"
printf "HOOKS+=(filesystems)" >"$env_dir/etc/mkinitcpio.conf.d/10-first.conf"
printf "HOOKS+=(fsck)" >"$env_dir/etc/mkinitcpio.conf.d/20-second.conf"
hooks=$("$ROOT/bin/omarchy-boot-mkinitcpio-hooks" "$env_dir/etc/mkinitcpio.conf" "$env_dir/etc/mkinitcpio.conf.d")
[[ $hooks == *"base udev filesystems fsck"* ]] || fail "missing trailing newline breaks effective hooks parsing" "$hooks"
pass "omarchy-boot-mkinitcpio-hooks separates drop-ins lacking trailing newlines"
