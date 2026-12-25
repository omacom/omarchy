# Storage layout and growing the root

## The installed layout

A full-disk install is a GPT disk with an ESP at `/boot` and one encrypted root partition:

```
/boot        ESP (vfat)
nvme0n1p2    LUKS2, unlocked as omarchy_root
└─ omarchy_root
   └─ /       Btrfs with @, @home, @log and @pkg subvolumes
```

The root is an unpacked Btrfs image: `@` is mounted at `/`, with `@home`, `@log` and `@pkg` under it. Snapper, snapshot boot, the boot store, factory reset and the swapfile layout hibernation uses all rely on Btrfs.

## Multi-disk installs

A full-disk UEFI install can span several disks. Every selected disk gets the same layout (a 2 GiB ESP and a LUKS2 root partition), all root partitions are unlocked with the same passphrase, and they form **one Btrfs filesystem** with a RAID profile. The installer uses RAID0, which adds the disks' capacity and speed but keeps no copy of anything: if one disk fails, the whole filesystem is lost. Convert to RAID1 later with `omarchy disk rebuild --profile raid1` when the disks are meant for redundancy instead.

```
/boot        ESP on disk 1 (a copy of it on every other disk)
nvme0n1p2    LUKS2 omarchy_root0 ─┐
nvme1n1p2    LUKS2 omarchy_root1 ─┴─ one Btrfs: / (RAID0)
```

- Each disk asks for its passphrase at boot: multi-disk installs do not enroll TPM2 unlock yet, so expect one prompt per disk, with systemd caching the passphrase where it can.
- The boot ESP is mirrored onto every disk, so any disk can start the system. The mirrors are listed by GPT partition UUID in `/etc/omarchy/boot-mirrors.conf` and kept in sync by `omarchy-boot-mirror` (run by `omarchy-boot-rebuild` after new boot images are published).
- The initramfs switches to the systemd `sd-encrypt` hook when the root is unlocked from more than one LUKS volume; the busybox `encrypt` hook unlocks only one.

## Growing the root with another disk

`omarchy disk grow` adds whole disks to the root Btrfs filesystem:

- `omarchy disk grow` (or `status`) shows the root's device ancestry, the Btrfs devices and the blank disks that could be added.
- `omarchy disk grow [device...]` finds blank internal disks the root does not use (or takes the ones named), makes an ESP and an encrypted root partition on each, unlocks them with the root's passphrase, adds them with `btrfs device add`, and balances every chunk to the RAID profile. The ESP joins the boot mirrors.
- `--profile raid0|raid1|raid10|…` picks the profile. Without it, a filesystem that is already redundant keeps its profile and everything else converts to RAID0.
- `--no-balance` only adds the space: new data can use it immediately, but the existing chunks are not rewritten to the new disks.
- `--include-removable` allows USB disks, which are skipped otherwise.

A bare `omarchy disk grow` or `omarchy disk rebuild` shows the status; any option or device name runs the action.

The balance rewrites every chunk and can take hours on a full disk. The script refuses a disk with a partition table, a filesystem or any other signature, a disk with partitions or holders, and the disks the root already lives on.

The new disk's LUKS volume is unlocked with the root's passphrase. TPM2 automatic unlock is enrolled for the original root volume only, so the added disk asks for the passphrase at boot (systemd caches it where it can).

Adding a disk to a RAID0 filesystem does not make it redundant: the failure of any member loses everything. A disk added to a RAID1 filesystem is a usable copy, but Btrfs only keeps two copies, so a third disk does not survive two failures.

## Rebuilding after a disk is removed

`omarchy disk rebuild` puts redundancy back after a disk was removed, failed, or was pulled:

- `omarchy disk rebuild status` lists the present devices with their device ids, every missing device id, the data and metadata profiles, the boot mirrors, and the blank disks that could replace one.
- `omarchy disk rebuild [--yes] [--profile PROFILE] [device...]` replaces each missing device with a blank disk: the disk gets an ESP and an encrypted root partition unlocked with the root's passphrase, `btrfs replace` copies the missing device's extents onto it, crypttab and the kernel command line forget the gone volumes and learn the new one, the new ESP joins the boot mirrors (and gone ones are dropped), every chunk is balanced back to the profile, and the boot images are rebuilt.
- With no missing device (a disk removed with `btrfs device remove`), it only balances the chunks back to the profile.
- `--profile` picks the profile; without it a redundant layout keeps its profile and anything else becomes RAID1.
- A RAID0 (RAID5/6) filesystem with a missing disk has no copy of the data and cannot be rebuilt; the command says so and stops. Restore from a backup instead.

## Boot mirrors

`omarchy-boot-mirror` manages the ESP copies:

- `omarchy-boot-mirror list` shows the primary ESP and each mirror, with its device and whether it is attached.
- `omarchy-boot-mirror add PARTUUID` / `remove PARTUUID` edits `/etc/omarchy/boot-mirrors.conf`.
- `omarchy-boot-mirror sync` mounts each mirror, replaces its contents with the primary ESP's, and unmounts it. It refuses to touch a partition that is not the one the config names, and never writes to the primary ESP.

A mirror is matched by GPT partition UUID, never by FAT serial number (those can repeat).
