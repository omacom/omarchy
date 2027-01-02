#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

sys_power="$tmp_dir/power"
swaps="$tmp_dir/swaps"
resume_conf="$tmp_dir/omarchy_resume.conf"

mkdir -p "$sys_power"

write_sleep_states() {
  printf '%s\n' "$1" >"$sys_power/state"
}

write_swaps() {
  {
    printf 'Filename\t\t\t\tType\t\tSize\t\tUsed\t\tPriority\n'
    printf '%s\n' "$@"
  } >"$swaps"
}

hibernation_available() {
  OMARCHY_SYS_POWER_PATH="$sys_power" \
    OMARCHY_SWAPS_PATH="$swaps" \
    OMARCHY_RESUME_CONF_PATH="$resume_conf" \
    OMARCHY_HIBERNATION_SWAP_FILE="$tmp_dir/swapfile" \
    "$ROOT/bin/omarchy-hibernation-available"
}

printf '%s\n' '6871947673' >"$sys_power/image_size"
write_sleep_states 'freeze mem disk'
write_swaps '/swap/swapfile                          file            62914556        0       0' \
  '/dev/zram0                              partition       8388604         0       100'
: >"$resume_conf"

hibernation_available || fail "hibernation is available with a resume config and swap the kernel will accept"
pass "hibernation is available with a resume config and swap the kernel will accept"

# The kernel lists "disk" only while it will accept a hibernation request, so a
# probe that ignores it offers a Hibernate entry that does nothing (#7730).
write_sleep_states 'freeze mem'

if hibernation_available; then
  fail "hibernation is unavailable when the kernel offers no disk sleep state"
fi
pass "hibernation is unavailable when the kernel offers no disk sleep state"

write_sleep_states 'freeze mem diskette'

if hibernation_available; then
  fail "hibernation is unavailable when only a longer state name contains disk"
fi
pass "hibernation is unavailable when only a longer state name contains disk"

rm "$sys_power/state"

if hibernation_available; then
  fail "hibernation is unavailable when the kernel has no sleep states at all"
fi
pass "hibernation is unavailable when the kernel has no sleep states at all"

# A kernel built without suspend offers hibernation and nothing else.
write_sleep_states 'disk'

hibernation_available || fail "hibernation is available when the kernel offers no other sleep state"
pass "hibernation is available when the kernel offers no other sleep state"

: >"$sys_power/image_size"

if hibernation_available; then
  fail "hibernation is unavailable when the hibernation image size does not read"
fi
pass "hibernation is unavailable when the hibernation image size does not read"

printf '%s\n' '6871947673' >"$sys_power/image_size"
write_sleep_states 'freeze mem disk'
write_swaps '/dev/zram0                              partition       8388604         0       100'

if hibernation_available; then
  fail "hibernation is unavailable when only zram swap is active"
fi
pass "hibernation is unavailable when only zram swap is active"

# Two 4 GiB swap areas cannot hold a single 6.4 GiB image.
write_swaps '/dev/sda2 partition 4194304 0 0' '/dev/sdb2 partition 4194304 0 0'
if hibernation_available; then
  fail "the image cannot span two active swaps"
fi
write_swaps '/dev/sda2 partition 4194304 0 0'
truncate -s 4G "$tmp_dir/swapfile"
if hibernation_available; then
  fail "the image cannot span active swap and the inactive swapfile"
fi
write_swaps '/dev/sda2 partition 4194304 0 0' '/swap/zram-fallback file 8388608 0 0'
hibernation_available || fail "a disk swapfile with zram in its name can hold the image on its own"
pass "the image needs one sufficiently large swap area"

# Setup keeps the swapfile off until the moment it hibernates.
write_swaps '/dev/zram0 partition 8388604 0 100'
truncate -s 8G "$tmp_dir/swapfile"
hibernation_available || fail "hibernation is available while its swapfile is switched off"
pass "hibernation is available while its swapfile is switched off"
rm "$tmp_dir/swapfile"

write_swaps '/swap/swapfile                          file            1024            0       0'

if hibernation_available; then
  fail "hibernation is unavailable when swap is smaller than the hibernation image"
fi
pass "hibernation is unavailable when swap is smaller than the hibernation image"

write_swaps '/swap/swapfile                          file            62914556        0       0'
rm "$resume_conf"

if hibernation_available; then
  fail "hibernation is unavailable without the resume config"
fi
pass "hibernation is unavailable without the resume config"

# The image goes to the hibernation swapfile even while it is switched off, so
# whether hibernation is encrypted is judged by it too.
mock_bin="$tmp_dir/bin"
fstab="$tmp_dir/fstab"
mkdir -p "$mock_bin"
printf '#!/bin/bash\necho /dev/zram0\n' >"$mock_bin/swapon"
printf '#!/bin/bash\n[[ ${@: -1} == "$SWAP_FILE_PATH" ]] && echo "$ROOT_SOURCE[/@swap]"\n' >"$mock_bin/findmnt"
cat >"$mock_bin/lsblk" <<'SH'
#!/bin/bash
case ${@: -1} in
  /dev/mapper/root) echo '{"blockdevices":[{"name":"/dev/mapper/root","type":"crypt"}]}' ;;
  /dev/nvme0n1p2) echo '{"blockdevices":[{"name":"/dev/nvme0n1p2","type":"part"}]}' ;;
esac
SH
chmod +x "$mock_bin"/*
hibernation_encrypted() {
  PATH="$mock_bin:$PATH" SWAP_FILE_PATH="$tmp_dir/swapfile" ROOT_SOURCE="$1" \
    OMARCHY_HIBERNATION_SWAP_FILE="$tmp_dir/swapfile" OMARCHY_FSTAB_PATH="$fstab" \
    "$ROOT/bin/omarchy-hibernation-encrypted"
}

: >"$fstab"
if hibernation_encrypted /dev/mapper/root; then
  fail "zram alone is no encrypted hibernation"
fi
truncate -s 8G "$tmp_dir/swapfile"
printf '%s none swap noauto,pri=0 0 0\n' "$tmp_dir/swapfile" >"$fstab"
hibernation_encrypted /dev/mapper/root || fail "hibernation is encrypted when its switched-off swapfile is on an encrypted disk"
if hibernation_encrypted /dev/nvme0n1p2; then
  fail "hibernation is not encrypted when its switched-off swapfile is on a plain disk"
fi
pass "a switched-off hibernation swapfile decides whether hibernation is encrypted"
