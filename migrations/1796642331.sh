echo "Mount /tmp on a disk-backed btrfs subvolume instead of the size-capped tmpfs"

# systemd's tmp.mount gives /tmp a tmpfs of size=50% of RAM: on machines that
# build software (pnpm stores, PR clones, build trees) it fills up to the hard
# cap while costing RAM. A dedicated subvolume on the root disk removes both
# problems; systemd-tmpfiles still cleans /tmp entries older than 10 days
# (tmpfiles.d/tmp.conf). The fstab entry takes effect at the next boot.

# Already configured, by this migration or by hand: nothing to do.
if grep -Eq '^[^#[:space:]]+[[:space:]]+/tmp[[:space:]]' /etc/fstab; then
  exit 0
fi

# Omarchy roots are btrfs; anything else keeps the default tmpfs.
[[ $(findmnt -no FSTYPE /) == "btrfs" ]] || exit 0
# A symlinked /tmp would break the mount; leave it alone.
[[ -L /tmp ]] && exit 0

root_device=$(findmnt -no SOURCE / | sed 's/\[.*\]//')
root_uuid=$(findmnt -no UUID /)

sudo bash -euo pipefail -c '
  top=/run/omarchy-migration-tmp-top
  mkdir -p "$top"
  mount -o subvolid=5 "$1" "$top"
  trap "umount \"$top\" 2>/dev/null || true; rmdir \"$top\" 2>/dev/null || true" EXIT

  if ! btrfs subvolume show "$top/@tmp" >/dev/null 2>&1; then
    btrfs subvolume create "$top/@tmp"
  fi
  chmod 1777 "$top/@tmp"

  cp -a /etc/fstab "/etc/fstab.$(date +%Y%m%d%H%M%S).bak"
  printf "\n# /tmp on disk (btrfs subvolume) instead of tmpfs - avoids the RAM cap filling up\n%s\t/tmp\tbtrfs\trw,noatime,compress=zstd:1,ssd,discard=async,space_cache=v2,subvol=/@tmp,nosuid,nodev\t0\t0\n" "$2" >> /etc/fstab
' _ "$root_device" "$root_uuid"

omarchy-state set reboot-required
