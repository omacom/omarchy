#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command bwrap
require_command python3

sandbox="$ROOT/bin/omarchy-decode-sandbox"
hostile="$SHELL_TEST_DIR/fixtures/hostile-decoder.py"
tmp=$(mktemp -d)
children=()
trap 'kill "${children[@]}" 2>/dev/null || true; rm -rf "$tmp"' EXIT

home="$tmp/home"
out="$tmp/out"
mkdir -p "$home/.ssh" "$out"
printf 'canary-secret' >"$home/.ssh/id_ed25519"
printf 'media bytes' >"$tmp/in.png"
printf 'keep' >"$out/neighbour.jpg"

run() {
  "$sandbox" --in "$tmp/in.png" --timeout 10 -- "$@"
}

expect_status() {
  local expected=$1 description=$2 status=0
  shift 2
  "$@" >"$tmp/stdout" 2>"$tmp/stderr" || status=$?
  (( status == expected )) || fail "$description" "expected $expected, got $status: $(<"$tmp/stderr")"
}

# Listeners the decoder tries to reach: TCP, a socket file, an abstract socket.
python3 - "$home/agent.sock" "@omarchy-decode-$$" "$tmp/port" <<'PY' &
import os, socket, sys, time
tcp = socket.create_server(("127.0.0.1", 0))
path = socket.socket(socket.AF_UNIX); path.bind(sys.argv[1]); path.listen()
abstract = socket.socket(socket.AF_UNIX); abstract.bind("\0" + sys.argv[2][1:]); abstract.listen()
with open(sys.argv[3] + ".tmp", "w") as f:
  f.write(str(tcp.getsockname()[1]))
os.rename(sys.argv[3] + ".tmp", sys.argv[3])
time.sleep(120)
PY
children+=("$!")
for attempt in {1..250}; do [[ -f $tmp/port ]] && break; sleep 0.02; done
port=$(<"$tmp/port")

# Each attempt runs without the sandbox first. One that cannot succeed there
# would prove nothing by failing inside.
attempt() {
  local description=$1 result
  shift
  result=$(timeout 10 "$hostile" "$@" 9<"$home/.ssh/id_ed25519")
  [[ $result == ESCAPED* ]] || fail "control: $description succeeds without the sandbox" "$result"
  result=$(run "$hostile" "$@" 9<"$home/.ssh/id_ed25519")
  [[ $result == blocked* ]] || fail "$description is contained" "$result"
  pass "$description is contained"
}

attempt "reading a canary in the home" "read=$home/.ssh/id_ed25519"
attempt "listing the home" "list=$home"
attempt "reading a descriptor the caller left open" "descriptors=canary-secret"
OMARCHY_CANARY=canary-secret attempt "reading the caller's environment" "environ=canary-secret"
attempt "writing in the home" "write=$home/planted"
attempt "writing beside the output" "write=$out/planted.jpg"
rm "$out/planted.jpg" # the control's
attempt "connecting to a TCP port" "tcp=$port"
attempt "connecting to a socket in the home" "unix=$home/agent.sock"
attempt "connecting to an abstract socket" "unix=@omarchy-decode-$$"

# The sandbox has a /tmp of its own, so this write succeeds there and must not
# show up on the host.
planted=$(mktemp -u /tmp/omarchy-decode-planted-XXXXXX)
run "$hostile" "write=$planted" >/dev/null
[[ ! -e $planted ]] || fail "writing in /tmp stays inside the sandbox"
pass "writing in /tmp stays inside the sandbox"

sleep 120 &
victim=$!
children+=("$victim")
result=$(run "$hostile" "kill=$victim")
[[ $result == blocked* ]] && kill -0 "$victim" || fail "signalling a host process is contained" "$result"
result=$("$hostile" "kill=$victim")
[[ $result == ESCAPED* ]] || fail "control: signalling a host process succeeds without the sandbox" "$result"
pass "signalling a host process is contained"

for target in /planted /usr/planted /etc/planted /dev/shm/planted '{in}'; do
  result=$(run "$hostile" "write=$target")
  [[ $result == blocked* ]] || fail "the decoder cannot write to $target" "$result"
done
[[ $(<"$tmp/in.png") == "media bytes" ]] || fail "the input is unchanged"
pass "the input and everything but /tmp and the output directory are read-only"

printf 'canary-secret\n' >"$tmp/log"
run "$hostile" "descriptors=canary-secret" >>"$tmp/log" 2>>"$tmp/log"
grep -q '^blocked' "$tmp/log" || fail "the decoder cannot read back a log it writes to" "$(<"$tmp/log")"
pass "the decoder cannot read back a log it writes to"

