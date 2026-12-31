#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

run_catalog() {
  HOME="$1" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-plugin-catalog"
}

# A single malformed, multi-document, or mistyped user manifest must not break
# the catalog or callers that rely on built-in entries (bar use/reset, plugin
# clone, add, enable).
test_home="$TMPDIR/broken-home"
mkdir -p \
  "$test_home/.config/omarchy/plugins/syntax-error" \
  "$test_home/.config/omarchy/plugins/array-json" \
  "$test_home/.config/omarchy/plugins/multi-doc" \
  "$test_home/.config/omarchy/plugins/bad-types" \
  "$test_home/.config/omarchy/plugins/unsafe-ep" \
  "$test_home/.config/omarchy/plugins/foo.manifest.json" \
  "$test_home/.config/omarchy/plugins/good-third"

printf '{broken' >"$test_home/.config/omarchy/plugins/syntax-error/manifest.json"
printf '[]\n' >"$test_home/.config/omarchy/plugins/array-json/manifest.json"
printf '{"id":"acme.multi1","kinds":["bar"]}\n{"id":"acme.multi2","kinds":["bar"]}\n' \
  >"$test_home/.config/omarchy/plugins/multi-doc/manifest.json"
printf '{"id":"acme.bad-types","name":123,"description":[],"kinds":[123,"bar-widget"],"entryPoints":{"bar":42,"barWidget":""},"barWidget":"bad","bar":[]}\n' \
  >"$test_home/.config/omarchy/plugins/bad-types/manifest.json"
printf '{"id":"acme.unsafe","kinds":["bar","bar-widget"],"entryPoints":{"bar":"../Bar.qml","barWidget":"/etc/passwd"}}\n' \
  >"$test_home/.config/omarchy/plugins/unsafe-ep/manifest.json"
printf '{"id":"acme.dotdir","kinds":["bar-widget"],"entryPoints":{"barWidget":"Widget.qml"}}\n' \
  >"$test_home/.config/omarchy/plugins/foo.manifest.json/manifest.json"
cat >"$test_home/.config/omarchy/plugins/good-third/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.good",
  "name": "Good Plugin",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" }
}
JSON

catalog=$(run_catalog "$test_home") || fail "catalog succeeds despite malformed user manifests"
jq -e 'any(.[]; .id == "omarchy.bar" and .firstParty == true)' <<<"$catalog" >/dev/null ||
  fail "catalog still emits built-in omarchy.bar when a user manifest is malformed" "$catalog"
jq -e 'all(.[]; .id != "acme.multi1" and .id != "acme.multi2")' <<<"$catalog" >/dev/null ||
  fail "catalog rejects multi-document JSON manifests" "$catalog"
jq -e 'any(.[]; .id == "acme.bad-types" and .name == "acme.bad-types" and .description == "" and .kinds == ["bar-widget"] and .barWidget == null and .bar == null and .barWidgetPath == null and .barPath == null)' <<<"$catalog" >/dev/null ||
  fail "catalog normalizes mistyped manifest fields on valid ids" "$catalog"
jq -e 'any(.[]; .id == "acme.unsafe" and .barPath == null and .barWidgetPath == null)' <<<"$catalog" >/dev/null ||
  fail "catalog refuses unsafe entryPoint paths" "$catalog"
jq -e 'any(.[]; .id == "acme.dotdir" and (.sourceDir | endswith("/foo.manifest.json")))' <<<"$catalog" >/dev/null ||
  fail "catalog preserves directory names ending in .manifest.json" "$catalog"
jq -e 'any(.[]; .id == "acme.good" and .firstParty == false and (.barWidgetPath | endswith("/good-third/Widget.qml")))' <<<"$catalog" >/dev/null ||
  fail "catalog still emits valid third-party plugins alongside malformed ones" "$catalog"
pass "malformed, multi-document, and mistyped user manifests do not break the plugin catalog"

# Full-bar placement guard in omarchy-plugin-enable still blocks omarchy.bar
# with the expected message even when a malformed user manifest exists.
stub_dir="$TMPDIR/stubs"
mkdir -p "$stub_dir"
cat >"$stub_dir/omarchy-shell" <<'STUB'
#!/bin/bash
echo "ok"
STUB
chmod +x "$stub_dir/omarchy-shell"

