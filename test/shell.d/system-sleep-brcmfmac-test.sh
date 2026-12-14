#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/run"
# Unloading removes the vendor module and the core, unless MODPROBE_FAIL refuses it, MODPROBE_PARTIAL removes the
# vendor module and then stops at the core, or MODPROBE_KEEP has a remove rule report success without doing it.
# Loading the core alone leaves the chip unbound when the vendor module is gone; MODPROBE_LOAD_FAIL refuses it.
cat >"$test_tmp/bin/modprobe" <<'SH'
#!/bin/bash
echo "$*" >>"$MODPROBE_LOG"
if [[ $1 == -r ]]; then
  [[ -z ${MODPROBE_FAIL:-} ]] || exit 1
  [[ -z ${MODPROBE_PARTIAL:-} ]] || { rmdir "$WCC"; rm -rf "$CHIP/driver" "$CHIP/net"; exit 1; }
  [[ -n ${MODPROBE_KEEP:-} ]] || { rmdir "$WCC" "$MODULE"; rm -rf "$CHIP/driver" "$CHIP/net"; }
  exit 0
fi
[[ -z ${MODPROBE_LOAD_FAIL:-} ]] || exit 1
if [[ $1 == brcmfmac_wcc ]]; then mkdir -p "$MODULE" "$WCC"
elif [[ ! -d $MODULE ]]; then mkdir -p "$MODULE" "$WCC"; touch "$CHIP/driver"; [[ -n ${FIRMWARE_FAILS:-} ]] || mkdir -p "$CHIP/net/wlan0"; fi
SH
cat >"$test_tmp/bin/loginctl" <<'SH'
#!/bin/bash
[[ -z ${SEAT_USER:-} ]] || echo "1 $(id -u) $SEAT_USER seat0 tty2"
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
chmod +x "$test_tmp/bin/modprobe" "$test_tmp/bin/loginctl" "$test_tmp/bin/runuser" "$test_tmp/bin/omarchy-notification-send"

# The kernel binds a chip written to drivers_probe while the hook waits, unless PROBE_FAILS has the probe fail.
cat >"$test_tmp/bin/sleep" <<'SH'
#!/bin/bash
# FIRMWARE_FAILS has the chip bind without its firmware ever bringing up an interface.
[[ -z ${PROBE_FAILS:-}${FIRMWARE_FAILS:-} ]] || exit 0
! grep -qx 0000:03:00.0 "$PROBED" 2>/dev/null || { touch "$CHIP/driver"; mkdir -p "$CHIP/net/wlan0"; }
SH
chmod +x "$test_tmp/bin/sleep"

# One BCM43602, bound while its driver is loaded; probing it again binds it.
mkdir -p "$test_tmp/pci/0000:03:00.0"
echo 0x14e4 >"$test_tmp/pci/0000:03:00.0/vendor"
echo 0x43ba >"$test_tmp/pci/0000:03:00.0/device"

sleep_hook() {
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" MODPROBE_LOG="$test_tmp/modprobe.log" NOTIFY_LOG="$test_tmp/notify.log" MODULE="$test_tmp/module" \
    WCC="$test_tmp/wcc" CHIP="$test_tmp/pci/0000:03:00.0" OMARCHY_BRCMFMAC_WCC_MODULE="$test_tmp/wcc" PROBED="$test_tmp/drivers_probe" \
    OMARCHY_BRCMFMAC_PCI="$test_tmp/pci" OMARCHY_BRCMFMAC_PCI_PROBE="$test_tmp/drivers_probe" \
    OMARCHY_BRCMFMAC_MODULE="$test_tmp/module" OMARCHY_BRCMFMAC_RUN="${OMARCHY_BRCMFMAC_RUN_OVERRIDE:-$test_tmp/run}" \
    "$ROOT/bin/omarchy-system-sleep-brcmfmac" "$@"
}

: >"$test_tmp/modprobe.log"
sleep_hook pre && sleep_hook post || fail "a sleep with the driver not loaded succeeds"
[[ ! -s $test_tmp/modprobe.log ]] || fail "a driver that was not loaded is neither unloaded nor loaded back" "$(cat "$test_tmp/modprobe.log")"
pass "a driver unloaded on purpose stays out after the sleep"

