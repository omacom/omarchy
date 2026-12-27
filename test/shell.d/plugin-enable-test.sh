#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT
mkdir -p "$TMPDIR/home" "$TMPDIR/bin"
calls="$TMPDIR/calls"

cat >"$TMPDIR/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_CALLS"
printf 'ok\n'
SH
chmod +x "$TMPDIR/bin/omarchy-shell"

run_enable() {
  HOME="$TMPDIR/home" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_TEST_CALLS="$calls" \
    PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    omarchy-plugin-enable "$@"
}

run_enable omarchy.active-window --section right >/dev/null
grep -Fqx 'shell enablePlugin omarchy.active-window {"section":"right"}' "$calls" ||
  fail "plugin enable did not combine activation and placement"
pass "plugin enable combines activation and placement in one shell mutation"

run_enable omarchy.clock --before omarchy.weather >/dev/null
grep -Fqx 'shell enablePlugin omarchy.clock {"before":"omarchy.weather"}' "$calls" ||
  fail "plugin enable did not preserve relative placement"
pass "plugin enable forwards relative placement"

run_enable omarchy.dropbox >/dev/null
grep -Fqx 'shell enablePlugin omarchy.dropbox {}' "$calls" ||
  fail "plugin enable did not use manifest-default placement"
pass "plugin enable leaves default placement to the registry"

if run_enable omarchy.bar --section right >/dev/null 2>&1; then
  fail "plugin enable accepted placement for a full bar"
fi
pass "plugin enable rejects placement for full bars"

mkdir -p "$TMPDIR/home/.config/omarchy/plugins/bad"
manifest="$TMPDIR/home/.config/omarchy/plugins/bad/manifest.json"
printf '%s\n' '{\"id\":\"test.bad\"}' >"$manifest"

check_catalog() {
  local catalog_out
  catalog_out=$(HOME="$TMPDIR/home" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-plugin-catalog" 2>&1) ||
    fail "plugin catalog failed on $1 input" "$catalog_out"
  jq -se 'length == 1 and any(.[0][]; .id == "omarchy.bar")' <<<"$catalog_out" >/dev/null ||
    fail "expected one catalog containing the built-in bar with $1 input" "$catalog_out"
  pass "plugin catalog skips $1 manifests cleanly"
}
check_catalog malformed

status=0
output=$(run_enable omarchy.bar --section right 2>&1) || status=$?
(( status == 1 )) &&
  [[ $output == *"'omarchy.bar' is a bar"* && $output != *"jq:"* ]] ||
  fail "plugin enable lost the bar guard or leaked jq on a malformed manifest" "$output"
pass "plugin enable keeps the bar guard when another manifest is malformed"

catalog_calls="$TMPDIR/catalog-calls"
cat >"$TMPDIR/bin/omarchy-plugin-catalog" <<'SH'
#!/bin/bash
printf 'called\n' >>"$OMARCHY_TEST_CATALOG_CALLS"
exit 1
SH
chmod +x "$TMPDIR/bin/omarchy-plugin-catalog"

status=0
output=$(OMARCHY_TEST_CATALOG_CALLS="$catalog_calls" run_enable test.bad --section bogus 2>&1) || status=$?
rm -f "$TMPDIR/bin/omarchy-plugin-catalog"
(( status == 1 )) &&
  [[ $output == *"section must be"* && $output != *"jq:"* && ! -e $catalog_calls ]] ||
  fail "plugin enable consulted the catalog before rejecting an invalid section" "$output"
pass "plugin enable rejects invalid flags before reading the catalog"

chmod 000 "$manifest"
if [[ -r $manifest ]]; then
  skip "this account can still read a mode 000 manifest"
else
  check_catalog unreadable
fi
