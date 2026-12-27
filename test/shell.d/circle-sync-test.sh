#!/bin/bash

# Integration tests for the Circle Sync plugin (~/Circle via Syncthing 2).

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$SHELL_TEST_DIR/circle-core.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
unset XDG_CACHE_HOME "${!OMARCHY_CIRCLE_@}"
export OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$test_dir/no-plugins"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_RUNTIME_DIR="$test_dir/run"
export OMARCHY_PATH="$ROOT"
export OMARCHY_CIRCLE_NO_SHELL_NOTIFY=1
export OMARCHY_CIRCLE_NO_NOTIFY=1
export OMARCHY_CIRCLE_NO_TIMER=1
# Adding a machine must not set up SSH on the one running this.
export OMARCHY_CIRCLE_NO_SSHD_CHECK=1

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
  [[ ! -e "$test_dir/identity-fails" ]] || exit 1
  echo "$self_st_id"
  ;;
esac
STUB
cat >"$test_dir/bin/systemctl" <<STUB
#!/bin/bash
echo "\$*" >>"$test_dir/systemctl.log"
case "\$2" in
restart) [[ ! -e "$test_dir/restart-fails" ]] && touch "$test_dir/running" ;;
disable) [[ ! -e "$test_dir/disable-fails" ]] && rm -f "$test_dir/running" ;;
stop) [[ -e "$test_dir/running" ]] || exit 5; rm "$test_dir/running" ;;
is-active)
  if [[ \$* == *graphical-session.target ]]; then
    [[ ! -e "$test_dir/logged-out" ]]
  else
    [[ -e "$test_dir/running" ]]
  fi
  ;;
esac
STUB
# sudo wants a password until there's a sudo-free file.
cat >"$test_dir/bin/sudo" <<STUB
#!/bin/bash
[[ \$1 != "-k" ]] || { [[ -e "$test_dir/sudo-free" ]]; exit; }
[[ \$1 != "true" ]] || exit 0
echo "\$*" >>"$test_dir/sudo.log"
[[ \$* != "ufw show added" ]] || exec cat "$test_dir/ufw-rules"
[[ ! -e "$test_dir/ufw-fails" || \$* == "ufw allow in on tailscale0 "* ]] || exit 1
rule="\$*"
rule="\${rule/--force delete /}"
rule="\${rule/ comment */ comment \'\${rule##* }\'}"
if [[ \$* == *" delete "* ]]; then
  grep -vxF "\$rule" "$test_dir/ufw-rules" >"$test_dir/ufw-rules.new"
  mv "$test_dir/ufw-rules.new" "$test_dir/ufw-rules"
else
  echo "\$rule" >>"$test_dir/ufw-rules"
fi
STUB
printf '#!/bin/bash\n' >"$test_dir/bin/ufw"
echo "IPV6=yes" >"$test_dir/ufw-defaults"
export OMARCHY_UFW_DEFAULTS="$test_dir/ufw-defaults"
export OMARCHY_SYNCTHING="$test_dir/bin/syncthing"
not_ours="ufw deny from 10.0.0.0/8 to any port 22737 proto tcp"
echo "$not_ours" >"$test_dir/ufw-rules"
# The executable comes from a provider that conflicts with the named package.
printf '#!/bin/bash\nexit 1\n' >"$test_dir/bin/omarchy-pkg-add"
# Notifications, terminals and services must not reach the desktop running this.
for command in systemd-run busctl xdg-open; do
  printf '#!/bin/bash\nprintf "%%s\\n" "%s $*" >>%q\n' "$command" "$test_dir/asked.log" >"$test_dir/bin/$command"
done
cat >"$test_dir/bin/setsid" <<STUB
#!/bin/bash
[[ \$1 != "xdg-open" ]] || exec "\$@"
echo "setsid \$*" >>"$test_dir/asked.log"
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
      shared: (if $id == "" then {} else {sync: $id} end)} + $more]}' | run_circle refresh --merge
}

