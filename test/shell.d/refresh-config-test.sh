#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
omarchy_path="$tmpdir/omarchy"

mkdir -p "$home/.config/hypr" "$omarchy_path/config/hypr"

cat >"$omarchy_path/config/hypr/bindings.lua" <<'EOF'
-- refreshed from OMARCHY_PATH
EOF

cat >"$home/.config/hypr/bindings.lua" <<'EOF'
-- existing user config
EOF

HOME="$home" OMARCHY_PATH="$omarchy_path" "$ROOT/bin/omarchy-refresh-config" hypr/bindings.lua >/dev/null

cmp -s "$omarchy_path/config/hypr/bindings.lua" "$home/.config/hypr/bindings.lua" ||
  fail "refresh-config copies from OMARCHY_PATH/config"

backup=$(find "$home/.config/hypr" -name 'bindings.lua.bak.*' -print -quit)
[[ -n $backup ]] || fail "refresh-config backs up replaced user config"
grep -Fq -- '-- existing user config' "$backup" ||
  fail "refresh-config backup contains previous user config"

pass "refresh-config copies from OMARCHY_PATH/config and backs up existing files"

if HOME="$home" OMARCHY_PATH="$omarchy_path" "$ROOT/bin/omarchy-refresh-config" hypr/missing.lua >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "refresh-config rejects configs missing from OMARCHY_PATH/config"
fi

grep -Fq 'Not a shipped user config: hypr/missing.lua' "$tmpdir/err" ||
  fail "refresh-config reports missing shipped config"

pass "refresh-config validates against OMARCHY_PATH/config"

# Both sides of a traversal have to exist for the escape to be live: without a
# mirrored source the pre-existing "Not a shipped user config" check rejects it
# anyway, and the test passes with the guard deleted.
escape="$home/escape"
echo "do not touch" >"$escape"
echo "-- traversal source" >"$omarchy_path/escape"

refuses() {
  local config_file="$1"

  if HOME="$home" OMARCHY_PATH="$omarchy_path" "$ROOT/bin/omarchy-refresh-config" "$config_file" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "refresh-config rejects $config_file"
  fi

  grep -Fq "Invalid config path: $config_file" "$tmpdir/err" ||
    fail "refresh-config reports $config_file as an invalid config path" "$(cat "$tmpdir/err")"

  [[ $(cat "$escape") == "do not touch" ]] ||
    fail "refresh-config leaves files outside .config untouched: $config_file"
}

refuses ../escape
refuses hypr/../../escape
refuses ..
refuses hypr/..
refuses /etc/passwd

pass "refresh-config rejects paths escaping .config"

printf -- '-- keep me\n' >"$home/.config/hypr/bindings.lua"
rm -f "$home/.config/hypr"/bindings.lua.bak.*

status=0
HOME="$home" OMARCHY_PATH="$omarchy_path" "$ROOT/bin/omarchy-refresh-config" >"$tmpdir/out" 2>"$tmpdir/err" || status=$?
(( status == 1 )) || fail "refresh-config rejects missing argument with exit 1" "status $status: $(cat "$tmpdir/err")"
[[ ! -s $tmpdir/out ]] || fail "refresh-config writes nothing to stdout on missing argument" "$(cat "$tmpdir/out")"
grep -Fq "Usage:" "$tmpdir/err" ||
  fail "refresh-config prints usage to stderr on missing argument" "$(cat "$tmpdir/err")"
[[ $(cat "$home/.config/hypr/bindings.lua") == "-- keep me" ]] ||
  fail "refresh-config leaves target untouched on missing argument"
[[ -z $(find "$home/.config/hypr" -name 'bindings.lua.bak.*' -print -quit) ]] ||
  fail "refresh-config creates no backup on missing argument"

for extra in extra-arg --help; do
  status=0
  HOME="$home" OMARCHY_PATH="$omarchy_path" "$ROOT/bin/omarchy-refresh-config" hypr/bindings.lua "$extra" >"$tmpdir/out" 2>"$tmpdir/err" || status=$?
  (( status == 2 )) || fail "refresh-config rejects extra argument ($extra) with exit 2" "status $status: $(cat "$tmpdir/err")"
  [[ ! -s $tmpdir/out ]] || fail "refresh-config writes nothing to stdout on extra argument ($extra)" "$(cat "$tmpdir/out")"
  grep -Fqx "Usage: omarchy refresh config <config-path>" "$tmpdir/err" ||
    fail "refresh-config prints usage to stderr on extra argument ($extra)" "$(cat "$tmpdir/err")"
  [[ $(cat "$home/.config/hypr/bindings.lua") == "-- keep me" ]] ||
    fail "refresh-config leaves target untouched on extra argument ($extra)"
  [[ -z $(find "$home/.config/hypr" -name 'bindings.lua.bak.*' -print -quit) ]] ||
    fail "refresh-config creates no backup on extra argument ($extra)"
done

pass "refresh-config rejects extra arguments without touching the target"
