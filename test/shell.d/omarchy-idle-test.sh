#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"
export OMARCHY_PATH="$ROOT"
test_home=$(mktemp -d)
trap 'rm -rf "$test_home"' EXIT
export HOME="$test_home"
mkdir -p "$test_home/.config/omarchy"
shell_config="$test_home/.config/omarchy/shell.json"

# A stored value has to read the way the idle service will act on it, so the
# cases below are IdleModel.secondsFromConfig's conversion rather than the shape
# of the file: Number() turns null, false and "" into 0, which is off, and only a
# value that is not a finite non-negative number falls back to the default.
read_with() {
  local stored="$1" expected_screensaver="$2" expected_lock="$3"

  if [[ $stored == "missing" ]]; then
    printf '{}' >"$shell_config"
  else
    printf '{"idle":{"screensaver":%s,"lock":%s}}' "$stored" "$stored" >"$shell_config"
  fi

  [[ $(omarchy-idle screensaver) == "$expected_screensaver" ]] ||
    fail "screensaver for $stored reads as $(omarchy-idle screensaver), not $expected_screensaver"
  [[ $(omarchy-idle lock) == "$expected_lock" ]] ||
    fail "lock for $stored reads as $(omarchy-idle lock), not $expected_lock"
}

read_with missing 150 300
read_with null off off
read_with false off off
read_with '""' off off
read_with 0 off off
read_with true 1 1
read_with 300 300 300
read_with 150.5 150 150
read_with -5 150 300
read_with '"abc"' 150 300
read_with '"600"' 600 600
pass "the reader answers with the value the idle service would use"

# A write goes through omarchy-shell-config, so it lands atomically and reloads
# the running shell instead of leaving the change for the next login.
printf '{"opacity":{"background":1},"idle":{"screensaver":150,"lock":300}}' >"$shell_config"
omarchy-idle lock 600
[[ $(jq -r '.idle.lock' "$shell_config") == 600 ]] || fail "omarchy idle lock 600 stores 600"
[[ $(jq -r '.idle.screensaver' "$shell_config") == 150 ]] || fail "omarchy idle lock keeps the screensaver timeout"
[[ $(jq -r '.opacity.background' "$shell_config") == 1 ]] || fail "omarchy idle lock keeps unrelated settings"

omarchy-idle screensaver off
[[ $(jq -r '.idle.screensaver' "$shell_config") == 0 ]] || fail "omarchy idle screensaver off stores 0, not a removal"
[[ $(omarchy-idle screensaver) == "off" ]] || fail "a stored 0 reads as off"
pass "setting a timeout stores it and keeps the rest of shell.json"

if omarchy-idle lock banana >/dev/null 2>&1; then
  fail "a timeout that is neither seconds nor off is rejected"
fi
[[ $(jq -r '.idle.lock' "$shell_config") == 600 ]] || fail "a rejected value leaves the stored timeout alone"
pass "a bad value is refused and changes nothing"

# Guards share a reader through GUARD_READERS, which runs it once per menu open
# instead of once per row; docs/menu.md requires the registration.
for reader in "omarchy-idle lock" "omarchy-idle screensaver"; do
  grep -F "\"$reader\"," "$ROOT/shell/plugins/menu/MenuModel.js" >/dev/null ||
    fail "$reader is missing from GUARD_READERS"
done
pass "both timeout readers are registered with the menu guard batch"
