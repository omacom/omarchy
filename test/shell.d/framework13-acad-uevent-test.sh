#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

rule_template="$ROOT/default/udev/framework13-acad-refresh.rules"
hw_script="$ROOT/install/hardware/framework/fix-framework13-acad-uevent.sh"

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
exec "$@"
SH
chmod +x "$mock_bin"/*

make_dmi() {
  local dir="$1" vendor="$2" product="$3" family="${4:-}"
  mkdir -p "$dir"
  printf '%s\n' "$vendor" >"$dir/sys_vendor"
  printf '%s\n' "$product" >"$dir/product_name"
  if [[ -n $family ]]; then
    printf '%s\n' "$family" >"$dir/product_family"
  fi
}

dmi_non_fw="$test_tmp/dmi-non-fw"
dmi_wrong_vendor="$test_tmp/dmi-wrong-vendor"
dmi_wrong_vendor_13in="$test_tmp/dmi-wrong-vendor-13in"
dmi_fw16="$test_tmp/dmi-fw16"
dmi_fw12="$test_tmp/dmi-fw12"
dmi_fw13_12th="$test_tmp/dmi-fw13-12th"
dmi_fw13_intel="$test_tmp/dmi-fw13-intel"
dmi_fw13_amd="$test_tmp/dmi-fw13-amd"
dmi_fw13_pro="$test_tmp/dmi-fw13-pro"

make_dmi "$dmi_non_fw" "LENOVO" "ThinkPad X1 Carbon"
make_dmi "$dmi_wrong_vendor" "ACME" "Laptop 13"
make_dmi "$dmi_wrong_vendor_13in" "ACME" "Laptop" "13in Laptop"
make_dmi "$dmi_fw16" "Framework" "Laptop 16 (AMD Ryzen 7040 Series)" "16in Laptop"
make_dmi "$dmi_fw12" "Framework" "Laptop 12 (13th Gen Intel Core)" "12in Laptop"
make_dmi "$dmi_fw13_12th" "Framework" "Laptop (12th Gen Intel Core)" "13in Laptop"
make_dmi "$dmi_fw13_intel" "Framework" "Laptop 13 (Intel Core Ultra Series 1)"
make_dmi "$dmi_fw13_amd" "Framework" "Laptop 13 (AMD Ryzen 7040Series)"
make_dmi "$dmi_fw13_pro" "Framework" "Laptop 13 Pro (Intel Core Ultra Series 3)"

run_udev="$test_tmp/run-udev"
mkdir -p "$run_udev"

ps_with_acad="$test_tmp/ps-with-acad"
ps_without_acad="$test_tmp/ps-without-acad"
mkdir -p "$ps_with_acad/ACAD" "$ps_without_acad"

run_hw() {
  local dmi="$1" udev_dir="$2" run_dir="$3" ps_dir="$4" in_chroot="$5" log_file="$6"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    TEST_IN_CHROOT="$in_chroot" \
    TEST_UDEVADM_LOG="$log_file" \
    OMARCHY_FRAMEWORK13_DMI_DIR="$dmi" \
    OMARCHY_FRAMEWORK13_UDEV_RULES_DIR="$udev_dir" \
    OMARCHY_FRAMEWORK13_RUN_UDEV_DIR="$run_dir" \
    OMARCHY_FRAMEWORK13_POWER_SUPPLY_DIR="$ps_dir" \
    bash -eE -c 'source "$1"' bash "$hw_script"
}

# 2. Non-Framework, Framework Laptop 12, and Framework Laptop 16 are no-ops.
for case_dir in "$dmi_non_fw" "$dmi_wrong_vendor" "$dmi_wrong_vendor_13in" "$dmi_fw16" "$dmi_fw12"; do
  name=$(basename "$case_dir")
  out_udev="$test_tmp/udev-$name"
  out_log="$test_tmp/udevadm-$name.log"
  : >"$out_log"
  run_hw "$case_dir" "$out_udev" "$run_udev" "$ps_with_acad" 0 "$out_log"
  [[ ! -e $out_udev/99-omarchy-framework13-acad-refresh.rules ]] ||
    fail "$name must not install Framework 13 udev rule"
  [[ ! -s $out_log ]] || fail "$name must not call udevadm" "$(cat "$out_log")"
done
pass "non-Framework, Framework Laptop 12, and Framework Laptop 16 hardware are no-ops"

# 3. Framework Laptop 13 in chroot or without /run/udev writes rule without calling udevadm.
chroot_udev="$test_tmp/chroot-udev"
chroot_log="$test_tmp/chroot-udevadm.log"
: >"$chroot_log"
run_hw "$dmi_fw13_intel" "$chroot_udev" "$run_udev" "$ps_with_acad" 1 "$chroot_log"
cmp -s "$rule_template" "$chroot_udev/99-omarchy-framework13-acad-refresh.rules" ||
  fail "chroot install must write identical udev rule"
[[ ! -s $chroot_log ]] || fail "chroot install must skip udevadm reload and trigger" "$(cat "$chroot_log")"

no_run_udev="$test_tmp/no-run-udev"
no_run_log="$test_tmp/no-run-udevadm.log"
: >"$no_run_log"
run_hw "$dmi_fw13_pro" "$no_run_udev" "$test_tmp/missing-run-udev" "$ps_with_acad" 0 "$no_run_log"
cmp -s "$rule_template" "$no_run_udev/99-omarchy-framework13-acad-refresh.rules" ||
  fail "missing /run/udev install must write identical udev rule"
[[ ! -s $no_run_log ]] || fail "missing /run/udev must skip udevadm reload and trigger" "$(cat "$no_run_log")"
pass "Framework Laptop 13 in chroot or without /run/udev writes rule without calling udevadm"

# 4. Framework Laptop 13 on live system writes rule, reloads udev, and triggers ACAD when present.
live_udev="$test_tmp/live-udev"
live_log="$test_tmp/live-udevadm.log"
: >"$live_log"
run_hw "$dmi_fw13_amd" "$live_udev" "$run_udev" "$ps_with_acad" 0 "$live_log"
live_rule="$live_udev/99-omarchy-framework13-acad-refresh.rules"
cmp -s "$rule_template" "$live_rule" || fail "live run must install identical udev rule"
(( $(wc -l <"$live_log") == 2 )) ||
  fail "live run with ACAD must call udevadm reload and trigger" "$(cat "$live_log")"
[[ $(sed -n '1p' "$live_log") == "control --reload" ]] ||
  fail "live run must reload udev first" "$(cat "$live_log")"
[[ $(sed -n '2p' "$live_log") == "trigger --action=change --subsystem-match=power_supply --sysname-match=ACAD" ]] ||
  fail "live run must trigger ACAD change event after reload" "$(cat "$live_log")"
pass "Framework Laptop 13 on live system writes rule, reloads udev, and triggers ACAD"

# 5. 12th-gen Framework Laptop 13 matches via product_family and skips ACAD trigger when ACAD is absent.
gen12_udev="$test_tmp/gen12-udev"
gen12_log="$test_tmp/gen12-udevadm.log"
: >"$gen12_log"
run_hw "$dmi_fw13_12th" "$gen12_udev" "$run_udev" "$ps_without_acad" 0 "$gen12_log"
cmp -s "$rule_template" "$gen12_udev/99-omarchy-framework13-acad-refresh.rules" ||
  fail "12th-gen Framework Laptop 13 must install identical udev rule"
(( $(wc -l <"$gen12_log") == 1 )) && grep -qxF "control --reload" "$gen12_log" ||
  fail "live run without ACAD must only reload udev" "$(cat "$gen12_log")"
pass "12th-gen Framework Laptop 13 matches via product_family and skips trigger when ACAD is absent"

# 6. Re-running when already up to date is idempotent (no rewrite, no reload/trigger).
touch -d '2020-01-01 00:00:00 UTC' "$live_rule"
before_mtime=$(stat -c '%Y' "$live_rule")
: >"$live_log"
run_hw "$dmi_fw13_amd" "$live_udev" "$run_udev" "$ps_with_acad" 0 "$live_log"
after_mtime=$(stat -c '%Y' "$live_rule")
[[ $before_mtime == "$after_mtime" ]] || fail "idempotent re-run must not rewrite unchanged rule"
[[ ! -s $live_log ]] || fail "idempotent re-run must not call udevadm" "$(cat "$live_log")"

# Updating stale content rewrites the rule, reloads udev, and triggers ACAD.
printf '# stale\n' >"$live_rule"
: >"$live_log"
run_hw "$dmi_fw13_amd" "$live_udev" "$run_udev" "$ps_with_acad" 0 "$live_log"
cmp -s "$rule_template" "$live_rule" || fail "stale rule must be updated"
grep -qxF "control --reload" "$live_log" || fail "updating stale rule must reload udev" "$(cat "$live_log")"
grep -qxF "trigger --action=change --subsystem-match=power_supply --sysname-match=ACAD" "$live_log" ||
  fail "updating stale rule must trigger ACAD when present" "$(cat "$live_log")"
pass "re-running when up to date is idempotent and stale rules update cleanly"
