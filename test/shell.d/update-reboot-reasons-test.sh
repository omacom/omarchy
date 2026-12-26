#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
modules="$test_tmp/modules"
mkdir -p "$stub_bin" "$modules/7.0-1" "$test_tmp/home"
touch "$modules/7.0-1/modules.builtin"

cat >"$stub_bin/uname" <<'SH'
#!/bin/bash
echo 7.0-1
SH

# pacman -Qoq names the owner, unless TEST_KERNEL_OWNER=none.
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
[[ $1 == "-Qoq" ]] || exit 1
case "$3" in
  */modules.builtin) [[ ${TEST_KERNEL_OWNER:-linux} != "none" ]] && echo "${TEST_KERNEL_OWNER:-linux}" ;;
  *) echo hyprland ;;
esac
SH

cat >"$stub_bin/checkupdates" <<'SH'
#!/bin/bash
case "${TEST_CHECKUPDATES:-}" in
  fail) exit 1 ;;
  "") exit 2 ;;
  *) printf '%s 1-1 -> 1-2\n' $TEST_CHECKUPDATES ;;
esac
SH

# No Hyprland session unless TEST_HYPRLAND_PIDS names some. Process 1 stands
# for another user's session, which can't be read.
cat >"$stub_bin/pgrep" <<'SH'
#!/bin/bash
[[ -n ${TEST_HYPRLAND_PIDS:-} ]] || exit 1
printf '%s\n' $TEST_HYPRLAND_PIDS
SH

cat >"$stub_bin/readlink" <<'SH'
#!/bin/bash
[[ $1 == "/proc/1/exe" ]] && exit 1
echo /usr/bin/Hyprland
SH
chmod +x "$stub_bin"/*

reasons() {
  set +e
  output=$(env HOME="$test_tmp/home" OMARCHY_KERNEL_MODULES_PATH="$modules" PATH="$stub_bin:$PATH" "$@" "$ROOT/bin/omarchy-update-reboot-reasons")
  status=$?
  set -e
}

reasons env TEST_CHECKUPDATES="firefox linux"
(( status == 0 )) && [[ $output == "kernel" ]] || fail "a pending update to the running kernel's package needs a reboot (got $status: $output)"
pass "a pending update to the running kernel's package needs a reboot"

reasons env TEST_CHECKUPDATES="firefox linux-lts"
(( status == 1 )) && [[ -z $output ]] || fail "another kernel package's update needs no reboot (got $status: $output)"
pass "another kernel package's update needs no reboot"

reasons env TEST_CHECKUPDATES=fail
(( status == 2 )) || fail "an update check that cannot run is reported as unknown (got $status)"
pass "an update check that cannot run is reported as unknown"

reasons env TEST_HYPRLAND_PIDS="1 2" TEST_CHECKUPDATES="hyprland"
(( status == 0 )) && [[ $output == "hyprland" ]] || fail "an unreadable session ahead of yours still finds your Hyprland update (got $status: $output)"
pass "an unreadable session ahead of yours still finds your Hyprland update"

reasons env TEST_KERNEL_OWNER=none
(( status == 0 )) && [[ $output == "pending" ]] || fail "a replaced running kernel means a reboot is already pending (got $status: $output)"
pass "a replaced running kernel means a reboot is already pending"
