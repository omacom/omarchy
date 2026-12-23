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

# Repairing a dotnet-root that lost its dotnet binary should preserve existing SDK files.
dotnet_root="$test_home/.local/share/mise/dotnet-root"
mkdir -p "$dotnet_root/sdk/10.0.100"
touch "$dotnet_root/sdk/10.0.100/existing"

cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
if [[ $1 == "use" && $2 == "--global" && $3 == "dotnet@latest" ]]; then
  root="${MISE_DATA_DIR:-$HOME/.local/share/mise}/dotnet-root"
  mkdir -p "$root"
  printf '#!/bin/sh\n' >"$root/dotnet"
  chmod +x "$root/dotnet"
fi
SH
chmod +x "$mock_bin/mise"

: >"$mise_log"
bash "$ROOT/bin/omarchy-install-dev-env" dotnet >/dev/null
grep -Fx 'use --global dotnet@latest' "$mise_log" >/dev/null || fail ".NET install invokes mise use --global dotnet@latest"
[[ -x $dotnet_root/dotnet ]] || fail ".NET install restores executable dotnet binary"
[[ -f $dotnet_root/sdk/10.0.100/existing ]] || fail ".NET install preserves existing SDK files"
pass ".NET install repairs missing dotnet binary while preserving existing SDKs"

# If mise fails while repairing dotnet-root, the original directory should be restored.
rm -f "$dotnet_root/dotnet"
cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
exit 1
SH
chmod +x "$mock_bin/mise"

if bash "$ROOT/bin/omarchy-install-dev-env" dotnet >/dev/null 2>&1; then
  fail ".NET install propagates mise failure"
fi
[[ -f $dotnet_root/sdk/10.0.100/existing ]] || fail ".NET install restores dotnet-root on mise failure"
pass ".NET install restores dotnet-root when mise fails"

remove_stderr=$(bash "$ROOT/bin/omarchy-remove-dev-env" dotnet 2>&1 >/dev/null || true)
[[ $remove_stderr == *"missing its dotnet binary"* ]] || fail ".NET removal warns when dotnet binary is missing"
pass ".NET removal warns when dotnet binary is missing"
