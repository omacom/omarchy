#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

helper="$ROOT/bin/omarchy-docker-nested-subvolumes"
restore="$ROOT/default/initcpio/hooks/omarchy-restore"

grep -F 'btrfs subvolume create' "$helper" >/dev/null ||
  fail "the Docker helper creates nested subvolumes"
grep -F '/var/lib/docker' "$helper" >/dev/null ||
  fail "the Docker helper nests /var/lib/docker"
grep -F '/var/lib/containerd' "$helper" >/dev/null ||
  fail "the Docker helper nests /var/lib/containerd"
pass "the Docker helper nests Docker and containerd data"

grep -F 'Keep the snapshot'\''s copy' "$restore" >/dev/null ||
  fail "restore keeps Docker data captured by an older snapshot"
pass "restore keeps Docker data captured by an older snapshot"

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

export PATH="$test_tmp/bin:$PATH"
export BTRFS_LOG="$test_tmp/btrfs.log"
export OMARCHY_DOCKER_ROOT="$test_tmp/root"
export OMARCHY_DOCKER_DATA="$test_tmp/root/var/lib/docker"
export OMARCHY_CONTAINERD_DATA="$test_tmp/root/var/lib/containerd"

"$helper"
grep -F "subvolume create $test_tmp/root/var/lib/.omarchy-nest-docker" "$BTRFS_LOG" >/dev/null ||
  fail "the helper creates a nested Docker subvolume"
[[ -f $test_tmp/root/var/lib/docker/layer ]] ||
  fail "nesting Docker keeps the existing image data"
[[ -f $test_tmp/root/var/lib/containerd/blob ]] ||
  fail "nesting containerd keeps the existing blob data"
pass "nesting Docker moves the existing data into the new subvolumes"
