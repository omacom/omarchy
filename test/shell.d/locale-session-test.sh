#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
eval_log="$tmpdir/eval.log"
mkdir -p "$stub_dir"

cat >"$stub_dir/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "$2" >>"$EVAL_LOG"
SH

cat >"$stub_dir/omarchy-restart-shell" <<'SH'
#!/bin/bash
:
SH
chmod +x "$stub_dir"/*

export HYPRLAND_INSTANCE_SIGNATURE=test
export OMARCHY_PATH="$ROOT"
export EVAL_LOG="$eval_log"
PATH="$stub_dir:$PATH"

source "$ROOT/bin/omarchy-locale-session"

run_env() {
  : >"$eval_log"
  apply_session_env "$@"
}

run_env 'LANG=en_US.UTF-8'
grep -Fx 'hl.env("LANG", "en_US.UTF-8", true)' "$eval_log" >/dev/null ||
  fail "a plain locale passes through unchanged" "$(cat "$eval_log")"
pass "a plain locale passes through unchanged"

run_env 'LC_TIME=a"b\c'
grep -Fx 'hl.env("LC_TIME", "a\"b\\c", true)' "$eval_log" >/dev/null ||
  fail "a quote and a backslash are escaped for Lua" "$(cat "$eval_log")"
pass "a quote and a backslash are escaped for Lua"

run_env "LC_ALL=\$(touch $tmpdir/pwned)"
grep -F '$(touch' "$eval_log" >/dev/null ||
  fail "a command substitution reaches hyprctl literally, not executed" "$(cat "$eval_log")"
[[ ! -e $tmpdir/pwned ]] ||
  fail "a command substitution in a locale value is not executed"
pass "a command substitution in a locale value is not executed"

run_env "LC_MONETARY=x\`touch $tmpdir/pwned2\`y"
grep -F '`touch' "$eval_log" >/dev/null ||
  fail "backticks reach hyprctl literally, not executed" "$(cat "$eval_log")"
[[ ! -e $tmpdir/pwned2 ]] ||
  fail "backticks in a locale value are not executed"
pass "backticks in a locale value are not executed"

unset HYPRLAND_INSTANCE_SIGNATURE
run_env 'LANG=en_US.UTF-8'
[[ ! -s $eval_log ]] ||
  fail "nothing is eval'd without a Hyprland session" "$(cat "$eval_log")"
pass "nothing is eval'd without a Hyprland session"
