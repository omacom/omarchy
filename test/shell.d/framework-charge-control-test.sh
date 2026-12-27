#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/framework/fix-framework-charge-control.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Fail loudly if the script tries to escalate when writing to a test modprobe dir.
stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
echo "unexpected sudo invocation: $*" >&2
exit 99
SH
chmod +x "$stub_bin/sudo"

run_sourced() {
  local dmi_dir=$1 modprobe_dir=$2
  OMARCHY_DMI_PATH="$dmi_dir" OMARCHY_MODPROBE_DIR="$modprobe_dir" PATH="$stub_bin:$PATH" \
    bash -eE -c 'source "$1"' bash "$leaf"
}

run_direct() {
  local dmi_dir=$1 modprobe_dir=$2
  OMARCHY_DMI_PATH="$dmi_dir" OMARCHY_MODPROBE_DIR="$modprobe_dir" PATH="$stub_bin:$PATH" \
    bash -euo pipefail "$leaf"
}

# 1. Framework sys_vendor (including surrounding whitespace) writes 10-cros-charge-control.conf.
fw_dmi="$test_tmp/dmi-framework"
fw_modprobe="$test_tmp/modprobe-framework"
mkdir -p "$fw_dmi"
printf '  Framework \r\n' >"$fw_dmi/sys_vendor"

run_sourced "$fw_dmi" "$fw_modprobe" || fail "Framework sys_vendor exits 0"
conf="$fw_modprobe/10-cros-charge-control.conf"
[[ -f $conf ]] || fail "Framework sys_vendor creates 10-cros-charge-control.conf"
grep -qx 'options cros_charge_control probe_with_fwk_charge_control=Y' "$conf" ||
  fail "10-cros-charge-control.conf sets probe_with_fwk_charge_control=Y" "$(cat "$conf")"
pass "Framework sys_vendor creates 10-cros-charge-control.conf"

# 2. Idempotency: second run leaves the file untouched and exits 0.
before_content=$(cat "$conf")
run_direct "$fw_dmi" "$fw_modprobe" || fail "second run on Framework exits 0"
after_content=$(cat "$conf")
[[ $after_content == "$before_content" ]] ||
  fail "second run leaves 10-cros-charge-control.conf unchanged"
pass "second run on Framework is idempotent"

# 3. Non-Framework sys_vendor (and wrong case) does nothing and exits 0.
lenovo_dmi="$test_tmp/dmi-lenovo"
lenovo_modprobe="$test_tmp/modprobe-lenovo"
mkdir -p "$lenovo_dmi" "$lenovo_modprobe"
printf 'LENOVO\n' >"$lenovo_dmi/sys_vendor"

run_sourced "$lenovo_dmi" "$lenovo_modprobe" || fail "non-Framework sys_vendor exits 0"
[[ ! -e $lenovo_modprobe/10-cros-charge-control.conf ]] ||
  fail "non-Framework sys_vendor does not create 10-cros-charge-control.conf"

lower_dmi="$test_tmp/dmi-lower"
lower_modprobe="$test_tmp/modprobe-lower"
mkdir -p "$lower_dmi" "$lower_modprobe"
printf 'framework\n' >"$lower_dmi/sys_vendor"

run_sourced "$lower_dmi" "$lower_modprobe" || fail "lowercase sys_vendor exits 0"
[[ ! -e $lower_modprobe/10-cros-charge-control.conf ]] ||
  fail "lowercase framework sys_vendor does not match case-sensitive Framework"
pass "non-Framework sys_vendor does nothing and exits 0"

# 4. Missing sys_vendor does nothing and exits 0.
missing_dmi="$test_tmp/dmi-missing"
missing_modprobe="$test_tmp/modprobe-missing"
mkdir -p "$missing_modprobe"

