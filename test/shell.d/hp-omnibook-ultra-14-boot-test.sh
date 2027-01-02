#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_platform_fixtures "hp-omnibook-ultra-14-boot-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin" "$test_tmp/empty-limine" "$test_tmp/empty-cmdline" "$test_tmp/empty-modules"
printf 'quiet\n' >"$test_tmp/proc-cmdline"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_QCOM:-1} == 1 ]]
SH
cat >"$mock_bin/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
local_dt=${TEST_DT:-hp,omnibook-ultra-kg0xxx}
for arg in "$@"; do
  [[ $arg == "$local_dt" ]] && exit 0
done
exit 1
SH
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
[[ ${TEST_BACKEND_FAIL:-0} == 0 ]] || exit 1
printf '%s\n' "${TEST_BACKENDS:-limine}"
SH
cat >"$mock_bin/omarchy-boot-cmdline" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"\$TEST_CMDLINE_LOG"
if [[ \${1:-} == "unset" && \${3:-} == "--if-exact" ]]; then
  exec "$ROOT/bin/omarchy-boot-cmdline" "\$@"
fi
SH
cat >"$mock_bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
[[ ${TEST_REBUILD_FAIL:-0} == 0 ]] || exit 1
echo rebuild >>"$TEST_REBUILD_LOG"
SH
cat >"$mock_bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
[[ ${TEST_INSPECT_FAIL:-0} == 0 ]] || exit 1
printf '%s\n' "${TEST_EFFECTIVE_CMDLINE:-quiet}"
SH
cat >"$mock_bin/limine-entry-tool" <<'SH'
#!/bin/bash
[[ ${TEST_INSPECT_FAIL:-0} == 0 ]] || exit 1
entry=${2:-default}
if [[ -n ${TEST_LIMINE_MAP_FILE:-} ]] && grep -q "^${entry}=" "$TEST_LIMINE_MAP_FILE"; then
  sed -n "s/^${entry}=//p" "$TEST_LIMINE_MAP_FILE"
else
  printf '%s\n' "${TEST_EFFECTIVE_CMDLINE:-quiet}"
fi
SH
cat >"$mock_bin/pacman" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-Qqo" && -n ${TEST_OWNED_KERNEL_FILE:-} ]]; then
  if grep -qxF "${2:-}" "$TEST_OWNED_KERNEL_FILE"; then
    basename "$(dirname "$2")"
    exit 0
  fi
