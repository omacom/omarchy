#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

script="$ROOT/bin/omarchy-dns"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

# Extract only function definitions so we can test them without running as root.
funcs="$tmpdir/funcs.sh"
awk '/^usage\(\) \{/{exit} {print}' "$script" >"$funcs"

# shellcheck source=/dev/null
source "$funcs"

NM_DNS_CONF="$tmpdir/20-omarchy-dns.conf"

# Test write_networkmanager_dns with search domains.
write_networkmanager_dns "1.1.1.1,1.0.0.1" "home.arpa,example.com"
if ! grep -Fxq 'searches=home.arpa,example.com' "$NM_DNS_CONF"; then
  fail "searches= is written to the drop-in" "$(<"$NM_DNS_CONF")"
fi
if ! grep -Fxq 'servers=1.1.1.1,1.0.0.1' "$NM_DNS_CONF"; then
  fail "servers= is written to the drop-in" "$(<"$NM_DNS_CONF")"
fi

# Test write_networkmanager_dns without search domains omits searches=.
write_networkmanager_dns "8.8.8.8" ""
if grep -q '^searches=' "$NM_DNS_CONF"; then
  fail "searches= is omitted without search domains" "$(<"$NM_DNS_CONF")"
fi

pass "search domains are written to the drop-in only when present"

# Test collect_connection_dns_searches deduplication, type filtering, and
# active-only collection: disconnected profiles must not contribute domains.
stub_bin="$tmpdir/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/nmcli" <<'STUB'
#!/bin/bash
if [[ "$*" == "-t -f UUID,TYPE connection show --active" ]]; then
  printf '%s\n' \
    "uuid-eth:802-3-ethernet" \
    "uuid-wifi:802-11-wireless" \
    "uuid-vpn:vpn"
elif [[ "$*" == "-t -f UUID,TYPE connection show" ]]; then
  printf '%s\n' \
    "uuid-eth:802-3-ethernet" \
    "uuid-wifi:802-11-wireless" \
    "uuid-vpn:vpn"
elif [[ "$*" == "-g ipv4.dns-search,ipv6.dns-search connection show uuid-eth" ]]; then
  printf '%s\n' "home.arpa;corp.local" ""
elif [[ "$*" == "-g ipv4.dns-search,ipv6.dns-search connection show uuid-wifi" ]]; then
  printf '%s\n' "home.arpa,example.com" "lab.local"
elif [[ "$*" == "-g ipv4.dns-search,ipv6.dns-search connection show uuid-vpn" ]]; then
  printf '%s\n' "ignored.vpn" ""
fi
STUB
chmod +x "$stub_bin/nmcli"

got=$(PATH="$stub_bin:$PATH" collect_connection_dns_searches)
expected="home.arpa,corp.local,example.com,lab.local"
if [[ $got != "$expected" ]]; then
  fail "search domains are deduplicated and filtered by type" "expected '$expected', got '$got'"
fi

pass "search domains are deduplicated and filtered by type"

# A disconnected profile must never be read, even for its search domains.
cat >"$stub_bin/nmcli" <<'STUB'
#!/bin/bash
if [[ "$*" == "-t -f UUID,TYPE connection show --active" ]]; then
  printf '%s\n' "uuid-eth:802-3-ethernet"
elif [[ "$*" == "-g ipv4.dns-search,ipv6.dns-search connection show uuid-eth" ]]; then
  printf '%s\n' "home.arpa" ""
else
  echo "unexpected nmcli call: $*" >&2
  exit 1
fi
STUB
chmod +x "$stub_bin/nmcli"

got=$(PATH="$stub_bin:$PATH" collect_connection_dns_searches)
if [[ $got != "home.arpa" ]]; then
  fail "only active connections contribute search domains" "expected 'home.arpa', got '$got'"
fi

pass "only active connections contribute search domains"
