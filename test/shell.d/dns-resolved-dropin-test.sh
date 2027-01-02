#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! unshare --user --map-root-user --mount true 2>/dev/null; then
  skip "no unprivileged user namespace for the DNS provider checks"
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp"/{systemd,nm,bin}
printf '#!/bin/bash\nexit 0\n' | tee "$tmp/bin/nmcli" >"$tmp/bin/systemctl"
chmod +x "$tmp"/bin/*

# omarchy-dns as root on a private /etc, without the real nmcli and systemctl.
dns() {
  unshare --user --map-root-user --mount bash -c '
    mount --bind "$1/systemd" /etc/systemd
    mount --bind "$1/nm" /etc/NetworkManager
    mount --bind "$1/bin/nmcli" /usr/bin/nmcli
    mount --bind "$1/bin/systemctl" /usr/bin/systemctl
    shift
    exec bash "$@"
  ' _ "$tmp" "$ROOT/bin/omarchy-dns" "$@"
}

# Even a familiar fallback can belong to the administrator.
dnspod='FallbackDNS=119.29.29.29#dot.pub 1.12.12.12#dot.pub'
quad9='FallbackDNS=9.9.9.9#dns.quad9.net 149.112.112.112#dns.quad9.net 2620:fe::fe#dns.quad9.net 2620:fe::9#dns.quad9.net'
main=$'[Resolve]\nDNS=1.1.1.1#cloudflare-dns.com\nDNSSEC=yes\nDNSOverTLS=yes\n'
conf="$tmp/systemd/resolved.conf"
main+="$dnspod"$'\n'
printf '%s' "$main" >"$conf"
dropin="$tmp/systemd/resolved.conf.d/20-omarchy-dns.conf"

[[ $(dns) == "Cloudflare" ]] || fail "servers in resolved.conf are still reported"
pass "servers in resolved.conf are still reported"

for provider in Google AliDNS DHCP Cloudflare Custom; do
  dns "$provider" <<<"192.168.1.1" >/dev/null
  # The NetworkManager file answers first, so ask resolved's on its own too.
  rm -f "$tmp"/nm/conf.d/*
  [[ $(dns) == "$provider" ]] || fail "$provider is reported after choosing it" "$(dns)"
  [[ $(sed -n 2p "$dropin") == "DNS=" ]] || fail "$provider empties the older server list" "$(<"$dropin")"
  grep -q '^DNSOverTLS=' "$dropin" || fail "$provider sets its own DNSOverTLS" "$(<"$dropin")"
  case "$provider" in
  AliDNS) fallback=$dnspod ;;
  DHCP) fallback="" ;;
  *) fallback=$quad9 ;;
  esac
  [[ -z $fallback ]] || fallback=$'FallbackDNS=\n'"$fallback"
  [[ $(awk '/^FallbackDNS=/' "$dropin") == "$fallback" ]] || fail "$provider uses the expected fallback" "$(<"$dropin")"
done
pass "every provider writes and reports its own drop-in"

[[ $(<"$conf")$'\n' == "$main" ]] || fail "provider switches preserve a customized resolved.conf" "$(<"$conf")"
pass "provider switches preserve a customized resolved.conf"

rm -f "$dropin"
printf '[Resolve]\nFallbackDNS=9.9.9.9 149.112.112.112\n' >"$conf"
dns DHCP
grep -Fxq 'FallbackDNS=9.9.9.9 149.112.112.112' "$conf" || fail "DHCP keeps a standalone Quad9 fallback"
pass "DHCP keeps a standalone Quad9 fallback"

# An older AliDNS selection, with an administrator's settings appended.
rm -f "$dropin"
servers='DNS=223.5.5.5#dns.alidns.com 223.6.6.6#dns.alidns.com 2400:3200::1#dns.alidns.com 2400:3200:baba::1#dns.alidns.com'
printf '%s\n' '[Resolve]' "$servers" "$dnspod" DNSOverTLS=opportunistic DNSSEC=yes >"$conf"
dns DHCP
[[ $(<"$conf") == "$(printf '%s\n' '[Resolve]' "$servers" DNSOverTLS=opportunistic DNSSEC=yes)" ]] ||
  fail "resolved.conf only loses the fallback an older Omarchy left" "$(<"$conf")"
pass "resolved.conf only loses the fallback an older Omarchy left"

# A Custom file alone looks identical to a hand-written configuration.
custom=$(printf '%s\n' '[Resolve]' DNS=192.0.2.1 "$quad9" DNSSEC=yes)
printf '%s\n' "$custom" >"$conf"
rm -f "$dropin"
dns Google
dns DHCP
[[ $(<"$conf") == "$custom" ]] || fail "DHCP keeps Quad9 without a matching managed profile" "$(<"$conf")"
pass "DHCP keeps Quad9 without a matching managed profile"

# The first switch replaces the NetworkManager file identifying old Custom DNS.
dns Custom <<<"192.0.2.1" >/dev/null
rm -f "$dropin"
dns Google
dns DHCP
[[ $(<"$conf") == $'[Resolve]\nDNS=192.0.2.1\nDNSSEC=yes' ]] ||
  fail "switching away from Custom removes only its old fallback" "$(<"$conf")"
pass "switching away from Custom removes only its old fallback"
