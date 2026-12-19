#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/passwordless-sudo-test.sh"

# systemd-tmpfiles operates on an explicit disposable root, never the host.
reset_grant
: >"$test_tmp/etc/sudoers.d/zz-omarchy-nopasswd-1000"
: >"$test_tmp/etc/sudoers.d/99-omarchy-nopasswd-1000"
: >"$test_tmp/etc/sudoers.d/unrelated"
rule_zz='r! /etc/sudoers.d/zz-omarchy-nopasswd-*'
rule_legacy='r! /etc/sudoers.d/99-omarchy-nopasswd-*'
/usr/bin/systemd-tmpfiles --root="$test_tmp" --remove --inline "$rule_zz" --inline "$rule_legacy"
[[ -f $test_tmp/etc/sudoers.d/zz-omarchy-nopasswd-1000 && -f $test_tmp/etc/sudoers.d/99-omarchy-nopasswd-1000 ]] || fail "routine tmpfiles shortened a live grant"
/usr/bin/systemd-tmpfiles --root="$test_tmp" --remove --boot --inline "$rule_zz" --inline "$rule_legacy"
[[ ! -e $test_tmp/etc/sudoers.d/zz-omarchy-nopasswd-1000 && ! -e $test_tmp/etc/sudoers.d/99-omarchy-nopasswd-1000 && -f $test_tmp/etc/sudoers.d/unrelated ]] || fail "boot cleanup boundary"
pass "native boot cleanup removes grants while routine tmpfiles preserves them"

