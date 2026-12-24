#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! unshare --user --map-root-user --mount true 2>/dev/null; then
  pass "no unprivileged user namespace; skipping the DNS provider checks"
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

# What an older Omarchy left behind, plus settings of the administrator's.
main=$'[Resolve]\nDNS=1.1.1.1#cloudflare-dns.com\nDNSSEC=yes\nDNSOverTLS=yes\n'
printf '%s' "$main" >"$tmp/systemd/resolved.conf"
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
done
pass "every provider writes and reports its own drop-in"

[[ $(<"$tmp/systemd/resolved.conf")$'\n' == "$main" ]] || fail "resolved.conf stays as the administrator left it"
pass "resolved.conf stays as the administrator left it"
