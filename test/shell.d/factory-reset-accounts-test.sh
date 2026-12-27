#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID != 0 )); then
  if unshare --user --map-root-user true 2>/dev/null; then
    exec unshare --user --map-root-user bash "$0"
  fi
  skip "no unprivileged user namespace; skipping factory account cleanup"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Load the production functions without self-elevation or the reset entrypoint.
awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-system-factory-reset" >"$test_tmp/functions"

cat >"$test_tmp/reset" <<'SH'
#!/bin/bash
set -euo pipefail
source "$1/functions"
TOP_MNT="$2"
ESP_MNT="$2/esp-mount"
NEXT_NAME=@omarchy-reset-next
PROVISIONING_DIR=/var/lib/omarchy/provisioning
LOG_FILE="$TOP_MNT/reset.log"

log() { printf '%s\n' "$1" >>"$LOG_FILE"; }
fail() { log "$1"; exit 1; }

# Account tools are real. Only snapshots, boot rebuilding, and system services
# are replaced: all writes stay inside this test's disposable directory.
btrfs() {
  if [[ $1 == "subvolume" && $2 == "snapshot" ]]; then
    mkdir -p "$4"
    cp -a "$3/." "$4/"
  elif [[ $1 == "property" ]]; then
    printf '%s\n' "$6" >"$4/read-only"
  elif [[ $1 == "subvolume" && $2 == "delete" ]]; then
    command rm -rf "${@: -1}"
  else
    return 1
  fi
}
systemd-id128() { printf '%032d\n' 1; }
install_provisioning_units() { :; }
encrypted_install() { return 1; }
rebuild_next_boot() { touch "$TOP_MNT/rebuilt"; }
commit_next_boot() { :; }
sync() { :; }

userdel() {
  [[ ${FAIL_COMMAND:-} == "userdel" && $2 == "$FAIL_ROOT" ]] && return 42
  command userdel "$@"
}
usermod() {
  [[ ${FAIL_COMMAND:-} == "usermod" && $2 == "$FAIL_ROOT" ]] && return 42
  command usermod "$@"
}
rm() {
  [[ ${FAIL_COMMAND:-} == "rm" && $* == *"$FAIL_ROOT/etc/shadow-"* ]] && return 42
  command rm "$@"
}
# FAIL_MV is a pattern for the source of the renames that should fail.
mv() {
  [[ -n ${FAIL_MV:-} && $1 == $FAIL_MV ]] && return 42
  command mv "$@"
}

# The production cleanup trap runs as it would on the real top-level mount.
mountpoint() { [[ ${*: -1} == "$TOP_MNT" ]]; }
umount() { :; }
trap cleanup EXIT

stage_full_reset
SH

make_fixture() {
  local top="$1" root_hash="${2:-original-root-hash}"
  local factory="$top/@factory"
  mkdir -p "$top/@" "$factory/etc" "$factory/home/seller" \
    "$factory/usr/bin" "$factory/usr/share/omarchy/install/provisioning"
  touch "$top/@/old-system" "$factory/home/seller/private-file" \
    "$factory/usr/share/omarchy/install/provisioning/omarchy-provision-owner.service"
  printf '#!/bin/bash\n' >"$factory/usr/bin/omarchy-provision-owner"
  chmod +x "$factory/usr/bin/omarchy-provision-owner"
  printf 'true\n' >"$factory/read-only"
  cat >"$factory/etc/passwd" <<'EOF'
root:x:0:0:root:/root:/bin/bash
daemon:x:1:1:daemon:/:/usr/bin/nologin
seller:x:1000:1000:Seller:/home/seller:/bin/bash
EOF
  printf 'root:%s:20000:0:99999:7:::\ndaemon:*:20000:0:99999:7:::\nseller:original-user-hash:20000:0:99999:7:::\n' \
    "$root_hash" >"$factory/etc/shadow"
  printf 'root:x:0:\ndaemon:x:1:\nseller:x:1000:\nwheel:x:998:seller\n' >"$factory/etc/group"
  printf 'root:!::\ndaemon:!::\nseller:!::\nwheel:!::seller\n' >"$factory/etc/gshadow"
  printf 'USERGROUPS_ENAB yes\n' >"$factory/etc/login.defs"
  printf 'seller:100000:65536\n' >"$factory/etc/subuid"
  printf 'seller:100000:65536\n' >"$factory/etc/subgid"
  chmod 600 "$factory/etc/"{shadow,gshadow}
  for file in passwd shadow group gshadow subuid subgid; do
    cp "$factory/etc/$file" "$factory/etc/$file-"
  done
}