text() { jq -r --arg key "circle.$1" --arg n "${2:-}" '.[$key] | (.other? // .) | sub("%1"; $n)' "$ROOT/default/i18n/en/cli.json"; }
run_circle sync reconcile
! run_circle sync setup 2>/dev/null || fail "a machine on its own can't be set up"
[[ ! -e $st_cfg && ! -e $HOME/Circle && ! -e $test_dir/asked.log && ! -e $test_dir/sudo.log && ! -e $test_dir/systemctl.log ]] ||
  fail "a machine on its own doesn't sync, ask or change anything"
pass "a Circle without other machines is dormant"

touch "$test_dir/logged-out"
run_circle add nyc-a2 >/dev/null 2>&1
! grep -q "omarchy-circle-sync setup" "$test_dir/asked.log" || fail "setup waits until someone is logged in"
rm "$test_dir/logged-out"
run_circle refresh >/dev/null
run_circle refresh >/dev/null
[[ $(grep -c "^busctl .*Notify.*omarchy-circle-sync setup" "$test_dir/asked.log") == "1" ]] || fail "the first machine asks for the password once" "$(<"$test_dir/asked.log")"
[[ ! -e $test_dir/sudo.log && ! -e $test_dir/running ]] || fail "nothing is installed or opened before that"
[[ $(run_circle sync status --json | jq -r .summary) == "$(text syncNeedsSetup)" ]] || fail "status says it needs setup"
touch "$test_dir/sudo-free"
run_circle refresh >/dev/null
grep -q "^systemd-run .*omarchy-circle-sync setup" "$test_dir/asked.log" || fail "it sets itself up once that no longer takes a password"
rm "$test_dir/sudo-free"
: >"$test_dir/asked.log"
run_circle sync open
for attempt in {1..50}; do
  grep -q "^setsid" "$test_dir/asked.log" && break
  sleep 0.1
done
grep -q "^setsid .*omarchy-circle-sync setup --open" "$test_dir/asked.log" || fail "opening ~/Circle offers setup without waiting for it"
! grep -q "^xdg-open" "$test_dir/asked.log" || fail "no file manager takes the keyboard from the password prompt"
touch "$test_dir/ufw-fails"
! run_circle sync setup --open >/dev/null 2>&1 || fail "setup reports a port it couldn't open"
rm "$test_dir/ufw-fails"
for attempt in {1..50}; do
  grep -q "^xdg-open" "$test_dir/asked.log" && break
  sleep 0.1
done
grep -Fxq "xdg-open $HOME/Circle" "$test_dir/asked.log" || fail "~/Circle opens after setup, even if that failed"
: >"$test_dir/sudo.log"
XDG_CONFIG_HOME="$test_dir/other" run_circle sync setup >/dev/null || fail "setup accepts an existing Syncthing provider"
unit="$HOME/.config/systemd/user/omarchy-circle-sync.service"
cmp -s "$ROOT/default/systemd/user/omarchy-circle-sync.service" "$unit" || fail "setup installs the same user unit from SSH and the desktop"
[[ $(grep -c "^ufw allow .*port 22737.*'omarchy-circle-sync'" "$test_dir/ufw-rules") == "5" ]] && grep -qxF "$not_ours" "$test_dir/ufw-rules" ||
  fail "setup opens the port for the tailnet and private networks, and leaves other rules alone" "$(<"$test_dir/ufw-rules")"
echo "$not_ours" >"$test_dir/ufw-rules"
run_circle sync setup >/dev/null
[[ $(wc -l <"$test_dir/ufw-rules") == "6" ]] || fail "setup opens the port again after the firewall was reset" "$(<"$test_dir/ufw-rules")"
logged="ufw deny in on tailscale0 log to any port 22737 proto tcp"
printf '%s\n' "$not_ours" "$logged" >"$test_dir/ufw-rules"
run_circle sync setup >/dev/null
[[ $(grep -c "tailscale0" "$test_dir/ufw-rules") == "1" ]] || fail "setup leaves a rule that logs alone" "$(<"$test_dir/ufw-rules")"
echo "$not_ours" >"$test_dir/ufw-rules"
run_circle sync setup >/dev/null
pass "the first machine sets Sync up"

