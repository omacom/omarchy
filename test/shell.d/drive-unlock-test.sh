#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-drive-unlock against a fake LUKS partition: lsblk names it, udisksctl
# accepts or refuses a keyfile, and omarchy-shell records being asked.

unlock="$ROOT/bin/omarchy-drive-unlock"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin" "$test_tmp/home"

cat >"$fake_bin/lsblk" <<'STUB'
#!/bin/bash
case $2 in
  UUID) echo "${TEST_UUID:-5d1e-0f00}" ;;
  LABEL) echo Backup ;;
  SIZE) echo " 1.8T" ;;
esac
STUB

cat >"$fake_bin/udisksctl" <<'STUB'
#!/bin/bash
printf 'udisksctl %s\n' "$*" >>"$TEST_LOG"
[[ -z ${TEST_REFUSE_KEY:-} ]]
STUB

cat >"$fake_bin/omarchy-shell" <<'STUB'
#!/bin/bash
printf 'omarchy-shell %s\n' "$*" >>"$TEST_LOG"
STUB
chmod +x "$fake_bin"/*

run_unlock() {
  : >"$test_tmp/calls.log"
  TEST_LOG="$test_tmp/calls.log" HOME="$test_tmp/home" PATH="$fake_bin:$PATH" bash "$unlock" /dev/sdz1
}

run_unlock
! grep -q '^udisksctl' "$test_tmp/calls.log" || fail "a drive with no keyfile is not unlocked behind the user's back"
grep -qFx 'omarchy-shell -q omarchy.polkit unlockDrive /dev/sdz1 Backup · 1.8T' "$test_tmp/calls.log" ||
  fail "a drive with no keyfile asks for its password" "$(cat "$test_tmp/calls.log")"
pass "a drive with no keyfile asks for its password"

keyfile="$test_tmp/home/.config/omarchy/drive-keys/5d1e-0f00"
mkdir -p "${keyfile%/*}"
echo secret >"$test_tmp/backup.keyfile"
ln -s "$test_tmp/backup.keyfile" "$keyfile"

run_unlock
grep -qFx "udisksctl unlock --no-user-interaction --block-device /dev/sdz1 --key-file $keyfile" "$test_tmp/calls.log" ||
  fail "a drive with a keyfile is unlocked with it" "$(cat "$test_tmp/calls.log")"
! grep -q '^omarchy-shell' "$test_tmp/calls.log" || fail "a drive its keyfile unlocks does not ask for a password"
pass "a drive with a keyfile unlocks without asking"

TEST_REFUSE_KEY=1 run_unlock
grep -q '^omarchy-shell .* unlockDrive /dev/sdz1 ' "$test_tmp/calls.log" ||
  fail "a refused keyfile falls back to asking for the password" "$(cat "$test_tmp/calls.log")"
pass "a refused keyfile falls back to asking for the password"

# --keyfile-only returns non-zero without invoking omarchy-shell when the keyfile is refused.
: >"$test_tmp/calls.log"
if TEST_REFUSE_KEY=1 TEST_LOG="$test_tmp/calls.log" HOME="$test_tmp/home" PATH="$fake_bin:$PATH" bash "$unlock" --keyfile-only /dev/sdz1; then
  fail "--keyfile-only fails when keyfile is refused"
fi
! grep -q '^omarchy-shell' "$test_tmp/calls.log" ||
  fail "--keyfile-only never invokes omarchy-shell" "$(cat "$test_tmp/calls.log")"
pass "--keyfile-only returns non-zero without asking the shell when the keyfile fails"

# A LUKS1 UUID is free text in the drive's header, so a stranger's stick can
# name any file the user can read.
mkdir -p "$test_tmp/home/.ssh"
echo private >"$test_tmp/home/.ssh/id_ed25519"
TEST_UUID=../../../.ssh/id_ed25519 run_unlock
! grep -q '^udisksctl' "$test_tmp/calls.log" || fail "a drive's UUID cannot name a keyfile outside drive-keys" "$(cat "$test_tmp/calls.log")"
pass "a drive's UUID cannot name a keyfile outside drive-keys"

# Use a real block node only for the watcher's existence check. Every bus and
# mount command below is stubbed, so the actual device is never accessed.
test_device=
for node in /dev/*; do
  if [[ -b $node && ${node##*/} =~ ^[[:alnum:]]+$ ]]; then
    test_device=$node
    break
  fi
