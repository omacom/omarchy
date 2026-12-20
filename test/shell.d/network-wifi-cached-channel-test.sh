#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# `omarchy-network-wifi connect` pins the profile to the channel NetworkManager's
# scan cache knows for one activation, then restores it. Everything here runs
# against a stub nmcli on a scratch PATH and HOME; nothing touches the real network.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin" "$test_tmp/home"
export HOME="$test_tmp/home"
export NM_LOG="$test_tmp/nmcli.log"
export NM_BAND_FILE="$test_tmp/band"
export NM_CHAN_FILE="$test_tmp/chan"

# Saved profile "Hotspot" (uuid u1) on wlan0. Behavior comes from the environment:
#   NM_CACHE      the `device wifi list` output
#   NM_BAND       the profile's starting band
#   NM_UP_FAIL    pinned: fail while a channel is pinned; always: fail every time;
#                 secrets: fail with a wrong-passphrase error while pinned
cat >"$stub_bin/nmcli" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$NM_LOG"
[[ -f $NM_BAND_FILE ]] || printf '%s' "${NM_BAND:-}" >"$NM_BAND_FILE"
[[ -f $NM_CHAN_FILE ]] || : >"$NM_CHAN_FILE"
case "$*" in
  "radio wifi") echo enabled ;;
  "-t -f DEVICE,TYPE,STATE,CONNECTION device status") echo "wlan0:wifi:disconnected:" ;;
  "-t -f NAME,UUID,TYPE,DEVICE,AUTOCONNECT connection show") echo "Hotspot:u1:802-11-wireless:--:yes" ;;
  "-e no -g 802-11-wireless.ssid,connection.interface-name connection show uuid u1") printf 'Hotspot\n\n' ;;
  "-e no -g 802-11-wireless.band,802-11-wireless.hidden connection show uuid u1") printf '%s\nno\n' "$(<"$NM_BAND_FILE")" ;;
  "-e no -g 802-11-wireless-security.key-mgmt,802-11-wireless.band connection show uuid u1") printf 'wpa-psk\n%s\n' "$(<"$NM_BAND_FILE")" ;;
  "-t -f SSID,SECURITY,FREQ device wifi list ifname wlan0 --rescan no") echo "Hotspot:WPA2:5180 MHz" ;;
  "-t -f CHAN,FREQ,SIGNAL,SSID device wifi list ifname wlan0 --rescan no") printf '%s' "${NM_CACHE:-}" ;;
  "connection modify uuid u1 802-11-wireless.band "*)
    printf '%s' "$6" >"$NM_BAND_FILE"; printf '%s' "$8" >"$NM_CHAN_FILE" ;;
  "connection modify uuid u1 802-11-wireless.channel  802-11-wireless.band "*)
    printf "%s" "$8" >"$NM_BAND_FILE"; : >"$NM_CHAN_FILE" ;;
  "connection edit uuid u1") cat >/dev/null ;;
  *"connection up uuid u1 ifname wlan0")
    case "${NM_UP_FAIL:-}" in
      always) echo "Error: Connection activation failed: timeout" >&2; exit 4 ;;
      pinned) [[ -s $NM_CHAN_FILE ]] && { echo "Error: Connection activation failed: timeout" >&2; exit 4; } ;;
      secrets) [[ -s $NM_CHAN_FILE ]] && { echo "Error: Connection activation failed: (7) Secrets were required, but not provided." >&2; exit 4; } ;;
    esac ;;
esac
exit 0
SH
chmod +x "$stub_bin/nmcli"

# connect <env...> -- <args...>: run the command against the stub, returns its status.
run_connect() {
  rm -f "$NM_LOG" "$NM_BAND_FILE" "$NM_CHAN_FILE"
  local rc=0
  env PATH="$stub_bin:$PATH" "$@" >"$test_tmp/out" 2>&1 || rc=$?
  return "$rc"
}
connect() { run_connect NM_CACHE="$1" NM_BAND="$2" NM_UP_FAIL="$3" "$ROOT/bin/omarchy-network-wifi" connect Hotspot; }
line_of() { grep -n -m1 -- "$1" "$NM_LOG" | cut -d: -f1; }
count_of() { grep -c -- "$1" "$NM_LOG" || true; }

cache_5g=$'149:5745 MHz:40:Hotspot\n36:5180 MHz:70:Hotspot\n6:2437 MHz:90:Other\n'
cache_other=$'6:2437 MHz:90:Other\n'

# Pins the strongest cached BSS before `up`, unpins after.
connect "$cache_5g" "" "" || fail "connect with a cached channel succeeds" "$(cat "$test_tmp/out")"
pin=$(line_of "connection modify uuid u1 802-11-wireless.band a 802-11-wireless.channel 36")
up=$(line_of "connection up")
unpin=$(line_of "802-11-wireless.channel  802-11-wireless.band")
[[ -n $pin && -n $up && -n $unpin ]] || fail "connect pins the strongest cached channel" "$(cat "$NM_LOG")"
(( pin < up && up < unpin )) || fail "connect pins before up and unpins after" "$(cat "$NM_LOG")"
[[ ! -s $NM_CHAN_FILE ]] || fail "the channel pin is cleared after connect"
pass "connect pins the cached channel for the activation and unpins afterwards"

