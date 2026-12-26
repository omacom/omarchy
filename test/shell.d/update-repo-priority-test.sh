#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The upgrade has to see [omarchy] first. Leaving that repair to a later
# migration lets Arch win the transaction, and a failed earlier migration
# keeps the repair from ever running.
script="$ROOT/bin/omarchy-update-repo-priority"
[[ -x $script ]] || fail "omarchy-update-repo-priority is missing"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
pacman_conf="$test_tmp/pacman.conf"
stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
export OMARCHY_PACMAN_CONF="$pacman_conf"

# The command writes through sudo. Run those copies for real against the
# scratch pacman.conf; the sudo-boundary fixture stubs cp and would hide them.
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$stub_bin/sudo"

write_conf() {
  cat >"$pacman_conf"
}

repo_list() {
  pacman-conf --config "$pacman_conf" --repo-list | tr '\n' ' '
}

run_priority() {
  PATH="$stub_bin:$PATH" "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

write_conf <<'EOF'
# See the pacman.conf(5) manpage for option and repository directives

[options]
Architecture = auto
HoldPkg = pacman glibc

[core]
Server = https://example.invalid/$repo/os/$arch

[extra]
Server = https://example.invalid/$repo/os/$arch

[custom]
Server = https://example.invalid/$repo

[omarchy]
Server = https://pkgs.omarchy.org/stable/$arch

[multilib]
Server = https://example.invalid/$repo/os/$arch
EOF
cp "$pacman_conf" "$test_tmp/before.conf"
run_priority || fail "reordering a last-listed [omarchy] section failed" "$(cat "$test_tmp/err")"
[[ $(repo_list) == "omarchy core extra custom multilib " ]] ||
  fail "a last-listed [omarchy] section is not moved ahead of Arch repositories" "$(repo_list)"
grep -qxF 'Server = https://pkgs.omarchy.org/stable/$arch' "$pacman_conf" ||
  fail "reordering dropped the Omarchy channel URL"
grep -qxF '[custom]' "$pacman_conf" || fail "reordering dropped a custom repository"
grep -qxF 'HoldPkg = pacman glibc' "$pacman_conf" || fail "reordering dropped administrator options"
cmp -s "$test_tmp/before.conf" "$pacman_conf.bak" || fail "reordering did not keep a backup of the previous pacman.conf"
pass "a last-listed [omarchy] section is moved ahead of Arch repositories without dropping other config"

# A valid last line need not end in a newline.
truncate -s -1 "$pacman_conf"
cp "$pacman_conf" "$test_tmp/ordered.conf"
rm -f "$pacman_conf.bak"
run_priority || fail "reordering an already-prioritized pacman.conf failed" "$(cat "$test_tmp/err")"
cmp -s "$test_tmp/ordered.conf" "$pacman_conf" || fail "an already-prioritized pacman.conf was rewritten"
[[ ! -e $pacman_conf.bak ]] || fail "an already-prioritized pacman.conf wrote a backup"
pass "an already-prioritized pacman.conf is left unchanged"

write_conf <<'EOF'
[options]
Architecture = auto
HoldPkg = pacman glibc

[core]
Server = https://example.invalid/$repo/os/$arch

[extra]
Server = https://example.invalid/$repo/os/$arch
EOF
cp "$pacman_conf" "$test_tmp/no-omarchy.conf"
run_priority || fail "a pacman.conf without [omarchy] failed" "$(cat "$test_tmp/err")"
cmp -s "$test_tmp/no-omarchy.conf" "$pacman_conf" || fail "a pacman.conf without [omarchy] was rewritten"
pass "a pacman.conf without [omarchy] is left unchanged"

write_conf <<'EOF'
[options]
Architecture = auto
HoldPkg = pacman glibc

[site]
Server = https://example.invalid/$repo

[omarchy]
Server = https://pkgs.omarchy.org/stable/$arch

[core]
Server = https://example.invalid/$repo/os/$arch
EOF
cp "$pacman_conf" "$test_tmp/site-ahead.conf"
run_priority || fail "a custom repository ahead of [omarchy] failed" "$(cat "$test_tmp/err")"
cmp -s "$test_tmp/site-ahead.conf" "$pacman_conf" ||
  fail "a custom repository already ahead of [omarchy] and Arch was rewritten" "$(repo_list)"
[[ ! -e $pacman_conf.bak ]] || fail "leaving a custom repository ahead of [omarchy] wrote a backup"
pass "a custom repository ahead of [omarchy] stays ahead when [omarchy] already precedes Arch"

write_conf <<'EOF'
[options]
Architecture = auto
HoldPkg = pacman glibc

[site]
Server = https://example.invalid/$repo

[core]
Server = https://example.invalid/$repo/os/$arch

[omarchy]
Server = https://pkgs.omarchy.org/stable/$arch
EOF
mv "$pacman_conf" "$test_tmp/managed.conf"
ln -s managed.conf "$pacman_conf"
chmod 640 "$test_tmp/managed.conf"
run_priority || fail "moving [omarchy] ahead of Arch while keeping a custom repository failed" "$(cat "$test_tmp/err")"
[[ $(repo_list) == "site omarchy core " ]] ||
  fail "[omarchy] was not moved to just before the first Arch repository" "$(repo_list)"
[[ -L $pacman_conf && $(stat -Lc %a "$pacman_conf") == "640" ]] || fail "reordering replaced a symlink or changed permissions"
grep -qxF '[site]' "$pacman_conf" || fail "moving [omarchy] dropped the custom repository"
pass "when [omarchy] follows an Arch repository it moves to just before that repository and keeps custom repositories ahead of Arch"

# Drive the real update far enough to record repository order at the package
# upgrade, with migrations failing afterwards.
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
trap 'rm -rf "$test_tmp" "$boundary_tmp"' EXIT
pacman_conf="$boundary_tmp/pacman.conf"
export OMARCHY_PACMAN_CONF="$pacman_conf"
copy_boundary_file bin/omarchy-update
sed -i \
  -e "s#/tmp/omarchy-update\.log#$boundary_tmp/update.log#" \
  "$SUDO_TEST_ROOT/bin/omarchy-update"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-repo-priority"
copy_boundary_file bin/omarchy-update-repo-priority
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-system-pkgs"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update-system-pkgs" <<'STUB'
#!/bin/bash
pacman-conf --config "$OMARCHY_PACMAN_CONF" --repo-list | tr '\n' ' ' >"$STEP_LOG.repos"
printf 'omarchy-update-system-pkgs\n' >>"$STEP_LOG"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update-system-pkgs"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-migrate"
cat >"$SUDO_TEST_ROOT/bin/omarchy-migrate" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "--pending" ]]; then
  exit 0
