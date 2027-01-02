#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if [[ -z ${FINISH_SANDBOX:-} ]]; then
  if unshare --user --map-root-user --mount true 2>/dev/null; then
    FINISH_SANDBOX=1 exec unshare --user --map-root-user --mount bash "$0"
  fi
  skip "no unprivileged user namespace; skipping factory reset finish"
  exit 0
fi

test_tmp=$(mktemp -d)
snapshots_bound=0
cleanup() {
  # Drop every bind before removing the tree: the binds pin real directories
  # (/etc, /var/lib, /.snapshots), and removing through them would hit the
  # real files. The degraded scrub below only ever sees these fixtures.
  umount /run/omarchy-system-factory-reset-finish-top 2>/dev/null || true
  umount /etc 2>/dev/null || true
  umount /var/lib 2>/dev/null || true
  if (( snapshots_bound )); then umount /.snapshots 2>/dev/null || true; fi
  umount /run 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup EXIT
mkdir -p "$test_tmp"/{bin,etc,varlib,snapshots,top}
: > "$test_tmp/snapshots/.subvol"

# Disposable /etc, /var/lib, /.snapshots and /run: the worker scrubs accounts
# and machine identity on a degraded reset, and none of that may touch the
# real system.
mount --bind "$test_tmp/etc" /etc
mount --bind "$test_tmp/varlib" /var/lib
if [[ -d /.snapshots ]]; then
  mount --bind "$test_tmp/snapshots" /.snapshots
  snapshots_bound=1
fi
mount -t tmpfs tmpfs /run

cat > "$test_tmp/bin/findmnt" <<'SH'
#!/bin/bash
echo '/dev/mapper/root[/@]'
SH

cat > "$test_tmp/bin/mount" <<'SH'
#!/bin/bash
# mount -o subvolid=5 DEVICE TOP: bind the fixture top level at TOP.
exec /usr/bin/mount --bind "$TEST_TMP/top" "${@: -1}"
SH

cat > "$test_tmp/bin/btrfs" <<'SH'
#!/bin/bash
case "$1 $2" in
  "subvolume show") [[ -e ${@: -1}/.subvol ]] ;;
  "subvolume create") mkdir -p "${@: -1}" && : > "${@: -1}/.subvol" ;;
  "subvolume delete") rm -rf "${@: -1}" ;;
  "subvolume list") : ;;
  *) exit 1 ;;
esac
SH

cat > "$test_tmp/bin/fstrim" <<'SH'
#!/bin/bash
# Never trim the real filesystems from a test.
:
SH

