#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
git_log="$test_tmp/git.log"
mkdir -p "$stub_bin"
cat >"$stub_bin/git" <<STUB
#!/bin/bash
printf '%s\n' "$*" >>"$git_log"
exit 0
STUB
chmod +x "$stub_bin/git"

: >"$git_log"
if ! env -u OMARCHY_PATH PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >"$test_tmp/unset.out" 2>"$test_tmp/unset.err"; then
  fail "unset OMARCHY_PATH should skip like the packaged install" "$(cat "$test_tmp/unset.err")"
fi
[[ ! -s $git_log ]] || fail "unset OMARCHY_PATH does not invoke git" "$(cat "$git_log")"
pass "unset OMARCHY_PATH defaults to the packaged install and skips git"
