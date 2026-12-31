#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

run_catalog() {
  HOME="$1" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-plugin-catalog"
}

test_home="$TMPDIR/broken-home"
plugins="$test_home/.config/omarchy/plugins"
mkdir -p "$plugins"/{syntax-error,array-json,multi-doc,bad-types,unsafe-ep,foo.manifest.json,good-third}

printf '{broken' >"$plugins/syntax-error/manifest.json"
printf '[]\n' >"$plugins/array-json/manifest.json"
printf '{"id":"acme.multi1","kinds":["bar"]}\n{"id":"acme.multi2","kinds":["bar"]}\n' \
  >"$plugins/multi-doc/manifest.json"
printf '{"id":"acme.bad-types","name":123,"description":[],"kinds":[123,"bar-widget"],"entryPoints":{"bar":42,"barWidget":""},"barWidget":"bad","bar":[]}\n' \
  >"$plugins/bad-types/manifest.json"
printf '{"id":"acme.unsafe","kinds":["bar","bar-widget"],"entryPoints":{"bar":"../Bar.qml","barWidget":"/etc/passwd"}}\n' \
  >"$plugins/unsafe-ep/manifest.json"
printf '{"id":"acme.dotdir","kinds":["bar-widget"],"entryPoints":{"barWidget":"Widget.qml"}}\n' \
  >"$plugins/foo.manifest.json/manifest.json"
cat >"$plugins/good-third/manifest.json" <<'JSON'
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

# Both the batch and the per-file retry must keep large entries off the command line.
big_home="$TMPDIR/big-home"
plugins="$big_home/.config/omarchy/plugins"
mkdir -p "$plugins/acme.big"
jq -n '{id: "acme.big", name: "Big", schemaVersion: 1, version: "1.0.0", description: ("a" * 140000),
  kinds: ["bar-widget"], entryPoints: {barWidget: "Widget.qml"}}' >"$plugins/acme.big/manifest.json"
for mode in batch retry; do
  if [[ $mode == "retry" ]]; then
    cp -r "$test_home/.config/omarchy/plugins/syntax-error" "$plugins/"
  fi
  run_catalog "$big_home" | jq -e 'any(.[]; .id == "acme.big" and (.description | length) == 140000) and any(.[]; .id == "omarchy.bar")' >/dev/null ||
    fail "catalog lost a large manifest or the built-in bar during $mode"
done
pass "catalog preserves manifests larger than 128 KiB during batch and retry"

spoof_home="$TMPDIR/spoof[home]"
plugins="$spoof_home/.config/omarchy/plugins"
write_bar() {
  mkdir -p "$plugins/$1"
  jq -n --arg id "$2" '{schemaVersion: 1, id: $id, name: $id, version: "1.0.0",
    kinds: ["bar"], entryPoints: {bar: "Bar.qml"}}' >"$plugins/$1/manifest.json"
}

write_bar spoof-new omarchy.spoof
write_bar spoof-bar omarchy.bar
write_bar .hidden-staging acme.hidden
write_bar valid-third acme.legit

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
