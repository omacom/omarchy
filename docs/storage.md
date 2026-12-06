# Storage layout and growing the root

## The installed layout

A full-disk install is LUKS over the whole main partition, an LVM volume group on it, and one XFS logical volume for the root:

```
/boot        ESP (vfat)
nvme0n1p2    LUKS2, unlocked as cryptlvm
└─ cryptlvm
   └─ omarchy-root  LVM logical volume in volume group "omarchy"
      └─ /          XFS
```

The boot command line is archinstall's for that layout: `cryptdevice=UUID=<pv>:cryptlvm root=/dev/omarchy/root rootfstype=xfs`. The initramfs hooks are `encrypt` then `lvm2` (the runtime's baseline in `etc/mkinitcpio.conf.d/00-omarchy-hooks.conf`), so the LUKS mapping exists before LVM scans for it.

XFS grows online and LVM can take new physical volumes while it is mounted, which is what makes the disk addition below possible. The root mounts `noatime,logbsize=256k`: `logbsize` is the one XFS mount option that materially improves metadata throughput (fewer journal I/Os), and `discard` is left off because the fstrim timer the installer arms trims in the background instead of stalling writes.

The trade is that XFS has no snapshots: the boot store, Snapper, snapshot boot, factory reset and the swapfile layout hibernation uses are all btrfs-only, and their commands and menu rows are absent or refuse on an XFS root.

## Adding a disk

`omarchy disk autogrow` grows the root by whole disks:

- `omarchy disk autogrow` (or `status`) shows the root's device ancestry and whether automatic growth is on.
- `omarchy disk autogrow grow [device...]` finds blank internal disks the root does not use (or takes the ones named), LUKS-formats each with the root's passphrase, adds it to the volume group, and runs `lvextend` + `xfs_growfs /`. A disk with a partition table, any filesystem or other signature, a child device, or removable media without `--include-removable` is never taken.
- `omarchy disk autogrow enable` writes `/etc/omarchy/disk-autogrow.conf`, which lets `omarchy-disk-autogrow.service` run from udev's disk-add events (`etc/udev/rules.d/99-omarchy-disk-autogrow.rules`).
- `omarchy disk autogrow disable` removes it.

Each added disk is recorded in `/etc/crypttab.initramfs`, so the next boot unlocks it with the same passphrase. systemd caches one passphrase across the prompts.

## Unattended growth

A passphrase needs a terminal, so the udev-triggered service can only report a new disk unless a key file exists. With a key at `/etc/omarchy/lvm-grow.key` (or `KEYFILE=` in the config), the service formats and adds the disk with no one present, and `99-omarchy-lvm-grow-key.conf` puts that key into the initramfs so the extra volumes unlock at boot. The key file is the security tradeoff of unattended growth: anyone who reads it, or the initramfs, can unlock the added disks.

With more than one encrypted physical volume, the root's initramfs is built with `sd-encrypt` instead of the busybox `encrypt` hook: the busybox hook unlocks a single `cryptdevice`, while `sd-encrypt` also unlocks the extra volumes from `/etc/crypttab.initramfs`. The hooks baseline notices the multi-PV volume group from the installed `/etc/kernel/cmdline` when the initramfs is built.

Losing one of the added disks loses the volume group, and with it the root: the extra disks are part of the filesystem, not a backup.
