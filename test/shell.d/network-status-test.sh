#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
fake_sys="$test_tmp/sys"
fixture="$test_tmp/fixture"
ip_log="$test_tmp/ip.log"
mkdir -p "$fake_bin" "$fixture"

add_netdev() {
  local name=$1 type=$2
  local dir="$fake_sys/$name"

  mkdir -p "$dir/statistics"
  printf '%s\n' "$type" >"$dir/type"
  printf '%s\n' "$3" >"$dir/statistics/rx_bytes"
  printf '%s\n' "$4" >"$dir/statistics/tx_bytes"
}

add_netdev tun0 65534 99999 88888
printf 'x' >"$fake_sys/tun0/tun_flags"
printf '10000\n' >"$fake_sys/tun0/speed"
printf 'full\n' >"$fake_sys/tun0/duplex"

add_netdev wg0 65534 99999 88888
printf '10000\n' >"$fake_sys/wg0/speed"

add_netdev tap0 1 99999 88888
printf 'x' >"$fake_sys/tap0/tun_flags"
printf '10000\n' >"$fake_sys/tap0/speed"

add_netdev wlp0s20f3 1 111 222
mkdir -p "$fake_sys/wlp0s20f3/wireless"

add_netdev enp1s0 1 333 444
printf '2500\n' >"$fake_sys/enp1s0/speed"
printf 'full\n' >"$fake_sys/enp1s0/duplex"

add_netdev ppp0 512 555 666
add_netdev wwan0 65534 777 888
add_netdev enp9s0 1 999 888

cat >"$fixture/addr-wlp0s20f3.json" <<'JSON'
[{"addr_info":[{"family":"inet","local":"192.168.0.82","prefixlen":24}]}]
JSON
cat >"$fixture/addr-enp1s0.json" <<'JSON'
[{"addr_info":[{"family":"inet","local":"10.0.0.20","prefixlen":24},{"family":"inet","local":"10.0.0.200","prefixlen":25}]}]
JSON
cat >"$fixture/addr-tun0.json" <<'JSON'
[{"addr_info":[{"family":"inet","local":"100.64.0.6","prefixlen":32}]}]
JSON

cat >"$fake_bin/ip" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$IP_LOG"
if [[ $1 == "-j" && $2 == "addr" && $3 == "show" ]]; then
  if [[ -f $FIXTURE_DIR/addr-$4.json ]]; then
    cat "$FIXTURE_DIR/addr-$4.json"
  else
    printf '[]\n'
  fi
  exit 0
fi
if [[ $1 == "-j" && $2 == "route" && $3 == "get" ]]; then
  cat "$FIXTURE_DIR/route-get.json"
  exit 0
fi
if [[ $1 == "route" && $2 == "get" ]]; then
  cat "$FIXTURE_DIR/route-get.txt"
  exit 0
fi
if [[ $1 == "-4" && $2 == "-j" && $3 == "route" && $4 == "show" && $5 == "table" && $6 == "all" ]]; then
  cat "$FIXTURE_DIR/route-all.json"
  exit 0
fi
if [[ $1 == "-j" && $2 == "-d" && $3 == "link" && $4 == "show" && $5 == "dev" ]]; then
  if [[ $6 == "wg0" ]]; then
    printf '[{"linkinfo":{"info_kind":"wireguard"}}]\n'
  else
    printf '[{}]\n'
  fi
  exit 0
fi
echo "unexpected ip invocation: $*" >&2
exit 1
SH

cat >"$fake_bin/nmcli" <<'SH'
#!/bin/bash
if [[ $1 == "-t" && $2 == "-f" && $3 == "GENERAL.STATE,GENERAL.CONNECTION" ]]; then
  printf 'GENERAL.STATE:100 (connected)\nGENERAL.CONNECTION:Cafe\n'
  exit 0
fi
if [[ $1 == "-t" && $2 == "-f" && $3 == "IN-USE,SIGNAL" ]]; then
  printf '*:70\n'
  exit 0
