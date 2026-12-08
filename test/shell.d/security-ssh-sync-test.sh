#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
authorized_keys="$HOME/.ssh/authorized_keys"
mkdir -p "$test_dir/bin" "$HOME/.ssh"

# Serves $GITHUB_KEYS as the account's key list, or fails like an unreachable GitHub.
cat >"$test_dir/bin/curl" <<'STUB'
#!/bin/bash
[[ -n ${GITHUB_KEYS:-} ]] || exit 22
printf '%s\n' "$GITHUB_KEYS"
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

[[ $(sort "$authorized_keys") == "$(printf '%s\n' "$desktop github:dhh" "$laptop github:dhh" "$manual by-hand" | sort)" ]] ||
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