assert_scrubbed() {
  local root="$1" file
  [[ $(awk -F: '$1 == "root" { print $2 }' "$root/etc/shadow") == "!" ]] ||
    fail "reset erases the root hash while keeping the account locked"
  ! grep -q 'original-.*-hash\|seller' "$root/etc/"{passwd,shadow,group,gshadow} ||
    fail "reset removes seller account credentials and group membership"
  [[ ! -e $root/home/seller ]] || fail "reset removes the seller's baseline home"
  grep -q '^daemon:\*:' "$root/etc/shadow" || fail "reset preserves service accounts"
  [[ $(stat -c '%a' "$root/etc/shadow") == "600" ]] || fail "shadow stays private"
  for file in passwd shadow group gshadow subuid subgid; do
    [[ ! -e $root/etc/$file- ]] || fail "reset removes the $file backup"
  done
}

for scenario in normal locked; do
  top="$test_tmp/$scenario"
  if [[ $scenario == "locked" ]]; then
    make_fixture "$top" '!'
  else
    make_fixture "$top"
  fi
  bash "$test_tmp/reset" "$test_tmp" "$top" || fail "$scenario reset stages successfully"
  assert_scrubbed "$top/@factory"
  assert_scrubbed "$top/@"
  [[ $(cat "$top/@factory/read-only") == "true" ]] || fail "baseline returns to read-only"
  [[ -f $top/@/var/lib/omarchy/provisioning/pending && -f $top/rebuilt ]] ||
    fail "reset reaches provisioning after cleanup"

  bash "$test_tmp/reset" "$test_tmp" "$top" || fail "$scenario reset can be repeated"
  assert_scrubbed "$top/@factory"
  assert_scrubbed "$top/@"
  pass "$scenario reset scrubs both roots, preserves service accounts, and can be repeated"
done

for target in @omarchy-reset-next @factory; do
  for command in userdel usermod rm; do
    top="$test_tmp/fail-$target-$command"
    make_fixture "$top"
    if FAIL_COMMAND="$command" FAIL_ROOT="$top/$target" bash "$test_tmp/reset" "$test_tmp" "$top"; then
      fail "reset accepted failed $command in $target"
    fi
    [[ -f $top/@/old-system && ! -e $top/rebuilt ]] ||
      fail "failed cleanup must not activate or rebuild the reset system"
    [[ $(cat "$top/@factory/read-only") == "true" ]] ||
      fail "failed cleanup must leave the baseline read-only"
    pass "failed $command in $target aborts reset before activation"
  done
done

top="$test_tmp/fail-activate"
make_fixture "$top"
if FAIL_MV="$top/@omarchy-reset-next" bash "$test_tmp/reset" "$test_tmp" "$top"; then
  fail "reset accepted a failed activation"
fi
[[ -f $top/@/old-system ]] && ! compgen -G "$top/@omarchy-old-*" >/dev/null ||
  fail "a failed activation puts the running root back as @"
[[ ! -e $top/@omarchy-reset-next ]] || fail "a failed activation discards the staged root"
pass "a failed activation puts the running root back"

top="$test_tmp/fail-activate-and-restore"
make_fixture "$top"
if FAIL_MV="$top/@omarchy-*" bash "$test_tmp/reset" "$test_tmp" "$top"; then
  fail "reset accepted a failed activation"
fi
[[ ! -e $top/@ && -d $top/@omarchy-reset-next ]] && compgen -G "$top/@omarchy-old-*/old-system" >/dev/null ||
  fail "with no @ left, cleanup keeps both the running and the staged root"
pass "a root switch that cannot be undone keeps both roots for recovery"

