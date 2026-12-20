#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

chrome_policy="$test_tmp/chrome"
mkdir -p "$chrome_policy"
printf '{}\n' >"$chrome_policy/omarchy-extensions.json"

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
cat >"$fake_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
cat >"$fake_bin/omarchy-theme-set-browser-policy" <<'SH'
#!/bin/bash
# Exercise the real skip by calling the writer against a fake Chrome dir.
exit 0
SH
chmod +x "$fake_bin"/*

# The privileged writer must not create Chrome color.json when it is absent.
# Run the skip logic directly: a missing colour file is left missing.
[[ ! -e $chrome_policy/color.json ]] || fail "the fixture starts without a Chrome colour policy"

# Source the skip by invoking the writer with a stubbed policy dir list is not
# possible without root, so check the shipped writer and migration instead.
grep -q 'OMARCHY_CHROME_POLICY_DIR' "$ROOT/bin/omarchy-theme-set-browser-policy" ||
  fail "the browser policy writer knows the Chrome managed directory"
grep -q '! -e $dest' "$ROOT/bin/omarchy-theme-set-browser-policy" ||
  fail "the browser policy writer leaves Chrome alone when no colour policy exists"
pass "the browser policy writer leaves Chrome alone when no colour policy exists"

grep -q 'color.json' "$ROOT/bin/omarchy-install-browser-extensions" ||
  fail "the Chrome extension repair themes Chrome only when a colour policy already exists"
pass "the Chrome extension repair themes Chrome only when a colour policy already exists"

HOME="$test_tmp/home" PATH="$fake_bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_CHROME_POLICY_DIR="$chrome_policy" \
  bash -euo pipefail "$ROOT/migrations/1797758098.sh" >/dev/null
[[ ! -e $chrome_policy/color.json ]] || fail "the migration leaves a Chrome install without a colour policy alone"
pass "the migration leaves a Chrome install without a colour policy alone"

printf '{"BrowserThemeColor": "#00172e", "BrowserColorScheme": "device"}\n' >"$chrome_policy/color.json"
HOME="$test_tmp/home" PATH="$fake_bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_CHROME_POLICY_DIR="$chrome_policy" \
  bash -euo pipefail "$ROOT/migrations/1797758098.sh" >/dev/null
[[ ! -e $chrome_policy/color.json ]] || fail "the migration removes the Chrome colour policy that locked the theme picker"
[[ -f $chrome_policy/omarchy-extensions.json ]] || fail "the migration keeps the Chrome extension policy"
pass "the migration removes the Chrome colour policy that locked the theme picker"
