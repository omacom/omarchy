#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$SHELL_TEST_DIR/circle-core.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
unset XDG_CONFIG_HOME XDG_STATE_HOME "${!OMARCHY_CIRCLE_@}"
export XDG_RUNTIME_DIR="$test_dir/run"
export OMARCHY_CIRCLE_NO_SHELL_NOTIFY=1
export OMARCHY_CIRCLE_NO_NOTIFY=1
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
"$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag "circle:nyc-a2"
pass "concurrent authorized_keys updates serialize cleanly under flock"

# Windows line endings, which sshd accepts.
printf '%s circle:crlf\r\n' "$self_key" >>"$HOME/.ssh/authorized_keys"
"$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag circle:crlf
! grep -q circle:crlf "$HOME/.ssh/authorized_keys" || fail "remove-tag takes out a line with Windows line endings"
pass "remove-tag takes out a line with Windows line endings"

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

# Every machine has a key of its own, whichever of its addresses you ask.
cat >"$test_dir/bin/ssh-keyscan" <<STUB
#!/bin/bash
[[ "\$*" != *" -p 2222 "*" 100.90.162.80" ]] || exit 1
while [[ \${1:-} == -* ]]; do shift 2; done
for address; do
  machine="\$address" key=""
  case "\$address" in
  "\${MOCK_KEYSCAN_MISMATCH_ADDR:-none}") key="$host_key_b" ;;
  100.121.105.104) key="$host_key_a" ;;
  100.64.0.77) machine=dual-box.local ;;
  100.90.162.80 | 192.168.1.50) machine=cph-spark1.local ;;
  esac
  if [[ -z \$key ]]; then
    key_file="$test_dir/scanned-\$machine"
    [[ -e \$key_file ]] || ssh-keygen -q -t ed25519 -N "" -C scanned -f "\$key_file"
    key=\$(cut -d' ' -f1,2 "\$key_file.pub")
  fi
  printf '%s %s\n' "\$address" "\${MOCK_HOST_KEY:-\$key}"
done
STUB

cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
# Support ssh -G, ssh -O check/exit, probe, and status --refresh failure modes.
for (( i=1; i<=\$#; i++ )); do
  arg="\${!i}"
  if [[ \$arg == "-G" ]]; then
    next=\$((i + 1))
    printf 'hostname %s\nuser dhh\nport 22\n' "\${!next}"
    [[ -z \${MOCK_SSH_G:-} ]] || printf '%s\n' "\$MOCK_SSH_G"
    if [[ -n \${MOCK_DEFAULT_IDENTITY:-} ]]; then
      printf 'identityfile %s\n' "\$MOCK_DEFAULT_IDENTITY"
      [[ -z \${MOCK_AGENT:-} || " \$* " == *" -F none "* ]] || printf 'identityagent %s\n' "\$MOCK_AGENT"
    elif [[ -n \${MOCK_IDENTITY:-} && " \$* " != *" -F none "* ]]; then
      printf 'identityfile %s\n' "\$MOCK_IDENTITY"
    fi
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

[[ -z \${MOCK_SSH_LOG:-} ]] || printf '%s ' "\$@" >>"\$MOCK_SSH_LOG"
case "\${MOCK_SSH_MODE:-probe}" in
probe)
  if [[ -n \${MOCK_DURING_PROBE:-} && ! -e "\$MOCK_DURING_PROBE" ]]; then
    touch "\$MOCK_DURING_PROBE"
    MOCK_PEER_KEY="" bash "\$OMARCHY_PATH/bin/omarchy-circle-add" nyc-a2 >/dev/null 2>&1
  fi
  cat <<EOF
pubkey=\${MOCK_PEER_KEY:-$peer_key}
host_key=\${MOCK_OWN_HOST_KEY:-}
removed=\${MOCK_REMOVED:-}
back_addr=\${MOCK_BACK_ADDR-192.168.1.10}
hostname=\${MOCK_HOSTNAME:-}
circle=\${MOCK_CIRCLE:-}
refresh=\${MOCK_REFRESH-1}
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
# The agent has every key there is.
cat >"$test_dir/bin/ssh-add" <<'STUB'
#!/bin/bash
[[ -z ${MOCK_EMPTY_AGENT:-} ]] && cat "$HOME"/.ssh/*.pub
STUB
chmod +x "$test_dir/bin"/*

# Sync must neither start setup nor send a desktop notification during rekey.
ln -s /usr/bin/false "$test_dir/bin/sudo"
ln -s /usr/bin/true "$test_dir/bin/busctl"

# Edit a Circle by hand.
edit_circle() { # file, jq arguments
  jq "${@:2}" "$1" >"$1.tmp" && mv "$1.tmp" "$1"
}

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

# TPM keys end with a =, which has to survive.
ssh-keygen -q -t ecdsa -b 256 -N "" -C "" -f "$test_dir/ecdsa"
ecdsa_key=$(cut -d' ' -f1,2 "$test_dir/ecdsa.pub")
[[ $ecdsa_key == *= ]] || fail "the test key ends with a ="
OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/ecdsa-config" MOCK_PEER_KEY="$ecdsa_key" run_circle add cph-spark1 >/dev/null || fail "add takes a TPM key"
[[ $(jq -r '.peers["cph-spark1"].ssh_pubkey' "$test_dir/ecdsa-config/omarchy/circle.json") == "$ecdsa_key" ]] || fail "add keeps a TPM key whole"
run_circle refresh >/dev/null
pass "a machine with a TPM key can be added"

cp "$test_dir/peer.pub" "$HOME/.ssh/id_tpm.pub"
python3 - "$XDG_RUNTIME_DIR/ssh-tpm-agent.sock" <<'PY'
import socket
import sys

with socket.socket(socket.AF_UNIX) as sock:
    sock.bind(sys.argv[1])
PY
fallback_config="$test_dir/fallback-config"
MOCK_AGENT_FALLBACK=1 OMARCHY_CIRCLE_CONFIG_HOME="$fallback_config" run_circle add nyc-a2 >/dev/null
ssh_settings=$(ssh -G -F "$fallback_config/omarchy/circle/ssh_config" nyc-a2 2>/dev/null)
grep -qxF 'identityagent SSH_AUTH_SOCK' <<<"$ssh_settings" ||
  fail "the successful fallback uses the session SSH agent" "$ssh_settings"
rm -f "$HOME/.ssh/id_tpm.pub" "$XDG_RUNTIME_DIR/ssh-tpm-agent.sock"
pass "Circle keeps the session SSH agent after the TPM probe fails"

# A long private fallback path must still allow ordinary SSH connections.
env -u XDG_RUNTIME_DIR XDG_STATE_HOME="$HOME/$(printf '%080d' 0)" PATH="$test_dir/bin:$PATH" \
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

# A tailnet with hundreds of machines, and a Tailscale that's stopped and takes its time to say so.
mkdir -p "$test_dir/big-bin" "$test_dir/stopped-bin"
"$test_dir/bin/tailscale" status --json | jq '.Peer += ([range(600) | {key: "n\(.)", value: {HostName: "n\(.)", DNSName: "n\(.).tail.ts.net.", TailscaleIPs: ["100.65.\(. / 250 | floor).\(. % 250)"], OS: "android", Online: true}}] | from_entries) + {shared: {HostName: "cph-spark1", DNSName: "cph-spark1.other.ts.net.", TailscaleIPs: ["100.66.0.1"], OS: "linux", Online: true}}' >"$test_dir/big.json"
printf '#!/bin/bash\ncat %q\n' "$test_dir/big.json" >"$test_dir/big-bin/tailscale"
printf '#!/bin/bash\nexec sleep 20\n' >"$test_dir/stopped-bin/tailscale"
chmod +x "$test_dir"/{big,stopped}-bin/tailscale
big_circle() { PATH="$test_dir/big-bin:$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-$1" "${@:2}"; }
big_circle discover | jq -e 'any(.[]; .name == "cph-spark1")' >/dev/null || fail "machines are found on a big tailnet"
[[ $(big_circle discover | jq -r '[.[] | select(.name == "cph-spark1").target] | sort | join(" ")') == "100.66.0.1 cph-spark1" ]] || fail "someone else's machine with the same name is told apart from yours"
big_circle refresh 2>"$test_dir/big.err" >/dev/null
[[ ! -s $test_dir/big.err ]] || fail "a refresh works on a big tailnet" "$(<"$test_dir/big.err")"
SECONDS=0
PATH="$test_dir/stopped-bin:$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-refresh" >/dev/null 2>&1
(( SECONDS < 10 )) || fail "a stopped Tailscale doesn't hold up a refresh" "${SECONDS}s"
pass "a big tailnet and a stopped Tailscale are no trouble"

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
omarchy-circle-core ssh-config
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
if MOCK_EMPTY_AGENT=1 run_circle rekey >/dev/null 2>&1; then
  fail "rekey refuses a key this machine can't use"
fi
[[ $(jq -r .self.ssh_pubkey "$cfg") != "$tpm_key" ]] || fail "the others aren't told about a key that can't be used"
run_circle rekey >/dev/null
grep -q "IdentityFile \"$HOME/.ssh/id_tpm.pub\"" "$ssh_cfg" || fail "rekey selects TPM pubkey" "$(<"$ssh_cfg")"
grep -q "IdentityAgent \"$XDG_RUNTIME_DIR/ssh-tpm-agent.sock\"" "$ssh_cfg" || fail "rekey pins TPM IdentityAgent" "$(<"$ssh_cfg")"
pass "rekey switches Circle to TPM key and pins IdentityAgent"

# A TPM reset can replace the key without changing either path.
peer_socket() { sed -n '/^Host nyc-a2$/,/^$/s/.*# Connection //p' "$ssh_cfg"; }
before_reset=$(peer_socket)
cp "$test_dir/ecdsa.pub" "$HOME/.ssh/id_tpm.pub"
run_circle rekey >/dev/null
after_reset=$(peer_socket)
[[ -n $before_reset && -n $after_reset && $before_reset != "$after_reset" ]] || fail "rekey leaves the old connection behind"
pass "rekey switches sockets when the key changes in place"

# Removing a machine records its host key, takes back its access, and warns about the same key elsewhere.
remove_err=$(run_circle remove nyc-a2 2>&1 >/dev/null) ||
  fail "remove completes successfully" "$remove_err"
jq -e --arg hk "$host_key_a" '.peers["nyc-a2"] == null and .removed[$hk] > 0' "$cfg" >/dev/null || fail "remove records the machine's host key"
[[ -z $(run_circle peers) ]] || fail "removed peer is hidden from omarchy circle peers"
! grep -q "circle:nyc-a2" "$real_ak" || fail "remove strips circle:nyc-a2 from authorized_keys"
! grep -q "circle-nyc-a2" "$kh" || fail "remove deletes HostKeyAlias from known_hosts"
grep -q "still authorized in ~/.ssh/authorized_keys" <<<"$remove_err" ||
  fail "remove warns loudly when the same key remains authorized under github:<user>" "$remove_err"
pass "remove cleans all state and warns on residual github: key access"

# --- Membership from other machines ---

peer_c_key=$(new_key peerc)
host_c_key=$(new_key hostc)
host_b_self=$(new_key hostself)
member() { # name, host key, updated_at, more fields
  jq -nc --arg name "$1" --arg hk "$2" --arg pk "$peer_c_key" --argjson ts "$3" --argjson more "${4:-{\}}" \
    '{name: $name, lan_host: ($name + ".local"), ssh_user: "dhh", ssh_port: 22, host_key: $hk, ssh_pubkey: $pk, added_at: 1, updated_at: $ts} + $more'
}
roster() { # members
  jq -nc '{version: 2, members: $ARGS.positional, removed: {}}' --jsonargs "$@"
}
removal() { # host key, time
  jq -nc --arg hk "$1" --argjson at "$2" '{version: 2, members: [], removed: {($hk): $at}}'
}
merge() { run_circle refresh --merge; }

merged=$(roster "$(member cph-spark1 "$host_c_key" 100 '{"tailscale_ip": "100.90.162.80"}')" | merge)
jq -e --arg hk "$host_c_key" 'any(.members[]; .host_key == $hk and .name == "cph-spark1")' <<<"$merged" >/dev/null ||
  fail "refresh --merge returns the merged roster" "$merged"
grep -qxF "$peer_c_key circle:cph-spark1" "$real_ak" || fail "a learned machine is authorized"
grep -qxF "circle-cph-spark1 $host_c_key" "$kh" || fail "a learned machine's host key is pinned"
grep -q "^Host cph-spark1$" "$ssh_cfg" || fail "a learned machine is in the SSH config"

# The key store can be unavailable for a moment. The next refresh makes up for it.
ln -sfn "$test_dir/missing/authorized_keys" "$HOME/.ssh/authorized_keys"
removal "$host_c_key" 50 | merge >/dev/null 2>&1 || fail "the exchange goes on when a key can't be taken away yet"
ln -sfn "$real_ak" "$HOME/.ssh/authorized_keys"
grep -q "circle:cph-spark1" "$real_ak" || fail "the test left the key in place"
run_circle refresh >/dev/null 2>&1
! grep -q "circle:cph-spark1" "$real_ak" || fail "the next refresh takes back the access"
! grep -q "circle-cph-spark1" "$kh" || fail "a removed machine loses its pin"
! grep -q "^Host cph-spark1$" "$ssh_cfg" || fail "a removed machine leaves the SSH config"
pass "machines and removals spread, and interrupted changes are finished later"

# Neither a newer SSH key nor another name brings a removed machine back. Adding it does.
roster "$(member spark-again "$host_c_key" 9999999999 '{"named_at": 9999999999}')" | merge >/dev/null
jq -e '.peers == {}' "$cfg" >/dev/null || fail "a removed machine can't return by itself" "$(jq -c .peers "$cfg")"
roster "$(member cph-spark1 "$host_c_key" 100 '{"added_at": 51}')" | merge >/dev/null
jq -e '.peers["cph-spark1"]' "$cfg" >/dev/null || fail "a machine added again after its removal is back"
removal "$host_c_key" 51 | merge >/dev/null
jq -e '.peers == {}' "$cfg" >/dev/null || fail "a removal wins a tie"
jq -e --arg hk "$host_c_key" '.removed[$hk] == 51' "$cfg" >/dev/null || fail "the removal is kept"
pass "only adding a removed machine again brings it back"

# A machine that was removed and then adds another one hasn't been added back itself.
removed_home="$test_dir/removed-machine"
OMARCHY_CIRCLE_CONFIG_HOME="$removed_home" run_circle add nyc-a2 >/dev/null 2>&1
jq -e '.self.added_at == 0 and .peers["nyc-a2"].added_at == 0' "$removed_home/omarchy/circle.json" >/dev/null ||
  fail "adding a machine says nothing about removals it doesn't know of" "$(jq -c . "$removed_home/omarchy/circle.json")"
MOCK_REMOVED=70 OMARCHY_CIRCLE_CONFIG_HOME="$removed_home" run_circle add nyc-a2 >/dev/null 2>&1
jq -e '.self.added_at == 71' "$removed_home/omarchy/circle.json" >/dev/null ||
  fail "a machine that knows about the removal can let this one back in"
edit_circle "$removed_home/omarchy/circle.json" --arg hk "$host_key_a" '.removed[$hk] = 90 | .peers = {}'
OMARCHY_CIRCLE_CONFIG_HOME="$removed_home" run_circle add nyc-a2 >/dev/null 2>&1
jq -e '.peers["nyc-a2"].added_at == 91' "$removed_home/omarchy/circle.json" >/dev/null || fail "adding goes past the removal known here"
"$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag circle:nyc-a2
# One that knows it's out can still start over with another machine.
edit_circle "$removed_home/omarchy/circle.json" '.removed[.self.host_key] = .self.added_at | .peers = {}'
MOCK_CIRCLE='{"out": 120}' OMARCHY_CIRCLE_CONFIG_HOME="$removed_home" run_circle add nyc-a2 >/dev/null 2>&1
jq -e '.peers["nyc-a2"].added_at == 121 and .self.added_at == 72' "$removed_home/omarchy/circle.json" >/dev/null ||
  fail "a machine that left can be in a Circle again" "$(jq -c . "$removed_home/omarchy/circle.json")"
"$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag circle:nyc-a2
pass "a removed machine can't add itself back"

# Someone can put their own options on a line, and write it with any spacing.
roster "$(member limited "$host_key_b" 100)" | merge >/dev/null
sed -i 's|^\(.*\) circle:limited$|from="10.0.0.0/8",command="echo a b" \1\tcircle:limited  |' "$real_ak"
limited_line=$(grep circle:limited "$real_ak")
run_circle refresh >/dev/null 2>&1
[[ $(grep circle:limited "$real_ak") == "$limited_line" ]] || fail "a refresh keeps the options on a key" "$(<"$real_ak")"
run_circle rename limited fenced >/dev/null
grep -qxF "from=\"10.0.0.0/8\",command=\"echo a b\" $peer_c_key circle:fenced" "$real_ak" || fail "a rename keeps the options on a key" "$(<"$real_ak")"
fenced_rekeyed=$(new_key fenced_rekeyed)
roster "$(member fenced "$host_key_b" 101 "{\"ssh_pubkey\": \"$fenced_rekeyed\"}")" | merge >/dev/null
grep -qxF "from=\"10.0.0.0/8\",command=\"echo a b\" $fenced_rekeyed circle:fenced" "$real_ak" || fail "a new key keeps the options" "$(<"$real_ak")"
fenced_again=$(new_key fenced_again)
roster "$(member gated "$host_key_b" 102 "{\"ssh_pubkey\": \"$fenced_again\", \"named_at\": 9999999999}")" | merge >/dev/null
grep -qxF "from=\"10.0.0.0/8\",command=\"echo a b\" $fenced_again circle:gated" "$real_ak" || fail "a new name and key at once keep the options" "$(<"$real_ak")"
other_key=$(new_key other_gated) other_host=$(new_key other_gated_host)
roster "$(member gated "$other_host" 5 "{\"ssh_pubkey\": \"$other_key\"}")" | jq --arg hk "$host_key_b" '.removed[$hk] = 150' | merge >/dev/null
grep -qxF "$other_key circle:gated" "$real_ak" || fail "another machine that gets the name doesn't get the options" "$(<"$real_ak")"
removal "$other_host" 160 | merge >/dev/null
edit_circle "$cfg" --arg hk "$host_key_b" 'del(.removed[$hk])'
roster "$(member gated "$host_key_b" 102 "{\"ssh_pubkey\": \"$fenced_again\", \"named_at\": 9999999999}")" | merge >/dev/null
sed -i 's|^\(.*\) circle:gated$|\1\tcircle:gated  |' "$real_ak"
removal "$host_key_b" 200 | merge >/dev/null
! grep -q circle:gated "$real_ak" || fail "a removal finds the key whatever its spacing" "$(<"$real_ak")"
edit_circle "$cfg" --arg hk "$host_key_b" 'del(.removed[$hk])'
walled_key=$(new_key walled)
printf 'from="10.0.0.0/8" %s\t %s by-hand\n' $walled_key >>"$real_ak"
roster "$(member walled "$host_key_b" 100 "{\"ssh_pubkey\": \"$walled_key\"}")" | merge >/dev/null
grep -qxF "from=\"10.0.0.0/8\" $walled_key circle:walled" "$real_ak" || fail "a key keeps the options it had before Circle" "$(<"$real_ak")"
removal "$host_key_b" 200 | merge >/dev/null
sed -i '/by-hand$/{/^from=/d}' "$real_ak"
edit_circle "$cfg" --arg hk "$host_key_b" 'del(.removed[$hk])'
# A key copied from one machine to another has each one's own options.
twin_a=$(new_key twin_a) twin_b=$(new_key twin_b)
roster "$(member a-twin "$twin_a" 5 "{\"ssh_pubkey\": \"$walled_key\"}")" "$(member b-twin "$twin_b" 5 "{\"ssh_pubkey\": \"$walled_key\"}")" | merge >/dev/null
sed -i 's|^\(.* circle:a-twin\)$|from="10.0.0.0/8" \1|' "$real_ak"
run_circle rename b-twin c-twin >/dev/null
grep -qxF "$walled_key circle:c-twin" "$real_ak" || fail "a renamed machine doesn't get another one's options" "$(<"$real_ak")"
{ removal "$twin_a" 200 | merge && removal "$twin_b" 200 | merge; } >/dev/null
pass "options on a key are kept, and odd spacing doesn't hide it"

# When two machines want one name, removing the first gives it to the second.
want_a=$(new_key want_a) want_b=$(new_key want_b) want_b_pk=$(new_key want_b_pk)
roster "$(member wanted "$want_a" 5 '{"named_at": 1}')" "$(member wanted "$want_b" 5 "{\"named_at\": 2, \"ssh_pubkey\": \"$want_b_pk\"}")" | merge >/dev/null
run_circle remove wanted >/dev/null 2>"$test_dir/wanted.err" || fail "removing a machine works when another takes its name" "$(<"$test_dir/wanted.err")"
jq -e --arg hk "$want_b" '.peers.wanted.host_key == $hk' "$cfg" >/dev/null || fail "the second machine gets the name"
! run_circle remove --host-key "$want_a" >/dev/null 2>&1 || fail "the host key says which machine to remove"
run_circle remove --host-key "$want_b" >/dev/null 2>&1 || fail "a machine can be removed by its host key"
jq -e '.peers == {}' "$cfg" >/dev/null || fail "both are gone"
pass "removing goes by machine, not by name"

# A name that isn't in the SSH config must not lead anywhere.
ssh_settings=$(ssh -G -F "$ssh_cfg" not-a-peer 2>/dev/null)
grep -qxF 'stricthostkeychecking true' <<<"$ssh_settings" && grep -qxF "userknownhostsfile $kh" <<<"$ssh_settings" ||
  fail "an unknown name is held to the Circle's own pins" "$ssh_settings"
pass "SSH never leaves the Circle's pins"

# A machine whose command hangs must not hold up the others.
cat >"$test_dir/bin/timeout" <<'STUB'
#!/bin/bash
[[ $1 != "-k" ]] || shift 2
case $1 in 60 | 90) set -- 1 "${@:2}" ;; esac
exec /usr/bin/timeout "$@"
STUB
chmod +x "$test_dir/bin/timeout"
mv "$test_dir/bin/ssh" "$test_dir/ssh-normal"
cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
[[ " \$* " != *" stuck omarchy-circle-refresh --merge "* ]] || exec sleep 30
[[ " \$* " != *"--merge"* ]] || { cat >/dev/null; cat "$test_dir/answer"; exit; }
exec "$test_dir/ssh-normal" "\$@"
STUB
chmod +x "$test_dir/bin/ssh"
stuck_key=$(new_key stuck) quick_key=$(new_key quick)
roster "$(member stuck "$stuck_key" 5)" "$(member quick "$quick_key" 5)" | merge >/dev/null
removal "$stuck_key" 9 >"$test_dir/answer"
SECONDS=0
run_circle refresh >/dev/null 2>&1
(( SECONDS < 15 )) || fail "a stuck machine doesn't hold up a refresh" "${SECONDS}s"
jq -e '(.peers | keys) == ["quick"]' "$cfg" >/dev/null || fail "the others' answers still count" "$(jq -c .peers "$cfg")"
mv "$test_dir/ssh-normal" "$test_dir/bin/ssh"
rm "$test_dir/bin/timeout"
run_circle remove quick >/dev/null 2>&1
pass "a stuck machine doesn't block the rest"

# Refreshing on a timer is only for a Circle with other machines in it.
mkdir -p "$test_dir/timer-bin"
cat >"$test_dir/timer-bin/systemctl" <<SH
#!/bin/bash
echo "\$*" >>"$test_dir/systemctl.log"
[[ \$* != *enable* ]] || for unit in omarchy-circle-refresh.{service,timer}; do
  cmp -s "$ROOT/default/systemd/user/\$unit" "$HOME/.config/systemd/user/\$unit" || echo "not installed: \$unit" >>"$test_dir/systemctl.log"
done
SH
chmod +x "$test_dir/timer-bin/systemctl"
timer_circle() { OMARCHY_CIRCLE_NO_TIMER="" OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/timer" XDG_CONFIG_HOME="$test_dir/elsewhere" PATH="$test_dir/timer-bin:$PATH" run_circle "$@"; }
mkdir "$test_dir/locked"
timer_circle refresh
[[ ! -e $test_dir/systemctl.log ]] || fail "an empty Circle needs no timer" "$(<"$test_dir/systemctl.log")"
roster "$(member timed "$quick_key" 5)" | timer_circle refresh --merge >/dev/null
grep -q -- "enable --now omarchy-circle-refresh.timer" "$test_dir/systemctl.log" || fail "a Circle with machines is refreshed on a timer"
! grep "not installed" "$test_dir/systemctl.log" || fail "the timer's files are in place before it's turned on"
# Its key has to go first, or nothing would ever take it out.
: >"$test_dir/systemctl.log"
rm "$HOME/.ssh/authorized_keys"
grep ' circle:timed$' "$real_ak" >"$test_dir/locked/authorized_keys"
ln -s "$test_dir/locked/authorized_keys" "$HOME/.ssh/authorized_keys"
chmod 500 "$test_dir/locked"
! timer_circle remove timed >/dev/null 2>&1 || fail "removing a machine reports that its key is still authorized"
timer_circle refresh >/dev/null 2>&1 || fail "refresh works while the key can't be taken out"
! grep -q disable "$test_dir/systemctl.log" || fail "the timer stays while a removed machine's key is still let in"
chmod 700 "$test_dir/locked"
mv "$test_dir/locked/authorized_keys" "$test_dir/locked/away"
timer_circle refresh >/dev/null 2>&1
! grep -q disable "$test_dir/systemctl.log" || fail "the timer stays while authorized_keys can't be read"
mv "$test_dir/locked/away" "$test_dir/locked/authorized_keys"
timer_circle refresh
roster "$(member timed "$quick_key" 5 '{"added_at": 99999999999}')" | timer_circle refresh --merge >/dev/null
chmod 500 "$test_dir/locked"
roster "$(member timed "$quick_key" 6 "{\"ssh_pubkey\": \"$(new_key timed_rekeyed)\"}")" | timer_circle refresh --merge >/dev/null 2>&1
! timer_circle remove timed >/dev/null 2>&1 || fail "removing a machine reports an older key of its that's still let in"
chmod 700 "$test_dir/locked"
# A failure with the timer keeps nobody from the news.
mv "$HOME/.config/systemd" "$HOME/.config/systemd.off"
touch "$HOME/.config/systemd"
roster "$(member timed-too "$(new_key timed_too)" 5)" | timer_circle refresh --merge 2>/dev/null | jq -e '.members | length == 2' >/dev/null ||
  fail "a refresh goes on when the timer can't be set up"
timer_circle remove timed-too >/dev/null 2>&1
rm "$HOME/.config/systemd"
mv "$HOME/.config/systemd.off" "$HOME/.config/systemd"
timer_circle refresh
grep -q -- "disable --now omarchy-circle-refresh.timer" "$test_dir/systemctl.log" || fail "the timer stops with the last machine"
ln -sfn "$real_ak" "$HOME/.ssh/authorized_keys"
pass "the timer runs only while there are other machines"

# The newest details win, and a machine is the same one whatever it's called.
desk_key=$(new_key hostdesk)
roster "$(member desktop "$desk_key" 100 '{"ssh_port": 2222, "tailscale_ip": "100.99.1.1"}')" | merge >/dev/null
roster "$(member workstation "$desk_key" 101 '{"ssh_port": null, "tailscale_ip": ""}')" | merge >/dev/null
jq -e '(.peers | length) == 1 and .peers.workstation.ssh_port == 2222 and .peers.workstation.tailscale_ip == "100.99.1.1"' "$cfg" >/dev/null ||
  fail "unknown details don't replace known ones, and a machine isn't listed twice" "$(jq -c .peers "$cfg")"
roster "$(member workstation "$desk_key" 99 '{"ssh_port": 2200}')" | merge >/dev/null
jq -e '.peers.workstation.ssh_port == 2222' "$cfg" >/dev/null || fail "older details are ignored"
rekeyed=$(new_key rekeyed)
roster "$(member workstation "$desk_key" 102 "{\"ssh_pubkey\": \"$rekeyed\", \"ssh_user\": \"J.Doe\"}")" | merge >/dev/null
[[ $(jq -r .peers.workstation.ssh_user "$cfg") == "J.Doe" ]] || fail "any user name Linux allows can join" "$(jq -c .peers.workstation "$cfg")"
grep -qxF "$rekeyed circle:workstation" "$real_ak" && [[ $(grep -c "circle:workstation$" "$real_ak") == "1" ]] ||
  fail "a new SSH key replaces the old one"
edit_circle "$cfg" --arg hk "$host_b_self" '.self.host_key = $hk'
self_hk=$(cut -d" " -f1,2 /etc/ssh/ssh_host_ed25519_key.pub 2>/dev/null || true)
roster "$(member nickname "${self_hk:-$host_b_self}" 5)" | merge >/dev/null
jq -e '.peers.nickname == null and (.peers | length) == 1' "$cfg" >/dev/null || fail "a machine must not join its own Circle"

# Nothing odd gets in from another machine's list.
bad_key="ssh-ed25519 AAAAnotakey"
roster "$(member nokey "" 5)" "$(member badkey "$bad_key" 5)" "$(member Bad/Name "$host_key_b" 5)" \
  "$(member badpub "$host_key_b" 5 "{\"ssh_pubkey\": \"$bad_key\"}")" "$(member baduser "$host_key_b" 5 '{"ssh_user": "a b"}')" '"text"' | merge >/dev/null
jq -e '(.peers | keys) == ["workstation"]' "$cfg" >/dev/null || fail "invalid machines are left out" "$(jq -c .peers "$cfg")"
roster "$(member odd "$host_key_b" 5 '{"lan_host": "odd.local\nProxyCommand x", "ssh_port": 99999, "identity_file": "/x", "via": "ssh"}')" | merge >/dev/null
jq -e '.peers.odd | .lan_host == "" and .ssh_port == null and .identity_file == ""' "$cfg" >/dev/null ||
  fail "invalid details are left out" "$(jq -c .peers.odd "$cfg")"
for payload in '' '[]' 'nonsense' '{"version": 1, "members": {}}' '{"version": 2, "members": {}}'; do
  ! merge <<<"$payload" >/dev/null 2>&1 || fail "an unreadable list is refused: $payload"
done
run_circle remove odd >/dev/null 2>&1
run_circle remove workstation >/dev/null 2>&1
pass "details follow the machine, and invalid ones are refused"

# --- Names: one per machine across the Circle ---

names_home="$test_dir/names"
names_cfg="$names_home/omarchy/circle.json"
names_kh="$names_home/omarchy/circle/known_hosts"
names_circle() { OMARCHY_CIRCLE_CONFIG_HOME="$names_home" run_circle "$@"; }
names_merge() { roster "$@" | names_circle refresh --merge; }
added() { # what add prints, then its arguments
  local out
  out=$(names_circle add "${@:2}" 2>/dev/null) || fail "add ${*:2} works"
  grep -q "$1" <<<"$out" || fail "add ${*:2} prints '$1'" "$out"
}

names_circle refresh
edit_circle "$names_cfg" '.self.name = "omarchy"'
added "Added omarchy-2 to Circle" omarchy.local
added "Added 192 to Circle" 192.168.1.71
MOCK_HOSTNAME=omarchy added "Added omarchy-3 to Circle" 192.168.1.72
added "Added omarchy-2 to Circle" omarchy.local
MOCK_HOSTNAME=omarchy added "Added omarchy-4 to Circle" omarchy-2.local
if names_circle add 192.168.1.73 --name omarchy-2 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a given name that's taken"
fi
grep -q "already called 'omarchy-2'" "$test_dir/taken.err" || fail "add says the name is taken" "$(<"$test_dir/taken.err")"
names_circle rename omarchy-2 laptop >/dev/null
for target in omarchy.local OMARCHY.local.; do
  if MOCK_HOST_KEY="$host_key_b" names_circle add "$target" >/dev/null 2>"$test_dir/taken.err"; then
    fail "add refuses a changed host key at a known address ($target)"
  fi
  grep -q "HOST KEY CHANGED for 'laptop'" "$test_dir/taken.err" || fail "add reports the changed host key of a renamed machine" "$(<"$test_dir/taken.err")"
done
printf 'pinned.local %s\n' "$host_key_a" >"$HOME/.ssh/known_hosts"
if names_circle add pinned.local >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a host key that differs from the user's own"
fi
grep -q "HOST KEY CHANGED for 'pinned.local'" "$test_dir/taken.err" || fail "add explains the user's own pin" "$(<"$test_dir/taken.err")"
rsa_key=$(ssh-keygen -q -t rsa -b 2048 -N "" -f "$test_dir/rsa" && cut -d' ' -f1,2 "$test_dir/rsa.pub")
printf 'pinned.local %s\n[pinned.local]:2222 %s\n' "$host_key_b" "$rsa_key" >"$HOME/.ssh/known_hosts"
if names_circle add pinned.local:2222 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a host key that differs from the one at that port"
fi
grep -qF "HOST KEY CHANGED for '[pinned.local]:2222'" "$test_dir/taken.err" || fail "another server on port 22 has nothing to do with it" "$(<"$test_dir/taken.err")"
printf 'pinned.local %s\n' "$rsa_key" >"$HOME/.ssh/known_hosts"
if names_circle add pinned.local >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a host that can't show the kind of key the user has for it"
fi
grep -q "HOST KEY CHANGED for 'pinned.local'" "$test_dir/taken.err" || fail "add explains the other kind of key" "$(<"$test_dir/taken.err")"
proven_config="$test_dir/proven-config"
cp "$HOME/.ssh/authorized_keys" "$test_dir/keys_before"
MOCK_SSH_LOG="$test_dir/proven.log" MOCK_HOST_KEY="$host_key_b" MOCK_OWN_HOST_KEY="$host_key_b" OMARCHY_CIRCLE_CONFIG_HOME="$proven_config" run_circle add pinned.local >/dev/null 2>"$test_dir/taken.err" ||
  fail "add takes a machine that has the kind of key the user has for it too" "$(<"$test_dir/taken.err")"
grep -F "HostKeyAlgorithms=rsa-sha2-512,rsa-sha2-256 " "$test_dir/proven.log" | grep -qF "$rsa_key" ||
  fail "the machine has to prove it has that key" "$(<"$test_dir/proven.log")"
cp "$test_dir/keys_before" "$HOME/.ssh/authorized_keys"
rm "$HOME/.ssh/known_hosts"
printf 'pinned.local %s\n' "$host_key_a" >"$test_dir/system_hosts"
if MOCK_SSH_G="globalknownhostsfile $test_dir/system_hosts" names_circle add pinned.local >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a host key that differs from the system's"
fi
grep -q "HOST KEY CHANGED for 'pinned.local'" "$test_dir/taken.err" || fail "add explains the system's pin" "$(<"$test_dir/taken.err")"
printf '@revoked pinned.local %s\n' "$host_key_b" >"$HOME/.ssh/known_hosts"
if MOCK_HOST_KEY="$host_key_b" names_circle add pinned.local:2222 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a revoked host key at any port"
fi
grep -q "HOST KEY CHANGED for 'pinned.local'" "$test_dir/taken.err" || fail "add explains the key revoked for every port" "$(<"$test_dir/taken.err")"
if MOCK_HOST_KEY="$host_key_b" names_circle add pinned.local >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a revoked host key"
fi
grep -q "HOST KEY CHANGED for 'pinned.local'" "$test_dir/taken.err" || fail "add explains the revoked key" "$(<"$test_dir/taken.err")"
rm "$HOME/.ssh/known_hosts"
printf 'work-pc %s\n' "$host_key_a" >"$test_dir/work_hosts"
if MOCK_SSH_G="hostkeyalias work-pc
userknownhostsfile $test_dir/work_hosts" names_circle add pinned.local >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a host key that differs from one in the user's own file"
fi
grep -q "HOST KEY CHANGED for 'work-pc'" "$test_dir/taken.err" || fail "add finds the pin where ssh does" "$(<"$test_dir/taken.err")"
if MOCK_OWN_HOST_KEY="$host_key_b" names_circle add 192.168.1.75 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses an address that answers with another machine's host key"
fi
grep -q "another host key than the one" "$test_dir/taken.err" || fail "add explains the other host key" "$(<"$test_dir/taken.err")"
if MOCK_REFRESH="" names_circle add 192.168.1.74 >/dev/null 2>"$test_dir/taken.err"; then
  fail "add refuses a machine without Circle"
fi
grep -q "doesn't have Omarchy Circle" "$test_dir/taken.err" || fail "add explains the missing Circle" "$(<"$test_dir/taken.err")"
pass "add gives every machine a name of its own"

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
named() { member "$1" "$2" 5 "{\"named_at\": $3}"; }
omarchy3_key=$(jq -r '.peers["omarchy-3"].host_key' "$names_cfg")
names_merge "$(named laptop "$omarchy3_key" "$later")" "$(named omarchy-3 "$laptop_key" "$later")" >/dev/null
jq -e --arg a "$omarchy3_key" --arg b "$laptop_key" \
  '.peers.laptop.host_key == $a and .peers["omarchy-3"].host_key == $b' "$names_cfg" >/dev/null ||
  fail "machines can trade names" "$(jq -c .peers "$names_cfg")"
grep -qxF "circle-laptop $omarchy3_key" "$names_kh" || fail "traded names keep the right host keys"
names_merge "$(named old-name "$omarchy3_key" 5)" >/dev/null
jq -e '.peers.laptop and .peers["old-name"] == null' "$names_cfg" >/dev/null || fail "an older name doesn't come back"

names_self_key=$(cut -d" " -f1,2 /etc/ssh/ssh_host_ed25519_key.pub 2>/dev/null || true)
if [[ -z $names_self_key ]]; then
  names_self_key=$host_b_self
  edit_circle "$names_cfg" --arg hk "$names_self_key" '.self.host_key = $hk'
fi
names_merge "$(named laptop "$names_self_key" "$(( later + 1 ))")" "$(named desk "$omarchy3_key" "$(( later + 1 ))")" >/dev/null
jq -e --arg hk "$omarchy3_key" '.self.name == "laptop" and .peers.desk.host_key == $hk' "$names_cfg" >/dev/null ||
  fail "this machine can trade names too" "$(jq -c '[.self, .peers.desk]' "$names_cfg")"

# Two machines given one name while apart: whoever had it first keeps it, everywhere.
names_merge "$(named twin "$laptop_key" "$(( later + 9 ))")" "$(named twin "$omarchy3_key" "$(( later + 8 ))")" >/dev/null
jq -e --arg first "$omarchy3_key" --arg second "$laptop_key" \
  '.peers.twin.host_key == $first and .peers["twin-2"].host_key == $second and .peers["twin-2"].name == "twin"' "$names_cfg" >/dev/null ||
  fail "one name for two machines is settled by age" "$(jq -c .peers "$names_cfg")"
new_twin=$(new_key new_twin)
edit_circle "$names_cfg" '.self.named_at = 8'
names_merge "$(named laptop "$new_twin" 7)" >/dev/null
jq -e --arg hk "$new_twin" '.self.name == "laptop-2" and .self.named_at == 9 and .peers.laptop.host_key == $hk' "$names_cfg" >/dev/null ||
  fail "this machine steps aside for one that had the name first" "$(jq -c '[.self, .peers.laptop]' "$names_cfg")"

# Using a removed machine's name for another one doesn't undo the removal.
names_circle remove laptop >/dev/null 2>&1
names_circle rename twin laptop >/dev/null
names_circle rename laptop tower >/dev/null
names_merge "$(member laptop "$new_twin" 9 "{\"named_at\": $(( later + 50 ))}")" >/dev/null
jq -e --arg hk "$new_twin" 'all(.peers[]; .host_key != $hk)' "$names_cfg" >/dev/null || fail "a removal survives reuse of the name"
pass "names and removals follow each machine around the Circle"

# Three machines that reach each other, each with a home and keys of its own.
mkdir -p "$test_dir/ring-bin"
cat >"$test_dir/ring-bin/ssh" <<STUB
#!/bin/bash
args=" \$* "
[[ \$args != *" -O "* ]] || exit 1
config=\$2
while [[ \${1:-} == -* ]]; do shift 2; done
[[ ! -e "$test_dir/ring/\$1/off" ]] || exit 255
[[ ! -e "$test_dir/ring/\$1/moved" ]] || grep -q "HostName 192.168.1.90" "\$config" || exit 255
[[ ! -e "$test_dir/ring/\$1/lan-only" ]] || grep -q "HostName \$1.local" "\$config" || exit 255
# It only lets in who is in its authorized_keys.
grep -qF "\$(cut -d' ' -f2 "\$HOME/.ssh/id_ed25519.pub")" "$test_dir/ring/\$1/.ssh/authorized_keys" || { echo "Permission denied" >&2; exit 255; }
echo "\$1" >>"$test_dir/exchanges.log"
"$test_dir/ring-bin/on" "\$1" refresh --merge
STUB
cat >"$test_dir/ring-bin/on" <<STUB
#!/bin/bash
export HOME="$test_dir/ring/\$1" XDG_RUNTIME_DIR="$test_dir/ring/\$1/run" OMARCHY_CIRCLE_HOST_KEY_DIR="$test_dir/ring/\$1/etc"
PATH="$test_dir/ring-bin:$test_dir/bin:\$PATH" exec bash "$ROOT/bin/omarchy-circle-\$2" "\${@:3}"
STUB
printf '#!/bin/bash\nexit 1\n' >"$test_dir/ring-bin/tailscale"
chmod +x "$test_dir/ring-bin"/*
on() { "$test_dir/ring-bin/on" "$@"; }
ring_cfg() { printf '%s\n' "$test_dir/ring/$1/.config/omarchy/circle.json"; }
ring_peers() { jq -c '.peers | keys' "$(ring_cfg "$1")"; }
ring_keys() { grep -o 'circle:.*' "$test_dir/ring/$1/.ssh/authorized_keys" | sort | xargs; }
for name in ada bob cleo; do
  mkdir -p "$test_dir/ring/$name"/{.ssh,run,etc}
  chmod 700 "$test_dir/ring/$name"/{.ssh,run}
  ssh-keygen -q -t ed25519 -N "" -C "$name" -f "$test_dir/ring/$name/.ssh/id_ed25519"
  new_key "ring_$name" >"$test_dir/ring/$name/etc/ssh_host_ed25519_key.pub"
  on "$name" refresh
  edit_circle "$(ring_cfg "$name")" --arg name "$name" '.self.name = $name | .self.added_at = 5'
done
ring_members=()
for name in ada bob cleo; do
  ring_members+=("$(on "$name" refresh --merge < <(roster) | jq -c '.members[0]')")
done
for name in ada bob cleo; do roster "${ring_members[@]}" | on "$name" refresh --merge >/dev/null; done
[[ $(ring_peers ada) == '["bob","cleo"]' && $(ring_keys cleo) == "circle:ada circle:bob" ]] || fail "the test's three machines are in one Circle"

# Gliff, Folio and ssh itself find a machine under its Circle name, with Circle's key and pin.
for command in gliff folio omarchy-launch-terminal; do
  printf '#!/bin/bash\necho "${0##*/} $*"\n' >"$test_dir/ring-bin/$command"
