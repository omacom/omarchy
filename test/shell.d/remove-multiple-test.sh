#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat >"$tmp/catalog.json" <<'JSON'
[
  {"key":"remove.x.first","display":"Group — First","when":"true","action":"omarchy-remove-app First omarchy-remove-x first"},
  {"key":"remove.x.second","display":"Group — Second","when":"false","action":"omarchy-remove-app Second omarchy-remove-x second"}
]
JSON
cat >"$tmp/omarchy-menu-select" <<STUB
#!/bin/bash
printf '%s\n' "\$@" >"$tmp/args"
printf '["Group — First"]\n'
STUB
cat >"$tmp/omarchy-i18n" <<'STUB'
#!/bin/bash
echo "$1"
STUB
cat >"$tmp/omarchy-remove-app" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >"$tmp/action"
STUB
chmod +x "$tmp"/*
OMARCHY_REMOVE_CATALOG="$tmp/catalog.json" OMARCHY_PATH="$ROOT" PATH="$tmp:$PATH" \
  "$ROOT/bin/omarchy-remove-multiple" || fail "omarchy-remove-multiple exits cleanly"
if grep -qx 'First omarchy-remove-x first' "$tmp/action"; then
  pass "remove-multiple runs the selected removal action"
else
  fail "remove-multiple runs the selected removal action" "$(cat "$tmp/action" 2>/dev/null || echo nothing)"
fi
if ! grep -q 'Group — Second' "$tmp/args"; then
  pass "remove-multiple lists only installed entries"
else
  fail "remove-multiple lists only installed entries"
fi

pass "omarchy-remove-multiple"
