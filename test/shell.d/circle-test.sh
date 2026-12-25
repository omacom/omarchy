#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
export XDG_RUNTIME_DIR="$test_dir/run"
export OMARCHY_CIRCLE_NO_SHELL_NOTIFY=1
export OMARCHY_CIRCLE_NO_TIMER=1
export OMARCHY_CIRCLE_NO_SSHD_CHECK=1
# Keep this machine's own Circle plugins and user services out of it.
export OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$test_dir/no-plugins"
unset DBUS_SESSION_BUS_ADDRESS
mkdir -p "$HOME/.ssh" "$XDG_RUNTIME_DIR" "$test_dir/bin"
chmod 700 "$HOME/.ssh" "$XDG_RUNTIME_DIR"

new_key() {
  ssh-keygen -q -t ed25519 -N "" -C "$1" -f "$test_dir/$1"
  cut -d' ' -f1,2 "$test_dir/$1.pub"
}

self_key=$(new_key self)
peer_key=$(new_key peer)
host_key_a=$(new_key host_a)
host_key_b=$(new_key host_b)
manual_key=$(new_key manual)

cp "$test_dir/self" "$HOME/.ssh/id_ed25519"
cp "$test_dir/self.pub" "$HOME/.ssh/id_ed25519.pub"
chmod 600 "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_ed25519.pub"

# --- 1. omarchy-security-ssh-authorize: symlinks, tag isolation, concurrency ---

real_ak="$test_dir/dotfiles_authorized_keys"
printf '%s by-hand\n%s github:dhh\n' "$manual_key" "$peer_key" >"$real_ak"
chmod 600 "$real_ak"
ln -s "$real_ak" "$HOME/.ssh/authorized_keys"

printf '%s\n' "$peer_key" |
  "$ROOT/bin/omarchy-security-ssh-authorize" replace-tag \
    --tag "circle:nyc-a2" \
    --options 'restrict,command="omarchy-circle-serve nyc-a2"'

[[ -L "$HOME/.ssh/authorized_keys" ]] || fail "authorize preserves symlinked authorized_keys"
grep -qxF "restrict,command=\"omarchy-circle-serve nyc-a2\" $peer_key circle:nyc-a2" "$real_ak" ||
  fail "authorize writes options-prefixed circle tag" "$(<"$real_ak")"
grep -qxF "$peer_key github:dhh" "$real_ak" || fail "authorize keeps github tag untouched"
grep -qxF "$manual_key by-hand" "$real_ak" || fail "authorize keeps hand-added key untouched"
pass "authorize preserves symlinks and isolates options-prefixed circle tags"

# Concurrent writers under flock must not clobber each other.
pids=()
for i in 1 2 3 4 5; do
  (printf '%s\n' "$self_key" | "$ROOT/bin/omarchy-security-ssh-authorize" replace-tag --tag "circle:peer$i") &
  pids+=($!)
done
for pid in "${pids[@]}"; do
  wait "$pid"
done
for i in 1 2 3 4 5; do
  grep -qxF "$self_key circle:peer$i" "$real_ak" || fail "concurrent replace-tag lost circle:peer$i" "$(<"$real_ak")"
done
for i in 1 2 3 4 5; do
  "$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag "circle:peer$i"
done
pass "concurrent authorized_keys updates serialize cleanly under flock"

# --- 2. Circle CLI: add, trust, status, remove, rekey ---

cat >"$test_dir/bin/tailscale" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "status" && ${2:-} == "--json" ]]; then
  cat <<'JSON'
{
  "Self": {"HostName": "cph-laptop", "DNSName": "cph-laptop.tail.ts.net.", "TailscaleIPs": ["100.64.0.1"], "Online": true},
  "Peer": {
    "node-nyc": {
      "HostName": "dhh-micro-msa2",
      "DNSName": "nyc-a2.tail.ts.net.",
      "TailscaleIPs": ["100.121.105.104"],
      "Online": true,
      "OS": "linux",
      "sshHostKeys": []
    },
    "node-offline": {
      "HostName": "cph-desk",
      "DNSName": "cph-desk.tail.ts.net.",
      "TailscaleIPs": ["100.121.105.200"],
      "Online": false,
      "OS": "linux",
      "sshHostKeys": ["ssh-ed25519 AAAA"]
    },
    "node-spark": {
      "HostName": "cph-spark1",
      "DNSName": "cph-spark1.tail.ts.net.",
      "TailscaleIPs": ["100.90.162.80"],
      "Online": true,
      "OS": "linux",
      "sshHostKeys": []
    },
    "node-dual": {
      "HostName": "dual-box",
      "DNSName": "dual-box.tail.ts.net.",
      "TailscaleIPs": ["100.64.0.77"],
      "Online": true,
      "OS": "linux",
      "sshHostKeys": ["ssh-ed25519 AAAA"]
    }
  }
}
JSON
  exit 0
fi
exit 1
STUB

# This machine answers on the local network at 192.168.1.10.
avahi_socket="$test_dir/avahi.sock"
python3 -c 'import socket, sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' "$avahi_socket"
export OMARCHY_CIRCLE_AVAHI_SOCKET="$avahi_socket"
cat >"$test_dir/bin/ip" <<'STUB'
#!/bin/bash
echo '[{"addr_info":[{"local":"192.168.1.10"}]}]'
STUB

cat >"$test_dir/bin/ssh-keyscan" <<STUB
#!/bin/bash
if [[ -n \${MOCK_KEYSCAN_MISMATCH_ADDR:-} && \${!#} == "\$MOCK_KEYSCAN_MISMATCH_ADDR" ]]; then
  printf '%s %s\n' "\${!#}" "$host_key_b"
  exit 0
fi
# Every machine has a key of its own, whichever of its addresses you ask.
address="\${!#}"
case "\$address" in
100.121.105.104) key="$host_key_a" ;;
100.64.0.77) address=dual-box.local ;;
esac
if [[ -z \${key:-} ]]; then
  key_file="$test_dir/scanned-\$address"
  [[ -e \$key_file ]] || ssh-keygen -q -t ed25519 -N "" -C scanned -f "\$key_file"
  key=\$(cut -d' ' -f1,2 "\$key_file.pub")
fi
printf '%s %s\n' "\$address" "\${MOCK_HOST_KEY:-\$key}"
STUB

cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
# Support ssh -G, ssh -O check/exit, probe, and status --refresh failure modes.
for (( i=1; i<=\$#; i++ )); do
  arg="\${!i}"
  if [[ \$arg == "-G" ]]; then
    next=\$((i + 1))
    printf 'hostname %s\nuser dhh\nport 22\n' "\${!next}"
    [[ -z \${MOCK_IDENTITY:-} ]] || printf 'identityfile %s\n' "\$MOCK_IDENTITY"
    if [[ \${MOCK_AGENT_FALLBACK:-0} == 1 ]]; then
      printf 'identityfile %s/.ssh/id_ed25519\n' "\$HOME"
    fi
    exit 0
  fi
  if [[ \$arg == "-O" ]]; then
    exit 1
  fi
done

if [[ \${MOCK_AGENT_FALLBACK:-0} == 1 && " \$* " == *" IdentityAgent=\$XDG_RUNTIME_DIR/ssh-tpm-agent.sock "* ]]; then
  echo "Permission denied (publickey)." >&2
  exit 255
fi

case "\${MOCK_SSH_MODE:-probe}" in
probe)
  cat <<EOF
pubkey=$peer_key
back_addr=\${MOCK_BACK_ADDR-192.168.1.10}
hostname=\${MOCK_HOSTNAME:-}
circle=\${MOCK_CIRCLE:-}
EOF
  exit 0
  ;;
ok)
  exit 0
  ;;
auth_failed)
  echo "dhh@100.121.105.104: Permission denied (publickey)." >&2
  exit 255
  ;;
