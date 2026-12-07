#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

STATUS="$ROOT/bin/omarchy-network-status"

# Load the address classifier and probe selection on their own, so the
# reachability rules can be checked without any real network.
eval "$(sed -n '/^is_public_ipv4()/,/^}$/p' "$STATUS")"
eval "$(sed -n '/^configured_dns_servers()/,/^}$/p' "$STATUS")"
eval "$(sed -n '/^internet_probes()/,/^}$/p' "$STATUS")"

fallback_probes=(1.1.1.1 8.8.8.8 9.9.9.9)
max_probes=3

for ip in 8.8.8.8 1.0.0.1 208.67.222.222 172.15.0.1 172.32.0.1 192.169.0.1 100.63.0.1 198.17.0.1 198.20.0.1; do
  is_public_ipv4 "$ip" || fail "public address is usable as a probe: $ip"
done
pass "public addresses are usable as probes"

# A resolver on the LAN, on loopback, behind a fake-IP proxy, or outside
# unicast IPv4 proves nothing about internet reachability.
for ip in 127.0.0.53 192.168.1.4 10.0.0.1 172.16.5.5 172.31.255.1 169.254.1.1 \
  100.64.0.1 198.18.0.2 198.19.255.1 0.0.0.0 224.0.0.1 2001:4860:4860::8888 999.1.1.1 8.8.8 abc ""; do
  ! is_public_ipv4 "$ip" || fail "address is rejected as a probe: ${ip:-<empty>}"
done
pass "non-public and malformed addresses are rejected as probes"

# A stub dir whose resolvectl reports the given DNS servers, so the probe set
# never depends on the host's resolver configuration.
make_stub_dir() {
  local dns_output=$1 stub

  stub=$(mktemp -d)
  cat >"$stub/resolvectl" <<EOF
#!/bin/bash
[[ \$1 == "dns" ]] && cat <<'DNS'
$dns_output
DNS
EOF
  chmod +x "$stub/resolvectl"
  printf '%s' "$stub"
}

probes_for() {
  local dns_output=$1 stub probes

  stub=$(make_stub_dir "$dns_output")
  probes=$(PATH="$stub:$PATH" bash -c "$(declare -f is_public_ipv4 configured_dns_servers internet_probes)
    fallback_probes=(1.1.1.1 8.8.8.8 9.9.9.9)
    max_probes=3
    internet_probes" | tr '\n' ' ')
  rm -rf "$stub"
  printf '%s' "${probes% }"
}

# Configured resolvers that all ignore ICMP must not crowd out every fallback,
# so one slot is always kept for a fixed fallback address.
probes=$(probes_for 'Global: 8.8.8.8 8.8.4.4 9.9.9.9')
[[ $probes == "8.8.8.8 8.8.4.4 1.1.1.1" ]] ||
  fail "configured public resolvers are probed, with one slot reserved for a fallback" "got: $probes"
pass "configured public resolvers are probed, with one slot reserved for a fallback"

# `omarchy dns Cloudflare` configures DNS-over-TLS servers, which resolvectl
# prints with their server name attached, as it does a port or an interface.
probes=$(probes_for 'Global: 1.1.1.1#cloudflare-dns.com 1.0.0.1#cloudflare-dns.com 2606:4700:4700::1111#cloudflare-dns.com')
[[ $probes == "1.1.1.1 1.0.0.1 8.8.8.8" ]] || fail "configured DNS-over-TLS resolvers are probed" "got: $probes"
probes=$(probes_for 'Link 2 (eth0): 8.8.4.4:9953 9.9.9.9%eth0 149.112.112.112:853#dns.quad9.net')
[[ $probes == "8.8.4.4 9.9.9.9 1.1.1.1" ]] || fail "resolvers with a port or interface are probed" "got: $probes"
pass "configured resolvers are probed whatever resolvectl appends to them"

# `omarchy dns DHCP` typically yields a resolver inside the LAN. Probing it
# would report the internet as reachable whenever the router is up.
[[ $(probes_for 'Link 2 (wlp3s0): 192.168.1.4') == "1.1.1.1 8.8.8.8 9.9.9.9" ]] ||
  fail "a LAN-only resolver falls back to public probes" "got: $(probes_for 'Link 2 (wlp3s0): 192.168.1.4')"
pass "a LAN-only resolver falls back to public probes"

[[ $(probes_for 'Global: 2001:4860:4860::8888') == "1.1.1.1 8.8.8.8 9.9.9.9" ]] ||
  fail "IPv6-only resolvers fall back to public probes"
pass "IPv6-only resolvers fall back to public probes"

# The whole point: more than one address, so a network that blocks a single
# well-known resolver does not read as an outage.
probes=$(probes_for 'Global: 1.1.1.1 1.0.0.1')
(( $(wc -w <<<"$probes") > 1 )) || fail "more than one address is probed" "got: $probes"
pass "more than one address is probed"

eval "$(sed -n '/^ping_latency_ms()/,/^}$/p' "$STATUS")"
eval "$(sed -n '/^ping_internet_ms()/,/^}$/p' "$STATUS")"

# One blocked address must not hide the others: the best answer wins.
stub=$(make_stub_dir "")
cat >"$stub/ping" <<'PING'
#!/bin/bash
host=${!#}
case $host in
  8.8.8.8) echo "64 bytes from $host: icmp_seq=1 ttl=64 time=23.4 ms" ;;
  9.9.9.9) echo "64 bytes from $host: icmp_seq=1 ttl=64 time=9.8 ms" ;;
  *) exit 1 ;;
esac
PING
chmod +x "$stub/ping"
workdir=$(mktemp -d)
result=$(PATH="$stub:$PATH" ping_internet_ms "$workdir")
rm -rf "$stub" "$workdir"
[[ $result == "9.8" ]] || fail "the lowest latency among answering probes is reported" "got: $result"
pass "the lowest latency among answering probes is reported"

# An unreachable internet must still report as unreachable.
stub=$(make_stub_dir "")
cat >"$stub/ping" <<'PING'
#!/bin/bash
host=${!#}
if [[ $host == 192.168.1.1 ]]; then
  echo "64 bytes from $host: icmp_seq=1 ttl=64 time=1.23 ms"
  exit 0
fi
exit 1
PING
chmod +x "$stub/ping"
workdir=$(mktemp -d)
result=$(PATH="$stub:$PATH" ping_internet_ms "$workdir")
rm -rf "$stub" "$workdir"
[[ -z $result ]] || fail "an unreachable internet reports no latency" "got: $result"
pass "an unreachable internet reports no latency"