done
printf '#!/bin/bash\necho "gio: sftp: Connection refused" >&2\nexit 1\n' >"$test_dir/ring-bin/gio"
printf '#!/bin/bash\n' >"$test_dir/ring-bin/omarchy-notification-send"
chmod +x "$test_dir/ring-bin"/*
printf 'Host other\n  User someone\n' >"$test_dir/ring/ada/.ssh/config"
[[ $(on ada open screen bob) == "gliff bob.circle" && $(on ada open terminal bob) == "omarchy-launch-terminal -- ssh bob.circle" ]] ||
  fail "opens a machine's screen and terminal" "$(on ada open screen bob 2>&1)"
! out=$(on ada open files bob 2>&1) || fail "files that can't be reached aren't opened" "$out"
[[ $out != *folio* && $out == *"Connection refused"* ]] || fail "it says why the files can't be opened" "$out"
[[ $(grep -c "^Include " "$test_dir/ring/ada/.ssh/config") == "1" && $(tail -n2 "$test_dir/ring/ada/.ssh/config") == $'Host other\n  User someone' ]] ||
  fail "your own SSH config stays, with one line more" "$(<"$test_dir/ring/ada/.ssh/config")"
route=$(PATH=/usr/bin ssh -F "$test_dir/ring/ada/.config/omarchy/ssh/circle.conf" -G bob.circle)
[[ $route == *$'\nhostkeyalias circle-bob\n'* && $route == *$'\nstricthostkeychecking true\n'* && $route == *"/ring/ada/.ssh/id_ed25519"* ]] ||
  fail "ssh knows the machine by its Circle name" "$route"
route=$(PATH=/usr/bin ssh -F "$test_dir/ring/ada/.config/omarchy/ssh/circle.conf" -G nobody.circle)
[[ $route == *$'\nstricthostkeychecking true\n'* && $route == *$'\nuserknownhostsfile '"$test_dir/ring/ada/"* ]] ||
  fail "a Circle name that leads nowhere is held to the Circle's own pins" "$route"
pass "a machine's terminal, screen and files open under its Circle name"

# Without Tailscale, machines on one network keep each other up to date.
edit_circle "$(ring_cfg ada)" '.peers.bob |= . + {via: "tailscale", tailscale_ip: "100.64.0.9", lan_host: "bob.local"}'
touch "$test_dir/ring/bob/lan-only"
mkdir -p "$test_dir/ring/ada/run/gvfs/sftp:host=bob.circle"
printf '#!/bin/bash\necho "$*" >>"%s"\n' "$test_dir/gio.log" >"$test_dir/ring-bin/gio"
out=$(on ada refresh 2>&1)
grep -q "unmount.*sftp://bob.circle/" "$test_dir/gio.log" || fail "files mounted from where the machine was before are let go"
[[ $out == *"bob: synced"* ]] || fail "a machine is reached by its local name while Tailscale is off" "$out"
grep -q "HostName bob.local" "$test_dir/ring/ada/.config/omarchy/ssh/circle.conf" || fail "its terminal, screen and files open there too while Tailscale is off"
rm "$test_dir/ring/bob/lan-only"

# News goes around, but not back to the machine it came from, which can be far away.
on ada refresh >/dev/null
edit_circle "$(ring_cfg bob)" '.self.shared.news = "yes" | .self.updated_at = 99999999999'
: >"$test_dir/exchanges.log"
on ada refresh >/dev/null
[[ $(sort "$test_dir/exchanges.log" | xargs) == "bob cleo cleo" && $(jq -r .peers.bob.shared.news "$(ring_cfg cleo)") == "yes" ]] ||
  fail "only the machines that need the news are asked again" "$(xargs <"$test_dir/exchanges.log")"

# Whoever is off when a machine leaves hears it from the others.
touch "$test_dir/ring/cleo/off"
left=$(on bob leave 2>&1 >/dev/null) || fail "a machine can leave" "$left"
grep -q "Couldn't reach cleo" <<<"$left" || fail "leaving says who doesn't know yet" "$left"
[[ $(ring_peers bob) == "[]" && -z $(ring_keys bob) ]] || fail "a machine that left lets nobody in" "$(ring_keys bob)"
[[ $(ring_peers ada) == '["cleo"]' && $(ring_keys ada) == "circle:cleo" ]] || fail "the others stop letting it in" "$(ring_keys ada)"
rm "$test_dir/ring/cleo/off"
jq -c '{version: 2, members: [.self | . + {ssh_user: .user}], removed: {}}' "$(ring_cfg cleo)" | on bob refresh --merge >/dev/null
[[ $(ring_peers bob) == "[]" ]] || fail "one that hasn't heard yet doesn't bring it back" "$(ring_peers bob)"
on cleo refresh >/dev/null
[[ $(ring_peers cleo) == '["ada"]' ]] || fail "leaving gets around" "$(ring_peers cleo)"
[[ -e $test_dir/ring/bob/.config/omarchy/circle/farewell ]] || fail "a machine that left keeps telling the ones that were off"
on bob refresh >/dev/null
[[ ! -e $test_dir/ring/bob/.config/omarchy/circle/farewell ]] || fail "it stops once the last one doesn't let it in anymore"

# A machine that's out can still have another key that lets it in here. It adds nobody.
gone_key=$(new_key gone)
extra_key=$(new_key extra)
ada_cfg=$(ring_cfg ada)
edit_circle "$ada_cfg" --arg gone "$gone_key" '.removed[$gone] = 50'
jq --arg gone "$gone_key" '.from = $gone' < <(roster "$(member extra "$extra_key" 5)" "$(member gone "$gone_key" 5)") | on ada refresh --merge >/dev/null
[[ $(ring_peers ada) != *extra* ]] || fail "a removed machine can't add others" "$(ring_peers ada)"
removal "$(jq -r .self.host_key "$(ring_cfg cleo)")" 99 | jq --arg gone "$gone_key" '.from = $gone' | on ada refresh --merge >/dev/null
[[ $(ring_peers ada) == *cleo* ]] || fail "a removed machine can't remove others" "$(ring_peers ada)"
jq --arg gone "$gone_key" '.from = $gone' < <(roster "$(member extra "$extra_key" 5)" "$(member gone "$gone_key" 5 '{"added_at": 51}')") | on ada refresh --merge >/dev/null
[[ $(ring_peers ada) == *extra*gone* ]] || fail "one that was added again can" "$(ring_peers ada)"
edit_circle "$ada_cfg" --arg gone "$gone_key" --arg extra "$extra_key" '.removed[$gone] = 60 | .removed[$extra] = 60'
on ada refresh >/dev/null 2>&1

# One without an address of its own is tried where the machine that added it found it.
printf '#!/bin/bash\n[[ "$*" != *"-p 2222 "*" 192.168.1.90" ]] || echo "${!#} %s"\n' "$(jq -r .self.host_key "$(ring_cfg cleo)")" >"$test_dir/ring-bin/ssh-keyscan"
chmod +x "$test_dir/ring-bin/ssh-keyscan"
edit_circle "$(ring_cfg ada)" '.peers.cleo |= (del(.lan_host, .tailscale_ip, .ssh_host) | .found_at = "192.168.1.90" | .found_port = 2222)'
touch "$test_dir/ring/cleo/moved"
out=$(on ada refresh 2>&1)
[[ $out == *"cleo: synced"* && $(jq -r '.peers.cleo | [.via, .ssh_host, .ssh_host_port] | join(" ")' "$(ring_cfg ada)") == "ssh 192.168.1.90 2222" ]] ||
  fail "a machine is found where another one added it" "$out $(jq -c .peers.cleo "$(ring_cfg ada)")"
rm "$test_dir/ring/cleo/moved" "$test_dir/ring-bin/ssh-keyscan"
# Its address there can change, while its name on the local network still works.
edit_circle "$(ring_cfg ada)" '.peers.cleo |= . + {via: "ssh", ssh_host: "192.168.1.90", ssh_host_port: 2222, found_at: "192.168.1.90", found_port: 2222, lan_host: "cleo.local"}'
printf '#!/bin/bash\n[[ "$*" != *" cleo.local" ]] || echo "${!#} %s"\n' "$(jq -r .self.host_key "$(ring_cfg cleo)")" >"$test_dir/ring-bin/ssh-keyscan"
printf '#!/bin/bash\necho "=;eth0;IPv4;cleo;_ssh._tcp;local;cleo.local;192.168.1.91;22;"\n' >"$test_dir/ring-bin/avahi-browse"
chmod +x "$test_dir/ring-bin"/{ssh-keyscan,avahi-browse}
touch "$test_dir/ring/cleo/lan-only"
out=$(on ada refresh 2>&1)
[[ $out == *"cleo: synced"* ]] || fail "a machine whose address changed is found by its local name" "$out $(jq -c .peers.cleo "$(ring_cfg ada)")"
rm "$test_dir/ring/cleo/lan-only" "$test_dir/ring-bin"/{ssh-keyscan,avahi-browse}
pass "machines that left add nobody, and ones without an address are found"

# A machine that's removed lets go as well, unless it's off.
edit_circle "$(ring_cfg ada)" '.peers.cleo |= del(.ssh_host, .found_at) + {via: "tailscale", tailscale_ip: "100.64.0.10", lan_host: "cleo.local"}'
touch "$test_dir/ring/cleo/lan-only"
# Cleo only knows that ada was out once, not that it was added again.
ada_host_key=$(jq -r .self.host_key "$(ring_cfg ada)")
edit_circle "$(ring_cfg ada)" '.self.added_at = 7'
edit_circle "$(ring_cfg cleo)" --arg ada "$ada_host_key" --argjson spare "$(member spare "$(new_key spare)" 5)" '.removed[$ada] = 6 | .peers = {$spare}'
echo "$(cut -d' ' -f1,2 "$test_dir/ring/ada/.ssh/id_ed25519.pub") by-hand" >>"$test_dir/ring/cleo/.ssh/authorized_keys"
on ada remove cleo >/dev/null 2>&1
rm "$test_dir/ring/cleo/lan-only"
sed -i '/by-hand$/d' "$test_dir/ring/cleo/.ssh/authorized_keys"
[[ $(ring_peers cleo) == "[]" && -z $(ring_keys cleo) ]] || fail "a removed machine lets nobody in" "$(ring_keys cleo)"
roster "$(jq -c '.self | . + {ssh_user: .user, added_at: 99999999998}' "$(ring_cfg ada)")" "$(jq -c '.self | . + {ssh_user: .user, added_at: 99999999998}' "$(ring_cfg cleo)")" | on cleo refresh --merge >/dev/null
[[ $(ring_peers cleo) == '["ada"]' ]] || fail "adding it again brings it back" "$(ring_peers cleo)"
touch "$test_dir/ring/cleo/off"
roster "$(jq -c '.self | . + {ssh_user: .user, added_at: 99999999998}' "$(ring_cfg cleo)")" | on ada refresh --merge >/dev/null
out=$(on ada remove cleo 2>&1 >/dev/null)
[[ $out == *"omarchy circle leave"* ]] || fail "remove says when the machine couldn't be told"
on cleo leave 2>&1 >/dev/null | grep -q "omarchy circle remove cleo" || fail "leaving alone says how to finish it"
[[ -z $(ring_keys cleo) ]] || fail "leaving works while nobody can be reached"
pass "a machine can leave, and a removed one lets go"

# Leaving while the others are off gets to them later.
for name in ada bob; do edit_circle "$(ring_cfg "$name")" '.removed = {} | .peers = {} | .self.added_at = 99999999999'; done
for pair in "ada bob" "bob ada"; do
  read -r from to <<<"$pair"
  roster "$(jq -c '.self | . + {ssh_user: .user}' "$(ring_cfg "$from")")" | on "$to" refresh --merge >/dev/null
done
touch "$test_dir/ring/ada/off"
on bob leave >/dev/null 2>&1
rm "$test_dir/ring/ada/off"
[[ $(ring_peers ada) == '["bob"]' ]] || fail "a machine that's off doesn't know yet that another one left" "$(ring_peers ada)"
on bob refresh >/dev/null
[[ $(ring_peers ada) == "[]" && -z $(ring_keys ada) ]] || fail "a machine that left tells the others once they're on" "$(ring_peers ada)"
[[ ! -e $test_dir/ring/bob/.config/omarchy/circle/farewell ]] || fail "it stops telling them once they know"
# One that heard can't always reach the rest, like a machine that's only on this network.
for name in ada bob cleo; do edit_circle "$(ring_cfg "$name")" '.removed = {} | .peers = {} | .self.added_at = 99999999999'; done
ring_members=()
for name in ada bob cleo; do ring_members+=("$(jq -c '.self | . + {ssh_user: .user}' "$(ring_cfg "$name")")"); done
for name in ada bob cleo; do roster "${ring_members[@]}" | on "$name" refresh --merge >/dev/null; done
touch "$test_dir/ring/cleo/off"
on bob leave >/dev/null 2>&1
rm "$test_dir/ring/cleo/off"
[[ $(ring_peers ada) == '["cleo"]' && $(ring_peers cleo) == '["ada","bob"]' ]] || fail "only one of the two has heard" "$(ring_peers ada) $(ring_peers cleo)"
on bob refresh >/dev/null
[[ $(ring_peers cleo) == '["ada"]' && ! -e $test_dir/ring/bob/.config/omarchy/circle/farewell ]] ||
  fail "a machine that left tells each of the others itself" "$(ring_peers cleo)"
# The power can go right after it said it leaves, before it let go of anyone.
for name in ada bob; do edit_circle "$(ring_cfg "$name")" '.removed = {} | .peers = {} | .self.added_at = 5'; done
for pair in "ada bob" "bob ada"; do
  read -r from to <<<"$pair"
  roster "$(jq -c '.self | . + {ssh_user: .user}' "$(ring_cfg "$from")")" | on "$to" refresh --merge >/dev/null
done
[[ $(ring_keys bob) == "circle:ada" ]] || fail "bob lets ada in to begin with" "$(ring_keys bob)"
mkdir -p "$test_dir/ring/bob/.config/omarchy/circle/farewell"
cp "$(ring_cfg bob)" "$test_dir/ring/bob/.config/omarchy/circle/farewell/circle.json"
echo 9 >"$test_dir/ring/bob/.config/omarchy/circle/farewell/left_at"
on bob refresh >/dev/null
[[ -z $(ring_keys bob) && $(ring_peers bob) == "[]" && $(ring_peers ada) == "[]" ]] ||
  fail "an interrupted leave is finished on both sides" "$(ring_keys bob) $(ring_peers bob) $(ring_peers ada)"
pass "leaving reaches machines that were off"

# Another add of the same machine finishes while this one is still asking it for its key.
if MOCK_DURING_PROBE="$test_dir/overlap" MOCK_PEER_KEY="$manual_key" OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/overlapping" \
  run_circle add nyc-a2 >/dev/null 2>"$test_dir/overlap.err"; then
  fail "add checks the SSH key against one saved in the meantime"
fi
grep -q "SSH public key for 'nyc-a2' changed" "$test_dir/overlap.err" || fail "add explains the changed SSH key" "$(<"$test_dir/overlap.err")"
[[ $(jq -r '.peers["nyc-a2"].ssh_pubkey' "$test_dir/overlapping/omarchy/circle.json") == "$peer_key" ]] || fail "the first key stays"

# Being in the Circle is no use without a way back.
ln -sfn "$test_dir/missing/authorized_keys" "$HOME/.ssh/authorized_keys"
if OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/no-way-back" run_circle add nyc-a2 >/dev/null 2>"$test_dir/back.err"; then
  fail "add fails when the machine can't connect back"
fi
ln -sfn "$real_ak" "$HOME/.ssh/authorized_keys"
grep -q "can't connect back here" "$test_dir/back.err" || fail "add explains that the key wasn't saved" "$(<"$test_dir/back.err")"

# Settings that only root can read leave the port unknown, not 22.
printf '#!/bin/bash\nexit 1\n' >"$test_dir/bin/sshd"
chmod +x "$test_dir/bin/sshd"
port_roster=$(roster | OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/unknown-port" run_circle refresh --merge)
jq -e '.members[0].ssh_port == null' <<<"$port_roster" >/dev/null || fail "an unknown port isn't shared as 22" "$port_roster"
rm "$test_dir/bin/sshd"
pass "add notices overlapping adds and a missing way back"

# Joining a machine that's already in a Circle keeps the name it has there.
MOCK_CIRCLE='{"name": "attic", "named_at": 7, "joined": true}' added "Added attic to Circle" 192.168.1.80
MOCK_CIRCLE='{"name": "attic", "named_at": 3, "joined": true}' added "Added attic-2 to Circle" 192.168.1.81
MOCK_CIRCLE='{"name": "omarchy", "named_at": 0, "joined": false}' added "Added cellar to Circle" cellar.local
edit_circle "$names_cfg" '.peers.cellar.ssh_host = "203.0.113.5"'
added "Added cellar to Circle" cellar.local
jq -e '.peers.cellar | .via == "lan" and has("ssh_host") == false' "$names_cfg" >/dev/null || fail "adding a machine again by its .local name switches it to the LAN" "$(jq -c .peers.cellar "$names_cfg")"
pass "joining another Circle keeps its names"

# Each machine picks a route that works from where it is.
spark_key=$(PATH="$test_dir/bin:$PATH" ssh-keyscan 100.90.162.80 | cut -d' ' -f2,3)
names_merge "$(member away "$host_key_b" 5 '{"tailscale_ip": "100.99.9.9"}')" "$(member shared "$spark_key" 5 '{"tailscale_ip": "100.90.162.80"}')" >/dev/null
jq -e '.peers.away.via == "lan"' "$names_cfg" >/dev/null ||
  fail "a machine on another tailnet is reached over the local network" "$(jq -c .peers.away "$names_cfg")"
jq -e '.peers.shared.via == "tailscale"' "$names_cfg" >/dev/null ||
  fail "a machine on our tailnet is reached over it" "$(jq -c .peers.shared "$names_cfg")"
other_ssh_key=$(new_key other_ssh)
names_merge "$(member nearby "$other_ssh_key" 5 '{"tailscale_ip": "100.64.0.77"}')" >/dev/null
[[ $(jq -r '.peers.nearby.via' "$names_cfg") == "lan" ]] || fail "a tailnet address with another host key isn't used"
MOCK_HOST_KEY="$other_ssh_key" names_circle refresh
[[ $(jq -r '.peers.nearby.via' "$names_cfg") == "tailscale" ]] || fail "a tailnet address with the right host key is used"
mv "$test_dir/bin/tailscale" "$test_dir/tailscale-up"
printf '#!/bin/bash\necho %s\n' "'{\"BackendState\": \"Stopped\"}'" >"$test_dir/bin/tailscale"
chmod +x "$test_dir/bin/tailscale"
names_circle refresh
[[ $(jq -r '.peers.nearby.via' "$names_cfg") == "lan" ]] || fail "a machine is reached over the local network while Tailscale is off"
mv "$test_dir/tailscale-up" "$test_dir/bin/tailscale"
MOCK_HOST_KEY="$other_ssh_key" names_circle refresh
[[ $(jq -r '.peers.nearby.via' "$names_cfg") == "tailscale" ]] || fail "the Tailscale route is back when Tailscale is"
pass "routes fit this machine's own networks"

# Hostname twins can swap .local names when they restart.
cat >"$test_dir/bin/avahi-browse" <<'STUB'
#!/bin/bash
printf '=;wlan0;IPv4;x;_ssh._tcp;local;%s;192.168.1.9;22;\n' unrelated.local away-2.local
STUB
chmod +x "$test_dir/bin/avahi-browse"
MOCK_SSH_MODE=offline MOCK_HOST_KEY="$host_key_b" names_circle refresh >/dev/null || fail "a machine is found again under its new .local name"
[[ $(jq -r '.peers.away.lan_host' "$names_cfg") == "away-2.local" ]] || fail "the new .local name is saved"
rm -f "$test_dir/bin/avahi-browse"
pass "a swapped .local name is found by its host key"

# An SSH key made after the Circle was set up still reaches the other machines.
keyless_home="$test_dir/keyless"
mkdir -p "$keyless_home/.ssh"
HOME="$keyless_home" run_circle refresh
[[ $(jq -r '.self.ssh_pubkey' "$keyless_home/.config/omarchy/circle.json") == "" ]] || fail "a machine can start without an SSH key"
if HOME="$keyless_home" run_circle add nyc-a2 >/dev/null 2>"$test_dir/keyless.err"; then
  fail "add refuses without an SSH key here"
fi
grep -q "no SSH key" "$test_dir/keyless.err" || fail "add explains the missing SSH key" "$(<"$test_dir/keyless.err")"
mkdir -p "$keyless_home/keys"
cp "$test_dir/self" "$keyless_home/keys/workstation"
HOME="$keyless_home" OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/host-key-only" MOCK_IDENTITY="$keyless_home/keys/workstation" run_circle add nyc-a2 >/dev/null 2>&1 ||
  fail "a key set up for just that host is enough"
[[ $(jq -r '.self.ssh_pubkey' "$test_dir/host-key-only/omarchy/circle.json") == "$self_key" ]] || fail "the host's own key is shared"
# A private key is enough; its .pub file can be missing.
cp "$test_dir/self" "$keyless_home/.ssh/id_ed25519"
late_roster=$(roster | HOME="$keyless_home" run_circle refresh --merge)
jq -e --arg pk "$self_key" 'any(.members[]; .ssh_pubkey == $pk)' <<<"$late_roster" >/dev/null ||
  fail "a later SSH key is shared with the Circle" "$late_roster"
# The keys ssh tries everywhere are no choice for this host.
HOME="$keyless_home" MOCK_DEFAULT_IDENTITY="$test_dir/manual" OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/default-key" run_circle add nyc-a2 >/dev/null 2>&1
[[ $(jq -r '.peers["nyc-a2"].identity_file // ""' "$test_dir/default-key/omarchy/circle.json") == "" ]] || fail "one of ssh's default keys isn't kept for a machine"
HOME="$keyless_home" MOCK_AGENT="$test_dir/agent.sock" MOCK_DEFAULT_IDENTITY="$test_dir/manual" OMARCHY_CIRCLE_CONFIG_HOME="$test_dir/agent-key" run_circle add nyc-a2 >/dev/null 2>&1
[[ $(jq -r '.peers["nyc-a2"].identity_agent // ""' "$test_dir/agent-key/omarchy/circle.json") == "$test_dir/agent.sock" ]] || fail "an SSH agent set up for a machine is kept"
pass "an SSH key made later is picked up"

for tag in $(grep -o 'circle:[a-z0-9.-]*$' "$real_ak"); do
  "$ROOT/bin/omarchy-security-ssh-authorize" remove-tag --tag "$tag"
done

# Injection guard: tampered circle.json with whitespace/newlines in ssh_host is rejected by ssh_config renderer.
jq '.peers["bad"] = {kind:"machine", via:"ssh", ssh_host:"1.2.3.4\nProxyCommand evil", ssh_user:"dhh", ssh_port:22, outbound:["drop"], inbound:[]}' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
if omarchy-circle-core ssh-config >/dev/null 2>&1; then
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
! grep -q "circle:setup-peer" "\$HOME/.ssh/authorized_keys" || exit 99
# Others can bring news while this waits for a password.
timeout 5 omarchy-circle-core share waiting yes || exit 97
[[ -z \${STUB_REMOVE:-} ]] || omarchy-circle-core remove "\$STUB_REMOVE"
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
grep -qxF -- "--no-key" "$sshd_calls" || fail "circle add automatically enables sshd when inactive, before it lets the machine in"
jq -e '.peers["setup-peer"] == null' "$sshd_roster" >/dev/null || fail "pending SSH setup leaves the peer out of the shared roster"
jq -e '.peers["setup-peer"] != null' "$cfg" >/dev/null || fail "successful SSH setup publishes the peer"
run_circle remove setup-peer >/dev/null 2>&1

: >"$sshd_calls"
OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=0 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" nyc-a2 >/dev/null
[[ ! -s $sshd_calls ]] || fail "circle add skips enabling sshd when sshd.service is already active"

! OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 STUB_REMOVE=nyc-a2 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" nyc-a2 >/dev/null 2>"$test_dir/taken.err" || fail "circle add stops for a removal that came in the meantime"
grep -q "in the meantime" "$test_dir/taken.err" || fail "circle add says the machine was removed" "$(<"$test_dir/taken.err")"
[[ $(jq '.peers["nyc-a2"]' "$cfg") == null ]] && ! grep -q "circle:nyc-a2" "$real_ak" || fail "circle add doesn't undo a removal"
run_circle add nyc-a2 >/dev/null

if OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 STUB_SSHD_RC=1 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" --name rollback-peer -- nyc-a2 >/dev/null 2>&1; then
  fail "circle add fails when enabling local sshd fails"
fi
! jq -e '.peers["rollback-peer"]' "$cfg" >/dev/null 2>&1 || fail "failed sshd setup rolls back peer from circle.json"
! grep -q "circle:rollback-peer" "$real_ak" || fail "failed sshd setup rolls back peer from authorized_keys"
! grep -q "circle-rollback-peer" "$kh" || fail "failed sshd setup rolls back peer from known_hosts"
! grep -q "^Host rollback-peer$" "$ssh_cfg" || fail "failed sshd setup rolls back peer from ssh_config"
OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 STUB_SSHD_RC=1 MOCK_HOST_KEY="$host_key_b" \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" \
  "$sshd_omarchy/bin/omarchy-circle-add" --name nyc-a2 -- other.local >/dev/null 2>&1 && fail "a taken name is refused before SSH setup"
grep -qxF "$peer_key circle:nyc-a2" "$real_ak" || fail "failed SSH setup keeps the other machines' keys"
run_circle add --name restricted -- cph-spark1 >/dev/null
sed -i 's/^\(.*circle:restricted\)$/from="10.0.0.0\/8" \1/' "$real_ak"
OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" "$sshd_omarchy/bin/omarchy-circle-add" cph-spark1 >/dev/null
grep -q '^from="10.0.0.0/8" .* circle:restricted$' "$real_ak" || fail "adding a machine again keeps the options on its key" "$(<"$real_ak")"
run_circle remove restricted >/dev/null 2>&1
hand_key=$(new_key hand)
printf 'from="10.0.0.0/8" %s by-hand\n' "$hand_key" >>"$real_ak"
OMARCHY_PATH="$sshd_omarchy" OMARCHY_CIRCLE_NO_SSHD_CHECK="" STUB_SSHD_ACTIVE=1 MOCK_PEER_KEY="$hand_key" \
  PATH="$sshd_stub_bin:$test_dir/bin:$sshd_omarchy/bin:$PATH" "$sshd_omarchy/bin/omarchy-circle-add" --name restricted -- cph-spark1 >/dev/null
grep -qxF "from=\"10.0.0.0/8\" $hand_key circle:restricted" "$real_ak" || fail "SSH setup keeps the options a key had" "$(<"$real_ak")"
run_circle remove restricted >/dev/null 2>&1
sed -i '/by-hand$/{/^from=/d}' "$real_ak"
pass "circle add automatically enables local sshd when inactive, skips when active, and rolls back on failure"

# --- 3. Circle panel Model.js ---

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/circle/Model.js')

const status = {
  peers: [
    { name: 'nyc-a2', via: 'tailscale', tailscale_ip: '100.121.105.104', tailscale_dns: 'nyc-a2.tail.ts.net', state: 'offline' }
  ]
}
const serviceStates = {
  demo: { enabled: true, active: true, peers: [{ name: 'nyc-a2', paired: true, connected: true, status: 'ready' }] }
}
const peers = Model.buildPeers(status, serviceStates)
assertEqual(peers[0].online, true, 'a machine a plugin is connected to counts as online')

const discovered = [
  { name: 'nyc-a2', target: 'nyc-a2', ip: '100.121.105.104', via: 'tailscale', reach: 'anywhere' },
  { name: 'cph-spark1', target: 'cph-spark1', ip: '100.90.162.80', via: 'tailscale', reach: 'anywhere' },
  { name: 'nyc-a2', target: 'nyc-a2.local', ip: '192.168.1.60', via: 'lan', reach: 'local' }
]
const candidates = Model.filterDiscoveredCandidates(discovered, peers)
assertEqual(candidates.length, 2, 'filterDiscoveredCandidates omits machines already in Circle, but not others with the same name')
assertEqual(candidates[0].name, 'cph-spark1', 'filterDiscoveredCandidates keeps remaining candidates')

const plugins = [
  { id: 'demo', name: 'Demo', icon: 'f', command: [], service: { statusCommand: [] } },
  { id: 'sample', name: 'Sample', icon: 'x', onlineOnly: true, command: ['/usr/bin/sample', '%peer%'], service: null }
]
assertEqual(Model.servicePlugins(plugins).length, 1, 'servicePlugins returns plugins declaring a service row')
const actsOnline = Model.actionsForPeer(plugins, { name: 'nyc-a2', address: '100.121.105.104', sshUser: 'dhh', online: true })
assertEqual(actsOnline.length, 1, 'actionsForPeer filters by command')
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

printf '%s' '{"circle": 1, "id": []}' >"$user_plugins/malformed.json"
pl_json=$(run_circle plugins --json) || fail "a malformed plugin id must not stop the other plugins from loading"
rm "$user_plugins/malformed.json"
[[ $(jq -r 'map(select(.source == "user") | .id) | join(",")' <<<"$pl_json") == "sample,custom" ]] ||
  fail "circle plugins loads available user plugins and hides unavailable ones" "$pl_json"
[[ $(jq -r 'map(select(.id == "custom"))[0].command[0]' <<<"$pl_json") == "$test_dir/bin/omarchy-circle-custom" ]] ||
  fail "circle plugins resolves user actions from PATH" "$pl_json"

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
printf '%s' '{"circle": 1, "id": "hookonly", "name": "Hook only", "icon": "★", "hooks": {"reconcile": ["true"]}}' >"$sys_plugins/hookonly.json"
pkg_json=$(OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$sys_plugins" run_circle plugins --json)
jq -e 'any(.[]; .id == "pkgplugin" and .source == "package")' <<<"$pkg_json" >/dev/null ||
  fail "circle plugins loads package-installed manifests from system plugins dir" "$pkg_json"
jq -e 'any(.[]; .id == "hookonly" and (.hooks.reconcile[0] | endswith("/true")))' <<<"$pkg_json" >/dev/null ||
  fail "circle plugins loads a plugin that only has hooks" "$pkg_json"
printf '%s' '{"circle": 1, "id": "hookonly", "name": "Mine", "icon": "★", "command": ["true"]}' >"$user_plugins/hookonly.json"
OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$sys_plugins" run_circle plugins --json |
  jq -e 'any(.[]; .id == "hookonly" and .name == "Mine" and (.hooks.reconcile[0] | endswith("/true")))' >/dev/null ||
  fail "an override that says nothing about hooks keeps them"
edit_circle "$user_plugins/hookonly.json" '.requires = ["definitely-not-a-real-binary-xyz"]'
OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$sys_plugins" run_circle plugins --json |
  jq -e 'any(.[]; .id == "hookonly" and .name == "Hook only")' >/dev/null ||
  fail "an override that can't run leaves the plugin as it was"
rm "$user_plugins/hookonly.json"
pass "circle plugins loads package & user Folio-style manifests and resolves executables from PATH"

# Plugins get to follow every change, and a broken one doesn't stop the others.
export CIRCLE_HOOK_LOG="$test_dir/hooks.log"
cat >"$user_plugins/pingpong.json" <<'JSON'
{
  "circle": 1,
  "id": "pingpong",
  "name": "Ping",
  "icon": "★",
  "order": 25,
  "hooks": {"reconcile": ["sh", "-c", "jq -r '.peers | keys | join(\" \")' \"$1\" >>\"$CIRCLE_HOOK_LOG\"", "sh", "CONFIG"]}
}
JSON
edit_circle "$user_plugins/pingpong.json" --arg cfg "$cfg" '.hooks.reconcile[-1] = $cfg'
edit_circle "$user_plugins/sample.json" '.hooks.reconcile = ["circle-test-missing-hook"]'
hooks_saw() { # what the hook found in circle.json, the first and the last time
  [[ "$(head -n1 "$CIRCLE_HOOK_LOG")|$(tail -n1 "$CIRCLE_HOOK_LOG")" == "$1|$1" ]] || fail "$2" "$(<"$CIRCLE_HOOK_LOG")"
  : >"$CIRCLE_HOOK_LOG"
}
run_circle remove nyc-a2 >/dev/null 2>&1
hooks_saw "" "removing a machine runs the reconcile hook"
run_circle add nyc-a2 >/dev/null
hooks_saw "nyc-a2" "adding a machine runs the reconcile hook"
shared_key=$(new_key shared_desk)
roster "$(member shared-desk "$shared_key" 5)" | run_circle refresh --merge >/dev/null
hooks_saw "nyc-a2 shared-desk" "a machine from the others runs the reconcile hook"
roster "$(member shared-desk "$shared_key" 5)" | run_circle refresh --merge >/dev/null
[[ ! -s $CIRCLE_HOOK_LOG ]] || fail "news that isn't new runs no hooks"
run_circle refresh >/dev/null
hooks_saw "nyc-a2 shared-desk" "a refresh runs the hook too, for a plugin that missed something"
# They run together, so one that takes its time holds up nobody.
edit_circle "$user_plugins/sample.json" --arg f "$test_dir/later-hook" '.hooks.reconcile = ["bash", "-c", "for i in {1..50}; do [[ ! -e $1 ]] || exec rm \"$1\"; sleep 0.1; done", "bash", $f]'
edit_circle "$user_plugins/pingpong.json" --arg f "$test_dir/later-hook" '.hooks.reconcile = ["touch", $f]'
run_circle refresh >/dev/null
[[ ! -e $test_dir/later-hook ]] || fail "a slow hook doesn't hold up the next"
rm -f "$user_plugins/pingpong.json"
edit_circle "$user_plugins/sample.json" 'del(.hooks)'
pass "plugins follow every change in the Circle"

# --- 6. Local network (.local / Avahi) discovery, LAN-only reachability, and auto-upgrade ---

cat >"$test_dir/bin/avahi-browse" <<'STUB'
#!/bin/bash
cat <<'AVAHI'
=;wlan0;IPv4;Studio Desk;_ssh._tcp;local;studio-desk.local;192.168.1.40;22;
=;wlan0;IPv4;Spark Box;_ssh._tcp;local;cph-spark1.local;192.168.1.50;22;
=;wlan0;IPv4;Twin;_ssh._tcp;local;nyc-a2.local;192.168.1.60;22;
=;wlan0;IPv4;Odd;_ssh._tcp;local;root@odd.local;192.168.1.61;22;
=;wlan0;IPv4;Odd;_ssh._tcp;local;odd-port.local;192.168.1.62;99999;
AVAHI
STUB
chmod +x "$test_dir/bin/avahi-browse"

disc_json=$(PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-discover")
# cph-spark1 is on BOTH Tailscale and Avahi: must appear only ONCE as 'anywhere' (Tailscale), while studio-desk appears as 'local' (LAN only).
[[ $(jq -r 'map("\(.name):\(.reach)") | join(",")' <<<"$disc_json") == "cph-spark1:anywhere,dual-box:anywhere,nyc-a2:local,studio-desk:local" ]] ||
  fail "circle-discover deduplicates Tailscale+Avahi machines and marks .local-only peers as local" "$disc_json"
mv "$test_dir/bin/ssh" "$test_dir/ssh-normal"
cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
if [[ \$1 == "-G" && \$2 == "dual-box" ]]; then echo "hostname 203.0.113.9"; exit; fi
exec "$test_dir/ssh-normal" "\$@"
STUB
chmod +x "$test_dir/bin/ssh"
alias_json=$(PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-discover")
mv "$test_dir/ssh-normal" "$test_dir/bin/ssh"
[[ $(jq -r '[.[] | select(.via == "tailscale") | .target] | join(",")' <<<"$alias_json") == "cph-spark1,100.64.0.77" ]] ||
  fail "circle-discover offers the machine it shows, not one ~/.ssh/config has under that name" "$alias_json"
pass "circle-discover combines Tailscale and Avahi .local with Anywhere-first deduplication"

# Adding studio-desk.local without remote Tailscale records via=lan, reach=local.
lan_out=$(run_circle add studio-desk.local)
grep -q "LAN only" <<<"$lan_out" || fail "adding .local peer without Tailscale announces LAN only" "$lan_out"
[[ $(jq -r '.peers["studio-desk"].via' "$cfg") == "lan" ]] || fail ".local peer stores via=lan"
[[ $(run_circle status --json | jq -r '.peers[] | select(.name == "studio-desk") | "\(.via) \(.reach) \(.state)"') == "lan local reachable" ]] || fail "a .local peer is only there on the local network"
grep -A4 '^Host studio-desk$' "$ssh_cfg" | grep -q 'HostName studio-desk.local' ||
  fail "ssh_config routes lan peer to .local hostname with pinned HostKeyAlias" "$(<"$ssh_cfg")"
long_slug="studio-desk-with-a-long-name-for-another-circle-enrollment"
run_circle add studio-two.local --name "$long_slug" >/dev/null 2>&1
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
# How we get there is our own business: it can go through our router or ~/.ssh/config.
raw_roster=$(roster | run_circle refresh --merge)
jq -e '.members[] | select(.name == "raw-ssh") | has("ssh_host") or has("ssh_host_port") | not' <<<"$raw_roster" >/dev/null ||
  fail "a direct SSH route isn't shared" "$raw_roster"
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
ssh_port=22
back_addr=\${MOCK_BACK_ADDR-192.168.1.10}
refresh=1
EOF
STUB
chmod +x "$test_dir/bin/ssh"

dual_out=$(run_circle add dual-box.local 2>"$test_dir/dual.err")
! grep -q "LAN only" <<<"$dual_out" || fail "dual-homed .local + Tailscale peer graduates to Anywhere" "$dual_out"
[[ $(jq -r '.peers["dual-box"].via' "$cfg") == "tailscale" ]] || fail "dual-homed peer graduates via to tailscale"
run_circle status --json | jq -e 'any(.peers[]; .name == "dual-box" and .reach == "anywhere")' >/dev/null || fail "dual-homed peer graduates reach to anywhere"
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

MOCK_BACK_ADDR="" MOCK_PEER_TS_IP=100.90.162.80 run_circle add 192.168.1.50:2222 --name forwarded --via ssh >/dev/null ||
  fail "the tailnet uses the machine's SSH port behind a forwarded port"
MOCK_BACK_ADDR="" MOCK_PEER_TS_IP=100.90.162.80 MOCK_HOST_KEY="$host_key_b" MOCK_PEER_KEY="$manual_key" run_circle add 192.168.1.50:2223 --name forwarded-too --via ssh >/dev/null ||
  fail "one address can lead to another machine at another port"
run_circle remove forwarded-too >/dev/null
run_circle remove forwarded >/dev/null

if MOCK_BACK_ADDR="" MOCK_PEER_TS_IP=100.121.105.104 run_circle add foreign-box --name foreign-box --via ssh >/dev/null 2>&1; then
  fail "the same address on another tailnet isn't a route back"
fi
pass "another tailnet's machine with an address of ours is told apart"

MOCK_KEYSCAN_MISMATCH_ADDR=100.64.0.77 run_circle add mismatch.local >/dev/null
[[ $(jq -r '.peers["mismatch"].via' "$cfg") == "lan" ]] ||
  fail "add keeps the LAN route when the Tailscale host key differs"
pass "add keeps a working LAN route when the Tailscale endpoint has a different host key"

run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/panels/circle/Model.js')
const catalog = requireFromRoot('default/i18n/en/shell.json')
const t = (k) => catalog[k]

assertEqual(Model.peerProblem({ state: 'configured', reach: 'local' }, t), catalog['circle.lanOnly'], 'unseen LAN-only machine explains it is LAN only')
assertEqual(Model.peerProblem({ state: 'offline', reach: 'anywhere' }, t), catalog['circle.offline'], 'offline Anywhere machine shows offline')
assertEqual(Model.peerProblem({ state: 'offline', online: true }, t), '', 'a machine a plugin is connected to is not offline')
const withArg = (k) => ({ arg: (v) => catalog[k].replace('%1', v) })
const rounded = (n, decimals) => n.toFixed(decimals || 0)
const usage = (cpu, memory) => `${withArg('circle.cpu').arg(cpu)} · ${withArg('circle.memoryLeft').arg(memory)}`
assertEqual(Model.usageText(Model.parseUsage('12 19398656'), withArg, rounded), usage('12', '19'), 'a machine says how busy it is and how much memory it has left')
assertEqual(Model.usageText(Model.parseUsage('0 3355443'), withArg, rounded), usage('0', '3.2'), 'the last few gigabytes have a decimal')
assertEqual(Model.usageText(Model.parseUsage('Welcome to desk'), withArg, rounded), '', 'anything else a machine prints is no usage')
assertEqual(
  Model.peerMenuOptions({ name: 'desk', tailscaleDns: '', tailscaleIp: '100.64.0.5', lanHost: 'desk.local', address: '100.64.0.5' }).map(o => o.label || o.kind).join(' '),
  'desk 100.64.0.5 desk.local remove',
  'the copy menu lists each name and address once'
)
JS
pass "Model.js says why a machine can't be reached, how busy it is, and what to copy"

# What it asks goes through the other machine's login shell, whichever that is.
mkdir "$test_dir/usage-bin"
cat >"$test_dir/usage-bin/ssh" <<'STUB'
#!/bin/bash
[[ " $* " == *" ControlMaster=no "* ]] || { echo "leaves a connection open"; exit 1; }
exec "$LOGIN_SHELL" -c "${@: -1}"
STUB
chmod +x "$test_dir/usage-bin/ssh"
for shell in sh bash zsh fish; do
  command -v "$shell" >/dev/null || continue
  answer=$(LOGIN_SHELL=$shell PATH="$test_dir/usage-bin:$PATH" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-circle-usage" desk | head -n1) || true
  [[ $answer =~ ^([0-9]+)\ ([0-9]+)$ ]] && (( BASH_REMATCH[1] <= 100 && BASH_REMATCH[2] > 0 )) ||
    fail "a machine with $shell says how busy it is" "$answer"
done
pass "a machine says how busy it is and how much memory it has left, whatever its login shell"
