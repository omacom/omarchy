#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

mount_cmd="$ROOT/bin/omarchy-drive-mount"
unmount_cmd="$ROOT/bin/omarchy-drive-unmount"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
home_dir="$test_tmp/home"
usb_mp="$test_tmp/run/media/user/My USB"
luks_mp="$test_tmp/run/media/user/Secret Backup"
mkdir -p "$fake_bin" "$home_dir/.config/omarchy/drive-keys" "$usb_mp" "$luks_mp"

# Fake lsblk describes a realistic mix of system mounts (Btrfs root on LUKS,
# /boot, zram0, loop0) and external USB drives (plain exfat + LUKS backup).
cat >"$fake_bin/lsblk" <<'STUB'
#!/bin/bash

if [[ $1 == "-J" ]]; then
  shift
  # Skip -o <cols>
  [[ $1 == "-o" ]] && shift 2
  target=${1:-}
  usb_mps="[]"
  [[ -f $TEST_STATE/usb_mounted ]] && usb_mps="[\"$TEST_USB_MP\"]"
  luks_children="[]"
  if [[ -f $TEST_STATE/luks_unlocked ]]; then
    luks_mps="[]"
    [[ -f $TEST_STATE/luks_mounted ]] && luks_mps="[\"$TEST_LUKS_MP\"]"
    luks_children="[{\"name\":\"dm-1\",\"path\":\"/dev/dm-1\",\"type\":\"crypt\",\"size\":\"1.8T\",\"fstype\":\"ext4\",\"label\":\"Secret Backup\",\"mountpoints\":$luks_mps,\"model\":null,\"rm\":false,\"tran\":null}]"
  fi

  usb_disk="{\"name\":\"sda\",\"path\":\"/dev/sda\",\"type\":\"disk\",\"size\":\"128G\",\"fstype\":null,\"label\":null,\"mountpoints\":[],\"model\":\"SanDisk Ultra\",\"rm\":true,\"tran\":\"usb\",\"children\":[{\"name\":\"sda1\",\"path\":\"/dev/sda1\",\"type\":\"part\",\"size\":\"128G\",\"fstype\":\"exfat\",\"label\":\"My USB\",\"mountpoints\":$usb_mps,\"model\":null,\"rm\":true,\"tran\":\"usb\"}]}"
  luks_part="{\"name\":\"sdb1\",\"path\":\"/dev/sdb1\",\"type\":\"part\",\"size\":\"1.8T\",\"fstype\":\"crypto_LUKS\",\"label\":\"Backup\",\"mountpoints\":[],\"model\":null,\"rm\":false,\"tran\":\"usb\",\"children\":$luks_children}"
  luks_disk="{\"name\":\"sdb\",\"path\":\"/dev/sdb\",\"type\":\"disk\",\"size\":\"1.8T\",\"fstype\":null,\"label\":null,\"mountpoints\":[],\"model\":\"WD My Passport\",\"rm\":false,\"tran\":\"usb\",\"children\":[$luks_part]}"

  case $target in
    "")
      cat <<JSON
{
  "blockdevices": [
    {"name":"zram0","path":"/dev/zram0","type":"disk","size":"8G","fstype":"swap","label":"zram0","mountpoints":["[SWAP]"],"model":null,"rm":false,"tran":null},
    {"name":"loop0","path":"/dev/loop0","type":"loop","size":"1G","fstype":"ext4","label":"img","mountpoints":[],"model":null,"rm":false,"tran":null},
    {"name":"nvme0n1","path":"/dev/nvme0n1","type":"disk","size":"1T","fstype":null,"label":null,"mountpoints":[],"model":"Samsung 990","rm":false,"tran":"nvme","children":[
      {"name":"nvme0n1p1","path":"/dev/nvme0n1p1","type":"part","size":"2G","fstype":"vfat","label":null,"mountpoints":["/boot"],"model":null,"rm":false,"tran":"nvme"},
      {"name":"nvme0n1p2","path":"/dev/nvme0n1p2","type":"part","size":"998G","fstype":"crypto_LUKS","label":null,"mountpoints":[],"model":null,"rm":false,"tran":"nvme","children":[
        {"name":"root","path":"/dev/mapper/root","type":"crypt","size":"998G","fstype":"btrfs","label":"omarchy-root","mountpoints":["/home","/var/log","/.snapshots","/"],"model":null,"rm":false,"tran":null}
      ]}
    ]},
    $usb_disk,
    $luks_disk
  ]
}
JSON
      ;;
    /dev/sda) printf '{"blockdevices":[%s]}\n' "$usb_disk" ;;
    /dev/sdb) printf '{"blockdevices":[%s]}\n' "$luks_disk" ;;
    /dev/sdb1) printf '{"blockdevices":[%s]}\n' "$luks_part" ;;
    *) printf '{"blockdevices":[]}\n' ;;
  esac
  exit 0
fi