# Staging a reset copies the running package's wipe finisher into the reset
# root, so an older @factory snapshot still runs the current wipe logic.
stage_next="$test_tmp/stage-next"
mkdir -p "$stage_next/usr/bin" "$stage_next/usr/share/omarchy/install/provisioning"
printf '#!/bin/bash\necho stale-factory-finisher\n' >"$stage_next/usr/bin/omarchy-system-factory-reset-finish"
chmod +x "$stage_next/usr/bin/omarchy-system-factory-reset-finish"
touch "$stage_next/usr/share/omarchy/install/provisioning/omarchy-provision-owner.service" \
  "$stage_next/usr/share/omarchy/install/provisioning/omarchy-system-factory-reset-finish.service"
bash -c '
  set -euo pipefail
  source "$1/functions"
  OMARCHY_PATH="$2"
  PACKAGED_FINISH_PATH="$2/bin/omarchy-system-factory-reset-finish"
  fail() { echo "$1" >&2; exit 1; }
  install_provisioning_units "$3" "$3/usr/share/omarchy/install/provisioning"
' _ "$test_tmp" "$ROOT" "$stage_next"
cmp -s "$ROOT/bin/omarchy-system-factory-reset-finish" "$stage_next/usr/bin/omarchy-system-factory-reset-finish" ||
  fail "reset stages the current packaged wipe finisher into the reset root"
pass "reset stages the current packaged wipe finisher into the reset root"

# First-boot wipe finisher: recreates @pkg, deletes extra top-level subvolumes
# such as @projects, and keeps @, @factory, and any fstab-mounted boot store.
awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-system-factory-reset-finish" >"$test_tmp/finish-functions"

run_finish() {
  local top="$1" prov="$2" fstab="$3" systemd_dir="$4"
  bash -c '
    set -uo pipefail
    source "$1/finish-functions"
    PROVISIONING_DIR="$3"
    TOP_MNT="$2"
    FSTAB_PATH="$4"
    SYSTEMD_UNIT_DIR="$5"
    root_device() { echo /dev/mock; }
    mount() { return 0; }
    umount() { return 0; }
    rmdir() { return 0; }
    fstrim() { return 0; }
    repair_snapshots_dir() { return 0; }
    blkid() {
      if [[ ${1:-} == "-t" && ${2:-} == "LABEL=omarchy-root" ]]; then
        echo "1111-2222"
        return 0
      fi
      return 1
    }
    find() {
      [[ -d "$1/my data" ]] && printf "%s\0" "$1/my data"
    }
    btrfs() {
      case "$1 $2" in
        "inspect-internal rootid")
          case ${3##*/} in
            @projects) echo "${PROJECT_ID:-270}" ;;
            @by-label) echo 271 ;;
            "@my data") echo 273 ;;
            @by-id) echo 265 ;;
            @by-dev-uuid) echo 274 ;;
            *) return 1 ;;
          esac
          ;;
        "subvolume delete")
          local target="${@: -1}"
          [[ -n ${FAIL_DELETE:-} && $(basename "$target") == "$FAIL_DELETE" ]] && return 1
          [[ ! -d "$target/my data" ]] || return 1
          command rm -rf "$target"
          ;;
        "subvolume create")
          mkdir -p "${@: -1}"
          ;;
        "subvolume show")
          local target="${@: -1}"
          [[ -d $target && $(basename "$target") != "plain-dir" ]]
          ;;
        "subvolume list")
          [[ ${3:-} == "-o" ]] && return 0
          cat <<EOF
ID 256 gen 10 top level 5 path @
ID 265 gen 12 top level 5 path @by-id
ID 270 gen 14 top level 5 path @projects
EOF
          ;;
        "property set")
          return 0
          ;;
        *) return 1 ;;
      esac
    }
    main
  ' _ "$test_tmp" "$top" "$prov" "$fstab" "$systemd_dir"
}

