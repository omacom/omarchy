#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

helper="$ROOT/bin/omarchy-docker-nested-subvolumes"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/root/var/lib/docker" "$test_tmp/root/var/lib/containerd"
printf 'image\n' >"$test_tmp/root/var/lib/docker/layer"
printf 'blob\n' >"$test_tmp/root/var/lib/containerd/blob"

cat >"$test_tmp/bin/btrfs" <<'SH'
#!/bin/bash
log="${BTRFS_LOG:?}"
printf '%s\n' "$*" >>"$log"
case "$1 $2" in
  "filesystem show") exit 0 ;;
  "subvolume show") exit 1 ;;
  "subvolume create") mkdir -p "$3"; exit 0 ;;
esac
exit 0
SH
chmod +x "$test_tmp/bin/btrfs"

cat >"$test_tmp/bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
chmod +x "$test_tmp/bin/sudo"

printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/docker"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/findmnt"
cat >"$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${SYSTEMCTL_LOG:?}"
# An idle install: only the socket is up.
if [[ $1 == "is-active" && $3 != "docker.socket" ]]; then
  exit 3
fi
SH
cat >"$test_tmp/bin/cp" <<SH
#!/bin/bash
if [[ -f $test_tmp/fail-copy ]]; then
  exit 1
fi
exec $(command -v cp) "\$@"
SH
chmod +x "$test_tmp/bin/docker" "$test_tmp/bin/findmnt" "$test_tmp/bin/systemctl" "$test_tmp/bin/cp"

export SYSTEMCTL_LOG="$test_tmp/systemctl.log"
export PATH="$test_tmp/bin:$PATH"
export BTRFS_LOG="$test_tmp/btrfs.log"
export OMARCHY_DOCKER_ROOT="$test_tmp/root"
export OMARCHY_DOCKER_DATA="$test_tmp/root/var/lib/docker"
export OMARCHY_CONTAINERD_DATA="$test_tmp/root/var/lib/containerd"

touch "$test_tmp/fail-copy"
for attempt in 1 2; do
  if "$helper" 2>/dev/null; then
    fail "a failed copy makes the helper fail"
  fi
  [[ -f $test_tmp/root/var/lib/docker/layer ]] ||
    fail "a failed copy leaves the Docker data in place"
done
grep -qx 'start docker.socket' "$SYSTEMCTL_LOG" ||
  fail "a failed run starts only what was running" "$(cat "$SYSTEMCTL_LOG")"
pass "a failed copy keeps the data across reruns and restarts Docker"
rm "$test_tmp/fail-copy"

mv "$test_tmp/root/var/lib/docker" "$test_tmp/root/var/lib/.omarchy-old-docker"
"$helper"
grep -F "subvolume create $test_tmp/root/var/lib/.omarchy-nest-docker" "$BTRFS_LOG" >/dev/null ||
  fail "the helper creates a nested Docker subvolume"
[[ -f $test_tmp/root/var/lib/docker/layer ]] ||
  fail "nesting Docker keeps the existing image data"
[[ -f $test_tmp/root/var/lib/containerd/blob ]] ||
  fail "nesting containerd keeps the existing blob data"
pass "nesting Docker moves the existing data into the new subvolumes"

data="$test_tmp/root/var/lib/docker"
mv "$data" "$test_tmp/root/var/lib/.omarchy-old-docker"
mkdir "$test_tmp/root/var/lib/.omarchy-nest-docker" "$data"
: >"$data/recreated"
"$helper" >/dev/null
[[ -f $data/layer && ! -e $data/recreated ]] ||
  fail "a recreated directory does not strand the Docker data"
compgen -G "$data.omarchy-recreated-*/recreated" >/dev/null ||
  fail "what the daemon made is kept aside"
pass "an interrupted swap recovers after the daemon recreates the directory"

sed -i.bak 's/"subvolume show") exit 1 ;;/"subvolume show") exit 0 ;;/' "$test_tmp/bin/btrfs"
: >"$SYSTEMCTL_LOG"
"$helper"
[[ ! -s $SYSTEMCTL_LOG ]] || fail "a second run leaves Docker running" "$(cat "$SYSTEMCTL_LOG")"
pass "a second run leaves Docker running"

sed -i.bak 's/"subvolume show") exit 0 ;;/"subvolume show") exit 1 ;;/' "$test_tmp/bin/btrfs"
dangling="$test_tmp/root/var/lib/docker-dangling"
ln -s "$test_tmp/unmounted/docker" "$dangling"
: >"$BTRFS_LOG"
OMARCHY_DOCKER_DATA="$dangling" "$helper"
[[ -L $dangling ]] || fail "a dangling data-directory symlink is left alone"
! grep -F "subvolume create $dangling" "$BTRFS_LOG" >/dev/null ||
  fail "a dangling symlink does not trigger subvolume create"
pass "a dangling data-directory symlink does not block migration"