chip="$test_tmp/pci/0000:03:00.0"
loaded() { [[ -d $test_tmp/module && -d $test_tmp/wcc && -e $chip/driver && -d $chip/net/wlan0 ]]; }
mkdir -p "$test_tmp/module" "$test_tmp/wcc" "$chip/net/wlan0"; touch "$chip/driver"
sleep_hook pre || fail "a loaded driver is unloaded before the sleep"
[[ ! -d $test_tmp/module && ! -d $test_tmp/wcc ]] || fail "a loaded driver is gone for the sleep"
sleep_hook post
loaded || fail "a driver pre unloaded comes back after the sleep" "$(cat "$test_tmp/modprobe.log")"
pass "a loaded driver is unloaded for the sleep and loaded back after it"

: >"$test_tmp/modprobe.log"
if MODPROBE_FAIL=1 sleep_hook pre 2>/dev/null; then
  fail "a driver that cannot be unloaded cancels the sleep"
fi
loaded && [[ ! -e $test_tmp/run/brcmfmac.unloaded ]] || fail "a refused unload leaves the driver as it was"
pass "a driver that cannot be unloaded cancels the sleep"

: >"$test_tmp/modprobe.log"; : >"$test_tmp/drivers_probe"
if MODPROBE_PARTIAL=1 sleep_hook pre 2>/dev/null; then
  fail "an unload that stops at the core cancels the sleep"
fi
[[ -d $test_tmp/wcc && -e $chip/driver && $(cat "$test_tmp/drivers_probe") == 0000:03:00.0 && ! -e $test_tmp/run/brcmfmac.unloaded ]] ||
  fail "an unload that stops at the core gets the vendor module back and the chip probed again" "$(cat "$test_tmp/modprobe.log")"
pass "an unload that stops at the core cancels the sleep and gets the chip its driver back"

: >"$test_tmp/modprobe.log"
if MODPROBE_PARTIAL=1 MODPROBE_LOAD_FAIL=1 sleep_hook pre 2>/dev/null; then
  fail "an unload that stops at the core cancels the sleep"
fi
[[ -e $test_tmp/run/brcmfmac.unloaded ]] || fail "a driver that cannot be put back in pre is left marked for post"
sleep_hook post
[[ -d $test_tmp/wcc && ! -e $test_tmp/run/brcmfmac.unloaded ]] || fail "post brings back what pre could not"
pass "a driver pre could not put back is left marked, and post brings it back"

: >"$test_tmp/modprobe.log"; : >"$test_tmp/drivers_probe"
if MODPROBE_PARTIAL=1 PROBE_FAILS=1 sleep_hook pre 2>/dev/null; then
  fail "an unload that stops at the core cancels the sleep"
fi
[[ -e $test_tmp/run/brcmfmac.unloaded ]] || fail "modules loaded beside a chip with no driver are not taken for Wi-Fi back"
PROBE_FAILS=1 sleep_hook post 2>/dev/null
[[ -e $test_tmp/run/brcmfmac.unloaded ]] || fail "a post that cannot bring the chip back keeps the marker"
sleep_hook pre && sleep_hook post
[[ -e $chip/driver && ! -e $test_tmp/run/brcmfmac.unloaded ]] || fail "the next sleep brings back what a post could not"
pass "a chip left without its driver is not taken for Wi-Fi back, and the next sleep tries again"

sleep_hook pre || fail "a loaded driver is unloaded before the sleep"
MODPROBE_LOAD_FAIL=1 sleep_hook post 2>/dev/null
[[ ! -d $test_tmp/module && -e $test_tmp/run/brcmfmac.unloaded ]] || fail "a driver post could not load stays marked"
sleep_hook pre || fail "a sleep with the driver still out goes ahead"
sleep_hook post
loaded && [[ ! -e $test_tmp/run/brcmfmac.unloaded ]] || fail "the next sleep's post loads what the last one could not"
pass "a driver a post could not load comes back after the next sleep"

