#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin"
preview_file="$tmp/example.txt"
preview_file_with_space="$tmp/has space.txt"
preview_dir="$tmp/example-dir"
printf 'hello\n' >"$preview_file"
printf 'hello\n' >"$preview_file_with_space"
mkdir -p "$preview_dir"

cat >"$tmp/bin/setsid" <<'SH'
#!/bin/bash
printf '<%s>\n' "$@" >"$OMARCHY_PREVIEW_LOG"
SH
chmod +x "$tmp/bin/setsid"

for preview_path in "$preview_file" "$preview_file_with_space" "$preview_dir"; do
  OMARCHY_PREVIEW_LOG="$tmp/log" PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-preview" "$preview_path"
  expected=$(printf '<%s>\n' uwsm-app -- folio preview "$preview_path")
  [[ $(<"$tmp/log") == "$expected" ]] ||
    fail "preview launches Folio with one absolute path: $preview_path"
  pass "preview launches Folio with one absolute path: $preview_path"
done

printf 'hello\n' >"$tmp/-notes.txt"
(
  cd "$tmp"
  OMARCHY_PREVIEW_LOG="$tmp/log" PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-preview" -notes.txt
)
expected=$(printf '<%s>\n' uwsm-app -- folio preview "$tmp/-notes.txt")
[[ $(<"$tmp/log") == "$expected" ]] ||
  fail "preview resolves an option-shaped relative path before launching Folio"
pass "preview resolves an option-shaped relative path before launching Folio"

for help_flag in --help -h; do
  "$ROOT/bin/omarchy-preview" "$help_flag" >"$tmp/help"
  grep -q "Folio" "$tmp/help" || fail "preview help describes Folio"
done
pass "preview supports both help flags"

if "$ROOT/bin/omarchy-preview" 2>"$tmp/error"; then
  fail "preview rejects a missing argument"
fi
grep -q "Usage:" "$tmp/error" || fail "preview reports usage for a missing argument"
pass "preview rejects a missing argument"

if PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-preview" "$preview_file" "$tmp/other" 2>"$tmp/error"; then
  fail "preview rejects extra paths"
fi
grep -q "expected one path, got 2" "$tmp/error" ||
  fail "preview reports extra paths"
pass "preview rejects extra paths"

if "$ROOT/bin/omarchy-preview" "$tmp/missing" 2>"$tmp/error"; then
  fail "preview rejects missing paths"
fi
grep -q "not found: $tmp/missing" "$tmp/error" ||
  fail "preview reports missing path"
pass "preview rejects missing paths"
