#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

WORK_DIR=$(mktemp -d)
cleanup() {
  rm -rf "$WORK_DIR"
}
trap cleanup EXIT

assert_eq() {
  local actual="$1"
  local expected="$2"
  local description="$3"

  if [[ $actual != "$expected" ]]; then
    fail "$description" "$(printf 'expected: %s\nactual:   %s' "$expected" "$actual")"
  fi
  pass "$description"
}

# =============================================================================
# 1. default/lib/core.sh
# =============================================================================

if bash "$ROOT/default/lib/core.sh" >/dev/null 2>"$WORK_DIR/core-direct.err"; then
  fail "core.sh refuses direct execution"
fi
[[ $(<"$WORK_DIR/core-direct.err") == *"sourced library"* ]] ||
  fail "core.sh direct execution explains it must be sourced"
pass "core.sh refuses direct execution"

# Logging levels, stderr routing, prefix, and OMARCHY_DEBUG gating
(
  source "$ROOT/default/lib/core.sh"
  source "$ROOT/default/lib/core.sh" # idempotent re-source
  OMARCHY_LOG_PREFIX="test-tool"
  omarchy_log_info "hello info"
  omarchy_log_warn "hello warn"
  omarchy_log_error "hello error"
  OMARCHY_DEBUG=0 omarchy_log_debug "hidden debug"
  OMARCHY_DEBUG=1 omarchy_log_debug "visible debug"
) >"$WORK_DIR/log.out" 2>"$WORK_DIR/log.err"

assert_eq "$(<"$WORK_DIR/log.out")" "" "core.sh logging writes nothing to stdout"
expected_log=$'[test-tool] info: hello info\n[test-tool] warn: hello warn\n[test-tool] error: hello error\n[test-tool] debug: visible debug'
assert_eq "$(<"$WORK_DIR/log.err")" "$expected_log" "core.sh logging emits info/warn/error and honors OMARCHY_DEBUG=1"

# Safe trap chaining preserves existing handlers (including single quotes)
trap_log="$WORK_DIR/trap.log"
(
  trap - EXIT
  source "$ROOT/default/lib/core.sh"
  trap "printf \"first '%s'\\n\" ok >>\"$trap_log\"" EXIT
  omarchy_trap_add "printf 'second\n' >>\"$trap_log\"" EXIT
  omarchy_trap_add "printf 'third\n' >>\"$trap_log\"" EXIT
)
expected_traps=$'first \'ok\'\nsecond\nthird'
assert_eq "$(<"$trap_log")" "$expected_traps" "omarchy_trap_add chains EXIT traps in order without clobbering existing handlers"

# Multi-signal trap registration and invalid usage
(
  source "$ROOT/default/lib/core.sh"
  omarchy_trap_add "echo caught" INT TERM
  [[ $(trap -p INT) == *"echo caught"* && $(trap -p TERM) == *"echo caught"* ]]
) || fail "omarchy_trap_add registers traps across multiple signals"
pass "omarchy_trap_add registers traps across multiple signals"

if (source "$ROOT/default/lib/core.sh"; omarchy_trap_add "" EXIT 2>/dev/null); then
  fail "omarchy_trap_add rejects empty command"
fi
pass "omarchy_trap_add rejects empty command"

# omarchy_mktemp_dir: prefers validated 0700 XDG_RUNTIME_DIR and cleans up on EXIT
valid_runtime="$WORK_DIR/runtime-700"
mkdir -p "$valid_runtime"
chmod 700 "$valid_runtime"
mktemp_marker="$WORK_DIR/mktemp-path"
existing_trap_marker="$WORK_DIR/mktemp-existing-trap"

(
  trap - EXIT
  export XDG_RUNTIME_DIR="$valid_runtime"
  source "$ROOT/default/lib/core.sh"
  trap "echo kept >\"$existing_trap_marker\"" EXIT
  omarchy_mktemp_dir "unit" work_dir
  [[ -d $work_dir && $work_dir == "$valid_runtime/unit."* ]] || exit 1
  [[ $(stat -c '%a' -- "$work_dir") == "700" ]] || exit 1
  printf '%s' "$work_dir" >"$mktemp_marker"
  touch "$work_dir/sentinel"
) || fail "omarchy_mktemp_dir creates a 0700 directory inside validated XDG_RUNTIME_DIR"

