#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
cache="$test_tmp/cache"
mkdir -p "$stub_bin" "$cache"

# Records every privileged call, then runs it in the fixture.
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
echo "$*" >>"$SUDO_CALLS"
exec "$@"
STUB

# omarchy-update-pacman wraps the transaction in a real PID 1 scope; the tests
# must stay inside the fixture, so drop the wrapper's options and run the command.
cat >"$stub_bin/systemd-run" <<'STUB'
#!/bin/bash
while [[ $1 == -* ]]; do shift; done
exec "$@"
STUB

# Two cache directories, as pacman-conf prints them (with a trailing slash).
cat >"$stub_bin/pacman-conf" <<'STUB'
#!/bin/bash
[[ $1 == CacheDir ]] && printf '%s/\n' "$CACHE_ONE" "$CACHE_TWO"
exit 0
STUB

# Reports what PACMAN_FAIL names on each run and succeeds when it is empty. With
# a resume error, a run succeeds once the partial file it could not resume is gone.
cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
echo run >>"$PACMAN_RUNS"
case "${PACMAN_FAIL:-}" in
  range)
    if [[ -e $CACHE_TWO/pkg-1-1-x86_64.pkg.tar.zst.part ]]; then
      echo "error: failed retrieving file 'pkg-1-1-x86_64.pkg.tar.zst' from pkgs.omarchy.org : HTTP server does not seem to support byte ranges. Cannot resume." >&2
      exit 1
    fi
    ;;
  range-always)
    echo "error: failed retrieving file 'pkg-1-1-x86_64.pkg.tar.zst' from pkgs.omarchy.org : HTTP server does not seem to support byte ranges. Cannot resume." >&2
    exit 1
    ;;
  range-unsafe)
    for name in '../outside-1-1-x86_64.pkg.tar.zst' 'sub/dir-1-1-x86_64.pkg.tar.zst' 'notes.txt'; do
      echo "error: failed retrieving file '$name' from pkgs.omarchy.org : HTTP server does not seem to support byte ranges. Cannot resume." >&2
    done
    exit 1
    ;;
  stall)
    echo "error: failed retrieving file 'pkg-1-1-x86_64.pkg.tar.zst' from pkgs.omarchy.org : Operation too slow. Less than 1 bytes/sec transferred the last 10 seconds" >&2
    exit 1
    ;;
esac
echo "upgrade complete"
STUB

chmod +x "$stub_bin/sudo" "$stub_bin/systemd-run" "$stub_bin/pacman-conf" "$stub_bin/pacman"

run_update() {
  : >"$test_tmp/runs"
  : >"$test_tmp/sudo"
  CACHE_ONE="$cache/one" CACHE_TWO="$cache/two" \
    PACMAN_FAIL="${1:-}" PACMAN_RUNS="$test_tmp/runs" SUDO_CALLS="$test_tmp/sudo" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash "$ROOT/bin/omarchy-update-system-pkgs" >"$test_tmp/out" 2>"$test_tmp/err"
}

# One privileged call to remove the partials; the rest is the upgrade itself.
removals() {
  grep -c '^rm ' "$test_tmp/sudo" || true
}

runs() {
  wc -l <"$test_tmp/runs"
}

fresh_cache() {
  rm -rf "$cache"
  mkdir -p "$cache/one" "$cache/two"
}

fresh_cache
echo partial >"$cache/two/pkg-1-1-x86_64.pkg.tar.zst.part"
echo partial >"$cache/two/other-1-1-x86_64.pkg.tar.zst.part"
run_update range || fail "a partial download the server cannot resume stops the update"
(( $(runs) == 2 )) || fail "the upgrade is not retried once the partial file is gone"
[[ ! -e $cache/two/pkg-1-1-x86_64.pkg.tar.zst.part ]] ||
  fail "the partial file pacman could not resume is kept"
[[ -e $cache/two/other-1-1-x86_64.pkg.tar.zst.part ]] ||
  fail "a partial file pacman did not name is removed"
(( $(removals) == 1 )) || fail "the partial files are not removed in one privileged call"
pass "a partial download the server cannot resume is dropped and fetched again"

fresh_cache
echo partial >"$cache/two/pkg-1-1-x86_64.pkg.tar.zst.part"
if run_update range-always; then
  fail "a server that never resumes reports success"
fi
(( $(runs) == 2 )) || fail "a server that never resumes gets more than one fresh download"
pass "the fresh download is tried once, not in a loop"

fresh_cache
echo partial >"$cache/two/pkg-1-1-x86_64.pkg.tar.zst.part"
status=0
run_update stall || status=$?
(( status == 1 && $(runs) == 1 )) || fail "an unrelated download failure is retried or changes status"
[[ -e $cache/two/pkg-1-1-x86_64.pkg.tar.zst.part ]] ||
  fail "an unrelated download failure removes the partial file"
(( $(removals) == 0 )) || fail "an unrelated download failure asks for privileges"
pass "other download failures keep their partial files and their status"

fresh_cache
run_update || fail "a clean upgrade fails"
(( $(runs) == 1 && $(removals) == 0 )) || fail "a clean upgrade runs pacman more than once"
pass "a clean upgrade runs pacman once"

# Names in the report are text from pacman, so only a plain package file name in
# the cache is ever removed.
fresh_cache
echo keep >"$cache/outside-1-1-x86_64.pkg.tar.zst.part"
mkdir -p "$cache/one/sub"
echo keep >"$cache/one/sub/dir-1-1-x86_64.pkg.tar.zst.part"
echo keep >"$cache/two/notes.txt.part"
status=0
run_update range-unsafe || status=$?
(( status == 1 && $(runs) == 1 && $(removals) == 0 )) ||
  fail "a name that is not a plain package file leads to a retry"
[[ -e $cache/outside-1-1-x86_64.pkg.tar.zst.part && -e $cache/one/sub/dir-1-1-x86_64.pkg.tar.zst.part && -e $cache/two/notes.txt.part ]] ||
  fail "a file named in the report is removed outside the package cache rules"
pass "names that are not plain package files are ignored"
