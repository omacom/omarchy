#!/bin/bash
# Security regression coverage for the Windows VM compose/mount boundary.

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ ${OMARCHY_WINDOWS_TEST_NAMESPACE:-0} != 1 ]]; then
  (
    architecture_tmp=$(mktemp -d)
    trap 'rm -rf "$architecture_tmp"' EXIT
    export OMARCHY_WINDOWS_DIR="$architecture_tmp"
    mkdir "$architecture_tmp/bin"
    printf '#!/bin/bash\nprintf "%%s\\n" "$TEST_MACHINE"\n' >"$architecture_tmp/bin/uname"
    chmod +x "$architecture_tmp/bin/uname"
    export PATH="$architecture_tmp/bin:$ROOT/bin:$PATH"
    export TEST_MACHINE=armv7l

    output=$("$ROOT/bin/omarchy-windows-vm" --help 2>&1) &&
      fail "Windows VM refuses CPUs without a native guest"
    [[ $output == *"needs an x86_64 or aarch64 machine"* ]] ||
      fail "Windows VM explains which host CPUs it supports" "$output"

    export TEST_MACHINE=aarch64
    export HOME="$architecture_tmp"
    vm="$ROOT/bin/omarchy-windows-vm"
    usage=$("$vm" --help)
    output=$("$vm" status --help) && [[ $output == "$usage" ]] || fail "status --help shows usage" "$output"
    output=$("$vm" launch -k -h) && [[ $output == "$usage" ]] || fail "launch finds help after -k" "$output"
    output=$("$vm" status -- --help) && fail "status intercepted help after --"
    [[ $output == "Windows VM not configured."* ]] || fail "status runs after --" "$output"
    pass "Windows VM subcommands honor help flags only before --"

    set -- help
    source "$ROOT/bin/omarchy-windows-vm" >/dev/null
    EXPECTED_STORAGE="$architecture_tmp/storage"
    EXPECTED_SHARED="$architecture_tmp/shared"

    write_compose_atomically 4G 2 64G alice test UTC
    [[ $(read_compose_value ARGUMENTS "$COMPOSE_FILE") == "-rtc base=localtime,clock=host" ]] ||
      fail "Windows VM on aarch64 omits the x86 RTC option"

    export TEST_MACHINE=x86_64
    write_compose_atomically 4G 2 64G alice test UTC
    [[ $(read_compose_value ARGUMENTS "$COMPOSE_FILE") == "-rtc base=localtime,clock=host,driftfix=slew" ]] ||
      fail "Windows VM on x86_64 keeps RTC drift correction"
  )
  pass "Windows VM writes architecture-specific RTC arguments for native guests"
fi

# Bind mounts need CAP_SYS_ADMIN in a private mount namespace. Keep the
# caller's uid so the non-root development path is exercised.
if [[ ${OMARCHY_WINDOWS_TEST_NAMESPACE:-0} != 1 ]]; then
  if unshare --user --map-current-user --keep-caps --mount true 2>/dev/null; then
    exec env OMARCHY_WINDOWS_TEST_NAMESPACE=1 \
      unshare --user --map-current-user --keep-caps --mount --propagation private bash "$0"
  fi
  skip "unprivileged mount namespaces unavailable; skipping Windows VM mount runtime tests"
  exit 0
fi

TMPDIR=$(mktemp -d)
export OMARCHY_WINDOWS_DIR="$TMPDIR/win"
export HOME="$TMPDIR/home"
mkdir -p "$HOME"

PATH="$ROOT/bin:$PATH"

set -- help
source "$ROOT/bin/omarchy-windows-vm" >/dev/null 2>&1
COMPOSE="$OMARCHY_WINDOWS_DIR/docker-compose.yml"

unmount_all() {
  local path
  resolve_caller >/dev/null 2>&1 || return 0
  for path in "$EXPECTED_SHARED" "$EXPECTED_STORAGE"; do
    while mountpoint -q -- "$path" 2>/dev/null; do umount -- "$path" || break; done
  done
}

