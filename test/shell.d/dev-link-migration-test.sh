#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

migration="$ROOT/migrations/1790064412.sh"
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

stub_bin="$test_dir/bin"
mkdir -p "$stub_bin"

# A sudo double. SUDO_FAIL_CALLS lists the 1-based call numbers that fail the
# way a denied or unanswered sudo does; every other call runs for real. This
# models a command-specific policy or an expired timestamp that denies only
# some of the migration's several privileged steps. `install` is special-cased
# to copy without the -o root/-g root chown a non-root test cannot perform.
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
# The rights check is answered before the counter moves, so SUDO_FAIL_CALLS
# keeps numbering the privileged steps themselves. SUDO_MAY_NOT_RUN=1 is an
# account sudoers does not list at all, which sudo refuses in these words.
if [[ $1 == -n && $2 == -l ]]; then
  if [[ ${SUDO_MAY_NOT_RUN:-0} == 1 ]]; then
    echo "Sorry, user $(id -un) may not run sudo on testhost." >&2
    exit 1
  fi
  echo "User $(id -un) may run the following commands on testhost:"
  exit 0
fi
count=$(( $(< "${SUDO_CALL_COUNT:?}") + 1 ))
printf '%s' "$count" >"$SUDO_CALL_COUNT"
for n in ${SUDO_FAIL_CALLS:-}; do
  if (( n == count )); then
    echo "sudo: a password is required" >&2
    exit 1
  fi
done
if [[ $1 == install ]]; then
  cp "${@: -2:1}" "${@: -1}"
  exit
fi
exec "$@"
STUB
# A visudo that accepts the staged rule, so the test stays hermetic and does not
# depend on the host having visudo. Syntax is exercised by the real migration in
# production; here the focus is the sudo-failure handling. VISUDO_FAIL=1 makes
# it refuse, which is the branch that must leave the drop-in alone.
cat >"$stub_bin/visudo" <<'STUB'
#!/bin/bash
[[ ${VISUDO_FAIL:-0} == 1 ]] && exit 1
exit 0
STUB
# The owner lookup runs `stat -c %U` inside the migration's privileged shell.
# FAKE_OWNER stands in for a checkout this account cannot create: one owned by
# another developer, or by root.
cat >"$stub_bin/stat" <<'STUB'
#!/bin/bash
if [[ -n ${FAKE_OWNER:-} && $1 == -c && $2 == %U ]]; then
  printf '%s\n' "$FAKE_OWNER"
  exit 0
