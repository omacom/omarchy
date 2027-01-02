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

# Whether no process matches any more, given the moment a kill takes.
gone() {
  local attempt
  for attempt in {1..100}; do
    pgrep -f "$1" >/dev/null || return 0
    sleep 0.05
  done
  return 1
}

wait_for() {
  local attempt
  for attempt in {1..500}; do
    pgrep -f "$1" >/dev/null && return 0
    sleep 0.02
  done
  return 1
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
# would prove nothing by failing inside. 255 is where a shell holds its script,
# so a caller's descriptor there is the one most easily passed on by mistake.
attempt() {
  local description=$1 result
  shift
  result=$(timeout 10 "$hostile" "$@" 9<"$home/.ssh/id_ed25519" 255<"$home/.ssh/id_ed25519")
  [[ $result == ESCAPED* ]] || fail "control: $description succeeds without the sandbox" "$result"
  result=$("$sandbox" --in "$tmp/in.png" --timeout 10 -- "$hostile" "$@" 9<"$home/.ssh/id_ed25519" 255<"$home/.ssh/id_ed25519")
  [[ $result == blocked* ]] || fail "$description is contained" "$result"
  pass "$description is contained"
}

attempt "reading a canary in the home" "read=$home/.ssh/id_ed25519"
attempt "listing the home" "list=$home"
attempt "reading a descriptor the caller left open" "descriptors=canary-secret"
# Nor one to write to: the wrapper acts on what bwrap reports through one.
[[ $(run python3 -c 'import os; print([fd for fd in range(3, 256) if os.path.exists(f"/proc/self/fd/{fd}")])' 9>/dev/null) == "[]" ]] ||
  fail "the decoder holds no descriptor but its standard three"
OMARCHY_CANARY=canary-secret attempt "reading the caller's environment" "environ=canary-secret"
attempt "reading the names of the caller's keys" "read=/proc/keys"
attempt "writing in the home" "write=$home/planted"
attempt "writing beside the output" "write=$out/planted.jpg"
rm "$out/planted.jpg" # the control's
attempt "connecting to a TCP port" "tcp=$port"
attempt "connecting to a socket in the home" "unix=$home/agent.sock"
attempt "connecting to an abstract socket" "unix=@omarchy-decode-$$"
attempt "opening a socket of another family than UNIX" "family=AF_INET"
attempt "pairing sockets of another family than UNIX" "pair=AF_INET"
run python3 -c 'import socket; socket.socketpair(); socket.socket(socket.AF_UNIX)' || fail "UNIX sockets still work"
attempt "making a user namespace" "userns="
attempt "changing its out-of-memory score" "rewrite=/proc/self/oom_score_adj"

# A crash inside must not start the host's crash handler, which the kernel
# leaves alone at a limit of one byte. A caller held to 0 cannot set that, but
# must still get its files decoded.
[[ $(ulimit -Hc) == 0 || $(run cat /proc/self/limits) =~ "core file size"\ +1\ +1\  ]] || fail "a crash is kept from the host's crash handler"
for call in setrlimit prlimit64; do
  attempt "changing the core limit through $call" "corelimit=$call"
done
(ulimit -c 0 && run true) || fail "a caller that may not dump core can still decode"

# The caller's terminal, which a decoder left in its session could write to and
# type on. Under a terminal of the test's own, as it may be run without one.
on_terminal() {
  python3 -c 'import pty, sys; pty.spawn(sys.argv[1:])' bash -c '"$@" >"$0"' "$tmp/terminal" "$@" </dev/null >/dev/null
  cat "$tmp/terminal"
}
[[ $(on_terminal "$hostile" "write=/dev/tty") == ESCAPED* ]] || fail "control: writing to the terminal succeeds without the sandbox"
result=$(on_terminal "$sandbox" --in "$tmp/in.png" --timeout 10 -- "$hostile" "write=/dev/tty")
[[ $result == blocked* ]] || fail "writing to the caller's terminal is contained" "$result"
pass "writing to the caller's terminal is contained"

for call in add_key request_key keyctl syslog perf_event_open bpf userfaultfd io_uring_setup io_uring_enter io_uring_register \
  ptrace process_vm_readv process_vm_writev; do
  [[ $("$hostile" "refused=$call") == ESCAPED* ]] || fail "control: the kernel takes $call without the sandbox"
  [[ $(run "$hostile" "refused=$call") == blocked* ]] || fail "$call is refused"
done
pass "the keyring, the kernel log, perf, bpf, userfaultfd, io_uring and ptrace are refused"

# Only where the kernel has a 32-bit entry, which would get past a filter that
# went by the system call numbers alone.
if [[ $("$hostile" "compat=") == ESCAPED* ]]; then
  attempt "a system call through the 32-bit entry" "compat="
fi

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

for target in /planted /usr/planted /etc/planted /dev/shm/planted /proc/planted /in/planted '{in}'; do
  result=$(run "$hostile" "write=$target")
  [[ $result == blocked* ]] || fail "the decoder cannot write to $target" "$result"
done
[[ $(<"$tmp/in.png") == "media bytes" ]] || fail "the input is unchanged"
pass "the input and everything but the sandbox's own /tmp and /out are read-only"

# What the decoder is given to write to, it must not be able to read back.
printf 'canary-secret\n' >"$tmp/log"
run "$hostile" "descriptors=canary-secret" >>"$tmp/log" 2>>"$tmp/log"
grep -q '^blocked' "$tmp/log" || fail "the decoder cannot read back a log it writes to" "$(<"$tmp/log")"

# The same for a pipe that still holds what another program wrote to it.
mkfifo "$tmp/pipe"
into_shared_pipe() {
  local both writer reader
  exec {both}<>"$tmp/pipe" {writer}>"$tmp/pipe" {reader}<"$tmp/pipe" {both}>&-
  printf 'canary-secret' >&"$writer"
  (
    exec {reader}<&-
    "$@" "descriptors=canary-secret" >&"$writer"
  )
  exec {writer}>&-
  cat <&"$reader"
}
result=$(into_shared_pipe "$hostile")
[[ $result == ESCAPED* ]] || fail "control: reading a shared pipe succeeds without the sandbox" "$result"
result=$(into_shared_pipe run "$hostile")
[[ $result == canary-secretblocked* ]] || fail "the decoder cannot read a pipe it shares with other writers" "$result"
pass "the decoder cannot read back a log or a pipe it writes to"

# Output. The decoder leaves more behind than the one file it was asked for.
writer='printf decoded >"$1"; mkdir /out/junk; printf extra >/out/junk/extra; chmod 000 /out/junk; exit "${2:-0}"'
"$sandbox" --in "$tmp/in.png" --out "$out/a.jpg" --timeout 10 -- bash -c "$writer" _ '{out}'
[[ $(<"$out/a.jpg") == "decoded" && ! -L $out/a.jpg && $(<"$out/neighbour.jpg") == "keep" ]] || fail "the output is published"
expect_status 3 "a failed decoder's status is passed on" \
  "$sandbox" --in "$tmp/in.png" --out "$out/b.jpg" --timeout 10 -- bash -c "$writer" _ '{out}' 3
expect_status 1 "a link to a host file is not an output" \
  "$sandbox" --in "$tmp/in.png" --out "$out/c.jpg" --timeout 10 -- ln -s "$home/.ssh/id_ed25519" '{out}'
expect_status 1 "a decoder that left an empty file has failed" \
  "$sandbox" --in "$tmp/in.png" --out "$out/d.jpg" --timeout 10 -- bash -c ': >"$1"' _ '{out}'

: >"$out/private.jpg"
chmod 600 "$out/private.jpg"
"$sandbox" --in "$tmp/in.png" --out "$out/private.jpg" --timeout 10 -- bash -c "$writer" _ '{out}'
[[ $(<"$out/private.jpg") == "decoded" && $(stat -c '%a' "$out/private.jpg") == 600 ]] ||
  fail "an output file made beforehand keeps its permissions" "$(stat -c '%a' "$out/private.jpg")"

# A link where the output goes is replaced. It is not written through, and
# what it points at does not lend the output its permissions.
printf 'keep' >"$tmp/victim"
chmod 600 "$tmp/victim"
: >"$tmp/plain"
ln -s "$tmp/victim" "$out/link.jpg"
"$sandbox" --in "$tmp/in.png" --out "$out/link.jpg" --timeout 10 -- bash -c "$writer" _ '{out}'
[[ ! -L $out/link.jpg && $(<"$out/link.jpg") == "decoded" && $(<"$tmp/victim") == "keep" ]] || fail "a link at the output is replaced"
[[ $(stat -c '%a' "$out/link.jpg") == "$(stat -c '%a' "$tmp/plain")" ]] ||
  fail "a link at the output does not lend it permissions" "$(stat -c '%a' "$out/link.jpg")"

# The name the output is first written under, planted as a link to another
# file, and as a pipe that opening would wait on for ever. exec keeps the PID
# that name is made from.
for plant in "ln -s $tmp/victim" mkfifo; do
  expect_status 125 "what is planted where the output is first written is refused" \
    timeout 5 bash -c '$0 "$1.$$.partial"; exec "$2" --in "$3" --out "$1" --timeout 10 -- bash -c "$4" _ "{out}"' "$plant" \
    "$out/e.jpg" "$sandbox" "$tmp/in.png" "$writer"
done
[[ $(<"$tmp/victim") == "keep" ]] || fail "a link planted where the output is first written is not followed"

[[ $(ls -A "$out") == $'a.jpg\nlink.jpg\nneighbour.jpg\nprivate.jpg' ]] || fail "only a successful output is left behind" "$(ls -A "$out")"
pass "only the output of a successful decoder is published"

# A new output is staged privately whatever the caller's umask, while the
# published file gets the mode that umask would have given it.
mkdir "$tmp/private-out"
(umask 022; exec "$sandbox" --in "$tmp/in.png" --out "$tmp/private-out/staged.jpg" --timeout 60 -- \
  bash -c 'printf decoded >"$1"; sleep 60' _ '{out}') &
wrapper=$!
children+=("$wrapper")
partial=""
for attempt in {1..500}; do
  for candidate in "$tmp/private-out/staged.jpg."*.partial; do
    [[ -e $candidate ]] && { partial=$candidate; break; }
  done
  [[ -n $partial ]] && break
  sleep 0.02
done
if [[ -z $partial ]]; then
  kill "$wrapper" 2>/dev/null || true
  wait "$wrapper" 2>/dev/null || true
  fail "a new output is staged under its partial name"
fi
[[ $(stat -c '%a' "$partial") == 600 ]] || {
  kill "$wrapper" 2>/dev/null || true
  wait "$wrapper" 2>/dev/null || true
  fail "a new output is private while it is written" "$(stat -c '%a' "$partial")"
}
kill "$wrapper" 2>/dev/null || true
wait "$wrapper" 2>/dev/null || true
[[ ! -e $partial ]] || fail "a stopped wrapper cleans up its partial output"
(umask 022; "$sandbox" --in "$tmp/in.png" --out "$tmp/private-out/new.jpg" --timeout 10 -- \
  bash -c 'printf decoded >"$1"' _ '{out}')
[[ $(stat -c '%a' "$tmp/private-out/new.jpg") == 644 ]] ||
  fail "a new output gets the mode the caller's umask would give it"
pass "a new output is private while written and keeps the caller's umask mode"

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

# A wrapper that is killed outright can stop nothing. Its sandbox must still
# end at the timeout, which the next check gives it the time for.
"$sandbox" --in "$tmp/in.png" --timeout 5 -- bash -c "trap '' TERM; exec -a decode-killed-$$ sleep 60" >/dev/null 2>&1 &
wrapper=$!
wait_for "^decode-killed-$$ " || fail "the killed wrapper's decoder starts"
kill -KILL "$wrapper"
wait "$wrapper" 2>/dev/null || true

started=$SECONDS
expect_status 124 "a hung decoder times out with 124" \
  "$sandbox" --in "$tmp/in.png" --timeout 1 -- bash -c "trap '' TERM; (trap '' TERM; exec -a decode-orphan-$$ sleep 60) & sleep 60"
# One that stops every process it can signal must not reach what keeps its time.
expect_status 124 "a decoder that stops its process group times out with 124" \
  timeout --preserve-status 5 "$sandbox" --in "$tmp/in.png" --timeout 1 -- bash -c 'kill -STOP 0'
(( SECONDS - started < 10 )) || fail "a decoder ignoring TERM is still stopped"
gone "decode-orphan-$$" || fail "a timed out decoder leaves no process behind"
gone "decode-killed-$$" || fail "the sandbox of a killed wrapper ends at its timeout"
pass "a hung decoder is stopped with everything it started"

# A signal to the wrapper, which would otherwise leave the decoder running on
# until its timeout.
"$sandbox" --in "$tmp/in.png" --out "$out/stopped.jpg" --timeout 20 -- \
  bash -c "trap '' TERM; (exec -a decode-stopped-$$ sleep 20) & wait" &
wrapper=$!
children+=("$wrapper")
wait_for "^decode-stopped-$$ " || fail "the stopped wrapper's decoder starts"
started=$SECONDS
kill "$wrapper"
status=0
wait "$wrapper" 2>/dev/null || status=$?
(( status == 143 && SECONDS - started < 5 )) || fail "a wrapper that is told to stop returns at once" "$status"
gone "decode-stopped-$$" || fail "a stopped wrapper leaves no process behind"
! compgen -G "$out/stopped.jpg*" >/dev/null || fail "a stopped wrapper leaves no file behind"
pass "a wrapper that is told to stop takes the decoder with it"

# Limits
expect_status 1 "memory is limited" run python3 -c 'bytearray(5 << 30)'
grep -q MemoryError "$tmp/stderr" || fail "memory is limited" "$(<"$tmp/stderr")"
"$sandbox" --in "$tmp/in.png" --timeout 60 -- python3 -c 'bytearray(1 << 30)' ||
  fail "a large image's worth of memory is allowed"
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
[[ $(run cat /proc/self/oom_score_adj) == 1000 ]] || fail "the sandbox goes first when memory runs out"
pass "memory, processes and CPU time are limited"

size='import os, sys; fs = os.statvfs(sys.argv[1]); print(fs.f_blocks * fs.f_frsize)'
[[ $(run python3 -c "$size" /tmp) == 268435456 ]] || fail "the sandbox's /tmp is limited"
[[ $("$sandbox" --in "$tmp/in.png" --out "$out/f.jpg" --timeout 10 -- python3 -c "$size" /out 2>/dev/null) == 268435456 ]] ||
  fail "the sandbox's /out is limited"
(( $(run head -c 300000000 /dev/zero | wc -c) == 268435456 )) || fail "what the decoder prints is limited"
pass "what the decoder can write is limited"

# Fail closed. The decoder is a host script that leaves a mark if it ever runs
# outside the sandbox.
mkdir "$tmp/bin"
printf '#!/bin/bash\ntouch "%s"\n' "$tmp/decoded" >"$tmp/bin/decoder"
# This bwrap fails like one that may not make namespaces. Like one killed half
# way through, it also leaves behind what nothing else would stop: a process in
# its process group, and one in a session of its own that it has named as PID 1
# of the sandbox. Neither holds a pipe the wrapper waits on.
cat >"$tmp/bin/bwrap" <<BWRAP
#!/bin/bash
exec >/dev/null 4>&- 5<&-
(exec -a decode-left-$$ sleep 30 2>&1 3>&-) &
setsid bash -c 'exec -a "\$0" sleep 30' decode-left-$$ 2>&1 3>&- &
until [[ \$(ps -o sid= -p \$!) -eq \$! ]]; do sleep 0.01; done
echo "{ \"child-pid\": \$! }" >&3
echo "bwrap: No permissions to create new namespace" >&2
exit 1
BWRAP
chmod +x "$tmp/bin/"*
"$tmp/bin/decoder" && [[ -e $tmp/decoded ]] && rm "$tmp/decoded"
PATH="$tmp/bin:$PATH" expect_status 125 "a sandbox that cannot start reports 125" run decoder
gone "decode-left-$$" || fail "what bwrap leaves behind is stopped"
rm "$tmp/bin/bwrap"
mkdir "$tmp/tools"
for tool in bash timeout realpath head prlimit; do ln -s "$(type -P "$tool")" "$tmp/tools/"; done
PATH="$tmp/bin:$tmp/tools" expect_status 125 "a missing bwrap reports 125" run decoder
[[ ! -e $tmp/decoded ]] || fail "nothing is decoded when the sandbox cannot start"
expect_status 125 "a missing input reports 125" "$sandbox" --in "$tmp/none" --timeout 1 -- true
expect_status 125 "a missing decoder reports 125" run no-such-decoder
expect_status 125 "a missing timeout reports 125" "$sandbox" --in "$tmp/in.png" -- true
pass "nothing is decoded when the sandbox cannot start"