[[ -e $test_dir/running ]] || fail "adding a machine starts Sync by itself"
grep -Fxq -- "--user enable --quiet $unit" "$test_dir/systemctl.log" || fail "Sync starts again after a reboot"
[[ -d $HOME/Circle/.stfolder ]] || fail "~/Circle is made"
roster=$(jq -nc '{version: 2, members: [], removed: {}}' | run_circle refresh --merge)
jq -e --arg id "$self_st_id" 'any(.members[]; .shared.sync == $id)' <<<"$roster" >/dev/null ||
  fail "the Circle learns this machine's device ID" "$roster"
pass "Sync is on as soon as there's another machine"

shares nyc-a2 "$host_key" 5 "$peer_st_id" >/dev/null
python3 -c 'import sys, xml.etree.ElementTree as t; t.parse(sys.argv[1])' "$st_cfg" || fail "config.xml is valid XML" "$(<"$st_cfg")"
grep -q 'version="51"' "$st_cfg" || fail "config.xml uses Syncthing 2 version 51" "$(<"$st_cfg")"
grep -q "<device id=\"$peer_st_id\" compression=" "$st_cfg" || fail "config.xml includes the other machine" "$(<"$st_cfg")"
grep -q "<address>tcp://100.121.105.104:22737</address>" "$st_cfg" || fail "config.xml has the other machine's address" "$(<"$st_cfg")"
higher_id="ZZZZZZZ-3333333-4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB"
shares nyc-a2 "$host_key" 6 "$higher_id" >/dev/null
grep -A1 "<device id=\"$higher_id\" compression=" "$st_cfg" | grep "<address>dynamic</address>" >/dev/null ||
  fail "only one machine of a pair dials the other" "$(<"$st_cfg")"
jq '.self |= del(.lan_host, .tailscale_ip)' "$cfg" >"$cfg.new"
mv "$cfg.new" "$cfg"
run_circle sync reconcile
grep -A1 "<device id=\"$higher_id\" compression=" "$st_cfg" | grep "<address>tcp://100.121.105.104:22737</address>" >/dev/null ||
  fail "a machine the others have no address for dials them instead" "$(<"$st_cfg")"
jq '.self.lan_host = "self.local" | .peers["nyc-a2"] |= (del(.tailscale_ip) | .lan_host = "192.168.1.50")' "$cfg" >"$cfg.new"
mv "$cfg.new" "$cfg"
shares nyc-a2 "$host_key" 7 "$peer_st_id" >/dev/null
grep -A1 "<device id=\"$peer_st_id\" compression=" "$st_cfg" | grep "<address>dynamic</address>" >/dev/null ||
  fail "a machine added by its IP address dials, since only this one knows it" "$(<"$st_cfg")"
shares nyc-a2 "$host_key" 7 "$peer_st_id" >/dev/null
for setting in globalAnnounceEnabled localAnnounceEnabled relaysEnabled natEnabled; do
  grep -q "<$setting>false</$setting>" "$st_cfg" || fail "config.xml turns off $setting"
done
grep -q "<unixSocketPermissions>0600</unixSocketPermissions>" "$st_cfg" || fail "config.xml locks API to 0600 Unix socket"
pass "Syncthing only talks to the Circle's machines"

: >"$test_dir/systemctl.log"
run_circle rename nyc-a2 tower >/dev/null
grep -q "<device id=\"$peer_st_id\"" "$st_cfg" && ! grep -q restart "$test_dir/systemctl.log" ||
  fail "a new name doesn't restart Syncthing, which can take ten seconds" "$(<"$test_dir/systemctl.log")"
run_circle rename tower nyc-a2 >/dev/null
pass "renaming a machine keeps it syncing"