fi
exec /usr/bin/stat "$@"
STUB
chmod +x "$stub_bin"/*

# Runs the migration; the caller reads $migration_status and $migration_output.
# A fresh call counter per run keeps SUDO_FAIL_CALLS numbering predictable.
run_migration() {
  printf '0' >"$test_dir/sudo-calls"
  migration_status=0
  migration_output=$(env PATH="$stub_bin:$PATH" SUDO_CALL_COUNT="$test_dir/sudo-calls" \
    "$@" bash -euo pipefail "$migration" 2>&1) || migration_status=$?
}

# A legacy global drop-in pointing at a checkout the test user owns, which is
# the exact state this migration exists to rewrite.
checkout="$test_dir/checkout"
mkdir -p "$checkout/bin"
drop_in="$test_dir/omarchy-dev-path"
legacy='Defaults secure_path="'"$checkout"'/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"'
write_legacy() { printf '%s\n' "$legacy" >"$drop_in"; }

# Control: with sudo working throughout, the migration scopes the rule to the
# checkout's owner and rewrites the drop-in.
write_legacy
run_migration OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration scopes the rule when sudo works throughout" "exit $migration_status: $migration_output"
grep -q "^Defaults:$(id -un) secure_path=" "$drop_in" ||
  fail "migration rewrote the drop-in to a user-scoped rule" "$(cat "$drop_in")"
pass "sudo working throughout scopes the drop-in to the owner"

# The runner records a migration as applied whenever it exits 0. A sudo that
# cannot inspect the drop-in at all (call 1 fails) must leave it pending, not
# retire it with the global rule still in place.
write_legacy
run_migration SUDO_FAIL_CALLS=1 OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status != 0 )) ||
  fail "migration exits non-zero when it cannot inspect the drop-in" "exit $migration_status"
grep -q "Leaving this migration pending" <<<"$migration_output" ||
  fail "migration says why it is leaving itself pending" "$migration_output"
[[ $(cat "$drop_in") == "$legacy" ]] ||
  fail "migration leaves the drop-in untouched when inspection failed" "$(cat "$drop_in")"
pass "a failed inspection leaves the migration pending"

# The reviewer's case on #12883: sudo succeeds for the inspection (call 1) and
# then fails at the owner lookup (call 2). `sudo stat ... || true` used to read
# that denial as an empty owner and exit 0, retiring the migration while the
# global rule stayed. It must now stay pending.
write_legacy
run_migration SUDO_FAIL_CALLS=2 OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status != 0 )) ||
  fail "migration exits non-zero when sudo fails at the owner lookup" "exit $migration_status: $migration_output"
grep -q "Leaving this migration pending" <<<"$migration_output" ||
  fail "migration stays pending after a failed owner lookup" "$migration_output"
[[ $(cat "$drop_in") == "$legacy" ]] ||
  fail "migration leaves the drop-in untouched after a failed owner lookup" "$(cat "$drop_in")"
pass "sudo failing at the owner lookup leaves the migration pending"

# With sudo usable and no drop-in present there is genuinely nothing to do, and
# the migration retires normally rather than failing every update.
rm -f "$drop_in"
run_migration OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration exits cleanly when the drop-in is genuinely absent" "exit $migration_status: $migration_output"
pass "an absent drop-in is a clean no-op"

# --- what the drop-in has to look like before it is ours to rewrite ---

# dev-link writes exactly one space after Defaults. A rule an administrator
# wrote by hand, with a tab or extra spacing, says the same thing to sudo but
# was not written by dev-link, and rewriting it would quietly narrow a policy
# someone chose.
printf 'Defaults\tsecure_path="%s/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"\n' "$checkout" >"$drop_in"
hand_written=$(cat "$drop_in")
run_migration OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration retires cleanly on a hand-written rule" "exit $migration_status: $migration_output"
[[ $(cat "$drop_in") == "$hand_written" ]] ||
  fail "migration leaves a hand-written global rule alone" "$(cat "$drop_in")"
pass "a rule dev-link did not write is left alone"

# A checkout path carrying the two characters dev-link escapes. The rule holds
# the escaped spelling; the migration has to undo it to stat the path, and put
# it back when it writes the scoped rule. Reading the escaped form as a path
# would leave the drop-in machine-wide, which is the finding this covers.
odd_checkout=$test_dir/'che"ck\out'
mkdir -p "$odd_checkout/bin"
odd_escaped=${odd_checkout//\\/\\\\}
odd_escaped=${odd_escaped//\"/\\\"}
printf 'Defaults secure_path="%s/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"\n' "$odd_escaped" >"$drop_in"
run_migration OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration handles an escaped checkout path" "exit $migration_status: $migration_output"
printf 'Defaults:%s secure_path="%s/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"\n' \
  "$(id -un)" "$odd_escaped" >"$test_dir/expected"
[[ $(cat "$drop_in") == "$(cat "$test_dir/expected")" ]] ||
  fail "migration rewrites an escaped path with its escaping intact" "$(cat "$drop_in")"
pass "an escaped checkout path is scoped, and written back escaped"

# --- who the rule ends up belonging to ---

# A checkout owned by another developer. The rule follows the owner, since that
# is the only record of who linked it, and the output says so rather than
# leaving this account to wonder where its path went.
write_legacy
run_migration FAKE_OWNER=someone-else OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration scopes a checkout owned by another account" "exit $migration_status: $migration_output"
grep -q '^Defaults:someone-else secure_path=' "$drop_in" ||
  fail "migration scopes the rule to the checkout's owner" "$(cat "$drop_in")"
grep -q "not you" <<<"$migration_output" ||
  fail "migration says the rule went to another account" "$migration_output"
pass "a checkout owned by another account is scoped to that account, and said so"

# A root-owned checkout has no linking account to scope to, so the rule stays
# machine-wide. That is a no-op worth explaining: root owning the directory
# does not make the commands under it unwritable.
write_legacy
run_migration FAKE_OWNER=root OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration retires cleanly on a root-owned checkout" "exit $migration_status: $migration_output"
[[ $(cat "$drop_in") == "$legacy" ]] ||
  fail "migration leaves the rule alone for a root-owned checkout" "$(cat "$drop_in")"
grep -q "stays machine-wide" <<<"$migration_output" ||
  fail "migration says the rule stays machine-wide" "$migration_output"
pass "a root-owned checkout leaves the rule machine-wide, and says so"

# A name sudoers would need escaping for is left to dev-link rather than
# guessed at here, and the drop-in is untouched.
write_legacy
run_migration FAKE_OWNER='odd name' OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration retires cleanly on a name it will not escape" "exit $migration_status: $migration_output"
[[ $(cat "$drop_in") == "$legacy" ]] ||
  fail "migration leaves the rule alone for a name it will not escape" "$(cat "$drop_in")"
pass "an owner name needing sudoers escaping is left to dev-link"

# visudo refusing the staged rule must not install it, and must not leave the
# drop-in half-written either.
write_legacy
run_migration VISUDO_FAIL=1 OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration retires cleanly when visudo refuses the staged rule" "exit $migration_status: $migration_output"
[[ $(cat "$drop_in") == "$legacy" ]] ||
  fail "migration leaves the drop-in alone when visudo refuses" "$(cat "$drop_in")"
pass "a staged rule visudo refuses is not installed"

# --- an account that cannot sudo at all ---

# omarchy-migrate stops the queue on a non-zero exit, so a permanent failure
# here would block every later migration for that account, on a machine that
# never used dev-link as much as on one that did. There is nothing it could do
# about a root-owned file in a directory it cannot list, so it skips.
write_legacy
run_migration SUDO_MAY_NOT_RUN=1 OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration skips for an account that may not run sudo" "exit $migration_status: $migration_output"
grep -q "may not run sudo" <<<"$migration_output" ||
  fail "migration says why it skipped" "$migration_output"
[[ $(cat "$drop_in") == "$legacy" ]] ||
  fail "migration leaves the drop-in alone when it may not run sudo" "$(cat "$drop_in")"
pass "an account that may not run sudo skips instead of blocking the queue"

# A password prompt is not the same answer: that account may well sudo, it just
# did not this time, so the migration stays pending and is retried.
write_legacy
run_migration SUDO_FAIL_CALLS=1 OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status != 0 )) ||
  fail "a transient sudo failure still leaves the migration pending" "exit $migration_status"
pass "a sudo failure that is not a refusal still leaves the migration pending"

# --- a leading '#' is not always a comment ---

# #include and #includedir are sudoers directives, and @include/@includedir are
# the modern spellings. Read as comments, a file pulling in an administrator's
# other rules looks like it holds nothing but dev-link's line, and the rewrite
# would discard the include along with it.
for directive in '#includedir /etc/sudoers.d/site' '@includedir /etc/sudoers.d/site' '#include /etc/sudoers.site'; do
  {
    printf '%s\n' "$directive"
    printf '%s\n' "$legacy"
  } >"$drop_in"
  with_directive=$(cat "$drop_in")
  run_migration OMARCHY_DEV_SUDOERS_FILE="$drop_in"
  (( migration_status == 0 )) ||
    fail "migration retires cleanly beside $directive" "exit $migration_status: $migration_output"
  [[ $(cat "$drop_in") == "$with_directive" ]] ||
    fail "migration leaves $directive in place" "$(cat "$drop_in")"
  grep -q "more than the rule dev-link wrote" <<<"$migration_output" ||
    fail "migration says why it left $directive alone" "$migration_output"
done
pass "an include directive beside the rule is not read as a comment"

# An ordinary comment is still a comment, so a file dev-link wrote with one
# above the rule is still rewritten.
{
  printf '%s\n' "# written by omarchy dev link"
  printf '\n'
  printf '%s\n' "$legacy"
} >"$drop_in"
run_migration OMARCHY_DEV_SUDOERS_FILE="$drop_in"
(( migration_status == 0 )) ||
  fail "migration scopes a rule carrying an ordinary comment" "exit $migration_status: $migration_output"
grep -q "^Defaults:$(id -un) secure_path=" "$drop_in" ||
  fail "migration still scopes past a real comment" "$(cat "$drop_in")"
pass "an ordinary comment beside the rule is still a comment"
