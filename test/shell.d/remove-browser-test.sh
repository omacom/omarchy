#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin"
export TEST_LOG="$tmp_dir/log"
export TEST_DEFAULT="$tmp_dir/default-browser"
export PATH="$tmp_dir/bin:$PATH"

# The package step succeeds or fails as TEST_DROP_STATUS says, standing in for
# a sudo prompt the user cancelled. A removal that goes through takes the
# browser out of the default lookup, as the real lookup only names installed
# browsers.
cat >"$tmp_dir/bin/omarchy-pkg-drop" <<'SCRIPT'
#!/bin/bash
printf 'drop:%s\n' "$*" >>"$TEST_LOG"
if (( ${TEST_DROP_STATUS:-0} == 0 )); then
  : >"$TEST_DEFAULT"
fi
exit "${TEST_DROP_STATUS:-0}"
SCRIPT

cat >"$tmp_dir/bin/omarchy-cmd-default-browser" <<'SCRIPT'
#!/bin/bash
[[ -s $TEST_DEFAULT ]] && cat "$TEST_DEFAULT"
SCRIPT

cat >"$tmp_dir/bin/omarchy-cmd-present" <<'SCRIPT'
#!/bin/bash
[[ $1 == "chromium" ]]
SCRIPT

cat >"$tmp_dir/bin/xdg-settings" <<'SCRIPT'
#!/bin/bash
printf 'xdg-settings:%s\n' "$*" >>"$TEST_LOG"
SCRIPT

# Policies live in /etc: log instead of touching the machine running the test.
cat >"$tmp_dir/bin/sudo" <<'SCRIPT'
#!/bin/bash
printf 'sudo:%s\n' "$*" >>"$TEST_LOG"
SCRIPT

chmod +x "$tmp_dir/bin/"*

reset_home() {
  rm -rf "$tmp_dir/home" "$TEST_LOG"
  mkdir -p "$tmp_dir/home/.config"
  export HOME="$tmp_dir/home"
  touch "$TEST_LOG" "$HOME/.config/chrome-flags.conf"
  printf 'google-chrome.desktop\n' >"$TEST_DEFAULT"
}

reset_home
status=0
TEST_DROP_STATUS=1 "$ROOT/bin/omarchy-remove-browser" chrome >/dev/null 2>&1 || status=$?
if grep -q '^xdg-settings:' "$TEST_LOG"; then
  fail "a failed Chrome removal still changes the default browser" "$(<"$TEST_LOG")"
fi
[[ -f $HOME/.config/chrome-flags.conf ]] || fail "a failed Chrome removal still deletes its flags"
if grep -q '^sudo:rm' "$TEST_LOG"; then
  fail "a failed Chrome removal still deletes its policies" "$(<"$TEST_LOG")"
fi
(( status != 0 )) || fail "a failed Chrome removal reports success"
pass "a failed Chrome removal leaves the default browser, flags and policies alone"

# Moving the fallback after the removal must still catch the browser that was
# the default, though the lookup no longer names it once it is gone.
reset_home
"$ROOT/bin/omarchy-remove-browser" chrome >/dev/null
grep -qx 'xdg-settings:set default-web-browser chromium.desktop' "$TEST_LOG" || fail "removing the default Chrome hands links to Chromium" "$(<"$TEST_LOG")"
[[ ! -e $HOME/.config/chrome-flags.conf ]] || fail "removing Chrome deletes its flags"
pass "removing the default Chrome hands links to Chromium and deletes its flags"
