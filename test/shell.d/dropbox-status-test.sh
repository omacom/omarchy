#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Locate or build omarchy-dropbox-status-core (CI prebuilds it into build/).
rust_core=""
for candidate in \
  "$ROOT/bin/omarchy-dropbox-status-core" \
  "$ROOT/cmd/omarchy-dropbox-status/build/omarchy-dropbox-status-core" \
  "$ROOT/cmd/omarchy-dropbox-status/target/release/omarchy-dropbox-status-core"; do
  if [[ -x $candidate ]]; then
    rust_core="$candidate"
    break
  fi
done

if [[ -z $rust_core ]] && command -v cargo >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-dropbox-status/build"
  (cd "$ROOT/cmd/omarchy-dropbox-status" && cargo build --release --locked --target-dir "$ROOT/cmd/omarchy-dropbox-status/target") >/dev/null 2>&1
  cp -f -- \
    "$ROOT/cmd/omarchy-dropbox-status/target/release/omarchy-dropbox-status-core" \
    "$ROOT/cmd/omarchy-dropbox-status/build/omarchy-dropbox-status-core"
  rust_core="$ROOT/cmd/omarchy-dropbox-status/build/omarchy-dropbox-status-core"
fi

if [[ -z $rust_core || ! -x $rust_core ]]; then
  skip "omarchy-dropbox-status-core not built and cargo unavailable"
  exit 0
fi

test_tmp=$(mktemp -d)
server_pid=""
cleanup() {
  if [[ -n $server_pid ]]; then
    kill "$server_pid" 2>/dev/null || true
    wait "$server_pid" 2>/dev/null || true
  fi
  rm -rf "$test_tmp"
}
trap cleanup EXIT

fake_home="$test_tmp/home"
fake_bin="$test_tmp/bin"
dropbox_dir="$fake_home/Dropbox"
mkdir -p "$fake_home/.dropbox" "$fake_bin" "$dropbox_dir/docs" "$dropbox_dir/.dropbox.cache"

printf 'internal' >"$dropbox_dir/.dropbox"
printf 'staged-bytes' >"$dropbox_dir/.dropbox.cache/temp.bin"
printf 'hello world' >"$dropbox_dir/readme.txt"
printf 'quarterly report' >"$dropbox_dir/docs/report.pdf"
printf 'outside' >"$test_tmp/outside.txt"
ln -s "$test_tmp/outside.txt" "$dropbox_dir/link.txt"
# Distinct mtimes so sort order is deterministic across filesystems.
touch -d '2025-01-01 00:00:00 UTC' "$dropbox_dir/readme.txt"
touch -d '2025-01-02 00:00:00 UTC' "$dropbox_dir/docs/report.pdf"

cat >"$fake_home/.dropbox/info.json" <<JSON
{"personal": {"path": "$dropbox_dir", "subscription_type": "Plus"}}
JSON

# Mock dropbox-cli implementing Dropbox's official ~/.dropbox/command_socket protocol
# so status.py exercises the exact same socket server as omarchy-dropbox-status-core.
cat >"$fake_bin/dropbox-cli" <<'PY'
#!/usr/bin/env python3
import os
import socket
import sys

if len(sys.argv) < 2 or sys.argv[1] != "status":
  sys.exit(1)

sock_path = os.path.join(os.path.expanduser("~"), ".dropbox", "command_socket")
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.settimeout(4.0)
try:
  s.connect(sock_path)
except OSError:
  print("Dropbox isn't running!")
  sys.exit(0)

try:
  s.sendall(b"get_dropbox_status\ndone\n")
  data = b""
  while b"\ndone\n" not in data and not data.startswith(b"done\n"):
    chunk = s.recv(4096)
    if not chunk:
      break
    data += chunk
finally:
  s.close()

lines = [line.rstrip("\r") for line in data.decode("utf-8", "strict").split("\n")]
if not lines or lines[0] != "ok" or "done" not in lines:
  sys.exit(1)

saw_status = False
status_lines = []
for line in lines[1:]:
  if line == "done":
    break
  parts = line.split("\t")
  if parts and parts[0] == "status":
    saw_status = True
    status_lines.extend(parts[1:])

