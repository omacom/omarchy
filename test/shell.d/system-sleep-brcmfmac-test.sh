#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/run" "$test_tmp/home/.config/omarchy"
cat >"$test_tmp/bin/modprobe" <<'SH'
#!/bin/bash
echo "$*" >>"$MODPROBE_LOG"
[[ -z ${MODPROBE_FAIL:-} ]]
SH
cat >"$test_tmp/bin/loginctl" <<'SH'
#!/bin/bash
[[ -z ${SEAT_USER:-} ]] || echo "1 $(id -u) $SEAT_USER seat0 tty2"
SH
# The hook deliberately reads the seat user's home, so give the test a
# private home instead of inheriting the real account's language.
cat >"$test_tmp/bin/getent" <<'SH'
#!/bin/bash
printf '%s:x:1000:1000::%s:/bin/bash\n' "$2" "$TEST_SEAT_HOME"
SH
# runuser needs root; the test runs the command as itself.
cat >"$test_tmp/bin/runuser" <<'SH'
#!/bin/bash
shift 3
exec "$@"
SH
cat >"$test_tmp/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s|%s|%s\n' "$2" "$3" "$OMARCHY_PATH" >>"$NOTIFY_LOG"
SH
chmod +x "$test_tmp/bin/modprobe" "$test_tmp/bin/loginctl" "$test_tmp/bin/getent" "$test_tmp/bin/runuser" "$test_tmp/bin/omarchy-notification-send"

sleep_hook() {
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" MODPROBE_LOG="$test_tmp/modprobe.log" NOTIFY_LOG="$test_tmp/notify.log" \
    TEST_SEAT_HOME="$test_tmp/home" OMARCHY_BRCMFMAC_MODULE="$test_tmp/module" OMARCHY_BRCMFMAC_RUN="$test_tmp/run" \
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

: >"$test_tmp/modprobe.log"
mkdir -p "$test_tmp/module/holders/brcmfmac_wcc" "$test_tmp/module/holders/brcmfmac_cyw"
if sleep_hook pre 2>/dev/null; then
  fail "a driver another module holds cancels the sleep"
fi
[[ ! -s $test_tmp/modprobe.log ]] || fail "a driver another module holds is left untouched" "$(cat "$test_tmp/modprobe.log")"
rm -rf "$test_tmp/module/holders"
pass "a driver another module holds cancels the sleep before anything is unloaded"

: >"$test_tmp/notify.log"
if SEAT_USER=$(id -un) MODPROBE_FAIL=1 sleep_hook pre 2>/dev/null; then
  fail "a driver that cannot be unloaded cancels the sleep"
fi
title=$(jq -r '."hibernate.wifiCancelledTitle"' "$ROOT/default/i18n/en/cli.json")
grep -q "^critical|$title|" "$test_tmp/notify.log" ||
  fail "the person at the seat is told, from the catalog" "$(cat "$test_tmp/notify.log")"
pass "the person at the seat is told why, from the catalog"

printf 'de\n' >"$test_tmp/home/.config/omarchy/language"
: >"$test_tmp/notify.log"
if SEAT_USER=$(id -un) MODPROBE_FAIL=1 sleep_hook pre 2>/dev/null; then
  fail "a driver that cannot be unloaded cancels the sleep"
fi
title=$(jq -r '."hibernate.wifiCancelledTitle"' "$ROOT/default/i18n/de/cli.json")
grep -q "^critical|$title|" "$test_tmp/notify.log" ||
  fail "the person at the seat is told in their chosen language" "$(cat "$test_tmp/notify.log")"
pass "the person at the seat is told in their chosen language"

: >"$test_tmp/notify.log"
SEAT_USER=$(id -un) MODPROBE_FAIL=1 env -u OMARCHY_PATH bash -c "$(declare -f sleep_hook); test_tmp='$test_tmp' ROOT='$ROOT' sleep_hook pre" 2>/dev/null || true
[[ $(cut -d'|' -f3 "$test_tmp/notify.log") == /usr/share/omarchy ]] ||
  fail "a system service's notice finds the catalogs without OMARCHY_PATH" "$(cat "$test_tmp/notify.log")"
pass "a system service's notice finds the catalogs without OMARCHY_PATH"
