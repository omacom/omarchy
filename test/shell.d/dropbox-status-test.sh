#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3
require_command jq

# The helper reads ~/.dropbox from HOME, so each run gets a scratch home. That
# also breaks a python3 shim that reads the real home's config, so resolve the
# interpreter once, outside the scratch HOME, and call it directly.
python_bin=$(PATH=/usr/bin:/usr/local/bin command -v python3)

tmp_dir=$(mktemp -d)

# A Basic account, which is the one info.json gets wrong: its plan row is 2 GB
# while bonus space makes the allowance 16.24 GB. The one local file is 1 byte,
# so a used figure far above it can only come from the daemon.
mkdir -p "$tmp_dir/home/.dropbox" "$tmp_dir/home/Dropbox" "$tmp_dir/bin"
printf 'x' >"$tmp_dir/home/Dropbox/notes.txt"
cat >"$tmp_dir/home/.dropbox/info.json" <<JSON
{"personal": {"path": "$tmp_dir/home/Dropbox", "subscription_type": "Basic"}}
JSON
cat >"$tmp_dir/bin/dropbox-cli" <<'STUB'
#!/bin/bash

printf 'Up to date\n'
STUB
chmod +x "$tmp_dir/bin/dropbox-cli"

# dropboxd answers a command, sends `done`, and keeps the socket open, so a
# reader that waits for EOF hangs until its timeout instead of stopping at done.
cat >"$tmp_dir/fake-daemon.py" <<'PY'
import os, socket, sys, time

socket_path, reply_path, linger = sys.argv[1], sys.argv[2], float(sys.argv[3])
reply = open(reply_path, "rb").read()
server = socket.socket(socket.AF_UNIX)
try:
  os.unlink(socket_path)
except FileNotFoundError:
  pass
server.bind(socket_path)
server.listen(1)
connection, _ = server.accept()
with connection:
  received = b""
  while not received.endswith(b"done\n"):
    chunk = connection.recv(4096)
    if not chunk:
      break
    received += chunk
  connection.sendall(reply)
  time.sleep(linger)
server.close()
PY

daemon_pid=""
start_daemon() {
  "$python_bin" "$tmp_dir/fake-daemon.py" "$tmp_dir/home/.dropbox/command_socket" "$1" "${2:-10}" \
    >"$tmp_dir/daemon.log" 2>&1 &
  daemon_pid=$!
  for _ in {1..300}; do
    [[ -S $tmp_dir/home/.dropbox/command_socket ]] && return 0
    sleep 0.01
  done
  fail "the fake daemon did not come up"
}

stop_daemon() {
  if [[ -n $daemon_pid ]]; then
    kill "$daemon_pid" 2>/dev/null || true
    wait "$daemon_pid" 2>/dev/null || true
    daemon_pid=""
  fi
  rm -f "$tmp_dir/home/.dropbox/command_socket"
}

# A failed assertion exits the file wherever it happens, including between
# start_daemon and stop_daemon, so the exit trap stops the fake daemon itself
# rather than leaving it blocked in accept() with the scratch dir gone.
cleanup() {
  stop_daemon
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

# Reply to the next helper run with the given command socket lines.
reply_daemon() {
  printf '%s\n' "$@" >"$tmp_dir/reply"
  start_daemon "$tmp_dir/reply"
}

dropbox_status() {
  HOME=$tmp_dir/home PATH="$tmp_dir/bin:$PATH" "$python_bin" "$ROOT/shell/plugins/panels/dropbox/status.py" 1
}

# The daemon's figures are the account's, not this machine's 1 byte of files.
reply_daemon ok 'quota_json	{"version":1,"used_bytes":6946697491,"limit_bytes":16240345088}' 'done'
bonus_output=$(dropbox_status)
stop_daemon
[[ $(jq -r .usedBytes <<<"$bonus_output") == 6946697491 ]] || fail "the daemon's used bytes stand in for the local scan" "$bonus_output"
[[ $(jq -r .quotaBytes <<<"$bonus_output") == 16240345088 ]] || fail "the daemon's bonus limit beats the Basic plan row" "$bonus_output"
[[ $(jq -r '.usagePercent >= 42.77 and .usagePercent < 42.78' <<<"$bonus_output") == true ]] || fail "usage follows the daemon's figures" "$bonus_output"
pass "dropbox status reports the daemon's quota and usage"

# A reply without quota data falls back to the plan quota without waiting for
# the daemon to close a socket it leaves open.
reply_daemon notok 'No command exists by that name' 'done'
started=$(date +%s%N)
refusal_output=$(dropbox_status)
elapsed_ms=$((( $(date +%s%N) - started) / 1000000))
stop_daemon
[[ $(jq -r .quotaBytes <<<"$refusal_output") == 2000000000 ]] || fail "a refused request falls back to the plan quota" "$refusal_output"
[[ $(jq -r .usedBytes <<<"$refusal_output") == 1 ]] || fail "a refused request falls back to the local scan" "$refusal_output"
((elapsed_ms < 2000)) || fail "a reply without quota data cost ${elapsed_ms}ms; it reads past done instead of stopping there" "$refusal_output"
pass "dropbox status stops reading at done"

# A quota the panel cannot show a plan against is no quota: a payload behind a
# notok status, negative usage, and a zero allowance all fall back.
reply_daemon notok 'quota_json	{"used_bytes":6946697491,"limit_bytes":16240345088}' 'done'
notok_output=$(dropbox_status)
stop_daemon
[[ $(jq -r .quotaBytes <<<"$notok_output") == 2000000000 ]] || fail "a payload behind a notok status is not a quota" "$notok_output"

reply_daemon ok 'quota_json	{"used_bytes":-1,"limit_bytes":16240345088}' 'done'
negative_output=$(dropbox_status)
stop_daemon
[[ $(jq -r .usedBytes <<<"$negative_output") == 1 ]] || fail "negative usage falls back to the local scan" "$negative_output"

reply_daemon ok 'quota_json	{"used_bytes":6946697491,"limit_bytes":0}' 'done'
zero_output=$(dropbox_status)
stop_daemon
[[ $(jq -r .quotaBytes <<<"$zero_output") == 2000000000 ]] || fail "a zero allowance falls back to the plan quota" "$zero_output"
pass "dropbox status rejects a quota it cannot show"