done
if [[ -z $test_device ]]; then
  skip "drive automount retry requires a block device node"
else
  cat >"$fake_bin/gdbus" <<'STUB'
#!/bin/bash
printf 'Monitoring signals\n'
printf "InterfacesAdded (objectpath '%s', {})\n" "$TEST_OBJECT"
while [[ ! -e $TEST_LOG.mounted ]]; do sleep 0.05; done
STUB

  cat >"$fake_bin/busctl" <<'STUB'
#!/bin/bash
[[ $1 == get-property ]] || exit 0
case $5 in
  CryptoBackingDevice) printf 'o "/org/freedesktop/UDisks2/block_devices/backing"\n' ;;
  HintAuto)
    [[ $3 == /org/freedesktop/UDisks2/block_devices/backing ]] || exit 1
    printf 'b true\nb false\n' ;;
  MountPoints) printf 'aay 0\n' ;;
esac
STUB

  cat >"$fake_bin/udisksctl" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_LOG"
if (( $(wc -l <"$TEST_LOG") < 3 )); then
  printf 'Error mounting %s: GDBus.Error:org.freedesktop.UDisks2.Error.NotAuthorizedCanObtain\n' "$4" >&2
  exit 1
fi
touch "$TEST_LOG.mounted"
STUB
  chmod +x "$fake_bin/gdbus" "$fake_bin/busctl"

  : >"$test_tmp/calls.log"
  TEST_LOG="$test_tmp/calls.log" TEST_OBJECT="/org/freedesktop/UDisks2/block_devices/${test_device##*/}" PATH="$fake_bin:$PATH" \
    timeout 8 bash "$ROOT/bin/omarchy-drive-automount" &&
    (( $(grep -cFx "mount --no-user-interaction -b $test_device" "$test_tmp/calls.log") == 3 )) ||
    fail "a freshly unlocked drive is mounted once UDisks2 allows it" "$(cat "$test_tmp/calls.log")"
  pass "a freshly unlocked drive is mounted once UDisks2 allows it"
fi

# --- omarchy-drive-mount and omarchy-drive-unmount ---

mount_cmd="$ROOT/bin/omarchy-drive-mount"
unmount_cmd="$ROOT/bin/omarchy-drive-unmount"
mount_bin="$test_tmp/mount-bin"
mount_home="$test_tmp/mount-home"
mount_state="$test_tmp/mount-state"
usb_dir="$test_tmp/mnt-usb"
nas_dir="$test_tmp/mnt-nas"
boot_dir="$test_tmp/mnt-boot"
multi_dir="$test_tmp/mnt-multi"
mkdir -p "$mount_bin" "$mount_home/.config/omarchy/drive-keys" "$mount_state" "$usb_dir" "$nas_dir" "$boot_dir" "$multi_dir"

cat >"$mount_bin/lsblk" <<'STUB'
#!/bin/bash

json=0
inverse=0
cols=""
dev=""
while (($# > 0)); do
  case $1 in
    -J|--json) json=1; shift ;;
    -o|--output) cols=$2; shift 2 ;;
    -dno|-nrpo|-nrs)
      [[ $1 == *s* ]] && inverse=1
      if [[ $1 == *o ]]; then
        cols=$2; shift 2
      else
        shift
      fi
      ;;
    -*) shift ;;
    *) dev=$1; shift ;;
  esac
done