# 2.4 GHz channels use band bg.
connect $'6:2437 MHz:80:Hotspot\n' "" "" || fail "2.4 GHz connect succeeds"
grep -q "802-11-wireless.band bg 802-11-wireless.channel 6$" "$NM_LOG" || fail "channel 6 pins band bg" "$(cat "$NM_LOG")"
pass "a 2.4 GHz channel is pinned with band bg"

# Failed pinned attempt: unpin, then retry the old way without a pin.
connect "$cache_5g" "" pinned || fail "a failed pinned attempt is retried unpinned" "$(cat "$test_tmp/out")"
(( $(count_of "connection up") == 2 )) || fail "the pinned failure is retried once" "$(cat "$NM_LOG")"
unpin=$(line_of "802-11-wireless.channel  802-11-wireless.band")
retry=$(grep -n "connection up" "$NM_LOG" | tail -1 | cut -d: -f1)
(( unpin < retry )) || fail "the profile is unpinned before the retry" "$(cat "$NM_LOG")"
grep "connection up" "$NM_LOG" | tail -1 | grep -q -- "--wait 28" || fail "the retry is the regular activation" "$(cat "$NM_LOG")"
pass "a failed pinned attempt falls back to an unpinned activation"

# Total failure: still unpinned, error reported, original band restored.
! connect "$cache_5g" "" always || fail "connect fails when both attempts fail"
[[ ! -s $NM_CHAN_FILE ]] || fail "the pin is cleared after a failed connect"
(( $(count_of "802-11-wireless.channel  802-11-wireless.band") >= 1 )) || fail "failure unpins" "$(cat "$NM_LOG")"
[[ $(<"$NM_BAND_FILE") == "" ]] || fail "failure restores the previous band"
pass "a failed connect still unpins the profile"

# A wrong passphrase is not retried.
! connect "$cache_5g" "" secrets || fail "wrong secrets fail the connect"
(( $(count_of "connection up") == 1 )) || fail "wrong secrets are not retried" "$(cat "$NM_LOG")"
[[ ! -s $NM_CHAN_FILE ]] || fail "wrong secrets still unpin"
pass "a wrong-secrets failure is not retried and unpins"

# A user-pinned band that excludes the cached channel is respected.
connect "$cache_5g" "bg" "" || fail "connect with a user-pinned band succeeds"
! grep -q "connection modify uuid u1 802-11-wireless" "$NM_LOG" || fail "a user-pinned band that excludes the channel is not touched" "$(cat "$NM_LOG")"
pass "a user-pinned band excluding the cached channel skips the pin"

# A user pin that includes the channel is restored, not cleared.
connect "$cache_5g" "a" "" || fail "connect with a matching user band succeeds"
[[ $(<"$NM_BAND_FILE") == "a" ]] || fail "a matching user band is restored" "$(cat "$NM_LOG")"
pass "a matching user-pinned band is restored after the pin"

# An SSID missing from the cache is not pinned.
connect "$cache_other" "" "" || fail "connect with no cached BSS succeeds"
! grep -q "connection modify uuid u1 802-11-wireless" "$NM_LOG" || fail "an SSID not in the cache is not pinned" "$(cat "$NM_LOG")"
pass "an SSID that is not in the scan cache is not pinned"

# The passphrase path pins too, after the secret is saved.
rc=0
printf 'correct horse\n' | run_connect NM_CACHE="$cache_5g" NM_BAND="" NM_UP_FAIL="" \
  "$ROOT/bin/omarchy-network-wifi" connect --password-stdin Hotspot || rc=$?
(( rc == 0 )) || fail "passphrase connect succeeds" "$(cat "$test_tmp/out")"
edit=$(line_of "connection edit")
pin=$(line_of "802-11-wireless.channel 36")
up=$(line_of "connection up")
unpin=$(line_of "802-11-wireless.channel  802-11-wireless.band")
(( edit < pin && pin < up && up < unpin )) || fail "passphrase connect saves, pins, ups, unpins" "$(cat "$NM_LOG")"
pass "the passphrase path pins after saving the secret and unpins afterwards"

# Hidden networks are not pinned.
rc=0
printf 'correct horse\n' | run_connect NM_CACHE="$cache_5g" NM_BAND="" NM_UP_FAIL="" \
  "$ROOT/bin/omarchy-network-wifi" connect --password-stdin --hidden Hotspot || rc=$?
(( rc == 0 )) || fail "hidden passphrase connect succeeds" "$(cat "$test_tmp/out")"
! grep -q "connection modify uuid u1 802-11-wireless" "$NM_LOG" || fail "a hidden connect is not pinned" "$(cat "$NM_LOG")"
pass "a hidden connect is not pinned"
