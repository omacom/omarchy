#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
script="$repo_root/bin/omarchy-dns"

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
  echo "FAIL: expected searches=home.arpa,example.com in $NM_DNS_CONF" >&2
  cat "$NM_DNS_CONF" >&2
  exit 1
fi
if ! grep -Fxq 'servers=1.1.1.1,1.0.0.1' "$NM_DNS_CONF"; then
  echo "FAIL: expected servers=1.1.1.1,1.0.0.1 in $NM_DNS_CONF" >&2
  exit 1
fi

# Test write_networkmanager_dns without search domains omits searches=.
write_networkmanager_dns "8.8.8.8" ""
if grep -q '^searches=' "$NM_DNS_CONF"; then
  echo "FAIL: did not expect searches= when no search domains are configured" >&2
  cat "$NM_DNS_CONF" >&2
  exit 1
fi

echo "PASS: dns-search-domain write_networkmanager_dns"

# Test collect_connection_dns_searches deduplication and type filtering.
stub_bin="$tmpdir/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/nmcli" <<'STUB'
#!/usr/bin/env bash
if [[ "$*" == "-t -f UUID,TYPE connection show" ]]; then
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
  echo "FAIL: expected '$expected', got '$got'" >&2
  exit 1
fi

echo "PASS: dns-search-domain collect_connection_dns_searches"
