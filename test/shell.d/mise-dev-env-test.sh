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

usage="Usage: omarchy-install-dev-env <ruby|node|bun|deno|go|laravel|symfony|php|python|elixir|phoenix|rust|java|zig|ocaml|dotnet|clojure|scala>"

check_install_dev_env() {
  local expected=$1 status=0
  shift

  bash "$ROOT/bin/omarchy-install-dev-env" "$@" >"$test_tmp/out" 2>"$test_tmp/err" || status=$?
  (( status == expected )) || fail "install-dev-env $* exits $expected" "exit $status"

  if (( expected == 0 )); then
    [[ $(<"$test_tmp/out") == "$usage" && ! -s $test_tmp/err ]] ||
      fail "install-dev-env $* prints usage only to stdout"
  else
    [[ ! -s $test_tmp/out && $(<"$test_tmp/err") == "$usage" ]] ||
      fail "install-dev-env $* prints usage only to stderr"
  fi
}

check_install_dev_env 0 -h
check_install_dev_env 0 --help
check_install_dev_env 1
check_install_dev_env 1 ""
check_install_dev_env 1 bogus
check_install_dev_env 1 --help extra
check_install_dev_env 1 node extra
pass "install-dev-env handles help and rejects invalid arguments"
