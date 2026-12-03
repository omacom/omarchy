#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

mount_cmd="$ROOT/bin/omarchy-drive-mount"
unmount_cmd="$ROOT/bin/omarchy-drive-unmount"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
home_dir="$test_tmp/home"
usb_dir="$test_tmp/mnt-usb"
mkdir -p "$fake_bin" "$home_dir/.config/omarchy/drive-keys" "$test_tmp/state" "$usb_dir"

cat >"$fake_bin/lsblk" <<'STUB'
#!/bin/bash

if [[ $1 == "-J" ]]; then
  usb_mps="[]"
  [[ -f $TEST_STATE/usb_mounted ]] && usb_mps='["/run/media/user/My USB"]'
  luks_children="[]"
  if [[ -f $TEST_STATE/luks_unlocked ]]; then
    luks_mps="[]"
    [[ -f $TEST_STATE/luks_mounted ]] && luks_mps='["/run/media/user/Secret Backup"]'
    luks_children="[{\"name\":\"dm-1\",\"path\":\"/dev/dm-1\",\"type\":\"crypt\",\"size\":\"1.8T\",\"fstype\":\"ext4\",\"label\":\"Secret Backup\",\"mountpoints\":$luks_mps,\"model\":null}]"
  fi
  cat <<JSON
{
  "blockdevices": [
    {"name":"zram0","path":"/dev/zram0","type":"disk","size":"8G","fstype":"swap","label":"zram0","mountpoints":["[SWAP]"],"model":null},
    {"name":"loop0","path":"/dev/loop0","type":"loop","size":"1G","fstype":"ext4","label":"img","mountpoints":[],"model":null},
    {"name":"nvme0n1","path":"/dev/nvme0n1","type":"disk","size":"1T","fstype":null,"label":null,"mountpoints":[],"model":"Samsung 990","children":[
      {"name":"nvme0n1p1","path":"/dev/nvme0n1p1","type":"part","size":"2G","fstype":"vfat","label":null,"mountpoints":["/boot"],"model":null},
      {"name":"nvme0n1p2","path":"/dev/nvme0n1p2","type":"part","size":"998G","fstype":"crypto_LUKS","label":null,"mountpoints":[],"model":null,"children":[
        {"name":"root","path":"/dev/mapper/root","type":"crypt","size":"998G","fstype":"btrfs","label":"omarchy-root","mountpoints":["/home","/var/log","/.snapshots","/"],"model":null}
      ]}
    ]},
    {"name":"sda","path":"/dev/sda","type":"disk","size":"128G","fstype":null,"label":null,"mountpoints":[],"model":"SanDisk Ultra","children":[
      {"name":"sda1","path":"/dev/sda1","type":"part","size":"128G","fstype":"exfat","label":"My USB","mountpoints":$usb_mps,"model":null}
    ]},
    {"name":"sdb","path":"/dev/sdb","type":"disk","size":"1.8T","fstype":null,"label":null,"mountpoints":[],"model":"WD My Passport","children":[
      {"name":"sdb1","path":"/dev/sdb1","type":"part","size":"1.8T","fstype":"crypto_LUKS","label":"Backup","mountpoints":[],"model":null,"children":$luks_children}
    ]}
  ]
}
JSON
  exit 0
fi

case "$1:${2:-}:${3:-}" in
  -dno:FSTYPE:/dev/sda1) echo exfat ;;
  -dno:FSTYPE:/dev/sdb1) echo crypto_LUKS ;;
  -dno:UUID:/dev/sdb1) echo "${TEST_LUKS_UUID:-5d1e-0f00}" ;;
  -nrpo:NAME,TYPE:/dev/sdb1)
    printf '/dev/sdb1 part\n'
    [[ -f $TEST_STATE/luks_unlocked ]] && printf '/dev/dm-1 crypt\n' || true
    ;;
  -nrpo:NAME,TYPE:*) printf '%s part\n' "$3" ;;
  -nrs:-o:PATH,FSTYPE)
    [[ $4 == "/dev/dm-1" ]] && printf '/dev/dm-1 ext4\n/dev/sdb1 crypto_LUKS\n' || printf '%s exfat\n' "$4"
    ;;
  *) exit 1 ;;
esac
STUB

cat >"$fake_bin/udisksctl" <<'STUB'
#!/bin/bash
printf 'udisksctl %s\n' "$*" >>"$TEST_LOG"
case $1 in
  unlock)
    touch "$TEST_STATE/luks_unlocked"
    echo "Unlocked /dev/sdb1 as /dev/dm-1."
    ;;
  mount)
    if [[ -n ${TEST_RETRY_MOUNT:-} ]]; then
      count=$(cat "$TEST_STATE/mount_tries" 2>/dev/null || echo 0)
      count=$((count + 1))
      printf '%s\n' "$count" >"$TEST_STATE/mount_tries"
      if ((count < 3)); then
        echo "Error mounting $3: GDBus.Error:org.freedesktop.UDisks2.Error.NotAuthorizedCanObtain" >&2
        exit 1
      fi
    fi
    if [[ $3 == "/dev/sda1" ]]; then
      touch "$TEST_STATE/usb_mounted"
      echo "Mounted /dev/sda1 at /run/media/user/My USB"
    elif [[ $3 == "/dev/dm-1" ]]; then
      touch "$TEST_STATE/luks_mounted"
      echo "Mounted /dev/dm-1 at /run/media/user/Secret Backup"
    fi
    ;;
  unmount)
    if [[ $3 == "/dev/sda1" ]]; then
      rm -f "$TEST_STATE/usb_mounted"
      echo "Unmounted /dev/sda1."
    elif [[ $3 == "/dev/dm-1" ]]; then
      rm -f "$TEST_STATE/luks_mounted"
      echo "Unmounted /dev/dm-1."
    fi
    ;;
  lock)
    rm -f "$TEST_STATE/luks_unlocked"
    echo "Locked /dev/sdb1."
    ;;
