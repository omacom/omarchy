#!/bin/bash

# omarchy-screen-machines: which machines are offered, and under which name.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

TAB=$'\t'
export HOME="$WORKDIR/home"
export XDG_RUNTIME_DIR="$WORKDIR/run"
mkdir -m 700 "$XDG_RUNTIME_DIR"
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

cat >>"$HOME/.ssh/config" <<'CONFIG'
Host forwarded
  HostName 100.64.0.3
  Port 2222
Host forwarded-again
  HostName lap.tail1234.ts.net
  Port 2222
CONFIG
expect "a tailnet gateway keeps distinct ports and folds equivalent IP and DNS routes" \
  "$(list | grep '^forwarded')" "forwarded${TAB}tailnet"

touch "$WORKDIR/no-tailscale"
mv "$HOME/.ssh/config" "$HOME/.ssh/config.off"
status=0
list --pick Control >/dev/null || status=$?
expect "--pick with nothing to offer fails" "$status" "1"
[[ $(<"$WORKDIR/notifications") == *"$("$ROOT/bin/omarchy-i18n" screen.noMachines)"* ]] || fail "and says why"
pass "and says why"

# Count real OpenSSH lookups without replacing its config parser.
cat >"$WORKDIR/bin/ssh" <<'SH'
#!/bin/bash
echo lookup >>"$XDG_RUNTIME_DIR/lookups"
[[ ! -e $XDG_RUNTIME_DIR/fail-ssh ]] || exit 1
exec /usr/bin/ssh "$@"
SH
chmod +x "$WORKDIR/bin/ssh"

config="$HOME/.ssh/config"
echo 'Host laptop
  HostName 100.64.0.3' >"$config"
expect "a cold lookup offers the ssh alias" "$(list)" "laptop${TAB}ssh"
rm "$WORKDIR/no-tailscale"
: >"$XDG_RUNTIME_DIR/lookups"
[[ $(list) == "laptop${TAB}tailnet"* ]] || fail "a warm lookup still checks which peers are online"
[[ ! -s $XDG_RUNTIME_DIR/lookups ]] || fail "unchanged routes should not need ssh -G"
pass "reuse ssh routes but refresh the tailnet"

touch "$WORKDIR/no-tailscale"
echo 'Host server
  HostName 100.64.0.3' >"$config"
expect "a same-size edit replaces cached aliases" "$(list)" "server${TAB}ssh"

echo "Include $HOME/.ssh/conf.d/*.conf" >"$config"
expect "read an included alias" "$(list)" "incbox${TAB}ssh"
echo 'Host newbox' >"$HOME/.ssh/conf.d/extra.conf"
expect "included files can change without touching the main config" "$(list)" "newbox${TAB}ssh"

# Even in a subdirectory, relative user includes start at ~/.ssh.
mkdir -p "$HOME/.ssh/lab hosts" "$HOME/.ssh/conf.d/lab hosts"
echo 'Include "lab hosts/*.conf"' >"$HOME/.ssh/conf.d/extra.conf"
echo 'Host nested' >"$HOME/.ssh/lab hosts/node.conf"
echo 'Host decoy' >"$HOME/.ssh/conf.d/lab hosts/node.conf"
expect "nested includes use the user SSH directory" "$(list)" "nested${TAB}ssh"

echo 'Host desk
Match all
  Port 2222' >"$config"
list >/dev/null
: >"$XDG_RUNTIME_DIR/lookups"
list >/dev/null
[[ -s $XDG_RUNTIME_DIR/lookups ]] || fail "Match conditions must be reevaluated"
pass "Match conditions are checked on every invocation"

echo 'Host one two
  HostName shared.example.org' >"$config"
touch "$XDG_RUNTIME_DIR/fail-ssh"
list >/dev/null
rm "$XDG_RUNTIME_DIR/fail-ssh"
expect "failed lookups are retried so aliases can collapse again" "$(list)" "one${TAB}ssh"
