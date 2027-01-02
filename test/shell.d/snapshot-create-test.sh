#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

snapshot="$ROOT/bin/omarchy-snapshot"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"

cat >"$fake_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$fake_bin/sudo"

cat >"$fake_bin/omarchy-cmd-missing" <<'STUB'
#!/bin/bash
exit 1
STUB
chmod +x "$fake_bin/omarchy-cmd-missing"

cat >"$fake_bin/omarchy-version" <<'STUB'
#!/bin/bash
echo 4.0.0
STUB
chmod +x "$fake_bin/omarchy-version"

printf '#!/bin/bash\necho limine\n' >"$fake_bin/omarchy-boot-backend"
chmod +x "$fake_bin/omarchy-boot-backend"

cat >"$fake_bin/findmnt" <<'STUB'
#!/bin/bash
printf '%s\n' "${TEST_ROOT_FSTYPE:-btrfs}"
STUB
chmod +x "$fake_bin/findmnt"

# Snapper with no configs: list-configs prints only the CSV header.
cat >"$fake_bin/snapper" <<'STUB'
#!/bin/bash
printf 'snapper %s\n' "$*" >>"$TEST_LOG"
if [[ "$*" == *"list-configs"* ]]; then
  if [[ ${TEST_LIST_CONFIGS_FAIL:-0} == 1 ]]; then
    echo "Failure (dbus fatal)" >&2
    exit 1
  fi
  echo "config,subvolume"
fi
STUB
chmod +x "$fake_bin/snapper"

printf 'root=/dev/vda2 rw\n' >"$test_tmp/cmdline-normal"
printf 'rootflags=subvol=@/.snapshots/42/snapshot rw\n' >"$test_tmp/cmdline-snapshot"

expected_no_configs=$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-i18n" snapshot.noConfigs)
[[ -n $expected_no_configs ]] || fail "snapshot.noConfigs resolves from catalog"

