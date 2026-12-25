#!/bin/bash

# Integration tests for the Circle Sync plugin (~/Circle via Syncthing 2).

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_RUNTIME_DIR="$test_dir/run"
export OMARCHY_PATH="$ROOT"
export OMARCHY_CIRCLE_NO_SHELL_NOTIFY=1
export OMARCHY_CIRCLE_NO_TIMER=1

mkdir -p "$HOME/.ssh" "$XDG_RUNTIME_DIR" "$test_dir/bin"
chmod 700 "$HOME/.ssh" "$XDG_RUNTIME_DIR"

new_key() {
  local name="$1"
  ssh-keygen -q -t ed25519 -N "" -f "$test_dir/$name" >/dev/null
  awk '{ print $1 " " $2 }' "$test_dir/$name.pub"
}

self_key=$(new_key self)
peer_key=$(new_key peer)
host_key=$(new_key host)
dual_host_key=$(new_key dual_host)
cp "$test_dir/self" "$HOME/.ssh/id_ed25519"
cp "$test_dir/self.pub" "$HOME/.ssh/id_ed25519.pub"
chmod 600 "$HOME/.ssh/id_ed25519"

self_st_id="AAAAAAA-BBBBBBB-CCCCCCC-DDDDDDD-EEEEEEE-FFFFFFF-GGGGGGG-HHHHHHH"
peer_st_id="2222222-3333333-4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB"
peer3_st_id="4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB-CCCCCCC-DDDDDDD"

