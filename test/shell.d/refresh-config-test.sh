#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
omarchy_path="$tmpdir/omarchy"

mkdir -p "$home/.config/hypr" "$omarchy_path/config/hypr"

printf '#!/bin/bash\ntouch "$HOME/restarted"\n' >"$tmpdir/omarchy-restart-hyprsunset"
chmod +x "$tmpdir/omarchy-restart-hyprsunset"
refresh_hyprsunset() {
  HOME="$home" OMARCHY_PATH="$omarchy_path" PATH="$tmpdir:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-refresh-hyprsunset" >"$tmpdir/out" 2>"$tmpdir/err"
}
if refresh_hyprsunset; then
  fail "refresh-hyprsunset reports a missing default"
fi
[[ ! -e $home/restarted ]] || fail "refresh-hyprsunset leaves the running instance alone on failure"
pass "refresh-hyprsunset stops when its config cannot be refreshed"

current="$home/.config/hypr/hyprsunset.conf"
default="$omarchy_path/config/hypr/hyprsunset.conf"
echo "custom" >"$current"
echo "shipped" >"$default"
cat >"$tmpdir/cp" <<'EOF'
#!/bin/bash
[[ ${@: -2:1} == "$FAIL_SOURCE" ]] && exit 1
exec /usr/bin/cp "$@"
EOF
chmod +x "$tmpdir/cp"
for source in "$current" "$default"; do
  if FAIL_SOURCE="$source" refresh_hyprsunset; then
    fail "refresh-hyprsunset reports a failed copy of $source"
  fi
  [[ ! -e $home/restarted && $(cat "$current") == "custom" ]] ||
    fail "a failed copy leaves the config and running Hyprsunset alone"
done
refresh_hyprsunset && [[ -e $home/restarted ]] && cmp -s "$default" "$current" ||
  fail "refresh-hyprsunset restarts after a successful copy"
pass "refresh-hyprsunset requires both the backup and replacement to succeed"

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

printf '%s\n' '-- keep me' >"$home/.config/hypr/bindings.lua"
rm -f "$home/.config/hypr"/bindings.lua.bak.*

PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy" refresh config --help >"$tmpdir/expected-help" ||
  fail "omarchy refresh config --help exits 0"

check_invocation() {
  local expected=$1 status=0
  shift
  HOME="$home" OMARCHY_PATH="$omarchy_path" PATH="$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-refresh-config" "$@" >"$tmpdir/out" 2>"$tmpdir/err" || status=$?
  (( status == expected )) || fail "refresh-config exits $expected for $*" "status $status: $(cat "$tmpdir/err")"
  [[ $(cat "$home/.config/hypr/bindings.lua") == "-- keep me" ]] ||
    fail "refresh-config leaves user config untouched for $*"
  [[ -z $(find "$home/.config/hypr" -name 'bindings.lua.bak.*' -print -quit) ]] ||
    fail "refresh-config creates no backup for $*"

  if (( expected == 0 )); then
    cmp -s "$tmpdir/expected-help" "$tmpdir/out" ||
      fail "refresh-config prints router help for $*" "$(cat "$tmpdir/out")"
    [[ ! -s $tmpdir/err ]] || fail "refresh-config writes no stderr for $*" "$(cat "$tmpdir/err")"
  elif (( expected == 1 )); then
    [[ ! -s $tmpdir/out ]] || fail "refresh-config writes no stdout for $*" "$(cat "$tmpdir/out")"
    grep -Fq "Usage:" "$tmpdir/err" ||
      fail "refresh-config prints usage to stderr for $*" "$(cat "$tmpdir/err")"
  else
    [[ ! -s $tmpdir/out ]] || fail "refresh-config writes no stdout for $*" "$(cat "$tmpdir/out")"
    grep -Fqx "Usage: omarchy refresh config <config-path>" "$tmpdir/err" ||
      fail "refresh-config prints usage to stderr for $*" "$(cat "$tmpdir/err")"
  fi
}

check_invocation 0 --help
check_invocation 0 -h
check_invocation 0 hypr/bindings.lua --help
check_invocation 0 hypr/bindings.lua -h
pass "refresh-config prints help for -h and --help without modifying configs"

check_invocation 1
check_invocation 1 ""
check_invocation 2 hypr/bindings.lua extra-arg
check_invocation 2 hypr/bindings.lua -- --help
pass "refresh-config rejects missing and extra arguments without touching the target"
