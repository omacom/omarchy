#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A token from the shell running the tests would reach every launch below;
# the cases that want one set it themselves.
unset XDG_ACTIVATION_TOKEN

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

# Flags in the system flags file, which a test can't swap out, may send every
# launch to the launcher instead.
if [[ -e /etc/chromium-flags.conf ]]; then
  skip "browser handoff needs no /etc/chromium-flags.conf"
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
python3 - "$socket" "$received" <<'PY' &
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

(cd "$test_tmp" && XDG_ACTIVATION_TOKEN=token-from-click "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" "https://example.test/c") ||
  fail "the running browser acknowledges a handoff with an activation token"

expected=$(printf 'START\0%s\0browser\0--xdg-activation-token=token-from-click\0https://example.test/c' "$test_tmp" | od -c)
[[ $(od -c <"$received") == "$expected" ]] ||
  fail "the handoff passes the activation token the way a browser process does" "$(od -c <"$received")"
pass "the handoff passes the activation token to the running browser"

if [[ -e /etc/microsoft-edge-stable-flags.conf ]]; then
  skip "Edge handoff needs no /etc/microsoft-edge-stable-flags.conf"
else
  mkdir -p "$XDG_CONFIG_HOME/microsoft-edge"
  ln -s "$socket" "$XDG_CONFIG_HOME/microsoft-edge/SingletonSocket"
  # The packaged path is what selects Edge's profile, so stand in for it where
  # Edge isn't installed.
  (
    type() {
      if [[ ${1:-} == "-P" && ${2:-} == "microsoft-edge-stable" ]]; then
        echo /usr/bin/microsoft-edge-stable
      else
        builtin type "$@"
      fi
    }
    export -f type
    cd "$test_tmp" && "$ROOT/bin/omarchy-cmd-browser-handoff" microsoft-edge-stable --app=https://example.test/d --ignore-certificate-errors
  ) || fail "the running Edge acknowledges a handed off command line"

  [[ $(tr '\0' '\n' <"$received") =~ ^START$'\n'"$test_tmp"$'\n'[0-9]{17}$'\n'0$'\n'browser$'\n'--app=https://example.test/d$'\n'--ignore-certificate-errors$ ]] ||
    fail "the handoff sends Edge the two fields its own handoff adds after the directory" "$(od -c <"$received")"
  pass "Edge is handed the fields that keep it from dropping two arguments"
fi

! "$ROOT/bin/omarchy-cmd-browser-handoff" "$browser" --user-data-dir=/elsewhere https://example.test ||
  fail "another data directory is left to a browser of its own"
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
