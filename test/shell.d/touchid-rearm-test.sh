#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"; [[ -n ${server_pid:-} ]] && kill "$server_pid" 2>/dev/null || true' EXIT

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/sudo" <<'SH'
#!/bin/bash
[[ $1 == -n ]] && shift
exec "$@"
SH
chmod +x "$test_tmp/bin/sudo"
export PATH="$test_tmp/bin:$PATH"

socket="$test_tmp/rearm.sock"
log="$test_tmp/request"
python3 - "$socket" "$log" <<'PY' &
import os, socket, sys
path, log = sys.argv[1], sys.argv[2]
if os.path.exists(path):
    os.unlink(path)
server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
server.bind(path)
server.listen(1)
conn, _ = server.accept()
data = b""
while True:
    chunk = conn.recv(1024)
    if not chunk:
        break
    data += chunk
open(log, "wb").write(data)
conn.sendall(b"ok rearmed\n")
conn.close()
server.close()
PY
server_pid=$!

for _ in 1 2 3 4 5 6 7 8 9 10; do
  [[ -S $socket ]] && break
  sleep 0.1
done
[[ -S $socket ]] || fail "the fake Touch ID re-arm socket is ready"

# Exercise the socket protocol as root would, without requiring a real sudo.
helper="$test_tmp/omarchy-touchid-rearm"
sed 's/if (( EUID != 0 )); then/if (( 0 )); then/' "$ROOT/bin/omarchy-touchid-rearm" >"$helper"
chmod +x "$helper"
printf '%s' 'correct horse' | OMARCHY_TOUCHID_REARM_SOCKET="$socket" OMARCHY_TOUCHID_REARM_USER=omarchy \
  "$helper"
wait "$server_pid" || true

python3 - "$log" <<'PY'
import sys
data = open(sys.argv[1], "rb").read()
assert data.startswith(b"AURORA-REARM-1\n"), data
assert b"omarchy\0correct horse\0" in data, data
assert b"service=omarchy-lock-password\0" in data, data
PY
pass "the lock-screen helper sends the accepted password to the Touch ID re-arm socket"

grep -F 'pam_aurora_touchid.so' "$ROOT/bin/omarchy-apply-lock" >/dev/null ||
  fail "lock-screen password PAM includes the Touch ID re-arm module"
grep -F 'rearmTouchId' "$ROOT/shell/plugins/lock/Service.qml" >/dev/null ||
  fail "a successful lock-screen password asks the Touch ID helper to re-arm"
pass "the lock screen re-arms Touch ID after a successful password"
