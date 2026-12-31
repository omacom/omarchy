#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# First, verify non-root self-elevation preserves flags (--migrate --stop-containers)
# when re-execing under sudo, before entering the map-root-user namespace.
if [[ -z ${APPLY_DOCKER_SANDBOX:-} && $EUID -ne 0 ]]; then
  elev_tmp=$(mktemp -d)
  mkdir -p "$elev_tmp/bin"
  cat >"$elev_tmp/bin/findmnt" <<'SH'
#!/bin/bash
if [[ $* == *"-t btrfs -o SOURCE --mountpoint /"* ]]; then
  echo '/dev/mapper/root[/@]'
  exit 0
fi
if [[ $* == *"-n -o SOURCE --target"* ]]; then
  echo '/dev/mapper/root[/@]'
  exit 0
fi
exit 1
SH
  cat >"$elev_tmp/bin/sudo" <<SH
#!/bin/bash
if [[ \$1 == "-n" && \$2 == "true" ]]; then exit 0; fi
printf '%s\n' "\$*" >"$elev_tmp/sudo-args"
exit 0
SH
  cat >"$elev_tmp/bin/awk" <<'SH'
#!/bin/bash
if [[ ${@: -1} == "/etc/fstab" ]]; then
  /usr/bin/awk "${@:1:$#-1}" "$ELEV_FSTAB"
  exit $?
