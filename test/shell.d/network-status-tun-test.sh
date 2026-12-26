#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

stub_bin="$tmp/bin"
sysfs="$tmp/net"
mkdir -p "$stub_bin" "$sysfs/tun0" "$sysfs/tap0" "$sysfs/wlan0/wireless" "$sysfs/ens18"
echo 65534 >"$sysfs/tun0/type"
echo 1 >"$sysfs/tap0/type"
echo 0x1002 >"$sysfs/tap0/tun_flags"
echo 1 >"$sysfs/wlan0/type"
echo 1 >"$sysfs/ens18/type"

cat >"$stub_bin/ip" <<'SH'
#!/bin/bash

case "$*" in
"route get "*) echo "1.1.1.1 dev $ROUTE_DEV src 10.8.0.2" ;;

"-j route get "*) printf '[{"dev":"%s","gateway":"10.8.0.1","prefsrc":"10.8.0.2"}]\n' "$ROUTE_DEV" ;;
"-j route show default dev wlan0") echo '[{"gateway":"192.168.1.1"}]' ;;
"-j addr show wlan0") echo '[{"addr_info":[{"family":"inet","local":"192.168.1.20","prefixlen":24}]}]' ;;
esac
SH

# nmcli translates the state word unless the caller pins the locale.
cat >"$stub_bin/nmcli" <<'SH'
#!/bin/bash

case "$*" in
*"DEVICE,TYPE,STATE device status")
  if [[ ${LC_ALL:-} == "C" ]]; then
    echo "wlan0:wifi:connected"
    [[ ${ETHERNET_CONNECTED:-0} == 1 ]] && echo "ens18:ethernet:connected"
  else
    echo "wlan0:wifi:verbunden"
  fi
  ;;
*"GENERAL.STATE,GENERAL.CONNECTION"*) printf 'GENERAL.STATE:100\nGENERAL.CONNECTION:Home\n' ;;
*"IN-USE,SIGNAL"*) echo "*:70" ;;
esac
SH

cat >"$stub_bin/iw" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub_bin/ping" <<'SH'
#!/bin/bash
exit 0
SH

chmod +x "$stub_bin"/*

network_status() {
  local route_dev=$1
  shift
  ROUTE_DEV=$route_dev OMARCHY_NET_SYSFS="$sysfs" LC_ALL=de_DE.UTF-8 PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-network-status" "$@" 2>/dev/null
}

for tunnel in tun0 tap0; do
  status=$(network_status "$tunnel")
  [[ $status == $'wifi\tHome\t70\t' ]] || fail "network status shows Wi-Fi over $tunnel" "$status"
done
pass "network status shows Wi-Fi over a TUN or TAP route"

status=$(ETHERNET_CONNECTED=1 network_status tun0)
[[ $status == $'ethernet\tens18\t\t' ]] || fail "network status prefers connected Ethernet over idle Wi-Fi on a VPN" "$status"
pass "network status prefers connected Ethernet over idle Wi-Fi on a VPN"

status=$(network_status ens18)
[[ $status == $'ethernet\tens18\t\t' ]] || fail "network status keeps the Ethernet route device" "$status"
pass "network status keeps the Ethernet route device"

verbose=$(network_status tun0 --verbose)
for line in $'iface\twlan0' $'ip\t192.168.1.20' $'prefix\t24' $'gateway\t192.168.1.1'; do
  grep -Fxq "$line" <<<"$verbose" || fail "verbose status reports Wi-Fi details over a tunnel" "$verbose"
done
pass "verbose status reports Wi-Fi details over a tunnel"
