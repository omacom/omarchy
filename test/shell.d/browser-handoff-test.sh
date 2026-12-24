#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3
require_command socat

# The handoff only stands in for the packaged browser itself.
if [[ $(type -P chromium) == "/usr/bin/chromium" ]]; then
  browser=chromium
  profile=chromium
  flags_name=chromium-flags.conf
elif [[ $(type -P google-chrome-stable) == "/usr/bin/google-chrome-stable" ]]; then
  browser=google-chrome-stable
  profile=google-chrome
  flags_name=chrome-flags.conf
else
  skip "browser handoff needs /usr/bin/chromium or /usr/bin/google-chrome-stable"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export XDG_CONFIG_HOME="$test_tmp/config"
socket="$XDG_CONFIG_HOME/$profile/SingletonSocket"
received="$test_tmp/received"
mkdir -p "${socket%/*}"
flags_file="$XDG_CONFIG_HOME/$flags_name"
cp "$ROOT/config/$flags_name" "$flags_file"
echo "# A comment of the user's" >>"$flags_file"

# A running browser's side of the singleton socket: take each command line and
# acknowledge it, as Chromium does.
python3 - "$socket" "$received" >/dev/null 2>&1 <<'PY' &
import socket, sys
server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
server.bind(sys.argv[1])
server.listen(1)
while True:
    connection, _ = server.accept()
    message = b""
    while chunk := connection.recv(4096):
        message += chunk
    open(sys.argv[2], "wb").write(message)
    connection.sendall(b"ACK")
    connection.close()
PY
server=$!
trap 'kill "$server" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT

for _ in $(seq 100); do
  [[ -S $socket ]] && break
  sleep 0.02
done

(cd "$test_tmp" && "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --app="https://example.test/a b") ||
  fail "the running browser acknowledges a handed off command line"

expected=$(printf 'START\0%s\0browser\0--app=https://example.test/a b' "$test_tmp" | od -c)
[[ $(od -c <"$received") == "$expected" ]] ||
  fail "the handoff sends the working directory and arguments as Chromium's singleton expects" "$(od -c <"$received")"
pass "a command line is handed to the running browser over its singleton socket"

# Process-wide startup flags in the flags file are already active on the running
# browser and must not disable the singleton handoff.
cp "$ROOT/config/$flags_name" "$flags_file"
printf '%s\n' \
  '--enable-gpu-rasterization' \
  '--enable-zero-copy' \
  '--enable-wayland-ime' \
  '--disable-features=UseChromeOSDirectVideoDecoder' >>"$flags_file"
(cd "$test_tmp" && "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" https://example.test) ||
  fail "process-wide GPU/Wayland flags still use the singleton handoff"
pass "process-wide startup flags in the flags file keep the singleton handoff working"

! "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --user-data-dir=/elsewhere https://example.test ||
  fail "another data directory without a running socket is left to a browser of its own"

custom_dir="$test_tmp/custom-webapp-data"
custom_socket="$custom_dir/SingletonSocket"
custom_received="$test_tmp/custom-received"
mkdir -p "$custom_dir"
python3 - "$custom_socket" "$custom_received" >/dev/null 2>&1 <<'PY' &
import socket, sys
server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
server.bind(sys.argv[1])
server.listen(1)
connection, _ = server.accept()
message = b""
while chunk := connection.recv(4096):
    message += chunk
open(sys.argv[2], "wb").write(message)
connection.sendall(b"ACK")
connection.close()
PY
custom_server=$!
trap 'kill "$server" "$custom_server" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT

for _ in $(seq 100); do
  [[ -S $custom_socket ]] && break
  sleep 0.02
done

(cd "$test_tmp" && "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --user-data-dir="$custom_dir" --profile-directory=work --app="https://example.test/") ||
  fail "a running browser in a custom --user-data-dir acknowledges handoff"
expected_custom=$(printf 'START\0%s\0browser\0--user-data-dir=%s\0--profile-directory=work\0--app=https://example.test/' "$test_tmp" "$custom_dir" | od -c)
[[ $(od -c <"$custom_received") == "$expected_custom" ]] ||
  fail "custom --user-data-dir handoff forwards all arguments" "$(od -c <"$custom_received")"
wait "$custom_server" 2>/dev/null || true

# Space-separated --user-data-dir and `--` terminator / comma rejection.
comma_dir="$test_tmp/a,b"
mkdir -p "$comma_dir"
python3 -c 'import socket, sys; s = socket.socket(socket.AF_UNIX); s.bind(sys.argv[1]); s.close()' "$comma_dir/SingletonSocket"
(cd "$test_tmp" && "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --app="https://example.test/" -- --user-data-dir=/elsewhere) ||
  fail "handoff ignores --user-data-dir after --"
mkdir -p "$test_tmp/socat-stub"
printf '#!/bin/bash\ntouch "%s/socat-called"\nexit 0\n' "$test_tmp" >"$test_tmp/socat-stub/socat"
chmod +x "$test_tmp/socat-stub/socat"
! PATH="$test_tmp/socat-stub:$PATH" "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --user-data-dir="$comma_dir" --app="https://example.test/" ||
  fail "handoff rejects commas in --user-data-dir before passing to socat"
[[ ! -e $test_tmp/socat-called ]] ||
  fail "handoff rejected comma --user-data-dir without invoking socat"
! "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --user-data-dir= --app="https://example.test/" ||
  fail "handoff rejects empty --user-data-dir="
! "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --user-data-dir ||
  fail "handoff rejects bare --user-data-dir without a value"
pass "a running browser in a custom --user-data-dir receives handoff over its own singleton socket"
mkdir -p "$test_tmp/wrapper"
printf '#!/bin/bash\nexec /usr/bin/%s --profile-directory=Work "$@"\n' "$browser" >"$test_tmp/wrapper/$browser"
chmod +x "$test_tmp/wrapper/$browser"
! PATH="$test_tmp/wrapper:$PATH" "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" https://example.test ||
  fail "a wrapper standing in for the browser is left to run"
! CHROME_USER_DATA_DIR=/elsewhere "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" https://example.test ||
  fail "a data directory from the environment is left to a browser of its own"

# The handoff forwards no flags file, so any flag beyond process-wide startup
# flags, which may be meant for each launch, needs the launcher.
for flag in '--new-window' '--enable-features=A --profile-directory="Profile 1"'; do
  cp "$ROOT/config/$flags_name" "$flags_file"
  echo "$flag" >>"$flags_file"
  ! "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" https://example.test ||
    fail "a flags file with $flag is left to the launcher"
done

# The browser is gone but its socket file is left, as after a crash.
kill "$server"
wait "$server" 2>/dev/null || true
! "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --app=https://example.test ||
  fail "a socket no browser answers on fails the handoff"
! "$ROOT/bin/omarchy-cmd-browser-handoff" firefox https://example.test ||
  fail "a browser without a singleton socket fails the handoff"
pass "the handoff fails when no Chromium-based browser answers, so the caller launches one"