if ((json)); then
  usb_mps="[]"
  [[ -f $TEST_STATE/usb_mounted ]] && usb_mps="[\"$(cat "$TEST_STATE/usb_mounted")\"]"
  luks_children="[]"
  if [[ -f $TEST_STATE/luks_unlocked ]]; then
    luks_mps="[]"
    [[ -f $TEST_STATE/luks_mounted ]] && luks_mps='["/run/media/user/Secret Backup"]'
    luks_children="[{\"name\":\"dm-1\",\"path\":\"/dev/dm-1\",\"type\":\"crypt\",\"size\":\"1.8T\",\"fstype\":\"ext4\",\"label\":\"Secret Backup\",\"mountpoints\":$luks_mps,\"model\":null,\"rm\":false,\"hotplug\":false,\"tran\":null}]"
  fi
  usb_disk="{\"name\":\"sda\",\"path\":\"/dev/sda\",\"type\":\"disk\",\"size\":\"128G\",\"fstype\":null,\"label\":null,\"mountpoints\":[],\"model\":\"SanDisk Ultra\",\"rm\":true,\"hotplug\":true,\"tran\":\"usb\",\"children\":[{\"name\":\"sda1\",\"path\":\"/dev/sda1\",\"type\":\"part\",\"size\":\"128G\",\"fstype\":\"exfat\",\"label\":\"My USB\",\"mountpoints\":$usb_mps,\"model\":null,\"rm\":true,\"hotplug\":true,\"tran\":\"usb\"}]}"
  luks_part="{\"name\":\"sdb1\",\"path\":\"/dev/sdb1\",\"type\":\"part\",\"size\":\"1.8T\",\"fstype\":\"crypto_LUKS\",\"label\":\"Backup\",\"mountpoints\":[],\"model\":null,\"rm\":false,\"hotplug\":true,\"tran\":\"usb\",\"children\":$luks_children}"
  luks_disk="{\"name\":\"sdb\",\"path\":\"/dev/sdb\",\"type\":\"disk\",\"size\":\"1.8T\",\"fstype\":null,\"label\":null,\"mountpoints\":[],\"model\":\"WD My Passport\",\"rm\":false,\"hotplug\":true,\"tran\":\"usb\",\"children\":[$luks_part]}"

  case $dev in
    "")
      cat <<JSON
{
  "blockdevices": [
    {"name":"zram0","path":"/dev/zram0","type":"disk","size":"8G","fstype":"swap","label":"zram0","mountpoints":["[SWAP]"],"model":null,"rm":false,"hotplug":false,"tran":null},
    {"name":"nvme0n1","path":"/dev/nvme0n1","type":"disk","size":"1T","fstype":null,"label":null,"mountpoints":[],"model":"Samsung 990","rm":false,"hotplug":false,"tran":"nvme","children":[
      {"name":"nvme0n1p1","path":"/dev/nvme0n1p1","type":"part","size":"2G","fstype":"vfat","label":null,"mountpoints":["/boot"],"model":null,"rm":false,"hotplug":false,"tran":"nvme"},
      {"name":"nvme0n1p3","path":"/dev/nvme0n1p3","type":"part","size":"100G","fstype":"ntfs","label":"Windows","mountpoints":[],"model":null,"rm":false,"hotplug":false,"tran":"nvme"},
      {"name":"nvme0n1p2","path":"/dev/nvme0n1p2","type":"part","size":"898G","fstype":"crypto_LUKS","label":null,"mountpoints":[],"model":null,"rm":false,"hotplug":false,"tran":"nvme","children":[
        {"name":"root","path":"/dev/mapper/root","type":"crypt","size":"898G","fstype":"btrfs","label":"omarchy-root","mountpoints":["/home","/var/log","/.snapshots","/"],"model":null,"rm":false,"hotplug":false,"tran":null}
      ]}
    ]},
    {"path":"/dev/nvme1n1p1","type":"part","fstype":"crypto_LUKS","tran":"nvme","children":[
      {"path":"/dev/mapper/vault","type":"crypt","size":"128G","fstype":"ext4","mountpoints":[null]}
    ]},
    $usb_disk,
    $luks_disk
  ]
}
JSON
      ;;
    /dev/sda) printf '{"blockdevices":[%s]}\n' "$usb_disk" ;;
    /dev/sdb) printf '{"blockdevices":[%s]}\n' "$luks_disk" ;;
    *) printf '{"blockdevices":[]}\n' ;;
  esac
  exit 0
fi

if ((inverse)); then
  if [[ $dev == "/dev/dm-1" ]]; then
    printf '/dev/dm-1 ext4\n/dev/sdb1 crypto_LUKS\n'
  else
    printf '%s exfat\n' "$dev"
  fi
  exit 0
fi

