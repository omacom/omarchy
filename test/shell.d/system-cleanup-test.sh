#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
fake_home="$test_tmp/home"
fake_pkg="$test_tmp/pacman-pkg"
fake_db_lock="$test_tmp/db.lck"
fake_cores="$test_tmp/coredump"
fake_snapper_cfg="$test_tmp/snapper-root"
fake_limine="$test_tmp/limine.conf"
fake_boot_store="$test_tmp/boot-store"
fake_efivars="$test_tmp/efivars"
fake_cmdline="$test_tmp/cmdline"
cmd_log="$test_tmp/commands.log"

mkdir -p \
  "$mock_bin" \
  "$fake_home/.local/share/omarchy.omarchy-upgrade-to-quattro.20261213012553.bak" \
  "$fake_home/.config/discord.bak" \
  "$fake_home/.config/hypr" \
  "$fake_home/.cache/yay/pkg-a" \
  "$fake_home/.cache/go-build/ab" \
  "$fake_home/.npm/_cacache" \
  "$fake_home/.local/share/Trash/files" \
  "$fake_home/.local/share/Trash/info" \
  "$fake_pkg/download-abc123" \
  "$fake_boot_store/restore" \
  "$fake_efivars" \
  "$fake_cores"

printf 'upgrade-backup-data' >"$fake_home/.local/share/omarchy.omarchy-upgrade-to-quattro.20261213012553.bak/pack"
printf 'config-upgrade-bak' >"$fake_home/.config/hypr/hyprland.lua.omarchy-upgrade-to-quattro.20261213012553.bak"
printf 'user-personal-bak' >"$fake_home/.config/discord.bak/keep-me"
printf 'aur-build' >"$fake_home/.cache/yay/pkg-a/build.tar"
printf 'go-obj' >"$fake_home/.cache/go-build/ab/obj"
printf 'npm-obj' >"$fake_home/.npm/_cacache/obj"
printf 'trashed-file' >"$fake_home/.local/share/Trash/files/old.txt"
printf 'trash-meta' >"$fake_home/.local/share/Trash/info/old.txt.trashinfo"
printf 'partial-pkg' >"$fake_pkg/download-abc123/partial.pkg"
head -c 10000 /dev/zero >"$fake_pkg/installed-1.0-1-x86_64.pkg.tar.zst"
head -c 200 /dev/zero >"$fake_pkg/installed-1.0-1-x86_64.pkg.tar.zst.sig"
head -c 20000 /dev/zero >"$fake_pkg/removed-1.0-1-x86_64.pkg.tar.zst"
head -c 30000 /dev/zero >"$fake_pkg/removed-2.0-1-x86_64.pkg.tar.zst"
printf 'core-dump' >"$fake_cores/core.app.1000.zst"
touch "$fake_snapper_cfg"
cat >"$fake_limine" <<'EOF'
/+Omarchy
  //Snapshots
    ///2026-12-13 01:40:02
    ///2026-12-13 01:56:33
EOF
printf 'root=UUID=1234 rootflags=subvol=/.snapshots/2/snapshot quiet\n' >"$fake_cmdline"

# Mock root/system tools so tests never touch real host state or prompt for sudo.
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH

cat >"$mock_bin/paccache" <<'SH'
#!/bin/bash
if [[ ${OMARCHY_TEST_FAIL_PACCACHE:-0} == "1" ]]; then
  echo "paccache: simulated failure" >&2
  exit 127
