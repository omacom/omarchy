#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
authorized_keys="$HOME/.ssh/authorized_keys"
mkdir -p "$test_dir/bin" "$HOME/.ssh"

# Serves $GITHUB_KEYS as the account's key list and $GITHUB_ID (default 1) as
# its account ID, or fails like an unreachable GitHub.
cat >"$test_dir/bin/curl" <<'STUB'
#!/bin/bash
[[ -n ${GITHUB_KEYS:-} ]] || exit 22
if [[ $* == *api.github.com/users/* ]]; then
  printf '{"login":"someone","id":%s}\n' "${GITHUB_ID:-1}"
else
  printf '%s\n' "$GITHUB_KEYS"
fi
STUB
chmod +x "$test_dir/bin/curl"

sync() {
  PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-security-ssh-sync" "$@"
}

new_key() {
  ssh-keygen -q -t ed25519 -N "" -C "$1" -f "$test_dir/$1"
  cut -d' ' -f1,2 "$test_dir/$1.pub"
}

laptop=$(new_key laptop)
desktop=$(new_key desktop)
retired=$(new_key retired)
manual=$(new_key manual)

# One key imported before syncing marked its lines, one added by hand, and one
# from a machine since removed from the account.
printf '%s\n' "$laptop" "$manual by-hand" "$retired github:dhh" >"$authorized_keys"

GITHUB_KEYS="$laptop"$'\n'"$desktop" sync dhh >/dev/null

[[ $(sort "$authorized_keys") == "$(printf '%s\n' "$desktop github:dhh:1" "$laptop github:dhh:1" "$manual by-hand" | sort)" ]] ||
  fail "sync adds new keys, takes over unmarked copies, drops removed keys and leaves hand-added keys" "$(<"$authorized_keys")"
pass "sync adds new keys, takes over unmarked copies, drops removed keys and leaves hand-added keys"

# No username: resync the accounts already marked in the file.
GITHUB_KEYS="$desktop" sync >/dev/null
! grep -qF "$laptop" "$authorized_keys" || fail "sync without a username drops a key removed from the marked account"
pass "sync without a username resyncs the marked accounts"

before=$(<"$authorized_keys")
if GITHUB_KEYS="" sync >/dev/null 2>&1; then
  fail "sync must fail when GitHub can't be reached"
fi
[[ $(<"$authorized_keys") == "$before" ]] || fail "a failed fetch removes no authorized keys"
pass "a failed fetch removes no authorized keys"

# A hand-added last line without a newline survives, and so does a hand-added
# copy of an account key: only a bare copy, as sshd's old import wrote, is taken over.
printf '%s\n%s' "$desktop github:dhh" "$manual by-hand" >"$authorized_keys"
GITHUB_KEYS="$desktop"$'\n'"$manual" sync dhh >/dev/null
grep -qxF "$manual by-hand" "$authorized_keys" || fail "sync keeps a hand-added key on the last line and one also on the account" "$(<"$authorized_keys")"
GITHUB_KEYS="$desktop" sync dhh >/dev/null
grep -qxF "$manual by-hand" "$authorized_keys" || fail "a hand-added key stays after it leaves the account" "$(<"$authorized_keys")"
pass "sync keeps hand-added keys, even ones that are also on the account"

restricted="restrict,command=\"echo test fixture\" $manual by-hand"
printf '%s\n' "$restricted" >"$authorized_keys"
GITHUB_KEYS="$manual" sync dhh >/dev/null
[[ $(grep -v '^#' "$authorized_keys") == "$restricted" ]] ||
  fail "sync preserves the options on an existing key without adding another copy" "$(<"$authorized_keys")"
pass "sync preserves options on hand-added keys"

sync --active || fail "sync keeps an account enrolled when all of its keys are already restricted"
if GITHUB_ID=2 GITHUB_KEYS="$desktop" sync >/dev/null 2>&1; then
  fail "a restricted-key enrollment refuses a username that now has a different account ID"
fi
GITHUB_KEYS="$manual"$'\n'"$desktop" sync dhh-renamed >/dev/null
[[ $(sort "$authorized_keys") == "$(printf '%s\n' "$restricted" "$desktop github:dhh-renamed:1" | sort)" ]] ||
  fail "a renamed account with only restricted keys can sync a newly published key" "$(<"$authorized_keys")"
pass "a restricted-key account remains pinned and can sync keys again after a rename"

# GitHub usernames are case-insensitive, so a key marked under one spelling is
# still removed when the account is synced under another.
printf '%s\n' "$retired github:DHH" "$desktop github:DHH" >"$authorized_keys"
GITHUB_KEYS="$desktop" sync dhh >/dev/null
! grep -qF "$retired" "$authorized_keys" || fail "sync removes a key marked under another spelling of the username" "$(<"$authorized_keys")"
pass "sync matches GitHub usernames case-insensitively"

# Keys commented out to cut an account off don't bring it back on the next sync.
printf '%s\n' "# $desktop github:dhh" >"$authorized_keys"
GITHUB_KEYS="$desktop" sync >/dev/null 2>&1 || true
! grep -qxF "$desktop github:dhh:1" "$authorized_keys" || fail "sync doesn't reauthorize an account whose keys are commented out" "$(<"$authorized_keys")"
pass "sync doesn't reauthorize an account whose keys are commented out"

# A hand-written comment that ends in github:<user> isn't an enrollment.
printf '%s\n' "$manual from github:dhh" >"$authorized_keys"
GITHUB_KEYS="$desktop" sync >/dev/null 2>&1 || true
! grep -qF "$desktop" "$authorized_keys" || fail "sync doesn't enroll an account named only in a comment" "$(<"$authorized_keys")"
pass "sync doesn't enroll an account named only in a comment"

printf '  # %s github:dhh\n' "$desktop" >>"$authorized_keys"
! sync --active || fail "the menu status ignores hand-written comments and disabled entries"
printf '%s github:dhh\n' "$desktop" >>"$authorized_keys"
sync --active || fail "the menu status detects an enrolled account without fetching its keys"
pass "the menu status uses the same managed accounts as sync"

# A key commented out without a space after # stays commented out, and stays.
printf '#%s github:dhh\n' "$retired" >"$authorized_keys"
GITHUB_KEYS="$desktop" sync dhh >/dev/null
grep -qxF "#$retired github:dhh" "$authorized_keys" || fail "sync keeps a commented-out key however it's spaced" "$(<"$authorized_keys")"
pass "sync keeps a commented-out key however it's spaced"

# A username pinned to one account is refused once it names another, and the
# keys stay; after a rename, syncing the new name replaces the old name's lines.
printf '%s\n' "$laptop github:dhh:1" "$manual by-hand" >"$authorized_keys"
before=$(<"$authorized_keys")
if GITHUB_ID=2 GITHUB_KEYS="$desktop" sync >/dev/null 2>&1; then
  fail "sync refuses a username that now belongs to a different account"
fi
[[ $(<"$authorized_keys") == "$before" ]] || fail "a username taken over by another account keeps its keys here" "$(<"$authorized_keys")"
GITHUB_KEYS="$desktop" sync dhh-renamed >/dev/null
[[ $(sort "$authorized_keys") == "$(printf '%s\n' "$desktop github:dhh-renamed:1" "$manual by-hand" | sort)" ]] ||
  fail "syncing a renamed account's new name replaces its old lines" "$(<"$authorized_keys")"
pass "sync pins each username to its GitHub account ID"

cat >"$test_dir/bin/mv" <<'STUB'
#!/bin/bash
exit 1
STUB
chmod +x "$test_dir/bin/mv"
before=$(<"$authorized_keys")
if GITHUB_KEYS="$laptop" sync dhh >/dev/null 2>&1; then
  fail "sync must fail when it can't replace authorized_keys"
fi
[[ $(<"$authorized_keys") == "$before" ]] || fail "a failed replacement preserves authorized_keys"
! compgen -G "$authorized_keys.*" >/dev/null || fail "a failed replacement removes the staged file"
pass "a failed replacement preserves authorized_keys and cleans up the staged file"
