#!/bin/bash

# Integration tests for the Circle Drop plugin (omarchy circle drop + omarchy-circle-receive).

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
export OMARCHY_CIRCLE_NO_NOTIFY=1
# Adding a machine must not set up SSH on the one running this.
export OMARCHY_CIRCLE_NO_SSHD_CHECK=1
unset XDG_CACHE_HOME

mkdir -p "$HOME/.ssh" "$XDG_RUNTIME_DIR" "$test_dir/bin" "$test_dir/downloads"
chmod 700 "$HOME/.ssh" "$XDG_RUNTIME_DIR"
export OMARCHY_CIRCLE_DROP_DIR="$test_dir/downloads"

new_key() {
  local name="$1"
  ssh-keygen -q -t ed25519 -N "" -f "$test_dir/$name" >/dev/null
  awk '{ print $1 " " $2 }' "$test_dir/$name.pub"
}

self_key=$(new_key self)
peer_key=$(new_key peer)
host_key=$(new_key host)
cp "$test_dir/self" "$HOME/.ssh/id_ed25519"
cp "$test_dir/self.pub" "$HOME/.ssh/id_ed25519.pub"
chmod 600 "$HOME/.ssh/id_ed25519"

cat >"$test_dir/bin/tailscale" <<'STUB'
#!/bin/bash
cat <<'JSON'
{
  "Self": { "HostName": "dhh-laptop", "DNSName": "dhh-laptop.tail.ts.net.", "TailscaleIPs": ["100.64.0.1"], "Online": true },
  "Peer": {
    "p1": { "HostName": "nyc-a2", "DNSName": "nyc-a2.tail.ts.net.", "OS": "linux", "TailscaleIPs": ["100.121.105.104"], "Online": true }
  }
}
JSON
STUB
cat >"$test_dir/bin/ssh-keyscan" <<STUB
#!/bin/bash
echo "mock $host_key"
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
if [[ \${MOCK_SSH_MODE:-add} == "refuse" ]]; then
  echo "No space left on device" >&2
  exit 1
fi
if [[ \${MOCK_SSH_MODE:-add} == "drop" ]]; then
  exec "$ROOT/bin/omarchy-circle-receive" dhh-laptop
