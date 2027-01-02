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
if [[ $* == "${FAIL_MISE_COMMAND:-}" ]]; then
  exit 42
fi
SH
chmod +x "$mock_bin/mise"

export HOME="$test_home"
export OMARCHY_TEST_MISE_LOG="$mise_log"
export PATH="$mock_bin:$ROOT/bin:$PATH"

erlang="use --global erlang@latest"
status=0
FAIL_MISE_COMMAND="$erlang" bash "$ROOT/bin/omarchy-install-dev-env" phoenix >"$test_tmp/output" || status=$?
(( status == 42 )) || fail "Phoenix must return the Erlang failure" "exit $status: $(<"$test_tmp/output")"
diff -u <(printf '%s\n' "$erlang") "$mise_log" || fail "Phoenix must try Erlang and stop before Elixir or Mix"
pass "Phoenix setup stops when a required runtime fails to install"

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
