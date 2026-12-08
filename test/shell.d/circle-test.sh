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

# Adding an untrusted host key non-interactively without --yes must fail.
if run_circle add nyc-a2 >/dev/null 2>&1 </dev/null; then
  fail "add must refuse an unverified host key non-interactively without --yes"
fi
pass "add refuses unverified host key non-interactively without --yes"

# Adding nyc-a2 with --yes auto-detects Tailscale, pins host key, probes HW, keeps inbound empty.
add_out=$(run_circle add nyc-a2 --yes)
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

# Re-adding the same peer when host key changed must fail loudly.
if MOCK_HOST_KEY="$host_key_b" run_circle add nyc-a2 --yes >/dev/null 2>&1; then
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
grep -qxF "restrict,port-forwarding,permitopen=\"127.0.0.1:11431\",command=\"omarchy-circle-receive drop\" $peer_key circle-guest:sarah" "$real_ak" ||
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

# Remove strips circle tag, pinned host key, defaults.build_peer, and warns on residual github: key.
jq '.defaults.build_peer = "nyc-a2"' "$cfg" >"$cfg.tmp" && mv "$cfg.tmp" "$cfg"
run_circle trust nyc-a2 --inbound +drop >/dev/null
remove_err=$(run_circle remove nyc-a2 2>&1 >/dev/null || true)
! jq -e '.peers["nyc-a2"]' "$cfg" >/dev/null 2>&1 || fail "remove deletes peer from circle.json"
[[ $(jq -r '.defaults.build_peer' "$cfg") == "" ]] || fail "remove clears defaults.build_peer when matching"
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
pass "ssh_config renderer blocks field injection from circle.json"
