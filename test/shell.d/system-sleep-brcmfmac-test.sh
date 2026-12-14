#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/run"
cat >"$test_tmp/bin/modprobe" <<'SH'
#!/bin/bash
echo "$*" >>"$MODPROBE_LOG"
[[ -z ${MODPROBE_FAIL:-} ]]
SH
cat >"$test_tmp/bin/loginctl" <<'SH'
#!/bin/bash
SH
chmod +x "$test_tmp/bin/modprobe" "$test_tmp/bin/loginctl"

sleep_hook() {
  PATH="$test_tmp/bin:$PATH" MODPROBE_LOG="$test_tmp/modprobe.log" \
    OMARCHY_BRCMFMAC_MODULE="$test_tmp/module" OMARCHY_BRCMFMAC_RUN="$test_tmp/run" \
    "$ROOT/bin/omarchy-system-sleep-brcmfmac" "$@"
}

: >"$test_tmp/modprobe.log"
sleep_hook pre && sleep_hook post || fail "a sleep with the driver not loaded succeeds"
[[ ! -s $test_tmp/modprobe.log ]] || fail "a driver that was not loaded is neither unloaded nor loaded back" "$(cat "$test_tmp/modprobe.log")"
pass "a driver unloaded on purpose stays out after the sleep"

mkdir "$test_tmp/module"
sleep_hook pre || fail "a loaded driver is unloaded before the sleep"
sleep_hook post
[[ $(cat "$test_tmp/modprobe.log") == $'-r brcmfmac_wcc brcmfmac\nbrcmfmac' ]] ||
  fail "a driver pre unloaded comes back after the sleep" "$(cat "$test_tmp/modprobe.log")"
pass "a loaded driver is unloaded for the sleep and loaded back after it"

: >"$test_tmp/modprobe.log"
if MODPROBE_FAIL=1 sleep_hook pre 2>/dev/null; then
  fail "a driver that cannot be unloaded cancels the sleep"
fi
sleep_hook post
[[ $(cat "$test_tmp/modprobe.log") == "-r brcmfmac_wcc brcmfmac" ]] ||
  fail "a sleep cancelled in pre loads nothing back" "$(cat "$test_tmp/modprobe.log")"
pass "a driver that cannot be unloaded cancels the sleep"