cat >"$test_dir/bin/syncthing" <<STUB
#!/bin/bash
case "\${1:-}" in
generate)
  home_dir=""
  while (( \$# > 0 )); do
    if [[ \$1 == "--home" ]]; then shift; home_dir="\$1"; fi
    shift
  done
  mkdir -p "\$home_dir"
  : >"\$home_dir/cert.pem"
  ;;
device-id)
  echo "$self_st_id"
  ;;
esac
STUB
cat >"$test_dir/bin/systemctl" <<STUB
#!/bin/bash
echo "\$*" >>"$test_dir/systemctl.log"
[[ \$2 != "try-restart" || ! -e "$test_dir/restart-fails" ]]
STUB
cat >"$test_dir/bin/ufw" <<'STUB'
#!/bin/bash
echo "Status: inactive"
exit 0
STUB
cat >"$test_dir/bin/pkexec" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$test_dir/bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$test_dir/bin/tailscale" <<'STUB'
#!/bin/bash
cat <<'JSON'
{
  "Self": { "HostName": "dhh-laptop", "DNSName": "dhh-laptop.tail.ts.net.", "TailscaleIPs": ["100.64.0.1"], "Online": true },
  "Peer": {
    "p1": { "HostName": "nyc-a2", "DNSName": "nyc-a2.tail.ts.net.", "OS": "linux", "TailscaleIPs": ["100.121.105.104"], "Online": true },
    "p2": { "HostName": "dual-box", "DNSName": "dual-box.tail.ts.net.", "OS": "linux", "TailscaleIPs": ["100.64.0.77"], "Online": true }
  }
}
JSON
STUB
cat >"$test_dir/bin/ssh-keyscan" <<STUB
#!/bin/bash
case "\${!#}" in
dual-box.local | 100.64.0.77) printf '%s %s\n' "\${!#}" "$dual_host_key" ;;
*) printf '%s %s\n' "\${!#}" "$host_key" ;;
esac
STUB
cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
for (( i=1; i<=\$#; i++ )); do
  arg="\${!i}"
  if [[ \$arg == "-G" ]]; then
    next=\$((i + 1))
    printf 'hostname %s\nuser dhh\nport 22\n' "\${!next}"
    exit 0
  fi
  if [[ \$arg == "-O" ]]; then exit 1; fi
done
cat >/dev/null
cat <<EOF
pubkey=$peer_key
lan_host=\${MOCK_LAN_HOST:-}
ts_ip=\${MOCK_TS_IP:-}
refresh=1
EOF
STUB
chmod +x "$test_dir/bin"/*

run_circle() {
  PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-$1" "${@:2}"
}

cfg="$HOME/.config/omarchy/circle.json"
st_cfg="$HOME/.local/state/omarchy/circle-syncthing/config.xml"

# Built-in sync.json is discovered by omarchy circle plugins.
pl_json=$(run_circle plugins --json)
jq -e 'any(.[]; .id == "sync" and .service != null)' <<<"$pl_json" >/dev/null ||
  fail "circle plugins loads built-in sync.json" "$pl_json"
pass "circle plugins loads built-in sync.json"

# What another machine says about itself in the Circle.
shares() { # name, host key, updated_at, Syncthing ID, more fields
  jq -nc --arg name "$1" --arg hk "$2" --arg pk "$peer_key" --argjson at "$3" --arg id "$4" --argjson more "${5:-{\}}" \
    '{version: 2, removed: {}, members: [{name: $name, host_key: $hk, ssh_pubkey: $pk, ssh_user: "dhh", updated_at: $at,
      shared: (if $id == "" then {} else {sync: {id: $id, port: 22737}} end)} + $more]}' | run_circle refresh --merge
}

run_circle add nyc-a2 >/dev/null 2>&1
shares nyc-a2 "$host_key" 5 "$peer_st_id" >/dev/null
[[ ! -e $st_cfg ]] || fail "nothing is set up while sync is off"
run_circle sync on >/dev/null

[[ -f $st_cfg ]] || fail "sync on creates config.xml"
[[ -d "$HOME/Circle/.stfolder" ]] || fail "sync on creates ~/Circle/.stfolder"
grep -q 'version="51"' "$st_cfg" || fail "config.xml uses Syncthing 2 version 51" "$(<"$st_cfg")"
grep -q "<device id=\"$peer_st_id\" name=\"nyc-a2\"" "$st_cfg" || fail "config.xml includes sync-scoped peer" "$(<"$st_cfg")"
grep -q "<address>tcp://100.121.105.104:22737</address>" "$st_cfg" || fail "config.xml pins peer Tailscale address and port" "$(<"$st_cfg")"
higher_id="ZZZZZZZ-3333333-4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB"
shares nyc-a2 "$host_key" 6 "$higher_id" >/dev/null
grep -A1 "<device id=\"$higher_id\" name=\"nyc-a2\"" "$st_cfg" | grep "<address>dynamic</address>" >/dev/null ||
  fail "only one machine of a pair dials the other" "$(<"$st_cfg")"
shares nyc-a2 "$host_key" 7 "$peer_st_id" >/dev/null
grep -q "<globalAnnounceEnabled>false</globalAnnounceEnabled>" "$st_cfg" || fail "config.xml disables global discovery"
grep -q "<relaysEnabled>false</relaysEnabled>" "$st_cfg" || fail "config.xml disables relays"
grep -q "<natEnabled>false</natEnabled>" "$st_cfg" || fail "config.xml disables NAT traversal"
grep -q "<unixSocketPermissions>0600</unixSocketPermissions>" "$st_cfg" || fail "config.xml locks API to 0600 Unix socket"
roster=$(jq -nc '{version: 2, members: [], removed: {}}' | run_circle refresh --merge)
jq -e --arg id "$self_st_id" 'any(.members[]; .shared.sync == {id: $id, port: 22737})' <<<"$roster" >/dev/null ||
  fail "sync on tells the Circle this machine's device ID" "$roster"
pass "sync on writes locked-down Syncthing 2 config.xml and pairs ready peers"

run_circle rename nyc-a2 tower >/dev/null
grep -q "<device id=\"$peer_st_id\" name=\"tower\"" "$st_cfg" || fail "a renamed machine keeps syncing under its new name" "$(<"$st_cfg")"
run_circle rename tower nyc-a2 >/dev/null
pass "renaming a machine keeps it syncing"

# Machines that turn sync on later, or reach us both ways, are picked up from the machine list.
shares dual-box "$dual_host_key" 5 "$peer3_st_id" '{"lan_host": "dual-box.local", "tailscale_ip": "100.64.0.77"}' >/dev/null
grep -q "<address>tcp://dual-box.local:22737</address>" "$st_cfg" || fail "Syncthing config includes LAN .local address" "$(<"$st_cfg")"
grep -q "<address>tcp://100.64.0.77:22737</address>" "$st_cfg" || fail "Syncthing config includes Tailscale address" "$(<"$st_cfg")"
: >"$test_dir/systemctl.log"
run_circle refresh >/dev/null
run_circle sync reconcile
! grep -q try-restart "$test_dir/systemctl.log" || fail "Syncthing keeps running when nothing changed"
shares dual-box "$dual_host_key" 6 "" >/dev/null
! grep -q "$peer3_st_id" "$st_cfg" || fail "a machine that turned sync off is dropped"
shares dual-box "$dual_host_key" 7 "$peer3_st_id" '{"shared": {"sync": {"id": "'"$peer3_st_id"'", "port": "1; reboot"}}}' >/dev/null
! grep -q "reboot" "$st_cfg" || fail "an invalid port is refused"
pass "machines pair and leave through the machine list"

# A machine that was removed must not stay connected because a restart failed.
shares dual-box "$dual_host_key" 8 "$peer3_st_id" >/dev/null
touch "$test_dir/restart-fails"
: >"$test_dir/systemctl.log"
run_circle remove dual-box >/dev/null 2>&1
grep -q "stop omarchy-circle-sync.service" "$test_dir/systemctl.log" || fail "Syncthing stops when it can't restart without a removed machine"
rm "$test_dir/restart-fails"
: >"$test_dir/systemctl.log"
run_circle sync reconcile
grep -q "try-restart" "$test_dir/systemctl.log" || fail "a failed restart is tried again"
pass "a removed machine can't stay connected"

# A missing ~/Circle must stay an error until sync is turned on again.
touch "$(dirname "$st_cfg")/index-v2"
rm -r "$HOME/Circle/.stfolder"
run_circle sync reconcile
[[ ! -e $HOME/Circle/.stfolder && -e $(dirname "$st_cfg")/index-v2 ]] || fail "a missing folder isn't recreated behind Syncthing's back"
run_circle sync on >/dev/null
[[ -d $HOME/Circle/.stfolder && ! -e $(dirname "$st_cfg")/index-v2 ]] || fail "turning sync on again starts a fresh folder"
pass "a missing ~/Circle never looks like deleted files"

# Removing peer drops it from config.xml and sync off preserves ~/Circle files.
run_circle remove nyc-a2 >/dev/null 2>&1
! grep -q "$peer_st_id" "$st_cfg" || fail "remove drops peer from Syncthing config.xml" "$(<"$st_cfg")"
printf 'keep me\n' >"$HOME/Circle/hello.txt"
run_circle sync off >/dev/null
[[ -f "$HOME/Circle/hello.txt" ]] || fail "sync off must never delete ~/Circle files"
sync_json=$(run_circle sync status --json)
[[ $(jq -r '.enabled' <<<"$sync_json") == "false" ]] || fail "sync status --json reports enabled=false after off" "$sync_json"
pass "remove revokes peer and sync off preserves ~/Circle files"