case "$cols:$dev" in
  TYPE:/dev/sda) echo disk ;;
  TYPE:/dev/sda1) echo part ;;
  TYPE:/dev/sdb) echo disk ;;
  TYPE:/dev/sdb1) echo part ;;
  TYPE:/dev/dm-1) echo crypt ;;
  TYPE:/dev/nvme0n1p1) echo part ;;
  TYPE:/dev/sdc1) echo part ;;
  FSTYPE:/dev/sda|FSTYPE:/dev/sdb) echo "" ;;
  FSTYPE:/dev/sda1|FSTYPE:/dev/sdc1) echo exfat ;;
  FSTYPE:/dev/sdb1) echo crypto_LUKS ;;
  FSTYPE:/dev/dm-1) echo ext4 ;;
  FSTYPE:/dev/nvme0n1p1) echo vfat ;;
  UUID:/dev/sdb1) echo "5d1e-0f00" ;;
  MOUNTPOINTS:/dev/sda1) [[ -f $TEST_STATE/usb_mounted ]] && cat "$TEST_STATE/usb_mounted" || true ;;
  MOUNTPOINTS:/dev/dm-1) [[ -f $TEST_STATE/luks_mounted ]] && echo "/run/media/user/Secret Backup" || true ;;
  MOUNTPOINTS:/dev/nvme0n1p1) echo "/boot" ;;
  MOUNTPOINTS:/dev/sdc1) printf '/run/media/user/a\n/run/media/user/b\n' ;;
  MOUNTPOINTS:*) true ;;
  NAME,TYPE:/dev/sdb|NAME,TYPE:/dev/sdb1)
    printf '%s part\n' "$dev"
    [[ -f $TEST_STATE/luks_unlocked ]] && printf '/dev/dm-1 crypt\n' || true
    ;;
  NAME,TYPE:*) printf '%s part\n' "$dev" ;;
  *) exit 1 ;;
esac
STUB

cat >"$mount_bin/udisksctl" <<'STUB'
#!/bin/bash
printf 'udisksctl %s\n' "$*" >>"$TEST_LOG"
action=$1
shift
dev=""
while (($# > 0)); do
  case $1 in
    -b|--block-device) dev=$2; shift 2 ;;
    --key-file) shift 2 ;;
    *) shift ;;
  esac
done

case $action in
  unlock)
    touch "$TEST_STATE/luks_unlocked"
    echo "Unlocked $dev as /dev/dm-1."
    ;;
  mount)
    if [[ -n ${TEST_ALREADY_MOUNTED:-} ]]; then
      touch "$TEST_STATE/luks_mounted"
      echo "Error mounting $dev: GDBus.Error:org.freedesktop.UDisks2.Error.AlreadyMounted: Device is already mounted" >&2
      exit 1
    fi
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
      printf '/run/media/user/My USB\n' >"$TEST_STATE/usb_mounted"
      echo "Mounted /dev/sda1 at /run/media/user/My USB"
    elif [[ $dev == "/dev/dm-1" ]]; then
      touch "$TEST_STATE/luks_mounted"
      echo "Mounted /dev/dm-1 at /run/media/user/Secret Backup"
    fi
    ;;
  unmount)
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
    echo "Locked $dev."
    ;;
esac
STUB

cat >"$mount_bin/findmnt" <<'STUB'
#!/bin/bash
mp=""
while (($# > 0)); do
  case $1 in
    --mountpoint) mp=$2; shift 2 ;;
    -o) shift 2 ;;
    *) shift ;;
  esac
done
case $mp in
  "$TEST_USB_DIR") echo "/dev/sda1[/subvol]" ;;
  "$TEST_NAS_DIR") echo "server:/export/nas" ;;
  "$TEST_BOOT_DIR") echo "/dev/nvme0n1p1" ;;
  "$TEST_MULTI_DIR") echo "/dev/sdc1[/subvol-a]" ;;
  *) exit 1 ;;
esac
STUB

cat >"$mount_bin/gum" <<'STUB'
#!/bin/bash
input=$(cat)
printf '%s\n' "$input" >"$TEST_STATE/gum_choices"
[[ -n ${TEST_GUM_CANCEL:-} ]] && exit 130
grep -F "${TEST_GUM_PICK:-}" <<<"$input" | head -n1
STUB