# Machines reach us both ways, and are picked up from the machine list.
shares dual-box "$dual_host_key" 5 "$peer3_st_id" '{"lan_host": "dual-box.local", "tailscale_ip": "100.64.0.77"}' >/dev/null
grep -q "<address>tcp://dual-box.local:22737</address>" "$st_cfg" || fail "Syncthing config includes LAN .local address" "$(<"$st_cfg")"
grep -q "<address>tcp://100.64.0.77:22737</address>" "$st_cfg" || fail "Syncthing config includes Tailscale address" "$(<"$st_cfg")"
: >"$test_dir/systemctl.log"
run_circle refresh >/dev/null
run_circle sync reconcile
! grep -q restart "$test_dir/systemctl.log" || fail "Syncthing keeps running when nothing changed"
shares dual-box "$dual_host_key" 6 "" '{"shared": {"sync": "\"/><evil>"}}' >/dev/null
! grep -q "evil\|$peer3_st_id" "$st_cfg" || fail "an invalid device ID is refused"
pass "machines pair through the machine list"

# A machine that was removed must not stay connected because a restart failed.
shares dual-box "$dual_host_key" 8 "$peer3_st_id" >/dev/null
touch "$test_dir/restart-fails"
run_circle remove dual-box >/dev/null 2>&1
[[ ! -e $test_dir/running ]] || fail "Syncthing stops when it can't restart without a removed machine"
! run_circle sync reconcile 2>/dev/null || fail "reconcile reports that Syncthing won't start"
[[ $(run_circle sync status --json | jq -r '"\(.error) \(.summary)"') == "true $(text syncNotRunning)" ]] || fail "status says Syncthing isn't running"
rm "$test_dir/restart-fails"
run_circle refresh >/dev/null
[[ -e $test_dir/running ]] || fail "the next refresh starts Syncthing again"
[[ $(run_circle sync status --json | jq -r .summary) == "$(text syncStarting)" ]] || fail "status doesn't say up to date before Syncthing has answered"
pass "a removed machine can't stay connected"

touch "$test_dir/identity-fails"
! run_circle sync reconcile 2>/dev/null || fail "reconcile reports a failed identity lookup"
[[ ! -e $test_dir/running && ! -e $st_cfg ]] || fail "an old roster can't start again at login after setup fails"
rm "$test_dir/identity-fails"
run_circle sync reconcile
[[ -e $test_dir/running && -s $st_cfg ]] || fail "Sync recovers when the identity is available again"
pass "failed setup retires the previous roster"

cat >"$test_dir/bin/curl" <<STUB
#!/bin/bash
case "\${!#}" in
*/rest/db/status*) echo '{"state":"idle","needTotalItems":2}' ;;
*/rest/system/connections) echo '{"connections":{"$peer_st_id":{"connected":true}}}' ;;
*/rest/db/completion*"device=$peer_st_id") echo '{"needItems":1}' ;;
esac
STUB
chmod +x "$test_dir/bin/curl"
sed -i 's/"needTotalItems":2/"needTotalItems":0/; s/"connected":true/"connected":false/' "$test_dir/bin/curl"
[[ $(run_circle sync status --json | jq -r .summary) == "$(text syncNotConnected)" ]] || fail "it doesn't say up to date with nobody to compare with"
sed -i 's/"needTotalItems":0/"needTotalItems":2/; s/"connected":false/"connected":true/' "$test_dir/bin/curl"
run_circle sync status --json | jq -e --arg pending "$(text syncPending 2)" '.summary == $pending and .peers[0].connected' >/dev/null ||
  fail "a connection doesn't mean both folders are up to date"
sed -i 's/"needTotalItems":2/"needTotalItems":0/' "$test_dir/bin/curl"
run_circle sync status --json | jq -e --arg busy "$(text syncBusy)" '.summary == $busy and .busy' >/dev/null ||
  fail "it isn't up to date while another machine is still getting files from here"
sed -i 's/"needItems":1/"needItems":1,"remoteState":"paused"/' "$test_dir/bin/curl"
run_circle sync status --json | jq -e --arg alone "$(text syncNotConnected)" '(.busy | not) and .summary == $alone and (.peers[0].connected | not)' >/dev/null ||
  fail "a machine that has the folder paused isn't syncing or up to date"
sed -i 's/"needItems":1,"remoteState":"paused"/"needItems":0/' "$test_dir/bin/curl"
[[ $(run_circle sync status --json | jq -r .summary) == "$(text syncUpToDate)" ]] || fail "it's up to date once everyone has everything"
mv "$HOME/Circle" "$test_dir/moved"
run_circle sync status --json | jq -e .error >/dev/null || fail "a missing ~/Circle isn't up to date"
mv "$test_dir/moved" "$HOME/Circle"
pass "peer status reports the connection separately from pending files"

