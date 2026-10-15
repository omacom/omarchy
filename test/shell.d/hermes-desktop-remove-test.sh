#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT
export OMARCHY_TEST_ROOT="$test_tmp"
export OMARCHY_PATH="$ROOT"
mkdir -p "$test_tmp/bin"

# Keep process inspection confined to the fixture's package and home.
python3 - "$ROOT/bin/omarchy-remove-ai-hermes" "$test_tmp" <<'PY'
from pathlib import Path
import sys
source, scratch = map(Path, sys.argv[1:])
(scratch / 'remover').write_text(source.read_text().replace('/opt/hermes-desktop', str(scratch / 'package')))
PY

cat >"$test_tmp/bin/gum" <<'SH'
#!/bin/bash
printf 'confirm\n' >>"$OMARCHY_TEST_ROOT/events"
# Accept only runtime removal. Retain user data at the second prompt.
[[ $* == *"Remove Desktop and the local Hermes runtime"* && ${OMARCHY_TEST_CONFIRM:-0} == 1 ]]
SH
cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$OMARCHY_TEST_ROOT/events"
SH
cat >"$test_tmp/bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf 'drop %s\n' "$*" >>"$OMARCHY_TEST_ROOT/events"
SH
chmod +x "$test_tmp/bin/"*

new_home() {
  test_home="$test_tmp/$1"
  mkdir -p "$test_home/.config/Hermes"
  printf 'connections\n' >"$test_home/.config/Hermes/settings"
  : >"$test_tmp/events"
}

remove_desktop() {
  HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
    bash "$test_tmp/remover" </dev/null >"$test_tmp/output" 2>&1
}

remove_tty() {
  HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
    script -qec "bash '$test_tmp/remover'" /dev/null </dev/null >"$test_tmp/output" 2>&1
}

new_home remote
remove_desktop || fail "desktop-only removal succeeds" "$(cat "$test_tmp/output")"
grep -qx 'drop hermes-desktop' "$test_tmp/events" || fail "desktop package is removed"
[[ -f $test_home/.config/Hermes/settings ]] || fail "connections are retained"
pass "desktop-only removal retains connections"

new_home existing-local
mkdir -p "$test_home/.hermes/hermes-agent" "$test_home/.config/systemd/user"
touch "$test_home/.hermes/hermes-agent/.hermes-bootstrap-complete"
printf 'local work\n' >"$test_home/.hermes/hermes-agent/work"
printf 'ExecStart=%s/.hermes/hermes-agent/venv/bin/hermes gateway\n' "$test_home" \
  >"$test_home/.config/systemd/user/hermes-gateway.service"

remove_desktop && fail "noninteractive removal must require runtime confirmation"
[[ ! -s $test_tmp/events ]] || fail "noninteractive refusal has no side effects"
status=0
remove_tty || status=$?
(( status == 130 )) || fail "declining runtime removal cancels"
[[ $(cat "$test_tmp/events") == confirm ]] || fail "declining does not stop services or drop packages"
[[ -f $test_home/.hermes/hermes-agent/work && -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "declining preserves the runtime and gateway"
pass "an independently installed local runtime requires explicit removal consent"

: >"$test_tmp/events"
OMARCHY_TEST_CONFIRM=1 remove_tty || fail "confirmed runtime removal succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/.hermes/hermes-agent && ! -e $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "confirmed removal removes the runtime and gateway"
grep -qx 'drop hermes-desktop' "$test_tmp/events" || fail "confirmed removal drops the package"
[[ -f $test_home/.config/Hermes/settings ]] || fail "declining data deletion retains connections"
pass "confirmed removal removes the local runtime and retains user data"
