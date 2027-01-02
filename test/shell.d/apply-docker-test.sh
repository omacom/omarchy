#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Verify non-root self-elevation pins PACKAGED_PATH, rejects absent/untrusted
# packaged targets, and never elevates a user-writable checkout via sudo "$0".
if [[ -z ${APPLY_DOCKER_SANDBOX:-} && $EUID -ne 0 &&
  ! -L /var/lib/containerd && ! -L /var/lib/docker &&
  ! -e /etc/systemd/system/var-lib-containerd.mount && ! -e /etc/systemd/system/var-lib-docker.mount ]]; then
  grep -Fxq 'PACKAGED_PATH=/usr/bin/omarchy-apply-docker' "$ROOT/bin/omarchy-apply-docker" ||
    fail "omarchy-apply-docker must pin PACKAGED_PATH=/usr/bin/omarchy-apply-docker"
  (
    elev_tmp=$(mktemp -d)
    trap 'rm -rf "$elev_tmp"' EXIT
    mkdir -p "$elev_tmp/bin" "$elev_tmp/checkout"

    # Build a non-destructive copy whose PACKAGED_PATH, stat, and sudo point to
    # our temporary harness so this runs identically before and after packaging.
    sed -e "s|^PACKAGED_PATH=.*|PACKAGED_PATH=\"$elev_tmp/packaged\"|" \
      -e "s|/usr/bin/stat|$elev_tmp/bin/stat|g" \
      -e "s|/usr/bin/sudo|$elev_tmp/bin/sudo|g" \
      "$ROOT/bin/omarchy-apply-docker" >"$elev_tmp/checkout/omarchy-apply-docker"
    chmod +x "$elev_tmp/checkout/omarchy-apply-docker"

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
    cat >"$elev_tmp/bin/stat" <<SH
#!/bin/bash
if [[ \$1 == "-c" && \$2 == "%i" ]]; then
  echo "9999"
  exit 0
fi
if [[ \$3 == "$elev_tmp/packaged" && \$1 == "-c" && \$2 == "%u" ]]; then
  echo "\${TEST_PACKAGED_UID:-0}"
  exit 0
fi
exec /usr/bin/stat "\$@"
SH
    cat >"$elev_tmp/bin/realpath" <<'SH'
#!/bin/bash
printf '%s\n' "${@: -1}"
SH
    cat >"$elev_tmp/bin/awk" <<'SH'
#!/bin/bash
if [[ ${@: -1} == "/etc/fstab" ]]; then
  /usr/bin/awk "${@:1:$#-1}" "$ELEV_FSTAB"
  exit $?
fi
exec /usr/bin/awk "$@"
SH
    cat >"$elev_tmp/bin/sudo" <<SH
#!/bin/bash
if [[ \$1 == "-n" && \$2 == "true" ]]; then exit 0; fi
printf '%s\n' "\$*" >"$elev_tmp/sudo-args"
exit 0
SH
    chmod +x "$elev_tmp"/bin/*
    echo 'UUID=abc / btrfs rw,noatime,subvol=/@ 0 0' >"$elev_tmp/fstab"

    # 1. Absent packaged copy exits 75 and never invokes sudo.
    st=0
    ELEV_FSTAB="$elev_tmp/fstab" PATH="$elev_tmp/bin:$PATH" \
      "$elev_tmp/checkout/omarchy-apply-docker" --migrate >/dev/null 2>&1 || st=$?
    (( st == 75 )) && [[ ! -e $elev_tmp/sudo-args ]] ||
      fail "missing packaged copy must exit 75 without invoking sudo" "exit=$st"

    # 2. Symlinked or group-writable packaged copy is refused with exit 1.
    ln -s "$elev_tmp/checkout/omarchy-apply-docker" "$elev_tmp/packaged"
    st=0
    ELEV_FSTAB="$elev_tmp/fstab" PATH="$elev_tmp/bin:$PATH" \
      "$elev_tmp/checkout/omarchy-apply-docker" --migrate >/dev/null 2>&1 || st=$?
    (( st == 1 )) && [[ ! -e $elev_tmp/sudo-args ]] ||
      fail "symlinked packaged copy must be refused with exit 1" "exit=$st"
    rm -f "$elev_tmp/packaged"

    cp "$elev_tmp/checkout/omarchy-apply-docker" "$elev_tmp/packaged"
    chmod 775 "$elev_tmp/packaged"
    st=0
    ELEV_FSTAB="$elev_tmp/fstab" PATH="$elev_tmp/bin:$PATH" \
      "$elev_tmp/checkout/omarchy-apply-docker" --migrate >/dev/null 2>&1 || st=$?
    (( st == 1 )) && [[ ! -e $elev_tmp/sudo-args ]] ||
      fail "group-writable packaged copy must be refused with exit 1" "exit=$st"

    # 3. Non-root-owned 0755 packaged copy is refused with exit 1.
    chmod 755 "$elev_tmp/packaged"
    st=0
    TEST_PACKAGED_UID=1000 ELEV_FSTAB="$elev_tmp/fstab" PATH="$elev_tmp/bin:$PATH" \
      "$elev_tmp/checkout/omarchy-apply-docker" --migrate >/dev/null 2>&1 || st=$?
    (( st == 1 )) && [[ ! -e $elev_tmp/sudo-args ]] ||
      fail "non-root-owned 0755 packaged copy must be refused with exit 1" "exit=$st"

    # 4. Trusted root-owned 0755 packaged copy elevates PACKAGED_PATH (never checkout $0).
    ELEV_FSTAB="$elev_tmp/fstab" PATH="$elev_tmp/bin:$PATH" \
      "$elev_tmp/checkout/omarchy-apply-docker" --migrate >/dev/null
    [[ $(cat "$elev_tmp/sudo-args" 2>/dev/null || true) == "$elev_tmp/packaged --migrate" ]] ||
      fail "non-root elevation must invoke PACKAGED_PATH, never the checkout copy" "$(cat "$elev_tmp/sudo-args" 2>/dev/null || true)"
  )
  pass "non-root elevation enforces trusted PACKAGED_PATH and never elevates checkout scripts"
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
  /usr/bin/umount -l /usr/local/bin 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup_test EXIT

# -p in the shebang keeps exported functions and BASH_ENV out; an ordinary Bash
# launch with a decoy -p argument must be refused with exit 126, while direct
# execution via the shebang must suppress BASH_ENV.
printf ': >"%s/bash-env-ran"\n' "$test_tmp" >"$test_tmp/env-inject"
BASH_ENV="$test_tmp/env-inject" "$ROOT/bin/omarchy-apply-docker" --help >/dev/null
[[ ! -e $test_tmp/bash-env-ran ]] ||
  fail "direct execution via #!/bin/bash -p must suppress BASH_ENV"
status=0
/usr/bin/bash "$ROOT/bin/omarchy-apply-docker" -p >/dev/null 2>"$test_tmp/bash-p.err" || status=$?
(( status == 126 )) && grep -Fq "Refusing an unsafe Bash startup." "$test_tmp/bash-p.err" ||
  fail "ordinary Bash launch with decoy -p must exit 126" "exit=$status err=$(cat "$test_tmp/bash-p.err" 2>/dev/null || true)"
pass "omarchy-apply-docker suppresses BASH_ENV and refuses ordinary Bash launches with decoy -p"
mkdir -p "$test_tmp"/{bin,poison,etc/systemd/system,var/lib,top/@/var/lib}
[[ ! -d /etc/alternatives ]] || cp -rP /etc/alternatives "$test_tmp/etc/"
touch "$test_tmp/etc/fstab"

# A poisoned caller PATH must be ignored once running as root.
cat >"$test_tmp/poison/btrfs" <<'SH'
#!/bin/bash
echo "POISONED_PATH_EXECUTED" >&2
exit 99
SH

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
if [[ $* == *"-rn -o TARGET,FSROOT,OPTIONS"* ]]; then
  echo '/ /@ rw,noatime'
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
printf '%s\n' "$*" >>"$TEST_TMP/btrfs.log"
case "$1 $2" in
  "subvolume show") [[ -e ${@: -1}/.subvol ]] ;;
  "subvolume delete") rm -rf "${@: -1}" ;;
  "subvolume list")
    [[ ! -e $TEST_TMP/fail-subvol-list ]] || exit 1
    [[ ! -e $TEST_TMP/nested-subvols ]] || cat "$TEST_TMP/nested-subvols"
    exit 0
    ;;
  "subvolume create") mkdir -p "${@: -1}" && : >"${@: -1}/.subvol" ;;
  "filesystem sync") exit 0 ;;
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
    if [[ -e $TEST_TMP/missing-$unit ]]; then
      echo "Failed to stop $unit: Unit $unit not loaded." >&2
      exit 5
    fi
    rm -f "$TEST_TMP/active-$unit"
    if [[ $unit == "docker.service" ]]; then
      rm -f "$TEST_TMP/proc-dockerd"
    elif [[ $unit == "containerd.service" ]]; then
      rm -f "$TEST_TMP/proc-containerd"
    fi
  done
  exit 0
fi
if [[ $1 == "start" ]]; then
  shift
  for unit in "$@"; do
    : >"$TEST_TMP/active-$unit"
    if [[ $unit == "docker.service" ]]; then
      : >"$TEST_TMP/proc-dockerd"
    elif [[ $unit == "containerd.service" ]]; then
      : >"$TEST_TMP/proc-containerd"
    fi
  done
  exit 0
fi
exit 0
SH

cat >"$test_tmp/bin/pgrep" <<'SH'
#!/bin/bash
if [[ $1 == "-x" && $2 == "dockerd" ]]; then
  [[ -e $TEST_TMP/proc-dockerd ]]
  exit $?
fi
if [[ $1 == "-x" && $2 == "containerd" ]]; then
  [[ -e $TEST_TMP/proc-containerd ]]
  exit $?
fi
if [[ $1 == "-x" && $2 == "containerd-shim" ]]; then
  [[ -e $TEST_TMP/live-shim ]]
  exit $?
fi
exit 1
SH

cat >"$test_tmp/bin/docker" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_TMP/docker.log"
if [[ $1 == "ps" && $2 == "-q" ]]; then
  [[ ! -e $TEST_TMP/running-containers ]] || cat "$TEST_TMP/running-containers"
  exit 0
fi
exit 0
SH

chmod +x "$test_tmp"/bin/* "$test_tmp"/poison/*
/usr/bin/mount --bind "$test_tmp/etc" /etc
/usr/bin/mount --bind "$test_tmp/top/@/var/lib" /var/lib
/usr/bin/mount --bind "$test_tmp/bin" /usr/local/bin
/usr/bin/mount -t tmpfs tmpfs /run

apply() {
  # Deliberately pass a poisoned caller PATH to verify root enforces a fixed PATH.
  TEST_TMP=$test_tmp PATH="$test_tmp/poison:/usr/bin" "$ROOT/bin/omarchy-apply-docker" "$@"
}

reset_state() {
  /usr/bin/umount -l /var/lib/docker 2>/dev/null || true
  /usr/bin/umount -l /var/lib/containerd 2>/dev/null || true
  /usr/bin/umount -l /run/omarchy-apply-docker 2>/dev/null || true
  rm -rf "$test_tmp/top/@containerd" "$test_tmp/top/@docker" "$test_tmp/top"/.omarchy-docker.* \
    "$test_tmp/top/@/var/lib"/* "$test_tmp"/active-* "$test_tmp"/missing-* \
    "$test_tmp/proc-dockerd" "$test_tmp/proc-containerd" \
    "$test_tmp/mounts.log" "$test_tmp/systemctl.log" "$test_tmp/docker.log" \
    "$test_tmp/btrfs.log" "$test_tmp/fail-subvol-list" \
    "$test_tmp/running-containers" \
    "$test_tmp/docker-mounted" "$test_tmp/containerd-mounted" \
    "$test_tmp/non-btrfs-live" "$test_tmp/var-separate-mount" \
    "$test_tmp/extra-mounts" "$test_tmp/nested-subvols" \
    "$test_tmp/live-shim" "$test_tmp/fail-mount-docker"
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

# Fresh install (empty/missing dirs): ignores poisoned caller PATH, creates both tagged subvolumes, clears .staging, updates fstab.
echo "$root_line" >/etc/fstab
out=$(apply) || fail "fresh install isolates containerd and docker (ignoring poisoned caller PATH)"
[[ -n $out ]] || fail "fresh install reports subvolumes created"
[[ $(getfattr --only-values -n user.omarchy.containerd "$test_tmp/top/@containerd" 2>/dev/null) == "1" &&
  $(getfattr --only-values -n user.omarchy.docker "$test_tmp/top/@docker" 2>/dev/null) == "1" ]] ||
  fail "@containerd and @docker carry ownership tags"
[[ -z $(getfattr --only-values -n user.omarchy.containerd.staging "$test_tmp/top/@containerd" 2>/dev/null || true) &&
  -z $(getfattr --only-values -n user.omarchy.docker.staging "$test_tmp/top/@docker" 2>/dev/null || true) ]] ||
  fail "committed subvolumes clear their staging markers"
[[ $(stat -c %a "$test_tmp/top/@containerd") == 700 && $(stat -c %a "$test_tmp/top/@docker") == 710 ]] ||
  fail "fresh subvolumes keep expected directory modes"
fstab_tail=$(tail -n2 /etc/fstab)
expected_tail=$'UUID=abc\t/var/lib/containerd\tbtrfs\trw,noatime,compress=zstd:1,subvol=/@containerd\t0\t0\nUUID=abc\t/var/lib/docker\tbtrfs\trw,noatime,compress=zstd:1,subvol=/@docker\t0\t0'
[[ $fstab_tail == "$expected_tail" ]] || fail "fstab mounts containerd before docker with root options" "$fstab_tail"
pass "fresh install ignores poisoned PATH, creates tagged @containerd/@docker, and updates fstab"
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

# Nested btrfs subvolumes (including paths with spaces) and btrfs list failures skip cleanly (exit 0).
echo "ID 500 gen 10 top level 256 path @/var/lib/docker/btrfs/my subvolumes/abc" >"$test_tmp/nested-subvols"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 0 )) && [[ $(</etc/fstab) == "$root_line" && ! -e $test_tmp/top/@docker ]] ||
  fail "nested btrfs subvolumes (even with spaces) skip cleanly with exit 0" "exit=$status"
rm -f "$test_tmp/nested-subvols"
: >"$test_tmp/fail-subvol-list"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 0 )) && [[ $(</etc/fstab) == "$root_line" && ! -e $test_tmp/top/@docker ]] ||
  fail "btrfs subvolume list failure must fail closed and skip cleanly" "exit=$status"
rm -f "$test_tmp/fail-subvol-list"
pass "--migrate skips cleanly for nested btrfs subvolumes (with spaces) and list failures"

# --migrate exits 2 while containers are running without calling docker stop (never destroys --rm containers).
: >"$test_tmp/active-docker.service"
: >"$test_tmp/proc-dockerd"
printf 'abc123\ndef456\n' >"$test_tmp/running-containers"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "migrate exits 2 when containers are running" "exit=$status"
[[ $(</etc/fstab) == "$root_line" && ! -e $test_tmp/top/@docker ]] ||
  fail "skipped migrate leaves system untouched"
! grep -q '^stop ' "$test_tmp/docker.log" 2>/dev/null ||
  fail "migrate must never invoke docker stop on running containers" "$(cat "$test_tmp/docker.log")"
pass "--migrate exits 2 while containers are running without calling docker stop"

# Non-systemd dockerd exits 2 (busy, never exit 1) without stopping units or mutating fstab.
rm -f "$test_tmp/active-docker.service" "$test_tmp/running-containers"
: >"$test_tmp/proc-dockerd"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "unmanaged non-systemd dockerd must exit 2 so migrations can defer cleanly" "exit=$status"
[[ $(</etc/fstab) == "$root_line" && ! -e $test_tmp/top/@docker ]] ||
  fail "unmanaged dockerd leaves system untouched"
rm -f "$test_tmp/proc-dockerd"
pass "--migrate exits 2 when dockerd runs outside systemd"

# Standalone containerd.service with Docker uninstalled (docker.socket/docker.service absent) migrates cleanly.
reset_state
echo "$root_line" >/etc/fstab
install -d -m 700 /var/lib/containerd/content
echo "standalone-c" >/var/lib/containerd/content/blob
: >"$test_tmp/active-containerd.service"
: >"$test_tmp/proc-containerd"
: >"$test_tmp/missing-docker.socket"
: >"$test_tmp/missing-docker.service"
out=$(apply --migrate) || fail "standalone containerd.service must migrate even when docker units are absent"
[[ $(cat /var/lib/containerd/content/blob) == "standalone-c" &&
  -e $test_tmp/containerd-mounted && -e $test_tmp/docker-mounted ]] ||
  fail "standalone containerd migration mounts both subvolumes"
! grep -qE '^stop .*docker\.(socket|service)' "$test_tmp/systemctl.log" ||
  fail "must not pass absent docker units to systemctl stop" "$(cat "$test_tmp/systemctl.log")"
grep -qx 'start containerd.service' "$test_tmp/systemctl.log" ||
  fail "standalone containerd.service is restarted after migration" "$(cat "$test_tmp/systemctl.log")"
pass "--migrate succeeds with standalone containerd.service when Docker is removed"

# --migrate catches overlay mounts, child mounts, and bind-mount FSROOTs referencing target dirs, exits 2, and restores services.
reset_state
echo "$root_line" >/etc/fstab
mkdir -p /var/lib/docker/volumes
echo "v1" >/var/lib/docker/volumes/db.txt
: >"$test_tmp/active-docker.service"
: >"$test_tmp/proc-dockerd"
echo "/run/containerd/io.containerd.runtime.v2.task/moby/abc/rootfs / rw,lowerdir=/var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/1/fs" >"$test_tmp/extra-mounts"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "external overlay mount referencing /var/lib/containerd/ must exit 2" "exit=$status"
grep -qx 'start docker.service' "$test_tmp/systemctl.log" ||
  fail "aborted migrate restarts previously active services" "$(cat "$test_tmp/systemctl.log")"
rm -f "$test_tmp/systemctl.log"

echo "/var/lib/docker/overlay2/abc/merged / rw,relatime" >"$test_tmp/extra-mounts"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "child mount under /var/lib/docker/ must exit 2" "exit=$status"

echo "/mnt/exported /@/var/lib/docker/volumes/db rw,relatime" >"$test_tmp/extra-mounts"
status=0
apply --migrate >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "bind mount whose FSROOT is under /@/var/lib/docker/ must exit 2" "exit=$status"
rm -f "$test_tmp/extra-mounts" "$test_tmp/systemctl.log"
pass "--migrate refuses external overlay mounts, child mounts, and bind-mount FSROOTs with exit 2"

# Power-loss recovery: leftover populated @docker/@containerd with .staging=1 + leftover .omarchy-docker.* dir.
mkdir -p "$test_tmp/top/@docker/volumes" "$test_tmp/top/@containerd" "$test_tmp/top/.omarchy-docker.stale/@docker"
touch "$test_tmp/top/@docker/.subvol" "$test_tmp/top/@containerd/.subvol" "$test_tmp/top/.omarchy-docker.stale/@docker/.subvol"
echo "stale-copy" >"$test_tmp/top/@docker/volumes/db.txt"
setfattr -n user.omarchy.docker -v 1 "$test_tmp/top/@docker"
setfattr -n user.omarchy.docker.staging -v 1 "$test_tmp/top/@docker"
setfattr -n user.omarchy.containerd -v 1 "$test_tmp/top/@containerd"
setfattr -n user.omarchy.containerd.staging -v 1 "$test_tmp/top/@containerd"
echo "newer-on-root" >/var/lib/docker/volumes/db.txt
out=$(apply --migrate) || fail "retry after power loss during uncommitted publish must succeed"
[[ $(cat /var/lib/docker/volumes/db.txt) == "newer-on-root" &&
  ! -e $test_tmp/top/.omarchy-docker.stale &&
  -z $(getfattr --only-values -n user.omarchy.docker.staging "$test_tmp/top/@docker" 2>/dev/null || true) &&
  -z $(getfattr --only-values -n user.omarchy.containerd.staging "$test_tmp/top/@containerd" 2>/dev/null || true) ]] ||
  fail "power-loss retry replaces stale staging copy with authoritative @ data and clears staging markers"
pass "power-loss retry recovers from uncommitted populated @docker/@containerd"

# --migrate rolls back mounted subvolumes AND removes newly published subvolumes so retry succeeds cleanly.
reset_state
echo "$root_line" >/etc/fstab
mkdir -p /var/lib/docker/volumes /var/lib/containerd/io.containerd.content
echo "v1" >/var/lib/docker/volumes/db.txt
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
  fail "failed mount rolls back mountpoints and deletes published subvolumes for retry"
rm -f "$test_tmp/fail-mount-docker"
out=$(apply --migrate) || fail "retrying --migrate after a rolled-back failure succeeds"
[[ $(cat /var/lib/docker/volumes/db.txt) == "v1" &&
  $(cat /var/lib/containerd/io.containerd.content/layer) == "blob-v1" &&
  -e $test_tmp/containerd-mounted && -e $test_tmp/docker-mounted ]] ||
  fail "retry after rollback mounts both subvolumes with preserved data"
pass "--migrate rollback cleans up published subvolumes so retrying succeeds"

# Full --migrate with idle active services migrates data, flushes btrfs sync, clears shadowed @ copies, reloads systemd, and restarts units.
reset_state
echo "$root_line" >/etc/fstab
install -d -m 700 /var/lib/containerd /var/lib/containerd/content
install -d -m 710 /var/lib/docker /var/lib/docker/volumes
echo "img-layer" >/var/lib/containerd/content/sha256
echo "db-data" >/var/lib/docker/volumes/pg
: >"$test_tmp/active-containerd.service"
: >"$test_tmp/active-docker.socket"
: >"$test_tmp/active-docker.service"
: >"$test_tmp/proc-containerd"
: >"$test_tmp/proc-dockerd"

out=$(apply --migrate) || fail "--migrate succeeds with idle active services"
[[ -n $out ]] || fail "migrate prints summary"
[[ $(cat /var/lib/containerd/content/sha256) == "img-layer" &&
  $(cat /var/lib/docker/volumes/pg) == "db-data" &&
  -e $test_tmp/containerd-mounted && -e $test_tmp/docker-mounted ]] ||
  fail "migrated data is live on both mounted subvolumes"
[[ -z $(ls -A "$test_tmp/top/@/var/lib/docker" 2>/dev/null) &&
  -z $(ls -A "$test_tmp/top/@/var/lib/containerd" 2>/dev/null) ]] ||
  fail "shadowed pre-migration contents on @ are cleared after commit"
grep -qx 'filesystem sync /run/omarchy-apply-docker' "$test_tmp/btrfs.log" ||
  fail "committed migration must run btrfs filesystem sync to flush /etc/fstab and staging xattr removal together" "$(cat "$test_tmp/btrfs.log")"
grep -qx 'daemon-reload' "$test_tmp/systemctl.log" ||
  fail "migrate runs systemctl daemon-reload after updating fstab" "$(cat "$test_tmp/systemctl.log")"
grep -qx 'start containerd.service' "$test_tmp/systemctl.log" &&
  grep -qx 'start docker.socket' "$test_tmp/systemctl.log" &&
  grep -qx 'start docker.service' "$test_tmp/systemctl.log" ||
  fail "migrate restarts services that were active" "$(cat "$test_tmp/systemctl.log")"
pass "--migrate copies data, syncs btrfs, clears shadowed @ files, reloads systemd, and restores services"
unchanged "second --migrate run is a no-op" --migrate

# Rollback recovery: committed @containerd/@docker exist with newer data alongside post-rollback writes on @.
reset_state
echo "$root_line" >/etc/fstab
install -d -m 700 /var/lib/containerd /var/lib/containerd/content
install -d -m 710 /var/lib/docker /var/lib/docker/volumes
echo "post-rollback-c" >/var/lib/containerd/content/blob
echo "post-rollback-db" >/var/lib/docker/volumes/pg
mkdir -p "$test_tmp/top/@containerd/content" "$test_tmp/top/@docker/volumes"
touch "$test_tmp/top/@containerd/.subvol" "$test_tmp/top/@docker/.subvol"
echo "newer-c" >"$test_tmp/top/@containerd/content/blob"
echo "newer-db" >"$test_tmp/top/@docker/volumes/pg"
setfattr -n user.omarchy.containerd -v 1 "$test_tmp/top/@containerd"
setfattr -n user.omarchy.docker -v 1 "$test_tmp/top/@docker"

status=0
err_out=$(apply --migrate 2>&1) || status=$?
(( status == 3 )) && [[ $err_out == *"--reattach"* ]] ||
  fail "committed subvol + non-empty @ must exit 3 and point to --reattach" "exit=$status out=$err_out"

# Rollback during --reattach (mount failure) must NEVER delete committed subvolumes.
: >"$test_tmp/fail-mount-docker"
if apply --reattach 2>/dev/null; then
  fail "--reattach must fail when mounting @docker fails"
fi
[[ $(cat "$test_tmp/top/@containerd/content/blob") == "newer-c" &&
  $(cat "$test_tmp/top/@docker/volumes/pg") == "newer-db" &&
  $(</etc/fstab) == "$root_line" ]] ||
  fail "failed --reattach must preserve committed @containerd and @docker subvolumes"
rm -f "$test_tmp/fail-mount-docker"

out=$(apply --reattach) || fail "--reattach remounts existing committed subvolumes"
docker_backup=$(ls -d /var/lib/docker.pre-reattach.* 2>/dev/null | head -n1 || true)
containerd_backup=$(ls -d /var/lib/containerd.pre-reattach.* 2>/dev/null | head -n1 || true)
[[ $(cat /var/lib/containerd/content/blob) == "newer-c" &&
  $(cat /var/lib/docker/volumes/pg) == "newer-db" &&
  -e $test_tmp/containerd-mounted && -e $test_tmp/docker-mounted &&
  -z $(ls -A "$test_tmp/top/@/var/lib/docker" 2>/dev/null) &&
  -z $(ls -A "$test_tmp/top/@/var/lib/containerd" 2>/dev/null) &&
  -n $docker_backup && -n $containerd_backup &&
  $(cat "$docker_backup/volumes/pg") == "post-rollback-db" &&
  $(cat "$containerd_backup/content/blob") == "post-rollback-c" &&
  $(stat -c %a "$docker_backup") == 710 &&
  $(stat -c %a "$containerd_backup") == 700 ]] ||
  fail "--reattach mounts newer committed data and preserves post-rollback @ writes in backup directories" "$out"
pass "--reattach recovers committed @containerd/@docker while preserving post-rollback @ writes"
unchanged "second --reattach run is a no-op" --reattach

# --reattach refuses missing subvolumes instead of mounting empty subvols over live data.
reset_state
echo "$root_line" >/etc/fstab
mkdir -p /var/lib/docker/volumes
echo "live-only" >/var/lib/docker/volumes/pg
if apply --reattach 2>/dev/null; then
  fail "--reattach must refuse when committed subvolumes do not exist"
fi
[[ $(cat /var/lib/docker/volumes/pg) == "live-only" && ! -e $test_tmp/top/@docker && $(</etc/fstab) == "$root_line" ]] ||
  fail "refused --reattach leaves live data untouched"
pass "--reattach refuses missing subvolumes without touching live data"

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