fi
cat <<EOF
pubkey=$peer_key
refresh=1
EOF
STUB
chmod +x "$test_dir/bin"/*

run_circle() {
  PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-$1" "${@:2}"
}

# Built-in drop.json is loaded by omarchy circle plugins.
pl_json=$(run_circle plugins --json)
jq -e 'any(.[]; .id == "drop" and (.command | length) > 0)' <<<"$pl_json" >/dev/null ||
  fail "circle plugins loads built-in drop.json" "$pl_json"
pass "circle plugins loads built-in drop.json"

# Normal multi-file stream + traversal/dotfile neutralization + no-overwrite collision avoidance.
drop_dir="$test_dir/downloads"
{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 6 hello.txt\nhello\n'
  printf 'FILE 5 ../../.bashrc\nevil\n'
  printf 'END\n'
} | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null

[[ $(<"$drop_dir/hello.txt") == "hello" ]] || fail "circle-receive saves normal file cleanly"
[[ $(<"$drop_dir/_bashrc") == "evil" ]] || fail "circle-receive neutralizes path traversal and hidden dotfiles"
[[ ! -e "$test_dir/.bashrc" && ! -e "$drop_dir/.bashrc" ]] || fail "circle-receive never writes outside dest or creates dotfiles"

{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 6 hello.txt\nworld\n'
  printf 'END\n'
} | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null

[[ $(<"$drop_dir/hello.txt") == "hello" ]] || fail "circle-receive never overwrites an existing file"
[[ $(<"$drop_dir/hello (2).txt") == "world" ]] || fail "circle-receive picks unique suffix on collision"

pass "circle-receive safely lands files, avoids overwrites, and blocks traversal/dotfiles"

# A transfer that breaks off leaves nothing behind, not even the files that made it.
if printf 'CIRCLE-DROP 1\nFILE 5 first.txt\nhelloFILE 9 second.txt\nhel' | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null 2>&1; then
  fail "circle-receive refuses a transfer that breaks off"
fi
[[ ! -e $drop_dir/first.txt ]] && ! compgen -G "$drop_dir/.circle-drop-*" >/dev/null || fail "a broken transfer leaves nothing behind"

# Names are limited in bytes, and these take four each.
long_name=$(printf '🎄%.0s' {1..100})
for name in "$long_name.txt" "$long_name.txt" "x.$long_name"; do
  printf 'CIRCLE-DROP 1\nFILE 2 %s\nhiEND\n' "$name" | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null || fail "circle-receive shortens a long name"
done
[[ $(compgen -G "$drop_dir/🎄*.txt" | wc -l) == "2" ]] || fail "a shortened name keeps its extension"
pass "circle-receive lands a transfer as a whole and shortens long names"

# End-to-end Drop of dash-prefixed duplicate-named folders and a file named --.
run_circle add nyc-a2 >/dev/null
mkdir -p "$test_dir/one/-notes" "$test_dir/two/-notes"
printf 'first\n' >"$test_dir/one/-notes/note.txt"
printf 'second\n' >"$test_dir/two/-notes/note.txt"
drop_sent="$test_dir/sent"
mkdir -p "$drop_sent"
MOCK_SSH_MODE=drop OMARCHY_CIRCLE_DROP_DIR="$drop_sent" \
  run_circle drop nyc-a2 "$test_dir/one/-notes" "$test_dir/two/-notes" >/dev/null
[[ $(tar -xOzf "$drop_sent/-notes.tar.gz" -- -notes/note.txt) == "first" ]] ||
  fail "Drop sends first dash-prefixed folder cleanly"
[[ $(tar -xOzf "$drop_sent/-notes (2).tar.gz" -- -notes/note.txt) == "second" ]] ||
  fail "Drop sends second same-named folder independently"
printf 'plain file\n' >"$test_dir/--"
(
  cd "$test_dir"
  export MOCK_SSH_MODE=drop OMARCHY_CIRCLE_DROP_DIR="$drop_sent"
  run_circle drop nyc-a2 -- >/dev/null
)
[[ $(<"$drop_sent/--") == "plain file" ]] || fail "Drop sends a file named --"
[[ -z $(ls -A "$HOME/.cache/omarchy/circle-drop") ]] || fail "Drop cleans up packed folders"
pass "Drop archives dash-prefixed folders independently and handles a file named --"

# The reason has to come through, also when the other side stops halfway a big file.
cat >"$test_dir/bin/omarchy-notification-send" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$test_dir/notified"
STUB
printf '#!/bin/bash\nprintf "%%s\\n" "$MOCK_PICKED"\n' >"$test_dir/bin/omarchy-file-select"
chmod +x "$test_dir/bin"/*
head -c 5000000 /dev/zero >"$test_dir/big.bin"
! output=$(MOCK_SSH_MODE=refuse run_circle drop nyc-a2 "$test_dir/big.bin" 2>&1) || fail "Drop fails when the other side refuses"
[[ $output == "omarchy-circle-drop: failed to send to nyc-a2: No space left on device" ]] || fail "Drop says why the other side refused" "$output"
from_panel() { # what the file chooser returns, peer
  : >"$test_dir/notified"
  OMARCHY_CIRCLE_NO_NOTIFY="" MOCK_PICKED="$1" MOCK_SSH_MODE=refuse run_circle drop "$2" >/dev/null 2>&1
}
! from_panel "$test_dir/big.bin" nyc-a2 && grep -q "No space left" "$test_dir/notified" || fail "a refused drop from the panel says why"
! from_panel "$test_dir/gone.txt" nyc-a2 && grep -q "file not found" "$test_dir/notified" || fail "a file that's gone is reported in the panel"
! from_panel "$test_dir/big.bin" removed-box && grep -q "not in Circle" "$test_dir/notified" || fail "a machine that's gone is reported in the panel"
pass "Drop always says why it failed"
