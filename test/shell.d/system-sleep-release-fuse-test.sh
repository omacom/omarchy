#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

export OMARCHY_FUSE_MOUNTINFO=$tmp/mountinfo OMARCHY_FUSE_CONNECTIONS=$tmp/connections
command=$ROOT/bin/omarchy-system-sleep-release-fuse

# No time passes: each sleep counts as a look, after which tick decides what the drives did.
mkdir -p "$tmp/bin"
cat >"$tmp/bin/sleep" <<'STUB'
#!/bin/bash
look=$(($(<"$OMARCHY_TEST_TMP/looks") + 1))
echo "$look" >"$OMARCHY_TEST_TMP/looks"
source "$OMARCHY_TEST_TMP/tick"
STUB
chmod +x "$tmp/bin/sleep"
export OMARCHY_TEST_TMP=$tmp PATH=$tmp/bin:$PATH

connection() {
  mkdir -p "$tmp/connections/$1"
  echo "$2" >"$tmp/connections/$1/waiting"
  : >"$tmp/connections/$1/abort"
}

aborted() {
  [[ -s $tmp/connections/$1/abort ]]
}

# The tick code runs after each look, with $look counting from 1.
run() {
  echo 0 >"$tmp/looks"
  printf 'tmp=%q\n%s\n' "$tmp" "${1:-}" >"$tmp/tick"
  "$command" >"$tmp/output"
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
run
[[ ! -s $tmp/output && $(<"$tmp/looks") == 0 ]] || fail "idle drives do not hold up sleep" "$(<"$tmp/output")"
for id in 70 71 83 90; do
  ! aborted "$id" || fail "idle drives and other FUSE mounts are left alone" "connection $id was aborted"
done
pass "idle drives and other FUSE mounts are left alone"

connection 70 2
run
aborted 70 || fail "a hung drive is aborted"
! aborted 71 || fail "another user's idle drive is left alone"
! aborted 90 || fail "an rclone mount is left alone"
grep -q "/run/user/1000/gvfs" "$tmp/output" || fail "the abort is logged" "$(<"$tmp/output")"
pass "only the hung drive is aborted"

connection 70 5
run 'echo $((1 + look % 5)) >"$tmp/connections/70/waiting"'
aborted 70 || fail "a copy that is still running is aborted"
pass "a copy that is still running is aborted"

connection 70 1
run '(( look < 8 )) || echo 0 >"$tmp/connections/70/waiting"'
! aborted 70 || fail "a slow drive that answers is left alone"
pass "a slow drive that answers is left alone"

: >"$tmp/mountinfo"
run || fail "a machine without network drives sleeps as before"
pass "a machine without network drives sleeps as before"

for unit in suspend hibernate hybrid-sleep suspend-then-hibernate; do
  grep -qx "ExecStartPre=-/usr/bin/omarchy-system-sleep-release-fuse" \
    "$ROOT/etc/systemd/system/systemd-$unit.service.d/10-omarchy-release-fuse.conf" ||
    fail "every sleep unit runs it before systemd-sleep" "$unit"
done
pass "every sleep unit runs it before systemd-sleep"