if not saw_status:
  print("Couldn't get status: daemon isn't responding")
elif not status_lines:
  print("Idle")
else:
  print("\n".join(status_lines))
PY
chmod +x "$fake_bin/dropbox-cli"

cat >"$test_tmp/mock_socket.py" <<'PY'
import os
import socket
import sys

sock_path = sys.argv[1]
payload_file = sys.argv[2]
ready_file = sys.argv[3]

if os.path.exists(sock_path):
  os.unlink(sock_path)

with open(payload_file, "rb") as fh:
  payload = fh.read()

srv = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
srv.bind(sock_path)
srv.listen(8)
with open(ready_file, "w") as fh:
  fh.write("READY\n")

for _ in range(4):
  conn, _ = srv.accept()
  try:
    conn.settimeout(2.0)
    conn.recv(256)
    conn.sendall(payload)
  finally:
    conn.close()
srv.close()
PY

start_mock_socket() {
  local payload="$1"
  if [[ -n $server_pid ]]; then
    kill "$server_pid" 2>/dev/null || true
    wait "$server_pid" 2>/dev/null || true
    server_pid=""
  fi
  rm -f "$fake_home/.dropbox/command_socket" "$test_tmp/ready"
  printf '%b' "$payload" >"$test_tmp/payload.bin"
  python3 "$test_tmp/mock_socket.py" "$fake_home/.dropbox/command_socket" "$test_tmp/payload.bin" "$test_tmp/ready" &
  server_pid=$!
  local waited=0
  while [[ ! -f $test_tmp/ready ]] && (( waited < 50 )); do
    sleep 0.1
    waited=$(( waited + 1 ))
  done
  [[ -f $test_tmp/ready ]] || fail "mock Dropbox Unix socket failed to become ready"
}

stop_mock_socket() {
  if [[ -n $server_pid ]]; then
    kill "$server_pid" 2>/dev/null || true
    wait "$server_pid" 2>/dev/null || true
    server_pid=""
  fi
  rm -f "$fake_home/.dropbox/command_socket"
}

assert_parity() {
  local label="$1"
  shift
  local py_out="$test_tmp/py.out"
  local rs_out="$test_tmp/rs.out"
  HOME="$fake_home" PATH="$fake_bin:$PATH" python3 "$ROOT/shell/plugins/panels/dropbox/status.py" "$@" >"$py_out"
  HOME="$fake_home" PATH="$fake_bin:$PATH" "$rust_core" "$@" >"$rs_out"
  if ! cmp -s "$py_out" "$rs_out"; then
    fail "$label: Rust and Python outputs differ" "$(printf 'PYTHON: %s\nRUST:   %s' "$(cat "$py_out")" "$(cat "$rs_out")")"
  fi
  pass "$label"
}

# 1. Idle / Up to date (full scan + status-only)
start_mock_socket 'ok\nstatus\tUp to date\ndone\n'
assert_parity "idle/up-to-date full scan byte-for-byte parity" 25
assert_parity "idle/up-to-date --status-only byte-for-byte parity" 25 --status-only

# 1b. Empty status field -> "Idle" (not "Up to date")
start_mock_socket 'ok\nstatus\ndone\n'
assert_parity "empty status field (Idle) byte-for-byte parity" 25 --status-only
grep -Fq '"statusText": "Idle"' "$test_tmp/rs.out" ||
  fail "empty status field reports Idle" "$(cat "$test_tmp/rs.out")"

# 1c. Missing status field -> daemon-not-responding diagnostic (not "Up to date")
start_mock_socket 'ok\ndone\n'
assert_parity "missing status field (daemon not responding) byte-for-byte parity" 25 --status-only
grep -Fq "Couldn't get status: daemon isn't responding" "$test_tmp/rs.out" ||
  fail "missing status field reports daemon not responding" "$(cat "$test_tmp/rs.out")"

# 2. Syncing (multiline + Unicode bullet + speed/ETA)
start_mock_socket 'ok\nstatus\tSyncing 3 files • 2 mins\tDownloading 3 files (1.2 MB/sec)\ndone\n'
assert_parity "syncing multiline unicode byte-for-byte parity" 25 --status-only

