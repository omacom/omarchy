#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Every bind below must stay inside a private mount namespace, root included.
# Run in the caller's own namespace, the fixture would be mounted over the
# host's real /dev/disk and hide its UUID and PARTUUID links from every other
# process, and a run cut short by SIGKILL or power loss would leave it mounted
# there: the EXIT trap cannot run then. Inside a private namespace the kernel
# drops every bind when the last process exits, however the run ends.
if [[ -z ${SCRATCH_TMP_SANDBOX:-} ]]; then
  if (( EUID == 0 )); then
    if unshare --mount --propagation private true 2>/dev/null; then
      SCRATCH_TMP_SANDBOX=1 exec unshare --mount --propagation private bash "$0"
    fi
    skip "no mount namespace; skipping factory reset scratch tmp staging"
    exit 0
  fi
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    SCRATCH_TMP_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping factory reset scratch tmp staging"
  exit 0
fi

test_tmp=$(mktemp -d)
scratch_node=$test_tmp/omarchytest0
root_node=$test_tmp/omarchytest1
devdisk_bound=0
cleanup() {
  # Drop every bind before removing the tree: the binds pin real devices and
  # directories, and removing through them would hit the real files.
  umount "$scratch_node" 2>/dev/null || true
  umount "$root_node" 2>/dev/null || true
  if (( devdisk_bound )); then umount /dev/disk 2>/dev/null || true; fi
  rm -rf "$test_tmp"
}
trap cleanup EXIT
mkdir -p "$test_tmp/top/@/etc" "$test_tmp/next/var/lib/omarchy/provisioning"

# Load the production functions without self-elevation or the reset entrypoint.
awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-system-factory-reset" >"$test_tmp/functions"