chmod +x "$mount_bin"/*

reset_mount_state() {
  rm -rf "${mount_state:?}"/*
  : >"$test_tmp/mount-calls.log"
}

run_mount_cli() {
  local cmd=$1
  shift
  TEST_STATE="$mount_state" TEST_LOG="$test_tmp/mount-calls.log" \
    TEST_USB_DIR="$usb_dir" TEST_NAS_DIR="$nas_dir" TEST_BOOT_DIR="$boot_dir" TEST_MULTI_DIR="$multi_dir" \
    HOME="$mount_home" XDG_CONFIG_HOME="$test_tmp/other-xdg" \
    PATH="$mount_bin:$ROOT/bin:$PATH" bash "$cmd" "$@"
}

# Mount picker offers removable USB + locked LUKS, omits whole disks, internal NTFS, swap, and system mounts.
reset_mount_state
out=$(TEST_GUM_PICK="/dev/sda1" run_mount_cli "$mount_cmd")
grep -Fq "Mounted /dev/sda1 at /run/media/user/My USB" <<<"$out" || fail "mount picker mounts selected USB drive" "$out"
grep -q '^/dev/sda1 ' "$mount_state/gum_choices" || fail "mount picker offers USB partition" "$(cat "$mount_state/gum_choices")"
grep -q '^/dev/sdb1 ' "$mount_state/gum_choices" || fail "mount picker offers locked LUKS partition" "$(cat "$mount_state/gum_choices")"
grep -q '^/dev/mapper/vault ' "$mount_state/gum_choices" || fail "mount picker offers unlocked internal LUKS volume" "$(cat "$mount_state/gum_choices")"
! grep -qE '^/dev/(sda|sdb|zram0|nvme0n1p1|nvme0n1p2|nvme0n1p3|nvme1n1p1|mapper/root) ' "$mount_state/gum_choices" ||
  fail "mount picker omits whole disks, internal NTFS, swap, and system devices" "$(cat "$mount_state/gum_choices")"
pass "mount picker offers removable/LUKS partitions and omits internal/system devices"

# Cancelling the picker exits 0 without calling udisksctl.
reset_mount_state
TEST_GUM_CANCEL=1 run_mount_cli "$mount_cmd" >/dev/null || fail "cancelling mount picker exits 0"
! grep -q '^udisksctl' "$test_tmp/mount-calls.log" || fail "cancelling mount picker does not call udisksctl"
pass "cancelling mount picker exits cleanly without calling udisksctl"

# Whole-disk mount and unmount resolve to the disk's partition.
reset_mount_state
run_mount_cli "$mount_cmd" /dev/sda >/dev/null
grep -qx "udisksctl mount -b /dev/sda1" "$test_tmp/mount-calls.log" || fail "whole-disk mount resolves to /dev/sda1" "$(cat "$test_tmp/mount-calls.log")"
: >"$test_tmp/mount-calls.log"
run_mount_cli "$unmount_cmd" /dev/sda >/dev/null
grep -qx "udisksctl unmount -b /dev/sda1" "$test_tmp/mount-calls.log" || fail "whole-disk unmount resolves to /dev/sda1" "$(cat "$test_tmp/mount-calls.log")"
pass "whole-disk arguments resolve cleanly for both mount and unmount"

# Encrypted drive uses $HOME/.config/omarchy/drive-keys even when XDG_CONFIG_HOME differs,
# retries UDisks2 post-unlock authorization, and handles AlreadyMounted from automount races.
reset_mount_state
echo secret >"$mount_home/.config/omarchy/drive-keys/5d1e-0f00"
out=$(TEST_RETRY_MOUNT=1 run_mount_cli "$mount_cmd" sdb1)
grep -qx "udisksctl unlock --no-user-interaction --block-device /dev/sdb1 --key-file $mount_home/.config/omarchy/drive-keys/5d1e-0f00" "$test_tmp/mount-calls.log" ||
  fail "mount uses shared omarchy-drive-unlock keyfile path" "$(cat "$test_tmp/mount-calls.log")"
(( $(grep -cFx "udisksctl mount -b /dev/dm-1" "$test_tmp/mount-calls.log") == 3 )) ||
  fail "post-unlock mount retries NotAuthorizedCanObtain" "$(cat "$test_tmp/mount-calls.log")"

reset_mount_state
out=$(TEST_ALREADY_MOUNTED=1 run_mount_cli "$mount_cmd" /dev/sdb1)
grep -Fq "Mounted /dev/dm-1 at /run/media/user/Secret Backup" <<<"$out" ||
  fail "AlreadyMounted after unlock reports existing mountpoint and succeeds" "$out"
pass "encrypted mount uses shared keyfile helper, retries post-unlock mount, and handles automount race"

# Already-unlocked LUKS does not spin retrying NotAuthorizedCanObtain.
reset_mount_state
touch "$mount_state/luks_unlocked"
if TEST_RETRY_MOUNT=1 run_mount_cli "$mount_cmd" /dev/sdb1 >/dev/null 2>&1; then
  fail "already-unlocked drive should fail immediately on NotAuthorizedCanObtain"
fi
(( $(grep -cFx "udisksctl mount -b /dev/dm-1" "$test_tmp/mount-calls.log") == 1 )) ||
  fail "already-unlocked drive does not retry NotAuthorizedCanObtain" "$(cat "$test_tmp/mount-calls.log")"
pass "already-unlocked drive fails immediately without post-unlock retry spin"

# Unmount picker includes external drives at custom paths (/backup) and never system mounts.
reset_mount_state
printf '/backup\n' >"$mount_state/usb_mounted"
TEST_GUM_PICK="/dev/sda1" run_mount_cli "$unmount_cmd" >/dev/null
grep -q '^/dev/sda1 .*/backup$' "$mount_state/gum_choices" || fail "unmount picker shows external drive at custom mountpoint" "$(cat "$mount_state/gum_choices")"
! grep -qE '^/dev/(zram0|nvme0n1p1|mapper/root) ' "$mount_state/gum_choices" || fail "unmount picker omits system mounts" "$(cat "$mount_state/gum_choices")"
pass "unmount picker shows external drives at custom mountpoints and excludes system mounts"