finish_top="$test_tmp/finish-top"
finish_prov="$test_tmp/finish-prov"
finish_fstab="$test_tmp/finish-fstab"
finish_systemd="$test_tmp/finish-systemd"
mkdir -p "$finish_top/@" "$finish_top/@factory" "$finish_top/@home/seller" \
  "$finish_top/@log/old" "$finish_top/@pkg" "$finish_top/@projects" \
  "$finish_top/@projects/my data" "$finish_top/data" "$finish_top/@added-later" "$finish_top/@by-label" \
  "$finish_top/@omarchy-boot" "$finish_top/@omarchy-boot-next" \
  "$finish_top/@omarchy-old-1234" \
  "$finish_top/@my data" "$finish_top/@by-id" "$finish_top/@by-dev-uuid" \
  "$finish_prov" "$finish_systemd/sysinit.target.wants"
printf 'seller-home\n' >"$finish_top/@home/seller/notes.txt"
printf 'old-log\n' >"$finish_top/@log/old/journal"
printf 'cowsay\n' >"$finish_top/@pkg/cowsay-3.8.4-1-any.pkg.tar.zst"
printf 'previous-owner-notes\n' >"$finish_top/@projects/notes.txt"
printf 'post-preview\n' >"$finish_top/@added-later/keep"
printf 'label-data\n' >"$finish_top/@by-label/keep"
printf 'boot-store\n' >"$finish_top/@omarchy-boot/state"
printf 'recovery-boot-store\n' >"$finish_top/@omarchy-boot-next/state"
printf 'spaced-data\n' >"$finish_top/@my data/keep"
printf 'by-id-data\n' >"$finish_top/@by-id/keep"
printf 'by-dev-uuid-data\n' >"$finish_top/@by-dev-uuid/keep"
touch "$finish_prov/wipe-pending" \
  "$finish_systemd/omarchy-system-factory-reset-finish.service" \
  "$finish_systemd/sysinit.target.wants/omarchy-system-factory-reset-finish.service"
printf '%s\n' "270 @projects" "271 @by-label" "272 @omarchy-boot-next" \
  "273 @my data" "265 @by-id" "274 @by-dev-uuid" >"$finish_prov/wipe-extra-subvolumes"
cat >"$finish_fstab" <<'EOF'
UUID=1111-2222 / btrfs rw,subvol=/@ 0 0
UUID=1111-2222 /home btrfs rw,subvol=/@home 0 0
UUID=1111-2222 /var/log btrfs rw,subvol=/@log 0 0
UUID=1111-2222 /var/cache/pacman/pkg btrfs rw,subvol=/@pkg 0 0
UUID=1111-2222 /var/lib/omarchy/boot btrfs rw,subvol=/@omarchy-boot 0 0
UUID=1111-2222 /srv/spaced btrfs rw,subvol=/@my\040data 0 0
UUID=1111-2222 /srv/by-id btrfs rw,subvolid=265 0 0
/dev/disk/by-uuid/1111-2222 /srv/by-dev-uuid btrfs rw,subvol=/@by-dev-uuid 0 0
LABEL=omarchy-root /srv/by-label btrfs rw,subvol=/@by-label 0 0
UUID=other-disk /mnt/external btrfs rw,subvolid=270 0 0
EOF

run_finish "$finish_top" "$finish_prov" "$finish_fstab" "$finish_systemd" >/dev/null ||
  fail "factory wipe finisher completes on a layout with @pkg and extra subvolumes"
[[ -d $finish_top/@ && -d $finish_top/@factory && -d $finish_top/@home && -d $finish_top/@log && -d $finish_top/@pkg ]] ||
  fail "factory wipe preserves core subvolumes and recreates @home, @log, and @pkg"
[[ ! -e $finish_top/@pkg/cowsay-3.8.4-1-any.pkg.tar.zst ]] ||
  fail "factory wipe empties @pkg by recreating it"
[[ ! -e $finish_top/@projects ]] ||
  fail "factory wipe deletes confirmed extra top-level subvolumes"
[[ -d $finish_top/data ]] || fail "nested deletion must stay below the confirmed subvolume"
[[ -f $finish_top/@added-later/keep ]] ||
  fail "factory wipe preserves unconfirmed subvolumes added after the preview"
[[ -f $finish_top/@by-label/keep ]] ||
  fail "factory wipe preserves fstab subvolumes referenced by LABEL= for the root filesystem"