cat > "$test_tmp/bin/userdel" <<'SH'
#!/bin/bash
echo "$*" >> "$TEST_TMP/userdel-calls"
SH
chmod +x "$test_tmp/bin"/*

reset_fixture() {
  find "$test_tmp/etc" -mindepth 1 -delete
  find "$test_tmp/varlib" -mindepth 1 -delete
  rm -rf "$test_tmp/top" "$test_tmp/userdel-calls"
  mkdir -p "$test_tmp/top" "$test_tmp/varlib/omarchy/provisioning" "$test_tmp/etc/systemd/system"
  printf 'root:x:0:0:root:/root:/bin/bash\n' > "$test_tmp/etc/passwd"
  : > "$test_tmp/etc/machine-id"
  : > "$test_tmp/varlib/omarchy/provisioning/wipe-pending"
}

run_finish() {
  local status=0
  out=$(TEST_TMP=$test_tmp PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-system-factory-reset-finish" 2>&1) || status=$?
  return $status
}

tag_of() {
  getfattr --only-values -n user.omarchy.tmp "$1" 2>/dev/null || true
}

# A full reset staged by the current omarchy-system-factory-reset already
# exchanged a fresh tagged @tmp into place (retire_tmp); the worker must leave
# it alone, and the @omarchy-old-* loop takes the retired one.
reset_fixture
top=$test_tmp/top
mkdir -p "$top/@home" "$top/@log" "$top/@tmp" "$top/@omarchy-old-tmp-1"
touch "$top/@home/old-home" "$top/@log/old-log" "$top/@tmp/.subvol" "$top/@tmp/staged-fresh"
touch "$top/@omarchy-old-tmp-1/.subvol" "$top/@omarchy-old-tmp-1/seller-temp"
setfattr -n user.omarchy.tmp -v 1 "$top/@tmp"
chmod 1777 "$top/@tmp"
run_finish || fail "a full reset finishes" "$out"
[[ -e $top/@tmp/staged-fresh ]] || fail "a full reset leaves the staged @tmp untouched" "$(ls -A "$top/@tmp")"
[[ $(tag_of "$top/@tmp") == "1" && $(stat -c %a "$top/@tmp") == 1777 ]] ||
  fail "a full reset keeps the staged @tmp's tag and mode"
[[ ! -e $top/@home/old-home && -e $top/@home/.subvol && ! -e $top/@log/old-log && -e $top/@log/.subvol ]] ||
  fail "@home and @log are still recreated" "$(ls -A "$top")"
[[ ! -e $top/@omarchy-old-tmp-1 ]] || fail "the retired @tmp goes with the @omarchy-old-* loop"
[[ ! -e $test_tmp/varlib/omarchy/provisioning/wipe-pending ]] || fail "the wipe is disarmed"
pass "a full reset leaves the staged tagged @tmp alone and deletes the retired one"

# An untagged @tmp belongs to another installation; retire_tmp left it alone
# when staging, so the worker must not delete it by name either.
reset_fixture
top=$test_tmp/top
mkdir -p "$top/@tmp"
touch "$top/@tmp/.subvol" "$top/@tmp/foreign-file"
run_finish || fail "a full reset with a foreign @tmp finishes" "$out"
[[ -e $top/@tmp/foreign-file && -z $(tag_of "$top/@tmp") ]] ||
  fail "an untagged @tmp survives the wipe untouched" "$(ls -A "$top/@tmp")"
pass "a full reset leaves an untagged @tmp alone"

# No @tmp at all: staging decided nothing needs one, so the worker invents none.
reset_fixture
run_finish || fail "a full reset without @tmp finishes" "$out"
[[ ! -e $test_tmp/top/@tmp ]] || fail "no @tmp is invented when staging left none"
pass "a full reset does not invent an @tmp"

# A degraded reset staged by an older Omarchy never ran retire_tmp, so the
# kept root's tagged @tmp still holds the seller's temp files: empty it, and
# stamp it again so a later reset can tell it is ours.
reset_fixture
printf 'seller:x:1000:1000:seller:/home/seller:/bin/bash\n' >> "$test_tmp/etc/passwd"
: > "$test_tmp/varlib/omarchy/provisioning/wipe-degraded"
top=$test_tmp/top
mkdir -p "$top/@tmp"
touch "$top/@tmp/.subvol" "$top/@tmp/seller-temp"
setfattr -n user.omarchy.tmp -v 1 "$top/@tmp"
chmod 1777 "$top/@tmp"
run_finish || fail "a degraded reset finishes" "$out"
[[ ! -e $top/@tmp/seller-temp && -e $top/@tmp/.subvol ]] || fail "a degraded reset empties the tagged @tmp" "$(ls -A "$top/@tmp")"
[[ $(tag_of "$top/@tmp") == "1" ]] || fail "a degraded reset re-tags the recreated @tmp"
[[ $(stat -c %a "$top/@tmp") == 1777 ]] || fail "a degraded reset restores mode 1777"
grep -q seller "$test_tmp/userdel-calls" || fail "the degraded scrub still runs" "$(cat "$test_tmp/userdel-calls" 2>/dev/null)"
[[ ! -e $test_tmp/varlib/omarchy/provisioning/wipe-degraded ]] || fail "the degraded wipe is disarmed"
pass "a degraded reset empties a tagged @tmp and stamps it again"

# Even on a degraded reset, an untagged @tmp is not ours to empty.
reset_fixture
: > "$test_tmp/varlib/omarchy/provisioning/wipe-degraded"
top=$test_tmp/top
mkdir -p "$top/@tmp"
touch "$top/@tmp/.subvol" "$top/@tmp/foreign-file"
run_finish || fail "a degraded reset with a foreign @tmp finishes" "$out"
[[ -e $top/@tmp/foreign-file ]] || fail "a degraded reset leaves an untagged @tmp alone" "$(ls -A "$top/@tmp")"
pass "a degraded reset leaves an untagged @tmp alone"
