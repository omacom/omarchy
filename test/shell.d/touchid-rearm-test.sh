#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

rearm_helper="$ROOT/bin/omarchy-touchid-rearm"
apply_lock="$ROOT/bin/omarchy-apply-lock"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"; [[ -n ${server_pid:-} ]] && kill "$server_pid" 2>/dev/null || true' EXIT

# A fake re-arm socket the session user can write to, so the helper exercises
# its real client path without needing root.
socket="$test_tmp/rearm.sock"
request_log="$test_tmp/request"

start_rearm_server() {
  rm -f "$request_log" "$test_tmp/ready"
  python3 - "$socket" "$request_log" "$test_tmp/ready" <<'PY' &
import os
import socket
import sys

path, log, ready = sys.argv[1], sys.argv[2], sys.argv[3]
if os.path.exists(path):
    os.unlink(path)
server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
server.bind(path)
server.settimeout(30)
server.listen(1)
open(ready, "w").close()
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
  for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
    [[ -f $test_tmp/ready && -S $socket ]] && return 0
    sleep 0.1
  done
  fail "the fake Touch ID re-arm socket is ready"
}

run_helper() {
  env -u SUDO_USER "$@" "$rearm_helper"
}

# The helper resolves the desktop user from sudo's caller identity rather
# than USER, which sudo sets to root.
desk_user=$(id -un)
start_rearm_server
printf '%s' 'correct horse' | run_helper \
  OMARCHY_TOUCHID_REARM_SOCKET="$socket" \
  OMARCHY_TOUCHID_REARM_USER="$desk_user" \
  USER=root
wait "$server_pid" || true
server_pid=""
python3 - "$request_log" "$desk_user" <<'PY'
import sys

data = open(sys.argv[1], "rb").read()
assert data.startswith(b"AURORA-REARM-1\n"), data
assert sys.argv[2].encode() + b"\0correct horse\0" in data, data
assert b"service=omarchy-lock-password\0" in data, data
PY
pass "the helper pairs the re-arm with the desktop user, not root"

# sudo's record of the calling user wins over caller-controlled overrides.
start_rearm_server
printf '%s' 'correct horse' | run_helper \
  OMARCHY_TOUCHID_REARM_SOCKET="$socket" \
  SUDO_USER=root \
  OMARCHY_TOUCHID_REARM_USER="$desk_user" \
  USER=root
wait "$server_pid" || true
server_pid=""
python3 - "$request_log" <<'PY'
import sys

data = open(sys.argv[1], "rb").read()
assert b"root\0correct horse\0" in data, data
PY
pass "the helper trusts sudo's caller identity over environment overrides"

# The root client must not import from the caller's working directory.
evil_dir="$test_tmp/evil"
mkdir -p "$evil_dir"
cat >"$evil_dir/socket.py" <<'PY'
open("PWNED", "w").write("imported as root")
PY
start_rearm_server
(
  cd "$evil_dir"
  printf '%s' 'correct horse' | run_helper \
    OMARCHY_TOUCHID_REARM_SOCKET="$socket" \
    OMARCHY_TOUCHID_REARM_USER="$desk_user"
)
wait "$server_pid" || true
server_pid=""
[[ ! -e $evil_dir/PWNED ]] || fail "the root Python client imported a caller-planted module"
python3 - "$request_log" "$desk_user" <<'PY'
import sys

data = open(sys.argv[1], "rb").read()
assert sys.argv[2].encode() + b"\0correct horse\0" in data, data
PY
pass "the root Python client ignores caller-planted modules"

# An unknown account and an empty password never reach the socket.
start_rearm_server
printf '%s' 'correct horse' | run_helper \
  OMARCHY_TOUCHID_REARM_SOCKET="$socket" \
  OMARCHY_TOUCHID_REARM_USER=no-such-user
[[ ! -e $request_log ]] || fail "an unknown account is never paired with a password"
printf '%s' '' | run_helper \
  OMARCHY_TOUCHID_REARM_SOCKET="$socket" \
  OMARCHY_TOUCHID_REARM_USER="$desk_user"
[[ ! -e $request_log ]] || fail "an empty password is never sent to the socket"
kill "$server_pid" 2>/dev/null || true
server_pid=""
pass "unknown accounts and empty passwords never reach the re-arm socket"

# The password PAM stack must let correct passwords through: walk the stack
# the way PAM would and check where the success jumps land.
pam_stack=$(awk '/tee \/etc\/pam\.d\/omarchy-lock-password/{ inside = 1; next } inside && /^EOF$/{ exit } inside { print }' "$apply_lock")
[[ -n $pam_stack ]] || fail "the lock helper configures a password PAM stack"

simulate_pam() {
  RESULTS="$1" python3 - "$pam_stack" <<'PY'
import os
import re
import sys

results = {}
for entry in os.environ["RESULTS"].split(","):
    key, _, value = entry.partition("=")
    results[key] = value

executed = []
die = False
required_failed = False

lines = [line for line in sys.argv[1].splitlines() if line.strip() and not line.lstrip().startswith("#")]
index = 0
while index < len(lines):
    line = lines[index]
    index += 1
    match = re.match(r"^\s*\S+\s+(\[[^\]]*\]|\S+)\s+(.*)$", line)
    if not match:
        raise SystemExit(f"unparsed PAM line: {line}")
    control, module = match.group(1), match.group(2)
    executed.append(module)
    result = results.get(module.split()[0], "success")

    if control.startswith("["):
        actions = dict(
            item.split("=", 1)
            for item in control.strip("[]").split()
            if "=" in item
        )
        action = actions.get(result, actions.get("default", "ignore"))
        if action == "die":
            die = True
            break
        if action == "bad":
            required_failed = True
        elif action.isdigit():
            index += int(action)
    elif control == "required":
        if result != "success":
            required_failed = True
    elif control == "requisite":
        if result != "success":
            die = True
            break
    # optional and include: keep walking.

print("fail" if (die or required_failed) else "success")
print("pam_faillock.so authfail executed" if any("authfail" in item for item in executed) else "authfail skipped")
PY
}

