#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-update-pacman-preflight"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
sudo_log="$test_tmp/sudo"
mkdir -p "$stub_bin"
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SUDO_LOG"
if [[ ${1:-} == "lsfd" && ${FAIL_LSFD:-0} == "1" ]]; then
  exit 1
fi
exec "$@"
SH
chmod +x "$stub_bin/sudo"

# A real package directory has non-empty desc and files. An interrupted
# install can leave mtree only, or an empty desc.
seed_ok() {
  local db=$1 name=$2
  mkdir -p "$db/local/$name"
  printf 'name\n' >"$db/local/$name/desc"
  printf 'files\n' >"$db/local/$name/files"
}

run_preflight() {
  local db=$1 fail_lsfd=${2:-0}
  : >"$sudo_log"
  : >"$test_tmp/out"
  : >"$test_tmp/err"
  OMARCHY_PACMAN_DB=$db \
    FAIL_LSFD=$fail_lsfd \
    SUDO_LOG=$sudo_log \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

db="$test_tmp/healthy"
seed_ok "$db" "glibc-2.44-1"
run_preflight "$db" || fail "a readable database with no lock fails" "$(cat "$test_tmp/err")"
[[ ! -s $sudo_log ]] || fail "a database with no lock asks for root" "$(cat "$sudo_log")"
pass "a readable database with no lock continues"

db="$test_tmp/empty-files"
seed_ok "$db" "glibc-2.44-1"
mkdir -p "$db/local/base-3-3"
printf 'name\n' >"$db/local/base-3-3/desc"
: >"$db/local/base-3-3/files"
run_preflight "$db" || fail "a package that installs no files fails the update" "$(cat "$test_tmp/err")"
grep -Fq 'base-3-3' "$test_tmp/err" &&
  fail "a package that installs no files is reported as incomplete" "$(cat "$test_tmp/err")"
pass "an empty files entry is a package with nothing to install"

db="$test_tmp/stale"
seed_ok "$db" "glibc-2.44-1"
: >"$db/db.lck"
run_preflight "$db" || fail "a lock nobody holds fails the update" "$(cat "$test_tmp/err")"
[[ ! -e $db/db.lck ]] || fail "a lock nobody holds stays in place"
grep -Fq 'Removed that stale lock' "$test_tmp/err" ||
  fail "removing a stale lock does not say the previous update was interrupted" "$(cat "$test_tmp/err")"
grep -Fq 'rm -f --' "$sudo_log" || fail "a stale lock is not removed through sudo" "$(cat "$sudo_log")"
pass "a lock nobody holds is removed and the update continues"

db="$test_tmp/held"
seed_ok "$db" "glibc-2.44-1"
# Pacman keeps the exclusive-create descriptor open and does not flock it.
# Mode 000 is what that descriptor is created as.
exec {lock_fd}>"$db/db.lck"
chmod 000 "$db/db.lck"
status=0
run_preflight "$db" || status=$?
exec {lock_fd}>&-
(( status != 0 )) || fail "a lock a running process has open is removed"
[[ -e $db/db.lck ]] || fail "an open lock was deleted"
grep -Fq 'until it finishes' "$test_tmp/err" ||
  fail "a held lock does not say pacman is using the database" "$(cat "$test_tmp/err")"
grep -Fq 'rm -f --' "$sudo_log" && fail "a held lock was handed to rm" "$(cat "$sudo_log")"
pass "a lock a process holds is left in place"

db="$test_tmp/unchecked"
seed_ok "$db" "glibc-2.44-1"
: >"$db/db.lck"
status=0
run_preflight "$db" 1 || status=$?
(( status != 0 )) || fail "an uncheckable lock is treated as stale"
[[ -e $db/db.lck ]] || fail "an uncheckable lock was deleted"
grep -Fq 'left in place' "$test_tmp/err" ||
  fail "an uncheckable lock does not say it was left in place" "$(cat "$test_tmp/err")"
pass "a lock whose holder cannot be checked is left in place"

db="$test_tmp/link"
seed_ok "$db" "glibc-2.44-1"
target="$test_tmp/link-target"
printf 'keep\n' >"$target"
ln -s "$target" "$db/db.lck"
status=0
run_preflight "$db" || status=$?
(( status != 0 )) || fail "a symlink in place of the lock is removed"
[[ -L $db/db.lck ]] || fail "a symlink lock was unlinked"
[[ -s $target ]] || fail "a symlink lock was followed and its target removed"
pass "a symlink standing in for the lock is left alone"

db="$test_tmp/broken"
seed_ok "$db" "glibc-2.44-1"
mkdir -p "$db/local/gnutls-3.8.14-1" "$db/local/owe-1.0-1"
printf 'mtree\n' >"$db/local/gnutls-3.8.14-1/mtree"
: >"$db/local/owe-1.0-1/desc"
printf 'files\n' >"$db/local/owe-1.0-1/files"
: >"$db/db.lck"
status=0
run_preflight "$db" || status=$?
(( status != 0 )) || fail "an incomplete package entry lets the update continue"
[[ ! -e $db/db.lck ]] || fail "a stale lock beside a broken entry is left locked"
grep -Fq 'gnutls-3.8.14-1' "$test_tmp/err" ||
  fail "a package with no desc or files is not named" "$(cat "$test_tmp/err")"
grep -Fq 'owe-1.0-1' "$test_tmp/err" ||
  fail "a package with an empty desc is not named" "$(cat "$test_tmp/err")"
grep -Fq 'glibc-2.44-1' "$test_tmp/err" &&
  fail "a readable package is reported as incomplete" "$(cat "$test_tmp/err")"
grep -Fq "sudo pacman -U --overwrite '*' /var/cache/pacman/pkg/<package>-<version>-<arch>.pkg.tar.zst" "$test_tmp/err" ||
  fail "an incomplete entry has no reinstall command" "$(cat "$test_tmp/err")"
pass "a stale lock is cleared and an incomplete package entry stops the update"
