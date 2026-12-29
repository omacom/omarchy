#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stub_bin="$test_tmp/bin"
pkg_log="$test_tmp/pkg.log"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$PKG_LOG"
SH
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
[[ $1 == -T && $2 == -- && $3 == bubblewrap ]] || exit 2
[[ ${PACMAN_PROVIDED:-0} == 1 ]] && exit 0
exit 127
SH
chmod +x "$stub_bin/"*
migration="$ROOT/migrations/1798482165.sh"

run_migration() {
  PATH="$stub_bin:$PATH" PKG_LOG="$pkg_log" PACMAN_PROVIDED="$1" /usr/bin/bash "$migration"
}

: >"$pkg_log"
run_migration 1
[[ ! -s $pkg_log ]] || fail "bubblewrap provided by another package is not installed again" "$(cat "$pkg_log")"
pass "bubblewrap provided by another package is left alone"

: >"$pkg_log"
run_migration 0
[[ $(cat "$pkg_log") == bubblewrap ]] || fail "bubblewrap is installed when no package provides it" "$(cat "$pkg_log")"
pass "bubblewrap is installed when no package provides it"
