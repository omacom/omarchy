#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

# Run both hardware helpers against the fixture's DMI files.
for helper in omarchy-hw-surface omarchy-hw-match; do
  sed 's|/sys/class/dmi/id|"$TEST_DMI_DIR"|g' "$ROOT/bin/$helper" >"$mock_bin/$helper"
done

cat >"$mock_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ ${TEST_X86:-1} == "1" ]]
SH

cat >"$mock_bin/systemd-detect-virt" <<'SH'
#!/bin/bash
[[ ${TEST_IN_CHROOT:-0} == "1" ]]
SH

cat >"$mock_bin/modprobe" <<'SH'
#!/bin/bash
if [[ -n ${TEST_CALL_LOG:-} ]]; then
  printf 'modprobe %s\n' "$*" >>"$TEST_CALL_LOG"
fi
SH

cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
if [[ -n ${TEST_CALL_LOG:-} ]]; then
  printf 'systemctl %s\n' "$*" >>"$TEST_CALL_LOG"
fi
case ${1:-} in
  is-active) [[ ${TEST_THERMALD_ACTIVE:-0} == "1" ]] ;;
  is-enabled) [[ ${TEST_THERMALD_ENABLED:-0} == "1" ]] ;;
esac
SH

chmod +x "$mock_bin"/*

run_leaf() {
  local dmi_dir=$1 thermald_dir=$2 modules_dir=$3 systemd_dir=$4
  shift 4
  env -u OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR -u OMARCHY_IMAGE_DEFERRED_HARDWARE \
    PATH="$mock_bin:$PATH" \
    TEST_DMI_DIR="$dmi_dir" \
    OMARCHY_SURFACE_LAPTOP_SE_THERMALD_DIR="$thermald_dir" \
    OMARCHY_SURFACE_LAPTOP_SE_MODULES_LOAD_DIR="$modules_dir" \
    OMARCHY_SURFACE_LAPTOP_SE_SYSTEMD_DIR="$systemd_dir" \
    "$@" \
    bash -euo pipefail -c 'source "$1"' _ "$ROOT/install/hardware/microsoft/fix-surface-laptop-se-thermal.sh"
}

dmi_se="$test_tmp/dmi-se"
mkdir -p "$dmi_se"
printf 'Microsoft Corporation\n' >"$dmi_se/sys_vendor"
printf 'Surface Laptop SE\n' >"$dmi_se/product_name"

# 1. Installs thermal-conf.xml, modules-load.d, and thermald drop-in with explicit modes on Surface Laptop SE
out1="$test_tmp/out1"
(
  umask 077
  run_leaf "$dmi_se" "$out1/thermald" "$out1/modules-load.d" "$out1/systemd"
)

grep -qx 'intel_rapl_msr' "$out1/modules-load.d/surface-laptop-se-rapl.conf" ||
  fail "installs intel_rapl_msr modules-load drop-in on Surface Laptop SE"
grep -q 'After=systemd-modules-load.service' "$out1/systemd/thermald.service.d/20-surface-laptop-se-rapl.conf" ||
  fail "installs thermald RAPL wait drop-in on Surface Laptop SE"
grep -q '<ProductName>Surface Laptop SE</ProductName>' "$out1/thermald/thermal-conf.xml" ||
  fail "installs thermal-conf.xml matching Surface Laptop SE"
grep -q '<Temperature>75000</Temperature>' "$out1/thermald/thermal-conf.xml" ||
  fail "sets 75 C passive trip temperature in thermal-conf.xml"
[[ $(stat -c '%a' "$out1/thermald") == "755" &&
  $(stat -c '%a' "$out1/modules-load.d") == "755" &&
  $(stat -c '%a' "$out1/systemd/thermald.service.d") == "755" ]] ||
  fail "creates target directories with 0755 regardless of umask"
[[ $(stat -c '%a' "$out1/thermald/thermal-conf.xml") == "644" &&
  $(stat -c '%a' "$out1/modules-load.d/surface-laptop-se-rapl.conf") == "644" &&
  $(stat -c '%a' "$out1/systemd/thermald.service.d/20-surface-laptop-se-rapl.conf") == "644" ]] ||
  fail "writes config files with 0644 regardless of umask"
pass "installs thermald 75 C config and RAPL drop-ins with 0755/0644 modes on Surface Laptop SE"

# 2. Preserves an existing user-authored thermal-conf.xml while installing drop-ins
out2="$test_tmp/out2"
mkdir -p "$out2/thermald"
printf '<!-- custom -->\n' >"$out2/thermald/thermal-conf.xml"
run_leaf "$dmi_se" "$out2/thermald" "$out2/modules-load.d" "$out2/systemd"

[[ $(<"$out2/thermald/thermal-conf.xml") == "<!-- custom -->" ]] ||
  fail "preserves existing thermal-conf.xml" "$(<"$out2/thermald/thermal-conf.xml")"
[[ -f $out2/modules-load.d/surface-laptop-se-rapl.conf ]] ||
  fail "still installs modules-load drop-in when thermal-conf.xml exists"
[[ -f $out2/systemd/thermald.service.d/20-surface-laptop-se-rapl.conf ]] ||
  fail "still installs thermald systemd drop-in when thermal-conf.xml exists"
pass "preserves existing thermal-conf.xml while installing RAPL drop-ins"

# 3. Preserves a dangling thermal-conf.xml symlink untouched
out_link="$test_tmp/out-link"
mkdir -p "$out_link/thermald"
ln -s "$test_tmp/missing-target.xml" "$out_link/thermald/thermal-conf.xml"
run_leaf "$dmi_se" "$out_link/thermald" "$out_link/modules-load.d" "$out_link/systemd"

[[ -L $out_link/thermald/thermal-conf.xml &&
  $(readlink "$out_link/thermald/thermal-conf.xml") == "$test_tmp/missing-target.xml" &&
  ! -e $test_tmp/missing-target.xml ]] ||
  fail "preserves dangling thermal-conf.xml symlink untouched"
[[ -f $out_link/modules-load.d/surface-laptop-se-rapl.conf &&
  -f $out_link/systemd/thermald.service.d/20-surface-laptop-se-rapl.conf ]] ||
  fail "still installs RAPL drop-ins when thermal-conf.xml is a dangling symlink"
pass "preserves dangling thermal-conf.xml symlink untouched"

# 4. Skips non-Surface-Laptop-SE hardware, wrong vendor, missing DMI dir, and non-x86 platforms
dmi_other="$test_tmp/dmi-other"
mkdir -p "$dmi_other"
printf 'Microsoft Corporation\n' >"$dmi_other/sys_vendor"
printf 'Surface Laptop SE Plus\n' >"$dmi_other/product_name"

out3="$test_tmp/out3"
run_leaf "$dmi_other" "$out3/thermald" "$out3/modules-load.d" "$out3/systemd"
[[ ! -e $out3/thermald && ! -e $out3/modules-load.d && ! -e $out3/systemd ]] ||
  fail "skips other Surface models"
pass "skips other Surface models"

dmi_wrong_vendor="$test_tmp/dmi-wrong-vendor"
mkdir -p "$dmi_wrong_vendor"
printf 'Contoso\n' >"$dmi_wrong_vendor/sys_vendor"
printf 'Surface Laptop SE\n' >"$dmi_wrong_vendor/product_name"

out_vendor="$test_tmp/out-vendor"
run_leaf "$dmi_wrong_vendor" "$out_vendor/thermald" "$out_vendor/modules-load.d" "$out_vendor/systemd"
[[ ! -e $out_vendor/thermald && ! -e $out_vendor/modules-load.d && ! -e $out_vendor/systemd ]] ||
  fail "skips matching product_name with wrong sys_vendor"
pass "skips matching product_name with wrong sys_vendor"

out_missing_dmi="$test_tmp/out-missing-dmi"
run_leaf "$test_tmp/dmi-missing" "$out_missing_dmi/thermald" "$out_missing_dmi/modules-load.d" "$out_missing_dmi/systemd"
[[ ! -e $out_missing_dmi/thermald && ! -e $out_missing_dmi/modules-load.d && ! -e $out_missing_dmi/systemd ]] ||
  fail "skips missing DMI directory"
pass "skips missing DMI directory"

out4="$test_tmp/out4"
run_leaf "$dmi_se" "$out4/thermald" "$out4/modules-load.d" "$out4/systemd" TEST_X86=0
[[ ! -e $out4/thermald && ! -e $out4/modules-load.d && ! -e $out4/systemd ]] ||
  fail "skips non-x86 platforms"
pass "skips non-x86 platforms"

# 5. Live-apply behavior: chroot skip, active restart, inactive skip, and deferred first-boot start
run_systemd="$test_tmp/run-systemd"
mkdir -p "$run_systemd"

chroot_out="$test_tmp/live-chroot"
chroot_log="$test_tmp/live-chroot.log"
: >"$chroot_log"
run_leaf "$dmi_se" "$chroot_out/thermald" "$chroot_out/modules-load.d" "$chroot_out/systemd" \
  OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR="$run_systemd" \
  TEST_IN_CHROOT=1 TEST_THERMALD_ACTIVE=1 TEST_CALL_LOG="$chroot_log"
[[ -f $chroot_out/thermald/thermal-conf.xml ]] ||
  fail "chroot run still writes config files"
[[ ! -s $chroot_log ]] ||
  fail "chroot run skips live modprobe and systemctl calls" "$(cat "$chroot_log")"
pass "chroot run writes configs and skips live apply"

active_out="$test_tmp/live-active"
active_log="$test_tmp/live-active.log"
: >"$active_log"
run_leaf "$dmi_se" "$active_out/thermald" "$active_out/modules-load.d" "$active_out/systemd" \
  OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR="$run_systemd" \
  TEST_IN_CHROOT=0 TEST_THERMALD_ACTIVE=1 TEST_CALL_LOG="$active_log"
expected_active=$'modprobe intel_rapl_msr\nsystemctl daemon-reload\nsystemctl is-active --quiet thermald.service\nsystemctl restart thermald.service'
[[ $(<"$active_log") == "$expected_active" ]] ||
  fail "active thermald restarts after modprobe and daemon-reload" "$(cat "$active_log")"
pass "active thermald restarts after modprobe and daemon-reload"

inactive_out="$test_tmp/live-inactive"
inactive_log="$test_tmp/live-inactive.log"
: >"$inactive_log"
run_leaf "$dmi_se" "$inactive_out/thermald" "$inactive_out/modules-load.d" "$inactive_out/systemd" \
  OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR="$run_systemd" \
  TEST_IN_CHROOT=0 TEST_THERMALD_ACTIVE=0 TEST_THERMALD_ENABLED=1 TEST_CALL_LOG="$inactive_log"
expected_inactive=$'modprobe intel_rapl_msr\nsystemctl daemon-reload\nsystemctl is-active --quiet thermald.service'
[[ $(<"$inactive_log") == "$expected_inactive" ]] ||
  fail "inactive thermald skips restart on normal live run" "$(cat "$inactive_log")"
pass "inactive thermald skips restart on normal live run"

deferred_out="$test_tmp/live-deferred"
deferred_log="$test_tmp/live-deferred.log"
: >"$deferred_log"
run_leaf "$dmi_se" "$deferred_out/thermald" "$deferred_out/modules-load.d" "$deferred_out/systemd" \
  OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR="$run_systemd" \
  OMARCHY_IMAGE_DEFERRED_HARDWARE=1 \
  TEST_IN_CHROOT=0 TEST_THERMALD_ACTIVE=0 TEST_THERMALD_ENABLED=1 TEST_CALL_LOG="$deferred_log"
expected_deferred=$'modprobe intel_rapl_msr\nsystemctl daemon-reload\nsystemctl is-active --quiet thermald.service\nsystemctl is-enabled --quiet thermald.service\nsystemctl start --no-block thermald.service'
[[ $(<"$deferred_log") == "$expected_deferred" ]] ||
  fail "deferred first-boot starts enabled inactive thermald with --no-block" "$(cat "$deferred_log")"
pass "deferred first-boot starts enabled inactive thermald with --no-block"

deferred_disabled_out="$test_tmp/live-deferred-disabled"
deferred_disabled_log="$test_tmp/live-deferred-disabled.log"
: >"$deferred_disabled_log"
run_leaf "$dmi_se" "$deferred_disabled_out/thermald" "$deferred_disabled_out/modules-load.d" "$deferred_disabled_out/systemd" \
  OMARCHY_SURFACE_LAPTOP_SE_RUN_SYSTEMD_DIR="$run_systemd" \
  OMARCHY_IMAGE_DEFERRED_HARDWARE=1 \
  TEST_IN_CHROOT=0 TEST_THERMALD_ACTIVE=0 TEST_THERMALD_ENABLED=0 TEST_CALL_LOG="$deferred_disabled_log"
expected_deferred_disabled=$'modprobe intel_rapl_msr\nsystemctl daemon-reload\nsystemctl is-active --quiet thermald.service\nsystemctl is-enabled --quiet thermald.service'
[[ $(<"$deferred_disabled_log") == "$expected_deferred_disabled" ]] ||
  fail "deferred first-boot does not start disabled thermald" "$(cat "$deferred_disabled_log")"
pass "deferred first-boot does not start disabled thermald"

# 6. Platform classifier marks the leaf as x86
leaf_platform=""
source "$ROOT/install/helpers/logging.sh"
omarchy_leaf_platform "hardware/microsoft/fix-surface-laptop-se-thermal.sh" leaf_platform ||
  fail "omarchy_leaf_platform recognizes fix-surface-laptop-se-thermal.sh"
[[ $leaf_platform == "x86" ]] ||
  fail "omarchy_leaf_platform classifies fix-surface-laptop-se-thermal.sh as x86" "$leaf_platform"
pass "omarchy_leaf_platform classifies fix-surface-laptop-se-thermal.sh as x86"
