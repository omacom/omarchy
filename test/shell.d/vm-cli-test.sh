#!/bin/bash
# omarchy:exclusive

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# 1. bin/omarchy-vm dispatches directly to omamox when present and fails with
#    an actionable hint when omamox is not in PATH (independent of host state).
mock_bin="$tmp/bin"
empty_bin="$tmp/empty"
mkdir -p "$mock_bin" "$empty_bin"
ln -s "$ROOT/bin/omarchy-cmd-missing" "$empty_bin/"
cat >"$mock_bin/omamox" <<'SH'
#!/bin/bash
printf '<%s>' "$@"
SH
chmod +x "$mock_bin/omamox"

out=$(PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy" vm ssh demo -- echo "a b")
[[ $out == "<ssh><demo><--><echo><a b>" ]] || fail "omarchy-vm forwards arguments to omamox" "$out"

if PATH="$empty_bin" /bin/bash "$ROOT/bin/omarchy-vm" ls >"$tmp/out" 2>"$tmp/err"; then
  fail "omarchy-vm must fail when omamox is missing from PATH"
fi
grep -q "omarchy pkg add omamox" "$tmp/err" || fail "omarchy-vm prints install hint when omamox is missing" "$(<"$tmp/err")"
