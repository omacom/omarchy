#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/passwordless-sudo-test.sh"

command="$test_tmp/omarchy-sudo-passwordless"
run_public() {
  : >"$test_tmp/commands"
  /usr/bin/bash -p "$command" "$@" >"$test_tmp/public.log" 2>&1
}

(
  source "$library"
  for name in audituser 'buildbot$'; do valid_account_name "$name" || exit 1; done
  # Upper-case words are sudoers alias references, so ALICE must never publish.
  for name in 'a$b' '$' 'a b' 'a#b' Alice ALICE ALL aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa; do ! valid_account_name "$name" || exit 1; done
  ! valid_uid 18446744073709551617
)
pass "account validation bounds its inputs and allows trailing-dollar usernames"

(
  source "$library"
  assert_status 2 root_dispatch __status 1000
  assert_status 2 env TEST_EUID=0 SUDO_UID=1001 /usr/bin/bash -p "$command" __status 1000
  assert_status 3 env TEST_EUID=0 SUDO_UID=1000 /usr/bin/bash -p "$command" __status 1000
)
pass "internal actions reject missing root and mismatched sudo identity"

printf ': >"$TEST_STARTUP_MARKER"\nset -o privileged\nunset BASH_ENV\n' >"$test_tmp/startup"
: >"$test_tmp/commands"
if TEST_STARTUP_MARKER="$test_tmp/startup-ran" BASH_ENV="$test_tmp/startup" bash "$command" -p >/dev/null 2>&1; then
  fail "ordinary Bash with a decoy -p was accepted"
fi
[[ -f $test_tmp/startup-ran && ! -s $test_tmp/commands ]] || fail "startup rejection must precede sudo"
pass "startup validation rejects ordinary Bash before authorization"

reset_grant
(
  source "$library"
  TEST_GROUPS=audituser assert_status 1 enable_locked 1000
  [[ ! -e $(rule_file 1000) ]] || fail "a pending enable must respect a completed demotion"
  enable_locked 01000
  file=$(rule_file 1000)
  [[ $(<"$file") == "audituser ALL=(ALL) NOPASSWD: ALL" && $(stat -c '%a' "$file") == 440 ]]
  /usr/sbin/visudo -cf "$file" >/dev/null
  [[ $(ls -A "$test_tmp/etc/sudoers.d") == "${file##*/}" ]]
  status_locked 1000
  TEST_DELETE_FAIL=1 assert_status 1 disable_locked 1000
  status_locked 1000
  disable_locked 1000
  assert_status 3 status_locked 1000
  disable_locked 1000
)
pass "enabling publishes one valid mode-0440 rule and disabling removes it"

for failure in TEST_PUBLISH_FAIL TEST_CANCEL_ENABLE; do
  reset_grant
  expected=1
  [[ $failure != "TEST_CANCEL_ENABLE" ]] || expected=143
  assert_status "$expected" env "$failure=1" TEST_EUID=0 SUDO_UID=1000 /usr/bin/bash -p "$command" __enable 1000 2>/dev/null
  [[ -z $(ls -A "$test_tmp/etc/sudoers.d") ]] || fail "$failure left policy behind"
done
pass "failed and cancelled publication leaves nothing behind"

reset_grant
(
  source "$library"
  file=$(rule_file 1000)
  for rule in 'audituser ALL=(ALL) NOPASSWD: /usr/bin/true' 'otheruser ALL=(ALL) NOPASSWD: ALL'; do
    printf '%s\n' "$rule" >"$file"
    assert_status 2 status_locked 1000
    assert_status 1 enable_locked 1000
    [[ $(<"$file") == "$rule" ]]
  done
  printf 'audituser ALL=(ALL) NOPASSWD: /usr/bin/true\n' >"$file"
  assert_status 1 disable_locked 1000
  mv "$file" "$test_tmp/admin-rule"
  ln -s "$test_tmp/admin-rule" "$file"
  assert_status 2 status_locked 1000
  assert_status 1 disable_locked 1000
  [[ -L $file ]]
  rm "$file"
  TEST_BAD_PATH="$test_tmp/etc/sudoers.d" assert_status 1 enable_locked 1000
  TEST_ACCOUNT=ALICE assert_status 1 enable_locked 1000
  [[ ! -e $file ]]
  enable_locked 1000
  TEST_BAD_PATH="$file" assert_status 2 status_locked 1000
)
pass "grant operations preserve administrator policies and reject symlinks, unsafe paths and alias-shaped names"

# Leftovers of the timed grants, and of the older ones named after the account.
for cleanup in __package-removing __migrate boot; do
  reset_grant
  (
    source "$library"
    enable_locked 1000
    printf 'audituser ALL=(ALL) NOTAFTER=99991231235959Z NOPASSWD: ALL\n' >"$test_tmp/etc/sudoers.d/99-omarchy-nopasswd-1000"
    printf 'Alice ALL=(ALL) NOPASSWD: ALL\n' >"$test_tmp/etc/sudoers.d/99-omarchy-nopasswd-Alice"
    if [[ $cleanup == "boot" ]]; then
      /usr/bin/systemd-tmpfiles --root="$test_tmp" --remove --boot --inline "$(grep '^r!' "$ROOT/etc/tmpfiles.d/omarchy-nopasswd-sudo.conf")"
    else
      TEST_EUID=0 /usr/bin/bash -p "$command" "$cleanup"
    fi
    [[ $(ls -A "$test_tmp/etc/sudoers.d") == 99-omarchy-permanent-nopasswd-1000 ]]
  ) || fail "$cleanup must remove timed grants and keep the current one"