# Regression: sudo reads /etc/sudoers.d/ in ASCII order where last match wins,
# so our drop-in must sort after letter-prefixed files like allow-users-in-wheel.
(
  source "$library"
  rule_path=$(rule_file 1000)
  rule_name=${rule_path##*/}
  [[ $(LC_ALL=C printf '%s\n' "allow-users-in-wheel" "$rule_name" | LC_ALL=C sort | tail -n 1) == "$rule_name" ]] || fail "rule file $rule_name does not sort after letter-prefixed drop-ins"
)
pass "managed sudoers drop-in sorts after letter-prefixed files in ASCII order"

# Regression: existing legacy 99- permanent and timed grants remain inspectable
# and revocable after upgrading to the zz- prefix.
(
  source "$library"
  reset_grant
  printf 'audituser ALL=(ALL) NOPASSWD: ALL\n' >"$test_tmp/etc/sudoers.d/99-omarchy-permanent-nopasswd-1000"
  chmod 0440 "$test_tmp/etc/sudoers.d/99-omarchy-permanent-nopasswd-1000"
  read_grant 1000 || fail "read_grant missed legacy 99- permanent grant"
  [[ $GRANT_NAME == "audituser" && -z $GRANT_DEADLINE ]] || fail "unexpected legacy permanent grant state"
  cleanup_uid_locked 1000 || fail "cleanup_uid_locked failed to remove legacy 99- permanent grant"
  [[ ! -e $test_tmp/etc/sudoers.d/99-omarchy-permanent-nopasswd-1000 ]] || fail "legacy 99- permanent grant stayed behind"
)
pass "legacy 99- permanent grants remain inspectable and revocable"

# Keep real package scripts in the contract: source and packaging share the
# same lock and blocker, including the legacy scriptlet fallback.
if ! find_omarchy_pkgs; then
  skip "package scriptlets need the omarchy-pkgs checkout; set OMARCHY_PKGS_PATH to it"
  exit 0
fi
pkgs_path=$OMARCHY_PKGS_ROOT
# The scriptlet half of this contract is omacom/omarchy-pkgs#944, still open.
# Skip only while the checkout is in the state before it: neither settings
# package defines pre_remove nor mentions the passwordless-sudo helper. Once
# either does, both are held to the full contract below, so a scriptlet that
# loses its pre_remove fails rather than skips.
# Remove this gate once omacom/omarchy-pkgs#944 lands.
pre_944=true
for name in omarchy-settings omarchy-settings-dev; do
  script="$pkgs_path/$name/$name.install"
  [[ -f $script && -r $script ]] || fail "the omarchy-pkgs checkout at $pkgs_path ships a readable $name.install"
  if grep -Eq '^[[:space:]]*(function[[:space:]]+pre_remove\b|pre_remove[[:space:]]*\(\))|omarchy-sudo-passwordless' "$script"; then
    pre_944=false
  fi
done
if [[ $pre_944 == "true" ]]; then
  skip "package scriptlets: the omarchy-pkgs checkout predates the settings packages' sudo cleanup (omacom/omarchy-pkgs#944)"
  exit 0
fi
for name in omarchy-settings omarchy-settings-dev; do
  script="$pkgs_path/$name/$name.install"
  [[ -f $script ]] || fail "the omarchy-pkgs checkout at $pkgs_path ships $name.install"
  sed -e "s|/etc/|$test_tmp/etc/|g" -e "s|/run|$test_tmp/run|g" \
    -e "s|/usr/bin/stat|$test_tmp/bin/stat|g" -e "s|/usr/bin/rm|$test_tmp/bin/rm|g" \
    "$script" >"$test_tmp/$name.install"
  reset_grant
  (
    source "$library"
    source "$test_tmp/$name.install"
    _etc_overrides_apply() { :; }
    _package_dir_modes_repair() { :; }
    enable_locked 1000 15
    TEST_DELETE_FAIL=1 assert_status 1 pre_remove
    [[ -e $REMOVAL_BLOCKER && -e $(rule_file 1000) ]]
    assert_status 1 enable_locked 1000 15
    pre_remove && post_remove
    [[ ! -e $(rule_file 1000) ]]
    post_install
    [[ ! -e $REMOVAL_BLOCKER ]]
    enable_locked 1000 15
    pre_upgrade && post_upgrade
    [[ ! -e $(rule_file 1000) && ! -e $REMOVAL_BLOCKER ]]
    # pacman does not stop a transaction on a failed scriptlet, so a failed
    # pre_upgrade can be followed directly by post_upgrade. Completion must
    # not clear the blocker while a rule remains, and a clean retry recovers.
    enable_locked 1000 15
    TEST_DELETE_FAIL=1 assert_status 1 pre_upgrade
    TEST_DELETE_FAIL=1 assert_status 1 post_upgrade
    [[ -e $REMOVAL_BLOCKER && -e $(rule_file 1000) ]]
    assert_status 1 enable_locked 1000 15
    post_upgrade
    [[ ! -e $(rule_file 1000) && ! -e $REMOVAL_BLOCKER ]]
    # A stranded blocker plus a live rule from an interrupted removal is
    # cleaned by the next completed installation, not merely unblocked.
    enable_locked 1000 15
    : >"$REMOVAL_BLOCKER"
    post_install
    [[ ! -e $(rule_file 1000) && ! -e $REMOVAL_BLOCKER ]]
    # A fresh install has no earlier step, so completion must hold the blocker
    # itself while it sweeps: a leftover rule it cannot remove leaves
    # publication refused rather than merely reporting an error.
    enable_locked 1000 15
    rm -f "$REMOVAL_BLOCKER"
    TEST_DELETE_FAIL=1 assert_status 1 post_install
    [[ -e $REMOVAL_BLOCKER && -e $(rule_file 1000) ]]
    assert_status 1 enable_locked 1000 15
    post_install
    [[ ! -e $(rule_file 1000) && ! -e $REMOVAL_BLOCKER ]]
    # The sweep must not depend on the glob state pacman's shell inherits.
    enable_locked 1000 15
    ( set -f; GLOBIGNORE='*' post_upgrade )
    [[ ! -e $(rule_file 1000) && ! -e $REMOVAL_BLOCKER ]]
    # A failure before the lock is even taken, such as an untrusted lock
    # directory, must still leave publication refused.
    enable_locked 1000 15
    rm -f "$REMOVAL_BLOCKER"
    TEST_BAD_PATH="$test_tmp/run/lock" assert_status 1 post_install
    [[ -e $REMOVAL_BLOCKER && -e $(rule_file 1000) ]]
    TEST_BAD_PATH="$test_tmp/run/lock" assert_status 1 pre_upgrade
    [[ -e $REMOVAL_BLOCKER ]]
    post_install
    [[ ! -e $(rule_file 1000) && ! -e $REMOVAL_BLOCKER ]]
  )
done
pass "both settings packages revoke grants, block publication, and recover on installation only with the namespace empty"

reset_grant
# Hold the source lock, then start package removal. A native flock on the
# mapped file must serialize both implementations.
cat >"$test_tmp/worker" <<'WORKER'
#!/bin/bash
set -euo pipefail
source "$TEST_LIBRARY"
critical() {
  touch "$TEST_GRANT_ROOT/entered"
  for (( attempt=0; attempt<500; attempt++ )); do
    [[ ! -e $TEST_GRANT_ROOT/release ]] || break
    sleep 0.01
  done
  [[ -e $TEST_GRANT_ROOT/release ]] || return 1
  enable_locked 1000 15
}
with_root_lock critical
WORKER
TEST_LIBRARY="$library" /usr/bin/bash "$test_tmp/worker" >"$test_tmp/publisher.log" 2>&1 &
publisher=$!
children+=("$publisher")
for (( attempt=0; attempt<200; attempt++ )); do
  [[ ! -e $test_tmp/entered ]] || break
  sleep 0.01
done
[[ -f $test_tmp/entered ]] || fail "publisher failed to acquire the lock"
/usr/bin/bash -euo pipefail -c 'source "$1"; pre_remove; post_remove' bash "$test_tmp/omarchy-settings.install" >"$test_tmp/removal.log" 2>&1 &
removal=$!
children+=("$removal")
# The removal announces itself before waiting for the lock, so a publisher
# still holding it is refused rather than allowed to publish a rule that the
# removal would delete a moment later.
for (( attempt=0; attempt<200; attempt++ )); do
  [[ ! -f $test_tmp/run/omarchy-sudo-passwordless-package-removing ]] || break
  sleep 0.01
done
[[ -f $test_tmp/run/omarchy-sudo-passwordless-package-removing ]] || fail "removal did not announce itself before waiting for the lock"
touch "$test_tmp/release"
if wait "$publisher"; then fail "publisher was allowed to publish after removal announced itself" "$(cat "$test_tmp/publisher.log")"; fi
wait "$removal" || fail "removal failed" "$(cat "$test_tmp/removal.log")"
children=()
[[ ! -e $test_tmp/etc/sudoers.d/zz-omarchy-nopasswd-1000 && ! -e $test_tmp/etc/sudoers.d/99-omarchy-nopasswd-1000 ]]
[[ -f $test_tmp/run/omarchy-sudo-passwordless-package-removing ]]
pass "an announced package removal refuses a waiting publisher and clears the namespace"
