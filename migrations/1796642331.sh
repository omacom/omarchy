echo "Mount /tmp on a disk-backed btrfs subvolume instead of the size-capped tmpfs"

# systemd's tmp.mount caps /tmp at 50% of RAM as tmpfs: build artifacts fill
# the cap and cost RAM. The setup itself lives in bin/omarchy-tmp-disk-setup,
# shared with the fresh-install path (install/post-install/tmp-disk.sh), which
# marks shipped migrations complete without running them. The fstab entry this
# adds takes effect at the next boot; systemd-tmpfiles keeps cleaning /tmp
# entries older than 10 days.

# Already configured, by an earlier run or by hand: nothing to do. fstab allows
# leading whitespace; a commented-out row does not count.
if grep -Eq '^[[:space:]]*[^#[:space:]]+[[:space:]]+/tmp([[:space:]]|$)' /etc/fstab; then
  exit 0
fi

# Omarchy roots are btrfs; anything else keeps the default tmpfs. A symlinked
# /tmp would break the mount; leave it alone.
if [[ $(findmnt -no FSTYPE /) != "btrfs" || -L /tmp ]]; then
  exit 0
fi

omarchy-tmp-disk-setup
omarchy-state set reboot-required
