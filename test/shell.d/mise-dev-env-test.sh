#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mise_log="$test_tmp/mise"
pkg_drop_log="$test_tmp/pkg-drop"
mkdir -p "$mock_bin" "$test_home/.local/bin" "$test_home/.cargo/bin"

cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
[[ $* != "${OMARCHY_TEST_MISE_FAIL:-}" ]] || exit 1
if [[ $1 == "ls" && $2 == "--installed" && $3 == "--no-header" ]]; then
  tool=$4
  if [[ " ${OMARCHY_TEST_MISE_INSTALLED-python} " == *" $tool "* ]]; then
    printf '%s 1.0.0\n' "$tool"
  fi
fi
SH

cat >"$mock_bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_PKG_DROP_LOG"
[[ ${OMARCHY_TEST_PKG_DROP_FAIL:-0} == "0" ]]
SH
chmod +x "$mock_bin/mise" "$mock_bin/omarchy-pkg-drop"

export HOME="$test_home"
export OMARCHY_TEST_MISE_LOG="$mise_log"
export OMARCHY_TEST_PKG_DROP_LOG="$pkg_drop_log"
export PATH="$mock_bin:$ROOT/bin:$PATH"

touch "$test_home/.local/bin/uv" "$test_home/.local/bin/uvx" "$test_home/.cargo/bin/uv"
: >"$mise_log"
bash "$ROOT/bin/omarchy-remove-dev-env" python >/dev/null
grep -Fx 'uninstall python --all' "$mise_log" >/dev/null || fail "Python removal uninstalls mise Python"
grep -Fx 'rm -g python' "$mise_log" >/dev/null || fail "Python removal removes the global Python declaration"
grep -q 'uv' "$mise_log" && fail "Python removal does not remove the independent uv tool"
[[ -e $test_home/.local/bin/uv && -e $test_home/.local/bin/uvx && -e $test_home/.cargo/bin/uv ]] ||
  fail "Python removal preserves uv commands"
pass "Python removal preserves the default uv tool"

if OMARCHY_TEST_MISE_FAIL="use --global python@latest" bash "$ROOT/bin/omarchy-install-dev-env" python >/dev/null 2>&1; then
  fail "Python setup returns an error when mise cannot install Python"
fi
if OMARCHY_TEST_MISE_FAIL="uninstall python --all" bash "$ROOT/bin/omarchy-remove-dev-env" python >/dev/null 2>&1; then
  fail "Python removal returns an error when mise cannot uninstall Python"
fi
pass "dev env setup and removal report a failed mise step"

: >"$mise_log"
: >"$pkg_drop_log"
OMARCHY_TEST_MISE_INSTALLED="" OMARCHY_TEST_MISE_FAIL="uninstall php --all" \
  bash "$ROOT/bin/omarchy-remove-dev-env" php >/dev/null ||
  fail "PHP removal succeeds for a legacy pacman install without mise PHP"
! grep -Fx 'uninstall php --all' "$mise_log" >/dev/null ||
  fail "PHP removal skips mise uninstall when mise PHP is not installed"
grep -Fx 'php composer php-sqlite xdebug' "$pkg_drop_log" >/dev/null ||
  fail "PHP removal drops legacy pacman PHP packages when mise PHP is absent"

: >"$pkg_drop_log"
if OMARCHY_TEST_MISE_INSTALLED="php" OMARCHY_TEST_MISE_FAIL="uninstall php --all" \
  bash "$ROOT/bin/omarchy-remove-dev-env" php >/dev/null 2>&1; then
  fail "PHP removal returns an error when mise fails to uninstall PHP"
fi
grep -Fx 'php composer php-sqlite xdebug' "$pkg_drop_log" >/dev/null ||
  fail "PHP removal still drops legacy pacman PHP packages after a mise failure"

if OMARCHY_TEST_MISE_INSTALLED="" OMARCHY_TEST_PKG_DROP_FAIL=1 \
  bash "$ROOT/bin/omarchy-remove-dev-env" php >/dev/null 2>&1; then
  fail "PHP removal returns an error when package removal fails"
fi
pass "PHP removal handles legacy pacman installs and reports real failures"

: >"$mise_log"
OMARCHY_TEST_MISE_INSTALLED="zig" OMARCHY_TEST_MISE_FAIL="uninstall zls --all" \
  bash "$ROOT/bin/omarchy-remove-dev-env" zig >/dev/null ||
  fail "Zig removal succeeds when zls is already absent"
grep -Fx 'uninstall zig --all' "$mise_log" >/dev/null ||
  fail "Zig removal uninstalls installed zig"
! grep -Fx 'uninstall zls --all' "$mise_log" >/dev/null ||
  fail "Zig removal skips uninstall for absent zls"
grep -Fx 'rm -g zig' "$mise_log" >/dev/null ||
  fail "Zig removal removes global zig declaration"
grep -Fx 'rm -g zls' "$mise_log" >/dev/null ||
  fail "Zig removal removes global zls declaration"

: >"$mise_log"
if OMARCHY_TEST_MISE_INSTALLED="zig zls" OMARCHY_TEST_MISE_FAIL="uninstall zig --all" \
  bash "$ROOT/bin/omarchy-remove-dev-env" zig >/dev/null 2>&1; then
  fail "Zig removal returns an error when uninstalling zig fails"
fi
grep -Fx 'uninstall zls --all' "$mise_log" >/dev/null ||
  fail "Zig removal still uninstalls remaining tools after an earlier tool fails"
grep -Fx 'rm -g zls' "$mise_log" >/dev/null ||
  fail "Zig removal still removes remaining global tool declarations after an earlier failure"
pass "multi-tool dev env removal skips absent tools and still reports real failures"