esac
STUB

cat >"$fake_bin/findmnt" <<'STUB'
#!/bin/bash
[[ $4 == "--mountpoint" && $5 == "$TEST_USB_DIR" ]] && echo "/dev/sda1[/subvol]"
STUB

cat >"$fake_bin/gum" <<'STUB'
#!/bin/bash
input=$(cat)
printf '%s\n' "$input" >"$TEST_STATE/gum_choices"
grep -F "${TEST_GUM_PICK:-}" <<<"$input" | head -n1
STUB

chmod +x "$fake_bin"/*

run_drive() {
  local cmd=$1
  shift
  : >"$test_tmp/calls.log"
  TEST_STATE="$test_tmp/state" TEST_LOG="$test_tmp/calls.log" TEST_USB_DIR="$usb_dir" \
    HOME="$home_dir" XDG_CONFIG_HOME="$home_dir/.config" \
    PATH="$fake_bin:$PATH" bash "$cmd" "$@"
}

# Mount picker omits system/loop/swap/unlocked-LUKS devices and mounts the selection.
out=$(TEST_GUM_PICK="/dev/sda1" run_drive "$mount_cmd")
grep -Fq "Mounted /dev/sda1 at /run/media/user/My USB" <<<"$out" || fail "mount picker mounts selected USB drive" "$out"
! grep -qE '/dev/(zram0|loop0|nvme0n1p1|nvme0n1p2|mapper/root)' "$test_tmp/state/gum_choices" ||
  fail "mount picker omits system, swap, loop, and unlocked LUKS devices" "$(cat "$test_tmp/state/gum_choices")"
pass "mount picker omits system devices and mounts selected USB partition"

# Unmount by mountpoint resolves through findmnt --mountpoint and strips subvol suffixes.
run_drive "$unmount_cmd" "$usb_dir" >/dev/null
grep -qx "udisksctl unmount -b /dev/sda1" "$test_tmp/calls.log" || fail "unmount by mountpoint unmounts source device" "$(cat "$test_tmp/calls.log")"
! grep -q "udisksctl lock" "$test_tmp/calls.log" || fail "unmounting a plain drive does not lock anything"
pass "unmount accepts a mountpoint path"

# Encrypted drive unlocks with saved keyfile and retries UDisks2 post-unlock mount.
keyfile="$home_dir/.config/omarchy/drive-keys/5d1e-0f00"
echo secret >"$keyfile"
out=$(TEST_RETRY_MOUNT=1 run_drive "$mount_cmd" sdb1)
grep -qx "udisksctl unlock --no-user-interaction --block-device /dev/sdb1 --key-file $keyfile" "$test_tmp/calls.log" ||
  fail "encrypted drive unlocks with its saved keyfile" "$(cat "$test_tmp/calls.log")"
(( $(grep -cFx "udisksctl mount -b /dev/dm-1" "$test_tmp/calls.log") == 3 )) ||
  fail "post-unlock mount retries NotAuthorizedCanObtain" "$(cat "$test_tmp/calls.log")"
pass "encrypted drive unlocks with saved keyfile and retries post-unlock mount"

# Unmount picker lists only user media mounts (never /, /boot, /home, [SWAP]) and auto-locks LUKS.
TEST_GUM_PICK="/dev/dm-1" run_drive "$unmount_cmd" >/dev/null
! grep -qE '/dev/(zram0|nvme0n1p1|mapper/root)' "$test_tmp/state/gum_choices" ||
  fail "unmount picker never offers system mounts" "$(cat "$test_tmp/state/gum_choices")"
grep -qx "udisksctl unmount -b /dev/dm-1" "$test_tmp/calls.log" || fail "unmount unmounts cleartext device" "$(cat "$test_tmp/calls.log")"
grep -qx "udisksctl lock -b /dev/sdb1" "$test_tmp/calls.log" || fail "unmount locks backing LUKS partition" "$(cat "$test_tmp/calls.log")"
pass "unmount picker excludes system mounts and auto-locks encrypted drives"

# Traversal LUKS1 UUID cannot read outside drive-keys/; falls back to interactive unlock.
mkdir -p "$home_dir/.ssh"
echo private >"$home_dir/.ssh/id_ed25519"
TEST_LUKS_UUID=../../../.ssh/id_ed25519 run_drive "$mount_cmd" /dev/sdb1 >/dev/null
! grep -q -- '--key-file' "$test_tmp/calls.log" || fail "traversal UUID must not pass --key-file" "$(cat "$test_tmp/calls.log")"
grep -qx "udisksctl unlock --block-device /dev/sdb1" "$test_tmp/calls.log" ||
  fail "encrypted drive without valid keyfile falls back to interactive unlock" "$(cat "$test_tmp/calls.log")"
pass "traversal UUID is rejected and interactive udisksctl unlock is used"

# Unmounting a LUKS backing partition resolves to its cleartext mount and locks it.
run_drive "$unmount_cmd" /dev/sdb1 >/dev/null
grep -qx "udisksctl unmount -b /dev/dm-1" "$test_tmp/calls.log" || fail "unmounting LUKS backing partition unmounts cleartext child" "$(cat "$test_tmp/calls.log")"
grep -qx "udisksctl lock -b /dev/sdb1" "$test_tmp/calls.log" || fail "unmounting LUKS backing partition locks it" "$(cat "$test_tmp/calls.log")"
pass "unmounting a LUKS backing partition resolves its cleartext mount and locks it"