created_dir=$(<"$mktemp_marker")
[[ ! -e $created_dir ]] || fail "omarchy_mktemp_dir removes its directory on EXIT"
assert_eq "$(<"$existing_trap_marker")" "kept" "omarchy_mktemp_dir preserves existing EXIT traps"
pass "omarchy_mktemp_dir prefers validated 0700 XDG_RUNTIME_DIR and cleans up on EXIT"

# omarchy_mktemp_dir: falls back to TMPDIR when XDG_RUNTIME_DIR is not 0700 or is a symlink
bad_runtime="$WORK_DIR/runtime-755"
mkdir -p "$bad_runtime"
chmod 755 "$bad_runtime"
fallback_base="$WORK_DIR/fallback-tmp"
mkdir -p "$fallback_base"

(
  trap - EXIT
  export XDG_RUNTIME_DIR="$bad_runtime"
  export TMPDIR="$fallback_base"
  source "$ROOT/default/lib/core.sh"
  omarchy_mktemp_dir "fb" fb_dir
  [[ -d $fb_dir && $fb_dir == "$fallback_base/fb."* ]] || exit 1
  printf '%s' "$fb_dir" >"$mktemp_marker"
) || fail "omarchy_mktemp_dir falls back to TMPDIR when XDG_RUNTIME_DIR is not mode 0700"
[[ ! -e $(<"$mktemp_marker") ]] || fail "omarchy_mktemp_dir fallback directory is cleaned up on EXIT"
pass "omarchy_mktemp_dir rejects non-0700 XDG_RUNTIME_DIR and falls back to TMPDIR"

link_runtime="$WORK_DIR/runtime-link"
ln -s "$valid_runtime" "$link_runtime"
(
  trap - EXIT
  export XDG_RUNTIME_DIR="$link_runtime"
  export TMPDIR="$fallback_base"
  source "$ROOT/default/lib/core.sh"
  omarchy_mktemp_dir "sym" sym_dir || exit 1
  [[ -d $sym_dir && $sym_dir == "$fallback_base/sym."* ]] || exit 1
) || fail "omarchy_mktemp_dir rejects symlink XDG_RUNTIME_DIR and falls back to TMPDIR"
pass "omarchy_mktemp_dir rejects symlink XDG_RUNTIME_DIR and falls back to TMPDIR"

# Regression: nameref output variable names like 'dir', 'prefix', 'out_var' must not collide with internal locals
(
  trap - EXIT
  export XDG_RUNTIME_DIR="$valid_runtime"
  source "$ROOT/default/lib/core.sh"
  omarchy_mktemp_dir "job" dir || exit 1
  [[ -n ${dir:-} && -d $dir && $dir == "$valid_runtime/job."* ]] || exit 1
  omarchy_mktemp_dir "job2" prefix || exit 1
  [[ -n ${prefix:-} && -d $prefix && $prefix == "$valid_runtime/job2."* ]] || exit 1
) || fail "omarchy_mktemp_dir populates caller variables named 'dir' or 'prefix' without nameref shadowing"
pass "omarchy_mktemp_dir populates caller variables named 'dir' or 'prefix' without nameref shadowing"

# =============================================================================
# 2. default/lib/i18n.sh
# =============================================================================

if bash "$ROOT/default/lib/i18n.sh" >/dev/null 2>"$WORK_DIR/i18n-direct.err"; then
  fail "i18n.sh refuses direct execution"
fi
[[ $(<"$WORK_DIR/i18n-direct.err") == *"sourced library"* ]] ||
  fail "i18n.sh direct execution explains it must be sourced"
pass "i18n.sh refuses direct execution"