# 3. Paused
start_mock_socket 'ok\nstatus\tSyncing paused\ndone\n'
assert_parity "paused byte-for-byte parity" 25 --status-only

# 4. Malformed response
start_mock_socket 'notok\ncorrupt\ndone\n'
assert_parity "malformed socket response byte-for-byte parity" 25 --status-only

# 5. Not running / missing socket
stop_mock_socket
assert_parity "missing socket (not running) byte-for-byte parity" 25 --status-only

# 6. status.sh wrapper: fast path, kill-switch, and fallback when core absent
wrapper="$ROOT/shell/plugins/panels/dropbox/status.sh"
real_python3=$(command -v python3)
real_readlink=$(command -v readlink)
real_env=$(command -v env)

# Failing python3 shim proves the Rust fast path does NOT invoke status.py.
no_py_bin="$test_tmp/no-py-bin"
mkdir -p "$no_py_bin"
cat >"$no_py_bin/python3" <<'SH'
#!/bin/sh
echo "python3 must not be invoked on the Rust fast path" >&2
exit 99
SH
chmod +x "$no_py_bin/python3"

# Sentinel python3 shim proves the kill switch and missing-core fallback DO invoke status.py.
py_sentinel_bin="$test_tmp/py-sentinel-bin"
mkdir -p "$py_sentinel_bin"
py_marker="$test_tmp/python-invoked"
cat >"$py_sentinel_bin/python3" <<SH
#!/bin/sh
printf '%s\n' "\$*" >>"$py_marker"
exec "$real_python3" "\$@"
SH
chmod +x "$py_sentinel_bin/python3"

start_mock_socket 'ok\nstatus\tUp to date\ndone\n'
HOME="$fake_home" OMARCHY_PATH="$ROOT" OMARCHY_DROPBOX_STATUS_DISABLE_RUST=0 \
  PATH="$no_py_bin:$fake_bin:$PATH" "$wrapper" 25 --status-only >"$test_tmp/wrap-rs.out"
pass "status.sh fast path runs Rust core without invoking python3"

rm -f "$py_marker"
HOME="$fake_home" OMARCHY_PATH="$ROOT" OMARCHY_DROPBOX_STATUS_DISABLE_RUST=1 \
  PATH="$py_sentinel_bin:$fake_bin:$PATH" "$wrapper" 25 --status-only >"$test_tmp/wrap-py.out"
[[ -f $py_marker ]] && grep -Fq "status.py" "$py_marker" ||
  fail "OMARCHY_DROPBOX_STATUS_DISABLE_RUST=1 must invoke status.py"
cmp -s "$test_tmp/wrap-rs.out" "$test_tmp/wrap-py.out" ||
  fail "status.sh fast path matches OMARCHY_DROPBOX_STATUS_DISABLE_RUST=1 fallback"
pass "status.sh OMARCHY_DROPBOX_STATUS_DISABLE_RUST=1 invokes status.py with identical output"

# Verify fallback when no Rust binary exists in OMARCHY_PATH or PATH (isolated PATH excludes system /usr/bin)
empty_root="$test_tmp/empty-root"
isolated_bin="$test_tmp/isolated-bin"
mkdir -p "$empty_root/bin" "$isolated_bin"
ln -s "$py_sentinel_bin/python3" "$isolated_bin/python3"
ln -s "$real_readlink" "$isolated_bin/readlink"
ln -s "$real_env" "$isolated_bin/env"
ln -s "$fake_bin/dropbox-cli" "$isolated_bin/dropbox-cli"
rm -f "$py_marker"
HOME="$fake_home" OMARCHY_PATH="$empty_root" PATH="$isolated_bin" "$wrapper" 25 --status-only >"$test_tmp/wrap-fallback.out"
[[ -f $py_marker ]] && grep -Fq "status.py" "$py_marker" ||
  fail "status.sh missing-core fallback must invoke status.py"
cmp -s "$test_tmp/wrap-rs.out" "$test_tmp/wrap-fallback.out" ||
  fail "status.sh falls back cleanly to status.py when core binary is absent"
pass "status.sh falls back cleanly to status.py when core binary is absent"