# Unmount refuses system mounts, multi-mount devices, and non-block mounts.
reset_mount_state
if run_mount_cli "$unmount_cmd" "$boot_dir" >/dev/null 2>&1; then
  fail "unmount must refuse system mount /boot"
fi
if run_mount_cli "$unmount_cmd" "$multi_dir" >/dev/null 2>&1; then
  fail "unmount must refuse devices mounted at multiple locations"
fi
if run_mount_cli "$unmount_cmd" "$nas_dir" >/dev/null 2>&1; then
  fail "unmount must reject non-block network mounts"
fi
! grep -q '^udisksctl' "$test_tmp/mount-calls.log" || fail "refused unmounts never invoke udisksctl" "$(cat "$test_tmp/mount-calls.log")"
pass "unmount refuses system mounts, multi-mount devices, and non-block mounts"

# Unlocked-but-unmounted LUKS skips unmount and still locks the backing partition.
reset_mount_state
touch "$mount_state/luks_unlocked"
run_mount_cli "$unmount_cmd" /dev/sdb1 >/dev/null
! grep -q '^udisksctl unmount' "$test_tmp/mount-calls.log" || fail "unmounted LUKS skips udisksctl unmount" "$(cat "$test_tmp/mount-calls.log")"
grep -qx "udisksctl lock -b /dev/sdb1" "$test_tmp/mount-calls.log" || fail "unmounted LUKS still locks backing partition" "$(cat "$test_tmp/mount-calls.log")"
pass "unmount locks an unlocked-but-unmounted LUKS partition without failing on unmount"

# --- omarchy-drive-automount MTP support ---

mtp_bin="$test_tmp/mtp-bin"
mkdir -p "$mtp_bin"

# The monitor stays up until the expected mount is logged, so nothing races it.
cat >"$mtp_bin/gdbus" <<'STUB'
#!/bin/bash
printf 'Monitoring signals\n'
for ((i = 0; i < 500; i++)); do
  if grep -qx "gio mount $TEST_EXPECT" "$TEST_LOG"; then
    # Each mount is its own background job, so let any others get logged.
    sleep 0.5
    exit 0
  fi
  sleep 0.02