# Build a synthetic i18n root to test caching, fallback, plurals, numbers, and named placeholders
i18n_root="$WORK_DIR/i18n-root"
mkdir -p "$i18n_root/default/i18n/en" "$i18n_root/default/i18n/ru" "$i18n_root/default/i18n/fa"
cp "$ROOT/default/i18n/plural.jq" "$ROOT/default/i18n/locales.json" "$i18n_root/default/i18n/"

cat >"$i18n_root/default/i18n/en/cli.json" <<'JSON'
{
  "greeting": "Hello %1 from %2",
  "named.greeting": "Hello {user}, level {level}",
  "english.only": "English fallback %1",
  "empty.in.ru": "Fallback when empty",
  "files.count": {
    "one": "%1 file",
    "other": "%1 files"
  },
  "power.rate": "%1 W"
}
JSON

cat >"$i18n_root/default/i18n/ru/cli.json" <<'JSON'
{
  "greeting": "Привет %1 из %2",
  "empty.in.ru": "",
  "files.count": {
    "one": "%1 файл",
    "few": "%1 файла",
    "many": "%1 файлов",
    "other": "%1 файла"
  },
  "power.rate": "%1 Вт"
}
JSON

printf '{}\n' >"$i18n_root/default/i18n/fa/cli.json"

lang_file="$WORK_DIR/lang"
echo "ru" >"$lang_file"

# Caching test: load once, then remove jq from PATH and verify all lookups stay pure Bash
(
  export OMARCHY_PATH="$i18n_root"
  export OMARCHY_LANGUAGE_FILE="$lang_file"
  source "$ROOT/default/lib/i18n.sh"
  omarchy_i18n_load

  # Empty PATH proves zero external commands (including jq) are spawned on lookup.
  PATH=""

  omarchy_i18n -v out greeting "Ada" "Omarchy"
  [[ $out == "Привет Ada из Omarchy" ]] || exit 11

  # Non-recursive sentinel substitution and literal & preservation
  omarchy_i18n -v out greeting "%2" "R&D"
  [[ $out == "Привет %2 из R&D" ]] || exit 12

  # English fallback for missing and empty entries
  omarchy_i18n -v out english.only "42"
  [[ $out == "English fallback 42" ]] || exit 13
  omarchy_i18n -v out empty.in.ru
  [[ $out == "Fallback when empty" ]] || exit 14

  # Unknown key passes through
  omarchy_i18n -v out unknown.key
  [[ $out == "unknown.key" ]] || exit 15

  # Russian plural rules and default .other without --count
  omarchy_i18n -v p21 --count 21 files.count 21
  omarchy_i18n -v p22 --count 22 files.count 22
  omarchy_i18n -v p25 --count 25 files.count 25
  omarchy_i18n -v pdef files.count 5
  [[ "$p21 / $p22 / $p25 / $pdef" == "21 файл / 22 файла / 25 файлов / 5 файла" ]] || exit 16

  # Number localization (Russian decimal comma) and non-number passthrough
  omarchy_i18n -v out power.rate 13.1
  [[ $out == "13,1 Вт" ]] || exit 17
  omarchy_i18n -v out power.rate 10.0.0.1
  [[ $out == "10.0.0.1 Вт" ]] || exit 18
  omarchy_i18n -v out --number 13.1
  [[ $out == "13,1" ]] || exit 19

  # Named k=v placeholders with localized numbers and sentinel safety
  omarchy_i18n -v out named.greeting user="{level}" level=2.5
  [[ $out == "Hello {level}, level 2,5" ]] || exit 20

  # Dash-prefixed arguments stay literal
  omarchy_i18n -v out power.rate --foo
  [[ $out == "--foo Вт" ]] || exit 21

  # Regression: nameref output variable names like 'string', 'key', 'count' must not shadow caller variables
  omarchy_i18n -v string greeting "Ada" "Omarchy"
  [[ ${string:-} == "Привет Ada из Omarchy" ]] || exit 22
  omarchy_i18n -v key empty.in.ru
  [[ ${key:-} == "Fallback when empty" ]] || exit 23
  omarchy_i18n -v count --count 21 files.count 21
  [[ ${count:-} == "21 файл" ]] || exit 24
) || fail "i18n.sh serves cached lookups, fallbacks, plurals, numbers, and placeholders with zero external forks"
pass "i18n.sh serves cached lookups, fallbacks, plurals, numbers, and placeholders with zero external forks"

