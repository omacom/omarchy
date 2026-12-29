#!/bin/bash
#
# omarchy-sudo-docker is the single answer to "does Docker need sudo", and it
# answers two different questions on purpose. The default asks whether this
# session can reach the socket, which is what decides if a command must elevate.
# --configured asks whether the account is set up for sudoless Docker, which is
# what the menu needs so it offers the toggle that can change state. Between
# enabling sudoless Docker and the reboot that grants the group, those disagree.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

command="$ROOT/bin/omarchy-sudo-docker"

# Stub id so the configured groups are controllable.
mkdir -p "$TMPDIR/bin"
cat >"$TMPDIR/bin/id" <<'STUB'
#!/bin/bash
printf '%s\n' "${STUB_GROUPS:-wheel input}"
STUB
chmod +x "$TMPDIR/bin/id"

# A writable stand-in means the socket is reachable; an unwritable one means it
# is not. Test the file mode rather than a live daemon.
reachable_socket="$TMPDIR/reachable.sock"
blocked_socket="$TMPDIR/blocked.sock"
touch "$reachable_socket" "$blocked_socket"
chmod 600 "$reachable_socket"
chmod 400 "$blocked_socket"

run() { # SOCKET GROUPS [ARGS...]
  local socket=$1 groups=$2
  shift 2
  env PATH="$TMPDIR/bin:$PATH" OMARCHY_DOCKER_SOCKET="$socket" STUB_GROUPS="$groups" USER=tester \
    bash "$command" "$@"
}

# Default mode follows the socket, not the group list.
run "$blocked_socket" "wheel input" || fail "an unreachable socket means Docker needs sudo"
run "$reachable_socket" "wheel input" && fail "a reachable socket means Docker does not need sudo"
pass "default mode answers from the socket this session can reach"

# A socket that isn't there at all still needs elevation (starting it is root work).
run "$TMPDIR/absent.sock" "wheel input docker" || fail "a missing socket means Docker needs sudo"
pass "a missing socket counts as needing sudo"

# --configured follows the account's groups, not the socket.
run "$blocked_socket" "wheel input docker" --configured && fail "a configured docker group means no sudo is needed"
run "$reachable_socket" "wheel input" --configured || fail "no docker group means sudo is needed"
pass "--configured answers from the account's groups"

# The window this split exists for: sudoless Docker has just been enabled, so the
# account carries the group while the running session still cannot use it. The
# menu must offer Remove (--configured says no sudo) while lazydocker and the
# Windows VM must still prompt (default says sudo).
run "$blocked_socket" "wheel input docker" || fail "the session still needs sudo before the reboot"
run "$blocked_socket" "wheel input docker" --configured && fail "the account is already configured for sudoless Docker"
pass "the two modes disagree between enabling sudoless Docker and the reboot"

usage="Usage: omarchy-sudo-docker [--configured]"

assert_usage() { # EXPECTED_STATUS [ARGS...]
  local expected=$1 status=0
  shift
  run "$reachable_socket" "wheel input" "$@" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
  (( status == expected )) || fail "args ($*) exit $expected" "exit $status"
  if (( expected == 0 )); then
    [[ $(<"$TMPDIR/out") == "$usage" && ! -s $TMPDIR/err ]] ||
      fail "args ($*) print usage only to stdout" "stdout=$(<"$TMPDIR/out") stderr=$(<"$TMPDIR/err")"
  else
    [[ ! -s $TMPDIR/out && $(<"$TMPDIR/err") == "$usage" ]] ||
      fail "args ($*) print usage only to stderr" "stdout=$(<"$TMPDIR/out") stderr=$(<"$TMPDIR/err")"
  fi
}

# Help flags print usage on stdout and exit 0.
assert_usage 0 -h
assert_usage 0 --help
pass "-h and --help print usage to stdout and exit 0"

# Unknown, empty, or extra arguments are usage errors, not silent answers.
assert_usage 2 --bogus
assert_usage 2 ""
assert_usage 2 --configured --help
assert_usage 2 --help extra
pass "unknown, empty, and extra arguments are a usage error"
