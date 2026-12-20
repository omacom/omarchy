#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-network-wifi connect fails within a second when the access point
# refuses the station at auth or assoc, instead of waiting out nmcli's 25s.
# nmcli and iw are stubs on a scratch PATH; nothing touches the real network.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home"
mkdir -p "$HOME" "$tmp/bin" "$tmp/bin-noiw"

cat >"$tmp/bin/nmcli" <<'SH'
#!/bin/bash
echo "$*" >>"$TEST_NMCLI_LOG"
case "$*" in
  "radio wifi") echo enabled ;;
  *"DEVICE,TYPE,STATE,CONNECTION"*) echo "wlan0:wifi:disconnected:--" ;;
  *"NAME,UUID,TYPE,DEVICE,AUTOCONNECT"*) echo "Cafe:uuid-1:802-11-wireless:--:yes" ;;
  *"802-11-wireless.ssid,connection.interface-name"*) printf 'Cafe\n--\n' ;;
  *"802-11-wireless-security.key-mgmt,802-11-wireless.band"*) printf '%s\n\n' "$TEST_KEYMGMT" ;;
  *"802-11-wireless-security.key-mgmt"*) echo "$TEST_KEYMGMT" ;;
  *"SSID,SECURITY,FREQ"*) echo "Cafe:$TEST_SECURITY:5180 MHz" ;;
  *"connection edit"*) cat >/dev/null ;;
  *"connection up"*)
    if [[ -n ${TEST_UP_SECONDS:-} ]]; then
      sleep "$TEST_UP_SECONDS"
      exit 0
    fi
    exec sleep 30
    ;;
esac
exit 0
SH

