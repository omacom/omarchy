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
export XDG_DATA_HOME="$test_tmp/data"
unset MISE_DATA_DIR DOTNET_ROOT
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

# Repairing a dotnet-root that lost its dotnet binary should preserve existing SDK files.
dotnet_root="$XDG_DATA_HOME/mise/dotnet-root"
mkdir -p "$dotnet_root/sdk/10.0.100"
touch "$dotnet_root/sdk/10.0.100/existing"

cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
case "$*" in
"settings get dotnet.isolated") echo false ;;
"settings get dotnet.dotnet_root") exit 1 ;;
"use --global dotnet@latest")
  if [[ -n ${DOTNET_ROOT:-} ]]; then
    exit 0
  fi
  root="$XDG_DATA_HOME/mise/dotnet-root"
  [[ ! -e $root ]] || exit 2
  mkdir -p "$root/sdk/11.0.101"
  printf '#!/bin/sh\n' >"$root/dotnet"
  chmod +x "$root/dotnet"
  if [[ ${OMARCHY_TEST_MISE_SIGNAL:-0} == "1" ]]; then
    kill -TERM "$PPID"
  fi
  if [[ ${OMARCHY_TEST_MISE_FAIL:-0} == "1" ]]; then
    exit 23
  fi
  ;;
esac
SH
chmod +x "$mock_bin/mise"

: >"$mise_log"
bash "$ROOT/bin/omarchy-install-dev-env" dotnet >/dev/null
grep -Fx 'use --global dotnet@latest' "$mise_log" >/dev/null || fail ".NET install invokes mise use --global dotnet@latest"
[[ -x $dotnet_root/dotnet ]] || fail ".NET install restores executable dotnet binary"
[[ -f $dotnet_root/sdk/10.0.100/existing ]] || fail ".NET install preserves existing SDK files"
[[ -d $dotnet_root/sdk/11.0.101 ]] || fail ".NET install keeps the newly installed SDK"
pass ".NET install repairs the host and keeps both SDKs under XDG_DATA_HOME"

# If mise fails while repairing dotnet-root, the original directory should be restored.
rm -f "$dotnet_root/dotnet"
mv "$dotnet_root/sdk/11.0.101" "$test_tmp/installed-sdk"

if OMARCHY_TEST_MISE_FAIL=1 bash "$ROOT/bin/omarchy-install-dev-env" dotnet >/dev/null 2>&1; then
  fail ".NET install propagates mise failure"
else
  (( $? == 23 )) || fail ".NET install preserves the mise exit status"
fi
[[ -f $dotnet_root/sdk/10.0.100/existing && ! -e $dotnet_root/dotnet && ! -e $dotnet_root/sdk/11.0.101 ]] ||
  fail ".NET install restores the original dotnet-root after a partial installation"
pass ".NET install restores dotnet-root when mise fails"

if OMARCHY_TEST_MISE_SIGNAL=1 bash "$ROOT/bin/omarchy-install-dev-env" dotnet >/dev/null 2>&1; then
  fail ".NET install reports interruption"
else
  (( $? == 143 )) || fail ".NET install preserves the interruption status"
fi
[[ -f $dotnet_root/sdk/10.0.100/existing && ! -e $dotnet_root/dotnet ]] ||
  fail ".NET install restores the original dotnet-root after interruption"
pass ".NET install restores dotnet-root after termination"

mkdir -p "$test_tmp/custom-root"
DOTNET_ROOT="$test_tmp/custom-root" bash "$ROOT/bin/omarchy-install-dev-env" dotnet >/dev/null
[[ -f $dotnet_root/sdk/10.0.100/existing && ! -e $dotnet_root/dotnet ]] ||
  fail ".NET install leaves an inactive shared root alone"
pass ".NET install leaves the default root alone when mise uses a custom one"

remove_stderr=$(bash "$ROOT/bin/omarchy-remove-dev-env" dotnet 2>&1 >/dev/null)
[[ $remove_stderr == *"missing its dotnet binary"* ]] || fail ".NET removal warns when dotnet binary is missing"
pass ".NET removal warns when dotnet binary is missing"

cp "$ROOT/default/regions/cn/home/.gemrc" "$test_home/.gemrc"
bash "$ROOT/bin/omarchy-remove-dev-env" ruby >/dev/null
grep -Fx 'uninstall ruby --all' "$mise_log" >/dev/null || fail "Ruby removal uninstalls mise Ruby"
cmp -s "$ROOT/default/regions/cn/home/.gemrc" "$test_home/.gemrc" || fail "Ruby removal lost the configured gem source"
pass "Ruby removal preserves RubyGems settings"
