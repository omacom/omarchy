#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/powerprofilesctl" <<'SH'
#!/bin/bash
printf '%s\n' "${TEST_PPD_PROFILE:-balanced}"
SH
cat >"$mock_bin/omarchy-hw-intel-ptl" <<'SH'
#!/bin/bash
[[ ${TEST_IS_PTL:-1} == 1 ]]
SH
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${TEST_DMI:-83SE} == "${1:-}" ]]
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SYSTEMCTL_LOG"
SH
chmod +x "$mock_bin"/*

profiles="$test_tmp/platform-profile"
mkdir -p "$profiles/platform-profile-0" "$profiles/platform-profile-1"
printf 'SoC Power Slider\n' >"$profiles/platform-profile-0/name"
printf 'balanced\n' >"$profiles/platform-profile-0/profile"
printf 'ideapad-laptop\n' >"$profiles/platform-profile-1/name"
printf 'balanced\n' >"$profiles/platform-profile-1/profile"

# 1. In balanced mode, switch only ideapad-laptop to low-power and leave SoC Power Slider on balanced.
PATH="$mock_bin:$PATH" \
  TEST_PPD_PROFILE=balanced \
  OMARCHY_PLATFORM_PROFILE_ROOT="$profiles" \
  "$ROOT/bin/omarchy-powerprofiles-yoga9" apply
[[ $(<"$profiles/platform-profile-0/profile") == "balanced" ]] || fail "SoC Power Slider must remain balanced"
[[ $(<"$profiles/platform-profile-1/profile") == "low-power" ]] || fail "ideapad-laptop must switch to low-power in balanced mode"
pass "apply switches ideapad-laptop to low-power while keeping SoC Power Slider balanced"

# 2. A balanced ideapad handler is only changed when the selected profile is balanced.
printf 'performance\n' >"$profiles/platform-profile-0/profile"
printf 'balanced\n' >"$profiles/platform-profile-1/profile"
PATH="$mock_bin:$PATH" \
  TEST_PPD_PROFILE=performance \
  OMARCHY_PLATFORM_PROFILE_ROOT="$profiles" \
  "$ROOT/bin/omarchy-powerprofiles-yoga9" apply
[[ $(<"$profiles/platform-profile-1/profile") == "balanced" ]] || fail "performance mode must leave ideapad-laptop untouched"
pass "apply leaves ideapad-laptop untouched in performance mode"

# 3. Missing ideapad-laptop handler is a clean no-op.
empty_profiles="$test_tmp/empty-profiles"
mkdir -p "$empty_profiles/platform-profile-0"
printf 'SoC Power Slider\n' >"$empty_profiles/platform-profile-0/name"
printf 'balanced\n' >"$empty_profiles/platform-profile-0/profile"
PATH="$mock_bin:$PATH" \
  TEST_PPD_PROFILE=balanced \
  OMARCHY_PLATFORM_PROFILE_ROOT="$empty_profiles" \
  "$ROOT/bin/omarchy-powerprofiles-yoga9" apply
[[ $(<"$empty_profiles/platform-profile-0/profile") == "balanced" ]] || fail "SoC Power Slider must remain balanced without ideapad-laptop"
pass "apply is a clean no-op when ideapad-laptop handler is absent"

# 4. Hardware installer skips non-83SE machines and installs/enables on 83SE.
non_yoga_systemd="$test_tmp/non-yoga-systemd"
non_yoga_log="$test_tmp/non-yoga-systemctl.log"
: >"$non_yoga_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  TEST_IS_PTL=1 TEST_DMI=OTHER TEST_SYSTEMCTL_LOG="$non_yoga_log" \
  OMARCHY_YOGA9_SYSTEMD_DIR="$non_yoga_systemd" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-yoga-9-14iph11-power.sh"
[[ ! -e $non_yoga_systemd/omarchy-powerprofiles-yoga9.service ]] || fail "non-83SE host must not install yoga9 unit"
pass "hardware installer skips non-83SE hardware"

yoga_systemd="$test_tmp/yoga-systemd"
yoga_log="$test_tmp/yoga-systemctl.log"
: >"$yoga_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  TEST_IS_PTL=1 TEST_DMI=83SE TEST_SYSTEMCTL_LOG="$yoga_log" \
  OMARCHY_YOGA9_SYSTEMD_DIR="$yoga_systemd" \
  OMARCHY_IMAGE_DEFERRED_HARDWARE=1 \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/lenovo/fix-yoga-9-14iph11-power.sh"
[[ -f $yoga_systemd/omarchy-powerprofiles-yoga9.service ]] || fail "83SE host must install yoga9 unit"
grep -q "enable omarchy-powerprofiles-yoga9.service" "$yoga_log" || fail "83SE host must enable yoga9 unit"
grep -q "start --no-block omarchy-powerprofiles-yoga9.service" "$yoga_log" || fail "deferred hardware boot must start yoga9 unit"
pass "hardware installer installs, enables, and starts unit on 83SE"
