#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

helper="$ROOT/bin/omarchy-sudo-dialog-auth"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# PAM execs the helper directly, so -p in the shebang keeps BASH_ENV and
# exported functions out; an ordinary Bash launch (which ran BASH_ENV already)
# with a decoy -p argument must still be refused.
if /usr/bin/bash "$helper" -p >/dev/null 2>"$test_tmp/error"; then
  fail "omarchy-sudo-dialog-auth refuses an ordinary Bash launch"
fi
grep -Fq "Refusing an unsafe Bash startup" "$test_tmp/error" || fail "omarchy-sudo-dialog-auth explains the refusal" "$(cat "$test_tmp/error")"
pass "omarchy-sudo-dialog-auth refuses an ordinary Bash launch with a decoy -p"

# The setup and the removal run as root on the real /etc, so run copies of them
# with their paths pointed at fixtures and every privileged command stubbed.
# Nothing here touches /etc, /run, or /tmp outside the test's own directory.
setup_script="$test_tmp/setup.sh"
remove_script="$test_tmp/remove.sh"
stub_bin="$test_tmp/bin"
pam_sudo="$test_tmp/etc/pam.d/sudo"
policy_dir="$test_tmp/etc/polkit-1/actions"
policy="$policy_dir/org.omarchy.sudo-dialog.policy"
helper_path="$test_tmp/omarchy-sudo-dialog-auth"
backups="$test_tmp/backups"
calls="$test_tmp/calls"

mkdir -p "$stub_bin" "$test_tmp/etc/pam.d"
: >"$helper_path"
chmod +x "$helper_path"

# sudo's own authentication prints on stdout when it has no terminal (pam_fprintd
# waits there), which used to land in what the setup read the backup's name out
# of.
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
case "$1" in
  -n) exit "${TEST_SUDO_CACHED:-0}" ;;
  -v) exit "${TEST_SUDO_V_FAIL:-0}" ;;
esac
[[ ${TEST_SUDO_CHATTER:-0} == 1 ]] && echo "Place your finger on the fingerprint reader"
if [[ ${TEST_SUDO_MKDIR_FAIL:-0} == 1 && $1 == mkdir ]]; then
  exit 1
fi
exec "$@"
SH

cat >"$stub_bin/pkcheck" <<'SH'
#!/bin/bash
printf 'pkcheck %s\n' "$*" >>"$TEST_LOG"
exit "${TEST_PKCHECK_STATUS:-2}"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_LOG"
exit "${TEST_SYSTEMCTL_STATUS:-0}"
SH

chmod +x "$stub_bin/sudo" "$stub_bin/pkcheck" "$stub_bin/systemctl"

fixture_copy() {
  sed -e "s|/usr/bin/omarchy-sudo-dialog-auth|$helper_path|g" \
    -e "s|/etc/pam.d/sudo|$pam_sudo|g" \
    -e "s|/etc/polkit-1/actions|$policy_dir|g" \
    -e "s|/tmp/omarchy-sudo-dialog|$backups|g" \
    -e "s|/run/omarchy-sudo-dialog|$test_tmp/run/omarchy-sudo-dialog|g" \
    "$ROOT/bin/$1" >"$2"
}

fixture_copy omarchy-setup-security-sudo-dialog "$setup_script"
fixture_copy omarchy-remove-security-sudo-dialog "$remove_script"

# The setup's lines, as it writes them.
dialog_lines=(
  "auth      sufficient                    pam_exec.so quiet stdout seteuid $helper_path"
  "auth      [success=1 default=ignore]    pam_exec.so quiet /usr/bin/test ! -x $helper_path"
  "auth      [success=ignore default=die]  pam_exec.so quiet seteuid $helper_path refused"
)
stock_line=$'auth\t\tinclude\t\tsystem-auth'

reset_run() {
  printf '%s\n' '#%PAM-1.0' 'auth		include		system-auth' \
    $'account\t\tinclude\t\tsystem-auth' >"$pam_sudo"
  rm -rf "$policy_dir" "$test_tmp/run"
  rm -rf "$backups".*
  : >"$calls"
}

# Both runs are checked for leftovers however they end, so a run that fails
# early can't hide the directory it made.
run_setup() {
  local rc=0
  TEST_LOG="$calls" PATH="$stub_bin:$PATH" bash "$setup_script" >"$test_tmp/output" 2>&1 || rc=$?
  no_leftover_backups "a setup run that exited $rc"
  return "$rc"
}

run_remove() {
  TEST_LOG="$calls" PATH="$stub_bin:$PATH" bash "$remove_script" >"$test_tmp/output" 2>&1
}

# A run must never leave its backup directory behind, however it ends. The
# setup names that directory itself, so look beside the prefix rather than
# inside it: a run that lost the name leaves the directory there, empty.
no_leftover_backups() {
  local leftover
  leftover=$(find "$test_tmp" -maxdepth 1 -name "${backups##*/}.*")
  [[ -z $leftover ]] || fail "$1 leaves no backup directory behind" "$leftover"
}

