#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_MACHINE:-} == "$1" ]]
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SYSTEMCTL_LOG"
SH
cat >"$mock_bin/sleep" <<'SH'
#!/bin/bash
echo "$1" >>"$OMARCHY_VGASWITCHEROO_SWITCH.wait"
SH
chmod +x "$mock_bin"/*

leaf="$ROOT/install/hardware/apple/fix-mbp14-3-dgpu-power.sh"
gpuprefs_name=gpu-power-prefs-fa4ce28d-b62f-4c99-9cc3-6815686e30f9

run_leaf() {
  local machine=$1 efivars=$2 systemd_dir=$3 log=$4
  : >"$log"
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_PATH="$ROOT" \
    TEST_MACHINE="$machine" \
    TEST_SYSTEMCTL_LOG="$log" \
    OMARCHY_EFIVARS="$efivars" \
    OMARCHY_MBP14_3_DGPU_SYSTEMD_DIR="$systemd_dir" \
    bash -eE -c 'source "$1"' bash "$leaf"
}

gpu_bytes() {
  od -An -tx1 "$1" | tr -s ' \n' ' ' | sed 's/^ //; s/ $//'
}

# Another model is left completely alone.
efivars="$test_tmp/other-efivars"
mkdir -p "$efivars"
printf '\x07\x00\x00\x00\x00\x00\x00\x00' >"$efivars/$gpuprefs_name"
run_leaf MacBookPro14,2 "$efivars" "$test_tmp/other-systemd" "$test_tmp/other-systemctl.log"
[[ $(gpu_bytes "$efivars/$gpuprefs_name") == "07 00 00 00 00 00 00 00" ]] ||
  fail "another Mac keeps its firmware GPU preference" "$(gpu_bytes "$efivars/$gpuprefs_name")"
[[ ! -e $test_tmp/other-systemd ]] || fail "another Mac gets no dgpu-off service"
[[ ! -s $test_tmp/other-systemctl.log ]] || fail "another Mac runs no systemctl" "$(cat "$test_tmp/other-systemctl.log")"
pass "another Mac model is left untouched"

# A discrete preference becomes integrated, and the boot service is installed and enabled.
efivars="$test_tmp/efivars"
mkdir -p "$efivars"
printf '\x07\x00\x00\x00\x00\x00\x00\x00' >"$efivars/$gpuprefs_name"
systemd_dir="$test_tmp/systemd"
log="$test_tmp/systemctl.log"
run_leaf MacBookPro14,3 "$efivars" "$systemd_dir" "$log"
[[ $(gpu_bytes "$efivars/$gpuprefs_name") == "07 00 00 00 01 00 00 00" ]] ||
  fail "the firmware GPU preference becomes integrated" "$(gpu_bytes "$efivars/$gpuprefs_name")"
[[ -f $systemd_dir/omarchy-dgpu-off.service ]] || fail "the dgpu-off service is installed"
grep -qxF "enable omarchy-dgpu-off.service" "$log" ||
  fail "the dgpu-off service is enabled" "$(cat "$log")"
helper=omarchy-mbp14-3-dgpu-off
exec_target=$(sed -n 's/^ExecStart=//p' "$systemd_dir/omarchy-dgpu-off.service")
[[ $exec_target == "/usr/bin/$helper" && -x $ROOT/bin/$helper ]] ||
  fail "the unit starts the packaged dGPU helper" "$exec_target"
pass "the leaf sets the integrated preference and enables the boot service"

# An already-integrated preference is not rewritten.
touch -d '2000-01-01 00:00:00 UTC' "$efivars/$gpuprefs_name"
before_mtime=$(stat -c %Y "$efivars/$gpuprefs_name")
before_bytes=$(gpu_bytes "$efivars/$gpuprefs_name")
run_leaf MacBookPro14,3 "$efivars" "$systemd_dir" "$log"
[[ $(stat -c %Y "$efivars/$gpuprefs_name") == "$before_mtime" &&
  $(gpu_bytes "$efivars/$gpuprefs_name") == "$before_bytes" ]] ||
  fail "an already-integrated preference is not rewritten"
pass "an already-integrated preference is left untouched"

# A missing EFI variable is tolerated and does not stop the service install.
efivars="$test_tmp/no-efivars"
mkdir -p "$efivars"
missing_systemd="$test_tmp/missing-systemd"
run_leaf MacBookPro14,3 "$efivars" "$missing_systemd" "$test_tmp/missing-systemctl.log"
[[ ! -e $efivars/$gpuprefs_name ]] || fail "a missing EFI variable is not created"
[[ -f $missing_systemd/omarchy-dgpu-off.service ]] ||
  fail "the boot service is installed when the EFI variable is absent"
pass "a missing EFI variable is tolerated"

# The boot helper switches off only when Intel drives the panel.
run_off() {
  PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_VGASWITCHEROO_SWITCH="$1" "$ROOT/bin/$helper"
}

switch_file="$test_tmp/switch-igd"
printf '0:DIS: :Off:0000:01:00.0\n1:IGD:+:Pwr:0000:00:02.0\n' >"$switch_file"
run_off "$switch_file" >/dev/null
[[ $(<"$switch_file") == "OFF" ]] || fail "the helper switches the dGPU off when Intel is active" "$(<"$switch_file")"
pass "the helper switches the dGPU off when Intel drives the panel"

switch_file="$test_tmp/switch-discrete"
original=$'0:DIS: :Pwr:0000:01:00.0\n1:IGD-:Pwr:0000:00:02.0'
printf '%s\n' "$original" >"$switch_file"
run_off "$switch_file" >/dev/null
[[ $(<"$switch_file") == "$original" ]] ||
  fail "the helper leaves the dGPU on when Intel is not active" "$(<"$switch_file")"
pass "the helper leaves the dGPU on when Intel is not the active GPU"

switch_file="$test_tmp/switch-no-discrete"
original=$'1:IGD:+:Pwr:0000:00:02.0'
printf '%s\n' "$original" >"$switch_file"
run_off "$switch_file" >/dev/null
[[ $(<"$switch_file") == "$original" ]] ||
  fail "the helper does nothing without a discrete GPU" "$(<"$switch_file")"
pass "the helper does nothing when vga_switcheroo has no discrete GPU"
awk '{ ms += 1000 * $1 } END { exit !(ms > 0 && ms <= 3000) }' "$switch_file.wait" ||
  fail "the helper allows late registration without holding login for more than three seconds"
pass "the helper limits the wait for a missing GPU"
