#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

flag="$test_tmp/home/.local/state/omarchy/toggles/hypr/smooth-fullscreen.lua"
mkdir -p "$(dirname "$flag")" "$test_tmp/runtime"

# Speaks to the host as a browser does: each message is a length and then JSON.
# With "shell" a stand-in for the shell listens on its socket.
cat >"$test_tmp/browser.py" <<'PY'
import json, os, socket, struct, subprocess, sys

host, shell = sys.argv[1], len(sys.argv) > 2
path = os.environ["XDG_RUNTIME_DIR"] + "/omarchy-smooth-fullscreen.sock"
if shell:
    server = socket.socket(socket.AF_UNIX)
    server.bind(path)
    server.listen(1)
    server.settimeout(5)

process = subprocess.Popen([host], stdin=subprocess.PIPE, stdout=subprocess.PIPE)

def hear():
    size = struct.unpack("=I", process.stdout.read(4))[0]
    return json.loads(process.stdout.read(size))["op"]

print(hear())
if shell:
    desk = server.accept()[0]
    lines = desk.makefile("rb")
    if json.loads(lines.readline()) != {"browser": os.getpid()}:
        print("someone else's")
    message = json.dumps({"op": "enter", "pad": "x" * int(sys.argv[2])}).encode()
    process.stdin.write(struct.pack("=I", len(message)) + message)
    process.stdin.flush()
    line = lines.readline()
    print(json.loads(line)["op"] if line else "ended")
    if line:
        desk.sendall(b'{"op": "covered"}\n')
        print(hear())
process.stdin.close()
process.wait(5)
PY

browser() {
  HOME="$test_tmp/home" XDG_RUNTIME_DIR="$test_tmp/runtime" \
    python3 "$test_tmp/browser.py" "$ROOT/bin/omarchy-chromium-smooth-fullscreen-host" "$@" 2>/dev/null | paste -sd,
  rm -f "$test_tmp/runtime/omarchy-smooth-fullscreen.sock"
}

[[ $(browser) == "off" ]] || fail "the smooth fullscreen host says off until it is toggled on"
touch "$flag"
[[ $(browser) == "on" ]] || fail "the smooth fullscreen host says on, and ends, without a shell to talk to"
[[ $(browser 0) == "on,enter,covered" ]] || fail "the smooth fullscreen host names its browser and passes messages both ways"
[[ $(browser 4000) == "on,ended" ]] || fail "the smooth fullscreen host ends at a message that is too long"
pass "the smooth fullscreen host is off by default and passes messages between browser and shell"

worker="$ROOT/default/chromium/extensions/smooth-fullscreen"
jq -e 'has("content_scripts") | not' "$worker/manifest.json" >/dev/null ||
  fail "the smooth fullscreen extension touches no page until the host says on"
pass "the smooth fullscreen extension touches no page until it is toggled on"