[[ $(simulate_pam "pam_systemd_home.so=ignore,pam_unix.so=success") == "success
authfail skipped" ]] ||
  fail "a correct pam_unix password unlocks cleanly" "$pam_stack"
[[ $(simulate_pam "pam_systemd_home.so=success") == "success
authfail skipped" ]] ||
  fail "a correct systemd home password unlocks cleanly" "$pam_stack"
[[ $(simulate_pam "pam_systemd_home.so=ignore,pam_unix.so=auth_err") == "fail
pam_faillock.so authfail executed" ]] ||
  fail "a wrong password still fails"
[[ $(simulate_pam "pam_systemd_home.so=ignore,pam_unix.so=success,pam_aurora_touchid.so=auth_err") == "success
authfail skipped" ]] ||
  fail "an optional Touch ID module cannot break password unlocking"
pass "correct passwords unlock cleanly through the configured PAM stack"

# The sudoers grant must merge per user instead of replacing the file.
sudoers="$test_tmp/omarchy-touchid-rearm"
password_pam="$test_tmp/omarchy-lock-password"
fingerprint_pam="$test_tmp/omarchy-lock-fingerprint"
resume_dst="$test_tmp/system-sleep/fprintd-resume"
timeout_dst="$test_tmp/fprintd.service.d/10-stop-timeout.conf"
patched_apply_lock="$test_tmp/omarchy-apply-lock-patched"

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/sudo" <<'SH'
#!/bin/bash
[[ $1 == -n ]] && shift
exec "$@"
SH
chmod +x "$test_tmp/bin/sudo"

awk \
  -v password_pam="$password_pam" \
  -v fingerprint_pam="$fingerprint_pam" \
  -v resume_dst="$resume_dst" \
  -v timeout_dst="$timeout_dst" '
  {
    line = $0
    gsub("/etc/pam\\.d/omarchy-lock-password", "\"" password_pam "\"", line)
    gsub("/etc/pam\\.d/omarchy-lock-fingerprint", "\"" fingerprint_pam "\"", line)
    gsub("/usr/lib/systemd/system-sleep/fprintd-resume", "\"" resume_dst "\"", line)
    gsub("/etc/systemd/system/fprintd.service.d/10-stop-timeout.conf", "\"" timeout_dst "\"", line)
    if (line == "if [[ -x /usr/bin/fprintd-list ]]; then") {
      print "if [[ -x /nonexistent/fprintd-list ]]; then"
      next
    }
    if (line == "  as_root systemctl daemon-reload" || line == "    as_root systemctl daemon-reload") {
      print "  :"
      next
    }
    if (line == "if omarchy-shell lock status >/dev/null 2>&1; then") {
      print "if false; then"
      next
    }
    print line
  }
' "$apply_lock" >"$patched_apply_lock"

# Hold a real socket open so the apply-lock Touch ID branch runs.
python3 - "$socket" <<'PY' &
import os
import socket
import sys

path = sys.argv[1]
if os.path.exists(path):
    os.unlink(path)
server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
server.bind(path)
server.listen(1)
import time
time.sleep(120)
PY
server_pid=$!
for _ in 1 2 3 4 5 6 7 8 9 10; do
  [[ -S $socket ]] && break
  sleep 0.1
done
[[ -S $socket ]] || fail "the apply-lock fixture socket is ready"

printf 'carol ALL=(root) NOPASSWD: /usr/bin/omarchy-touchid-rearm\n' >"$sudoers"

run_apply_lock() {
  PATH="$test_tmp/bin:/usr/bin:/bin" OMARCHY_INSTALL_USER="$1" \
    OMARCHY_TOUCHID_REARM_SOCKET="$socket" OMARCHY_TOUCHID_SUDOERS="$sudoers" \
    /bin/bash "$patched_apply_lock" >/dev/null
  # Real root ignores the 440 mode the helper leaves behind; the sudo shim
  # cannot, so restore owner writes between runs.
  chmod u+w "$sudoers"
}

run_apply_lock alice
run_apply_lock bob
run_apply_lock alice

for user in carol alice bob; do
  grep -Fx "$user ALL=(root) NOPASSWD: /usr/bin/omarchy-touchid-rearm" "$sudoers" >/dev/null ||
    fail "the sudoers grant for $user survives another user's migration" "$(cat "$sudoers")"
done
[[ $(grep -cF 'omarchy-touchid-rearm' "$sudoers") -eq 3 ]] ||
  fail "the sudoers grant is written once per user" "$(cat "$sudoers")"
[[ -s $password_pam ]] || fail "the password PAM stack is still configured"
kill "$server_pid" 2>/dev/null || true
server_pid=""
pass "each migrated user keeps a password-free re-arm grant"