fi
if [[ $1 == "-t" && $2 == "-f" && $3 == "DEVICE,TYPE,STATE" ]]; then
  printf '%s\n' "${NM_DEVICES:-}"
  exit 0
fi
echo "unexpected nmcli invocation: $*" >&2
exit 1
SH

cat >"$fake_bin/iw" <<'SH'
#!/bin/bash
printf 'Connected to aa:bb:cc:dd:ee:ff (on %s)\n\tSSID: Cafe\n\tfreq: 5220\n\tsignal: -74 dBm\n\ttx bitrate: 260.0 MBit/s\n' "$2"
SH

cat >"$fake_bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
[[ $1 == "ping" ]] && exit 1
exit 0
SH

chmod +x "$fake_bin"/*

# shellcheck source=bin/omarchy-network-status
source "$ROOT/bin/omarchy-network-status"

value_of() {
  local key=$1 text=$2
  awk -F'\t' -v key="$key" '$1 == key { print substr($0, index($0, "\t") + 1); exit }' <<<"$text"
}

write_route_get() {
  local dev=$1 gw=$2 src=$3
  if [[ -n $gw ]]; then
    printf '1.1.1.1 via %s dev %s src %s\n' "$gw" "$dev" "$src" >"$fixture/route-get.txt"
    jq -n --arg dev "$dev" --arg gw "$gw" --arg src "$src" \
      '[{dev:$dev,gateway:$gw,prefsrc:$src}]' >"$fixture/route-get.json"
  else
    printf '1.1.1.1 dev %s src %s\n' "$dev" "$src" >"$fixture/route-get.txt"
    jq -n --arg dev "$dev" --arg src "$src" \
      '[{dev:$dev,prefsrc:$src}]' >"$fixture/route-get.json"
  fi
}

run_main() {
  : >"$ip_log"
  PATH="$fake_bin:$PATH" IP_LOG="$ip_log" FIXTURE_DIR="$fixture" \
    OMARCHY_NET_CLASS_PATH="$fake_sys" NM_DEVICES="${NM_DEVICES:-}" "$@"
}

assert_value() {
  local text=$1 key=$2 expected=$3 description=$4 actual
  actual=$(value_of "$key" "$text")
  [[ $actual == "$expected" ]] || fail "$description" "expected $key '$expected', got '$actual'"
  pass "$description"
}

assert_absent() {
  local text=$1 key=$2 description=$3
  if awk -F'\t' -v key="$key" '$1 == key { found = 1 } END { exit found ? 0 : 1 }' <<<"$text"; then
    fail "$description" "$(value_of "$key" "$text")"
  fi
  pass "$description"
}

# Wi-Fi with no tunnel keeps today's route-get result and does not walk
# every routing table.
write_route_get wlp0s20f3 192.168.0.1 192.168.0.82
printf '[]\n' >"$fixture/route-all.json"
NM_DEVICES=""
short=$(run_main main)
verbose=$(run_main main --verbose)
[[ $short == $'wifi\tCafe\t70\t5220' ]] || fail "wifi status names the network" "$short"
pass "wifi status names the network"
assert_value "$verbose" iface wlp0s20f3 "wifi verbose reports the wireless device"
assert_value "$verbose" ip 192.168.0.82 "wifi verbose reports the address from the route"
assert_value "$verbose" gateway 192.168.0.1 "wifi verbose reports the gateway"
assert_value "$verbose" type wifi "wifi verbose reports wifi"
assert_absent "$verbose" speed "wifi verbose has no ethernet speed"
if grep -q "table all" "$ip_log"; then
  fail "wifi verbose does not scan every routing table" "$(cat "$ip_log")"
fi
pass "wifi verbose does not scan every routing table"

# The reported bug: policy routing makes the probe come back on tun0, whose
# sysfs speed is 10000, while the Wi-Fi default route is still there.
write_route_get tun0 "" 100.64.0.6
cat >"$fixture/route-all.json" <<'JSON'
[
  {"dst":"default","dev":"tun0","table":"evpnWgrt"},
  {"dst":"default","dev":"lo","metric":32000,"type":"blackhole","table":"evpnFwdrt"},
  {"dst":"default","dev":"wlp0s20f3","gateway":"192.168.0.1","prefsrc":"192.168.0.82","metric":20600}
]
JSON
short=$(run_main main)
verbose=$(run_main main --verbose)
[[ $short == $'wifi\tCafe\t70\t5220' ]] || fail "vpn status stays on wifi" "$short"
pass "vpn status stays on wifi"
assert_value "$verbose" iface wlp0s20f3 "vpn verbose reports wifi, not the tunnel"
assert_value "$verbose" ip 192.168.0.82 "vpn verbose reports the lan address"
assert_value "$verbose" prefix 24 "vpn verbose reports the lan prefix"
assert_value "$verbose" gateway 192.168.0.1 "vpn verbose reports the lan gateway"
assert_value "$verbose" type wifi "vpn verbose reports wifi"
assert_value "$verbose" ssid Cafe "vpn verbose reports the ssid"
assert_value "$verbose" rx_bytes 111 "vpn verbose counts the wifi interface"
assert_absent "$verbose" speed "vpn verbose does not report the tunnel speed"

# WireGuard has no tun_flags. Ethernet at a better metric wins over Wi-Fi,
# and the speed is the NIC's, not the tunnel's 10000.
write_route_get wg0 "" 10.8.0.2
cat >"$fixture/route-all.json" <<'JSON'
[
  {"dst":"default","dev":"wg0"},
  {"dst":"default","dev":"wlp0s20f3","gateway":"192.168.0.1","prefsrc":"192.168.0.82","metric":600},
  {"dst":"default","dev":"enp1s0","gateway":"10.0.0.1","prefsrc":"10.0.0.20","metric":100}
]
JSON
short=$(run_main main)
verbose=$(run_main main --verbose)
[[ $short == $'ethernet\tenp1s0\t\t' ]] || fail "wireguard status follows the ethernet route" "$short"
pass "wireguard status follows the ethernet route"
assert_value "$verbose" iface enp1s0 "wireguard verbose reports ethernet"
assert_value "$verbose" ip 10.0.0.20 "wireguard verbose reports the ethernet address"
assert_value "$verbose" gateway 10.0.0.1 "wireguard verbose reports the ethernet gateway"
assert_value "$verbose" type ethernet "wireguard verbose reports ethernet"
assert_value "$verbose" speed 2500 "wireguard verbose reports the nic speed"
assert_value "$verbose" duplex full "wireguard verbose reports duplex"
assert_value "$verbose" rx_bytes 333 "wireguard verbose counts the ethernet interface"

# An unplugged link and a lower metric in another table cannot displace
# a live main-table default. Multipath routes carry devices on their next hops.
cat >"$fixture/route-all.json" <<'JSON'
[
  {"dst":"default","dev":"enp9s0","flags":["linkdown"],"metric":50},
  {"dst":"default","dev":"wlp0s20f3","table":"200"},
  {"dst":"default","metric":100,"prefsrc":"10.0.0.200","nexthops":[
    {"dev":"enp9s0","flags":["dead"]},
    {"dev":"enp1s0","gateway":"10.0.0.129"}
  ]}
]
JSON
verbose=$(run_main main --verbose)
assert_value "$verbose" iface enp1s0 "wireguard follows a live main-table next hop"
assert_value "$verbose" gateway 10.0.0.129 "wireguard reports the selected next hop gateway"
assert_value "$verbose" ip 10.0.0.200 "wireguard reports the route's preferred source"
assert_value "$verbose" prefix 25 "wireguard reports the preferred source's prefix"

# Tap is ARPHRD_ETHER plus tun_flags. The type alone would miss it and the
# panel would show the tap's placeholder speed.
write_route_get tap0 "" 10.8.0.2
cat >"$fixture/route-all.json" <<'JSON'
[
  {"dst":"default","dev":"tap0"},
  {"dst":"default","dev":"wlp0s20f3","gateway":"192.168.0.1","prefsrc":"192.168.0.82","metric":600}
]
JSON
verbose=$(run_main main --verbose)
assert_value "$verbose" iface wlp0s20f3 "tap verbose reports wifi"
assert_absent "$verbose" speed "tap verbose does not report the tap speed"

# The tunnel replaced the physical default. NetworkManager still has Wi-Fi.
write_route_get tun0 "" 100.64.0.6
cat >"$fixture/route-all.json" <<'JSON'
[{"dst":"default","dev":"tun0"}]
JSON
NM_DEVICES=$'enp9s0:ethernet:disconnected\nwlp0s20f3:wifi:connected\ntun0:tun:unmanaged'
verbose=$(run_main main --verbose)
assert_value "$verbose" iface wlp0s20f3 "vpn without a physical default uses the connected wifi device"
assert_value "$verbose" ip 192.168.0.82 "vpn without a physical default reads the wifi address"
assert_value "$verbose" gateway "" "vpn without a physical default has no gateway to invent"
assert_value "$verbose" type wifi "vpn without a physical default still reports wifi"

# Nothing but the tunnel. Describe it, and do not turn speed 10000 into 10gbit.
NM_DEVICES=$'tun0:tun:unmanaged\nlo:loopback:connected (externally)'
verbose=$(run_main main --verbose)
assert_value "$verbose" iface tun0 "tunnel alone stays the reported device"
assert_value "$verbose" ip 100.64.0.6 "tunnel alone reports the tunnel address"
assert_value "$verbose" type ethernet "tunnel alone keeps the ethernet kind"
assert_absent "$verbose" speed "tunnel alone does not report a placeholder speed"
assert_absent "$verbose" duplex "tunnel alone does not report a placeholder duplex"

# A point-to-point physical default has a source and no gateway. An empty
# field must stay empty, or the source address is reported as the gateway.
write_route_get tun0 "" 100.64.0.6
cat >"$fixture/route-all.json" <<'JSON'
[
  {"dst":"default","dev":"tun0"},
  {"dst":"default","dev":"wlp0s20f3","prefsrc":"192.168.0.82","metric":600}
]
JSON
NM_DEVICES=""
verbose=$(run_main main --verbose)
assert_value "$verbose" iface wlp0s20f3 "gateway-less default stays on wifi"
assert_value "$verbose" ip 192.168.0.82 "gateway-less default keeps the source address"
assert_value "$verbose" gateway "" "gateway-less default does not invent a gateway"

# PPP is the uplink for PPPoE and mobile. Another connected Wi-Fi route
# must not replace it, and the lookup must not walk every table.
write_route_get ppp0 100.64.0.1 100.64.0.2
cat >"$fixture/route-all.json" <<'JSON'
[
  {"dst":"default","dev":"ppp0","gateway":"100.64.0.1","prefsrc":"100.64.0.2","metric":10},
  {"dst":"default","dev":"wlp0s20f3","gateway":"192.168.0.1","prefsrc":"192.168.0.82","metric":600}
]
JSON
verbose=$(run_main main --verbose)
assert_value "$verbose" iface ppp0 "ppp stays the reported uplink"
assert_value "$verbose" ip 100.64.0.2 "ppp reports its own address"
assert_value "$verbose" gateway 100.64.0.1 "ppp reports its own gateway"
if grep -q "table all" "$ip_log"; then
  fail "ppp does not scan every routing table" "$(cat "$ip_log")"
fi
pass "ppp does not scan every routing table"

# Raw-IP modems have the same hardware type as WireGuard.
write_route_get wwan0 "" 100.64.0.3
verbose=$(run_main main --verbose)
assert_value "$verbose" iface wwan0 "a raw-IP modem stays the reported uplink"
if grep -q "table all" "$ip_log"; then
  fail "raw-IP modem does not scan every routing table" "$(cat "$ip_log")"
fi
pass "raw-IP modem does not scan every routing table"

status=0
run_main main --nope >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "unknown argument is rejected" "exit $status"
pass "unknown argument is rejected"
