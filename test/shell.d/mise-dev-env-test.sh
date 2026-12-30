#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mise_log="$test_tmp/mise"
mkdir -p "$mock_bin" "$test_home/.local/bin" "$test_home/.cargo/bin"

cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
exit "${MISE_EXIT:-0}"
SH
chmod +x "$mock_bin/mise"

export HOME="$test_home"
export OMARCHY_TEST_MISE_LOG="$mise_log"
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

cp "$ROOT/default/regions/cn/home/.gemrc" "$test_home/.gemrc"
bash "$ROOT/bin/omarchy-remove-dev-env" ruby >/dev/null
grep -Fx 'uninstall ruby --all' "$mise_log" >/dev/null || fail "Ruby removal uninstalls mise Ruby"
cmp -s "$ROOT/default/regions/cn/home/.gemrc" "$test_home/.gemrc" || fail "Ruby removal lost the configured gem source"
pass "Ruby removal preserves RubyGems settings"

cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$mock_bin/omarchy-pkg-add-curated"
: >"$mise_log"
if bash "$ROOT/bin/omarchy-install-dev-env" blood >/dev/null 2>&1; then
  fail "Blood installation fails when Clang cannot be installed"
fi
[[ ! -s $mise_log ]] || fail "Blood installation does not run mise after Clang installation fails"
pass "Blood installation stops when Clang cannot be installed"

cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
exit 130
SH
: >"$mise_log"
status=0
bash "$ROOT/bin/omarchy-install-dev-env" blood >/dev/null 2>&1 || status=$?
[[ $status == 130 ]] || fail "Blood installation preserves a cancelled Clang install as 130" "$status"
[[ ! -s $mise_log ]] || fail "a cancelled Clang install does not run mise" "$(<"$mise_log")"
pass "Blood installation preserves a cancelled Clang install as 130"

cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/omarchy-pkg-add-curated"
: >"$mise_log"
status=0
MISE_EXIT=130 bash "$ROOT/bin/omarchy-install-dev-env" blood >/dev/null 2>&1 || status=$?
[[ $status == 130 ]] || fail "Blood installation preserves a cancelled mise install as 130" "$status"
pass "Blood installation preserves a cancelled mise install as 130"

: >"$mise_log"
bash "$ROOT/bin/omarchy-install-dev-env" blood >/dev/null
grep -Fx 'use --global blood@latest' "$mise_log" >/dev/null || fail "Blood installation installs Blood through mise"
pass "Blood installation installs Clang first and then Blood"
