#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mkdir -p "$tmpdir/bin" "$tmpdir/home"

cat >"$tmpdir/bin/google-chrome-stable" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$LOOK_CHROME_ARGS"
exit 0
SH
cp "$tmpdir/bin/google-chrome-stable" "$tmpdir/bin/chromium"
chmod +x "$tmpdir/bin/google-chrome-stable" "$tmpdir/bin/chromium"

run_look_page() {
  local target=$1 args_file=$2 output

  if output=$(HOME="$tmpdir/home" LOOK_CHROME_ARGS="$args_file" PATH="$tmpdir/bin:/usr/bin:/bin" \
    "$ROOT/bin/omarchy-agent-look-page" "$target" --out "$tmpdir/out.png" 2>&1); then
    fail "look page should report a browser that cannot start" "$output"
  fi
  [[ $output == *"Chrome didn't start with its sandbox enabled"* ]] ||
    fail "look page explains that sandboxed Chrome failed to start" "$output"
  [[ $(wc -l <"$args_file") == 1 ]] ||
    fail "look page makes only one sandboxed Chrome launch attempt" "$(cat "$args_file")"
  ! grep -F -- '--no-sandbox' "$args_file" >/dev/null ||
    fail "look page never retries without the Chrome sandbox" "$(cat "$args_file")"
}

printf '<!doctype html><title>local fixture</title>\n' >"$tmpdir/page.html"
run_look_page "https://example.test/" "$tmpdir/url-args"
pass "look page keeps the browser sandbox for a remote URL"

run_look_page "$tmpdir/page.html" "$tmpdir/file-args"
pass "look page keeps the browser sandbox for a local HTML file"
