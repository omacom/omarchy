#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
MENU="$ROOT/shell/plugins/menu/Menu.qml"

[[ -f "$MENU" ]] || { echo "FAIL: missing $MENU"; exit 1; }

grep -q 'excludeFromRootSearch: true' "$MENU" || {
  echo "FAIL: languages provider must set excludeFromRootSearch: true"
  exit 1
}

grep -q 'function isExcludedFromRootSearch(entry)' "$MENU" || {
  echo "FAIL: missing isExcludedFromRootSearch helper in Menu.qml"
  exit 1
}

count="$(grep -c 'active === "root" && root.isExcludedFromRootSearch(entry)' "$MENU")"
if [[ "$count" -lt 2 ]]; then
  echo "FAIL: expected isExcludedFromRootSearch guard in both loadProvidersForSearch and search loop (found $count)"
  exit 1
fi

echo "PASS: menu language provider is excluded from root search"