# Persian digits + English plural fallback + invalid args rejection
echo "fa" >"$lang_file"
(
  export OMARCHY_PATH="$i18n_root"
  export OMARCHY_LANGUAGE_FILE="$lang_file"
  source "$ROOT/default/lib/i18n.sh"

  # Auto-load on first call (without explicit omarchy_i18n_load)
  out=$(omarchy_i18n --count 2 files.count 13.5)
  [[ $out == "۱۳٫۵ files" ]] || exit 31
  out=$(omarchy_i18n --number 13.5)
  [[ $out == "۱۳٫۵" ]] || exit 32

  # Regression: Persian digit localization must work under LC_ALL=C (byte-oriented locale)
  out=$(LC_ALL=C omarchy_i18n --number 13.5)
  [[ $out == "۱۳٫۵" ]] || exit 35
  out=$(LC_ALL=C omarchy_i18n --count 2 files.count 9876543210.5)
  [[ $out == "۹۸۷۶۵۴۳۲۱۰٫۵ files" ]] || exit 36

  if omarchy_i18n --count many files.count 2>/dev/null; then
    exit 33
  fi
  if omarchy_i18n --number notanumber 2>/dev/null; then
    exit 34
  fi
) || fail "i18n.sh auto-loads, localizes non-Latin digits (including under LC_ALL=C), and rejects invalid --count/--number"
pass "i18n.sh auto-loads, localizes non-Latin digits (including under LC_ALL=C), and rejects invalid --count/--number"

# Parity with bin/omarchy-i18n across real shipped catalogs
for lang in en da ru fa; do
  echo "$lang" >"$lang_file"
  (
    export OMARCHY_PATH="$ROOT"
    export OMARCHY_LANGUAGE_FILE="$lang_file"
    source "$ROOT/default/lib/i18n.sh"
    omarchy_i18n_load || exit 1

    # Explicitly exit on mismatch because `( ... ) || fail` disables errexit inside the subshell.
    check_parity() {
      local lib_out bin_out
      lib_out=$(omarchy_i18n "$@") || exit 1
      bin_out=$("$ROOT/bin/omarchy-i18n" "$@") || exit 1
      if [[ $lib_out != "$bin_out" ]]; then
        printf 'parity mismatch (%s): args=[%s]\n  lib: %s\n  bin: %s\n' "$lang" "$*" "$lib_out" "$bin_out" >&2
        exit 1
      fi
    }

    check_parity language.changed "Dansk"
    check_parity language.changed "Research & Development"
    check_parity battery.lowBody 12
    check_parity about.updatedAt "%2" "13.5"
    check_parity --count 1 about.days 1
    check_parity --count 3 about.days 3
    check_parity --count 21 about.days 21
    check_parity about.days 5
    check_parity --number 13.5
    check_parity missing.key
  ) || fail "i18n.sh matches bin/omarchy-i18n for locale $lang"
done
pass "i18n.sh has 100% parity with bin/omarchy-i18n across en, da, ru, and fa"

# Regression: _omarchy_i18n_plural_category must exit 0 under set -euo pipefail
# when count=0, 10, or 100 (where n, n%10, or n%100 evaluates to 0).
echo "en" >"$lang_file"
bash -euo pipefail -c '
  export OMARCHY_PATH="$1"
  export OMARCHY_LANGUAGE_FILE="$2"
  source "$1/default/lib/i18n.sh"
  omarchy_i18n_load
  out0=$(omarchy_i18n --count 0 about.days 0)
  out10=$(omarchy_i18n --count 10 about.days 10)
  out100=$(omarchy_i18n --count 100 about.days 100)
  omarchy_i18n -v v0 --count 0 about.days 0
  omarchy_i18n -v v10 --count 10 about.days 10
  omarchy_i18n -v v100 --count 100 about.days 100
  [[ $out0 == "$v0" && $out10 == "$v10" && $out100 == "$v100" && -n $out0 && -n $out10 && -n $out100 ]]