cat >"$tmp/bin/iw" <<'SH'
#!/bin/bash
[[ $1 == "event" ]] || exit 1
echo "$$" >"$TEST_IW_PID"
sleep 0.3
printf '%s\n' "$TEST_IW_LINE"
exec sleep 30
SH
chmod +x "$tmp/bin"/*

# A scratch PATH with no iw at all.
for tool in bash sleep cat; do ln -s "$(command -v "$tool")" "$tmp/bin-noiw/$tool"; done
ln -s "$tmp/bin/nmcli" "$tmp/bin-noiw/nmcli"

auth_ok="1797749383.230373: wlan0 (phy #0): auth 9a:c8:b8:d5:e5:d1 -> 34:e1:2d:b1:c2:fe status: 0: Successful [frame: 00]"
auth_refused="1797749383.230373: wlan0 (phy #0): auth 9a:c8:b8:d5:e5:d1 -> 34:e1:2d:b1:c2:fe status: 17: AP unable to handle additional associated STAs"
assoc_refused="1797749383.230373: wlan0 (phy #0): assoc 9a:c8:b8:d5:e5:d1 -> 34:e1:2d:b1:c2:fe status: 17: AP unable to handle additional associated STAs"
other_iface_refused="${auth_refused/wlan0/wlan1}"

# run_connect <path> [connect args...]: sets rc, elapsed (seconds) and the log files.
run_connect() {
  local path=$1; shift
  : >"$tmp/nmcli.log"; rm -f "$tmp/iw.pid"
  local start end
  start=$(date +%s.%N)
  rc=0
  PATH="$path" TEST_NMCLI_LOG="$tmp/nmcli.log" TEST_IW_PID="$tmp/iw.pid" \
    /usr/bin/python3 "$ROOT/bin/omarchy-network-wifi" connect "$@" >"$tmp/out" 2>"$tmp/err" <<<"hunter22secret" || rc=$?
  end=$(date +%s.%N)
  elapsed=$(awk -v s="$start" -v e="$end" 'BEGIN { printf "%.2f", e - s }')
}

iw_gone() {
  [[ -f $tmp/iw.pid ]] || return 1
  ! kill -0 "$(<"$tmp/iw.pid")" 2>/dev/null
}

export TEST_KEYMGMT=wpa-psk TEST_SECURITY=WPA2

# A refused auth stops the wait at once, rolls back, and leaves no iw behind.
export TEST_IW_LINE=$auth_refused
unset TEST_UP_SECONDS
run_connect "$tmp/bin:$PATH" Cafe
(( rc != 0 )) || fail "refused auth exits non-zero"
awk -v e="$elapsed" 'BEGIN { exit !(e < 2) }' || fail "refused auth fails within 2s" "took ${elapsed}s"
grep -q "Cafe refused the connection (it may be full or blocking this device)" "$tmp/err" || fail "refused auth prints the refusal message" "$(<"$tmp/err")"
grep -q "connection down uuid uuid-1" "$tmp/nmcli.log" || fail "refused auth takes the activation down" "$(<"$tmp/nmcli.log")"
iw_gone || fail "iw is gone after a refusal"
pass "refused auth fails fast with a clear message, cleans up and leaves no iw"

# An assoc refusal counts the same way.
export TEST_IW_LINE=$assoc_refused
run_connect "$tmp/bin:$PATH" Cafe
(( rc != 0 )) && grep -q "refused the connection" "$tmp/err" || fail "refused assoc fails with the refusal message" "$(<"$tmp/err")"
iw_gone || fail "iw is gone after an assoc refusal"
pass "refused assoc fails fast"

# Another interface's refusal is not ours.
export TEST_IW_LINE=$other_iface_refused TEST_UP_SECONDS=1
run_connect "$tmp/bin:$PATH" Cafe
(( rc == 0 )) || fail "another interface's refusal is ignored" "$(<"$tmp/err")"
iw_gone || fail "iw is gone after a normal connect"
pass "events from another interface are ignored and iw is cleaned up on success"

# A successful auth (status 0) does not trigger.
export TEST_IW_LINE=$auth_ok TEST_UP_SECONDS=1
run_connect "$tmp/bin:$PATH" Cafe
(( rc == 0 )) || fail "status 0 auth does not trigger a refusal" "$(<"$tmp/err")"
! grep -q "connection down" "$tmp/nmcli.log" || fail "status 0 auth does not roll back"
pass "a status 0 auth does not trigger"

# SAE ignores auth rejections, since a wrong password is one...
export TEST_KEYMGMT=sae TEST_IW_LINE=$auth_refused TEST_UP_SECONDS=1
run_connect "$tmp/bin:$PATH" Cafe
(( rc == 0 )) || fail "SAE profile ignores auth rejections" "$(<"$tmp/err")"
export TEST_KEYMGMT=wpa-psk TEST_SECURITY=WPA3
run_connect "$tmp/bin:$PATH" --password-stdin -- Cafe
(( rc == 0 )) || fail "new SAE password connect ignores auth rejections" "$(<"$tmp/err")"
pass "SAE connects ignore auth rejections"

# ...but an association refusal still stops them.
unset TEST_UP_SECONDS
export TEST_KEYMGMT=sae TEST_IW_LINE=$assoc_refused
run_connect "$tmp/bin:$PATH" Cafe
(( rc != 0 )) && grep -q "refused the connection" "$tmp/err" || fail "SAE still stops on a refused assoc" "$(<"$tmp/err")"
pass "SAE connects still stop on a refused assoc"

# Without iw, connect behaves as before: it waits for nmcli.
export TEST_KEYMGMT=wpa-psk TEST_IW_LINE=$auth_refused TEST_UP_SECONDS=1
run_connect "$tmp/bin-noiw" Cafe
(( rc == 0 )) || fail "connect works without iw" "$(<"$tmp/err")"
[[ ! -e $tmp/iw.pid ]] || fail "iw was not started"
pass "a missing iw leaves connect unchanged"

# SIGTERM mid-connect rolls back and takes iw with it.
export TEST_IW_LINE=$auth_ok
unset TEST_UP_SECONDS
: >"$tmp/nmcli.log"; rm -f "$tmp/iw.pid"
PATH="$tmp/bin:$PATH" TEST_NMCLI_LOG="$tmp/nmcli.log" TEST_IW_PID="$tmp/iw.pid" \
  /usr/bin/python3 "$ROOT/bin/omarchy-network-wifi" connect Cafe >"$tmp/out" 2>"$tmp/err" &
pid=$!
for _ in $(seq 50); do grep -q "connection up" "$tmp/nmcli.log" && [[ -f $tmp/iw.pid ]] && break; sleep 0.1; done
kill -TERM "$pid"
rc=0; wait "$pid" || rc=$?
(( rc == 143 )) || fail "SIGTERM exits 143" "status $rc"
grep -q "connection down uuid uuid-1" "$tmp/nmcli.log" || fail "SIGTERM rolls back the activation"
iw_gone || fail "iw is gone after SIGTERM"
pass "SIGTERM cancels, rolls back and leaves no iw"