fi
exec /usr/bin/awk "$@"
SH
  chmod +x "$elev_tmp"/bin/*
  echo 'UUID=abc / btrfs rw,noatime,subvol=/@ 0 0' >"$elev_tmp/fstab"
  ELEV_FSTAB="$elev_tmp/fstab" PATH="$elev_tmp/bin:$PATH" \
    "$ROOT/bin/omarchy-apply-docker" --migrate --stop-containers >/dev/null
  grep -qF -- "--migrate --stop-containers" "$elev_tmp/sudo-args" || {
    out=$(cat "$elev_tmp/sudo-args" 2>/dev/null || true)
    rm -rf "$elev_tmp"
    fail "non-root elevation must forward original flags to sudo" "$out"
  }
  rm -rf "$elev_tmp"
  pass "non-root self-elevation forwards --migrate and --stop-containers to sudo"
fi

if [[ -z ${APPLY_DOCKER_SANDBOX:-} ]]; then
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    APPLY_DOCKER_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping docker subvolume isolation tests"
  exit 0
fi

test_tmp=$(mktemp -d)
cleanup_test() {
  /usr/bin/umount -l /var/lib/docker 2>/dev/null || true
  /usr/bin/umount -l /var/lib/containerd 2>/dev/null || true
  /usr/bin/umount -l /run/omarchy-apply-docker 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup_test EXIT
mkdir -p "$test_tmp"/{bin,etc/systemd/system,var/lib,top/@/var/lib}
[[ ! -d /etc/alternatives ]] || cp -rP /etc/alternatives "$test_tmp/etc/"
touch "$test_tmp/etc/fstab"

cat >"$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
if [[ $* == *"-t btrfs -o SOURCE --mountpoint /"* ]]; then
  [[ ! -e $TEST_TMP/non-btrfs-live ]] || exit 1
  echo '/dev/mapper/root[/@]'
  exit 0
fi
if [[ $* == *"-n -o SOURCE --target"* ]]; then
  if [[ -e $TEST_TMP/var-separate-mount ]]; then
    echo '/dev/sdb1[/@var]'
  else
    echo '/dev/mapper/root[/@]'
  fi
  exit 0
fi
if [[ $* == *"-Rn -o TARGET,OPTIONS"* ]]; then
  echo '/ rw,noatime'
  [[ ! -e $TEST_TMP/extra-mounts ]] || cat "$TEST_TMP/extra-mounts"
  exit 0
fi
if [[ $* == *"--mountpoint /var/lib/docker"* ]]; then
  [[ -e $TEST_TMP/docker-mounted ]] && { echo '/var/lib/docker'; exit 0; }
  exit 1
fi
if [[ $* == *"--mountpoint /var/lib/containerd"* ]]; then
  [[ -e $TEST_TMP/containerd-mounted ]] && { echo '/var/lib/containerd'; exit 0; }
  exit 1
fi
exit 1
SH

cat >"$test_tmp/bin/mount" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_TMP/mounts.log"
if [[ $* == "-t btrfs -o subvolid=5 /dev/mapper/root /run/omarchy-apply-docker" ]]; then
  mkdir -p /run/omarchy-apply-docker
  /usr/bin/mount --bind "$TEST_TMP/top" /run/omarchy-apply-docker
  exit 0
fi
if [[ -e $TEST_TMP/fail-mount-docker && $* == *"/var/lib/docker"* ]]; then
  exit 32
fi
if [[ $* == *"/var/lib/containerd"* ]]; then
  /usr/bin/mount --bind "$TEST_TMP/top/@containerd" /var/lib/containerd
  : >"$TEST_TMP/containerd-mounted"
  exit 0
fi
if [[ $* == *"/var/lib/docker"* ]]; then
  /usr/bin/mount --bind "$TEST_TMP/top/@docker" /var/lib/docker
  : >"$TEST_TMP/docker-mounted"
  exit 0
fi
exit 1
SH

cat >"$test_tmp/bin/umount" <<'SH'
#!/bin/bash
if [[ $1 == "-l" ]]; then shift; fi
case "$1" in
  /var/lib/docker)
    rm -f "$TEST_TMP/docker-mounted"
    /usr/bin/umount -l "$1" 2>/dev/null || true
    ;;
  /var/lib/containerd)
    rm -f "$TEST_TMP/containerd-mounted"
    /usr/bin/umount -l "$1" 2>/dev/null || true
    ;;
  /run/omarchy-apply-docker)
    /usr/bin/umount -l "$1" 2>/dev/null || true
    ;;
esac
exit 0
SH

cat >"$test_tmp/bin/btrfs" <<'SH'
#!/bin/bash
case "$1 $2" in
  "subvolume show") [[ -e ${@: -1}/.subvol ]] ;;
  "subvolume delete") rm -rf "${@: -1}" ;;
  "subvolume list")
    [[ ! -e $TEST_TMP/nested-subvols ]] || cat "$TEST_TMP/nested-subvols"
    exit 0
    ;;
  "subvolume create") mkdir -p "${@: -1}" && : >"${@: -1}/.subvol" ;;
  *)
    if [[ $1 == "-q" && $2 == "subvolume" && $3 == "create" ]]; then
      mkdir -p "${@: -1}" && : >"${@: -1}/.subvol"
    else
      exit 1
    fi
    ;;
esac
SH

cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_TMP/systemctl.log"
if [[ $1 == "show" ]]; then
  unit="${@: -1}"
  if [[ -e $TEST_TMP/active-$unit ]]; then
    echo "active"
  else
    echo "inactive"
  fi
  exit 0
fi
if [[ $1 == "stop" ]]; then
  shift
  for unit in "$@"; do
    rm -f "$TEST_TMP/active-$unit"
  done
  exit 0
fi
exit 0
SH

cat >"$test_tmp/bin/pgrep" <<'SH'
#!/bin/bash
[[ -e $TEST_TMP/live-shim ]]
SH

cat >"$test_tmp/bin/docker" <<'SH'
#!/bin/bash
if [[ $1 == "ps" && $2 == "-q" ]]; then
  [[ ! -e $TEST_TMP/running-container ]] || echo "abc123def456"
  exit 0
fi
exit 0
SH

chmod +x "$test_tmp"/bin/*
/usr/bin/mount --bind "$test_tmp/etc" /etc
/usr/bin/mount --bind "$test_tmp/top/@/var/lib" /var/lib
/usr/bin/mount -t tmpfs tmpfs /run

apply() {
  TEST_TMP=$test_tmp PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-apply-docker" "$@"
}

reset_state() {
  /usr/bin/umount -l /var/lib/docker 2>/dev/null || true
  /usr/bin/umount -l /var/lib/containerd 2>/dev/null || true
  /usr/bin/umount -l /run/omarchy-apply-docker 2>/dev/null || true
  rm -rf "$test_tmp/top/@containerd" "$test_tmp/top/@docker" "$test_tmp/top"/.omarchy-docker.* \
    "$test_tmp/top/@/var/lib"/* "$test_tmp"/active-* \
    "$test_tmp/mounts.log" "$test_tmp/systemctl.log" \
    "$test_tmp/docker-mounted" "$test_tmp/containerd-mounted" \
    "$test_tmp/non-btrfs-live" "$test_tmp/var-separate-mount" \
    "$test_tmp/extra-mounts" "$test_tmp/nested-subvols" \
    "$test_tmp/running-container" "$test_tmp/live-shim" "$test_tmp/fail-mount-docker"
}

unchanged() {
  local desc=$1
  shift
  local before out status=0
  before=$(</etc/fstab)
  out=$(apply "$@") || status=$?
  (( status == 0 )) && [[ -z $out && $(</etc/fstab) == "$before" ]] ||
    fail "$desc" "exit=$status out=$out fstab=$(</etc/fstab)"
  pass "$desc"
}

root_line='UUID=abc / btrfs rw,noatime,subvolid=256,compress=zstd:1,x-systemd.growfs,subvol=/@ 0 0'

# Guard checks: non-btrfs, snapshot overlay, ancestor mount, already customized, unrelated subvolumes.
echo 'UUID=abc / ext4 rw 0 1' >/etc/fstab
unchanged "non-btrfs root is left alone"

echo "$root_line" >/etc/fstab
: >"$test_tmp/non-btrfs-live"
unchanged "non-btrfs live root (snapshot overlay) is left alone"
rm "$test_tmp/non-btrfs-live"

: >"$test_tmp/var-separate-mount"
unchanged "targets under a separate /var or /var/lib mount are left alone"
rm "$test_tmp/var-separate-mount"

printf '%s\nUUID=abc /var/lib/containerd btrfs subvol=/@containerd 0 0\nUUID=abc /var/lib/docker btrfs subvol=/@docker 0 0\n' "$root_line" >/etc/fstab
unchanged "already isolated fstab entries are left alone"

echo "$root_line" >/etc/fstab
mkdir -p "$test_tmp/top/@docker"
touch "$test_tmp/top/@docker/.subvol"
unchanged "an unrelated untagged @docker subvolume stops isolation of both targets"
[[ ! -e $test_tmp/top/@containerd ]] || fail "unrelated @docker must not create @containerd either"
pass "unrelated @docker leaves @containerd untouched too"
reset_state

# Fresh install (empty/missing dirs): creates both tagged subvolumes and fstab entries in order.
echo "$root_line" >/etc/fstab
out=$(apply) || fail "fresh install isolates containerd and docker"
[[ -n $out ]] || fail "fresh install reports subvolumes created"
[[ $(getfattr --only-values -n user.omarchy.containerd "$test_tmp/top/@containerd" 2>/dev/null) == "1" ]] ||
  fail "@containerd carries ownership tag"
[[ $(getfattr --only-values -n user.omarchy.docker "$test_tmp/top/@docker" 2>/dev/null) == "1" ]] ||
  fail "@docker carries ownership tag"
[[ $(stat -c %a "$test_tmp/top/@containerd") == 700 && $(stat -c %a "$test_tmp/top/@docker") == 710 ]] ||
  fail "fresh subvolumes keep expected directory modes"
fstab_tail=$(tail -n2 /etc/fstab)
expected_tail=$'UUID=abc\t/var/lib/containerd\tbtrfs\trw,noatime,compress=zstd:1,subvol=/@containerd\t0\t0\nUUID=abc\t/var/lib/docker\tbtrfs\trw,noatime,compress=zstd:1,subvol=/@docker\t0\t0'
[[ $fstab_tail == "$expected_tail" ]] || fail "fstab mounts containerd before docker with root options" "$fstab_tail"
pass "fresh install creates tagged @containerd and @docker and updates fstab"
unchanged "second fresh run is a no-op"

# Non-empty dir without --migrate refuses cleanly; --if-empty skips cleanly for upgrades.
reset_state
echo "$root_line" >/etc/fstab
mkdir -p /var/lib/docker/volumes
echo "v1" >/var/lib/docker/volumes/db.txt
if apply 2>/dev/null; then
  fail "fresh mode must refuse non-empty /var/lib/docker without --migrate"
fi
[[ ! -e $test_tmp/top/@docker && $(</etc/fstab) == "$root_line" ]] ||
  fail "refused fresh run leaves filesystem untouched"
pass "fresh mode refuses non-empty data without --migrate"
unchanged "--if-empty skips non-empty directories quietly for upgrades" --if-empty

# Nested btrfs subvolumes under /var/lib/docker skip cleanly (exit 0) without bricking updates.
echo "ID 500 gen 10 top level 256 path @/var/lib/docker/btrfs/subvolumes/abc" >"$test_tmp/nested-subvols"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 0 )) && [[ $(</etc/fstab) == "$root_line" && ! -e $test_tmp/top/@docker ]] ||
  fail "nested btrfs subvolumes skip cleanly with exit 0" "exit=$status"
rm -f "$test_tmp/nested-subvols"
pass "--migrate skips cleanly when nested btrfs subvolumes exist"

# --migrate returns exit 2 while containers are running unless --stop-containers is set.
: >"$test_tmp/active-docker.service"
: >"$test_tmp/running-container"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "migrate exits 2 when containers are running without --stop-containers" "exit=$status"
[[ $(</etc/fstab) == "$root_line" && ! -e $test_tmp/top/@docker ]] ||
  fail "skipped migrate leaves system untouched"
pass "--migrate exits 2 while containers are running"

# --migrate catches overlay mounts in /run/containerd referencing /var/lib/containerd/ and restores services.
rm -f "$test_tmp/running-container"
echo "/run/containerd/io.containerd.runtime.v2.task/moby/abc/rootfs rw,lowerdir=/var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/1/fs" >"$test_tmp/extra-mounts"
if apply --migrate 2>/dev/null; then
  fail "migrate must abort when external overlay mounts reference /var/lib/containerd/"
fi
grep -qx 'start docker.service' "$test_tmp/systemctl.log" ||
  fail "aborted migrate restarts previously active services" "$(cat "$test_tmp/systemctl.log")"
rm -f "$test_tmp/extra-mounts" "$test_tmp/systemctl.log"
pass "--migrate refuses external overlay mounts referencing containerd and restores services"

# --migrate rolls back mounted subvolumes AND removes newly published subvolumes so retry succeeds cleanly.
mkdir -p /var/lib/containerd/io.containerd.content
echo "blob-v1" >/var/lib/containerd/io.containerd.content/layer
: >"$test_tmp/fail-mount-docker"
if apply --migrate 2>/dev/null; then
  fail "migrate must fail when mounting @docker fails"
fi
[[ $(cat /var/lib/docker/volumes/db.txt) == "v1" &&
  $(cat /var/lib/containerd/io.containerd.content/layer) == "blob-v1" &&
  ! -e $test_tmp/containerd-mounted &&
  ! -e $test_tmp/top/@containerd &&
  ! -e $test_tmp/top/@docker &&
  $(</etc/fstab) == "$root_line" ]] ||
  fail "failed mount rolls back mountpoints and deletes unpublished/published subvolumes for retry"
rm -f "$test_tmp/fail-mount-docker"
out=$(apply --migrate) || fail "retrying --migrate after a rolled-back failure succeeds"
[[ $(cat /var/lib/docker/volumes/db.txt) == "v1" &&
  $(cat /var/lib/containerd/io.containerd.content/layer) == "blob-v1" &&
  -e $test_tmp/containerd-mounted && -e $test_tmp/docker-mounted ]] ||
  fail "retry after rollback mounts both subvolumes with preserved data"
pass "--migrate rollback cleans up published subvolumes so retrying succeeds"

# Full --migrate succeeds, preserves data/modes, clears shadowed @ copies, reloads systemd, and restarts only active services.
reset_state
echo "$root_line" >/etc/fstab
install -d -m 700 /var/lib/containerd/content
install -d -m 710 /var/lib/docker/volumes
echo "img-layer" >/var/lib/containerd/content/sha256
echo "db-data" >/var/lib/docker/volumes/pg
: >"$test_tmp/active-containerd.service"
: >"$test_tmp/active-docker.socket"
: >"$test_tmp/active-docker.service"
: >"$test_tmp/running-container"

out=$(apply --migrate --stop-containers) || fail "--migrate --stop-containers succeeds"
[[ -n $out ]] || fail "migrate prints summary"
[[ $(cat /var/lib/containerd/content/sha256) == "img-layer" &&
  $(cat /var/lib/docker/volumes/pg) == "db-data" &&
  -e $test_tmp/containerd-mounted && -e $test_tmp/docker-mounted ]] ||
  fail "migrated data is live on both mounted subvolumes"
[[ -z $(ls -A "$test_tmp/top/@/var/lib/docker" 2>/dev/null) &&
  -z $(ls -A "$test_tmp/top/@/var/lib/containerd" 2>/dev/null) ]] ||
  fail "shadowed pre-migration contents on @ are cleared after commit"
grep -qx 'daemon-reload' "$test_tmp/systemctl.log" ||
  fail "migrate runs systemctl daemon-reload after updating fstab" "$(cat "$test_tmp/systemctl.log")"
grep -qx 'start containerd.service' "$test_tmp/systemctl.log" &&
  grep -qx 'start docker.socket' "$test_tmp/systemctl.log" &&
  grep -qx 'start docker.service' "$test_tmp/systemctl.log" ||
  fail "migrate restarts services that were active" "$(cat "$test_tmp/systemctl.log")"
pass "--migrate copies data, mounts live, clears shadowed @ files, reloads systemd, and restores services"
unchanged "second --migrate run is a no-op" --migrate

# Partial isolation: when /var/lib/docker is already in fstab, only /var/lib/containerd is migrated.
reset_state
printf '%s\nUUID=abc\t/var/lib/docker\tbtrfs\trw,subvol=/@docker\t0\t0\n' "$root_line" >/etc/fstab
install -d -m 700 /var/lib/containerd/store
echo "c-only" >/var/lib/containerd/store/blob
out=$(apply --migrate) || fail "partial migrate handles remaining @containerd"
[[ $(cat /var/lib/containerd/store/blob) == "c-only" &&
  -e $test_tmp/containerd-mounted && ! -e $test_tmp/docker-mounted &&
  $(grep -c '/var/lib/docker' /etc/fstab) == 1 &&
  $(grep -c '/var/lib/containerd' /etc/fstab) == 1 ]] ||
  fail "partial migrate isolates only the missing target" "$(cat /etc/fstab)"
pass "partial migration isolates @containerd when @docker is already configured"