run_sourced "$missing_dmi" "$missing_modprobe" || fail "missing sys_vendor exits 0"
[[ ! -e $missing_modprobe/10-cros-charge-control.conf ]] ||
  fail "missing sys_vendor does not create 10-cros-charge-control.conf"
pass "missing sys_vendor does nothing and exits 0"

# 5. Existing admin override (probe_with_fwk_charge_control=N) in another *.conf is preserved.
override_modprobe="$test_tmp/modprobe-override"
mkdir -p "$override_modprobe"
cat >"$override_modprobe/99-local.conf" <<'CONF'
options cros_charge_control probe_with_fwk_charge_control=N
CONF

run_sourced "$fw_dmi" "$override_modprobe" || fail "admin override run exits 0"
[[ ! -e $override_modprobe/10-cros-charge-control.conf ]] ||
  fail "admin override prevents creating 10-cros-charge-control.conf"
grep -qx 'options cros_charge_control probe_with_fwk_charge_control=N' "$override_modprobe/99-local.conf" ||
  fail "admin override file is preserved"
pass "existing admin override is preserved"

# 6. Commented-out option in another *.conf does not block writing 10-cros-charge-control.conf.
comment_modprobe="$test_tmp/modprobe-comment"
mkdir -p "$comment_modprobe"
cat >"$comment_modprobe/99-comment.conf" <<'CONF'
# options cros_charge_control probe_with_fwk_charge_control=N
CONF

run_sourced "$fw_dmi" "$comment_modprobe" || fail "comment-only conf run exits 0"
[[ -f $comment_modprobe/10-cros-charge-control.conf ]] ||
  fail "commented-out option does not block creating 10-cros-charge-control.conf"
pass "commented-out option does not block setup"

# The opt-out must come last in the options kmod passes to the driver.
later_modprobe="$test_tmp/modprobe-later-optout"
run_sourced "$fw_dmi" "$later_modprobe" || fail "initial install for opt-out precedence test exits 0"
cat >"$later_modprobe/99-local.conf" <<'CONF'
options cros_charge_control probe_with_fwk_charge_control=N
CONF

options=$(modprobe -C "$later_modprobe" -c | awk '$1 == "options" && $2 == "cros_charge_control" { print $3 }')
[[ $options == $'probe_with_fwk_charge_control=Y\nprobe_with_fwk_charge_control=N' ]] ||
  fail "kmod applies the later opt-out last" "$options"

run_direct "$fw_dmi" "$later_modprobe" || fail "rerun after 99-local.conf opt-out exits 0"
grep -qx 'options cros_charge_control probe_with_fwk_charge_control=N' "$later_modprobe/99-local.conf" ||
  fail "rerun preserves 99-local.conf opt-out"
[[ ! -e $later_modprobe/cros-charge-control.conf ]] ||
  fail "rerun does not create unnumbered cros-charge-control.conf"
pass "99-local.conf opt-out overrides 10-cros-charge-control.conf and survives reruns"

local_dir="$test_tmp/local"
mkdir "$local_dir"
echo '# managed locally' >"$local_dir/10-cros-charge-control.conf"
run_direct "$fw_dmi" "$local_dir"
grep -qx '# managed locally' "$local_dir/10-cros-charge-control.conf" ||
  fail "setup overwrote the administrator's file"
pass "existing target is preserved"

cat >"$local_dir/01-local.conf" <<'CONF'
options cros-charge-control \
  probe_with_fwk_charge_control=N
CONF
rm "$local_dir/10-cros-charge-control.conf"
run_direct "$fw_dmi" "$local_dir"
[[ ! -e $local_dir/10-cros-charge-control.conf ]] || fail "continued opt-out was overridden"
pass "continued opt-out is respected"

echo 'blacklist cros-charge-control' >"$local_dir/01-local.conf"
run_direct "$fw_dmi" "$local_dir"
[[ ! -e $local_dir/10-cros-charge-control.conf ]] || fail "blacklisted driver was enabled"
pass "blacklisted driver is left alone"