# Removing its package doesn't stop a Syncthing that's running.
OMARCHY_SYNCTHING="$test_dir/no-syncthing" run_circle sync reconcile
[[ ! -e $test_dir/running && ! -e $st_cfg ]] || fail "Syncthing stops with its package gone"
run_circle sync reconcile
pass "a Syncthing without its package lets nobody in"

# A missing ~/Circle must stay an error until someone opens it.
printf '#!/bin/bash\nexec sleep 3\n' >"$test_dir/bin/xdg-open"
chmod +x "$test_dir/bin/xdg-open"
sync_home=$(dirname "$st_cfg")
touch "$sync_home/index-v2"
rm -r "$HOME/Circle"
run_circle sync reconcile
[[ ! -e $HOME/Circle && -e $sync_home/index-v2 ]] || fail "a missing folder isn't recreated behind Syncthing's back"
: >"$test_dir/systemctl.log"
run_circle sync open
[[ -d $HOME/Circle/.stfolder && ! -e $sync_home/index-v2 ]] || fail "opening it starts a fresh folder"
[[ $(grep -oE ' (stop|restart) ' "$test_dir/systemctl.log" | tr -d ' \n') == "stoprestart" ]] || fail "Syncthing is stopped while the folder is made" "$(<"$test_dir/systemctl.log")"
flock -n "$sync_home/.lock" true || fail "an open file manager doesn't hold up Sync"
pass "a missing ~/Circle never looks like deleted files"

printf 'keep me\n' >"$HOME/Circle/hello.txt"
run_circle remove nyc-a2 >/dev/null 2>&1
[[ ! -e $test_dir/running ]] || fail "Sync stops with the last machine"
[[ ! -e $st_cfg && ! -e $sync_home/applied.sha256 ]] || fail "the service can't restart with the removed machine"
[[ -f $HOME/Circle/hello.txt ]] || fail "the files stay"
[[ $(run_circle sync status --json | jq -r .enabled) == "false" ]] || fail "status says there's nothing to sync with"
[[ -e $sync_home/port-open ]] || fail "the port that couldn't be closed is remembered"
touch "$test_dir/sudo-free"
touch "$test_dir/disable-fails"
! run_circle sync reconcile 2>/dev/null || fail "a failed disable is reported"
rm "$test_dir/disable-fails"
[[ ! -e $sync_home/port-open && $(<"$test_dir/ufw-rules") == "$not_ours" ]] || fail "the port closes with the last machine" "$(<"$test_dir/ufw-rules")"
touch "$sync_home/index-v2"
mv "$HOME/Circle" "$HOME/old"
run_circle sync open
[[ ! -e $sync_home/index-v2 ]] || fail "opening a missing folder while alone resets its index before the next join"
run_circle add nyc-a2 >/dev/null 2>&1
grep -q "^systemd-run .*omarchy-circle-sync setup" "$test_dir/asked.log" || fail "without a password it sets itself up"
touch "$test_dir/ufw-fails"
! run_circle sync setup >/dev/null 2>&1 || fail "setup reports a partial firewall change"
[[ $(run_circle sync status --json | jq -r .summary) == "$(text syncNeedsSetup)" ]] || fail "partial setup must be retried"
rm "$test_dir/ufw-fails"
: >"$test_dir/sudo.log"
run_circle remove nyc-a2 >/dev/null 2>&1
grep -q "^ufw --force delete allow in on tailscale0" "$test_dir/sudo.log" || fail "last removal cleans up a failed firewall rollback"
run_circle add nyc-a2 >/dev/null 2>&1
export OMARCHY_SYNCTHING="$test_dir/no-syncthing"
rm "$test_dir/asked.log"
run_circle sync setup --notify >/dev/null 2>&1
grep -q "^busctl .*Notify.*omarchy-circle-sync setup" "$test_dir/asked.log" || fail "a failed install tells you"
pass "Sync stops with the last other machine and keeps the files"
