#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/net"

cat >"$tmp_dir/bin/nmcli" <<'EOF'
#!/bin/bash
if [[ ${NM_HANG:-0} == "1" ]]; then
  sleep 100
  exit 0
fi
if [[ ${NMCLI_RC:-0} != "0" ]]; then
  exit "$NMCLI_RC"
fi
if [[ $1 == "radio" && $2 == "wifi" ]]; then
  printf '%s\n' "${RADIO:-enabled}"
  exit 0
fi
if [[ $1 == "-t" && $2 == "-f" && $3 == DEVICE,TYPE,STATE ]]; then
  printf '%s\n' "${NM_STATUS:-}"
  exit 0
fi
exit 0
EOF

cat >"$tmp_dir/bin/rfkill" <<'EOF'
#!/bin/bash
if [[ ${RFKILL_BLOCKED:-0} == "1" ]]; then
  printf '0: phy0: Wireless LAN\n\tSoft blocked: yes\n\tHard blocked: no\n'
  exit 0
fi
printf '0: phy0: Wireless LAN\n\tSoft blocked: no\n\tHard blocked: no\n'
EOF

# Real iw: `info` reports the nl80211 interface type, `link` reports only a
# station association -- an AP prints "Not connected." and an ad-hoc cell
# prints "Joined IBSS", neither of which is a dead radio.
cat >"$tmp_dir/bin/iw" <<'EOF'
#!/bin/bash
if [[ ${IW_FAIL:-0} == "1" || ${IW_FAIL:-0} == "$2" ]]; then
  exit 1
fi
if [[ $3 == "info" ]]; then
  printf 'Interface %s\n\tifindex 3\n\twdev 0x1\n\ttype %s\n\twiphy 0\n' "$2" "${IW_TYPE:-managed}"
  exit 0
fi
case ${IW_TYPE:-managed} in
  AP | mesh)
    printf 'Not connected.\n'
    exit 0
    ;;
  IBSS)
    printf 'Joined IBSS aa:bb:cc:dd:ee:ff (on %s)\n' "$2"
    exit 0
    ;;
esac
if [[ ${IW_CONNECTED:-0} == "1" ]]; then
  printf 'Connected to aa:bb:cc:dd:ee:ff (on %s)\n' "$2"
  exit 0
fi
printf 'Not connected.\n'
EOF

cat >"$tmp_dir/bin/sudo" <<'EOF'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$CALLS"
if [[ $1 == "-n" && $2 == "-l" ]]; then
  if [[ ${GRANT_FAIL:-0} == "1" || $4 != "/usr/bin/omarchy-restart-wifi" || $5 != "--interface" || -z $6 ]]; then
    exit 1
  fi
  printf '!authenticate\n'
  exit 0
fi
if [[ ${DROP_INTERFACE:-0} == "1" || ${RESTART_FAIL:-0} == "69" || ${RESTART_FAIL:-0} == "124" ]]; then
  rm -rf -- "$OMARCHY_WIFI_NET_ROOT/${@: -1}"
fi
if [[ -n ${DROP_SIBLING:-} ]]; then
  rm -rf -- "$OMARCHY_WIFI_NET_ROOT/$DROP_SIBLING"
fi
exit "${RESTART_FAIL:-0}"
EOF

cat >"$tmp_dir/bin/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf 'notify %s\n' "$*" >>"$CALLS"
EOF

