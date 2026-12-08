#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
export XDG_RUNTIME_DIR="$test_dir/run"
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
      "OS": "linux"
    }
  }
}
JSON
  exit 0
fi
exit 1
STUB

cat >"$test_dir/bin/ssh-keyscan" <<STUB
#!/bin/bash
if [[ -n \${MOCK_KEYSCAN_MISMATCH_ADDR:-} && \${!#} == "\$MOCK_KEYSCAN_MISMATCH_ADDR" ]]; then
  printf '%s %s\n' "\${!#}" "$host_key_b"
  exit 0
fi
printf '100.121.105.104 %s\n' "\${MOCK_HOST_KEY:-$host_key_a}"
STUB

cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
# Support ssh -G, ssh -O check/exit, probe, and status --refresh failure modes.
for (( i=1; i<=\$#; i++ )); do
  arg="\${!i}"
  if [[ \$arg == "-G" ]]; then
    next=\$((i + 1))
    printf 'hostname %s\nuser dhh\nport 22\n' "\${!next}"
    exit 0
  fi
  if [[ \$arg == "-O" ]]; then
    exit 1
  fi
done

case "\${MOCK_SSH_MODE:-probe}" in
probe)
  cat <<EOF
arch=x86_64
cores=32
ram_gb=64
gpu=RTX 5090
edition=desktop
pubkey=$peer_key
EOF
  exit 0
  ;;
ok)
  exit 0
  ;;
drop)
  exec "\$OMARCHY_PATH/bin/omarchy-circle-receive" drop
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

# Adding nyc-a2 auto-detects Tailscale, silently pins host key (TOFU), probes HW, keeps inbound empty.
add_out=$(run_circle add nyc-a2)
grep -q "Added nyc-a2 to Circle (tailscale · 100.121.105.104)" <<<"$add_out" ||
  fail "add auto-detects Tailscale peer by MagicDNS short name" "$add_out"

cfg="$HOME/.config/omarchy/circle.json"
ssh_cfg="$HOME/.config/omarchy/circle/ssh_config"
kh="$HOME/.config/omarchy/circle/known_hosts"

[[ $(jq -r '.peers["nyc-a2"].cores' "$cfg") == "32" ]] || fail "add records probed cores"
[[ $(jq -r '.peers["nyc-a2"].inbound | length' "$cfg") == "0" ]] || fail "add keeps inbound empty by default"
grep -qxF "circle-nyc-a2 $host_key_a" "$kh" || fail "add pins host key under HostKeyAlias" "$(<"$kh")"
grep -q "HostKeyAlias circle-nyc-a2" "$ssh_cfg" || fail "ssh_config sets HostKeyAlias" "$(<"$ssh_cfg")"
grep -q "ForwardAgent no" "$ssh_cfg" || fail "ssh_config disables ForwardAgent" "$(<"$ssh_cfg")"
grep -q "StrictHostKeyChecking yes" "$ssh_cfg" || fail "ssh_config enforces StrictHostKeyChecking" "$(<"$ssh_cfg")"
! grep -q "circle:nyc-a2" "$real_ak" || fail "default one-way add does not authorize inbound key"
pass "add enrolls Tailscale peer, pins host key, generates isolated ssh_config, stays one-way"

mkdir -p "$test_dir/one/-notes" "$test_dir/two/-notes"
printf 'first\n' >"$test_dir/one/-notes/note.txt"
printf 'second\n' >"$test_dir/two/-notes/note.txt"
drop_test_dir="$test_dir/sent"
MOCK_SSH_MODE=drop OMARCHY_CIRCLE_DROP_DIR="$drop_test_dir" OMARCHY_CIRCLE_NO_NOTIFY=1 \
  run_circle drop nyc-a2 "$test_dir/one/-notes" "$test_dir/two/-notes" >/dev/null
[[ $(tar -xOzf "$drop_test_dir/-notes.tar.gz" -- -notes/note.txt) == "first" ]] ||
  fail "Drop sends the first folder under its original name"
[[ $(tar -xOzf "$drop_test_dir/-notes.tar (2).gz" -- -notes/note.txt) == "second" ]] ||
  fail "Drop sends the second folder's own contents"
pass "Drop archives two dash-prefixed folders with the same name independently"

printf 'plain file\n' >"$test_dir/--"
(
  cd "$test_dir"
  export MOCK_SSH_MODE=drop OMARCHY_CIRCLE_DROP_DIR="$drop_test_dir" OMARCHY_CIRCLE_NO_NOTIFY=1
  run_circle drop nyc-a2 -- >/dev/null
)
[[ $(<"$drop_test_dir/--") == "plain file" ]] || fail "Drop sends a file named --"
pass "Drop handles a file named -- without confusing it with the stream argument separator"

# Re-adding the same peer when host key changed must fail loudly.
if MOCK_HOST_KEY="$host_key_b" run_circle add nyc-a2 >/dev/null 2>&1; then
  fail "add must reject a changed host key for an already-pinned peer"
fi
grep -qxF "circle-nyc-a2 $host_key_a" "$kh" || fail "failed re-add preserves pinned host key"
pass "add rejects changed host key without overwriting pin"

# Trust: granting inbound non-shell writes restrict,command=; granting +shell lifts it; removing strips it.
run_circle trust nyc-a2 +backup -theme --inbound +drop +theme >/dev/null
grep -qxF "restrict,command=\"omarchy-circle-serve nyc-a2\" $peer_key circle:nyc-a2" "$real_ak" ||
  fail "trust writes restrict,command= for non-shell inbound verbs" "$(<"$real_ak")"
[[ $(jq -r '.peers["nyc-a2"].outbound | index("backup") != null' "$cfg") == "true" ]] || fail "trust adds outbound scope"
[[ $(jq -r '.peers["nyc-a2"].outbound | index("theme") == null' "$cfg") == "true" ]] || fail "trust removes outbound scope"

run_circle trust nyc-a2 --inbound +shell >/dev/null
grep -qxF "$peer_key circle:nyc-a2" "$real_ak" || fail "trust +shell writes unrestricted circle tag" "$(<"$real_ak")"

run_circle trust nyc-a2 --inbound -drop -theme -shell >/dev/null
! grep -q "circle:nyc-a2" "$real_ak" || fail "removing all inbound verbs strips circle tag" "$(<"$real_ak")"
pass "trust enforces restrict,command=, +shell opt-in, and clean revocation"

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
grep -q "nyc-a2.*reachable.*tailscale.*32c x86_64 64G" <<<"$st_table" ||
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

# Guest cannot be granted +shell.
jq '.peers["sarah"] = {kind:"guest", via:"tailscale", tailscale_ip:"100.64.0.9", ssh_user:"sarah", ssh_port:22, ssh_pubkey:$pk, ssh_key_fp:"SHA256:x", outbound:["drop"], inbound:["drop"]}' \
  --arg pk "$peer_key" "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
if run_circle trust sarah --inbound +shell >/dev/null 2>&1; then
  fail "trust must never allow granting +shell to a guest"
fi
run_circle trust sarah --inbound +models >/dev/null
grep -qxF "restrict,port-forwarding,permitopen=\"127.0.0.1:11431\",command=\"omarchy-circle-serve sarah\" $peer_key circle-guest:sarah" "$real_ak" ||
  fail "guest inbound writes locked-down permitopen + receive command" "$(<"$real_ak")"
pass "guests are strictly blocked from +shell and locked down in authorized_keys"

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

# Remove strips circle tag, pinned host key, and warns on residual github: key.
run_circle trust nyc-a2 --inbound +drop >/dev/null
remove_err=$(run_circle remove nyc-a2 2>&1 >/dev/null) ||
  fail "remove completes successfully" "$remove_err"
! jq -e '.peers["nyc-a2"]' "$cfg" >/dev/null 2>&1 || fail "remove deletes peer from circle.json"
! grep -q "circle:nyc-a2" "$real_ak" || fail "remove strips circle:nyc-a2 from authorized_keys"
! grep -q "circle-nyc-a2" "$kh" || fail "remove deletes HostKeyAlias from known_hosts"
grep -q "still authorized in ~/.ssh/authorized_keys" <<<"$remove_err" ||
  fail "remove warns loudly when the same key remains authorized under github:<user>" "$remove_err"
pass "remove cleans all state and warns on residual github: key access"

# Injection guard: tampered circle.json with whitespace/newlines in ssh_host is rejected by ssh_config renderer.
jq '.peers["bad"] = {kind:"machine", via:"ssh", ssh_host:"1.2.3.4\nProxyCommand evil", ssh_user:"dhh", ssh_port:22, outbound:["drop"], inbound:[]}' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
if (source "$ROOT/bin/omarchy-circle-functions" && circle_render_ssh_config) >/dev/null 2>&1; then
  fail "circle_render_ssh_config must reject newline injection in ssh_host"
fi
jq 'del(.peers["bad"])' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
pass "ssh_config renderer blocks field injection from circle.json"

# --- 3. Circle Sync (~/Circle Syncthing 2 config, opt-in guard, scope & removal reconciliation) ---

self_st_id="AAAAAAA-BBBBBBB-CCCCCCC-DDDDDDD-EEEEEEE-FFFFFFF-GGGGGGG-HHHHHHH"
peer_st_id="2222222-3333333-4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB"
peer2_st_id="3333333-4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB-CCCCCCC"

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
cat >"$test_dir/bin/systemctl" <<'STUB'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"${SYSTEMCTL_LOG:?}"
exit 0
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
chmod +x "$test_dir/bin/pkexec"
cat >"$test_dir/bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$test_dir/bin/syncthing" "$test_dir/bin/systemctl" "$test_dir/bin/ufw" "$test_dir/bin/sudo"

export SYSTEMCTL_LOG="$test_dir/systemctl.log"
: >"$SYSTEMCTL_LOG"

# Registering a peer while file sharing is OFF must be refused.
if run_circle sync --register-peer desk "$peer2_st_id" 100.64.0.50 22737 >/dev/null 2>&1; then
  fail "sync --register-peer must refuse when file sharing is off"
fi
pass "sync --register-peer refuses when file sharing is off"

# Re-add nyc-a2 with file sharing already on (probed syncthing_id), then turn sync on.
cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
for (( i=1; i<=\$#; i++ )); do
  arg="\${!i}"
  if [[ \$arg == "-G" ]]; then
    next=\$((i + 1))
    printf 'hostname %s\nuser dhh\nport 22\n' "\${!next}"
    exit 0
  fi
  if [[ \$arg == "-O" ]]; then
    exit 1
  fi
done
# Distinguish add probe vs sync probe vs register-peer call by inspecting stdin.
stdin_data=\$(cat)
if [[ \$stdin_data == *"--register-peer"* ]]; then
  printf '%s\n' "\$stdin_data" >>"$test_dir/register.log"
  exit 0
elif [[ \$stdin_data == *"arch="* ]]; then
  cat <<EOF
arch=x86_64
cores=32
ram_gb=64
gpu=RTX 5090
edition=desktop
pubkey=$peer_key
sync_enabled=true
syncthing_id=$peer_st_id
sync_port=22737
EOF
else
  cat <<EOF
enabled=true
syncthing_id=$peer_st_id
sync_port=22737
EOF
fi
STUB
chmod +x "$test_dir/bin/ssh"

run_circle add nyc-a2 >/dev/null
run_circle sync on >/dev/null

st_cfg="$HOME/.local/state/omarchy/circle-syncthing/config.xml"
[[ -f $st_cfg ]] || fail "sync on creates config.xml"
[[ -d "$HOME/Circle/.stfolder" ]] || fail "sync on creates ~/Circle/.stfolder"
grep -q 'version="51"' "$st_cfg" || fail "config.xml uses Syncthing 2 version 51" "$(<"$st_cfg")"
grep -q "<device id=\"$peer_st_id\" name=\"nyc-a2\"" "$st_cfg" || fail "config.xml includes sync-scoped peer" "$(<"$st_cfg")"
grep -q "<address>tcp://100.121.105.104:22737</address>" "$st_cfg" || fail "config.xml pins peer Tailscale address and port" "$(<"$st_cfg")"
grep -q "<globalAnnounceEnabled>false</globalAnnounceEnabled>" "$st_cfg" || fail "config.xml disables global discovery"
grep -q "<relaysEnabled>false</relaysEnabled>" "$st_cfg" || fail "config.xml disables relays"
grep -q "<natEnabled>false</natEnabled>" "$st_cfg" || fail "config.xml disables NAT traversal"
grep -q "<unixSocketPermissions>0600</unixSocketPermissions>" "$st_cfg" || fail "config.xml locks API to 0600 Unix socket"
! grep -q "sarah" "$st_cfg" || fail "config.xml never includes guest peers" "$(<"$st_cfg")"
grep -q -- "--register-peer" "$test_dir/register.log" || fail "sync on pushes local Device ID to ready peers"
pass "sync on writes locked-down Syncthing 2 config.xml and pairs ready peers"

# Revoking -sync immediately removes peer from config.xml and blocks re-registration even under a different alias.
run_circle trust nyc-a2 -sync >/dev/null
! grep -q "$peer_st_id" "$st_cfg" || fail "trust -sync immediately removes peer from config.xml" "$(<"$st_cfg")"
if run_circle sync --register-peer nyc-a2 "$peer_st_id" 100.121.105.104 22737 >/dev/null 2>&1; then
  fail "sync --register-peer must refuse a peer whose sync scope was revoked"
fi
if run_circle sync --register-peer other-alias "$peer_st_id" 100.121.105.104 22737 >/dev/null 2>&1; then
  fail "sync --register-peer must refuse an excluded device even under a different peer alias"
fi
run_circle trust nyc-a2 +sync >/dev/null
grep -q "$peer_st_id" "$st_cfg" || fail "trust +sync restores peer to config.xml" "$(<"$st_cfg")"
pass "trust -sync/+sync reconciles Syncthing config.xml immediately"

# Inbound peer registration requires local Circle enrollment and refuses unknown devices.
if run_circle sync --register-peer desk "$peer2_st_id" 100.64.0.50 22737 >/dev/null 2>&1; then
  fail "sync --register-peer must refuse an unenrolled peer"
fi
jq --arg id "" '.peers["desk"] = {kind:"machine", via:"ssh", reach:"anywhere", ssh_host:"100.64.0.50", ssh_user:"dhh", ssh_port:22, outbound:["sync"], inbound:[]}' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
run_circle sync --register-peer desk "$peer2_st_id" 100.64.0.50 22737 >/dev/null
grep -q "<device id=\"$peer2_st_id\" name=\"desk\"" "$st_cfg" || fail "sync --register-peer updates enrolled peer in config.xml" "$(<"$st_cfg")"
run_circle remove desk >/dev/null
pass "sync --register-peer requires local approval and updates enrolled sync peer"

# Removing nyc-a2 immediately drops it from config.xml.
run_circle remove nyc-a2 >/dev/null 2>&1
! grep -q "$peer_st_id" "$st_cfg" || fail "remove drops peer from Syncthing config.xml" "$(<"$st_cfg")"
pass "remove revokes peer from Syncthing config.xml"

# Turning sync off preserves files in ~/Circle and updates status JSON.
printf 'keep me\n' >"$HOME/Circle/hello.txt"
run_circle sync off >/dev/null
[[ -f "$HOME/Circle/hello.txt" ]] || fail "sync off must never delete ~/Circle files"
sync_json=$(run_circle sync status --json)
[[ $(jq -r '.enabled' <<<"$sync_json") == "false" ]] || fail "sync status --json reports enabled=false after off" "$sync_json"
pass "sync off disables service, preserves ~/Circle files, and reports off"

# --- 4. Circle panel Model.js ---

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/circle/Model.js')

const status = {
  peers: [
    { name: 'nyc-a2', via: 'tailscale', tailscale_ip: '100.121.105.104', tailscale_dns: 'nyc-a2.tail.ts.net', cores: 32, state: 'online', outbound: ['sync', 'build'] },
    { name: 'sarah', kind: 'guest', via: 'tailscale', tailscale_ip: '100.121.105.99', state: 'online', outbound: ['drop'] }
  ]
}
const serviceStates = {
  sync: { enabled: true, active: true, peers: [{ name: 'nyc-a2', paired: true, connected: true, status: 'synced' }] }
}
const peers = Model.buildPeers(status, serviceStates)
assertEqual(peers.length, 1, 'buildPeers filters out guests in v1 machine list')
assertEqual(peers[0].pluginStatus, 'synced', 'buildPeers merges generic active plugin service peer status')

const discovered = [
  { name: 'nyc-a2', target: 'nyc-a2', ip: '100.121.105.104', via: 'tailscale', reach: 'anywhere' },
  { name: 'cph-spark1', target: 'cph-spark1', ip: '100.90.162.80', via: 'tailscale', reach: 'anywhere' }
]
const candidates = Model.filterDiscoveredCandidates(discovered, peers)
assertEqual(candidates.length, 1, 'filterDiscoveredCandidates omits machines already in Circle')
assertEqual(candidates[0].name, 'cph-spark1', 'filterDiscoveredCandidates keeps remaining candidates')

const plugins = [
  { id: 'sync', name: '~/Circle', icon: 'f', scope: 'sync', available: true, command: [], service: { label: '~/Circle', icon: 'f' }, peerToggle: { scope: 'sync', activeIcon: 'a', inactiveIcon: 'b', shortcut: 's' } },
  { id: 'drop', name: 'Send files', icon: 'x', scope: 'drop', onlineOnly: true, available: true, command: ['omarchy-circle-drop', '%peer%'], service: null, peerToggle: null },
  { id: 'gliff', name: 'Gliff', icon: 'y', scope: 'gliff', onlineOnly: true, available: true, command: ['gliff', '%address%'], service: null, peerToggle: null },
  { id: 'missing', name: 'Missing', icon: 'z', scope: 'drop', onlineOnly: true, available: false, command: ['nope'], service: null, peerToggle: null }
]
assertEqual(Model.servicePlugins(plugins).length, 1, 'servicePlugins returns available plugins declaring a service row')
assertEqual(Model.peerTogglesForPeer(plugins, peers[0]).length, 1, 'peerTogglesForPeer returns plugins declaring a peerToggle')
const actsOnline = Model.actionsForPeer(plugins, { name: 'nyc-a2', address: '100.121.105.104', sshUser: 'dhh', online: true, outbound: ['drop', 'sync'] })
assertEqual(actsOnline.length, 1, 'actionsForPeer filters by scope, command, and availability')
assertEqual(actsOnline[0].id, 'drop', 'actionsForPeer includes matching drop plugin')
const actsOffline = Model.actionsForPeer(plugins, { name: 'nyc-a2', address: '100.121.105.104', online: false, state: 'offline', outbound: ['drop', 'gliff'] })
assertEqual(actsOffline.length, 0, 'actionsForPeer hides onlineOnly plugins when peer is offline')
const actsConfigured = Model.actionsForPeer(plugins, { name: 'direct-box', address: '203.0.113.5', online: false, state: 'configured', outbound: ['drop'] })
assertEqual(actsConfigured.length, 1, 'actionsForPeer allows configured direct SSH peers to launch onlineOnly actions')
const argv = Model.expandPluginCommand(['/opt/omarchy/bin/omarchy-circle-drop', '%peer%', '%address%'], { name: 'nyc-a2', address: '100.121.105.104', sshUser: 'dhh' })
assertEqual(argv[0], '/opt/omarchy/bin/omarchy-circle-drop', 'expandPluginCommand preserves the resolved executable')
assertEqual(argv[1], 'nyc-a2', 'expandPluginCommand substitutes %peer%')
assertEqual(argv[2], '100.121.105.104', 'expandPluginCommand substitutes %address%')
JS
pass "Circle panel Model.js filters candidates, merges plugin service state, and expands plugin actions"

# --- 5. Circle Drop (receive security, serve scope gate, and Folio-style plugin loader) ---

drop_dir="$test_dir/downloads"
mkdir -p "$drop_dir"
export OMARCHY_CIRCLE_DROP_DIR="$drop_dir"
export OMARCHY_CIRCLE_NO_NOTIFY=1

# Normal multi-file stream + no-overwrite collision avoidance + traversal/dotfile neutralization.
{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 6 hello.txt\nhello\n'
  printf 'FILE 5 ../../.bashrc\nevil\n'
  printf 'END\n'
} | "$ROOT/bin/omarchy-circle-receive" drop --from nyc-a2 >/dev/null

[[ $(<"$drop_dir/hello.txt") == "hello" ]] || fail "circle-receive saves normal file cleanly"
[[ $(<"$drop_dir/_bashrc") == "evil" ]] || fail "circle-receive neutralizes path traversal and hidden dotfiles" "$(ls -la "$drop_dir")"
[[ ! -e "$test_dir/.bashrc" && ! -e "$drop_dir/.bashrc" ]] || fail "circle-receive never writes outside dest or creates dotfiles"

{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 6 hello.txt\nworld\n'
  printf 'END\n'
} | "$ROOT/bin/omarchy-circle-receive" drop --from nyc-a2 >/dev/null

[[ $(<"$drop_dir/hello.txt") == "hello" ]] || fail "circle-receive never overwrites an existing file"
[[ $(<"$drop_dir/hello (2).txt") == "world" ]] || fail "circle-receive picks unique suffix on collision" "$(ls -la "$drop_dir")"

# Size limit enforcement must reject oversized streams and leave no temp files behind.
if {
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 11 big.bin\n12345678901'
  printf 'END\n'
} | OMARCHY_CIRCLE_DROP_MAX_BYTES=10 "$ROOT/bin/omarchy-circle-receive" drop >/dev/null 2>&1; then
  fail "circle-receive must reject streams exceeding OMARCHY_CIRCLE_DROP_MAX_BYTES"
fi
! compgen -G "$drop_dir/.circle-drop-*" >/dev/null || fail "failed circle-receive cleans up temp files"
pass "circle-receive safely lands files, avoids overwrites, blocks traversal/dotfiles, and enforces size limits"

# Restricted inbound dispatcher omarchy-circle-serve enforces peer inbound scopes.
run_circle add nyc-a2 >/dev/null
if SSH_ORIGINAL_COMMAND="rm -rf /" "$ROOT/bin/omarchy-circle-serve" nyc-a2 </dev/null >/dev/null 2>&1; then
  fail "circle-serve must reject arbitrary commands"
fi
if SSH_ORIGINAL_COMMAND="drop" "$ROOT/bin/omarchy-circle-serve" nyc-a2 </dev/null >/dev/null 2>&1; then
  fail "circle-serve must reject drop when peer lacks inbound drop scope"
fi
run_circle trust nyc-a2 --inbound +drop >/dev/null
{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 4 ok.txt\nyes\n'
  printf 'END\n'
} | SSH_ORIGINAL_COMMAND="drop" "$ROOT/bin/omarchy-circle-serve" nyc-a2 >/dev/null
[[ $(<"$drop_dir/ok.txt") == "yes" ]] || fail "circle-serve dispatches allowed inbound drop verb"
pass "circle-serve enforces inbound scope allowlist and rejects arbitrary commands"

# Plugin loader discovers built-in drop.json, loads user plugins, and hides plugins with missing binaries.
user_plugins="$HOME/.config/omarchy/circle/plugins"
mkdir -p "$user_plugins"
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
[[ $(jq -r 'map(.id) | join(",")' <<<"$pl_json") == "sync,drop,custom" ]] ||
  fail "circle plugins loads built-in sync + drop + available user plugin and hides unavailable ones" "$pl_json"
[[ $(jq -r 'map(select(.id == "custom"))[0].command[0]' <<<"$pl_json") == "$test_dir/bin/omarchy-circle-custom" ]] ||
  fail "circle plugins resolves user actions from PATH" "$pl_json"
pl_all=$(run_circle plugins --json --all)
[[ $(jq -r 'map(.id) | join(",")' <<<"$pl_all") == "sync,drop,custom,uninstalled" ]] ||
  fail "circle plugins --all includes unavailable plugins" "$pl_all"
pass "circle plugins loads built-in sync & drop plus user Folio-style manifests"

# Disabling a built-in plugin hides it from plugins --json and blocks its inbound SSH verb; re-enabling restores it.
run_circle plugins disable drop >/dev/null
pl_disabled=$(run_circle plugins --json)
[[ $(jq -r 'map(.id) | join(",")' <<<"$pl_disabled") == "sync,custom" ]] ||
  fail "plugins disable removes plugin from active list" "$pl_disabled"
if SSH_ORIGINAL_COMMAND="drop" bash "$ROOT/bin/omarchy-circle-serve" nyc-a2 >/dev/null 2>&1; then
  fail "omarchy-circle-serve must refuse inbound verb of a disabled plugin"
fi
run_circle plugins enable drop >/dev/null
pl_reenabled=$(run_circle plugins --json)
[[ $(jq -r 'map(.id) | join(",")' <<<"$pl_reenabled") == "sync,drop,custom" ]] ||
  fail "plugins enable restores plugin to active list" "$pl_reenabled"

# Disabling a service plugin stops its service so removed peers cannot keep syncing.
run_circle sync on >/dev/null
[[ $(jq -r '.sync.enabled' "$cfg") == "true" ]] || fail "sync enabled before disable test"
run_circle plugins disable sync >/dev/null
[[ $(jq -r '.sync.enabled' "$cfg") == "false" ]] || fail "plugins disable sync stops ~/Circle sync service"
run_circle plugins enable sync >/dev/null

# plugins add / remove installs and removes user manifests, and custom plugin scopes work in trust + serve.
export CIRCLE_HOOK_LOG="$test_dir/hooks.log"
cat >"$test_dir/ping-plugin.json" <<'JSON'
{
  "circle": 1,
  "id": "pingpong",
  "name": "Ping",
  "icon": "★",
  "scope": "pingpong",
  "requires": ["sh"],
  "order": 25,
  "command": ["sh", "-c", "echo ping %peer%"],
  "hooks": {
    "reconcile": ["sh", "-c", "printf 'reconcile:%s\n' \"$1\" >>\"$CIRCLE_HOOK_LOG\"", "sh", "%peer%"]
  },
  "inbound": {
    "verb": "pingpong",
    "command": ["printf", "%s", "pong:%peer%\nsecond line"]
  }
}
JSON
run_circle plugins add "$test_dir/ping-plugin.json" >/dev/null
[[ -f "$user_plugins/pingpong.json" ]] || fail "plugins add copies manifest to user plugin directory"
: >"$CIRCLE_HOOK_LOG"
run_circle add nyc-a2 >/dev/null
[[ $(<"$CIRCLE_HOOK_LOG") == "reconcile:nyc-a2" ]] || fail "adding a peer runs the existing reconcile hook"
jq --arg script 'printf "peer-added:%s\n" "$1" >>"$CIRCLE_HOOK_LOG"' \
  '.hooks["peer-added"] = ["sh", "-c", $script, "sh", "%peer%"]' \
  "$test_dir/ping-plugin.json" >"$user_plugins/pingpong.json"
: >"$CIRCLE_HOOK_LOG"
run_circle add nyc-a2 >/dev/null
[[ $(<"$CIRCLE_HOOK_LOG") == "peer-added:nyc-a2" ]] || fail "adding a peer prefers the peer-added hook and runs it once"
pass "adding a peer runs peer-added or falls back to reconcile"
run_circle trust nyc-a2 +pingpong --inbound +pingpong >/dev/null
serve_out=$(SSH_ORIGINAL_COMMAND="pingpong" bash "$ROOT/bin/omarchy-circle-serve" nyc-a2)
[[ $serve_out == $'pong:nyc-a2\nsecond line' ]] || fail "omarchy-circle-serve preserves a multiline plugin argument" "$serve_out"
remove_status=0
run_circle plugins remove 'Invalid Plugin' >/dev/null 2>&1 || remove_status=$?
(( remove_status == 2 )) || fail "plugins remove rejects invalid plugin IDs" "$remove_status"
run_circle plugins remove pingpong >/dev/null
[[ ! -f "$user_plugins/pingpong.json" ]] || fail "plugins remove deletes user plugin manifest"
pass "circle plugins supports enable/disable/add/remove, custom trust scopes, and plugin-driven inbound SSH dispatch"

run_circle trust nyc-a2 -pingpong --inbound -pingpong >/dev/null
remaining_grants=$(jq -r '.peers["nyc-a2"] | (.outbound + .inbound)[]' "$cfg")
if grep -qxF pingpong <<<"$remaining_grants"; then
  fail "trust removes grants belonging to an uninstalled plugin" "$remaining_grants"
fi
pass "trust removes grants belonging to an uninstalled plugin"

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
run_circle add studio-desk.local --name "$long_slug" >/dev/null
socket_path=$(ssh -G -F "$ssh_cfg" studio-desk 2>/dev/null | sed -n 's/^controlpath //p')
long_socket_path=$(ssh -G -F "$ssh_cfg" "$long_slug" 2>/dev/null | sed -n 's/^controlpath //p')
[[ -n $socket_path && -n $long_socket_path && $socket_path != "$long_socket_path" ]] ||
  fail "ssh_config isolates multiplexing sockets by Circle peer"
# OpenSSH appends a dot and 16 random characters when binding the socket.
(( ${#long_socket_path} + 17 <= 107 )) ||
  fail "OpenSSH can bind the multiplexing socket for a long Circle peer name" "$long_socket_path"
run_circle remove "$long_slug" >/dev/null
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

# When a .local peer also reports a Tailscale IP during probe (and local Tailscale is up), it auto-graduates to Anywhere and dual-homes Syncthing.
peer3_st_id="4444444-5555555-6666666-7777777-AAAAAAA-BBBBBBB-CCCCCCC-DDDDDDD"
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
arch=x86_64
cores=24
ram_gb=64
gpu=Radeon
edition=desktop
pubkey=$peer_key
enabled=true
syncthing_id=$peer3_st_id
sync_port=22737
lan_host=dual-box.local
ts_ip=\${MOCK_PEER_TS_IP:-100.64.0.77}
EOF
STUB
chmod +x "$test_dir/bin/ssh"

run_circle sync on >/dev/null
dual_out=$(run_circle add dual-box.local)
! grep -q "LAN only" <<<"$dual_out" || fail "dual-homed .local + Tailscale peer graduates to Anywhere" "$dual_out"
[[ $(jq -r '.peers["dual-box"].via' "$cfg") == "tailscale" ]] || fail "dual-homed peer graduates via to tailscale"
[[ $(jq -r '.peers["dual-box"].reach' "$cfg") == "anywhere" ]] || fail "dual-homed peer graduates reach to anywhere"
[[ $(jq -r '.peers["dual-box"].tailscale_dns' "$cfg") == "dual-box.tail.ts.net" ]] ||
  fail "dual-homed peer records the verified Tailscale DNS name"
grep -q "<address>tcp://dual-box.local:22737</address>" "$st_cfg" || fail "Syncthing config includes LAN .local address for fast home sync" "$(<"$st_cfg")"
grep -q "<address>tcp://100.64.0.77:22737</address>" "$st_cfg" || fail "Syncthing config includes Tailscale address for off-LAN roaming" "$(<"$st_cfg")"
pass "adding .local peer with Tailscale auto-graduates to Anywhere and dual-homes Syncthing"

MOCK_PEER_TS_IP=100.64.0.78 run_circle add other-box.local >/dev/null
[[ $(jq -r '.peers["other-box"].via' "$cfg") == "lan" ]] ||
  fail "add keeps the LAN route for a Tailscale address outside the local peer list"
pass "add keeps a working LAN route when the peer is outside the local tailnet"

MOCK_KEYSCAN_MISMATCH_ADDR=100.64.0.77 run_circle add mismatch.local >/dev/null
[[ $(jq -r '.peers["mismatch"].via' "$cfg") == "lan" ]] ||
  fail "add keeps the LAN route when the Tailscale host key differs"
pass "add keeps a working LAN route when the Tailscale endpoint has a different host key"

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/circle/Model.js')
const t = (k) => ({ 'circle.lanOnly': 'LAN only', 'circle.lanTag': 'LAN', 'circle.offline': 'offline', 'circle.synced': 'synced' }[k] || k)

assertEqual(
  Model.peerMetaText({ online: false, reach: 'local', cores: 24 }, t),
  'LAN only',
  'offline LAN-only machine explains it is LAN only'
)
assertEqual(
  Model.peerMetaText({ online: false, reach: 'anywhere', cores: 32 }, t),
  'offline',
  'offline Anywhere machine shows offline'
)
assertEqual(
  Model.peerMetaText({ online: true, reach: 'local', cores: 24, pluginStatus: 'synced' }, t),
  '24c · LAN · synced',
  'online LAN-only machine tags LAN and plugin status in meta'
)
JS
pass "Model.js distinguishes LAN-only vs Anywhere in machine row status"
