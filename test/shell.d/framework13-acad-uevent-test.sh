#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

rule_template="$ROOT/default/udev/framework13-acad-refresh.rules"
hw_script="$ROOT/install/hardware/framework/fix-framework13-acad-uevent.sh"
migration_script="$ROOT/migrations/1798330600.sh"

# 1. Shipped udev rule passes udevadm verify when available.
if command -v udevadm >/dev/null 2>&1; then
  udevadm verify --no-style "$rule_template" >/dev/null 2>&1 ||
    fail "udevadm verify failed on $rule_template" "$(udevadm verify --no-style "$rule_template" 2>&1 || true)"
  pass "udevadm verify passes on framework13-acad-refresh.rules"
else
  skip "udevadm not installed; skipping rule verification"
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

# Mirror bin/omarchy-hw-match against the fixture DMI directory.
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
grep -qi -- "$1" "$OMARCHY_FRAMEWORK13_DMI_DIR/product_name" "$OMARCHY_FRAMEWORK13_DMI_DIR/product_family" 2>/dev/null
SH
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_UDEVADM_LOG"
SH
cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == 1 ]]
SH
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
printf "%s\n" "$*" >>"$TEST_SUDO_LOG"
exec "$@"
SH
chmod +x "$mock_bin"/*

make_dmi() {
  local dir="$1" vendor="$2" product="$3"
  mkdir -p "$dir"
  printf '%s\n' "$vendor" >"$dir/sys_vendor"
  printf '%s\n' "$product" >"$dir/product_name"
}

dmi_non_fw="$test_tmp/dmi-non-fw"
dmi_wrong_vendor="$test_tmp/dmi-wrong-vendor"
dmi_fw16="$test_tmp/dmi-fw16"
dmi_fw13_intel="$test_tmp/dmi-fw13-intel"
dmi_fw13_amd="$test_tmp/dmi-fw13-amd"
dmi_fw13_pro="$test_tmp/dmi-fw13-pro"

make_dmi "$dmi_non_fw" "LENOVO" "ThinkPad X1 Carbon"
make_dmi "$dmi_wrong_vendor" "ACME" "Laptop 13"
make_dmi "$dmi_fw16" "Framework" "Laptop 16 (AMD Ryzen 7040 Series)"
make_dmi "$dmi_fw13_intel" "Framework" "Laptop 13 (Intel Core Ultra Series 1)"
make_dmi "$dmi_fw13_amd" "Framework" "Laptop 13 (AMD Ryzen 7040Series)"
make_dmi "$dmi_fw13_pro" "Framework" "Laptop 13 Pro (Intel Core Ultra Series 3)"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

run_hw() {
  local dmi="$1" udev_dir="$2" run_dir="$3" in_chroot="$4" log_file="$5"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    TEST_IN_CHROOT="$in_chroot" \
    TEST_UDEVADM_LOG="$log_file" \
    OMARCHY_FRAMEWORK13_DMI_DIR="$dmi" \
    OMARCHY_FRAMEWORK13_UDEV_RULES_DIR="$udev_dir" \
    OMARCHY_FRAMEWORK13_RUN_UDEV_DIR="$run_dir" \
    bash -eE -c 'source "$1"' bash "$hw_script"
}

# 2. Non-Framework and Framework Laptop 16 are no-ops.
for case_dir in "$dmi_non_fw" "$dmi_wrong_vendor" "$dmi_fw16"; do
  name=$(basename "$case_dir")
  out_udev="$test_tmp/udev-$name"
  out_log="$test_tmp/udevadm-$name.log"
  : >"$out_log"
  run_hw "$case_dir" "$out_udev" "$run_udev" 0 "$out_log"
  [[ ! -e $out_udev/99-omarchy-framework13-acad-refresh.rules ]] ||
    fail "$name must not install Framework 13 udev rule"
  [[ ! -s $out_log ]] || fail "$name must not call udevadm" "$(cat "$out_log")"
done
pass "non-Framework and Framework Laptop 16 hardware are no-ops"

# 3. Framework Laptop 13 in chroot or without /run/udev writes rule without calling udevadm.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
run_hw "$dmi_fw13_intel" "$chroot_udev" "$run_udev" 1 "$chroot_log"
cmp -s "$rule_template" "$chroot_udev/99-omarchy-framework13-acad-refresh.rules" ||
  fail "chroot install must write identical udev rule"
[[ ! -s $chroot_log ]] || fail "chroot install must skip udevadm reload" "$(cat "$chroot_log")"

no_run_udev="$test_tmp/no-run-udev"
no_run_log="$test_tmp/no-run-udevadm.log"
: >"$no_run_log"
run_hw "$dmi_fw13_pro" "$no_run_udev" "$test_tmp/missing-run-udev" 0 "$no_run_log"
cmp -s "$rule_template" "$no_run_udev/99-omarchy-framework13-acad-refresh.rules" ||
  fail "missing /run/udev install must write identical udev rule"
[[ ! -s $no_run_log ]] || fail "missing /run/udev must skip udevadm reload" "$(cat "$no_run_log")"
pass "Framework Laptop 13 in chroot or without /run/udev writes rule without calling udevadm"

# 4. Framework Laptop 13 on live system writes rule and reloads udev.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
run_hw "$dmi_fw13_amd" "$live_udev" "$run_udev" 0 "$live_log"
live_rule="$live_udev/99-omarchy-framework13-acad-refresh.rules"
cmp -s "$rule_template" "$live_rule" || fail "live run must install identical udev rule"
(( $(wc -l <"$live_log") == 1 )) && grep -qxF "control --reload" "$live_log" ||
  fail "live run must call udevadm control --reload once" "$(cat "$live_log")"
pass "Framework Laptop 13 on live system writes rule and reloads udev"

# 5. Re-running when already up to date is idempotent (no rewrite, no reload).
touch -d '2020-01-01 00:00:00 UTC' "$live_rule"
before_mtime=$(stat -c '%Y' "$live_rule")
: >"$live_log"
run_hw "$dmi_fw13_amd" "$live_udev" "$run_udev" 0 "$live_log"
after_mtime=$(stat -c '%Y' "$live_rule")
[[ $before_mtime == "$after_mtime" ]] || fail "idempotent re-run must not rewrite unchanged rule"
[[ ! -s $live_log ]] || fail "idempotent re-run must not call udevadm" "$(cat "$live_log")"

# Updating stale content rewrites the rule and reloads udev.
printf '# stale\n' >"$live_rule"
: >"$live_log"
run_hw "$dmi_fw13_amd" "$live_udev" "$run_udev" 0 "$live_log"
cmp -s "$rule_template" "$live_rule" || fail "stale rule must be updated"
grep -qxF "control --reload" "$live_log" || fail "updating stale rule must reload udev" "$(cat "$live_log")"
pass "re-running when up to date is idempotent and stale rules update cleanly"

# 6. Migration checks.
run_migration() {
  local dmi="$1" udev_dir="$2" omarchy_path="$3" sudo_log="$4" udev_log="$5"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$omarchy_path" \
    TEST_IN_CHROOT=0 \
    TEST_SUDO_LOG="$sudo_log" \
    TEST_UDEVADM_LOG="$udev_log" \
    OMARCHY_FRAMEWORK13_DMI_DIR="$dmi" \
    OMARCHY_FRAMEWORK13_UDEV_RULES_DIR="$udev_dir" \
    OMARCHY_FRAMEWORK13_RUN_UDEV_DIR="$run_udev" \
    bash -euo pipefail "$migration_script" >/dev/null
}

# 6a. Non-Framework and Framework 16 exit 0 without calling sudo.
for case_dir in "$dmi_non_fw" "$dmi_fw16"; do
  name=$(basename "$case_dir")
  mig_udev="$test_tmp/mig-udev-$name"
  mig_sudo="$test_tmp/mig-sudo-$name.log"
  mig_udevadm="$test_tmp/mig-udevadm-$name.log"
  : >"$mig_sudo"
  : >"$mig_udevadm"
  run_migration "$case_dir" "$mig_udev" "$ROOT" "$mig_sudo" "$mig_udevadm"
  [[ ! -s $mig_sudo ]] || fail "migration on $name must not invoke sudo" "$(cat "$mig_sudo")"
  [[ ! -e $mig_udev/99-omarchy-framework13-acad-refresh.rules ]] ||
    fail "migration on $name must not install rule"
done
pass "migration exits 0 without sudo on non-Framework and Framework 16 hardware"

# 6b. Missing template exits 75 without calling sudo.
empty_omarchy="$test_tmp/empty-omarchy"
mkdir -p "$empty_omarchy"
mig_defer_sudo="$test_tmp/mig-defer-sudo.log"
mig_defer_udevadm="$test_tmp/mig-defer-udevadm.log"
: >"$mig_defer_sudo"
: >"$mig_defer_udevadm"
set +e
run_migration "$dmi_fw13_intel" "$test_tmp/mig-defer-udev" "$empty_omarchy" "$mig_defer_sudo" "$mig_defer_udevadm"
defer_status=$?
set -e
(( defer_status == 75 )) || fail "migration must exit 75 when rule template is missing (got $defer_status)"
[[ ! -s $mig_defer_sudo ]] || fail "deferred migration must not invoke sudo" "$(cat "$mig_defer_sudo")"
pass "migration defers with exit 75 when rule template is not yet installed"

# 6c. Framework Laptop 13 installs rule and reloads udev when missing, then no-ops without sudo.
mig_fw13_udev="$test_tmp/mig-fw13-udev"
mig_fw13_sudo="$test_tmp/mig-fw13-sudo.log"
mig_fw13_udevadm="$test_tmp/mig-fw13-udevadm.log"
: >"$mig_fw13_sudo"
: >"$mig_fw13_udevadm"
run_migration "$dmi_fw13_intel" "$mig_fw13_udev" "$ROOT" "$mig_fw13_sudo" "$mig_fw13_udevadm"
cmp -s "$rule_template" "$mig_fw13_udev/99-omarchy-framework13-acad-refresh.rules" ||
  fail "migration must install rule on Framework Laptop 13"
[[ -s $mig_fw13_sudo ]] || fail "migration must invoke sudo when installing missing rule"
grep -qxF "control --reload" "$mig_fw13_udevadm" ||
  fail "migration must reload udev on Framework Laptop 13" "$(cat "$mig_fw13_udevadm")"

: >"$mig_fw13_sudo"
: >"$mig_fw13_udevadm"
run_migration "$dmi_fw13_intel" "$mig_fw13_udev" "$ROOT" "$mig_fw13_sudo" "$mig_fw13_udevadm"
[[ ! -s $mig_fw13_sudo ]] || fail "idempotent migration must not invoke sudo when already up to date" "$(cat "$mig_fw13_sudo")"
[[ ! -s $mig_fw13_udevadm ]] || fail "idempotent migration must not reload udev when already up to date" "$(cat "$mig_fw13_udevadm")"
pass "migration installs and reloads on Framework Laptop 13, then no-ops without sudo"