# Unit staging must not reload the user's real service manager.
printf '#!/bin/bash\nexit 0\n' >"$tmp_dir/bin/systemctl"
export PATH="$ROOT/bin:$PATH"
chmod +x "$tmp_dir/bin"/*

add_phy() {
  local dev=${1:-wlp9s0} blocked=${2:-0}

  mkdir -p "$tmp_dir/net/$dev/wireless" "$tmp_dir/net/$dev/phy80211/rfkill0"
  printf '%s\n' "$blocked" >"$tmp_dir/net/$dev/phy80211/rfkill0/soft"
  printf '0\n' >"$tmp_dir/net/$dev/phy80211/rfkill0/hard"
}

run_with_env() {
  RADIO="${RADIO:-enabled}" RFKILL_BLOCKED="${RFKILL_BLOCKED:-0}" \
    IW_CONNECTED="${IW_CONNECTED:-0}" NM_STATUS="${NM_STATUS:-}" \
    NMCLI_RC="${NMCLI_RC:-0}" NM_HANG="${NM_HANG:-0}" \
    GRANT_FAIL="${GRANT_FAIL:-0}" RESTART_FAIL="${RESTART_FAIL:-0}" \
    DROP_INTERFACE="${DROP_INTERFACE:-0}" DROP_SIBLING="${DROP_SIBLING:-}" \
    IW_TYPE="${IW_TYPE:-managed}" IW_FAIL="${IW_FAIL:-0}" \
    OMARCHY_WIFI_NET_ROOT="$tmp_dir/net" \
    OMARCHY_WIFI_RECOVER_PACKAGED_UNIT="${OMARCHY_WIFI_RECOVER_PACKAGED_UNIT:-$tmp_dir/no-packaged-unit}" \
    OMARCHY_WIFI_RECOVER_NM_TIMEOUT="${OMARCHY_WIFI_RECOVER_NM_TIMEOUT:-10}" \
    PATH="$tmp_dir/bin:$PATH" \
    "$@"
}

run_check() {
  run_with_env "$ROOT/bin/omarchy-wifi-recover" --check
}

run_once() {
  : >"$tmp_dir/calls"
  CALLS="$tmp_dir/calls" run_with_env \
    env OMARCHY_WIFI_RECOVER_ONCE=1 OMARCHY_WIFI_RECOVER_COOLDOWN=0 \
    "$ROOT/bin/omarchy-wifi-recover" >/dev/null
}

run_loop() {
  local max=$1
  : >"$tmp_dir/calls"
  : >"$tmp_dir/err"
  CALLS="$tmp_dir/calls" run_with_env \
    env OMARCHY_WIFI_RECOVER_POLL=0 OMARCHY_WIFI_RECOVER_CONFIRM=2 \
    OMARCHY_WIFI_RECOVER_COOLDOWN="${COOLDOWN:-0}" OMARCHY_WIFI_RECOVER_MAX_POLLS=$max \
    OMARCHY_WIFI_RECOVER_MAX_RELOADS="${MAX_RELOADS:-0}" \
    "$ROOT/bin/omarchy-wifi-recover" >/dev/null 2>"$tmp_dir/err"
}

restart_count() {
  grep -c '^sudo -n /usr/bin/omarchy-restart-wifi --interface ' "$tmp_dir/calls"
}

add_phy

# The mid-session AX210 hang: NM still says connected, the kernel link is gone.
NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0
if ! run_check >/dev/null; then
  fail "wifi recover treats a connected device with no kernel link as wedged"
fi
pass "wifi recover treats a connected device with no kernel link as wedged"

NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=1
if run_check >/dev/null; then
  fail "wifi recover leaves a healthy association alone"
fi
pass "wifi recover leaves a healthy association alone"

# A wedged station may stop answering even the interface-type query.
NM_STATUS=$'wlp9s0:wifi:connected\n' IW_FAIL=1
if ! run_check >/dev/null; then
  fail "wifi recover recognizes a connected radio whose kernel queries fail"
fi
IW_FAIL=0
pass "wifi recover recognizes an unresponsive connected radio"

# User turned the radio off, or rfkill is on. Do not fight them.
NM_STATUS=$'wlp9s0:wifi:unavailable\n' RADIO=disabled
if run_check >/dev/null; then
  fail "wifi recover leaves a user-disabled radio alone"
fi
pass "wifi recover leaves a user-disabled radio alone"

rm -rf "$tmp_dir/net"; mkdir -p "$tmp_dir/net"; add_phy wlp9s0 1
NM_STATUS=$'wlp9s0:wifi:connected\n' RADIO=enabled IW_CONNECTED=0
if run_check >/dev/null; then
  fail "wifi recover leaves an rfkill-blocked radio alone"
fi
pass "wifi recover leaves an rfkill-blocked radio alone"

# When NetworkManager still reports enabled, check each adapter separately.
rm -rf "$tmp_dir/net"; mkdir -p "$tmp_dir/net"
add_phy wlp9s0 0
add_phy wlx1 1
NM_STATUS=$'wlp9s0:wifi:connected\nwlx1:wifi:unavailable\n' IW_CONNECTED=0
if ! run_check >/dev/null; then
  fail "wifi recover still recovers a wedged radio beside a blocked one"
fi
pass "wifi recover still recovers a wedged radio beside a blocked one"
# NetworkManager can also report disabled for this same mix of rfkill states.
# An explicit radio-off request leaves that snapshot unchanged.
NM_STATUS=$'wlp9s0:wifi:unavailable\nwlx1:wifi:unavailable\n' RADIO=disabled IW_FAIL=wlp9s0
if run_check >/dev/null; then
  fail "wifi recover overrides disabled Wi-Fi when a sibling is blocked"
fi
IW_FAIL=0
pass "wifi recover respects disabled Wi-Fi even with one unblocked adapter"
rm -rf "$tmp_dir/net"; mkdir -p "$tmp_dir/net"; add_phy

# Sitting disconnected on purpose is not a wedge.
NM_STATUS=$'wlp9s0:wifi:disconnected\n' RADIO=enabled RFKILL_BLOCKED=0 IW_CONNECTED=0
if run_check >/dev/null; then
  fail "wifi recover leaves a user-disconnected radio alone"
fi
pass "wifi recover leaves a user-disconnected radio alone"

# After a failed radio toggle: NM says unavailable, the phy is still listed
# in sysfs but the kernel no longer answers for it, radio on.
NM_STATUS=$'wlp9s0:wifi:unavailable\n' IW_FAIL=1
if ! run_check >/dev/null; then
  fail "wifi recover treats an unavailable phy with the radio on as wedged"
fi
pass "wifi recover treats an unavailable phy with the radio on as wedged"
IW_FAIL=0

# NM crash-looping is not a firmware wedge.
NMCLI_RC=8 NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0
if run_check >/dev/null; then
  fail "wifi recover leaves a down NetworkManager alone"
fi
pass "wifi recover leaves a down NetworkManager alone"
NMCLI_RC=0

# A station brought down outside NetworkManager is still visible to iw,
# but has no association. Only a failed kernel query justifies recovery.
add_phy
NM_STATUS="" IW_CONNECTED=0 IW_FAIL=0 run_loop 3
[[ ! -s $tmp_dir/calls ]] || fail "reloaded an intentionally down unlisted station" "$(cat "$tmp_dir/calls")"
NM_STATUS="" IW_FAIL=1 run_loop 2
(( $(restart_count) == 1 )) || fail "unresponsive unlisted station was ignored" "$(cat "$tmp_dir/calls")"
pass "an unlisted station must stop answering before recovery"

NM_STATUS=$'wlp9s0:wifi:connecting\n' IW_CONNECTED=0
if run_check >/dev/null; then
  fail "wifi recover leaves a connecting radio alone"
fi
pass "wifi recover leaves a connecting radio alone"

# A hotspot is "connected" to NetworkManager with no station association.
# Unloading the driver under one drops every client on it.
NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 IW_TYPE=AP
if run_check >/dev/null; then
  fail "wifi recover leaves a hosted access point alone"
fi
pass "wifi recover leaves a hosted access point alone"

NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 IW_TYPE=IBSS
if run_check >/dev/null; then
  fail "wifi recover leaves an ad-hoc cell alone"
fi
pass "wifi recover leaves an ad-hoc cell alone"

NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 IW_TYPE=mesh
if run_check >/dev/null; then
  fail "wifi recover leaves a mesh point alone"
fi
pass "wifi recover leaves a mesh point alone"
IW_TYPE=managed

# #7323: the quattro upgrade left wifi.backend=iwd with no iwd, so NM parks
# every device at unavailable while the driver is loaded and answering.
# Reloading it changes nothing, so the watcher must not.
NM_STATUS=$'wlp9s0:wifi:unavailable\n' IW_FAIL=0
if run_check >/dev/null; then
  fail "wifi recover leaves an unavailable device whose driver still answers alone"
fi
pass "wifi recover leaves an unavailable device whose driver still answers alone"

# The same NM state with a phy the kernel can no longer talk to is the wedge.
NM_STATUS=$'wlp9s0:wifi:unavailable\n' IW_FAIL=1
if ! run_check >/dev/null; then
  fail "wifi recover treats an unavailable device the kernel cannot reach as wedged"
fi
pass "wifi recover treats an unavailable device the kernel cannot reach as wedged"
IW_FAIL=0

NM_HANG=1 OMARCHY_WIFI_RECOVER_NM_TIMEOUT=1
if run_check >/dev/null; then
  fail "a global NM timeout reset a kernel-responsive adapter"
fi
IW_FAIL=1
if ! run_check >/dev/null; then
  fail "an NM timeout hid an independently unresponsive radio"
fi
pass "an NM timeout recovers only independently unresponsive radios"
IW_FAIL=0
NM_HANG=0
unset OMARCHY_WIFI_RECOVER_NM_TIMEOUT

# No wireless hardware at all.
rm -rf "$tmp_dir/net"
mkdir -p "$tmp_dir/net"
NM_STATUS=""
if run_check >/dev/null; then
  fail "wifi recover does nothing on a machine with no radio"
fi
pass "wifi recover does nothing on a machine with no radio"

add_phy
NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0
run_once
grep -qx 'sudo -n /usr/bin/omarchy-restart-wifi --interface wlp9s0' "$tmp_dir/calls" ||
  fail "wifi recover reloads through the packaged restart command" "$(cat "$tmp_dir/calls")"
grep -q 'notify ' "$tmp_dir/calls" ||
  fail "wifi recover tells the user it reloaded the radio" "$(cat "$tmp_dir/calls")"
pass "wifi recover reloads through the packaged restart command"

NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=1
run_once
grep -q 'sudo' "$tmp_dir/calls" &&
  fail "wifi recover does not reload a healthy radio" "$(cat "$tmp_dir/calls")"
pass "wifi recover does not reload a healthy radio"

# A single connected-without-link poll is a roam or a radio-on race.
NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0
run_loop 1
grep -q 'sudo' "$tmp_dir/calls" &&
  fail "wifi recover does not reload on a single missed link poll" "$(cat "$tmp_dir/calls")"
pass "wifi recover does not reload on a single missed link poll"

run_loop 2
grep -qx 'sudo -n /usr/bin/omarchy-restart-wifi --interface wlp9s0' "$tmp_dir/calls" ||
  fail "wifi recover reloads after two missed link polls" "$(cat "$tmp_dir/calls")"
pass "wifi recover reloads after two missed link polls"

# A permanently dead phy must not toast every cooldown.
run_loop 4
(( $(grep -c '^notify ' "$tmp_dir/calls") == 1 )) ||
  fail "wifi recover toasts once per wedge episode" "$(cat "$tmp_dir/calls")"
(( $(restart_count) == 3 )) ||
  fail "wifi recover still retries the reload after the first toast" "$(cat "$tmp_dir/calls")"
pass "wifi recover toasts once per wedge episode"

# A phy that will not come back must not be unloaded every two minutes for
# the rest of the session. Stop after the cap, and say so once -- the old
# behaviour was silent after the first toast.
MAX_RELOADS=2 NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 run_loop 6
(( $(restart_count) == 2 )) ||
  fail "wifi recover stops reloading after the cap" "$(cat "$tmp_dir/calls")"
(( $(grep -c '^notify -u critical ' "$tmp_dir/calls") == 1 )) ||
  fail "wifi recover says once that it gave up" "$(cat "$tmp_dir/calls")"
grep -q 'gave up after 2 reloads' "$tmp_dir/err" ||
  fail "wifi recover logs that it gave up" "$(cat "$tmp_dir/err")"
pass "wifi recover stops reloading after the cap"
MAX_RELOADS=0

# Missing grant: warn once, never toast, never run the restart command.
GRANT_FAIL=1 NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 run_loop 4
(( $(grep -c 'sudo -n -l -l' "$tmp_dir/calls") == 3 )) ||
  fail "wifi recover rechecks the grant while it is missing" "$(cat "$tmp_dir/calls")"
(( $(restart_count) == 0 )) ||
  fail "wifi recover does not run restart-wifi without a grant" "$(cat "$tmp_dir/calls")"
grep -q 'notify ' "$tmp_dir/calls" &&
  fail "wifi recover does not toast a missing grant" "$(cat "$tmp_dir/calls")"
(( $(grep -c 'passwordless sudo' "$tmp_dir/err") == 1 )) ||
  fail "wifi recover warns once when the grant is missing" "$(cat "$tmp_dir/err")"
pass "wifi recover does not toast when sudo is denied"
GRANT_FAIL=0

# Reload ran but failed: cooldown, no success toast.
RESTART_FAIL=1 NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 run_loop 4
(( $(restart_count) == 3 )) ||
  fail "wifi recover retries a failed reload" "$(cat "$tmp_dir/calls")"
grep -q 'notify ' "$tmp_dir/calls" &&
  fail "wifi recover does not toast a failed reload" "$(cat "$tmp_dir/calls")"
grep -q 'omarchy-restart-wifi failed' "$tmp_dir/err" ||
  fail "wifi recover reports a failed reload" "$(cat "$tmp_dir/err")"
pass "wifi recover does not toast a failed reload"
RESTART_FAIL=0
RESTART_FAIL=69 NM_STATUS=$'wlp9s0:wifi:connected\n' IW_CONNECTED=0 run_loop 4
[[ ! -d "$tmp_dir/net/wlp9s0" ]] || fail "terminal failure did not remove the fixture adapter"
(( $(grep -c '^notify -u critical' "$tmp_dir/calls") == 1 )) ||
  fail "missing adapter was not reported immediately" "$(cat "$tmp_dir/calls")"
grep -Fq "$(omarchy-i18n wifiRecovery.unloadedBody)" "$tmp_dir/calls" ||
  fail "missing adapter needs driver recovery instructions, not another interface restart" "$(cat "$tmp_dir/calls")"
add_phy
pass "wifi recover reports a driver that stayed unloaded before losing the adapter"

RESTART_FAIL=124 NM_STATUS='wlp9s0:wifi:connected' IW_CONNECTED=0 run_loop 4
(( $(grep -c '^notify -u critical ' "$tmp_dir/calls") == 1 )) &&
  grep -Fq "$(omarchy-i18n wifiRecovery.missingBody wlp9s0)" "$tmp_dir/calls" ||
  fail "timed-out restart lost its missing adapter warning" "$(cat "$tmp_dir/calls")"
add_phy
pass "a timeout that leaves the adapter missing is reported immediately"

DROP_INTERFACE=1 NM_STATUS='wlp9s0:wifi:connected' IW_CONNECTED=0 run_loop 4
(( $(grep -c '^notify -u critical ' "$tmp_dir/calls") == 1 )) &&
  grep -Fq "$(omarchy-i18n wifiRecovery.missingBody wlp9s0)" "$tmp_dir/calls" &&
  ! grep -q '^notify -g ' "$tmp_dir/calls" ||
  fail "a successful module load with no adapter must warn instead of announcing a reload" "$(cat "$tmp_dir/calls")"
add_phy
pass "a missing adapter is reported even when loading its module succeeds"

add_phy wlx1
DROP_SIBLING=wlx1 NM_STATUS=$'wlp9s0:wifi:connected\nwlx1:wifi:connected\n' IW_CONNECTED=0 run_loop 2
(( $(restart_count) == 1 )) && ! grep -q '^notify -u critical ' "$tmp_dir/calls" ||
  fail "a second interface removed by the first reload must be skipped" "$(cat "$tmp_dir/calls")"
pass "wifi recover skips stale candidates removed by an earlier reload"

MAX_RELOADS=1 RESTART_FAIL=75 NM_STATUS='wlp9s0:wifi:connected' IW_CONNECTED=0 run_loop 3
(( $(restart_count) == 2 )) && ! grep -q '^notify ' "$tmp_dir/calls" ||
  fail "a busy restart lock consumed the adapter's only attempt" "$(cat "$tmp_dir/calls")"
pass "a busy restart lock does not consume a reload attempt"

# Staged ~/.config unit must not shadow a later packaged copy.
# Unstage runs only in the daemon path, not --check/ONCE.
mkdir -p "$tmp_dir/home/.config/systemd/user/graphical-session.target.wants" "$tmp_dir/lib"
touch "$tmp_dir/lib/omarchy-wifi-recover.service" \
  "$tmp_dir/home/.config/systemd/user/omarchy-wifi-recover.service"
ln -sfn ../omarchy-wifi-recover.service \
  "$tmp_dir/home/.config/systemd/user/graphical-session.target.wants/omarchy-wifi-recover.service"
HOME="$tmp_dir/home" XDG_CONFIG_HOME="$tmp_dir/home/.config" \
  OMARCHY_WIFI_RECOVER_PACKAGED_UNIT="$tmp_dir/lib/omarchy-wifi-recover.service" \
  OMARCHY_WIFI_NET_ROOT="$tmp_dir/net" RADIO=disabled \
  OMARCHY_WIFI_RECOVER_POLL=0 OMARCHY_WIFI_RECOVER_MAX_POLLS=1 \
  PATH="$tmp_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-wifi-recover" >/dev/null
[[ ! -e $tmp_dir/home/.config/systemd/user/omarchy-wifi-recover.service ]] ||
  fail "wifi recover removes a staged unit once the packaged one exists"
[[ $(readlink "$tmp_dir/home/.config/systemd/user/graphical-session.target.wants/omarchy-wifi-recover.service") == "$tmp_dir/lib/omarchy-wifi-recover.service" ]] ||
  fail "wifi recover re-points the wants symlink at the packaged unit"
pass "wifi recover removes a staged unit once the packaged one exists"

# Once the packaged unit is revised upstream, a stock staged copy no longer
# matches it. Matching the tree it was staged from is what stops it shadowing
# /usr/lib for good.
mkdir -p "$tmp_dir/revised/.config/systemd/user/graphical-session.target.wants" "$tmp_dir/lib2"
printf 'revised packaged unit\n' >"$tmp_dir/lib2/omarchy-wifi-recover.service"
install -Dm644 "$ROOT/default/systemd/user/omarchy-wifi-recover.service" \
  "$tmp_dir/revised/.config/systemd/user/omarchy-wifi-recover.service"
ln -sfn ../omarchy-wifi-recover.service \
  "$tmp_dir/revised/.config/systemd/user/graphical-session.target.wants/omarchy-wifi-recover.service"
HOME="$tmp_dir/revised" XDG_CONFIG_HOME="$tmp_dir/revised/.config" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_WIFI_RECOVER_PACKAGED_UNIT="$tmp_dir/lib2/omarchy-wifi-recover.service" \
  OMARCHY_WIFI_NET_ROOT="$tmp_dir/net" RADIO=disabled \
  OMARCHY_WIFI_RECOVER_POLL=0 OMARCHY_WIFI_RECOVER_MAX_POLLS=1 \
  PATH="$tmp_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-wifi-recover" >/dev/null
[[ ! -e $tmp_dir/revised/.config/systemd/user/omarchy-wifi-recover.service ]] ||
  fail "wifi recover unstages a stock copy after the packaged unit is revised"
pass "wifi recover unstages a stock copy after the packaged unit is revised"

# A user-edited staged unit must not be deleted.
mkdir -p "$tmp_dir/custom/.config/systemd/user" "$tmp_dir/lib"
printf 'packaged\n' >"$tmp_dir/lib/omarchy-wifi-recover.service"
printf 'customized\n' >"$tmp_dir/custom/.config/systemd/user/omarchy-wifi-recover.service"
HOME="$tmp_dir/custom" XDG_CONFIG_HOME="$tmp_dir/custom/.config" \
  OMARCHY_WIFI_RECOVER_PACKAGED_UNIT="$tmp_dir/lib/omarchy-wifi-recover.service" \
  OMARCHY_WIFI_NET_ROOT="$tmp_dir/net" RADIO=disabled \
  OMARCHY_WIFI_RECOVER_POLL=0 OMARCHY_WIFI_RECOVER_MAX_POLLS=1 \
  PATH="$tmp_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-wifi-recover" >/dev/null
[[ $(<"$tmp_dir/custom/.config/systemd/user/omarchy-wifi-recover.service") == "customized" ]] ||
  fail "wifi recover leaves a customized staged unit alone"
pass "wifi recover leaves a customized staged unit alone"


add_phy wlan1
NM_STATUS='wlp9s0:wifi:unavailable' IW_CONNECTED=0 IW_FAIL=wlan1 run_once
[[ $(restart_count) == "1" ]] || fail "missing second adapter was hidden"
grep -qx 'sudo -n /usr/bin/omarchy-restart-wifi --interface wlan1' "$tmp_dir/calls" || fail "recovery did not target the missing adapter"
! grep -q -- '--interface wlp9s0' "$tmp_dir/calls" || fail "healthy adapter was recovered"
printf '1\n' >"$tmp_dir/net/wlan1/phy80211/rfkill0/soft"
NM_STATUS='wlp9s0:wifi:connected' IW_CONNECTED=1 IW_FAIL=wlan1 run_once
[[ $(restart_count) == "0" ]] || fail "missing blocked adapter was recovered"
pass "missing adapters are compared individually and blocked siblings remain untouched"

printf '0\n' >"$tmp_dir/net/wlan1/phy80211/rfkill0/soft"
for type in AP IBSS mesh 'mesh point'; do
  NM_STATUS='wlp9s0:wifi:connected' IW_TYPE="$type" run_once
  [[ $(restart_count) == "0" ]] || fail "an unlisted $type interface was restarted"
done
pass "unlisted AP, ad-hoc and mesh interfaces are left running"

rm -rf "$tmp_dir/net"
add_phy wlan0
add_phy wlan1
cat >"$tmp_dir/bin/nmcli" <<'STUB'
#!/bin/bash
if [[ $1 == "radio" ]]; then echo enabled; else
  poll=$(($(cat "$POLL_FILE" 2>/dev/null || echo 0) + 1))
  printf '%s' "$poll" >"$POLL_FILE"
  printf 'wlan0:wifi:connected\nwlan1:wifi:connected\n'
fi
STUB
cat >"$tmp_dir/bin/iw" <<'STUB'
#!/bin/bash
if [[ $3 == "info" ]]; then printf 'type managed\n'; exit 0; fi
poll=$(cat "$POLL_FILE")
if [[ $2 == "wlan0" ]]; then
  [[ $poll == "1" || $CONFIRM_CASE == "joined" ]] || printf 'Connected to aa:bb\n'
else
  [[ $poll != "1" ]] || printf 'Connected to aa:bb\n'
fi
STUB
export POLL_FILE="$tmp_dir/polls" CONFIRM_CASE=alternating
printf 0 >"$POLL_FILE"
run_loop 2
[[ $(restart_count) == "0" ]] || fail "alternating adapter failures share confirmation counts"
CONFIRM_CASE=joined
printf 0 >"$POLL_FILE"
run_loop 2
[[ $(restart_count) == "1" ]] || fail "the persistently failed adapter was not confirmed"
grep -qx 'sudo -n /usr/bin/omarchy-restart-wifi --interface wlan0' "$tmp_dir/calls" || fail "wrong adapter confirmed"
! grep -q -- '--interface wlan1' "$tmp_dir/calls" || fail "a newly failed sibling borrowed confirmation"
pass "each adapter must fail its own consecutive confirmation polls"

CONFIRM_CASE=joined
printf 0 >"$POLL_FILE"
MAX_RELOADS=1 run_loop 4
(( $(grep -c '^sudo -n /usr/bin/omarchy-restart-wifi --interface wlan0$' "$tmp_dir/calls") == 1 )) || fail "the first adapter did not respect its retry limit"
(( $(grep -c '^sudo -n /usr/bin/omarchy-restart-wifi --interface wlan1$' "$tmp_dir/calls") == 1 )) || fail "the first adapter exhausted the second adapter's retry budget"
pass "a later wedge on a second adapter gets its own reload budget"

# A reload can make the radio temporarily responsive without restoring the
# association. Neither reconnecting nor waiting for firmware proves success.
rm -rf "$tmp_dir/net/wlan1"
cat >"$tmp_dir/bin/nmcli" <<'STUB'
#!/bin/bash
if [[ $1 == "radio" ]]; then
  echo enabled
else
  poll=$(($(<"$POLL_FILE") + 1))
  printf '%s' "$poll" >"$POLL_FILE"
  case $poll in
    3) echo 'wlan0:wifi:connecting' ;;
    6) echo 'wlan0:wifi:unavailable' ;;
    *) echo 'wlan0:wifi:connected' ;;
  esac
fi
STUB
cat >"$tmp_dir/bin/iw" <<'STUB'
#!/bin/bash
if [[ $3 == "info" ]]; then
  echo 'type managed'
elif (( $(<"$POLL_FILE") == 9 )); then
  echo 'Connected to aa:bb'
else
  echo 'Not connected.'
fi
STUB
printf 0 >"$POLL_FILE"
COOLDOWN=120 run_loop 8
(( $(restart_count) == 1 )) ||
  fail "reconnecting erased the cooldown before a link came back" "$(cat "$tmp_dir/calls")"
printf 0 >"$POLL_FILE"
MAX_RELOADS=1 run_loop 11
(( $(restart_count) == 2 && $(grep -c '^notify -u critical ' "$tmp_dir/calls") == 1 &&
   $(grep -c '^notify -g ' "$tmp_dir/calls") == 2 )) ||
  fail "retry and notification budgets must reset only after a confirmed link" "$(cat "$tmp_dir/calls")"
pass "reconnecting preserves the cooldown and retry cap until the link is up"

# The same two hangs, but only a connected AP/IBSS/mesh type query proves
# recovery at poll 9. The responsive but unavailable poll 6 must not count.
cat >"$tmp_dir/bin/iw" <<'STUB'
#!/bin/bash
case $(<"$POLL_FILE") in
  3 | 6 | 9) printf 'type %s\n' "$IW_TYPE" ;;
  *) exit 1 ;;
esac
STUB
for type in AP IBSS "mesh point"; do
  printf 0 >"$POLL_FILE"
  IW_TYPE="$type" MAX_RELOADS=1 run_loop 11
  (( $(restart_count) == 2 && $(grep -c '^notify -g ' "$tmp_dir/calls") == 2 )) ||
    fail "a recovered $type must get a new retry budget" "$(cat "$tmp_dir/calls")"
done
pass "a confirmed hotspot, ad-hoc or mesh recovery resets its own episode"