fi
printf 'omarchy-migrate\n' >>"$STEP_LOG"
exit 1
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-migrate"

# The boundary fixture stubs cp, so the copied command cannot keep a backup
# there. Let the real cp run under the fixture's sudo stand-in.
rm -f "$SUDO_TEST_ROOT/bin/cp"
ln -s /usr/bin/cp "$SUDO_TEST_ROOT/bin/cp"

write_conf <<'EOF'
[options]
Architecture = auto
HoldPkg = pacman glibc

[core]
Server = https://example.invalid/$repo/os/$arch

[extra]
Server = https://example.invalid/$repo/os/$arch

[omarchy]
Server = https://pkgs.omarchy.org/stable/$arch
EOF
: >"$boundary_tmp/steps"
STEP_LOG="$boundary_tmp/steps" \
  OMARCHY_UPDATE_LOGGED=1 \
  PATH="$SUDO_TEST_ROOT/bin:$PATH" \
  "$SUDO_TEST_ROOT/bin/omarchy-update" -y >"$boundary_tmp/update.out" 2>"$boundary_tmp/update.err" &&
  fail "an update whose migrations failed reported success"
[[ $(cat "$boundary_tmp/steps") == $'omarchy-update-system-pkgs\nomarchy-migrate' ]] ||
  fail "the update did not reach the failing migration after the package upgrade" "$(cat "$boundary_tmp/steps")"
[[ -f $boundary_tmp/steps.repos ]] ||
  fail "the package upgrade never ran" "$(cat "$boundary_tmp/update.err")"
[[ $(cat "$boundary_tmp/steps.repos") == "omarchy core extra " ]] ||
  fail "the package upgrade ran while [omarchy] was still listed last" "$(cat "$boundary_tmp/steps.repos")"
[[ $(repo_list) == "omarchy core extra " ]] ||
  fail "a failed migration left [omarchy] listed last" "$(repo_list)"
pass "omarchy update prioritizes [omarchy] before upgrading packages even when a migration fails"