if [[ $1 == "-dno" ]]; then
  col=$2
  dev=$3
  case "$dev:$col" in
    /dev/sda:TYPE) echo disk ;;
    /dev/sda:FSTYPE) echo "" ;;
    /dev/sda1:TYPE) echo part ;;
    /dev/sda1:FSTYPE) echo exfat ;;
    /dev/sda1:MOUNTPOINTS) [[ -f $TEST_STATE/usb_mounted ]] && echo "$TEST_USB_MP" || true ;;
    /dev/sdb:TYPE) echo disk ;;
    /dev/sdb:FSTYPE) echo "" ;;
    /dev/sdb1:TYPE) echo part ;;
    /dev/sdb1:FSTYPE) echo crypto_LUKS ;;
    /dev/sdb1:UUID) echo "${TEST_LUKS_UUID:-5d1e-0f00}" ;;
    /dev/sdb1:MOUNTPOINTS) true ;;
    /dev/dm-1:TYPE) echo crypt ;;
    /dev/dm-1:FSTYPE) echo ext4 ;;
    /dev/dm-1:MOUNTPOINTS) [[ -f $TEST_STATE/luks_mounted ]] && echo "$TEST_LUKS_MP" || true ;;
    *) exit 1 ;;
  esac
  exit 0
fi

if [[ $1 == "-nrpo" && $2 == "NAME,TYPE" ]]; then
  dev=$3
  if [[ $dev == "/dev/sdb1" && -f $TEST_STATE/luks_unlocked ]]; then
    printf '/dev/sdb1 part\n/dev/dm-1 crypt\n'
  else
    printf '%s part\n' "$dev"
  fi
  exit 0
fi

if [[ $1 == "-nrs" && $2 == "-o" && $3 == "PATH,FSTYPE" ]]; then
  dev=$4
  if [[ $dev == "/dev/dm-1" ]]; then
    printf '/dev/dm-1 ext4\n/dev/sdb1 crypto_LUKS\n/dev/sdb \n'
  fi
  exit 0
fi

exit 1
STUB

cat >"$fake_bin/udisksctl" <<'STUB'
#!/bin/bash
printf 'udisksctl %s\n' "$*" >>"$TEST_LOG"
case $1 in
  unlock)
    if [[ $* == *"--key-file"* && -n ${TEST_REFUSE_KEY:-} ]]; then
      exit 1
    fi
    touch "$TEST_STATE/luks_unlocked"
    echo "Unlocked /dev/sdb1 as /dev/dm-1."
    ;;
  mount)
    dev=$3
    if [[ -n ${TEST_RETRY_MOUNT:-} ]]; then
      count=$(cat "$TEST_STATE/mount_tries" 2>/dev/null || echo 0)
      count=$((count + 1))
      printf '%s\n' "$count" >"$TEST_STATE/mount_tries"
      if ((count < 3)); then
        echo "Error mounting $dev: GDBus.Error:org.freedesktop.UDisks2.Error.NotAuthorizedCanObtain" >&2
        exit 1
      fi
    fi
    if [[ $dev == "/dev/sda1" ]]; then
      touch "$TEST_STATE/usb_mounted"
      echo "Mounted /dev/sda1 at $TEST_USB_MP"
    elif [[ $dev == "/dev/dm-1" ]]; then
      touch "$TEST_STATE/luks_mounted"
      echo "Mounted /dev/dm-1 at $TEST_LUKS_MP"
    fi
    ;;
  unmount)
    dev=$3
    if [[ $dev == "/dev/sda1" ]]; then
      rm -f "$TEST_STATE/usb_mounted"
      echo "Unmounted /dev/sda1."
    elif [[ $dev == "/dev/dm-1" ]]; then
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
if [[ $4 == "--mountpoint" ]]; then
  case $5 in
    "$TEST_USB_MP") echo "/dev/sda1" ;;
    "$TEST_LUKS_MP") echo "/dev/dm-1[/subvol]" ;;
    *) exit 1 ;;
  esac
  exit 0
fi
exit 1
STUB

cat >"$fake_bin/gum" <<'STUB'
#!/bin/bash
input=$(cat)
printf '%s\n' "$input" >"$TEST_STATE/gum_choices"
if [[ -n ${TEST_GUM_PICK:-} ]]; then
  grep -F "$TEST_GUM_PICK" <<<"$input" | head -n1
else
  head -n1 <<<"$input"
fi
STUB