sleep_hook pre || fail "a loaded driver is unloaded before the sleep"
FIRMWARE_FAILS=1 sleep_hook post 2>/dev/null
[[ -e $chip/driver && -e $test_tmp/run/brcmfmac.unloaded ]] || fail "a chip whose firmware never comes up is not taken for Wi-Fi back"
sleep_hook pre && sleep_hook post
loaded && [[ ! -e $test_tmp/run/brcmfmac.unloaded ]] || fail "the next sleep brings back a chip whose firmware failed"
pass "a chip bound but without its interface is not taken for Wi-Fi back"

: >"$test_tmp/modprobe.log"
if MODPROBE_KEEP=1 sleep_hook pre 2>/dev/null; then
  fail "an unload that reports success but leaves the driver loaded cancels the sleep"
fi
loaded || fail "an unload that leaves the driver loaded is caught" "$(cat "$test_tmp/modprobe.log")"
pass "an unload that reports success but leaves the driver loaded cancels the sleep"

: >"$test_tmp/modprobe.log"
: >"$test_tmp/notify.log"
if SEAT_USER=$(id -un) OMARCHY_BRCMFMAC_RUN_OVERRIDE="$test_tmp/no-such-dir" sleep_hook pre 2>/dev/null; then
  fail "a marker that cannot be written cancels the sleep"
fi
[[ -s $test_tmp/notify.log ]] || fail "a marker that cannot be written still tells the person at the seat"
[[ ! -s $test_tmp/modprobe.log && -d $test_tmp/module ]] ||
  fail "a marker that cannot be written leaves the driver alone" "$(cat "$test_tmp/modprobe.log")"
pass "a marker that cannot be written cancels the sleep before anything is unloaded"

: >"$test_tmp/modprobe.log"
mkdir -p "$test_tmp/module/holders/brcmfmac_wcc" "$test_tmp/module/holders/brcmfmac_cyw"
if sleep_hook pre 2>/dev/null; then
  fail "a driver another module holds cancels the sleep"
fi
[[ ! -s $test_tmp/modprobe.log ]] || fail "a driver another module holds is left untouched" "$(cat "$test_tmp/modprobe.log")"
rm -rf "$test_tmp/module/holders"
pass "a driver another module holds cancels the sleep before anything is unloaded"

# A post whose chip never came up leaves the core loaded and the marker set; a cancelled pre keeps it for post.
sleep_hook pre || fail "a loaded driver is unloaded before the sleep"
FIRMWARE_FAILS=1 sleep_hook post 2>/dev/null
mkdir -p "$test_tmp/module/holders/brcmfmac_cyw"
if sleep_hook pre 2>/dev/null; then
  fail "a driver another module holds cancels the sleep"
fi
[[ -e $test_tmp/run/brcmfmac.unloaded ]] || fail "a cancelled sleep keeps the marker an earlier post left"
rm -rf "$test_tmp/module/holders"
rm -rf "$chip/driver" # the kernel unbinds a chip whose firmware failed
sleep_hook post
loaded && [[ ! -e $test_tmp/run/brcmfmac.unloaded ]] || fail "the cancelled sleep's post brings Wi-Fi back"
pass "a cancelled sleep keeps the marker a failed post left, and its post brings Wi-Fi back"

: >"$test_tmp/notify.log"
if SEAT_USER=$(id -un) MODPROBE_FAIL=1 sleep_hook pre 2>/dev/null; then
  fail "a driver that cannot be unloaded cancels the sleep"
fi
title=$(jq -r '."hibernate.wifiCancelledTitle"' "$ROOT/default/i18n/en/cli.json")
grep -q "^critical|$title|" "$test_tmp/notify.log" ||
  fail "the person at the seat is told, from the catalog" "$(cat "$test_tmp/notify.log")"
pass "the person at the seat is told why, from the catalog"

: >"$test_tmp/notify.log"
SEAT_USER=$(id -un) MODPROBE_FAIL=1 env -u OMARCHY_PATH bash -c "$(declare -f sleep_hook); test_tmp='$test_tmp' ROOT='$ROOT' sleep_hook pre" 2>/dev/null || true
[[ $(cut -d'|' -f3 "$test_tmp/notify.log") == /usr/share/omarchy ]] ||
  fail "a system service's notice finds the catalogs without OMARCHY_PATH" "$(cat "$test_tmp/notify.log")"
pass "a system service's notice finds the catalogs without OMARCHY_PATH"
