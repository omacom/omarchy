#!/bin/bash
#
# The --after-login path of omarchy-realtime-repair, which the Hyprland
# autostart runs: with linger, PipeWire can start before the user session and
# miss its one chance to ask rtkit for realtime, so a login retries the audio
# units when the server is not realtime yet. The path never prompts, never
# installs packages, never repairs other users, and does nothing when there
# is nothing to retry. Anything it cannot inspect is a failure.
#
# Only the system boundary is stubbed: id, loginctl, the package helper,
# systemctl and ps, plus sudo and pacman as tripwires. The ps stub models
# threads: $state/pipewire holds one scheduling class per line, the main
# thread first; ps -L lists every thread, and without -L only the main one.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

stub_bin="$test_dir/bin"
state="$test_dir/state"
calls="$test_dir/calls"
runtime_dir="$test_dir/runtime"
mkdir -p "$stub_bin" "$state" "$runtime_dir" "$test_dir/proc"
touch "$calls"

# The session bus the login path looks for; a login without one does nothing.
python3 -c 'import socket, sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' "$runtime_dir/bus"

cat >"$stub_bin/id" <<'STUB'
#!/bin/bash
case $* in
  -u) echo 1000 ;;
  -un) echo omarchy-test ;;
  *) exit 2 ;;
esac
STUB
cat >"$stub_bin/loginctl" <<'STUB'
#!/bin/bash
[[ $* == "show-user 1000 --property=Linger --value" ]] || exit 2
[[ -z ${LOGINCTL_FAILS:-} ]] || exit 1
echo "${LINGER:-no}"
STUB
cat >"$stub_bin/omarchy-pkg-missing" <<'STUB'
#!/bin/bash
[[ $* == "rtkit" ]] || exit 2
[[ ! -e $STATE/rtkit ]]
STUB
cat >"$stub_bin/systemctl" <<'STUB'
#!/bin/bash
case $* in
  "--user show -p MainPID --value pipewire.service")
    [[ -z ${MAINPID_FAILS:-} ]] || exit 1
    if [[ -e $STATE/pipewire ]]; then echo 500; else echo 0; fi ;;
  "--user try-restart pipewire.service pipewire-pulse.service wireplumber.service")
    echo "restart audio" >>"$CALLS"
    # A restarted server asks rtkit again: its audio worker goes realtime
    # while the main thread stays at normal priority.
    printf 'TS\nRR\n' >"$STATE/pipewire" ;;
  *) exit 2 ;;
esac
STUB
# ps lists the main thread's class alone; -L lists every thread's.
cat >"$stub_bin/ps" <<'STUB'
#!/bin/bash
all=false
pid=
while (( $# )); do
  case $1 in
    -L) all=true ;;
    -p) shift; pid=${1:-} ;;
  esac
  shift
done
[[ $pid == "500" && -e $STATE/pipewire ]] || exit 2
if [[ $all == "true" ]]; then
  cat "$STATE/pipewire"
else
  head -n 1 "$STATE/pipewire"
fi
STUB
# The login path never elevates or installs; both are tripwires.
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
echo "sudo $*" >>"$CALLS"
exit 1
STUB
cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
echo "pacman $*" >>"$CALLS"
exit 1
STUB
chmod +x "$stub_bin"/*

run_repair() {
  XDG_RUNTIME_DIR=${run_runtime_dir:-$runtime_dir} DBUS_SESSION_BUS_ADDRESS='' \
    OMARCHY_PROC_ROOT=$test_dir/proc \
    OMARCHY_REALTIME_REPAIR_PENDING=$state/pending \
    OMARCHY_REALTIME_REPAIR_LOCK=$state/lock \
    STATE=$state CALLS=$calls \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-realtime-repair" --after-login >"$test_dir/out" 2>&1
}

# Without linger nothing starts PipeWire early, so there is nothing to retry.
touch "$state/rtkit"
printf 'TS\n' >"$state/pipewire"
run_repair || fail "a login without linger succeeds" "$(cat "$test_dir/out")"
[[ ! -s $calls ]] || fail "a login without linger does not restart audio" "$(cat "$calls")"
pass "a login without linger does nothing"

# With linger the server can have missed realtime; a server that is not
# realtime yet gets its audio units restarted, and nothing else happens.
LINGER=yes run_repair || fail "a lingering login succeeds" "$(cat "$test_dir/out")"
[[ $(<"$calls") == "restart audio" ]] ||
  fail "a lingering login restarts only the audio units" "$(cat "$calls")"
pass "a lingering login retries a server that is not realtime"

# The restarted server's audio worker is realtime while its main thread is
# not; only ps -L sees the worker, so a second login leaves the server alone.
: >"$calls"
LINGER=yes run_repair || fail "a second lingering login succeeds" "$(cat "$test_dir/out")"
[[ ! -s $calls ]] || fail "an already realtime server is left alone" "$(cat "$calls")"
pass "a login leaves a server whose audio worker is realtime alone"

# A login never installs rtkit; the next omarchy update does that. The server
# is not realtime, so only the missing rtkit keeps this login from restarting
# it; without that check the restart would happen and fail this test.
rm -f "$state/rtkit"
printf 'TS\n' >"$state/pipewire"
: >"$calls"
LINGER=yes run_repair || fail "a login without rtkit succeeds" "$(cat "$test_dir/out")"
[[ ! -s $calls && ! -e $state/rtkit ]] ||
  fail "a login without rtkit installs nothing and restarts nothing" "$(cat "$calls")"
pass "a login without rtkit does nothing"

# Nor does it finish a repair the update left pending; the server is again not
# realtime, so only the pending marker keeps this login from restarting it.
touch "$state/rtkit"
touch "$state/pending"
printf 'TS\n' >"$state/pipewire"
: >"$calls"
LINGER=yes run_repair || fail "a login with a pending repair succeeds" "$(cat "$test_dir/out")"
[[ ! -s $calls ]] || fail "a login with a pending repair does nothing" "$(cat "$calls")"
rm -f "$state/pending"
pass "a login with a pending repair does nothing"

# No session bus means no session to repair; the server is not realtime, so
# only the missing bus keeps this login from restarting it.
printf 'TS\n' >"$state/pipewire"
: >"$calls"
LINGER=yes run_runtime_dir="$test_dir/no-session" run_repair ||
  fail "a login without a session bus succeeds" "$(cat "$test_dir/out")"
[[ ! -s $calls ]] || fail "a login without a session bus does nothing" "$(cat "$calls")"
pass "a login without a session bus does nothing"

# What cannot be inspected is a failure, never "nothing to do".
if LINGER=yes LOGINCTL_FAILS=1 run_repair; then
  fail "a login that cannot read linger fails"
fi
pass "a login that cannot read linger fails"