chmod +x "$fake_bin"/*

run_drive() {
  local cmd=$1
  shift
  : >"$test_tmp/calls.log"
  TEST_STATE="$test_tmp/state" TEST_LOG="$test_tmp/calls.log" \
    TEST_USB_MP="$usb_mp" TEST_LUKS_MP="$luks_mp" \
    HOME="$home_dir" XDG_CONFIG_HOME="$home_dir/.config" \
    PATH="$fake_bin:$PATH" bash "$cmd" "$@"
}

mkdir -p "$test_tmp/state"

# Picker lists only unmounted non-system drives (excludes zram0, loop0, /boot,
# already-unlocked root LUKS) and mounts the selected plain partition.
out=$(TEST_GUM_PICK="/dev/sda1" run_drive "$mount_cmd")
grep -Fq "Mounted /dev/sda1 at $usb_mp" <<<"$out" || fail "mount picker mounts selected USB drive" "$out"
! grep -qE '/dev/(zram0|loop0|nvme0n1p1|nvme0n1p2|mapper/root)' "$test_tmp/state/gum_choices" ||
  fail "mount picker omits system, swap, loop, and already-unlocked LUKS devices" "$(cat "$test_tmp/state/gum_choices")"
pass "mount picker omits system/loop/swap devices and mounts selected USB partition"

# Mounting an already-mounted drive is idempotent.
out=$(run_drive "$mount_cmd" sda1)
grep -Fq "/dev/sda1 is already mounted at $usb_mp" <<<"$out" || fail "remounting reports existing mountpoint" "$out"
! grep -q '^udisksctl' "$test_tmp/calls.log" || fail "remounting does not call udisksctl"
pass "mounting an already-mounted partition reports its mountpoint without remounting"

# Unmount by mountpoint resolves through findmnt --mountpoint.
out=$(run_drive "$unmount_cmd" "$usb_mp")
grep -qx "udisksctl unmount -b /dev/sda1" "$test_tmp/calls.log" || fail "unmount by mountpoint unmounts source device" "$(cat "$test_tmp/calls.log")"
pass "unmount accepts a mountpoint path"

# Whole-disk argument resolves to its single unmounted partition.
out=$(run_drive "$mount_cmd" /dev/sda)
grep -qx "udisksctl mount -b /dev/sda1" "$test_tmp/calls.log" || fail "mounting a whole disk mounts its single unmounted partition" "$(cat "$test_tmp/calls.log")"
pass "mounting a whole disk resolves to its unmounted partition"

# Encrypted drive unlocks with saved Omarchy keyfile and retries post-unlock mount.
keyfile="$home_dir/.config/omarchy/drive-keys/5d1e-0f00"
echo secret >"$keyfile"
out=$(TEST_RETRY_MOUNT=1 run_drive "$mount_cmd" /dev/sdb1)
grep -qx "udisksctl unlock --no-user-interaction --block-device /dev/sdb1 --key-file $keyfile" "$test_tmp/calls.log" ||
  fail "encrypted drive unlocks with its saved keyfile" "$(cat "$test_tmp/calls.log")"
(( $(grep -cFx "udisksctl mount -b /dev/dm-1" "$test_tmp/calls.log") == 3 )) ||
  fail "post-unlock mount retries NotAuthorizedCanObtain" "$(cat "$test_tmp/calls.log")"
pass "encrypted drive unlocks with saved keyfile and retries UDisks2 post-unlock mount"

# Unmount picker shows mounted USB and LUKS drives, never /, /home, /boot, or [SWAP].
out=$(TEST_GUM_PICK="/dev/dm-1" run_drive "$unmount_cmd")
! grep -qE '/dev/(zram0|nvme0n1p1|mapper/root)' "$test_tmp/state/gum_choices" ||
  fail "unmount picker never offers system mounts" "$(cat "$test_tmp/state/gum_choices")"
grep -qx "udisksctl unmount -b /dev/dm-1" "$test_tmp/calls.log" || fail "unmount unmounts cleartext device" "$(cat "$test_tmp/calls.log")"
grep -qx "udisksctl lock -b /dev/sdb1" "$test_tmp/calls.log" || fail "unmount locks backing LUKS partition" "$(cat "$test_tmp/calls.log")"
pass "unmount picker excludes system mounts and auto-locks encrypted drives"

# Malicious LUKS1 UUID cannot read keyfiles outside drive-keys/; falls back to interactive unlock.
mkdir -p "$home_dir/.ssh"
echo private >"$home_dir/.ssh/id_ed25519"
TEST_LUKS_UUID=../../../.ssh/id_ed25519 run_drive "$mount_cmd" /dev/sdb1 >/dev/null
! grep -q -- '--key-file' "$test_tmp/calls.log" || fail "traversal UUID must not pass --key-file" "$(cat "$test_tmp/calls.log")"
grep -qx "udisksctl unlock --block-device /dev/sdb1" "$test_tmp/calls.log" ||
  fail "encrypted drive without valid keyfile falls back to interactive udisksctl unlock" "$(cat "$test_tmp/calls.log")"
pass "traversal UUID is rejected and interactive udisksctl unlock is used"

# Unmounting by LUKS backing partition resolves to the mounted cleartext device and locks it.
run_drive "$unmount_cmd" /dev/sdb1 >/dev/null
grep -qx "udisksctl unmount -b /dev/dm-1" "$test_tmp/calls.log" || fail "unmounting LUKS backing partition unmounts cleartext child" "$(cat "$test_tmp/calls.log")"
grep -qx "udisksctl lock -b /dev/sdb1" "$test_tmp/calls.log" || fail "unmounting LUKS backing partition locks it" "$(cat "$test_tmp/calls.log")"
pass "unmounting a LUKS backing partition resolves its cleartext mount and locks it"
