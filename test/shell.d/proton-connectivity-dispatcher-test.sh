#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

hook="$ROOT/etc/NetworkManager/dispatcher.d/90-omarchy-proton-connectivity"
[[ -x $hook ]] || fail "the dispatcher script is executable"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mkdir -p "$tmpdir/bin" "$tmpdir/proton"
ln -s /usr/bin/true "$tmpdir/proton/protonvpn"
printf '#!/bin/bash\necho "${!#}" >>"%s"\n' "$tmpdir/calls" >"$tmpdir/bin/busctl"
chmod +x "$tmpdir/bin/busctl"

# expect <description> <value set, or empty> <interface> <action> [other interfaces...]
expect() {
  local description="$1" expected="$2" iface="$3" action="$4" name
  shift 4
  rm -rf "$tmpdir/net"
  mkdir -p "$tmpdir/net/eth0/device" "$tmpdir/net/wlan0/device" "$tmpdir/net/$iface"
  for name in "$@"; do mkdir -p "$tmpdir/net/$name"; done
  : >"$tmpdir/calls"
  PATH="$path" OMARCHY_SYS_CLASS_NET="$tmpdir/net" /bin/bash "$hook" "$iface" "$action"
  [[ $(<"$tmpdir/calls") == "$expected" ]] ||
    fail "$description" "expected: ${expected:-nothing}; set: $(<"$tmpdir/calls")"
  pass "$description"
}

path="$tmpdir/bin:$tmpdir/proton"
expect "the check stays off while the kill switch outlives the tunnel" "" proton0 down pvpnksintrf0
expect "the check comes back with Proton's last interface gone" true pvpnksintrf0 down
expect "the check is off while the kill switch is up" false pvpnksintrf0 up
expect "Wi-Fi coming up repairs a check left off" true wlan0 up
expect "Wi-Fi coming up under a permanent kill switch leaves it off" "" wlan0 up pvpnksintrf1
DEVICE_IFACE=eth0 expect "PPPoE repairs the check through its Ethernet device" true ppp0 up
expect "virtual links do not repair the check" "" docker0 up

path="$tmpdir/bin"
expect "without Proton installed the check is left alone" "" wlan0 up
expect "a matching interface alone cannot disable checks" "" proton0 up
expect "a matching interface alone cannot enable checks" "" proton0 down