fi
exit 1
SH
chmod +x "$mock_bin"/*

run_boot_leaf() {
  OMARCHY_BOOT_LIMINE_DROPINS="${TEST_LIMINE_DIR:-$test_tmp/empty-limine}" \
  OMARCHY_BOOT_CMDLINE_DIR="${TEST_CMDLINE_DIR:-$test_tmp/empty-cmdline}" \
  OMARCHY_PSR_PROC_CMDLINE="${TEST_PROC_CMDLINE:-$test_tmp/proc-cmdline}" \
  OMARCHY_PSR_LIMINE_FUNCTIONS="${TEST_LIMINE_FUNCTIONS:-$test_tmp/no-limine-functions}" \
  OMARCHY_PSR_MODULES_DIR="${TEST_MODULES_DIR:-$test_tmp/empty-modules}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_PSR_PENDING_MARKER="${TEST_PENDING_MARKER:-$test_tmp/leaf-pending}" \
  OMARCHY_HP_OMNIBOOK_ULTRA_14_PSR_SYNCED_MARKER="${TEST_SYNCED_MARKER:-$test_tmp/leaf-synced}" \
    PATH="$mock_bin:$ROOT/bin:$PATH" bash -c 'source "$1"' _ "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-14-boot.sh"
}

run_psr_sync() {
  OMARCHY_BOOT_LIMINE_DROPINS="${TEST_LIMINE_DIR:-$test_tmp/empty-limine}" \
  OMARCHY_BOOT_CMDLINE_DIR="${TEST_CMDLINE_DIR:-$test_tmp/empty-cmdline}" \
  OMARCHY_PSR_PROC_CMDLINE="${TEST_PROC_CMDLINE:-$test_tmp/proc-cmdline}" \
  OMARCHY_PSR_LIMINE_FUNCTIONS="${TEST_LIMINE_FUNCTIONS:-$test_tmp/no-limine-functions}" \
  OMARCHY_PSR_MODULES_DIR="${TEST_MODULES_DIR:-$test_tmp/empty-modules}" \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hw-msm-psr-sync" "$@"
}

cmdline_log="$test_tmp/cmdline.log"
rebuild_log="$test_tmp/rebuild.log"
: >"$cmdline_log"
: >"$rebuild_log"
TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" && $(<"$rebuild_log") == "rebuild" ]] ||
  fail "boot leaf enables PSR and rebuilds on standalone rerun" "$(<"$cmdline_log") / $(<"$rebuild_log")"
pass "boot leaf enables PSR and rebuilds on standalone rerun"

: >"$cmdline_log"
: >"$rebuild_log"
OMARCHY_FIRST_INSTALL=1 TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" && ! -s $rebuild_log ]] ||
  fail "boot leaf skips duplicate rebuild during first install" "$(<"$cmdline_log") / $(<"$rebuild_log")"
pass "boot leaf skips duplicate rebuild during first install"

: >"$cmdline_log"
: >"$rebuild_log"
deferred_rebuild_flag="$test_tmp/deferred-rebuild"
rm -f "$deferred_rebuild_flag"
OMARCHY_IMAGE_DEFERRED_HARDWARE=1 OMARCHY_IMAGE_BOOT_REBUILD="$deferred_rebuild_flag" \
  TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" && ! -s $rebuild_log && -e $deferred_rebuild_flag ]] ||
  fail "boot leaf marks deferred rebuild without duplicate rebuild during deferred hardware provisioning" "$(<"$cmdline_log") / $(<"$rebuild_log")"
pass "boot leaf marks deferred rebuild without duplicate rebuild during deferred hardware provisioning"

: >"$cmdline_log"
TEST_DT="lenovo,thinkpad-t14s-gen7" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf skips other device trees" "$(<"$cmdline_log")"
pass "boot leaf skips other device trees"

: >"$cmdline_log"
TEST_QCOM=0 TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf skips non-Qualcomm hosts" "$(<"$cmdline_log")"
pass "boot leaf skips non-Qualcomm hosts"

optout_dir="$test_tmp/optout-limine"
mkdir -p "$optout_dir"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=0"\n' >"$optout_dir/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_LIMINE_DIR="$optout_dir" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $optout_dir/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves group PSR opt-out on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves group PSR opt-out on rerun"

custom_dir="$test_tmp/custom-limine"
mkdir -p "$custom_dir"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1 foo=bar"\n' >"$custom_dir/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_LIMINE_DIR="$custom_dir" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -e $custom_dir/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves customized PSR drop-in on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves customized PSR drop-in on rerun"

masked_dir="$test_tmp/masked-cmdline"
mkdir -p "$masked_dir"
ln -s /dev/null "$masked_dir/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_CMDLINE_DIR="$masked_dir" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ -L $masked_dir/hp-omnibook-ultra-14-psr.conf && ! -s $cmdline_log ]] ||
  fail "boot leaf preserves masked PSR drop-in on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves masked PSR drop-in on rerun"

: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_EFFECTIVE_CMDLINE='quiet "msm.psr_enabled=0"' TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves quoted effective cmdline PSR opt-out" "$(<"$cmdline_log")"
pass "boot leaf preserves quoted effective cmdline PSR opt-out"

unmanaged_limine="$test_tmp/unmanaged-limine"
managed_cmdline="$test_tmp/managed-cmdline"
mkdir -p "$unmanaged_limine" "$managed_cmdline"
printf 'KERNEL_CMDLINE[default]+=" custom=1"\n' >"$unmanaged_limine/hp-omnibook-ultra-14-psr.conf"
printf 'msm.psr_enabled=1\n' >"$managed_cmdline/hp-omnibook-ultra-14-psr.conf"
pending_file="$test_tmp/pending-marker"
: >"$cmdline_log"
action=$(TEST_BACKENDS="systemd-boot" TEST_LIMINE_DIR="$unmanaged_limine" TEST_CMDLINE_DIR="$managed_cmdline" \
  TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=0' TEST_CMDLINE_LOG="$cmdline_log" \
  run_psr_sync --pending-marker "$pending_file" hp-omnibook-ultra-14-psr)
[[ $action == "rebuild-rollback" && -e $pending_file && -e $unmanaged_limine/hp-omnibook-ultra-14-psr.conf && ! -e $managed_cmdline/hp-omnibook-ultra-14-psr.conf && $(<"$cmdline_log") == "unset hp-omnibook-ultra-14-psr --if-exact msm.psr_enabled=1" ]] ||
  fail "psr sync removes only verified managed drop-in via boot helper, records pending marker, and keeps unmanaged custom file" "$action / $(<"$cmdline_log")"
pass "psr sync removes only verified managed drop-in via boot helper, records pending marker, and keeps unmanaged custom file"

printf 'quiet msm.psr_enabled=0\n' >"$test_tmp/proc-cmdline-optout"
: >"$cmdline_log"
TEST_BACKENDS="systemd-boot" TEST_PROC_CMDLINE="$test_tmp/proc-cmdline-optout" TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf
[[ ! -s $cmdline_log ]] || fail "boot leaf preserves running-kernel PSR opt-out on rerun" "$(<"$cmdline_log")"
pass "boot leaf preserves running-kernel PSR opt-out on rerun"

: >"$cmdline_log"
if TEST_BACKENDS="systemd-boot" TEST_INSPECT_FAIL=1 TEST_CMDLINE_LOG="$cmdline_log" run_boot_leaf 2>/dev/null; then
  fail "boot leaf fails nonzero when cmdline inspection fails"
fi
[[ ! -s $cmdline_log ]] || fail "boot leaf does not write PSR when inspection fails" "$(<"$cmdline_log")"
pass "boot leaf fails nonzero without writing when cmdline inspection fails"

modules_dir="$test_tmp/modules"
mkdir -p "$modules_dir/linux-omarchy" "$modules_dir/linux-removed"
touch "$modules_dir/linux-omarchy/modules.builtin" "$modules_dir/linux-removed/modules.builtin"
printf '%s\n' "$modules_dir/linux-omarchy/modules.builtin" >"$test_tmp/owned-kernels"
printf 'linux-omarchy=quiet\nlinux-removed=quiet msm.psr_enabled=0\n' >"$test_tmp/limine-map"
: >"$cmdline_log"
action=$(TEST_MODULES_DIR="$modules_dir" TEST_OWNED_KERNEL_FILE="$test_tmp/owned-kernels" \
  TEST_LIMINE_MAP_FILE="$test_tmp/limine-map" TEST_CMDLINE_LOG="$cmdline_log" \
  run_psr_sync hp-omnibook-ultra-14-psr)
[[ $action == "rebuild" && $(<"$cmdline_log") == "set hp-omnibook-ultra-14-psr msm.psr_enabled=1" ]] ||
  fail "psr sync ignores unowned removed kernel trees" "$action / $(<"$cmdline_log")"
pass "psr sync ignores unowned removed kernel trees"

printf 'quiet msm.psr_enabled=1\n' >"$test_tmp/proc-cmdline-on"
: >"$cmdline_log"
action=$(TEST_BACKENDS="systemd-boot" TEST_PROC_CMDLINE="$test_tmp/proc-cmdline-on" \
  TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=1' TEST_CMDLINE_LOG="$cmdline_log" \
  run_psr_sync hp-omnibook-ultra-14-psr)
[[ $action == "unchanged" && ! -s $cmdline_log ]] ||
  fail "psr sync is unchanged when PSR is configured and active" "$action"
pass "psr sync is unchanged when PSR is configured and active"

: >"$cmdline_log"
action=$(TEST_BACKENDS="systemd-boot" TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=1' TEST_CMDLINE_LOG="$cmdline_log" \
  run_psr_sync hp-omnibook-ultra-14-psr)
[[ $action == "rebuild" && ! -s $cmdline_log ]] ||
  fail "psr sync requests rebuild when PSR is configured but not yet active on running kernel" "$action"
pass "psr sync requests rebuild when PSR is configured but not yet active on running kernel"

: >"$cmdline_log"
action=$(TEST_BACKENDS="none" TEST_PROC_CMDLINE="$test_tmp/proc-cmdline-optout" TEST_CMDLINE_LOG="$cmdline_log" \
  run_psr_sync --allow-early-install hp-omnibook-ultra-14-psr)
[[ $action == "unchanged" && ! -s $cmdline_log ]] ||
  fail "psr sync preserves running-kernel opt-out during early install" "$action"
pass "psr sync preserves running-kernel opt-out during early install"

retry_dir="$test_tmp/retry-cmdline"
mkdir -p "$retry_dir"
printf 'msm.psr_enabled=1\n' >"$retry_dir/hp-omnibook-ultra-14-psr.conf"
retry_pending="$test_tmp/retry-pending"
: >"$cmdline_log"
: >"$rebuild_log"
if TEST_BACKENDS="systemd-boot" TEST_CMDLINE_DIR="$retry_dir" TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=0' \
  TEST_PENDING_MARKER="$retry_pending" TEST_REBUILD_FAIL=1 TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf 2>/dev/null; then
  fail "standalone boot leaf fails when rollback rebuild fails"
fi
[[ ! -e $retry_dir/hp-omnibook-ultra-14-psr.conf && -e $retry_pending ]] ||
  fail "standalone boot leaf keeps pending marker after failed rollback rebuild"
TEST_BACKENDS="systemd-boot" TEST_CMDLINE_DIR="$retry_dir" TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=0' \
  TEST_PENDING_MARKER="$retry_pending" TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ $(<"$rebuild_log") == "rebuild" && ! -e $retry_pending ]] ||
  fail "standalone boot leaf retries rollback rebuild and clears pending marker"
pass "standalone boot leaf retries failed rollback rebuild cleanly"

overridden_limine="$test_tmp/overridden-limine"
mkdir -p "$overridden_limine"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"\n' >"$overridden_limine/hp-omnibook-ultra-14-psr.conf"
: >"$cmdline_log"
: >"$rebuild_log"
TEST_LIMINE_DIR="$overridden_limine" TEST_EFFECTIVE_CMDLINE='quiet' \
  TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ ! -s $cmdline_log && ! -s $rebuild_log ]] ||
  fail "boot leaf avoids repeated rebuilds when Limine overrides effective cmdline" "$(<"$cmdline_log") / $(<"$rebuild_log")"
pass "boot leaf avoids repeated rebuilds when Limine overrides effective cmdline"

: >"$cmdline_log"
: >"$rebuild_log"
TEST_BACKENDS="none" TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ ! -s $cmdline_log && ! -s $rebuild_log ]] ||
  fail "standalone boot leaf does not touch unmanaged boot loaders" "$(<"$cmdline_log") / $(<"$rebuild_log")"
pass "standalone boot leaf does not touch unmanaged boot loaders"

idempotent_synced="$test_tmp/idempotent-synced"
rm -f "$idempotent_synced"
: >"$cmdline_log"
: >"$rebuild_log"
TEST_BACKENDS="systemd-boot" TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=1' \
  TEST_SYNCED_MARKER="$idempotent_synced" TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ $(<"$rebuild_log") == "rebuild" && -e $idempotent_synced ]] ||
  fail "standalone boot leaf rebuilds once and records synced marker before reboot"
: >"$rebuild_log"
TEST_BACKENDS="systemd-boot" TEST_EFFECTIVE_CMDLINE='quiet msm.psr_enabled=1' \
  TEST_SYNCED_MARKER="$idempotent_synced" TEST_CMDLINE_LOG="$cmdline_log" TEST_REBUILD_LOG="$rebuild_log" run_boot_leaf
[[ ! -s $rebuild_log ]] ||
  fail "standalone boot leaf skips repeated rebuilds before reboot once synced" "$(<"$rebuild_log")"
pass "standalone boot leaf skips repeated rebuilds before reboot once synced"