fi
cache_dir=""
args=("$@")
for (( i = 0; i < ${#args[@]}; i++ )); do
  if [[ ${args[i]} == "-c" && $((i + 1)) -lt ${#args[@]} ]]; then
    cache_dir=${args[i + 1]}
  fi
done
if [[ $* == *"-dvv"* && $* == *"-k1"* ]]; then
  printf '==> Candidate packages:\n%s/installed-1.0-1-x86_64.pkg.tar.zst\n%s/installed-1.0-1-x86_64.pkg.tar.zst.sig\n%s/removed-1.0-1-x86_64.pkg.tar.zst\n\n==> finished dry run: 2 candidates (disk space saved: 29.49 KiB)\n' "$cache_dir" "$cache_dir" "$cache_dir"
elif [[ $* == *"-dvv"* && $* == *"-uk0"* ]]; then
  printf '==> Candidate packages:\n%s/removed-1.0-1-x86_64.pkg.tar.zst\n%s/removed-2.0-1-x86_64.pkg.tar.zst\n\n==> finished dry run: 2 candidates (disk space saved: 48.83 KiB)\n' "$cache_dir" "$cache_dir"
else
  echo "paccache $*" >>"$OMARCHY_TEST_CMD_LOG"
fi
SH

cat >"$mock_bin/journalctl" <<'SH'
#!/bin/bash
if [[ ${1:-} == "--disk-usage" ]]; then
  echo "Archived and active journals take up 250.0M in the file system."
else
  echo "journalctl $*" >>"$OMARCHY_TEST_CMD_LOG"
fi
SH

cat >"$mock_bin/pacman" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-Qdtq" ]]; then
  if [[ ${OMARCHY_TEST_NO_ORPHANS:-0} == "1" ]]; then
    exit 1
  fi
  printf 'orphan-a\norphan-b\n'
elif [[ ${1:-} == "-Qi" ]]; then
  printf 'Name : orphan-a\nInstalled Size : 10.00 MiB\nName : orphan-b\nInstalled Size : 5.00 MiB\n'
else
  echo "pacman $*" >>"$OMARCHY_TEST_CMD_LOG"
fi
SH

cat >"$mock_bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
echo "omarchy-pkg-drop $*" >>"$OMARCHY_TEST_CMD_LOG"
SH

cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo "${OMARCHY_TEST_BOOT_BACKEND:-limine}"
SH

cat >"$mock_bin/snapper" <<'SH'
#!/bin/bash
if [[ $* == *"list"* ]]; then
  printf '%s\n' "${OMARCHY_TEST_SNAPPER_LIST:-number
0
1
2
3}"
else
  echo "snapper $*" >>"$OMARCHY_TEST_CMD_LOG"
fi
SH

cat >"$mock_bin/limine-snapper-sync" <<'SH'
#!/bin/bash
echo "limine-snapper-sync $*" >>"$OMARCHY_TEST_CMD_LOG"
SH

cat >"$mock_bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
echo "omarchy-boot-sync $*" >>"$OMARCHY_TEST_CMD_LOG"
SH

chmod +x "$mock_bin"/*

run_cleanup() {
  HOME="$fake_home" \
    XDG_CONFIG_HOME="$fake_home/.config" \
    XDG_DATA_HOME="$fake_home/.local/share" \
    XDG_CACHE_HOME="$fake_home/.cache" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_CLEANUP_PACMAN_CACHE="$fake_pkg" \
    OMARCHY_CLEANUP_PACMAN_DB_LOCK="$fake_db_lock" \
    OMARCHY_CLEANUP_COREDUMP_DIR="$fake_cores" \
    OMARCHY_CLEANUP_SNAPPER_CONFIG="$fake_snapper_cfg" \
    OMARCHY_CLEANUP_LIMINE_CONF="$fake_limine" \
    OMARCHY_BOOT_STORE="$fake_boot_store" \
    OMARCHY_BOOT_EFIVARS="$fake_efivars" \
    OMARCHY_CLEANUP_PROC_CMDLINE="$fake_cmdline" \
    OMARCHY_TEST_CMD_LOG="$cmd_log" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-system-cleanup" "$@"
}

# 1. Invalid flags and unknown categories fail with exit code 2.
if run_cleanup --bogus >/dev/null 2>&1; then
  fail "unknown flags should be rejected"
fi
if run_cleanup --yes nonexistent >/dev/null 2>&1; then
  fail "unknown cleanup categories should be rejected"
fi
pass "rejects unknown flags and categories"

# 2. --json and --report are read-only, deduplicate combined paccache candidates, and report every reclaimable category.
: >"$cmd_log"
dl_dir_bytes=$(LC_ALL=C du -sb "$fake_pkg/download-abc123" | awk '{print $1}')
expected_pacman_bytes=$((10000 + 200 + 20000 + 30000 + dl_dir_bytes))
json=$(run_cleanup --json)
[[ $(jq -r '.snapper.configured' <<<"$json") == "true" ]] || fail "--json detects snapper config" "$json"
[[ $(jq -r '.snapper.snapshotCount' <<<"$json") == "2" ]] || fail "--json counts limine snapshot entries" "$json"
[[ $(jq -r '.categories[] | select(.id == "pacman") | .bytes' <<<"$json") == "$expected_pacman_bytes" ]] ||
  fail "--json should measure exact combined deduplicated pacman bytes ($expected_pacman_bytes)" "$json"
[[ $(jq -r '.categories[] | select(.id == "journal") | .bytes' <<<"$json") -gt 150000000 ]] || fail "--json reports journal vacuum bytes" "$json"
[[ $(jq -r '.categories[] | select(.id == "orphans") | .bytes' <<<"$json") -gt 15000000 ]] || fail "--json reports orphan package bytes" "$json"
[[ ! -s $cmd_log ]] || fail "--json must not run any mutating command" "$(cat "$cmd_log")"

report=$(run_cleanup --report)
grep -q "Reclaimable items:" <<<"$report" && grep -q "upgrade-backups" <<<"$report" && grep -q "snapshots" <<<"$report" ||
  fail "--report lists disk usage and reclaimable categories" "$report"
[[ ! -s $cmd_log ]] || fail "--report must not run any mutating command" "$(cat "$cmd_log")"

# Zero orphans (pacman -Qdtq exit 1 with empty output) is handled cleanly; failing paccache is not silently skipped.
no_orphan_json=$(OMARCHY_TEST_NO_ORPHANS=1 run_cleanup --json)
[[ $(jq -r '.categories[] | select(.id == "orphans") | .bytes' <<<"$no_orphan_json") == "0" ]] ||
  fail "empty pacman -Qdtq exit 1 should report 0 orphan bytes" "$no_orphan_json"
if OMARCHY_TEST_FAIL_PACCACHE=1 run_cleanup --report >/dev/null 2>&1; then
  fail "failing required command (paccache) must not be silently skipped"
fi
pass "--json and --report scan accurately, deduplicate pacman candidates, and report command failures"

# 2b. Active pacman transaction (db.lck) excludes download-* from estimates and refuses pacman cleanup.
: >"$cmd_log"
touch "$fake_db_lock"
locked_json=$(run_cleanup --json)
[[ $(jq -r '.categories[] | select(.id == "pacman") | .bytes' <<<"$locked_json") == "60200" ]] ||
  fail "active pacman transaction should exclude download-* dirs from estimate" "$locked_json"
[[ $(jq -r '.categories[] | select(.id == "pacman") | .detail' <<<"$locked_json") == *"pacman transaction in progress"* ]] ||
  fail "active pacman transaction should be noted in pacman detail" "$locked_json"
if run_cleanup --yes pacman >/dev/null 2>&1; then
  fail "pacman cleanup must refuse while db.lck exists"
fi
[[ -d $fake_pkg/download-abc123 ]] || fail "active pacman download-* dir must be preserved while db.lck exists"
[[ ! -s $cmd_log ]] || fail "refused pacman cleanup must not run paccache" "$(cat "$cmd_log")"
rm -f "$fake_db_lock"
pass "active pacman transaction (db.lck) protects download-* dirs and refuses pacman cleanup"

# 3. Default --yes cleans safe categories, preserves user backups, and never touches orphans or snapshots.
run_cleanup --yes >/dev/null
[[ ! -e $fake_home/.local/share/omarchy.omarchy-upgrade-to-quattro.20261213012553.bak ]] || fail "upgrade backup dir should be removed"
[[ ! -e $fake_home/.config/hypr/hyprland.lua.omarchy-upgrade-to-quattro.20261213012553.bak ]] || fail "upgrade backup file should be removed"
[[ -f $fake_home/.config/discord.bak/keep-me ]] || fail "unrelated user .bak directory must never be touched"
[[ ! -e $fake_home/.cache/yay ]] || fail "yay cache should be removed"
[[ ! -e $fake_home/.cache/go-build && ! -e $fake_home/.npm/_cacache ]] || fail "dev caches should be removed"
[[ -z $(ls -A "$fake_home/.local/share/Trash/files") && -z $(ls -A "$fake_home/.local/share/Trash/info") ]] || fail "Trash should be emptied"
[[ ! -e $fake_pkg/download-abc123 ]] || fail "aborted pacman download dirs should be removed"
[[ ! -e $fake_cores/core.app.1000.zst ]] || fail "coredumps should be removed"
grep -q "^paccache -rk1 -c $fake_pkg$" "$cmd_log" && grep -q "^paccache -ruk0 -c $fake_pkg$" "$cmd_log" ||
  fail "pacman cleanup should run paccache -rk1 and -ruk0" "$(cat "$cmd_log")"
grep -q "^journalctl --rotate --vacuum-size=100M$" "$cmd_log" || fail "journal cleanup should rotate and vacuum to 100M" "$(cat "$cmd_log")"
! grep -q "^omarchy-pkg-drop " "$cmd_log" || fail "default --yes must not remove orphan packages" "$(cat "$cmd_log")"
! grep -q "^snapper " "$cmd_log" || fail "default --yes must not delete snapshots" "$(cat "$cmd_log")"
pass "default --yes cleans safe caches and upgrade backups without touching user backups, orphans, or snapshots"

# 4. Explicit orphans cleanup uses omarchy-pkg-drop.
: >"$cmd_log"
run_cleanup --yes orphans >/dev/null
grep -qx "omarchy-pkg-drop orphan-a orphan-b" "$cmd_log" || fail "orphans cleanup should call omarchy-pkg-drop" "$(cat "$cmd_log")"
pass "orphans cleanup delegates to omarchy-pkg-drop"

# 5. Explicit snapshots cleanup protects snapshot 0 and the booted snapshot, then syncs the active boot backend.
: >"$cmd_log"
run_cleanup --yes snapshots >/dev/null
grep -qx "snapper -c root delete 1 3" "$cmd_log" || fail "snapshots cleanup must skip 0 and booted snapshot 2" "$(cat "$cmd_log")"
grep -qx "limine-snapper-sync " "$cmd_log" || fail "limine backend should run limine-snapper-sync" "$(cat "$cmd_log")"

: >"$cmd_log"
OMARCHY_TEST_BOOT_BACKEND=systemd-boot run_cleanup --yes snapshots >/dev/null
grep -qx "snapper -c root delete 1 3" "$cmd_log" || fail "systemd-boot snapshots cleanup must skip 0 and booted snapshot 2" "$(cat "$cmd_log")"
grep -qx "omarchy-boot-sync sync" "$cmd_log" || fail "systemd-boot backend should run omarchy-boot-sync sync" "$(cat "$cmd_log")"

# 6. Armed systemd-boot one-shot entries (Secure Boot .conf and UKI entries) and pending restores are protected.
write_efivar() {
  local name=$1 value=$2
  python3 -c '
import sys
path, val = sys.argv[1], sys.argv[2]
with open(path, "wb") as f:
    f.write(b"\x07\x00\x00\x00" + val.encode("utf-16le") + b"\x00\x00")
' "$fake_efivars/$name-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f" "$value"
}

printf 'snapshot-12\tomarchy-test-img-snapshot-12.conf\tSnapshot 12\n' >"$fake_boot_store/entries"
write_efivar LoaderEntryOneShot "omarchy-test-img-snapshot-12.conf"
: >"$cmd_log"
OMARCHY_TEST_BOOT_BACKEND=systemd-boot OMARCHY_TEST_SNAPPER_LIST=$'number\n0\n1\n2\n3\n12' run_cleanup --yes snapshots >/dev/null
grep -qx "snapper -c root delete 1 3" "$cmd_log" || fail "armed Secure Boot snapshot 12 must not be deleted" "$(cat "$cmd_log")"

# Also protect a UKI snapshot entry whose filename does not embed the snapshot number, via $STORE/entries.
printf 'snapshot-3\tomarchy-test-img.efi\tSnapshot 3\n' >"$fake_boot_store/entries"
write_efivar LoaderEntryOneShot "omarchy-test-img.efi"
: >"$cmd_log"
OMARCHY_TEST_BOOT_BACKEND=systemd-boot run_cleanup --yes snapshots >/dev/null
grep -qx "snapper -c root delete 1" "$cmd_log" || fail "armed UKI snapshot 3 must not be deleted" "$(cat "$cmd_log")"
rm -f "$fake_efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"

# Also protect a snapshot staged for a pending restore.
printf 'STATE=pending\nSOURCE=3\n' >"$fake_boot_store/restore/journal"
: >"$cmd_log"
OMARCHY_TEST_BOOT_BACKEND=systemd-boot run_cleanup --yes snapshots >/dev/null
grep -qx "snapper -c root delete 1" "$cmd_log" || fail "pending restore snapshot 3 must not be deleted" "$(cat "$cmd_log")"
rm -f "$fake_boot_store/restore/journal"
pass "snapshots cleanup protects snapshot 0, booted, armed one-shot, and pending-restore snapshots and syncs the boot loader"
