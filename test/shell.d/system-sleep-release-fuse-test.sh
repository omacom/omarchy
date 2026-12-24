#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

export OMARCHY_FUSE_MOUNTINFO=$tmp/mountinfo OMARCHY_FUSE_CONNECTIONS=$tmp/connections OMARCHY_FUSE_INTERVAL=0.02
command=$ROOT/bin/omarchy-system-sleep-release-fuse

connection() {
  mkdir -p "$tmp/connections/$1"
  echo "$2" >"$tmp/connections/$1/waiting"
  : >"$tmp/connections/$1/abort"
}

aborted() {
  [[ -s $tmp/connections/$1/abort ]]
}

cat >"$tmp/mountinfo" <<'MOUNTS'
25 1 0:23 / / rw,relatime shared:1 - btrfs /dev/mapper/root rw
70 60 0:70 / /run/user/1000/gvfs rw,nosuid,nodev,relatime shared:400 - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=1000,group_id=1000
71 60 0:71 / /run/user/1001/gvfs rw,nosuid,nodev,relatime - fuse.gvfsd-fuse gvfsd-fuse rw,user_id=1001,group_id=1001
83 60 0:83 / /run/user/1000/doc rw,nosuid,nodev,relatime shared:500 - fuse.portal portal rw,user_id=1000,group_id=1000
90 25 0:90 / /home/user/remote rw,nosuid,nodev,relatime shared:510 - fuse.rclone remote: rw,user_id=1000,group_id=1000
MOUNTS

connection 70 0
connection 71 0
connection 83 3
connection 90 3
"$command" >"$tmp/output"
[[ ! -s $tmp/output ]] || fail "idle drives are left alone" "$(<"$tmp/output")"
for id in 70 71 83 90; do
  ! aborted "$id" || fail "idle drives and other FUSE mounts are left alone" "connection $id was aborted"
done
pass "idle drives and other FUSE mounts are left alone"

connection 70 2
"$command" >"$tmp/output"
aborted 70 || fail "a hung drive is aborted"
! aborted 71 || fail "another user's idle drive is left alone"
! aborted 90 || fail "an rclone mount is left alone"
grep -q "/run/user/1000/gvfs" "$tmp/output" || fail "the abort is logged" "$(<"$tmp/output")"
pass "only the hung drive is aborted"

connection 70 1
(
  sleep 0.08
  echo 0 >"$tmp/connections/70/waiting"
) &
"$command" >"$tmp/output"
wait
! aborted 70 || fail "a slow drive that answers is left alone"
pass "a slow drive that answers is left alone"

: >"$tmp/mountinfo"
"$command" || fail "a machine without network drives sleeps as before"
pass "a machine without network drives sleeps as before"

for unit in suspend hibernate hybrid-sleep suspend-then-hibernate; do
  grep -qx "ExecStartPre=-/usr/bin/omarchy-system-sleep-release-fuse" \
    "$ROOT/etc/systemd/system/systemd-$unit.service.d/10-omarchy-release-fuse.conf" ||
    fail "every sleep unit runs it before systemd-sleep" "$unit"
done
pass "every sleep unit runs it before systemd-sleep"