# A snapshot that silently creates nothing reads as a successful snapshot, so
# an unconfigured Snapper on Btrfs has to fail loudly instead of passing for a backup.
: >"$test_tmp/calls.log"
set +e
stderr=$(TEST_ROOT_FSTYPE=btrfs OMARCHY_PROC_CMDLINE="$test_tmp/cmdline-normal" TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" \
  bash "$snapshot" create 2>&1 >/dev/null)
status=$?
set -e

(( status != 0 && status != 127 )) || fail "snapshot create fails when Snapper has no configs on Btrfs" "got $status"
grep -qF "$expected_no_configs" <<<"$stderr" ||
  fail "snapshot create reports that no snapshot was created" "$stderr"
! grep -q '^snapper -c .* create ' "$test_tmp/calls.log" ||
  fail "snapshot create does not invent a config to snapshot"
pass "snapshot create fails loudly when Snapper is installed but unconfigured on Btrfs"

# On a non-Btrfs root (e.g. an ext4 cloud VM where Snapper is pulled in by
# omarchy-boot-systemd), unconfigured Snapper exits 127 quietly so unattended
# updates do not abort.
: >"$test_tmp/calls.log"
set +e
stderr=$(TEST_ROOT_FSTYPE=ext4 OMARCHY_PROC_CMDLINE="$test_tmp/cmdline-normal" TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" \
  bash "$snapshot" create 2>&1 >/dev/null)
status=$?
set -e

(( status == 127 )) || fail "snapshot create exits 127 when Snapper has no configs on ext4" "got $status"
[[ -z $stderr ]] || fail "snapshot create stays quiet when Snapper is unconfigured on ext4" "$stderr"
! grep -q '^snapper -c .* create ' "$test_tmp/calls.log" ||
  fail "snapshot create does not invent a config to snapshot on ext4"
pass "snapshot create exits 127 quietly when Snapper is unconfigured on non-Btrfs root"

# An active snapshot boot in /proc/cmdline must fail closed even if findmnt
# reports non-Btrfs.
: >"$test_tmp/calls.log"
set +e
stderr=$(TEST_ROOT_FSTYPE=ext4 OMARCHY_PROC_CMDLINE="$test_tmp/cmdline-snapshot" TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" \
  bash "$snapshot" create 2>&1 >/dev/null)
status=$?
set -e

(( status != 0 && status != 127 )) ||
  fail "snapshot create fails closed when booted into a snapshot even if findmnt reports ext4" "got $status"
grep -qF "$expected_no_configs" <<<"$stderr" ||
  fail "snapshot create reports missing Snapper configs when booted into a snapshot" "$stderr"
! grep -q '^snapper -c .* create ' "$test_tmp/calls.log" ||
  fail "snapshot create does not invent a config to snapshot on snapshot boot"
pass "snapshot create fails closed when booted into a snapshot even if findmnt reports non-Btrfs"

# A failing snapper list-configs must never be mistaken for unconfigured Snapper
# on a non-Btrfs root.
: >"$test_tmp/calls.log"
set +e
TEST_ROOT_FSTYPE=ext4 OMARCHY_PROC_CMDLINE="$test_tmp/cmdline-normal" TEST_LIST_CONFIGS_FAIL=1 TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" \
  bash "$snapshot" create >/dev/null 2>&1
status=$?
set -e

(( status != 0 && status != 127 )) ||
  fail "snapshot create fails closed when snapper list-configs fails on ext4" "got $status"
pass "snapshot create does not mask snapper list-configs failures as exit 127"

cat >"$fake_bin/snapper" <<'STUB'
#!/bin/bash
printf 'snapper %s\n' "$*" >>"$TEST_LOG"
if [[ "$*" == *"list-configs"* ]]; then
  echo "config,subvolume"
  echo "root,/"
elif [[ "$*" == *" create "*" -p" ]]; then
  echo 9
fi
STUB
chmod +x "$fake_bin/snapper"

: >"$test_tmp/calls.log"
TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" \
  bash "$snapshot" create >/dev/null

grep -qFx 'snapper -c root create -c number -d 4.0.0 -p' "$test_tmp/calls.log" ||
  fail "snapshot create snapshots each configured subvolume" "$(cat "$test_tmp/calls.log")"
grep -qFx 'snapper -c root cleanup number' "$test_tmp/calls.log" ||
  fail "snapshot create prunes older snapshots"
pass "snapshot create snapshots every configured Snapper config"

# On systemd-boot an update only goes ahead once its rollback point boots: the
# new root snapshot must have an entry after the sync.
printf '#!/bin/bash\necho systemd-boot\n' >"$fake_bin/omarchy-boot-backend"
printf '#!/bin/bash\nexit 0\n' >"$fake_bin/omarchy-boot-sync"
chmod +x "$fake_bin/omarchy-boot-backend" "$fake_bin/omarchy-boot-sync"
mkdir -p "$test_tmp/store"
touch "$test_tmp/snapper-plugin"
export OMARCHY_BOOT_SYSTEMD_MARKER="$test_tmp/snapper-plugin"
printf 'omarchy\tOmarchy\nsnapshot-9\tSnapshot 9\n' >"$test_tmp/store/entries"
TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" OMARCHY_BOOT_STORE="$test_tmp/store" \
  bash "$snapshot" create >/dev/null 2>&1 || fail "a snapshot with its boot entry succeeds"
printf 'omarchy\tOmarchy\nsnapshot-8\tSnapshot 8\n' >"$test_tmp/store/entries"
if TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" OMARCHY_BOOT_STORE="$test_tmp/store" \
  bash "$snapshot" create >/dev/null 2>&1; then
  fail "a snapshot without a boot entry fails"
fi
pass "on systemd-boot, snapshot create fails unless the new snapshot has a boot entry"

# Between the trial boot and the finish, systemd-boot starts the machine but
# nothing pins snapshots to its boot images yet: the update goes ahead on the
# snapshot Limine lists.
rm "$test_tmp/snapper-plugin"
TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" OMARCHY_BOOT_STORE="$test_tmp/store" \
  bash "$snapshot" create >/dev/null 2>&1 || fail "a snapshot while the switch finishes succeeds without a systemd-boot entry"
unset OMARCHY_BOOT_SYSTEMD_MARKER
printf '#!/bin/bash\necho limine\n' >"$fake_bin/omarchy-boot-backend"
rm "$fake_bin/omarchy-boot-sync"
pass "until the switch finishes, snapshot create needs no systemd-boot entry"

printf '#!/bin/bash\nexit 1\n' >"$fake_bin/omarchy-boot-backend"
printf '#!/bin/bash\ntouch "$TEST_LOG"\n' >"$fake_bin/limine-snapper-restore"
chmod +x "$fake_bin/limine-snapper-restore"
if TEST_LOG="$test_tmp/restored" PATH="$fake_bin:$PATH" bash "$snapshot" restore --cancel; then
  fail "snapshot restore --cancel fails when boot detection fails"
fi
[[ ! -e $test_tmp/restored ]] || fail "a failed backend probe must never turn cancellation into a Limine restore"
pass "snapshot cancellation stops on a boot detection error"

# Snapper being deliberately absent is the one skip that stays quiet, and the
# update has to keep treating it as such.
cat >"$fake_bin/omarchy-cmd-missing" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$fake_bin/omarchy-cmd-missing"

set +e
TEST_LOG="$test_tmp/calls.log" PATH="$fake_bin:$PATH" \
  bash "$snapshot" create >/dev/null 2>&1
status=$?
set -e

(( status == 127 )) || fail "snapshot create exits 127 without snapper" "got $status"
pass "snapshot create keeps the quiet 127 path for systems without snapper"

# The quattro upgrade runs under set -e, so a failed snapshot has to be warned
# past there too or it aborts the whole upgrade at the snapshot step.
grep -qF 'omarchy-snapshot create || (($? == 127))' "$ROOT/bin/omarchy-upgrade-to-quattro" ||
  fail "upgrade ignores only the missing-snapper exit code"
grep -qF 'Continuing the upgrade without a snapshot' "$ROOT/bin/omarchy-upgrade-to-quattro" ||
  fail "upgrade continues past a failed snapshot instead of aborting"
pass "upgrade to quattro survives a failed snapshot without passing it off"