done
/usr/bin/bash -p "$command" __migration-complete || fail "migration must record its completion"
pass "package changes, migration and boot remove leftover timed grants and keep the current one"

TEST_STATUS=3 TEST_CONFIRM_STATUS=0 run_public
[[ $(grep -c '^sudo -- ' "$test_tmp/commands") == 1 ]] || fail "enable must authenticate exactly one sudo call"
grep -q '^sudo -- .* __enable [0-9]*$' "$test_tmp/commands"
! grep -q '^sudo -n -- .* __status ' "$test_tmp/commands" || fail "inactive flow attempted root status"
TEST_STATUS=3 TEST_CONFIRM_STATUS=1 run_public
! grep -q '__enable ' "$test_tmp/commands" || fail "declining still enabled access"
pass "enabling asks for confirmation and has exactly one password-capable sudo invocation"

for args in "" --disable; do
  TEST_STATUS=0 run_public $args
  grep -q '^sudo -n -- .* __disable ' "$test_tmp/commands" || fail "disable must refuse interactive authentication"
  ! grep -q '^gum\|^sudo -- ' "$test_tmp/commands" || fail "disable prompted"
done
TEST_STATUS=3 run_public --disable
! grep -q '^gum\|__enable ' "$test_tmp/commands" || fail "explicit disable offered enablement"
pass "active access toggles off without prompting and explicit disable never enables"

for status in 1 2; do
  TEST_STATUS=$status assert_status 1 run_public
  ! grep -q '^gum ' "$test_tmp/commands" || fail "inspection errors must not offer enablement"
done
for args in 15 permanent "--disable extra"; do
  assert_status 1 run_public $args
  [[ ! -s $test_tmp/commands ]] || fail "unknown arguments must stop before sudo"
done
pass "inspection errors and unknown arguments never enable access"

for policy in '    Options: !authenticate' '    Options: authenticate'; do
  expected=1
  [[ $policy != *'!authenticate'* ]] || expected=0
  TEST_POLICY="$policy" assert_status "$expected" run_public --active
  # A filtered listing without the tags is followed by the full one (sudo-rs).
  ! grep -qv '^sudo -n -l -l' "$test_tmp/commands" || fail "menu probe ran more than a policy listing"
  grep -q '^sudo -n -l -l -- .* __status ' "$test_tmp/commands"
done
pass "menu probe reads policy tags without executing a privileged action"

# sudo-rs prints the matched entry's tags only on an unfiltered listing.
rs_entry=$'Sudoers entry:\n    RunAsUsers: ALL\n    RunAsGroups: ALL\n    Commands:\n\tALL'
rs_grant=$'\nSudoers entry:\n    RunAsUsers: ALL\n    Options: !authenticate\n    Commands:\n\tALL'
TEST_POLICY=/usr/bin/omarchy-sudo-passwordless TEST_UNFILTERED_POLICY="$rs_entry$rs_grant" \
  run_public --active || fail "sudo-rs grant not detected as active"
TEST_POLICY=/usr/bin/omarchy-sudo-passwordless TEST_UNFILTERED_POLICY="$rs_entry" \
  assert_status 1 run_public --active
pass "active detection reads a sudo-rs grant from the unfiltered listing"

TEST_POLICY=$'Sudoers entry:\n    RunAsUsers: ALL\n    Commands:\n\tALL' \
  TEST_UNFILTERED_POLICY="$rs_entry$rs_grant" assert_status 1 run_public --active
pass "classic sudo's filtered answer cannot be overridden by an unfiltered grant"

# listpw=always can require a password to list policy.
export TEST_POLICY_FAILURE=1
TEST_STATUS=0 run_public --disable
grep -q '^sudo -n -- .* __disable ' "$test_tmp/commands"
! grep -q '^gum\|^sudo -- ' "$test_tmp/commands" || fail "listpw=always disable prompted"
TEST_STATUS=0 run_public --active
TEST_STATUS=1 assert_status 1 run_public --active
TEST_STATUS=1 TEST_CONFIRM_STATUS=0 run_public
[[ $(grep -c '^sudo -- .* __enable ' "$test_tmp/commands") == 1 ]] || fail "listing failure must leave one enable authentication"
TEST_STATUS=2 assert_status 1 run_public
! grep -q '^gum\|__enable ' "$test_tmp/commands" || fail "unsafe grant was offered enablement"
TEST_STATUS=2 run_public --active
grep -q '^sudo -kn -- .* __status ' "$test_tmp/commands" || fail "fallback probe must ignore cached credentials"
pass "password-required listings do not block enabling, disabling, or active detection"

(
  source "$library"
  with_root_lock() { return 1; }
  verify_sudo_caller() { return 0; }
  assert_status 2 root_dispatch __status 1000
)
pass "status lock failures remain inspection errors"
