#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
stub_bin="$test_dir/bin"
mkdir -p "$stub_bin" "$test_dir/home"

cat >"$stub_bin/id" <<'SH'
#!/bin/bash
case "$1" in
-un) printf '%s\n' "${TEST_REAL_USER:?}" ;;
-nG)
  if [[ ${2:-} == "$TEST_REAL_USER" ]]; then
    printf '%s\n' "wheel"
  else
    printf '%s\n' "wheel input gamemode"
  fi
  ;;
*) exit 2 ;;
esac
SH

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${TEST_SUDO_CALLS:?}"
SH

cat >"$stub_bin/pkexec" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${TEST_PKEXEC_CALLS:?}"
SH

cat >"$stub_bin/getent" <<'SH'
#!/bin/bash
[[ $* == "group input" ]] && printf 'input:x:999:\n'
SH

cat >"$stub_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$stub_bin/omarchy-pkg-missing" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
exit 0
SH

# Finish the NordVPN confirmation without touching the desktop or rebooting.
for command in gum omarchy-i18n omarchy-system; do
  cat >"$stub_bin/$command" <<'SH'
#!/bin/bash
exit 0
SH
done

chmod +x "$stub_bin"/*

real_user=$(/usr/bin/id -un)
sudo_calls="$test_dir/sudo-calls"
pkexec_calls="$test_dir/pkexec-calls"

run_installer() {
  HOME="$test_dir/home" USER="spoofed-account" TEST_REAL_USER="$real_user" \
    TEST_SUDO_CALLS="$sudo_calls" TEST_PKEXEC_CALLS="$pkexec_calls" \
    PATH="$stub_bin:$ROOT/bin:/usr/bin:/bin" \
    bash "$@"
}

run_installer "$ROOT/bin/omarchy-dev-install-ydoo" >/dev/null
grep -Fx "usermod -aG input $real_user" "$pkexec_calls" >/dev/null ||
  fail "ydotool grants input-group access to the actual caller, not USER"
pass "ydotool targets the actual caller for input-group access"

: >"$sudo_calls"
run_installer "$ROOT/bin/omarchy-install-service-nordvpn" >/dev/null
grep -Fx "usermod -aG nordvpn $real_user" "$sudo_calls" >/dev/null ||
  fail "NordVPN grants group access to the actual caller, not USER"
pass "NordVPN targets the actual caller for group access"

: >"$sudo_calls"
run_installer "$ROOT/bin/omarchy-install-gaming-tools" >/dev/null
grep -Fx "usermod -aG gamemode $real_user" "$sudo_calls" >/dev/null ||
  fail "GameMode grants group access to the actual caller, not USER"
pass "GameMode targets the actual caller for group access"
