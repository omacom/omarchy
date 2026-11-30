#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"
export PATH="$mock_bin:$PATH" TEST_TMP="$test_tmp"

stub() { # <name> <body>
  printf '#!/bin/bash\n%s\n' "$2" >"$mock_bin/$1"
  chmod +x "$mock_bin/$1"
}

for browser in chromium google-chrome-stable brave; do
  stub "$browser" "echo \"\$0 \$*\" >\"\$TEST_TMP/started\""
done

stub omarchy-cmd-default-browser 'echo google-chrome.desktop'
"$ROOT/bin/omarchy-launch-browser-prewarm"
[[ $(cat "$test_tmp/started") == "$mock_bin/google-chrome-stable --no-startup-window --keep-alive-for-test" ]] ||
  fail "the default Chromium-based browser starts hidden and stays up" "$(cat "$test_tmp/started")"
rm "$test_tmp/started"

stub omarchy-cmd-default-browser 'echo firefox.desktop'
"$ROOT/bin/omarchy-launch-browser-prewarm"
[[ ! -e $test_tmp/started ]] || fail "a browser without a singleton socket is not kept running"
pass "only a Chromium-based default browser is kept running"

stub systemctl 'if [[ $2 == "show" ]]; then cat "$TEST_TMP/mainpid"; else echo "$*" >>"$TEST_TMP/systemctl"; fi'
stub hyprctl '[[ -e $TEST_TMP/clients ]] && cat "$TEST_TMP/clients"'

restart() { # <main-pid> <clients-json|->
  rm -f "$test_tmp/systemctl" "$test_tmp/clients"
  echo "$1" >"$test_tmp/mainpid"
  [[ $2 == "-" ]] || echo "$2" >"$test_tmp/clients"
  "$ROOT/bin/omarchy-restart-browser-prewarm"
}

restart 4242 '[{"pid": 1, "class": "Alacritty"}]'
[[ $(cat "$test_tmp/systemctl") == "--user restart omarchy-browser-prewarm.service" ]] ||
  fail "a hidden browser with no windows is restarted"
restart 0 '[]'
[[ -e $test_tmp/systemctl ]] || fail "a hidden browser that is not running is started"
pass "the hidden browser is restarted onto the current binary and default"

restart 4242 '[{"pid": 4242, "class": "chrome-app.hey.com__-Default"}]'
[[ ! -e $test_tmp/systemctl ]] || fail "a hidden browser showing a web app is left alone"
restart 4242 -
[[ ! -e $test_tmp/systemctl ]] || fail "a hidden browser whose windows can't be listed is left alone"
pass "a hidden browser with windows open is never restarted"