' _ "$ROOT" "$lang_file" || fail "omarchy_i18n --count 0/10/100 exits 0 under set -euo pipefail"
pass "omarchy_i18n --count 0/10/100 exits 0 under set -euo pipefail"

# =============================================================================
# 3. bin/omarchy single-file vs batch metadata parser parity
# =============================================================================

router_dir="$WORK_DIR/router-bin"
mkdir -p "$router_dir"
ln -s "$ROOT/bin/omarchy" "$router_dir/omarchy"

cat >"$router_dir/omarchy-alpha-beta" <<'EOF'
#!/bin/bash

# omarchy:summary=Standard command with aliases and sudo
# omarchy:args=<target> [--force]
# omarchy:examples=omarchy alpha beta foo | omarchy alpha beta bar --force
# omarchy:aliases=omarchy ab | omarchy	alpha-short
# omarchy:requires-sudo=true
echo "alpha-beta"
EOF

cat >"$router_dir/omarchy-menu-moved" <<'EOF'
#!/bin/bash

# omarchy:group=moved
# omarchy:name=
# omarchy:summary=Root command moved via metadata
# omarchy:subcommand=list — List items
# omarchy:subcommand=add <name> — Add an item
echo "menu-moved"
EOF

printf '#!/bin/bash\r\n\r\n# Plain fallback summary\twith tab\r\necho fallback\r\n' >"$router_dir/omarchy-plain-fallback"

cat >"$router_dir/omarchy-hidden-tool" <<'EOF'
#!/bin/bash

# omarchy:summary=Hidden internal helper
# omarchy:hidden=true
echo "hidden-tool"
EOF

chmod +x "$router_dir"/omarchy-*

batch_json=$(OMARCHY_SYSTEM_BIN_DIR="" "$router_dir/omarchy" commands --all --json)

for route in "alpha beta" "moved" "plain fallback" "hidden tool"; do
  read -r -a route_words <<<"$route"
  single_json=$(OMARCHY_SYSTEM_BIN_DIR="" "$router_dir/omarchy" "${route_words[@]}" --help --json)
  single_record=$(jq -S '.command' <<<"$single_json")
  batch_record=$(jq -S --arg r "omarchy $route" '.commands[] | select(.route == $r)' <<<"$batch_json")
  assert_eq "$single_record" "$batch_record" "bin/omarchy single-file and batch parsers produce identical metadata for 'omarchy $route'"
done

# Verify omarchy commands --check catches missing summary, invalid boolean, invalid subcommand, and collision
check_dir="$WORK_DIR/router-check"
mkdir -p "$check_dir"
ln -s "$ROOT/bin/omarchy" "$check_dir/omarchy"

cat >"$check_dir/omarchy-bad-meta" <<'EOF'
#!/bin/bash
# omarchy:hidden=false
# omarchy:requires-sudo=no
# omarchy:subcommand=missing-em-dash
echo bad
EOF
chmod +x "$check_dir/omarchy-bad-meta"

if OMARCHY_SYSTEM_BIN_DIR="" "$check_dir/omarchy" commands --check >"$WORK_DIR/check.out" 2>"$WORK_DIR/check.err"; then
  fail "omarchy commands --check rejects invalid metadata"
fi
check_err=$(<"$WORK_DIR/check.err")
[[ $check_err == *"Missing metadata summary: omarchy-bad-meta"* &&
   $check_err == *"hidden must be omitted or true"* &&
   $check_err == *"requires-sudo must be omitted or true"* &&
   $check_err == *"subcommand must be '<args> — <summary>'"* ]] ||
  fail "omarchy commands --check reports all metadata violations" "$check_err"
pass "omarchy commands --check reports missing summary, invalid booleans, and invalid subcommand"
