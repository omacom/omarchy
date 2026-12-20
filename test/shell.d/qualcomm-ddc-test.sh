#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Qualcomm Snapdragon DP AUX DDC access: the rule lands only on that family,
# and an image's first boot replays the I2C devices after writing it.
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
require_platform_fixtures "Qualcomm DDC setup"

leaf="$ROOT/install/hardware/qualcomm/ddc-brightness.sh"
rule="$ROOT/default/udev/qualcomm-ddc.rules"

for platform in aarch64-qualcomm x86; do
  fake_platform "$test_tmp/$platform" "$platform"
done

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"
cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_UDEVADM_LOG"
SH
chmod +x "$mock_bin/udevadm"

run_leaf() {
  local platform=$1 rules_dir=$2 udev_log=$3
  shift 3
  env PATH="$test_tmp/$platform/bin:$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PROC_ROOT="$test_tmp/$platform/proc" \
    OMARCHY_QUALCOMM_DDC_RULES_DIR="$rules_dir" \
    TEST_UDEVADM_LOG="$udev_log" "$@" \
    bash -eE -c 'source "$1"' bash "$leaf" >"$test_tmp/output" 2>&1
}

other_log="$test_tmp/other-udevadm.log"
: >"$other_log"
run_leaf x86 "$test_tmp/other-rules" "$other_log" OMARCHY_IMAGE_DEFERRED_HARDWARE=1 ||
  fail "non-Qualcomm setup succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $test_tmp/other-rules/70-qualcomm-ddc.rules ]] || fail "non-Qualcomm setup installs no DDC rule"
[[ ! -s $other_log ]] || fail "non-Qualcomm setup runs no udevadm" "$(cat "$other_log")"
pass "non-Qualcomm machines get no DDC rule"

rules_dir="$test_tmp/qualcomm-rules"
udev_log="$test_tmp/qualcomm-udevadm.log"
: >"$udev_log"
run_leaf aarch64-qualcomm "$rules_dir" "$udev_log" ||
  fail "Qualcomm setup succeeds" "$(cat "$test_tmp/output")"
cmp -s "$rule" "$rules_dir/70-qualcomm-ddc.rules" || fail "Qualcomm setup installs the DDC rule"
[[ ! -s $udev_log ]] || fail "an install does not reload udev" "$(cat "$udev_log")"
pass "Qualcomm setup installs the DP AUX DDC rule"

image_rules="$test_tmp/image-rules"
image_log="$test_tmp/image-udevadm.log"
: >"$image_log"
run_leaf aarch64-qualcomm "$image_rules" "$image_log" OMARCHY_IMAGE_DEFERRED_HARDWARE=1 ||
  fail "Qualcomm first-boot setup succeeds" "$(cat "$test_tmp/output")"
grep -qxF "control --reload" "$image_log" || fail "first-boot setup reloads udev" "$(cat "$image_log")"
grep -qxF "trigger --action=add --subsystem-match=i2c-dev" "$image_log" ||
  fail "first-boot setup replays the I2C devices" "$(cat "$image_log")"
pass "Qualcomm first-boot setup reloads udev and replays the I2C devices"