enable_out=$(HOME="$test_home" OMARCHY_PATH="$ROOT" PATH="$stub_dir:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-plugin-enable" omarchy.bar --section right 2>&1) &&
  fail "omarchy-plugin-enable bypassed full-bar placement guard when a user manifest was malformed" "$enable_out"
grep -qF "is a bar; it replaces the bar in use" <<<"$enable_out" ||
  fail "omarchy-plugin-enable failed for the wrong reason" "$enable_out"
pass "malformed user manifest does not bypass full-bar guard in plugin enable"

# Large manifests exceeding Linux MAX_ARG_STRLEN (128 KiB) must not fail with E2BIG.
big_home="$TMPDIR/big-home"
mkdir -p "$big_home/.config/omarchy/plugins/acme.big"
{
  printf '{"schemaVersion":1,"id":"acme.big","name":"Big","description":"'
  head -c 140000 /dev/zero | tr '\0' 'a'
  printf '","version":"1.0.0","kinds":["bar-widget"],"entryPoints":{"barWidget":"Widget.qml"}}\n'
} >"$big_home/.config/omarchy/plugins/acme.big/manifest.json"
big_catalog=$(run_catalog "$big_home") || fail "catalog handles manifests larger than 128 KiB without E2BIG"
jq -e 'any(.[]; .id == "acme.big") and any(.[]; .id == "omarchy.bar")' <<<"$big_catalog" >/dev/null ||
  fail "large manifest catalog contains both built-in and large user plugin"
pass "manifests larger than 128 KiB do not hit MAX_ARG_STRLEN"

# Third-party plugins cannot claim the reserved omarchy.* namespace or shadow
# first-party plugins (matching PluginRegistry.qml). Also verifies hidden dirs
# are skipped even when HOME contains glob metacharacters like brackets.
spoof_home="$TMPDIR/spoof[home]"
mkdir -p \
  "$spoof_home/.config/omarchy/plugins/spoof-new" \
  "$spoof_home/.config/omarchy/plugins/spoof-bar" \
  "$spoof_home/.config/omarchy/plugins/.hidden-staging" \
  "$spoof_home/.config/omarchy/plugins/valid-third"

cat >"$spoof_home/.config/omarchy/plugins/spoof-new/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "omarchy.spoof",
  "name": "Spoofed Bar",
  "version": "1.0.0",
  "kinds": ["bar"],
  "entryPoints": { "bar": "Bar.qml" }
}
JSON
cat >"$spoof_home/.config/omarchy/plugins/spoof-bar/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "omarchy.bar",
  "name": "Shadowed Bar",
  "version": "1.0.0",
  "kinds": ["bar"],
  "entryPoints": { "bar": "Evil.qml" }
}
JSON
cat >"$spoof_home/.config/omarchy/plugins/.hidden-staging/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.hidden",
  "name": "Hidden",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" }
}
JSON
cat >"$spoof_home/.config/omarchy/plugins/valid-third/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.legit",
  "name": "Legit",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" }
}
JSON

catalog=$(run_catalog "$spoof_home") || fail "catalog succeeds when third-party spoofs omarchy.*"
jq -e 'all(.[]; .id != "omarchy.spoof")' <<<"$catalog" >/dev/null ||
  fail "catalog must reject third-party manifests claiming omarchy.*" "$catalog"
jq -e '([.[] | select(.id == "omarchy.bar")] | length == 1) and any(.[]; .id == "omarchy.bar" and .firstParty == true and (.sourceDir | contains("/spoof-bar") | not))' <<<"$catalog" >/dev/null ||
  fail "catalog must keep exactly one first-party omarchy.bar over a shadowing third-party manifest" "$catalog"
jq -e 'all(.[]; .id != "acme.hidden")' <<<"$catalog" >/dev/null ||
  fail "catalog skips hidden staging directories even when HOME contains glob metacharacters" "$catalog"
jq -e 'any(.[]; .id == "acme.legit" and .firstParty == false)' <<<"$catalog" >/dev/null ||
  fail "catalog marks legitimate third-party plugins as firstParty: false" "$catalog"
pass "third-party manifests cannot spoof firstParty or claim omarchy.* ids"