[[ -f $finish_top/@omarchy-boot/state && -f $finish_top/@omarchy-boot-next/state ]] ||
  fail "factory wipe preserves both @omarchy-boot and @omarchy-boot-next recovery stores"
[[ -f "$finish_top/@my data/keep" ]] ||
  fail "factory wipe preserves fstab subvolumes with octal-escaped spaces"
[[ -f "$finish_top/@by-id/keep" ]] ||
  fail "factory wipe preserves fstab subvolumes mounted by subvolid"
[[ -f "$finish_top/@by-dev-uuid/keep" ]] ||
  fail "factory wipe preserves fstab subvolumes referenced via /dev/disk/by-uuid"
[[ ! -e $finish_prov/wipe-pending ]] ||
  fail "factory wipe clears wipe-pending after completing"
[[ ! -e $finish_systemd/omarchy-system-factory-reset-finish.service && ! -e $finish_systemd/sysinit.target.wants/omarchy-system-factory-reset-finish.service ]] ||
  fail "factory wipe removes its own systemd unit from SYSTEMD_UNIT_DIR"
pass "factory wipe recreates @pkg, removes extra top-level subvolumes, and preserves factory subvolumes"

# Failing to delete an extra top-level subvolume aborts with wipe-pending intact
# so the wipe retries instead of handing over the previous owner's files.
finish_fail_top="$test_tmp/finish-fail-top"
finish_fail_prov="$test_tmp/finish-fail-prov"
finish_fail_systemd="$test_tmp/finish-fail-systemd"
mkdir -p "$finish_fail_top/@" "$finish_fail_top/@factory" "$finish_fail_top/@home" \
  "$finish_fail_top/@log" "$finish_fail_top/@pkg" "$finish_fail_top/@projects" \
  "$finish_fail_prov" "$finish_fail_systemd"
touch "$finish_fail_prov/wipe-pending"
mkdir "$finish_fail_top/plain-dir"
printf '%s\n' "270 plain-dir" >"$finish_fail_prov/wipe-extra-subvolumes"
status=0
run_finish "$finish_fail_top" "$finish_fail_prov" "$finish_fstab" "$finish_fail_systemd" >/dev/null || status=$?
(( status == 1 )) && [[ -d $finish_fail_top/plain-dir && -f $finish_fail_prov/wipe-pending ]] ||
  fail "factory wipe must stop if a directory replaced the confirmed subvolume"

printf '%s\n' "270 @projects" >"$finish_fail_prov/wipe-extra-subvolumes"
status=0
PROJECT_ID=280 run_finish "$finish_fail_top" "$finish_fail_prov" "$finish_fstab" "$finish_fail_systemd" >/dev/null || status=$?
(( status == 1 )) && [[ -d $finish_fail_top/@projects && -f $finish_fail_prov/wipe-pending ]] ||
  fail "factory wipe must stop if a different subvolume replaced the confirmed one"
pass "factory wipe refuses a replacement with the same name"

status=0
FAIL_DELETE=@projects run_finish "$finish_fail_top" "$finish_fail_prov" "$finish_fstab" "$finish_fail_systemd" >/dev/null || status=$?
(( status == 1 )) ||
  fail "factory wipe must abort cleanly (exit 1, got $status) when an extra top-level subvolume cannot be deleted"
[[ -d $finish_fail_top/@ ]] ||
  fail "failed extra subvolume deletion must not touch @"
[[ -f $finish_fail_prov/wipe-pending ]] ||
  fail "failed extra subvolume deletion keeps wipe-pending armed for retry"
pass "failed extra subvolume deletion aborts and keeps wipe-pending armed"

# An unresolvable fstab device spec (e.g. a LABEL= blkid cannot map to a UUID)
# makes filesystem identity uncertain, so the finisher aborts before wiping.
uncertain_top="$test_tmp/uncertain-top"
uncertain_prov="$test_tmp/uncertain-prov"
uncertain_fstab="$test_tmp/uncertain-fstab"
uncertain_systemd="$test_tmp/uncertain-systemd"
mkdir -p "$uncertain_top/@" "$uncertain_top/@factory" "$uncertain_top/@home" \
  "$uncertain_top/@log" "$uncertain_top/@pkg" "$uncertain_top/@projects" "$uncertain_top/@srv" \
  "$uncertain_prov" "$uncertain_systemd"