reset_run
TEST_SUDO_CHATTER=1 run_setup || fail "the setup succeeds when sudo prints its own prompt" "$(cat "$test_tmp/output")"
grep -Fxq "$stock_line" "$pam_sudo" || fail "the setup keeps the stock lines"
[[ $(head -n 3 "$pam_sudo") == "$(printf '%s\n' "${dialog_lines[@]}")" ]] ||
  fail "the setup puts the dialog's lines first" "$(cat "$pam_sudo")"
[[ -f $policy ]] || fail "the setup installs the dialog's action"
grep -Fq "systemctl reload polkit.service" "$calls" || fail "the setup has polkitd reread its actions" "$(cat "$calls")"
pass "the setup succeeds while sudo prints its own prompt, and leaves no backup behind"

reset_run
TEST_SUDO_CACHED=1 TEST_SUDO_MKDIR_FAIL=1 run_setup >/dev/null 2>&1 &&
  fail "the setup fails when it gets no backup directory"
grep -Fq "Could not create a safe directory for the backup." "$test_tmp/output" ||
  fail "the setup says it could not create the backup" "$(cat "$test_tmp/output")"
grep -Fxq "$stock_line" "$pam_sudo" || fail "a failed setup leaves sudo's stack alone"
[[ ! -e $policy ]] || fail "a failed setup installs nothing"
pass "a setup that cannot make its backup directory changes nothing"

reset_run
TEST_SUDO_CACHED=1 TEST_PKCHECK_STATUS=3 run_setup >/dev/null 2>&1 &&
  fail "the setup fails when polkit would not ask this session"
grep -Fq "polkit would not ask this session" "$test_tmp/output" ||
  fail "the setup names the session as the reason" "$(cat "$test_tmp/output")"
grep -Fxq "$stock_line" "$pam_sudo" || fail "a failed setup puts sudo's earlier stack back"
[[ ! -e $policy ]] || fail "a failed setup takes its action back"
pass "a setup polkit would not ask for puts everything back and cleans up"

# The setup's install -D creates /etc/polkit-1/actions where Arch has none, so
# the removal takes it away again, and only while nothing else is in it.
reset_run
TEST_SUDO_CACHED=1 run_setup || fail "the setup succeeds before the removal" "$(cat "$test_tmp/output")"
TEST_SUDO_CACHED=1 run_remove || fail "the removal succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $policy ]] || fail "the removal deletes the dialog's action"
[[ ! -e $policy_dir ]] || fail "the removal takes an empty actions directory with it"
grep -Fxq "$stock_line" "$pam_sudo" || fail "the removal takes the dialog's lines out"
pass "the removal takes the actions directory it left empty with it"

reset_run
TEST_SUDO_CACHED=1 run_setup || fail "the setup succeeds before the removal" "$(cat "$test_tmp/output")"
: >"$policy_dir/another.policy"
TEST_SUDO_CACHED=1 run_remove || fail "the removal succeeds with another action there" "$(cat "$test_tmp/output")"
[[ ! -e $policy ]] || fail "the removal deletes the dialog's action"
[[ -f $policy_dir/another.policy ]] || fail "the removal leaves another action in place"
pass "the removal leaves an actions directory another action still uses"

# A second removal has nothing left to take away, and still finishes.
rm -rf "$policy_dir"
TEST_SUDO_CACHED=1 run_remove || fail "the removal runs again with nothing left" "$(cat "$test_tmp/output")"
grep -Fxq "$stock_line" "$pam_sudo" || fail "the second removal leaves sudo's stack alone"
pass "the removal runs again with nothing left to remove"

# The dialog's lines stay first: setting the fingerprint up moves its lines
# below them, and setting the dialog up again keeps that order, once.
pam_gate='auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed'
pam_fprintd='auth      sufficient pam_fprintd.so'
reset_run
printf '%s\n' '#%PAM-1.0' "${dialog_lines[@]}" "$pam_gate" "$pam_fprintd" "$stock_line" >"$pam_sudo"
TEST_SUDO_CACHED=1 run_setup || fail "the setup runs over a fingerprint's lines" "$(cat "$test_tmp/output")"
[[ $(grep -E '^auth[[:space:]]' "$pam_sudo") == "$(printf '%s\n' "${dialog_lines[@]}" "$pam_gate" "$pam_fprintd" "$stock_line")" ]] ||
  fail "the setup keeps its lines first, ahead of the fingerprint's" "$(cat "$pam_sudo")"
pass "the setup keeps its lines first, ahead of the fingerprint's"

# A stack an earlier version left with the fingerprint ahead of the dialog is
# put back in order by running the setup again, with no line added twice.
reset_run
printf '%s\n' '#%PAM-1.0' "$pam_gate" "$pam_fprintd" "${dialog_lines[@]}" "$stock_line" >"$pam_sudo"
TEST_SUDO_CACHED=1 run_setup || fail "the setup runs over a stack in the wrong order" "$(cat "$test_tmp/output")"
[[ $(grep -E '^auth[[:space:]]' "$pam_sudo") == "$(printf '%s\n' "${dialog_lines[@]}" "$pam_gate" "$pam_fprintd" "$stock_line")" ]] ||
  fail "the setup moves its lines back ahead of the fingerprint's" "$(cat "$pam_sudo")"
pass "the setup moves its lines ahead of fingerprint authentication that was set up after it"