# Output
writer='printf decoded >"$1"; printf extra >/out/extra; exit "${2:-0}"'
"$sandbox" --in "$tmp/in.png" --out "$out/a.jpg" --timeout 10 -- bash -c "$writer" _ '{out}'
[[ $(<"$out/a.jpg") == "decoded" && $(<"$out/neighbour.jpg") == "keep" ]] || fail "the output is published"
expect_status 3 "a failed decoder's status is passed on" \
  "$sandbox" --in "$tmp/in.png" --out "$out/b.jpg" --timeout 10 -- bash -c "$writer" _ '{out}' 3
expect_status 1 "a symlink is refused as output" \
  "$sandbox" --in "$tmp/in.png" --out "$out/c.jpg" --timeout 10 -- ln -s "$home/.ssh/id_ed25519" '{out}'
[[ $(ls -A "$out") == $'a.jpg\nneighbour.jpg' ]] || fail "only a successful regular output is left behind" "$(ls -A "$out")"
pass "only a successful, regular output file is published"

odd="$tmp/a [0] %d {out}"$'\n'"é.PNG"
printf 'odd' >"$odd"
[[ $("$sandbox" --in "$odd" --timeout 10 -- FOO='a b' bash -c 'printf "%s %s %s" "$1" "$(<"$1")" "$FOO"' _ '{in}') == "/in/media.PNG odd a b" ]] ||
  fail "an odd file name reaches the decoder as a plain path"
pass "an odd file name reaches the decoder as a plain path"

# Exit codes
for code in 0 1 42 124 137; do
  expect_status "$code" "exit code $code passes through" run bash -c "exit $code"
done
expect_status 137 "a killed decoder reports 137" run bash -c 'kill -9 $$'
pass "exit codes pass through"

started=$SECONDS
expect_status 124 "a hung decoder times out with 124" \
  "$sandbox" --in "$tmp/in.png" --timeout 1 -- bash -c "trap '' TERM; (trap '' TERM; exec -a decode-orphan-$$ sleep 60) & sleep 60"
(( SECONDS - started < 5 )) || fail "a decoder ignoring TERM is still stopped"
sleep 0.2
! pgrep -f "decode-orphan-$$" >/dev/null || fail "a timed out decoder leaves no process behind"
pass "a hung decoder is stopped with everything it started"

# Limits
expect_status 1 "memory is limited" run python3 -c 'bytearray(5 << 30)'
grep -q MemoryError "$tmp/stderr" || fail "memory is limited" "$(<"$tmp/stderr")"
run python3 -c 'bytearray(1 << 30)' || fail "a large image's worth of memory is allowed"
expect_status 0 "processes are limited" run python3 -c '
import os, sys, time
try:
  for i in range(400):
    if os.fork() == 0:
      time.sleep(30); os._exit(0)
except BlockingIOError:
  sys.exit(0)
sys.exit(1)'
[[ $(run bash -c 'ulimit -t') == 40 ]] || fail "CPU time is limited"
pass "memory, processes and CPU time are limited"

# Fail closed. The decoder is a host script that leaves a mark if it ever runs
# outside the sandbox.
mkdir "$tmp/bin"
printf '#!/bin/bash\ntouch "%s"\n' "$tmp/decoded" >"$tmp/bin/decoder"
printf '#!/bin/bash\necho "bwrap: No permissions to create new namespace" >&2\nexit 1\n' >"$tmp/bin/bwrap"
chmod +x "$tmp/bin/"*
"$tmp/bin/decoder" && [[ -e $tmp/decoded ]] && rm "$tmp/decoded"
PATH="$tmp/bin:$PATH" expect_status 125 "a sandbox that cannot start reports 125" run decoder
rm "$tmp/bin/bwrap"
mkdir "$tmp/tools"
for tool in bash timeout realpath cat; do ln -s "$(type -P "$tool")" "$tmp/tools/"; done
PATH="$tmp/bin:$tmp/tools" expect_status 125 "a missing bwrap reports 125" run decoder
[[ ! -e $tmp/decoded ]] || fail "nothing is decoded when the sandbox cannot start"
expect_status 125 "a missing input reports 125" "$sandbox" --in "$tmp/none" --timeout 1 -- true
expect_status 125 "a missing decoder reports 125" run no-such-decoder
expect_status 125 "a missing timeout reports 125" "$sandbox" --in "$tmp/in.png" -- true
pass "nothing is decoded when the sandbox cannot start"
