#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
limine="$test_tmp/limine-entry-tool.d"
cmdline="$test_tmp/cmdline.d"
mkdir -p "$mock_bin" "$limine" "$cmdline"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${TEST_QCOM:-1} == "1" ]]
SH
cat >"$mock_bin/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
local_dt=${TEST_DT:-asus,zenbook-a14-ux3407na}
for arg in "$@"; do
  if [[ $arg == "$local_dt" ]]; then
    exit 0
  fi
done
exit 1
SH
chmod +x "$mock_bin"/*

run_boot_leaf() {
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_ZENBOOK_A14_UX3407NA_LIMINE_CONFIG_DIR="$limine" \
    OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    bash -euo pipefail -c 'source "$1"' _ "$ROOT/install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh"
}

# 1. Fresh UX3407NA install does not enable msm.psr_enabled=1
run_boot_leaf
[[ ! -e $cmdline/zenbook-a14-ux3407na.conf && ! -e $limine/zenbook-a14-ux3407na.conf ]] ||
  fail "fresh UX3407NA install leaves PSR disabled"
pass "fresh UX3407NA install leaves PSR disabled"

# 2. Existing systemd-boot drop-in with only msm.psr_enabled=1 is removed
printf 'msm.psr_enabled=1\n' >"$cmdline/zenbook-a14-ux3407na.conf"
run_boot_leaf
[[ ! -e $cmdline/zenbook-a14-ux3407na.conf ]] ||
  fail "boot leaf removes systemd-boot drop-in that only enabled PSR" "$(cat "$cmdline/zenbook-a14-ux3407na.conf")"
pass "boot leaf removes systemd-boot drop-in that only enabled PSR"

# 3. Quoted systemd-boot options survive stripping without failing
printf 'msm.psr_enabled=1 systemd.setenv="FOO=hello world"\n' >"$cmdline/zenbook-a14-ux3407na.conf"
run_boot_leaf
got=$(<"$cmdline/zenbook-a14-ux3407na.conf")
[[ $got == 'systemd.setenv="FOO=hello world"' ]] ||
  fail "boot leaf preserves quoted systemd-boot options" "$got"
pass "boot leaf preserves quoted systemd-boot options"

# 4. Quoted occurrence of msm.psr_enabled=1 inside a value is not altered
printf 'systemd.setenv="FOO=msm.psr_enabled=1" bar=1\n' >"$cmdline/zenbook-a14-ux3407na.conf"
run_boot_leaf
got=$(<"$cmdline/zenbook-a14-ux3407na.conf")
[[ $got == 'systemd.setenv="FOO=msm.psr_enabled=1" bar=1' ]] ||
  fail "boot leaf leaves quoted msm.psr_enabled=1 values untouched" "$got"
pass "boot leaf leaves quoted msm.psr_enabled=1 values untouched"
rm -f "$cmdline/zenbook-a14-ux3407na.conf"

# 5. Limine tabs and fallback entries are stripped while preserving siblings
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1\tqcom_aoss.prevent_aoss_sleep=1"\nKERNEL_CMDLINE[fallback]+=" msm.psr_enabled=1"\n' \
  >"$limine/zenbook-a14-ux3407na.conf"
run_boot_leaf
got=$(<"$limine/zenbook-a14-ux3407na.conf")
[[ $got == 'KERNEL_CMDLINE[default]+=" qcom_aoss.prevent_aoss_sleep=1"' ]] ||
  fail "boot leaf strips tab-separated and fallback Limine PSR entries" "$got"
pass "boot leaf strips tab-separated and fallback Limine PSR entries"

# 6. Trial boot handles differing systemd-boot and Limine copies independently
printf 'msm.psr_enabled=1\n' >"$cmdline/zenbook-a14-ux3407na.conf"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1 other_opt=1"\n' >"$limine/zenbook-a14-ux3407na.conf"
owed="$test_tmp/owed"
OMARCHY_ZENBOOK_A14_UX3407NA_OWED_MARKER="$owed" run_boot_leaf
[[ ! -e $cmdline/zenbook-a14-ux3407na.conf ]] ||
  fail "trial boot removes empty systemd-boot drop-in" "$(cat "$cmdline/zenbook-a14-ux3407na.conf")"
got=$(<"$limine/zenbook-a14-ux3407na.conf")
[[ $got == 'KERNEL_CMDLINE[default]+=" other_opt=1"' ]] ||
  fail "trial boot preserves sibling Limine option when systemd-boot drop-in becomes empty" "$got"
[[ -e $owed ]] || fail "boot leaf writes owed marker when modifying drop-ins"
pass "trial boot updates systemd-boot and Limine drop-ins independently"

# 7. Non-UX3407NA device tree leaves drop-ins untouched
printf 'msm.psr_enabled=1\n' >"$cmdline/zenbook-a14-ux3407na.conf"
TEST_DT="asus,zenbook-a16-ux3607oa" run_boot_leaf
got=$(<"$cmdline/zenbook-a14-ux3407na.conf")
[[ $got == "msm.psr_enabled=1" ]] ||
  fail "boot leaf skips non-UX3407NA device trees" "$got"
pass "boot leaf skips non-UX3407NA device trees"
