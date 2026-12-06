#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gateway="$tmp/"'gvfs ${HOME} $$'
mkdir -p "$tmp/bin" "$tmp/run/1000" "$tmp/run/1001" "$gateway" "$tmp/failed" "$tmp/logged out"
export GVFS_TEST_LOG="$tmp/calls" XDG_RUNTIME_DIR="$tmp/run/1000"
export PATH="$tmp/bin:$PATH"

# Exercise the shipped hook with a mount table, runtime directory, and command
# stubs so no test unmounts a real filesystem or queues a real sleep timer.
sed -e "s@/run/omarchy-gvfs-mounts@$tmp/state@" -e "s@/proc/mounts@$tmp/mounts@" \
  -e "s@/run/user/@$tmp/run/@" -e "s@/usr/lib/gvfsd-fuse@$tmp/bin/gvfsd-fuse@" \
  "$ROOT/default/systemd/system-sleep/unmount-fuse" >"$tmp/hook"
chmod +x "$tmp/hook"
cat >"$tmp/mounts" <<MOUNTS
gvfsd-fuse ${gateway// /\\040} fuse.gvfsd-fuse rw,user_id=1000,group_id=1000 0 0
gvfsd-fuse $tmp/failed fuse.gvfsd-fuse rw,user_id=1000,group_id=1000 0 0
gvfsd-fuse $tmp/logged\040out fuse.gvfsd-fuse rw,user_id=1001,group_id=1001 0 0
rclone $tmp/remote fuse.rclone rw,user_id=1000,group_id=1000 0 0
MOUNTS

python3 - "$tmp/run/1000/bus" <<'PY'
import socket
import sys
with socket.socket(socket.AF_UNIX) as sock:
    sock.bind(sys.argv[1])
PY

for command in fusermount3 fusermount systemd-run systemctl gvfsd-fuse findmnt; do
  ln -s record "$tmp/bin/$command"
done
cat >"$tmp/bin/record" <<'SH'
#!/bin/bash
# Record the operation and its target, independent of command spelling.
case ${0##*/} in
fusermount3 | fusermount)
  printf 'detach\t%s\n' "${!#}"
  [[ ${!#} != */failed ]]
  ;;
systemd-run)
  kind=run
  uid=
  while (($# > 3)); do
    case $1 in
    --on-active | --on-active=*) kind=timer ;;
    --uid=*) uid=${1#*=} ;;
    --uid) uid=$2; shift ;;
    esac
    shift
  done
  printf '%s\t%s\t%s\t%s\t%s\n' "$kind" "$uid" "$@"
  ;;
findmnt) [[ ${TEST_ALREADY_MOUNTED:-0} == 1 ]] ;;
systemctl)
  case " $* " in
  *" is-active "*)
    [[ " $* " == *" gvfs-daemon.service "* && ${TEST_DAEMON_RUNNING:-1} == 1 ]]
    ;;
  *restart*) printf 'restart\n' ;;
  esac
  ;;
gvfsd-fuse) printf 'mount\t%s\n' "${!#}" ;;
esac >>"$GVFS_TEST_LOG"
SH
chmod +x "$tmp/bin/record"

"$tmp/hook" pre suspend
grep -Fxq -- $'detach\t'"$gateway" "$GVFS_TEST_LOG" || fail "the GVfs gateway is detached" "$(cat "$GVFS_TEST_LOG")"
! grep -Fxq -- $'detach\t'"$tmp/remote" "$GVFS_TEST_LOG" || fail "the unrelated FUSE filesystem stays mounted" "$(cat "$GVFS_TEST_LOG")"
: >"$GVFS_TEST_LOG"

"$tmp/hook" post suspend
"$tmp/hook" post suspend
expected_timer=$'timer\t1000\t'"$tmp/hook"$'\trestore\t'"$gateway"
[[ $(<"$GVFS_TEST_LOG") == "$expected_timer" ]] ||
  fail "only the detached gateway of the active user is scheduled once" "$(cat "$GVFS_TEST_LOG")"
pass "only successfully detached GVfs gateways with a live user bus are restored"

: >"$GVFS_TEST_LOG"
"$tmp/hook" restore "$gateway"
grep -Fxq -- $'mount\t'"$gateway" "$GVFS_TEST_LOG" || fail "the gateway is mounted directly" "$(cat "$GVFS_TEST_LOG")"
! grep -Fxq restart "$GVFS_TEST_LOG" || fail "restoring the gateway keeps GVfs running" "$(cat "$GVFS_TEST_LOG")"
pass "restoring the gateway does not restart gvfs-daemon"

: >"$GVFS_TEST_LOG"
TEST_ALREADY_MOUNTED=1 "$tmp/hook" restore "$gateway"
TEST_DAEMON_RUNNING=0 "$tmp/hook" restore "$gateway"
! grep -q $'^mount\t' "$GVFS_TEST_LOG" || fail "a duplicate timer or stopped daemon never starts a gateway" "$(cat "$GVFS_TEST_LOG")"
pass "the restore skips a mounted gateway or a stopped daemon"