touch "$uncertain_prov/wipe-pending"
printf '%s\n' "270 @projects" "271 @srv" >"$uncertain_prov/wipe-extra-subvolumes"
cat >"$uncertain_fstab" <<'EOF'
UUID=1111-2222 / btrfs rw,subvol=/@ 0 0
LABEL=unresolved-root /srv btrfs rw,subvol=/@srv 0 0
EOF
status=0
run_finish "$uncertain_top" "$uncertain_prov" "$uncertain_fstab" "$uncertain_systemd" >/dev/null || status=$?
(( status == 1 )) ||
  fail "factory wipe must abort (exit 1, got $status) when an fstab device cannot be resolved"
[[ -d $uncertain_top/@projects && -d $uncertain_top/@srv && -f $uncertain_prov/wipe-pending ]] ||
  fail "uncertain fstab identity stops before deleting extra subvolumes and keeps wipe-pending"
pass "uncertain fstab device identity aborts before deleting extra subvolumes"

# retire_boot_store keeps the fresh store under both pre-exchange and
# post-exchange rename failures and only deletes the stale store.
boot_pre_top="$test_tmp/boot-pre-top"
mkdir -p "$boot_pre_top/@/var/lib/omarchy/provisioning" \
  "$boot_pre_top/@omarchy-boot" "$boot_pre_top/@omarchy-boot-next"
printf 'old\n' >"$boot_pre_top/@omarchy-boot/tag"
printf 'fresh\n' >"$boot_pre_top/@omarchy-boot-next/tag"
bash -c '
  set -euo pipefail
  source "$1/functions"
  TOP_MNT="$2"
  PROVISIONING_DIR=/var/lib/omarchy/provisioning
  LOG_FILE="$1/boot-pre.log"
  log() { :; }
  boot_store() { echo /nonexistent-boot-store; }
  boots_systemd_boot() { return 0; }
  umount() { return 0; }
  sync() { return 0; }
  mv() { return 1; }
  btrfs() { command rm -rf "${@: -1}"; }
  retire_boot_store
' _ "$test_tmp" "$boot_pre_top"
[[ $(<"$boot_pre_top/@omarchy-boot-next/tag") == "fresh" ]] ||
  fail "pre-exchange boot store failure preserves the fresh @omarchy-boot-next"

boot_post_top="$test_tmp/boot-post-top"
mkdir -p "$boot_post_top/@/var/lib/omarchy/provisioning" \
  "$boot_post_top/@omarchy-boot" "$boot_post_top/@omarchy-boot-next"
printf 'old\n' >"$boot_post_top/@omarchy-boot/tag"
printf 'fresh\n' >"$boot_post_top/@omarchy-boot-next/tag"
bash -c '
  set -euo pipefail
  source "$1/functions"
  TOP_MNT="$2"
  PROVISIONING_DIR=/var/lib/omarchy/provisioning
  LOG_FILE="$1/boot-post.log"
  log() { :; }
  boot_store() { echo /nonexistent-boot-store; }
  boots_systemd_boot() { return 0; }
  umount() { return 0; }
  sync() { return 0; }
  mv() {
    if [[ $1 == "-T" && $2 == "--exchange" ]]; then
      command mv "$3" "$3.swap"
      command mv "$4" "$3"
      command mv "$3.swap" "$4"
      return 0
    fi
    return 1
  }
  btrfs() { command rm -rf "${@: -1}"; }
  retire_boot_store
' _ "$test_tmp" "$boot_post_top"
[[ $(<"$boot_post_top/@omarchy-boot/tag") == "fresh" ]] &&
  [[ ! -e $boot_post_top/@omarchy-boot-next ]] ||
  fail "post-exchange boot store failure keeps the fresh @omarchy-boot and removes the old @omarchy-boot-next"
pass "retire_boot_store tracks the current boot store across pre- and post-exchange rename failures"
