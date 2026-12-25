#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"
export HOME="$test_tmp/home"
export PATH="$mock_bin:$PATH"
log="$test_tmp/dispatches"

# Windows of the given class are open; every dispatch is logged.
cat >"$mock_bin/hyprctl" <<SH
#!/bin/bash
case \$1 in
  clients) echo "[{\"address\":\"0xf1\",\"class\":\"\${FAKE_CLASS:-firefox}\",\"pid\":\$\$}]" ;;
  dispatch) echo "\$2" >>"$log" ;;
esac
SH
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/pgrep"
chmod +x "$mock_bin"/*

profile="$HOME/.mozilla/firefox/abc.default"
mkdir -p "$profile"
printf '[Profile0]\nPath=abc.default\n' >"$HOME/.mozilla/firefox/profiles.ini"

# The default confirmation would stall the exit, so Firefox is left alone.
: >"$log"
bash "$ROOT/bin/omarchy-session-firefox-quit"
if [[ ! -s $log ]]; then
  pass "Firefox is left alone while Ctrl+Q asks for confirmation"
else
  fail "Firefox is left alone while Ctrl+Q asks for confirmation" "dispatched: $(cat "$log")"
fi

echo 'user_pref("browser.warnOnQuitShortcut", false);' >"$profile/prefs.js"
: >"$log"
bash "$ROOT/bin/omarchy-session-firefox-quit"
if grep -q 'key = "q".*address:0xf1' "$log" && grep -q 'mods = "CTRL"' "$log"; then
  pass "Ctrl+Q goes to a Firefox window once the confirmation is off"
else
  fail "Ctrl+Q goes to a Firefox window once the confirmation is off" "dispatched: $(cat "$log")"
fi

: >"$log"
FAKE_CLASS=kitty bash "$ROOT/bin/omarchy-session-firefox-quit"
if [[ ! -s $log ]]; then
  pass "nothing is sent when Firefox has no window"
else
  fail "nothing is sent when Firefox has no window" "dispatched: $(cat "$log")"
fi