cleanup() {
  set +e
  unmount_all
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

write() { # RAM CORES DISK USER PASS TZ
  printf 'RAM=%s\nCORES=%s\nDISK=%s\nUSERNAME=%s\nPASSWORD=%s\nTZ=%s\n' \
    "$@" | __priv_write_compose
}

# Counted by this shell itself. A command substitution would read the table
# while this shell may still hold the write end of the substitution's pipe,
# which bash closes only after the fork, and count it one time in a few.
fd_count() {
  local fds=("/proc/$$/fd"/*)
  FD_COUNT=${#fds[@]}
}

reset_case() {
  unmount_all
  rm -rf "$OMARCHY_WINDOWS_DIR" "$HOME/.windows" "$HOME/Windows"
  mkdir -p "$HOME"
}

# Fixed protected anchors consume the pinned source inodes.
prepare_user_mount_sources
write 4G 2 64G alice s3cret Europe/Copenhagen
resolve_caller
[[ -f $COMPOSE ]] || fail "writer produced a compose file"
grep -q 'image: dockurr/windows' "$COMPOSE" || fail "image is pinned"
grep -q -- '- NET_ADMIN' "$COMPOSE" || fail "cap_add is pinned"
grep -q -- "- $EXPECTED_STORAGE:/storage" "$COMPOSE" || fail "storage uses the protected anchor"
grep -q -- "- $EXPECTED_SHARED:/shared" "$COMPOSE" || fail "shared uses the protected anchor"
grep -q 'PROTECT: "Y"' "$COMPOSE" || fail "web console is not password protected"
[[ ! -L $HOME/.windows && ! -L $HOME/Windows ]] || fail "fresh sources stay real directories"
[[ $(stat -Lc '%d:%i' "$HOME/.windows") == $(stat -Lc '%d:%i' "$EXPECTED_STORAGE") ]] || fail "storage bind did not pin source"
[[ $(stat -Lc '%d:%i' "$HOME/Windows") == $(stat -Lc '%d:%i' "$EXPECTED_SHARED") ]] || fail "shared bind did not pin source"
[[ $(stat -Lc '%a' "$EXPECTED_STORAGE") == 700 && $(stat -Lc '%a' "$EXPECTED_SHARED") == 700 ]] || fail "mount leaves are not private"
grep -q -- '- /:/' "$COMPOSE" && fail "compose contains host-root bind"
pass "writer emits fixed anchors bound to exact private source inodes"

# Input cannot widen a mount or compose field.
rm -f "$COMPOSE"
write 4G 2 64G 'x -v /:/h' p UTC 2>/dev/null && fail "malicious username accepted"
[[ ! -f $COMPOSE ]] || fail "bad input wrote compose"
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=ok\nPASSWORD=p\nTZ=UTC\nSTORAGE=/\nSHARED=/etc\n' | __priv_write_compose
grep -q -- "- $EXPECTED_STORAGE:/storage" "$COMPOSE" || fail "caller storage affected compose"
grep -q -- '- /:/storage' "$COMPOSE" && fail "host root accepted as storage"
write '4G; rm -rf /' 2 64G ok p UTC 2>/dev/null && fail "malicious RAM accepted"
pass "input cannot inject a host path or compose field"

tricky='p@$$w:rd$HOME"x\y'
write 8G 4 64G bob "$tricky" UTC
grep -q 'PASSWORD: ".*\$\$.*"' "$COMPOSE" || fail "dollar not escaped"
[[ $(unescape "$(read_compose_value PASSWORD "$COMPOSE")") == "$tricky" ]] || fail "password did not round-trip"
pass "password with quote, backslash, and dollar round-trips"

for action in write_compose set_gpu up up_wait down status remove; do
  valid_priv_action "$action" || fail "known action rejected: $action"
done
for action in '/../evil/x' bogus 'up;rm' '' '__priv_up'; do
  valid_priv_action "$action" && fail "action whitelist accepted: [$action]"
done
pass "privileged action dispatch is allowlisted"

# A PATH symlink to bash must never become the pkexec target. Hide the packaged
# file from priv_target's stat checks to exercise the historical fallback.
attack_bin="$TMPDIR/attack-bin"
mkdir -p "$attack_bin"
ln -s /bin/bash "$attack_bin/omarchy-windows-vm"
printf 'printf exploited >"$TMPDIR/exploited"\n' >"$TMPDIR/__priv"
stat() {
  [[ ${!#} == /usr/bin/omarchy-windows-vm ]] && return 1
  command stat "$@"
}
PATH="$attack_bin:$PATH" priv_target >/dev/null 2>&1 && fail "PATH symlink became a privileged target"
unset -f stat
[[ ! -e $TMPDIR/exploited ]] || fail "attacker __priv script executed"
pass "pkexec target is only the canonical packaged regular file, never a PATH symlink"

# Legacy migration keeps directories and legitimate symlinks in place.
reset_case
external_shared="$TMPDIR/external-shared"
mkdir -m 0755 -p "$HOME/.windows" "$external_shared" "$HOME/.config/windows"
# dockur leaves an initially empty share setgid, which a numeric chmod keeps.
chmod 2777 "$external_shared"
ln -s "$external_shared" "$HOME/Windows"
touch "$HOME/.windows/existing-disk" "$external_shared/existing-shared-file"
LEGACY_COMPOSE_FILE="$HOME/.config/windows/docker-compose.yml"
COMPOSE_FILE="$COMPOSE"
cat >"$LEGACY_COMPOSE_FILE" <<'LEG'
services:
  windows:
    environment:
      RAM_SIZE: "16G"
      CPU_CORES: "6"
      DISK_SIZE: "128G"
      USERNAME: "legacyuser"
      PASSWORD: "legacy\\pa\"ss$$1"
      TZ: "America/New_York"
    volumes:
      - /./:/storage
      - /etc:/shared
LEG
priv() { local action=$1; shift; "__priv_$action" "$@"; }
migrate_legacy_compose
resolve_caller
[[ -f $COMPOSE ]] || fail "migration did not write compose"
grep -q 'USERNAME: "legacyuser"' "$COMPOSE" || fail "migration lost settings"
[[ $(read_credential PASSWORD) == 'legacy\pa"ss$1' ]] || fail "migration kept the legacy compose escaping in the RDP password"
[[ $(unescape "$(read_compose_value PASSWORD "$COMPOSE")") == 'legacy\pa"ss$1' ]] || fail "migration changed the guest password"
[[ -f $HOME/.windows/existing-disk && -f $external_shared/existing-shared-file ]] || fail "migration lost data"
[[ ! -L $HOME/.windows && $(readlink "$HOME/Windows") == "$external_shared" ]] || fail "migration consumed source path"
[[ $(stat -Lc '%a' "$HOME/.windows") == 700 && $(stat -Lc '%a' "$external_shared") == 700 ]] || fail "migration did not harden legacy directories"
grep -q -- '- /:/' "$COMPOSE" && fail "migration copied malicious storage"
grep -q -- '- /etc:/shared' "$COMPOSE" && fail "migration copied malicious share"
[[ ! -f $LEGACY_COMPOSE_FILE ]] || fail "migration left legacy compose"
pass "migration preserves data and symlinks while hardening permissions"

# Bring-up re-proves compose trust, cardinality, and mounted identities.
assert_mounts_safe || fail "verified sources rejected"
sed -i "s|$EXPECTED_SHARED:/shared|/etc:/shared|" "$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "tampered host path accepted"
sed -i "s|/etc:/shared|$EXPECTED_SHARED:/shared|" "$COMPOSE"
printf '      - %s:/storage\n' "$EXPECTED_STORAGE" >>"$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "duplicate destination accepted"
write 16G 6 128G legacyuser legacypass America/New_York
sed -i 's/PROTECT: "Y"/PROTECT: "N"/' "$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "unprotected web console accepted"
sed -i 's/PROTECT: "N"/PROTECT: "Y"/' "$COMPOSE"
printf '      PROTECT: "N"\n' >>"$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "duplicate web protection setting accepted"
sed -i '$d' "$COMPOSE"
chmod 0666 "$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "writable compose accepted"
chmod 0640 "$COMPOSE"
pass "bring-up rejects tampered, duplicate, unprotected, and writable compose inputs"

# Both sources are pinned before a bind; bad symlinks stay untouched.
reset_case
mkdir -p "$HOME/.windows"
ln -s / "$HOME/Windows"
fd_count; before_fds=$FD_COUNT
prepare_user_mount_sources 2>/dev/null && fail "root symlink passed user preflight"
[[ -L $HOME/Windows && $(readlink "$HOME/Windows") == / ]] || fail "rejected symlink consumed"
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=x\nPASSWORD=p\nTZ=UTC\n' | __priv_write_compose 2>/dev/null && fail "root symlink passed privileged preflight"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "one source mounted before other failed"
fd_count; (( FD_COUNT == before_fds )) || fail "source preflight leaked FD"
find "$CALLER_DATA_ROOT" -name 'rejected-*' -print -quit | grep -q . && fail "source was quarantined"
pass "invalid second source leaves paths and anchors untouched and leaks no FD"

# Distinct caller-owned symlink targets are supported and remain links.
reset_case
external_storage="$TMPDIR/external-storage"
external_shared2="$TMPDIR/external-shared-2"
mkdir -p "$external_storage" "$external_shared2"
ln -s "$external_storage" "$HOME/.windows"
ln -s "$external_shared2" "$HOME/Windows"
prepare_user_mount_sources
write 4G 2 64G symlinked pw UTC
resolve_caller
[[ $(readlink "$HOME/.windows") == "$external_storage" && $(readlink "$HOME/Windows") == "$external_shared2" ]] || fail "writer replaced symlinks"
[[ $(stat -Lc '%d:%i' "$EXPECTED_STORAGE") == $(stat -Lc '%d:%i' "$external_storage") ]] || fail "symlink target not pinned"
pass "legitimate caller-owned symlinks remain in place"

# Reproduce the original post-validation race at the last possible moment:
# replace the familiar shared path with / only after the final guard returns,
# inside the mocked Docker Compose invocation. Compose must still consume the
# protected anchor bound to the inode that was validated earlier.
raced_shared="$HOME/Windows.before-race"
shared_id_before_race=$(stat -Lc '%d:%i' "$external_shared2")
race_ran=0
dc() {
  [[ $1 == up && ${2:-} == -d ]] || return 1
  mv -T -- "$HOME/Windows" "$raced_shared"
  ln -s / "$HOME/Windows"
  race_ran=1
  [[ $(get_mount_source /shared) == "$EXPECTED_SHARED" ]] || return 1
  [[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") == "$shared_id_before_race" ]] || return 1
}
__priv_up || fail "post-validation home-path swap changed the Docker mount source"
(( race_ran == 1 )) || fail "post-validation race hook did not run"
[[ -L $HOME/Windows && $(readlink "$HOME/Windows") == / ]] || fail "race did not replace the familiar shared path"
rm "$HOME/Windows"
mv -T -- "$raced_shared" "$HOME/Windows"
unset -f dc
pass "a post-validation path swap cannot redirect Docker away from the pinned shared inode"

# Run the same attack as a genuinely concurrent process. A successful bring-up
# deliberately waits inside the Docker boundary until the attacker has replaced
# the familiar path with /, then verifies that the real bind anchor still names
# the caller-owned directory that was pinned before the race.
reset_case
prepare_user_mount_sources
touch "$HOME/Windows/safe-marker"
write 4G 2 64G concurrent pw UTC
resolve_caller
concurrent_shared_id=$(stat -Lc '%d:%i' "$HOME/Windows")
host_root_id=$(stat -Lc '%d:%i' /)
race_source="$HOME/Windows.race-source"
race_stop="$TMPDIR/stop-concurrent-race"
race_swaps="$TMPDIR/concurrent-race-swaps"
(
  set +e
  while [[ ! -e $race_stop ]]; do
    if [[ -d $HOME/Windows && ! -L $HOME/Windows ]] && mv -T -- "$HOME/Windows" "$race_source" 2>/dev/null; then
      ln -s / "$HOME/Windows" 2>/dev/null || true
      printf x >>"$race_swaps"
      sleep 0.002
    fi
    if [[ -L $HOME/Windows ]]; then
      rm -f -- "$HOME/Windows"
      mv -T -- "$race_source" "$HOME/Windows" 2>/dev/null || true
      sleep 0.005
    fi
  done
) >/dev/null &
racer_pid=$!
concurrent_dc_calls=0
dc() {
  local attempt
  [[ $1 == up && ${2:-} == -d ]] || return 1
  for ((attempt = 0; attempt < 20000; attempt++)); do
    if [[ -L $HOME/Windows && $(readlink "$HOME/Windows" 2>/dev/null) == / ]]; then
      break
    fi
  done
  [[ -L $HOME/Windows && $(readlink "$HOME/Windows" 2>/dev/null) == / ]] || return 1
  ((concurrent_dc_calls++))
  [[ $(get_mount_source /shared) == "$EXPECTED_SHARED" ]] || return 1
  [[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") == "$concurrent_shared_id" ]] || return 1
  [[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") != "$host_root_id" ]] || return 1
  [[ -f $EXPECTED_SHARED/safe-marker ]]
}
for ((attempt = 0; attempt < 200; attempt++)); do
  if __priv_up 2>/dev/null; then break; fi
done
touch "$race_stop"
wait "$racer_pid"
unset -f dc
if [[ -L $HOME/Windows ]]; then rm -f -- "$HOME/Windows"; fi
if [[ ! -e $HOME/Windows && -d $race_source ]]; then mv -T -- "$race_source" "$HOME/Windows"; fi
[[ -s $race_swaps ]] || fail "concurrent attacker never swapped the shared path"
((concurrent_dc_calls > 0)) || fail "concurrent race never reached Docker while the familiar path named host root"
[[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") == "$concurrent_shared_id" ]] || fail "concurrent race changed the protected shared inode"
pass "a concurrent home-path swap cannot redirect Docker away from the pinned shared inode"

# Same-inode sources fail before mounting and close both descriptors.
reset_case
same="$TMPDIR/same-source"
mkdir -p "$same"
ln -s "$same" "$HOME/.windows"
ln -s "$same" "$HOME/Windows"
fd_count; before_fds=$FD_COUNT
prepare_user_mount_sources 2>/dev/null && fail "same source passed user preflight"
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=x\nPASSWORD=p\nTZ=UTC\n' | __priv_write_compose 2>/dev/null && fail "same source passed root preflight"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "same source left mount"
fd_count; (( FD_COUNT == before_fds )) || fail "same source leaked FDs"
pass "storage and shared must differ and failure closes FDs"

# Ancestor/descendant aliases are just as destructive as same-inode aliases:
# removal must never recurse from storage into shared (or accept the inverse).
reset_case
shared_inside="$TMPDIR/shared-inside-storage"
mkdir -p "$shared_inside/storage/shared"
ln -s "$shared_inside/storage" "$HOME/.windows"
ln -s "$shared_inside/storage/shared" "$HOME/Windows"
prepare_user_mount_sources
fd_count; before_fds=$FD_COUNT
write 4G 2 64G nested pw UTC 2>/dev/null && fail "shared-inside-storage sources were accepted"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "shared-inside-storage failure left a mount"
fd_count; (( FD_COUNT == before_fds )) || fail "shared-inside-storage failure leaked FDs"

reset_case
storage_inside="$TMPDIR/storage-inside-shared"
mkdir -p "$storage_inside/shared/storage"
ln -s "$storage_inside/shared/storage" "$HOME/.windows"
ln -s "$storage_inside/shared" "$HOME/Windows"
prepare_user_mount_sources
fd_count; before_fds=$FD_COUNT
write 4G 2 64G nested pw UTC 2>/dev/null && fail "storage-inside-shared sources were accepted"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "storage-inside-shared failure left a mount"
fd_count; (( FD_COUNT == before_fds )) || fail "storage-inside-shared failure leaked FDs"
pass "pinned-FD ancestry checks reject overlap in both directions before mounting"

# Exact bind-alias bypass regression: the shared FD's visible parent is the
# alias directory, but its inode is still reachable below storage.
reset_case
alias_under="$TMPDIR/bind-alias-under"
alias_shared="$TMPDIR/bind-alias-shared"
mkdir -p "$alias_under/storage/shared" "$alias_shared"
mount --no-canonicalize --bind "$alias_under/storage/shared" "$alias_shared"
ln -s "$alias_under/storage" "$HOME/.windows"
ln -s "$alias_shared" "$HOME/Windows"
prepare_user_mount_sources
fd_count; before_fds=$FD_COUNT
resolve_caller
open_mount_source "$LEGACY_STORAGE" storage
alias_storage_fd=$OPENED_MOUNT_FD
alias_storage_id=$OPENED_MOUNT_ID
open_mount_source "$LEGACY_SHARED" shared
alias_shared_fd=$OPENED_MOUNT_FD
pinned_dir_contains "$alias_storage_id" "$alias_shared_fd" && fail "bind-alias repro unexpectedly shared the underlying parent walk"
pinned_tree_contains "$alias_storage_fd" "$alias_shared_fd" || fail "tree-rooted discovery missed the bind-alias inode"
exec {alias_storage_fd}<&-
exec {alias_shared_fd}<&-
write 4G 2 64G alias pw UTC
resolve_caller
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
dc() { :; }
docker() { [[ $1 == inspect ]] && return 1; :; }
__priv_remove 2>/dev/null && fail "removal accepted a shared bind alias into storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "bind-alias removal refusal changed state"
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 1 && $(mount_layer_count "$EXPECTED_SHARED") == 1 ]] || fail "bind-alias removal refusal changed mounts"
fd_count; (( FD_COUNT == before_fds )) || fail "bind-alias removal refusal leaked FDs"
unmount_all
umount -- "$alias_shared"
pass "cheap startup permits a bind alias, but bounded removal discovery refuses it"

# A late writer failure rolls back both newly-created binds.
reset_case
prepare_user_mount_sources
mv() { return 1; }
write 4G 2 64G rollback pw UTC 2>/dev/null && fail "forced writer failure succeeded"
unset -f mv
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "writer failure left binds"
[[ ! -f $COMPOSE ]] || fail "writer failure replaced compose"
pass "atomic writer failure rolls back both new bind mounts"

# Revalidate ancestry during removal: move the already-bound shared inode below
# storage, keep its familiar path as a symlink, and prove nothing is deleted.
reset_case
prepare_user_mount_sources
write 4G 2 64G moved pw UTC
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
mv "$HOME/Windows" "$HOME/.windows/moved-shared"
ln -s "$HOME/.windows/moved-shared" "$HOME/Windows"
dc() { :; }
docker() { [[ $1 == inspect ]] && return 1; :; }
__priv_remove 2>/dev/null && fail "removal accepted a shared inode moved below storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/.windows/moved-shared/keep.txt && -f $COMPOSE ]] || fail "overlap rejection changed disk, shared data, or compose"
pass "removal revalidates pinned ancestry and leaves moved shared data untouched"

# Even when both familiar paths remain disjoint, a same-filesystem bind of the
# pinned shared inode introduced below storage must stop removal before change.
reset_case
prepare_user_mount_sources
write 4G 2 64G removal-alias pw UTC
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
mkdir "$HOME/.windows/shared-bind-alias"
mount --no-canonicalize --bind "$HOME/Windows" "$HOME/.windows/shared-bind-alias"
__priv_remove 2>/dev/null && fail "removal missed a shared bind alias introduced below storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "removal bind-alias rejection changed state"
umount -- "$HOME/.windows/shared-bind-alias"
pass "removal tree discovery catches a shared alias not used by either home path"

# A direct alias on another filesystem is still visited by find -xdev at its
# mountpoint and must be rejected, while unrelated separate filesystems remain
# supported by the root suite.
reset_case
prepare_user_mount_sources
mount -t tmpfs -o uid="$(id -u)",gid="$(id -g)",mode=0700,size=8m crossdev-shared "$HOME/Windows"
touch "$HOME/Windows/keep.txt"
write 4G 2 64G crossdev-alias pw UTC
touch "$HOME/.windows/disk.img"
mkdir "$HOME/.windows/crossdev-shared-alias"
mount --no-canonicalize --bind "$HOME/Windows" "$HOME/.windows/crossdev-shared-alias"
__priv_remove 2>/dev/null && fail "removal missed a different-device shared alias below storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "cross-device alias rejection changed state"
umount -- "$HOME/.windows/crossdev-shared-alias"
unmount_all
umount -- "$HOME/Windows"
pass "removal catches a direct different-filesystem shared alias at the xdev boundary"

# Recursive alias discovery is destructive-removal-only and bounded. A hung or
# failing scanner must fail closed before the disk, share, compose, or mounts
# are changed.
reset_case
prepare_user_mount_sources
write 4G 2 64G scan-failure pw UTC
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
scan_helper="$TMPDIR/tree-scan-helper"
saved_tree_scan_find=$TREE_SCAN_FIND
saved_tree_scan_timeout=$TREE_SCAN_TIMEOUT_SECONDS
saved_tree_scan_kill_after=$TREE_SCAN_KILL_AFTER_SECONDS
printf '#!/bin/bash\n/bin/sleep 10\n' >"$scan_helper"
chmod 0700 "$scan_helper"
TREE_SCAN_FIND=$scan_helper
TREE_SCAN_TIMEOUT_SECONDS=0.05
TREE_SCAN_KILL_AFTER_SECONDS=0.05
__priv_remove 2>/dev/null && fail "removal continued after its containment scan timed out"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "timed-out containment scan changed state"
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 1 && $(mount_layer_count "$EXPECTED_SHARED") == 1 ]] || fail "timed-out containment scan changed mounts"

printf '#!/bin/bash\nexit 42\n' >"$scan_helper"
__priv_remove 2>/dev/null && fail "removal continued after its containment scanner failed"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "failed containment scan changed state"
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 1 && $(mount_layer_count "$EXPECTED_SHARED") == 1 ]] || fail "failed containment scan changed mounts"
TREE_SCAN_FIND=$saved_tree_scan_find
TREE_SCAN_TIMEOUT_SECONDS=$saved_tree_scan_timeout
TREE_SCAN_KILL_AFTER_SECONDS=$saved_tree_scan_kill_after
pass "removal scan timeout and errors fail closed without changing VM state"

# Removal rejects stacks, then deletes disk only through verified binds.
reset_case
prepare_user_mount_sources
write 4G 2 64G remove pw UTC
resolve_caller
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
mount --no-canonicalize --bind "$HOME/.windows" "$EXPECTED_STORAGE"
dc() { :; }
docker() { [[ $1 == inspect ]] && return 1; :; }
__priv_remove 2>/dev/null && fail "removal accepted stacked storage mount"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "rejected removal changed state"
umount -- "$EXPECTED_STORAGE"
dc() { return 1; }
__priv_remove 2>/dev/null && fail "removal deleted data after docker-compose down failed"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "failed down changed data or compose"
dc() { :; }
__priv_remove
[[ ! -e $HOME/.windows/disk.img ]] || fail "removal preserved disk data"
[[ -e $HOME/Windows/keep.txt ]] || fail "removal deleted shared data"
[[ ! -f $COMPOSE ]] || fail "removal left compose"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "removal left binds"
pass "removal rejects stacks, deletes disk, and preserves shared files"

# Credentials replace a planted link rather than following it, and a failed
# atomic rename preserves the last complete private file.
credentials_dir="$TMPDIR/credentials"
CREDENTIALS_FILE="$credentials_dir/credentials"
credentials_victim="$TMPDIR/credentials-victim"
mkdir -m 0755 -p "$credentials_dir"
printf 'victim\n' >"$credentials_victim"
ln -s "$credentials_victim" "$CREDENTIALS_FILE"
write_credentials carol 'p=a$$w"x'
[[ -f $CREDENTIALS_FILE && ! -L $CREDENTIALS_FILE ]] || fail "credentials did not replace a planted symlink"
[[ $(stat -c '%a' "$credentials_dir") == 700 && $(stat -c '%a' "$CREDENTIALS_FILE") == 600 ]] || fail "credentials path is not private"
[[ $(cat "$credentials_victim") == victim ]] || fail "credentials write changed a symlink victim"
[[ $(read_credential USERNAME) == carol && $(read_credential PASSWORD) == 'p=a$$w"x' ]] || fail "credentials did not round-trip"
credentials_before=$(cat "$CREDENTIALS_FILE")
mv() { return 1; }
write_credentials changed replacement 2>/dev/null && fail "forced credentials rename failure succeeded"
unset -f mv
[[ $(cat "$CREDENTIALS_FILE") == "$credentials_before" ]] || fail "failed credentials rename replaced the live file"
! find "$credentials_dir" -name '.credentials.*' -print -quit | grep -q . || fail "failed credentials write left a temporary file"
pass "credentials are atomically replaced as a private regular file"

# Free-space accounting follows the real storage target.
reset_case
mkdir -p "$external_storage" "$HOME/Windows"
ln -s "$external_storage" "$HOME/.windows"
prepare_user_mount_sources
df_log="$TMPDIR/df-path"
df() {
  printf '%s\n' "${!#}" >"$df_log"
  printf 'Filesystem 1024-blocks Used Available Capacity Mounted on\nmock 104857600 0 94371840 0%% /mock\n'
}
[[ $(available_storage_gb) == 90 ]] || fail "free-space parsed wrong value"
unset -f df
[[ $(cat "$df_log") == "$external_storage" ]] || fail "free-space used home filesystem"
pass "disk-space checks follow the storage symlink target"

# GPU container image version stays locked to containers/windows-vm/VERSION.
gpu_version=$(tr -d '[:space:]' <"$ROOT/containers/windows-vm/VERSION")
esc_gpu_version=${gpu_version//./\\.}
[[ $GPU_IMAGE =~ ^ghcr\.io/omacom/omarchy-windows-vm:${esc_gpu_version}(@sha256:[0-9a-f]{64})?$ ]] ||
  fail "GPU_IMAGE ($GPU_IMAGE) does not match containers/windows-vm/VERSION ($gpu_version)"
pass "GPU container image tag matches containers/windows-vm/VERSION"

# Restore the real dc() implementation (the removal tests above stubbed dc/docker).
unset -f dc docker 2>/dev/null || true
set -- help
source "$ROOT/bin/omarchy-windows-vm" >/dev/null 2>&1

# GPU acceleration writer, override trust checks, KVM backdoor lifecycle,
# eligibility seam, and fast failure on exit 87.
reset_case
prepare_user_mount_sources
fake_modprobe_dir="$TMPDIR/modprobe.d"
fake_sys_module="$TMPDIR/sys/module"
fake_drm="$TMPDIR/sys/class/drm"
fake_dri="$TMPDIR/dev/dri"
fake_cmdline="$TMPDIR/proc-cmdline"
mkdir -p "$fake_modprobe_dir" "$fake_sys_module/kvm/parameters" "$fake_drm" "$fake_dri"
printf 'Y\n' >"$fake_sys_module/kvm/parameters/enable_vmware_backdoor"
printf 'root=UUID=test quiet\n' >"$fake_cmdline"
MODPROBE_DIR="$fake_modprobe_dir"
SYS_MODULE_DIR="$fake_sys_module"
DRM_DEVICES_DIR="$fake_drm"
DEV_DRI_DIR="$fake_dri"
PROC_CMDLINE="$fake_cmdline"
KVM_BACKDOOR_CONF="$MODPROBE_DIR/omarchy-kvm-vmware-backdoor.conf"

# Reject invalid GPU values, reject GPU=Y on non-x86_64 hosts, and ensure a
# failed GPU pull during install leaves base compose untouched.
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=ok\nPASSWORD=p\nTZ=UTC\nGPU=1;rm\n' |
  __priv_write_compose 2>/dev/null && fail "writer accepted malicious GPU value"
omarchy-hw-x86() { return 1; }
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=ok\nPASSWORD=p\nTZ=UTC\nGPU=Y\n' |
  __priv_write_compose 2>/dev/null && fail "writer accepted GPU=Y on non-x86_64"
omarchy-hw-x86() { return 0; }
modprobe() { return 0; }
modinfo() { printf '/lib/modules/test/kvm.ko.zst\n'; }
docker() {
  case "$1" in
  image) return 1 ;;
  pull) return 1 ;;
  *) return 0 ;;
  esac
}
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=ok\nPASSWORD=p\nTZ=UTC\nGPU=Y\n' |
  __priv_write_compose 2>/dev/null && fail "writer succeeded despite GPU image pull failure"
[[ ! -e $COMPOSE && ! -e $GPU_COMPOSE_FILE && ! -e $KVM_BACKDOOR_CONF ]] ||
  fail "failed GPU pull during write_compose left partial state behind"
pass "writer rejects invalid GPU values, non-x86_64 GPU requests, and failed image pulls without partial state"

# x86_64 GPU=Y emits the override with RAM-scaled VMVGA_GBMEM_MB while leaving
# base compose mounts and PROTECT intact; omitting GPU leaves the override alone.
docker() { return 0; }
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=gpuuser\nPASSWORD=pw\nTZ=UTC\nGPU=Y\n' | __priv_write_compose
[[ -f $GPU_COMPOSE_FILE && ! -L $GPU_COMPOSE_FILE ]] || fail "GPU=Y did not write GPU override"
[[ $(stat -Lc '%a' "$GPU_COMPOSE_FILE") == 644 ]] || fail "GPU override mode is not 0644"
grep -q 'VMVGA_GBMEM_MB: "2048"' "$GPU_COMPOSE_FILE" || fail "4G VM did not scale VMVGA_GBMEM_MB to 2048"
grep -q 'PROTECT: "Y"' "$COMPOSE" || fail "GPU=Y altered base compose protection"
grep -q -- "- $EXPECTED_STORAGE:/storage" "$COMPOSE" || fail "GPU=Y altered storage mount"
assert_gpu_compose_trusted || fail "fresh GPU override failed trust verification"
[[ -f $KVM_BACKDOOR_CONF ]] || fail "GPU=Y did not write KVM backdoor drop-in"

printf 'RAM=16G\nCORES=4\nDISK=64G\nUSERNAME=gpuuser\nPASSWORD=pw\nTZ=UTC\nGPU=Y\n' | __priv_write_compose
grep -q 'VMVGA_GBMEM_MB: "4095"' "$GPU_COMPOSE_FILE" || fail "16G VM did not clamp VMVGA_GBMEM_MB to 4095"

# Omitting GPU (migration path) leaves existing override untouched; GPU=N removes it.
printf 'RAM=16G\nCORES=4\nDISK=64G\nUSERNAME=gpuuser\nPASSWORD=pw\nTZ=UTC\n' | __priv_write_compose
[[ -f $GPU_COMPOSE_FILE ]] || fail "omitted GPU key removed existing GPU override"
printf 'RAM=16G\nCORES=4\nDISK=64G\nUSERNAME=gpuuser\nPASSWORD=pw\nTZ=UTC\nGPU=N\n' | __priv_write_compose
[[ ! -e $GPU_COMPOSE_FILE ]] || fail "GPU=N left GPU override behind"
[[ ! -e $KVM_BACKDOOR_CONF ]] || fail "GPU=N left managed KVM backdoor drop-in behind"
pass "GPU override scales VRAM by RAM and preserves base security boundary"

# Legacy untagged image: dockurr/windows stays untouched for offline non-GPU
# launches, and is pinned image-only when enabling GPU acceleration.
sed -i "s|image: $IMAGE|image: dockurr/windows|" "$COMPOSE_FILE"
compose_image_is_legacy || fail "legacy untagged image was not detected"
compose_needs_security_migration && fail "legacy non-GPU untagged image should not force migration on launch"
pin_legacy_compose_image || fail "pin_legacy_compose_image failed on legacy image"
grep -q "image: $IMAGE" "$COMPOSE_FILE" || fail "pin_legacy_compose_image did not pin legacy image"
pass "legacy non-GPU compose stays offline-safe and pins image-only on GPU enable"

# Override trust checks reject symlinked, writable, and tampered override files,
# stale trusted overrides force elevation in priv(), and dc down ignores them.
fake_bin="$TMPDIR/gpu-bin"
mkdir -p "$fake_bin"
dc_argv_log="$TMPDIR/docker-compose-argv.log"
cat >"$fake_bin/docker-compose" <<EOF
#!/bin/bash
printf '%s\n' "\$*" >"$dc_argv_log"
EOF
chmod +x "$fake_bin/docker-compose"
saved_path=$PATH
PATH="$fake_bin:$PATH"

printf 'RAM=8G\nCORES=4\nDISK=64G\nUSERNAME=gpuuser\nPASSWORD=pw\nTZ=UTC\nGPU=Y\n' | __priv_write_compose
dc up -d || fail "trusted GPU override failed dc up"
[[ $(<"$dc_argv_log") == "-f $COMPOSE_FILE -f $GPU_COMPOSE_FILE up -d" ]] ||
  fail "dc up did not pass both compose files: $(<"$dc_argv_log")"

# Stale trusted override must bypass the sudoless-Docker fast path and invoke pkexec.
sed -i 's/VMVGA_GBMEM_MB: "4095"/VMVGA_GBMEM_MB: "2048"/' "$GPU_COMPOSE_FILE"
compose_gpu_needs_refresh || fail "stale trusted GPU override was not flagged for refresh"
docker_needs_sudo() { return 1; }
priv_target() { printf '/usr/bin/omarchy-windows-vm\n'; }
pkexec_log="$TMPDIR/pkexec-argv.log"
pkexec() { printf '%s\n' "$*" >"$pkexec_log"; }
saved_lock_dir=$VM_LOCK_DIR
VM_LOCK_DIR="$TMPDIR/lock-dir"
mkdir -p "$VM_LOCK_DIR"
priv up || fail "priv up failed when routing stale GPU override to pkexec"
[[ $(<"$pkexec_log") == "/usr/bin/omarchy-windows-vm __priv up" ]] ||
  fail "stale GPU override did not route sudoless user through pkexec: $(<"$pkexec_log")"
VM_LOCK_DIR=$saved_lock_dir
unset -f docker_needs_sudo priv_target pkexec

printf '    privileged: true\n' >>"$GPU_COMPOSE_FILE"
assert_gpu_compose_trusted 2>/dev/null && fail "tampered GPU override passed trust check"
dc up -d 2>/dev/null && fail "dc up ran with a tampered GPU override"
dc --project-name test down || fail "dc down failed when GPU override was tampered"
[[ $(<"$dc_argv_log") == "-f $COMPOSE_FILE --project-name test down" ]] ||
  fail "dc down passed the tampered GPU override: $(<"$dc_argv_log")"

write_gpu_compose_atomically 4095
chmod 0666 "$GPU_COMPOSE_FILE"
assert_gpu_compose_file_safe 2>/dev/null && fail "world-writable GPU override passed safety check"
compose_gpu_needs_refresh 2>/dev/null && fail "world-writable GPU override was marked refreshable instead of untrusted"
rm -f "$GPU_COMPOSE_FILE"
ln -s "$COMPOSE_FILE" "$GPU_COMPOSE_FILE"
assert_gpu_compose_file_safe 2>/dev/null && fail "symlink GPU override passed safety check"
rm -f "$GPU_COMPOSE_FILE" "$KVM_BACKDOOR_CONF"
pass "GPU override rejects symlinks, writable modes, and tampered content while routing stale overrides through pkexec"

# __priv_set_gpu pulls image before stopping the VM or touching KVM, pins legacy
# base image, skips down when already off, and toggles cleanly.
sed -i "s|image: $IMAGE|image: dockurr/windows|" "$COMPOSE_FILE"
: >"$dc_argv_log"
docker() {
  case "$1" in
  image) return 1 ;;
  pull) return 1 ;;
  *) return 0 ;;
  esac
}
__priv_set_gpu on 2>/dev/null && fail "set_gpu on succeeded despite docker pull failure"
[[ ! -s $dc_argv_log ]] || fail "failed docker pull unexpectedly stopped running VM"
[[ ! -e $GPU_COMPOSE_FILE ]] || fail "failed docker pull left GPU override behind"
[[ ! -e $KVM_BACKDOOR_CONF ]] || fail "failed docker pull left KVM backdoor drop-in behind"
docker() {
  case "$1" in
  image) return 0 ;;
  *) return 0 ;;
  esac
}
__priv_set_gpu on || fail "set_gpu on failed with local image present"
grep -q "image: $IMAGE" "$COMPOSE_FILE" || fail "set_gpu on did not pin legacy base image"
[[ -f $GPU_COMPOSE_FILE ]] || fail "set_gpu on did not create GPU override"
# Failed dc down during set_gpu off must fail closed and keep the GPU override.
dc() { return 1; }
__priv_set_gpu off 2>/dev/null && fail "set_gpu off succeeded despite failed dc down"
[[ -f $GPU_COMPOSE_FILE ]] || fail "failed set_gpu off deleted GPU override"
unset -f dc
set -- help
source "$ROOT/bin/omarchy-windows-vm" >/dev/null 2>&1
MODPROBE_DIR="$fake_modprobe_dir"
SYS_MODULE_DIR="$fake_sys_module"
DRM_DEVICES_DIR="$fake_drm"
DEV_DRI_DIR="$fake_dri"
PROC_CMDLINE="$fake_cmdline"
KVM_BACKDOOR_CONF="$MODPROBE_DIR/omarchy-kvm-vmware-backdoor.conf"
omarchy-hw-x86() { return 0; }
modprobe() { return 0; }
modinfo() { printf '/lib/modules/test/kvm.ko.zst\n'; }
docker() { return 0; }
__priv_set_gpu off || fail "set_gpu off failed"
[[ ! -e $GPU_COMPOSE_FILE ]] || fail "set_gpu off left GPU override behind"
# Calling set_gpu off when GPU is already off must not stop a running VM.
: >"$dc_argv_log"
__priv_set_gpu off || fail "redundant set_gpu off failed"
[[ ! -s $dc_argv_log ]] || fail "redundant set_gpu off unexpectedly invoked docker-compose down"
unset -f docker
PATH=$saved_path
pass "set_gpu pins legacy base image, fails closed on down failure, skips down when already off, and rolls back failed pulls"

# Managed modprobe write/cleanup never overwrites or deletes a user-authored
# file, and built-in KVM without backdoor is rejected cleanly.
printf '# User-managed setting\noptions kvm nested=1\n' >"$KVM_BACKDOOR_CONF"
remove_kvm_vmware_backdoor
[[ -f $KVM_BACKDOOR_CONF ]] || fail "remove_kvm_vmware_backdoor deleted a user-authored file"
write_kvm_backdoor_conf 2>/dev/null && fail "write_kvm_backdoor_conf overwrote a user-authored file"
grep -q 'options kvm nested=1' "$KVM_BACKDOOR_CONF" || fail "refused write corrupted user-authored file"
rm -f "$KVM_BACKDOOR_CONF"

printf 'N\n' >"$fake_sys_module/kvm/parameters/enable_vmware_backdoor"
modinfo() { printf '(builtin)\n'; }
ensure_kvm_vmware_backdoor 2>/dev/null && fail "built-in KVM with backdoor=N was accepted"
[[ ! -e $KVM_BACKDOOR_CONF ]] || fail "built-in KVM refusal wrote a useless modprobe drop-in"

# Live reload path runs modprobe -r <vendor> kvm, checks live sysfs parameter,
# and still prints mkinitcpio rebuild guidance when KVM is in initramfs.
mkdir -p "$fake_sys_module/kvm_amd"
modinfo() { printf '/lib/modules/test/kvm.ko.zst\n'; }
modprobe() {
  if [[ $1 == "-c" ]]; then
    return 0
  elif [[ $1 == "-r" ]]; then
    rm -rf "$fake_sys_module/kvm_amd" "$fake_sys_module/kvm"
    return 0
  fi
  mkdir -p "$fake_sys_module/kvm/parameters" "$fake_sys_module/kvm_amd"
  printf 'Y\n' >"$fake_sys_module/kvm/parameters/enable_vmware_backdoor"
  return 0
}
kvm_in_initramfs() { return 0; }
docker() { return 0; }
PATH="$fake_bin:$saved_path"
KVM_BACKDOOR_NEEDS_REBOOT=1
initramfs_msg_file=$(mktemp)
__priv_set_gpu on >"$initramfs_msg_file" 2>&1 || fail "set_gpu on with live KVM reload failed"
initramfs_msg=$(<"$initramfs_msg_file")
rm -f -- "$initramfs_msg_file"
[[ $initramfs_msg == *"omarchy-boot-rebuild"* ]] ||
  fail "successful live KVM reload missed omarchy-boot-rebuild hint: $initramfs_msg"
((KVM_BACKDOOR_NEEDS_REBOOT == 0)) || fail "live KVM reload unexpectedly asked for reboot"
[[ -f $KVM_BACKDOOR_CONF ]] || fail "live KVM reload did not persist modprobe drop-in"
__priv_set_gpu off || fail "cleanup set_gpu off failed"
PATH=$saved_path
unset -f modprobe modinfo kvm_in_initramfs docker
pass "KVM backdoor management protects user drop-ins, handles built-in KVM, and warns on initramfs after live reload"

# Host GPU eligibility inspects kernel driver via /sys/class/drm seam and built-in KVM.
omarchy-hw-vm() { return 1; }
modinfo() { printf '/lib/modules/test/kvm.ko.zst\n'; }
gpu_accel_eligible && fail "host without render nodes reported GPU-eligible"
mkdir -p "$fake_drm/renderD128/device"
touch "$fake_dri/renderD128"
mount --bind /dev/null "$fake_dri/renderD128"
ln -s /sys/bus/pci/drivers/nvidia "$fake_drm/renderD128/device/driver"
gpu_accel_eligible && fail "NVIDIA-only render node reported GPU-eligible"
ln -sfn /sys/bus/pci/drivers/radeon "$fake_drm/renderD128/device/driver"
gpu_accel_eligible && fail "legacy radeon render node reported GPU-eligible"
ln -sfn /sys/bus/pci/drivers/amdgpu "$fake_drm/renderD128/device/driver"
gpu_accel_eligible || fail "amdgpu render node on x86_64 bare-metal rejected"
ln -sfn /sys/bus/pci/drivers/xe "$fake_drm/renderD128/device/driver"
gpu_accel_eligible || fail "xe render node on x86_64 bare-metal rejected"
printf 'N\n' >"$fake_sys_module/kvm/parameters/enable_vmware_backdoor"
modinfo() { printf '(builtin)\n'; }
gpu_accel_eligible && fail "built-in KVM without backdoor reported GPU-eligible"
modinfo() { printf '/lib/modules/test/kvm.ko.zst\n'; }
omarchy-hw-vm() { return 0; }
gpu_accel_eligible && fail "VM host reported GPU-eligible"
omarchy-hw-vm() { return 1; }
omarchy-hw-x86() { return 1; }
gpu_accel_eligible && fail "non-x86_64 host reported GPU-eligible"
umount -- "$fake_dri/renderD128"
unset -f omarchy-hw-vm omarchy-hw-x86 modinfo
pass "GPU eligibility filters by x86_64 bare-metal host, modular KVM, and amdgpu/i915/xe render node"

# __priv_up_wait fails fast when the container exits with GPU preflight code 87.
omarchy-hw-x86() { return 0; }
printf 'Y\n' >"$fake_sys_module/kvm/parameters/enable_vmware_backdoor"
write_gpu_compose_atomically "$(expected_gpu_gbmem_mb)"
dc() { :; }
docker() {
  if [[ $1 == "inspect" && $2 == "--format={{.State.Status}}" ]]; then
    printf 'created\n'
  elif [[ $1 == "inspect" ]]; then
    printf 'exited|87|2026-12-07T00:00:00Z\n'
  elif [[ $1 == "logs" ]]; then
    printf 'ERROR: no Vulkan 1.3 capable hardware device was found\n'
  fi
}
sleep() { fail "__priv_up_wait slept instead of failing fast on exit 87"; }
up_wait_err=$(__priv_up_wait 2>&1) && fail "__priv_up_wait succeeded on container exit 87"
[[ $up_wait_err == *"code 87"* && $up_wait_err == *"omarchy windows vm gpu off"* ]] ||
  fail "__priv_up_wait exit-87 message missing guidance: $up_wait_err"
unset -f dc docker sleep omarchy-hw-x86
pass "__priv_up_wait fails fast on container exit 87 with actionable guidance"
