#!/bin/bash

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
test_bin="$test_dir/bin"
fake_home="$test_dir/home"
keyrings="$fake_home/.local/share/keyrings"
mkdir -p "$test_bin" "$keyrings"

cleanup() {
  rm -rf "$test_dir"
}
trap cleanup EXIT

cat >"$test_bin/getent" <<EOF
#!/bin/bash
if [[ \$1 == "passwd" && \$2 == "testuser" ]]; then
  echo "testuser:x:1000:1000:Test:$fake_home:/bin/bash"
  exit 0
fi
exit 2
EOF
chmod +x "$test_bin/getent"

run_guard() {
  PATH="$test_bin:$PATH" PAM_USER="${1-testuser}" bash "$ROOT/bin/omarchy-keyring-has-login"
}

# 1. Missing user or home returns non-zero
run_guard "" && fail "missing user" "expected non-zero"
run_guard "nobodyhere" && fail "unknown user" "expected non-zero"

# 2. Missing login.keyring returns non-zero
run_guard "testuser" && fail "missing login.keyring" "expected non-zero"

# 3. Empty login.keyring returns non-zero
: >"$keyrings/login.keyring"
run_guard "testuser" && fail "empty login.keyring" "expected non-zero"

# 4. Non-empty login.keyring with no default file arms the hook
printf '[keyring]\ndisplay-name=Login\n' >"$keyrings/login.keyring"
run_guard "testuser" || fail "non-empty login.keyring without default" "expected 0"

# 5. Non-empty login.keyring with default=login arms the hook
printf 'login\n' >"$keyrings/default"
run_guard "testuser" || fail "non-empty login.keyring with default=login" "expected 0"

# 6. Orphaned login.keyring with default=Default_keyring does NOT arm the hook
printf 'Default_keyring\n' >"$keyrings/default"
run_guard "testuser" && fail "orphaned login.keyring under Default_keyring" "expected non-zero"

# 7. A user's own default keyring keeps the password unlock of login.keyring
printf 'work\n' >"$keyrings/default"
run_guard "testuser" || fail "login.keyring with a user-chosen default" "expected 0"

# Session mode (--session) guards pam_gnome_keyring auto_start, which also runs
# on greetd autologin where the auth stack never executes.
run_session_guard() {
  PATH="$test_bin:$PATH" PAM_USER="${1-testuser}" bash "$ROOT/bin/omarchy-keyring-has-login" --session
}

# 8. Session mode still starts the daemon with no login.keyring (Default_keyring)
rm -f "$keyrings/login.keyring" "$keyrings/default"
run_session_guard "testuser" || fail "session: no login.keyring" "expected 0"

# 9. Session mode still starts the daemon with no login.keyring even when a
# default names another keyring (the passwordless Default_keyring install)
printf 'Default_keyring\n' >"$keyrings/default"
run_session_guard "testuser" || fail "session: no login.keyring with Default_keyring default" "expected 0"

# 10. Session mode skips auto_start for an empty login.keyring
: >"$keyrings/login.keyring"
run_session_guard "testuser" && fail "session: empty login.keyring" "expected non-zero"

# 11. Session mode skips auto_start for an orphaned login.keyring
printf '[keyring]\ndisplay-name=Login\n' >"$keyrings/login.keyring"
run_session_guard "testuser" && fail "session: orphaned login.keyring under Default_keyring" "expected non-zero"

# 12. Session mode starts the daemon for a usable login.keyring
printf 'login\n' >"$keyrings/default"
run_session_guard "testuser" || fail "session: usable login.keyring" "expected 0"

pass "keyring-has-login arms only a usable login keyring on auth and session"