# Block device nodes for the present-device scenarios; [[ -b ]] stats them and
# blkid below is a mock, so no real device is ever touched.
mapfile -t real_devs < <(find /dev -type b 2>/dev/null | head -2)
have_device=0
if (( ${#real_devs[@]} > 0 )); then
  : > "$scratch_node"
  : > "$root_node"
  if mount --bind "${real_devs[0]}" "$scratch_node" 2>/dev/null && [[ -b $scratch_node ]] \
    && mount --bind "${real_devs[1]:-${real_devs[0]}}" "$root_node" 2>/dev/null && [[ -b $root_node ]]; then
    have_device=1
  fi
fi

# A fixture /dev/disk so UUID= tokens can resolve to the scratch node.
if [[ -d /dev/disk ]]; then
  mkdir -p "$test_tmp/devdisk/by-uuid"
  if mount --bind "$test_tmp/devdisk" /dev/disk 2>/dev/null; then
    devdisk_bound=1
    ln -s "$scratch_node" "$test_tmp/devdisk/by-uuid/scratch-uuid-2222"
  fi
fi

cat >"$test_tmp/harness" <<'SH'
#!/bin/bash
set -euo pipefail
source "$1/functions"
TOP_MNT=$1/top
PROVISIONING_DIR=/var/lib/omarchy/provisioning
LOG_FILE=$1/log

log() { printf '%s\n' "$1" >>"$LOG_FILE"; }
# Device identity is fixture-controlled through the node paths.
root_device() { printf '%s\n' "$ROOT_NODE"; }
blkid() {
  [[ -z ${BLKID_UUID:-} ]] || printf '%s\n' "$BLKID_UUID"
  return 0
}

stage_scratch_tmp_wipe "$1/next"
SH

run_stage() {
  local status=0
  ROOT_NODE=${1:-$root_node} BLKID_UUID=${2:-} \
    bash "$test_tmp/harness" "$test_tmp" || status=$?
  return $status
}

recorded() {
  cat "$test_tmp/next/var/lib/omarchy/provisioning/tmp-scratch-devices" 2>/dev/null || true
}

reset_fixture() {
  rm -rf "$test_tmp/top" "$test_tmp/next" "$test_tmp/log"
  mkdir -p "$test_tmp/top/@/etc" "$test_tmp/next/var/lib/omarchy/provisioning"
}

root_line='UUID=root-uuid-1111 / btrfs rw,noatime,compress=zstd:1,subvol=/@ 0 0'
tmp_entry() {
  printf 'UUID=%s\t/tmp\tbtrfs\trw,noatime,nosuid,nodev,nofail,subvol=/@tmp\t0\t0\n' "$1"
}

# No fstab at all (the running root has none): a hermetic no-op, so reset
# staging never depends on the machine running the test.
reset_fixture
run_stage || fail "staging without an fstab exits cleanly"
[[ -z $(recorded) ]] || fail "no scratch device is recorded without an fstab"
pass "no fstab means no scratch device staged"

# No /tmp entry, or a foreign one: nothing of omarchy's to wipe.
reset_fixture
printf '%s\n' "$root_line" > "$test_tmp/top/@/etc/fstab"
run_stage || fail "staging without a /tmp entry exits cleanly"
[[ -z $(recorded) ]] || fail "no scratch device is recorded without a /tmp entry"
printf '%s\ntmpfs /tmp tmpfs size=4G 0 0\n' "$root_line" > "$test_tmp/top/@/etc/fstab"
run_stage || fail "staging with a foreign /tmp entry exits cleanly"
[[ -z $(recorded) ]] || fail "a foreign /tmp entry records nothing"
pass "no /tmp entry or a foreign one stages no scratch device"

# The entry on the root disk itself is retire_tmp's job, not the scratch wipe's.
if (( have_device )); then
  reset_fixture
  printf '%s\n%s /tmp btrfs rw,nofail,subvol=/@tmp 0 0\n' "$root_line" "$scratch_node" > "$test_tmp/top/@/etc/fstab"
  run_stage "$scratch_node" || fail "staging a root-disk entry exits cleanly"
  [[ -z $(recorded) ]] || fail "a root-disk /tmp entry records no scratch device"
  pass "a /tmp entry on the root disk is left to retire_tmp"

  # The entry on a secondary disk: the device is recorded for the finish
  # worker, as the fstab token when blkid knows no UUID…
  reset_fixture
  printf '%s\n%s /tmp btrfs rw,nofail,subvol=/@tmp 0 0\n' "$root_line" "$scratch_node" > "$test_tmp/top/@/etc/fstab"
  run_stage || fail "staging a scratch-disk entry exits cleanly"
  [[ $(recorded) == "$scratch_node" ]] || fail "the scratch device token is recorded" "$(recorded)"
  grep -q "staged $scratch_node" "$test_tmp/log" || fail "the staging is logged" "$(cat "$test_tmp/log")"
  pass "a /tmp entry on a secondary disk is staged for the finish worker"

  # …and as UUID= when blkid resolves one, so device-name changes across
  # boots cannot lose the disk.
  reset_fixture
  printf '%s\n%s /tmp btrfs rw,nofail,subvol=/@tmp 0 0\n' "$root_line" "$scratch_node" > "$test_tmp/top/@/etc/fstab"
  run_stage "$root_node" scratch-uuid-2222 || fail "staging with a UUID exits cleanly"
  [[ $(recorded) == "UUID=scratch-uuid-2222" ]] || fail "the device UUID is recorded" "$(recorded)"
  pass "a scratch device is recorded by UUID when blkid resolves one"

  # A UUID= token resolves through /dev/disk/by-uuid to the same scratch node.
  if (( devdisk_bound )); then
    reset_fixture
    printf '%s\n%s\n' "$root_line" "$(tmp_entry scratch-uuid-2222)" > "$test_tmp/top/@/etc/fstab"
    run_stage || fail "staging a UUID= entry exits cleanly"
    [[ $(recorded) == "UUID=scratch-uuid-2222" ]] ||
      fail "a UUID= entry records the scratch device" "$(recorded)"
    pass "a UUID= fstab token resolves to the scratch device"
  fi
else
  skip "no block device to bind; skipping present-device staging scenarios"
fi

# A scratch disk that is not present cannot be recorded for wiping; the reset
# says so in its log instead of failing the staging.
reset_fixture
printf '%s\n%s\n' "$root_line" "$(tmp_entry no-such-uuid-9999)" > "$test_tmp/top/@/etc/fstab"
run_stage || fail "staging a missing scratch disk exits cleanly"
[[ -z $(recorded) ]] || fail "a missing scratch disk records nothing"
[[ $(cat "$test_tmp/log") == *"not present"* ]] || fail "the missing scratch disk is logged" "$(cat "$test_tmp/log")"
pass "a missing scratch disk is logged and skipped, not fatal"
