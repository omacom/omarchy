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

# Old shared SDKs and new isolated SDKs need different mise uninstall modes.
export MISE_DATA_DIR="$test_tmp/mise-data"
shared_root="$MISE_DATA_DIR/dotnet-root"
linked_root="$test_home/.dotnet"
installs="$MISE_DATA_DIR/installs/dotnet"
mkdir -p "$shared_root/sdk/"{9.0.100,10.0.100} "$installs/10.0.101/sdk/10.0.101" "$linked_root/sdk/10.0.102"
touch "$shared_root/dotnet" "$linked_root/dotnet"
ln -s "$shared_root" "$installs/9.0.100"
ln -s "$shared_root" "$installs/10.0.100"
ln -s "$linked_root" "$installs/10.0.102"
export OMARCHY_TEST_DOTNET_INSTALLS
# Older mise lists shared SDKs as installed even in isolated mode.
OMARCHY_TEST_DOTNET_INSTALLS=$(jq -nc --arg dir "$installs" '
  ["9.0.100", "10.0.100", "10.0.101", "10.0.102"] |
  map({install_path: ($dir + "/" + .), installed: (. != "10.0.100")})')
cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s|%s|%s\n' "${MISE_DOTNET_ISOLATED-unset}" "${MISE_DOTNET_ROOT-unset}" "$*" >>"$OMARCHY_TEST_MISE_LOG"
if [[ $1 == "ls" ]]; then
  if [[ $2 == "--installed" ]]; then
    jq '[.[] | select(.installed)]' <<<"$OMARCHY_TEST_DOTNET_INSTALLS"
  else
    printf '%s\n' "$OMARCHY_TEST_DOTNET_INSTALLS"
  fi
elif [[ $1 == "uninstall" && ${MISE_DOTNET_ISOLATED-} == "false" ]]; then
  [[ ${OMARCHY_TEST_UNINSTALL_FAIL:-} == 1 ]] && exit 1
  rmdir "$MISE_DOTNET_ROOT/sdk/${2#dotnet@}"
fi
SH
: >"$mise_log"
bash "$ROOT/bin/omarchy-remove-dev-env" dotnet >/dev/null
[[ -d $linked_root/sdk/10.0.102 ]] || fail ".NET removal preserves the SDK registered with mise link"
[[ ! -d $shared_root/sdk/9.0.100 ]] || fail ".NET removal cleans up shared SDKs reported as installed"
[[ ! -d $shared_root/sdk/10.0.100 ]] || fail ".NET removal cleans up the legacy shared SDK"
grep -Fx "false|$shared_root|uninstall dotnet@10.0.100" "$mise_log" >/dev/null ||
  fail ".NET removal uninstalls legacy SDKs in shared mode using their actual root"
grep -Fx 'true|unset|uninstall dotnet --all' "$mise_log" >/dev/null ||
  fail ".NET removal uses isolated mode for the remaining SDKs"
grep -Fx 'unset|unset|rm -g dotnet' "$mise_log" >/dev/null ||
  fail ".NET removal removes the global tool declaration"
if grep -F 'uninstall dotnet@10.0.101' "$mise_log" >/dev/null; then
  fail ".NET removal does not treat a real isolated directory as shared"
fi
pass ".NET removal handles shared, isolated, and independently installed SDKs"

mkdir "$shared_root/sdk/"{9.0.100,10.0.100}
: >"$mise_log"
if OMARCHY_TEST_UNINSTALL_FAIL=1 bash "$ROOT/bin/omarchy-remove-dev-env" dotnet >/dev/null 2>&1; then
  fail ".NET removal reports a failed legacy uninstall"
fi
if grep -F 'rm -g dotnet' "$mise_log" >/dev/null; then
  fail ".NET removal preserves the declaration when a legacy uninstall fails"
fi
pass ".NET removal stops when a legacy uninstall fails"