host_key_changed)
  echo "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@" >&2
  echo "@    WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!     @" >&2
  exit 255
  ;;
offline)
  echo "ssh: connect to host 100.121.105.104 port 22: Connection timed out" >&2
  exit 255
  ;;
esac
STUB
chmod +x "$test_dir/bin"/*

run_circle() {
  PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-$1" "${@:2}"
}

# Adding nyc-a2 auto-detects Tailscale, silently pins host key (TOFU), and grants mutual Circle SSH access.
add_out=$(run_circle add nyc-a2)
grep -q "Added nyc-a2 to Circle (tailscale · 100.121.105.104)" <<<"$add_out" ||
  fail "add auto-detects Tailscale peer by MagicDNS short name" "$add_out"

cfg="$HOME/.config/omarchy/circle.json"
ssh_cfg="$HOME/.config/omarchy/circle/ssh_config"
kh="$HOME/.config/omarchy/circle/known_hosts"

grep -qxF "circle-nyc-a2 $host_key_a" "$kh" || fail "add pins host key under HostKeyAlias" "$(<"$kh")"
grep -q "HostKeyAlias circle-nyc-a2" "$ssh_cfg" || fail "ssh_config sets HostKeyAlias" "$(<"$ssh_cfg")"
grep -q "ForwardAgent no" "$ssh_cfg" || fail "ssh_config disables ForwardAgent" "$(<"$ssh_cfg")"
grep -q "StrictHostKeyChecking yes" "$ssh_cfg" || fail "ssh_config enforces StrictHostKeyChecking" "$(<"$ssh_cfg")"
grep -qxF "$peer_key circle:nyc-a2" "$real_ak" || fail "add authorizes peer SSH key in authorized_keys for mutual Circle access" "$(<"$real_ak")"
pass "add enrolls Tailscale peer, pins host key, generates isolated ssh_config, and authorizes mutual SSH"

cp "$test_dir/peer.pub" "$HOME/.ssh/id_tpm.pub"
python3 - "$XDG_RUNTIME_DIR/ssh-tpm-agent.sock" <<'PY'
import socket
import sys

with socket.socket(socket.AF_UNIX) as sock:
    sock.bind(sys.argv[1])
PY
fallback_config="$test_dir/fallback-config"
MOCK_AGENT_FALLBACK=1 XDG_CONFIG_HOME="$fallback_config" run_circle add nyc-a2 >/dev/null
ssh_settings=$(ssh -G -F "$fallback_config/omarchy/circle/ssh_config" nyc-a2 2>/dev/null)
grep -qxF 'identityagent SSH_AUTH_SOCK' <<<"$ssh_settings" ||
  fail "the successful fallback uses the session SSH agent" "$ssh_settings"
rm -f "$HOME/.ssh/id_tpm.pub" "$XDG_RUNTIME_DIR/ssh-tpm-agent.sock"
pass "Circle keeps the session SSH agent after the TPM probe fails"

# A long private fallback path must still allow ordinary SSH connections.
env -u XDG_RUNTIME_DIR XDG_STATE_HOME="$HOME/$(printf '%080d' 0)" \
  "$ROOT/bin/omarchy-circle-rekey" >/dev/null
ssh_settings=$(ssh -G -F "$ssh_cfg" nyc-a2 2>/dev/null)
grep -qxF 'controlmaster false' <<<"$ssh_settings" ||
  fail "SSH disables multiplexing when the control socket path is too long" "$ssh_settings"
run_circle rekey >/dev/null
pass "Circle keeps SSH usable when the runtime path exceeds the socket limit"

# Re-adding the same peer when host key changed must fail loudly.
if MOCK_HOST_KEY="$host_key_b" run_circle add nyc-a2 >/dev/null 2>&1; then
  fail "add must reject a changed host key for an already-pinned peer"
fi
grep -qxF "circle-nyc-a2 $host_key_a" "$kh" || fail "failed re-add preserves pinned host key"
pass "add rejects changed host key without overwriting pin"

user_plugins="$HOME/.config/omarchy/circle/plugins"
mkdir -p "$user_plugins"
cat >"$user_plugins/sample.json" <<'JSON'
{
  "circle": 1,
  "id": "sample",
  "name": "Sample",
  "icon": "★",
  "requires": ["sh"],
  "order": 10,
  "command": ["sh", "-c", "echo %peer%"]
}
JSON

# Status --refresh distinguishes online, auth_failed, host_key_changed, offline.
for mode in ok auth_failed host_key_changed offline; do
  expected="$mode"
  [[ $mode == "ok" ]] && expected="online"
  st_json=$(MOCK_SSH_MODE="$mode" run_circle status --refresh --json)
  actual=$(jq -r '.peers[0].state' <<<"$st_json")
  [[ $actual == "$expected" ]] || fail "status --refresh classifies $mode as $expected (got $actual)" "$st_json"
done
pass "status --refresh distinguishes online, auth_failed, host_key_changed, and offline"

# Status without --refresh uses Tailscale presence hint ('reachable') and renders human table cleanly.
st_hint=$(run_circle status --json)
[[ $(jq -r '.peers[0].state' <<<"$st_hint") == "reachable" ]] ||
  fail "status without --refresh reports Tailscale online peer as reachable" "$st_hint"
st_table=$(run_circle status)
grep -q "nyc-a2.*reachable.*tailscale.*100.121.105.104" <<<"$st_table" ||
  fail "status human table preserves columns when latency_ms is null" "$st_table"
pass "status reports fast Tailscale presence hints and clean table without SSH probes"

jq '.peers["nyc-a2"] |= (.tailscale_dns = "" | .tailscale_ip = "100.121.105.200")' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
st_hint=$(run_circle status --json)
[[ $(jq -r '.peers[0].state' <<<"$st_hint") == "offline" ]] ||
  fail "status falls back to the Tailscale IP when DNS is empty" "$st_hint"
jq '.peers["nyc-a2"].tailscale_ip = "100.90.162.80"' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
st_hint=$(run_circle status --json)
[[ $(jq -r '.peers[0].state' <<<"$st_hint") == "reachable" ]] ||
  fail "status recognizes a reachable Tailscale IP when DNS is empty" "$st_hint"
jq '.peers["nyc-a2"] |= (.tailscale_dns = "nyc-a2.tail.ts.net" | .tailscale_ip = "100.121.105.104")' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
pass "status falls back to the Tailscale IP when DNS is empty"

# Peer with empty identity_file override and non-empty identity_agent must not shift columns in ssh_config.
jq '.peers["nyc-a2"].identity_file = "" | .peers["nyc-a2"].identity_agent = "/tmp/custom-agent.sock"' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
(source "$ROOT/bin/omarchy-circle-functions" && circle_render_ssh_config)
grep -q "IdentityFile \"$HOME/.ssh/id_ed25519\"" "$ssh_cfg" ||
  fail "ssh_config preserves self IdentityFile when peer identity_file is empty and identity_agent is set" "$(<"$ssh_cfg")"
grep -q 'IdentityAgent "/tmp/custom-agent.sock"' "$ssh_cfg" ||
  fail "ssh_config writes peer IdentityAgent into IdentityAgent (not IdentityFile)" "$(<"$ssh_cfg")"
pass "ssh_config preserves empty fields without shifting IdentityAgent into IdentityFile"

# Rekey switches ssh_config to TPM key + IdentityAgent when TPM key and socket appear.
tpm_key=$(new_key tpm)
cp "$test_dir/tpm.pub" "$HOME/.ssh/id_tpm.pub"
python3 -c '
import os, socket, sys
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.bind(sys.argv[1])
' "$XDG_RUNTIME_DIR/ssh-tpm-agent.sock"
run_circle rekey >/dev/null
grep -q "IdentityFile \"$HOME/.ssh/id_tpm.pub\"" "$ssh_cfg" || fail "rekey selects TPM pubkey" "$(<"$ssh_cfg")"
grep -q "IdentityAgent \"$XDG_RUNTIME_DIR/ssh-tpm-agent.sock\"" "$ssh_cfg" || fail "rekey pins TPM IdentityAgent" "$(<"$ssh_cfg")"
pass "rekey switches Circle to TPM key and pins IdentityAgent"

# Remove records a tombstone, strips circle tag & pinned host key, and warns on residual github: key.
remove_err=$(run_circle remove nyc-a2 2>&1 >/dev/null) ||
  fail "remove completes successfully" "$remove_err"
[[ $(jq -r '.peers["nyc-a2"].removed' "$cfg") == "true" ]] || fail "remove records a tombstone in circle.json"
[[ -z $(run_circle peers) ]] || fail "removed peer is hidden from omarchy circle peers"
! grep -q "circle:nyc-a2" "$real_ak" || fail "remove strips circle:nyc-a2 from authorized_keys"
! grep -q "circle-nyc-a2" "$kh" || fail "remove deletes HostKeyAlias from known_hosts"
grep -q "still authorized in ~/.ssh/authorized_keys" <<<"$remove_err" ||
  fail "remove warns loudly when the same key remains authorized under github:<user>" "$remove_err"
pass "remove records tombstone, cleans all state, and warns on residual github: key access"

# Ring membership sync (offline catch-up via omarchy circle refresh --merge):
peer_c_key=$(new_key peerc)
host_c_key=$(new_key hostc)
ts_add=$(( $(date +%s) + 100 ))
ts_del=$(( ts_add + 50 ))
merged_out=$(
  jq -n \
    --arg hk "$host_c_key" \
    --arg pk "$peer_c_key" \
    --argjson ts "$ts_add" \
    '{
      version: 1,
      members: {
        "cph-spark1": {
          via: "tailscale",
          reach: "anywhere",
          tailscale_ip: "100.90.162.80",
          tailscale_dns: "cph-spark1.tail.ts.net",
          ssh_user: "dhh",
          ssh_port: 22,
          host_key: $hk,
          ssh_pubkey: $pk,
          updated_at: $ts,
          removed: false
        }
      }
    }' | run_circle refresh --merge
)
jq -e '.members["cph-spark1"].removed == false' <<<"$merged_out" >/dev/null ||
  fail "refresh --merge returns merged roster including newly learned peer" "$merged_out"
self_name=$(jq -r '.self.name' "$cfg")
jq -e --arg name "$self_name" '.members[$name] | has("ssh_port") and .ssh_port == null' <<<"$merged_out" >/dev/null ||
  fail "the unverified default self port is advertised as unknown"
grep -qxF "$peer_c_key circle:cph-spark1" "$real_ak" || fail "refresh --merge authorizes newly learned peer in authorized_keys"
grep -qxF "circle-cph-spark1 $host_c_key" "$kh" || fail "refresh --merge pins newly learned peer host key"
grep -q "^Host cph-spark1$" "$ssh_cfg" || fail "refresh --merge adds newly learned peer to ssh_config"

jq -n --argjson ts "$(( ts_add - 10 ))" '{version: 1, members: {"cph-spark1": {updated_at: $ts, removed: true}}}' |
  run_circle refresh --merge >/dev/null
grep -qxF "$peer_c_key circle:cph-spark1" "$real_ak" || fail "stale tombstone must not revoke newer peer"

tombstone=$(jq -n --argjson ts "$ts_del" '{version: 1, members: {"cph-spark1": {updated_at: $ts, removed: true}}}')
ln -sfn "$test_dir/missing/authorized_keys" "$HOME/.ssh/authorized_keys"
run_circle refresh --merge <<<"$tombstone" >/dev/null 2>"$test_dir/roster-removal.err" ||
  fail "roster exchange can continue when one removal needs retrying" "$(<"$test_dir/roster-removal.err")"
ln -sfn "$real_ak" "$HOME/.ssh/authorized_keys"
jq -e --argjson ts "$ts_add" '.peers["cph-spark1"] | .removed == false and .updated_at == $ts' "$cfg" >/dev/null ||
  fail "a roster removal stays retryable when the key store is unavailable"

run_circle refresh --merge <<<"$tombstone" >/dev/null
! grep -q "circle:cph-spark1" "$real_ak" || fail "newer tombstone revokes peer from authorized_keys"
! grep -q "circle-cph-spark1" "$kh" || fail "newer tombstone deletes peer from known_hosts"
! grep -q "^Host cph-spark1$" "$ssh_cfg" || fail "newer tombstone removes peer from ssh_config"

# Equal-timestamp tie-break: removal wins when updated_at matches; renamed aliases dedupe by host_key; custom port preserved; rebuilt peer accepted via replaced_at.
ts_eq=$(( ts_del + 20 ))
host_c_new=$(new_key hostc_new)
host_b_self=$(new_key hostself)
jq -n --arg hk "$host_c_key" --arg pk "$peer_c_key" --argjson ts "$ts_eq" \
  '{version:1, members:{"desktop":{via:"ssh",reach:"anywhere",ssh_host:"10.9.0.5",ssh_user:"dhh",ssh_port:2222,host_key:$hk,ssh_pubkey:$pk,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
# Same host_key arriving under self-name "workstation" without a verified port must merge into "desktop" and keep port 2222.
jq -n --arg hk "$host_c_key" --arg pk "$peer_c_key" --argjson ts "$(( ts_eq + 1 ))" \
  '{version:1, members:{"workstation":{via:"ssh",reach:"anywhere",ssh_host:"10.9.0.5",ssh_user:"dhh",ssh_port:null,host_key:$hk,ssh_pubkey:$pk,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
! jq -e '.peers["workstation"]' "$cfg" >/dev/null 2>&1 || fail "renamed machine must not create duplicate peer entry"
[[ $(jq -r '.peers["desktop"].ssh_port' "$cfg") == "2222" ]] || fail "roster merge preserves a known SSH port when the incoming port is unknown"

jq -n --arg hk "$host_c_key" --arg pk "$peer_c_key" --argjson ts "$(( ts_eq + 2 ))" \
  '{version:1, members:{"desktop":{via:"ssh",reach:"anywhere",ssh_host:"10.9.0.5",ssh_user:"dhh",ssh_port:22,host_key:$hk,ssh_pubkey:$pk,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
[[ $(jq -r '.peers.desktop.ssh_port' "$cfg") == "22" ]] || fail "roster merge applies a verified port change to 22"

# This machine under a name someone else gave it is still this machine.
jq '.self.host_key = $hk' --arg hk "$host_b_self" "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
self_hk=$(source "$ROOT/bin/omarchy-circle-functions" && circle_self_host_key)
jq -n --arg hk "${self_hk:-$host_b_self}" --arg pk "$peer_c_key" --argjson ts "$(( ts_eq + 2 ))" \
  '{version:1, members:{"nickname":{via:"lan",lan_host:"me.local",ssh_user:"dhh",host_key:$hk,ssh_pubkey:$pk,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
jq -e '.peers.nickname == null' "$cfg" >/dev/null || fail "a machine must not join its own Circle under another name"

host_spare_key=$(new_key hostspare)
jq -n --arg hk "$host_spare_key" --arg pk "$peer_c_key" --argjson ts "$(( ts_eq + 3 ))" \
  '{version:1, members:{"spare":{via:"ssh",reach:"anywhere",ssh_host:"10.9.0.6",ssh_user:"dhh",ssh_port:22,host_key:$hk,ssh_pubkey:$pk,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
jq -e --arg hk "$host_spare_key" '.peers.spare.host_key == $hk' "$cfg" >/dev/null ||
  fail "distinct SSH host keys identify separate machines even if their user key is shared"
# Unexpected host_key change without replaced_at must be rejected; with replaced_at > cur_updated must be accepted.
jq -n --arg hk "$host_c_new" --arg pk "$peer_c_key" --argjson ts "$(( ts_eq + 4 ))" \
  '{version:1, members:{"desktop":{via:"ssh",reach:"anywhere",ssh_host:"10.9.0.5",ssh_user:"dhh",ssh_port:2222,host_key:$hk,ssh_pubkey:$pk,replaced_at:0,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
grep -qxF "circle-desktop $host_c_key" "$kh" || fail "unexpected host_key change without replaced_at must be rejected"
jq -n --arg hk "$host_c_new" --arg pk "$peer_c_key" --argjson rep "$(( ts_eq + 4 ))" --argjson ts "$(( ts_eq + 5 ))" \
  '{version:1, members:{"desktop":{via:"ssh",reach:"anywhere",ssh_host:"10.9.0.5",ssh_user:"dhh",ssh_port:2222,host_key:$hk,ssh_pubkey:$pk,replaced_at:$rep,updated_at:$ts,removed:false}}}' |
  run_circle refresh --merge >/dev/null
grep -qxF "circle-desktop $host_c_new" "$kh" || fail "approved rebuilt peer with replaced_at updates host_key pin"
# Equal timestamp removal wins over active peer.
jq -n --argjson ts "$(( ts_eq + 5 ))" '{version:1, members:{"desktop":{updated_at:$ts,removed:true}}}' |
  run_circle refresh --merge >/dev/null
[[ $(jq -r '.peers["desktop"].removed' "$cfg") == "true" ]] || fail "equal-timestamp removal must win tie-break"
pass "refresh --merge propagates adds, removal tie-breaks, alias dedup, custom ports, and rebuilt pins"

# --- Names: one per machine across the Circle ---

names_home="$test_dir/names"
names_cfg="$names_home/omarchy/circle.json"
names_kh="$names_home/omarchy/circle/known_hosts"
names_circle() { XDG_CONFIG_HOME="$names_home" run_circle "$@"; }
member() { # name, host key, updated_at, more fields
  jq -nc --arg name "$1" --arg hk "$2" --arg pk "$peer_c_key" --argjson ts "$3" --argjson more "${4:-{\}}" \
    '{($name): ({via: "lan", lan_host: ($name + ".local"), ssh_user: "dhh", host_key: $hk, ssh_pubkey: $pk, updated_at: $ts} + $more)}'
}
names_merge() {
  jq -nc '{version: 1, members: (reduce $ARGS.positional[] as $m ({}; . + $m))}' --jsonargs "$@" | names_circle refresh --merge
}

names_circle refresh
jq '.self.name = "omarchy"' "$names_cfg" >"$names_cfg.tmp" && mv "$names_cfg.tmp" "$names_cfg"
names_circle add omarchy.local | grep -q "Added omarchy-2 to Circle" || fail "a machine with our own hostname gets a number"
names_circle add 192.168.1.71 >/dev/null 2>&1
jq -e '.peers["192"]' "$names_cfg" >/dev/null || fail "an address without a known hostname still gives a name"
MOCK_HOSTNAME=omarchy names_circle add 192.168.1.72 | grep -q "Added omarchy-3 to Circle" ||
  fail "a machine added by address is named after its hostname"
names_circle add omarchy.local | grep -q "Added omarchy-2 to Circle" || fail "adding a machine again keeps its name"
if names_circle add 192.168.1.73 --name omarchy-2 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a given name that's taken"
fi
grep -q "already called 'omarchy-2'" "$test_dir/taken.err" || fail "add says the name is taken" "$(<"$test_dir/taken.err")"
if MOCK_HOST_KEY="$host_key_b" names_circle add omarchy.local --name omarchy-2 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a changed host key at a known address"
fi
grep -q "HOST KEY CHANGED" "$test_dir/taken.err" || fail "add reports a changed host key" "$(<"$test_dir/taken.err")"
pass "add gives every machine a name of its own"

names_circle rename omarchy-2 laptop >/dev/null
laptop_key=$(jq -r '.peers.laptop.host_key' "$names_cfg")
grep -qxF "circle-laptop $laptop_key" "$names_kh" || fail "rename moves the pinned host key"
! grep -q "^circle-omarchy-2 " "$names_kh" || fail "rename drops the old pin"
grep -q "circle:laptop$" "$real_ak" && ! grep -q "circle:omarchy-2$" "$real_ak" || fail "rename moves SSH access"
grep -q "^Host laptop$" "$names_home/omarchy/circle/ssh_config" || fail "rename updates the SSH config"
! names_circle rename laptop omarchy >/dev/null 2>&1 || fail "rename refuses this machine's own name"
! names_circle rename laptop omarchy-3 >/dev/null 2>&1 || fail "rename refuses a taken name"
names_circle rename omarchy desk >/dev/null
[[ $(jq -r '.self.name' "$names_cfg") == "desk" ]] || fail "rename works on this machine"
pass "rename moves a machine to its new name"

# Names arriving from other machines. Trading names has to work in one step.
later=$(( $(date +%s) + 1000 ))
omarchy3_key=$(jq -r '.peers["omarchy-3"].host_key' "$names_cfg")
names_merge "$(member laptop "$omarchy3_key" 5 "{\"named_at\": $later}")" "$(member omarchy-3 "$laptop_key" 5 "{\"named_at\": $later}")" >/dev/null
jq -e --arg a "$omarchy3_key" --arg b "$laptop_key" \
  '.peers.laptop.host_key == $a and .peers["omarchy-3"].host_key == $b' "$names_cfg" >/dev/null ||
  fail "machines can trade names" "$(jq -c .peers "$names_cfg")"
grep -qxF "circle-laptop $omarchy3_key" "$names_kh" || fail "traded names keep the right host keys"
names_merge "$(member old-name "$omarchy3_key" 5 '{"named_at": 5}')" >/dev/null
jq -e '.peers.laptop and .peers["old-name"] == null' "$names_cfg" >/dev/null || fail "an older name doesn't come back"

names_self_key=$(source "$ROOT/bin/omarchy-circle-functions" && circle_self_host_key)
if [[ -z $names_self_key ]]; then
  names_self_key=$host_b_self
  jq --arg hk "$names_self_key" '.self.host_key = $hk' "$names_cfg" >"$names_cfg.tmp" && mv "$names_cfg.tmp" "$names_cfg"
fi
names_merge "$(member studio "$names_self_key" 5 "{\"named_at\": $later}")" "$(member desk "$host_spare_key" 5 "{\"named_at\": $later}")" >/dev/null
jq -e --arg hk "$host_spare_key" '.self.name == "studio" and .peers.studio == null and .peers.desk.host_key == $hk' "$names_cfg" >/dev/null ||
  fail "a machine takes the name the Circle gave it, and frees its old one" "$(jq -c '[.self, .peers.desk]' "$names_cfg")"

# Removals follow the machine, not the name.
names_circle remove desk >/dev/null 2>&1
names_merge "$(member renamed-desk "$host_spare_key" 6 "{\"named_at\": $(( later + 5 ))}")" >/dev/null
jq -e '.peers["renamed-desk"] == null' "$names_cfg" >/dev/null || fail "a removed machine can't return under another name"
names_merge "$(jq -nc --arg hk "$omarchy3_key" --argjson ts "$(( later + 9 ))" '{"other-name": {host_key: $hk, updated_at: $ts, removed: true}}')" >/dev/null
jq -e '.peers.laptop.removed == true' "$names_cfg" >/dev/null || fail "a removal finds the machine under the name it has here"
names_merge "$(jq -nc --arg hk "$omarchy3_key" --argjson ts "$(( later + 9 ))" '{"omarchy-3": {host_key: $hk, updated_at: $ts, removed: true}}')" >/dev/null
jq -e '.peers["omarchy-3"].removed == false' "$names_cfg" >/dev/null || fail "a removal leaves a newer machine with that name alone"
pass "names and removals follow each machine around the Circle"

# Joining a machine that's already in a Circle makes one Circle out of two.
their_circle=$(jq -nc --arg a "$host_key_b" '{name: "tower", named_at: 7, peers: {studio: $a}}')
join_out=$(MOCK_CIRCLE="$their_circle" names_circle add 192.168.1.80)
grep -q "Added tower to Circle" <<<"$join_out" || fail "a machine keeps the name it has in its own Circle" "$join_out"
grep -q "this machine is now called studio-2" <<<"$join_out" || fail "we step aside when our name is taken there" "$join_out"
their_circle=$(jq -nc --arg a "$host_key_b" '{name: "attic", named_at: 7, peers: {tower: $a}}')
if MOCK_CIRCLE="$their_circle" names_circle add 192.168.1.81 >/dev/null 2>"$test_dir/clash.err"; then
  fail "add refuses Circles that use one name for two machines"
fi
grep -q "both Circles have a machine called 'tower'" "$test_dir/clash.err" || fail "add says which name clashes" "$(<"$test_dir/clash.err")"
pass "joining two Circles settles their names"

# Each machine picks a route that works from where it is.
MOCK_HOST_KEY="$host_c_new" names_merge \
  "$(member away "$host_key_b" 5 '{"via": "tailscale", "tailscale_ip": "100.99.9.9"}')" \
  "$(member shared "$host_c_new" 5 '{"via": "lan", "tailscale_ip": "100.90.162.80"}')" >/dev/null
jq -e '.peers.away | .via == "lan" and .reach == "local"' "$names_cfg" >/dev/null ||
  fail "a machine on another tailnet is reached over the local network" "$(jq -c .peers.away "$names_cfg")"
jq -e '.peers.shared | .via == "tailscale" and .reach == "anywhere"' "$names_cfg" >/dev/null ||
  fail "a machine on our tailnet is reached over it" "$(jq -c .peers.shared "$names_cfg")"
other_ssh_key=$(new_key other_ssh)
names_merge "$(member nearby "$other_ssh_key" 5)" >/dev/null
names_merge "$(member nearby "$other_ssh_key" 6 '{"via": "tailscale", "tailscale_ip": "100.90.162.80"}')" >/dev/null
[[ $(jq -r '.peers.nearby.via' "$names_cfg") == "lan" ]] || fail "a tailnet address with another host key doesn't replace a working route"
MOCK_HOST_KEY="$other_ssh_key" names_merge "$(member nearby "$other_ssh_key" 7 '{"via": "tailscale", "tailscale_ip": "100.90.162.80"}')" >/dev/null
[[ $(jq -r '.peers.nearby.via' "$names_cfg") == "tailscale" ]] || fail "a tailnet address with the right host key is used"
pass "roster routes fit this machine's own networks"

# Hostname twins can swap .local names when they restart.
cat >"$test_dir/bin/avahi-browse" <<'STUB'
#!/bin/bash
printf '=;wlan0;IPv4;x;_ssh._tcp;local;%s;192.168.1.9;22;\n' unrelated.local away-2.local
STUB
chmod +x "$test_dir/bin/avahi-browse"
PATH="$test_dir/bin:$PATH" XDG_CONFIG_HOME="$names_home" MOCK_HOST_KEY="$host_key_b" bash -c '
  source "$OMARCHY_PATH/bin/omarchy-circle-functions"
  circle_find_lan_peer away "$1"' _ "$host_key_b" || fail "a machine is found again under its new .local name"
[[ $(jq -r '.peers.away.lan_host' "$names_cfg") == "away-2.local" ]] || fail "the new .local name is saved"
rm -f "$test_dir/bin/avahi-browse"
pass "a swapped .local name is found by its host key"

# An SSH key made after the Circle was set up still reaches the other machines.
keyless_home="$test_dir/keyless"
mkdir -p "$keyless_home/.ssh"
HOME="$keyless_home" XDG_CONFIG_HOME="$keyless_home/.config" run_circle refresh
[[ $(jq -r '.self.ssh_pubkey' "$keyless_home/.config/omarchy/circle.json") == "" ]] || fail "a machine can start without an SSH key"
if HOME="$keyless_home" XDG_CONFIG_HOME="$keyless_home/.config" run_circle add nyc-a2 >/dev/null 2>"$test_dir/keyless.err"; then
  fail "add refuses without an SSH key here"
fi
grep -q "no SSH key" "$test_dir/keyless.err" || fail "add explains the missing SSH key" "$(<"$test_dir/keyless.err")"
mkdir -p "$keyless_home/keys"
cp "$test_dir/self" "$keyless_home/keys/workstation"
HOME="$keyless_home" XDG_CONFIG_HOME="$test_dir/host-key-only" MOCK_IDENTITY="$keyless_home/keys/workstation" run_circle add nyc-a2 >/dev/null ||
  fail "a key set up for just that host is enough"
[[ $(jq -r '.self.ssh_pubkey' "$test_dir/host-key-only/omarchy/circle.json") == "$self_key" ]] || fail "the host's own key is shared"
# A private key is enough; its .pub file can be missing.
cp "$test_dir/self" "$keyless_home/.ssh/id_ed25519"
late_roster=$(HOME="$keyless_home" XDG_CONFIG_HOME="$keyless_home/.config" run_circle refresh --merge <<<'{"version":1,"members":{}}')
jq -e --arg pk "$self_key" 'any(.members[]; .ssh_pubkey == $pk)' <<<"$late_roster" >/dev/null ||
  fail "a later SSH key is shared with the Circle" "$late_roster"
pass "an SSH key made later is picked up"

for tag in $(grep -o 'circle:[a-z0-9.-]*$' "$real_ak"); do
  "$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag "$tag"
done

# Injection guard: tampered circle.json with whitespace/newlines in ssh_host is rejected by ssh_config renderer.
jq '.peers["bad"] = {kind:"machine", via:"ssh", ssh_host:"1.2.3.4\nProxyCommand evil", ssh_user:"dhh", ssh_port:22, outbound:["drop"], inbound:[]}' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
if (source "$ROOT/bin/omarchy-circle-functions" && circle_render_ssh_config) >/dev/null 2>&1; then
  fail "circle_render_ssh_config must reject newline injection in ssh_host"
fi
jq 'del(.peers["bad"])' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
pass "ssh_config renderer blocks field injection from circle.json"

# Auto-enable local sshd during circle add when sshd.service is inactive.
sshd_omarchy="$test_dir/sshd-omarchy"
mkdir -p "$sshd_omarchy/bin"
ln -s "$ROOT"/bin/* "$sshd_omarchy/bin/"
rm -f "$sshd_omarchy/bin/omarchy-security-sshd"
sshd_calls="$test_dir/sshd.calls"
sshd_roster="$test_dir/sshd.roster"
cat >"$sshd_omarchy/bin/omarchy-security-sshd" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$sshd_calls"
cp "$cfg" "$sshd_roster" || exit 98
grep -q "circle:" "\$HOME/.ssh/authorized_keys" || exit 99
exit "\${STUB_SSHD_RC:-0}"
STUB
chmod +x "$sshd_omarchy/bin/omarchy-security-sshd"

sshd_stub_bin="$test_dir/sshd-bin"
mkdir -p "$sshd_stub_bin"
cat >"$sshd_stub_bin/systemctl" <<'STUB'
#!/bin/bash
if [[ $1 == "is-active" && $3 == "sshd.service" ]]; then
  exit "${STUB_SSHD_ACTIVE:-1}"
fi
exit 0
STUB
chmod +x "$sshd_stub_bin/systemctl"

: >"$sshd_calls"
OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" --name setup-peer -- nyc-a2 >/dev/null
grep -qxF -- "--existing-keys" "$sshd_calls" || fail "circle add automatically enables sshd with --existing-keys when inactive"
jq -e '.peers["setup-peer"] == null' "$sshd_roster" >/dev/null || fail "pending SSH setup leaves the peer out of the shared roster"
jq -e '.peers["setup-peer"].removed == false' "$cfg" >/dev/null || fail "successful SSH setup publishes the peer"
run_circle remove setup-peer >/dev/null 2>&1

: >"$sshd_calls"
OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=0 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" nyc-a2 >/dev/null
[[ ! -s $sshd_calls ]] || fail "circle add skips enabling sshd when sshd.service is already active"

if OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 STUB_SSHD_RC=1 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" --name rollback-peer -- nyc-a2 >/dev/null 2>&1; then
  fail "circle add fails when enabling local sshd fails"
fi
! jq -e '.peers["rollback-peer"]' "$cfg" >/dev/null 2>&1 || fail "failed sshd setup rolls back peer from circle.json"
! grep -q "circle:rollback-peer" "$real_ak" || fail "failed sshd setup rolls back peer from authorized_keys"
! grep -q "circle-rollback-peer" "$kh" || fail "failed sshd setup rolls back peer from known_hosts"
! grep -q "^Host rollback-peer$" "$ssh_cfg" || fail "failed sshd setup rolls back peer from ssh_config"
pass "circle add automatically enables local sshd when inactive, skips when active, and rolls back on failure"

# --- 3. Circle panel Model.js ---

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/circle/Model.js')

const status = {
  peers: [
    { name: 'nyc-a2', via: 'tailscale', tailscale_ip: '100.121.105.104', tailscale_dns: 'nyc-a2.tail.ts.net', state: 'online' },
    { name: 'old-box', via: 'tailscale', tailscale_ip: '100.121.105.99', removed: true }
  ]
}
const serviceStates = {
  demo: { enabled: true, active: true, peers: [{ name: 'nyc-a2', paired: true, connected: true, status: 'ready' }] }
}
const peers = Model.buildPeers(status, serviceStates)
assertEqual(peers.length, 1, 'buildPeers omits removed tombstones')
assertEqual(peers[0].pluginStatus, 'ready', 'buildPeers merges generic active plugin service peer status')

const discovered = [
  { name: 'nyc-a2', target: 'nyc-a2', ip: '100.121.105.104', via: 'tailscale', reach: 'anywhere' },
  { name: 'cph-spark1', target: 'cph-spark1', ip: '100.90.162.80', via: 'tailscale', reach: 'anywhere' }
]
const candidates = Model.filterDiscoveredCandidates(discovered, peers)
assertEqual(candidates.length, 1, 'filterDiscoveredCandidates omits machines already in Circle')
assertEqual(candidates[0].name, 'cph-spark1', 'filterDiscoveredCandidates keeps remaining candidates')

const plugins = [
  { id: 'demo', name: 'Demo', icon: 'f', available: true, command: [], service: { label: 'Demo', icon: 'f' } },
  { id: 'sample', name: 'Sample', icon: 'x', onlineOnly: true, available: true, command: ['/usr/bin/sample', '%peer%'], service: null },
  { id: 'missing', name: 'Missing', icon: 'z', onlineOnly: true, available: false, command: ['nope'], service: null }
]
assertEqual(Model.servicePlugins(plugins).length, 1, 'servicePlugins returns available plugins declaring a service row')
const actsOnline = Model.actionsForPeer(plugins, { name: 'nyc-a2', address: '100.121.105.104', sshUser: 'dhh', online: true })
assertEqual(actsOnline.length, 1, 'actionsForPeer filters by command and availability')
assertEqual(actsOnline[0].id, 'sample', 'actionsForPeer includes matching plugin')
const actsOffline = Model.actionsForPeer(plugins, { name: 'nyc-a2', address: '100.121.105.104', online: false, state: 'offline' })
assertEqual(actsOffline.length, 0, 'actionsForPeer hides onlineOnly plugins when peer is offline')
const actsConfigured = Model.actionsForPeer(plugins, { name: 'direct-box', address: '203.0.113.5', online: false, state: 'configured' })
assertEqual(actsConfigured.length, 1, 'actionsForPeer allows configured direct SSH peers to launch onlineOnly actions')
const argv = Model.expandPluginCommand(['/usr/bin/sample', '%peer%', '%address%'], { name: 'nyc-a2', address: '100.121.105.104', sshUser: 'dhh' })
assertEqual(argv[0], '/usr/bin/sample', 'expandPluginCommand preserves the resolved executable')
assertEqual(argv[1], 'nyc-a2', 'expandPluginCommand substitutes %peer%')
assertEqual(argv[2], '100.121.105.104', 'expandPluginCommand substitutes %address%')
JS
pass "Circle panel Model.js filters candidates, merges plugin service state, and expands plugin actions"

# --- 4. Circle plugins (Folio-style package & user manifests and hooks) ---

run_circle add nyc-a2 >/dev/null
ln -s "$(type -P true)" "$test_dir/bin/omarchy-circle-custom"
cat >"$user_plugins/custom.json" <<'JSON'
{
  "circle": 1,
  "id": "custom",
  "name": "Custom action",
  "icon": "★",
  "requires": ["omarchy-circle-custom"],
  "order": 20,
  "command": ["omarchy-circle-custom", "%peer%"]
}
JSON
cat >"$user_plugins/uninstalled.json" <<'JSON'
{
  "circle": 1,
  "id": "uninstalled",
  "name": "Missing tool",
  "icon": "?",
  "requires": ["definitely-not-a-real-binary-xyz"],
  "order": 30,
  "command": ["definitely-not-a-real-binary-xyz", "%peer%"]
}
JSON

pl_json=$(run_circle plugins --json)
[[ $(jq -r 'map(select(.source == "user") | .id) | join(",")' <<<"$pl_json") == "sample,custom" ]] ||
  fail "circle plugins loads available user plugins and hides unavailable ones" "$pl_json"
[[ $(jq -r 'map(select(.id == "custom"))[0].command[0]' <<<"$pl_json") == "$test_dir/bin/omarchy-circle-custom" ]] ||
  fail "circle plugins resolves user actions from PATH" "$pl_json"
pl_all=$(run_circle plugins --json --all)
[[ $(jq -r 'map(select(.source == "user") | .id) | join(",")' <<<"$pl_all") == "sample,custom,uninstalled" ]] ||
  fail "circle plugins --all includes unavailable plugins" "$pl_all"

# Package-installed plugins in system dir load cleanly.
sys_plugins="$test_dir/sys-plugins"
mkdir -p "$sys_plugins"
cat >"$sys_plugins/pkgplugin.json" <<'JSON'
{
  "circle": 1,
  "id": "pkgplugin",
  "name": "Package Plugin",
  "icon": "★",
  "requires": ["sh"],
  "order": 15,
  "command": ["sh", "-c", "echo %peer%"]
}
JSON
pkg_json=$(OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$sys_plugins" run_circle plugins --json)
jq -e 'any(.[]; .id == "pkgplugin" and .source == "package")' <<<"$pkg_json" >/dev/null ||
  fail "circle plugins loads package-installed manifests from system plugins dir" "$pkg_json"
pass "circle plugins loads package & user Folio-style manifests and resolves executables from PATH"

# Plugin hooks (reconcile + peer-added) run automatically when peers are added.
export CIRCLE_HOOK_LOG="$test_dir/hooks.log"
cat >"$user_plugins/pingpong.json" <<'JSON'
{
  "circle": 1,
  "id": "pingpong",
  "name": "Ping",
  "icon": "★",
  "requires": ["sh"],
  "order": 25,
  "command": ["sh", "-c", "echo ping %peer%"],
  "hooks": {
    "reconcile": ["sh", "-c", "printf 'reconcile:%s\n' \"$1\" >>\"$CIRCLE_HOOK_LOG\"", "sh", "%peer%"]
  }
}
JSON
: >"$CIRCLE_HOOK_LOG"
jq '.hooks.reconcile = ["circle-test-missing-hook"]' "$user_plugins/sample.json" >"$test_dir/sample-with-hook.json"
mv "$test_dir/sample-with-hook.json" "$user_plugins/sample.json"
run_circle add nyc-a2 >/dev/null
[[ $(<"$CIRCLE_HOOK_LOG") == "reconcile:nyc-a2" ]] || fail "adding a peer runs the existing reconcile hook"
jq 'del(.hooks)' "$user_plugins/sample.json" >"$test_dir/sample-without-hook.json"
mv "$test_dir/sample-without-hook.json" "$user_plugins/sample.json"
jq --arg script 'printf "peer-added:%s\n" "$1" >>"$CIRCLE_HOOK_LOG"' \
  '.hooks["peer-added"] = ["sh", "-c", $script, "sh", "%peer%"]' \
  "$user_plugins/pingpong.json" >"$user_plugins/pingpong.json.tmp" && mv "$user_plugins/pingpong.json.tmp" "$user_plugins/pingpong.json"
: >"$CIRCLE_HOOK_LOG"
run_circle add nyc-a2 >/dev/null
[[ $(<"$CIRCLE_HOOK_LOG") == "peer-added:nyc-a2" ]] || fail "adding a peer prefers the peer-added hook and runs it once"
pass "adding a peer runs peer-added or falls back to reconcile"

: >"$CIRCLE_HOOK_LOG"
shared_peer=$(jq -n --argjson ts "$(( ts_del + 1 ))" --arg hk "$host_c_key" --arg pk "$peer_c_key" '
  {version: 1, members: {"shared-desk": {
    via: "lan", lan_host: "shared-desk.local", ssh_user: "dhh",
    host_key: $hk, ssh_pubkey: $pk, updated_at: $ts
  }}}
')
run_circle refresh --merge <<<"$shared_peer" >/dev/null
run_circle refresh --merge <<<"$shared_peer" >/dev/null
jq '.members["shared-desk"].updated_at += 1' <<<"$shared_peer" | run_circle refresh --merge >/dev/null
[[ $(<"$CIRCLE_HOOK_LOG") == $'peer-added:shared-desk\nreconcile:shared-desk' ]] ||
  fail "roster import runs peer-added once and reconciles later updates" "$(<"$CIRCLE_HOOK_LOG")"
rm -f "$user_plugins/pingpong.json"
pass "roster import runs peer-added once and reconciles later updates"

# --- 6. Local network (.local / Avahi) discovery, LAN-only reachability, and auto-upgrade ---

cat >"$test_dir/bin/avahi-browse" <<'STUB'
#!/bin/bash
cat <<'AVAHI'
=;wlan0;IPv4;Studio Desk;_ssh._tcp;local;studio-desk.local;192.168.1.40;22;
=;wlan0;IPv4;Spark Box;_ssh._tcp;local;cph-spark1.local;192.168.1.50;22;
AVAHI
STUB
chmod +x "$test_dir/bin/avahi-browse"

disc_json=$(PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-discover")
# cph-spark1 is on BOTH Tailscale and Avahi: must appear only ONCE as 'anywhere' (Tailscale), while studio-desk appears as 'local' (LAN only).
[[ $(jq -r 'map("\(.name):\(.reach)") | join(",")' <<<"$disc_json") == "cph-spark1:anywhere,dual-box:anywhere,studio-desk:local" ]] ||
  fail "circle-discover deduplicates Tailscale+Avahi machines and marks .local-only peers as local" "$disc_json"
[[ $(jq -r '.[] | select(.name == "studio-desk") | .subtitle' <<<"$disc_json") == "studio-desk.local · LAN only" ]] ||
  fail "circle-discover tags LAN-only subtitle" "$disc_json"
pass "circle-discover combines Tailscale and Avahi .local with Anywhere-first deduplication"

# Adding studio-desk.local without remote Tailscale records via=lan, reach=local.
lan_out=$(run_circle add studio-desk.local)
grep -q "LAN only" <<<"$lan_out" || fail "adding .local peer without Tailscale announces LAN only" "$lan_out"
[[ $(jq -r '.peers["studio-desk"].via' "$cfg") == "lan" ]] || fail ".local peer stores via=lan"
[[ $(jq -r '.peers["studio-desk"].reach' "$cfg") == "local" ]] || fail ".local peer stores reach=local"
grep -A4 '^Host studio-desk$' "$ssh_cfg" | grep -q 'HostName studio-desk.local' ||
  fail "ssh_config routes lan peer to .local hostname with pinned HostKeyAlias" "$(<"$ssh_cfg")"
long_slug="studio-desk-with-a-long-name-for-another-circle-enrollment"
run_circle add studio-two.local --name "$long_slug" >/dev/null
socket_path=$(ssh -G -F "$ssh_cfg" studio-desk 2>/dev/null | sed -n 's/^controlpath //p')
long_socket_path=$(ssh -G -F "$ssh_cfg" "$long_slug" 2>/dev/null | sed -n 's/^controlpath //p')
[[ -n $socket_path && -n $long_socket_path && $socket_path != "$long_socket_path" ]] ||
  fail "ssh_config isolates multiplexing sockets by Circle peer"
# OpenSSH appends a dot and 16 random characters when binding the socket.
(( ${#long_socket_path} + 17 <= 107 )) ||
  fail "OpenSSH can bind the multiplexing socket for a long Circle peer name" "$long_socket_path"
run_circle remove "$long_slug" >/dev/null
# A machine with no route back is refused before anything is saved, including when
# our .local name answers from some other machine over there.
for back_addr in "" 192.168.7.7; do
  if MOCK_BACK_ADDR="$back_addr" run_circle add 203.0.113.5 --name far-box >/dev/null 2>"$test_dir/far.err"; then
    fail "add refuses a machine with no route back (resolved: '$back_addr')"
  fi
  grep -q "can't reach this machine back" "$test_dir/far.err" || fail "add explains the missing route back" "$(<"$test_dir/far.err")"
done
jq -e '.peers["far-box"] == null' "$cfg" >/dev/null || fail "a refused machine stays out of circle.json"
! grep -q "circle:far-box" "$real_ak" || fail "a refused machine is not authorized"
! grep -q "circle-far-box" "$kh" || fail "a refused machine's host key is not pinned"
run_circle add 203.0.113.5 --name far-box >/dev/null || fail "add accepts an SSH host that can reach us on the local network"
run_circle remove far-box >/dev/null
pass "add refuses machines with no route back"
# Explicit --via ssh must not be rewritten to lan even for a private IP.
run_circle add 192.168.1.99 --name raw-ssh --via ssh >/dev/null
[[ $(jq -r '.peers["raw-ssh"].via' "$cfg") == "ssh" ]] || fail "--via ssh preserves ssh transit for private IP"
run_circle remove raw-ssh >/dev/null
# LAN peer without Avahi advertisement remains 'configured' (not 'offline') so direct SSH/Drop actions stay usable.
cat >"$test_dir/bin/avahi-browse" <<'STUB'
#!/bin/bash
exit 1
STUB
chmod +x "$test_dir/bin/avahi-browse"
lan_state=$(run_circle status --json | jq -r '.peers[] | select(.name == "studio-desk") | .state')
[[ $lan_state == "configured" ]] || fail "LAN peer without Avahi advertisement stays configured" "$lan_state"
pass "add enrolls .local peer as LAN-only, isolates ControlPath, honors --via ssh, and keeps unadvertised LAN peers usable"

# When a .local peer also reports a Tailscale IP during probe (and local Tailscale is up), it auto-graduates to Anywhere.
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
cat <<EOF
pubkey=$peer_key
lan_host=dual-box.local
ts_ip=\${MOCK_PEER_TS_IP:-100.64.0.77}
back_addr=\${MOCK_BACK_ADDR-192.168.1.10}
EOF
STUB
chmod +x "$test_dir/bin/ssh"

dual_out=$(run_circle add dual-box.local 2>"$test_dir/dual.err")
! grep -q "LAN only" <<<"$dual_out" || fail "dual-homed .local + Tailscale peer graduates to Anywhere" "$dual_out"
[[ $(jq -r '.peers["dual-box"].via' "$cfg") == "tailscale" ]] || fail "dual-homed peer graduates via to tailscale"
[[ $(jq -r '.peers["dual-box"].reach' "$cfg") == "anywhere" ]] || fail "dual-homed peer graduates reach to anywhere"
[[ $(jq -r '.peers["dual-box"].tailscale_dns' "$cfg") == "dual-box.tail.ts.net" ]] ||
  fail "dual-homed peer records the verified Tailscale DNS name"
grep -qF "has Tailscale SSH enabled" "$test_dir/dual.err" ||
  fail "LAN promotion preserves the Tailscale SSH warning"
pass "adding .local peer with Tailscale auto-graduates to Anywhere"

MOCK_PEER_TS_IP=100.64.0.78 run_circle add other-box.local >/dev/null
[[ $(jq -r '.peers["other-box"].via' "$cfg") == "lan" ]] ||
  fail "add keeps the LAN route for a Tailscale address outside the local peer list"
pass "add keeps a working LAN route when the peer is outside the local tailnet"

MOCK_BACK_ADDR="" run_circle add tailnet-box --name tailnet-box --via ssh >/dev/null ||
  fail "add accepts an SSH host that shares our tailnet"
run_circle remove tailnet-box >/dev/null
pass "a shared tailnet counts as the route back"

MOCK_KEYSCAN_MISMATCH_ADDR=100.64.0.77 run_circle add mismatch.local >/dev/null
[[ $(jq -r '.peers["mismatch"].via' "$cfg") == "lan" ]] ||
  fail "add keeps the LAN route when the Tailscale host key differs"
pass "add keeps a working LAN route when the Tailscale endpoint has a different host key"

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/circle/Model.js')
const t = (k) => ({ 'circle.lanOnly': 'LAN only', 'circle.lanTag': 'LAN', 'circle.offline': 'offline', 'circle.synced': 'synced' }[k] || k)

assertEqual(
  Model.peerMetaText({ state: 'offline', reach: 'local' }, t),
  'LAN only',
  'offline LAN-only machine explains it is LAN only'
)
assertEqual(
  Model.peerMetaText({ state: 'offline', reach: 'anywhere' }, t),
  'offline',
  'offline Anywhere machine shows offline'
)
assertEqual(
  Model.peerMetaText({ state: 'configured', reach: 'anywhere', address: '203.0.113.5' }, t),
  '203.0.113.5',
  'configured direct-SSH machine shows its address'
)
assertEqual(
  Model.peerMetaText({ state: 'online', reach: 'local', address: 'desktop.local', pluginStatus: 'synced' }, t),
  'LAN · synced',
  'plugin status remains visible for a peer without hardware data'
)
JS
pass "Model.js distinguishes LAN-only vs Anywhere in machine row status"