done
STUB

cat >"$mtp_bin/busctl" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$mtp_bin/setpriv" <<'STUB'
#!/bin/bash
while [[ ${1:-} == --* ]]; do shift 2; done
exec "$@"
STUB

# As in real gio, -o monitors events and -m needs a location.
cat >"$mtp_bin/gio" <<'STUB'
#!/bin/bash
case "$1 ${2:-}" in
  "mount -li")
    if [[ -z ${TEST_PLUG_IN:-} || -e $TEST_PLUG_IN ]]; then
      cat "$TEST_LISTING"
    fi
    touch "$TEST_LOG.listed"
    ;;
  "mount -o")
    if [[ -n ${TEST_PLUG_IN:-} ]]; then
      until [[ -e $TEST_LOG.listed ]]; do sleep 0.02; done
      touch "$TEST_PLUG_IN"
      echo "Volume added:   'Pixel 8'"
    fi
    ;;
  "mount -m") exit 1 ;;
  "mount "*) printf 'gio %s\n' "$*" >>"$TEST_LOG" ;;
esac
STUB
chmod +x "$mtp_bin"/*

run_mtp_automount() {
  : >"$test_tmp/mtp-calls.log"
  rm -f "$test_tmp/mtp-calls.log.listed" "$test_tmp/plugged"
  TEST_LOG="$test_tmp/mtp-calls.log" TEST_LISTING="$test_tmp/mtp-listing" \
    TEST_EXPECT=mtp://Google_Pixel_8_12345/ PATH="$mtp_bin:$PATH" \
    timeout 30 bash "$ROOT/bin/omarchy-drive-automount" ||
    fail "automount exits cleanly when its monitor ends"
}

pixel_volume='Volume(0): Pixel 8
  Type: GProxyVolume (GProxyVolumeMonitorMTP)
  activation_root=mtp://Google_Pixel_8_12345/
  can_mount=1
  should_automount=1'

# An unrelated mount listed after the phone must not drop it.
printf '%s\nMount(0): share -> smb://nas/share/\n  default_location=smb://nas/share/\n' "$pixel_volume" >"$test_tmp/mtp-listing"
run_mtp_automount
grep -qx 'gio mount mtp://Google_Pixel_8_12345/' "$test_tmp/mtp-calls.log" ||
  fail "automount mounts unmounted MTP volumes with should_automount=1" "$(cat "$test_tmp/mtp-calls.log")"
pass "automount mounts unmounted MTP volumes with should_automount=1"

printf '%s\n' "$pixel_volume" >"$test_tmp/mtp-listing"
TEST_PLUG_IN="$test_tmp/plugged" run_mtp_automount
grep -qx 'gio mount mtp://Google_Pixel_8_12345/' "$test_tmp/mtp-calls.log" ||
  fail "automount mounts an MTP volume plugged in after startup" "$(cat "$test_tmp/mtp-calls.log")"
pass "automount mounts an MTP volume plugged in after startup"

# The eligible Pixel is the control proving the scan ran.
cat >"$test_tmp/mtp-listing" <<EOF
Volume(0): Tablet
  activation_root=mtp://Mounted_Tablet_1/
  should_automount=1
  Mount(0): Tablet -> mtp://Mounted_Tablet_1/
    default_location=mtp://Mounted_Tablet_1/
Volume(1): Locked Phone
  activation_root=mtp://Locked_Phone_999/
  should_automount=0
$pixel_volume
EOF
run_mtp_automount
grep -qx 'gio mount mtp://Google_Pixel_8_12345/' "$test_tmp/mtp-calls.log" ||
  fail "automount still mounts the eligible phone beside skipped volumes" "$(cat "$test_tmp/mtp-calls.log")"
! grep -qE 'Mounted_Tablet|Locked_Phone' "$test_tmp/mtp-calls.log" ||
  fail "automount skips already-mounted and should_automount=0 MTP volumes" "$(cat "$test_tmp/mtp-calls.log")"
pass "automount skips already-mounted and should_automount=0 MTP volumes"
