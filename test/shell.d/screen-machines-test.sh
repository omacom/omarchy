#!/bin/bash

# omarchy-screen-machines: which machines are offered, and under which name.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

TAB=$'\t'
export HOME="$WORKDIR/home"
mkdir -p "$WORKDIR/bin" "$HOME/.ssh/conf.d"

expect() {
  [[ $2 == "$3" ]] || fail "$1" "expected: $3"$'\n'"     got: $2"
  pass "$1"
}

tailnet() {
  cat >"$WORKDIR/tailscale.json" <<JSON
{
  "MagicDNSSuffix": "tail1234.ts.net",
  "CurrentTailnet": {"MagicDNSEnabled": $1, "MagicDNSSuffix": "tail1234.ts.net"},
  "Self": {"HostName": "Here", "DNSName": "here.tail1234.ts.net.", "TailscaleIPs": ["100.64.0.1"], "OS": "linux", "Online": true},
  "Peer": {
    "a": {"ID": "p1", "HostName": "desk", "DNSName": "desk.tail1234.ts.net.", "TailscaleIPs": ["100.64.0.2"], "OS": "linux", "Online": true},
    "b": {"ID": "p2", "HostName": "lap", "DNSName": "lap.tail1234.ts.net.", "TailscaleIPs": ["100.64.0.3"], "OS": "linux", "Online": true},
    "c": {"ID": "p3", "HostName": "phone", "DNSName": "phone.tail1234.ts.net.", "TailscaleIPs": ["100.64.0.4"], "OS": "android", "Online": true},
    "d": {"ID": "p4", "HostName": "attic", "DNSName": "attic.tail1234.ts.net.", "TailscaleIPs": ["100.64.0.5"], "OS": "linux", "Online": false},
    "e": {"ID": "p5", "HostName": "desk", "DNSName": "desk.other9999.ts.net.", "TailscaleIPs": ["100.64.0.7"], "OS": "linux", "Online": true}
  }
}
JSON
}

cat >"$HOME/.ssh/conf.d/extra.conf" <<'CONFIG'
Host=incbox
  HostName incbox.example.net
CONFIG

mkdir -p "$HOME/.ssh/quoted dir"
cat >"$HOME/.ssh/quoted dir/more.conf" <<'CONFIG'
Host quotedinc
  HostName quotedinc.example.net
CONFIG

cat >"$HOME/.ssh/config" <<'CONFIG'
Include conf.d/*.conf
Include "~/.ssh/quoted dir/*.conf"

Host *
  ServerAliveInterval 30

Host laptop
  HostName 100.64.0.3

Host attic-box
  HostName attic

Host work-desk
  HostName desk.example.org

Host server
  HostName server.example.org

Host server-again
  HostName server.example.org

Host github.com
  User git

Host me
  HostName here

Host "quotedhost"
  HostName quotedhost.example.org

Host gw-a
  HostName gateway.example.org
  Port 2222

Host gw-b
  HostName gateway.example.org
  Port 2223

Host gw-a-again
  HostName gateway.example.org
  Port 2222

Host *.lab !bad
  User someone
CONFIG

cat >"$WORKDIR/bin/hostname" <<'SH'
#!/bin/bash
echo here
SH
cat >"$WORKDIR/bin/tailscale" <<SH
#!/bin/bash
cat "$WORKDIR/tailscale.json"
SH
cat >"$WORKDIR/bin/omarchy-runs-tailscale" <<SH
#!/bin/bash
[[ ! -e "$WORKDIR/no-tailscale" ]]
SH
cat >"$WORKDIR/bin/omarchy-notification-send" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$WORKDIR/notifications"
SH
cat >"$WORKDIR/bin/omarchy-menu-select" <<SH
#!/bin/bash
printf '%s\n' "\$@" >"$WORKDIR/menu"
printf 'desk\ttailnet\n'
SH
chmod +x "$WORKDIR/bin/"*

list() {
  PATH="$WORKDIR/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-screen-machines" "$@"
}

tailnet true
expect "tailnet machines come first under their ssh name, then the other ssh hosts, quoted ones and one per port of a gateway included" "$(list)" \
  "laptop${TAB}tailnet
desk${TAB}tailnet
desk.other9999.ts.net${TAB}tailnet
incbox${TAB}ssh
quotedinc${TAB}ssh
work-desk${TAB}ssh
server${TAB}ssh
quotedhost${TAB}ssh
gw-a${TAB}ssh
gw-b${TAB}ssh"

tailnet false
[[ $(list) == *"100.64.0.2${TAB}tailnet"* ]] || fail "without MagicDNS a tailnet machine goes by its address"
pass "without MagicDNS a tailnet machine goes by its address"

touch "$WORKDIR/no-tailscale"
expect "without Tailscale the ssh hosts are listed alone" "$(list)" \
  "incbox${TAB}ssh
quotedinc${TAB}ssh
laptop${TAB}ssh
attic-box${TAB}ssh
work-desk${TAB}ssh
server${TAB}ssh
quotedhost${TAB}ssh
gw-a${TAB}ssh
gw-b${TAB}ssh"
rm "$WORKDIR/no-tailscale"

tailnet true
mkdir -p "$HOME/.local/state/omarchy/screen"
echo server >"$HOME/.local/state/omarchy/screen/last"
expect "the machine reached last time comes first" "$(list | head -n 2)" \
  "server${TAB}ssh
laptop${TAB}tailnet"
rm "$HOME/.local/state/omarchy/screen/last"

expect "--pick prints the name chosen in the menu" "$(list --pick Control)" "desk"
[[ $(<"$WORKDIR/menu") == *"laptop${TAB}tailnet"* ]] || fail "--pick offers each machine with its source"
pass "--pick offers each machine with its source"

touch "$WORKDIR/no-tailscale"
mv "$HOME/.ssh/config" "$HOME/.ssh/config.off"
status=0
list --pick Control >/dev/null || status=$?
expect "--pick with nothing to offer fails" "$status" "1"
[[ $(<"$WORKDIR/notifications") == *"$("$ROOT/bin/omarchy-i18n" screen.noMachines)"* ]] || fail "and says why"
pass "and says why"
