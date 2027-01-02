# System Snapshots

A snapshot is a saved copy of your system that you can boot back into when something breaks. Omarchy takes one automatically before every update, so a bad update is never more than a restart away from being undone. You can take your own at any time with `omarchy snapshot create`.

A snapshot covers the system, not your own files. It brings back the root filesystem, which is where the operating system and its packages live, but not `/home`. So it's the fix for a broken system update, and not a way to recover lost personal files. For those you need a backup of your own: see [snapshots are not backups](#snapshots-are-not-backups).

## Which bootloader do you have?

The bootloader is the small program that starts Omarchy when the machine turns on, and it's also where snapshots are listed at boot. Omarchy uses one of two, and the steps differ. Run `omarchy boot backend` to see which you have:

| It prints | You have | Found on |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | New UEFI installs |
| `limine` | Limine | Older installs, BIOS machines, and Intel Macs |

## With systemd-boot

1. **Boot the snapshot.** Pick _System > Snapshots_ in the Omarchy menu (`Super + Space`) and choose the snapshot you'd like to boot into. The machine restarts into it once. If the system won't start far enough for that, hold `Space` while the machine starts to see the boot menu, where every snapshot is listed newest first with its Omarchy version and date.
2. **Try it out.** A snapshot boots with a temporary layer on top of the root filesystem, so system changes are gone at the next reboot. Changes inside `/home` or Docker's data subvolumes (`@docker` and `@containerd`) still write directly to disk and survive the reboot.
3. **Make it your system.** Click the notification that appears when you log in, pick _System > Snapshots > Restore This Snapshot_, or run `omarchy snapshot restore`. The restore happens while the machine restarts.

The system as it was before the restore stays in the boot menu as _Before restore_, and `omarchy snapshot restore backup` puts it back.

From the terminal:

| Command | What it does |
| --- | --- |
| `omarchy snapshot list` | Lists the snapshots you can boot |
| `omarchy snapshot boot 12` | Restarts into snapshot 12 once |
| `omarchy snapshot restore 12` | Makes snapshot 12 the system at the next restart |
| `omarchy snapshot restore --cancel` | Changes your mind before that restart |

## With Limine

1. **Open the boot menu.** It stays hidden by default, so press any key as soon as Limine starts to bring it up.
2. **Boot the snapshot.** Choose the snapshot you'd like to boot into based on the date and version. The version of Omarchy at the time of the snapshot is shown in the bottom left corner.

   ![The Limine boot menu with a list of dated snapshots under Omarchy](images/snapshots-bootloader.webp)

3. **Make it your system.** Once you're logged in, a notification pops up telling you that you're in a bootable snapshot. Click it to start the restore, or run `omarchy snapshot restore`.

   ![A notification saying you are in a snapshot and should restore it before rebooting](images/snapshots-restore.webp)

A Limine install moves to systemd-boot when you run _Setup > Security > Secure Boot_ (see [Secure Boot](49-security.md#secure-boot)). That move can't be undone and deletes the snapshots taken before it, so make sure you don't need any of them first.

## What a restore doesn't touch

Because `/home` and Docker's data subvolumes aren't rolled back, a few things behave differently after a restore:

- **Your `~/.config` directory is kept as-is.** If you're rolling back to an earlier version of a library or application that stores its configuration files in a newer format, you'll have to sort that out manually.
- **Omarchy's record of which migrations have run is kept too.** It lives in your home directory, so migrations that ran after the snapshot was taken stay marked as done, even though the changes they made to the root filesystem have been rolled back, and the next `omarchy update` won't run them again. So if you update again after a restore and something an earlier update had set up is still missing, that's the likely reason.
- **Docker images, containers, and volumes stay untouched for snapshots taken after isolation.** On Btrfs installs where `/var/lib/docker` and `/var/lib/containerd` live in their own subvolumes (`@docker` and `@containerd`), root snapshots don't pin pruned image layers and rolling back a newer snapshot won't revert database volumes or container state. Restoring an older snapshot taken before `@docker` and `@containerd` were added to `/etc/fstab` (including the pre-update snapshot from the update that introduced isolation) brings back an `/etc/fstab` without those mounts, leaving Docker reading the older copy on `@` while your newer data stays intact in `@docker` and `@containerd`. To remount them after restoring a pre-isolation snapshot, return to the `Before restore` backup (`omarchy snapshot restore backup`) or run `omarchy update` so `omarchy-apply-docker` is installed again (its completed migration marker in `/home` keeps `omarchy update` from re-running the migration automatically), stop any running containers, and run `sudo omarchy-apply-docker --reattach`. Any files that were in `/var/lib/docker` or `/var/lib/containerd` on `@` are moved into `/var/lib/{docker,containerd}.pre-reattach.*` rather than deleted so nothing written after the restore is lost.

## Snapshots are not backups

Snapshots protect the system, not your work. They don't include your home directory, and they live on the same drive as everything else, so they can't bring back a file you deleted, and they're gone if the drive dies or the laptop is stolen. Omarchy doesn't back up your files for you. You have to pick a way and set it up.

The things worth keeping are all in your home directory: your documents, pictures, and projects, your settings in `~/.config`, and your keys in `~/.ssh`. Three easy ways to keep a second copy:

- **Sync to the cloud.** Install Dropbox with _Install > Service > Dropbox_ and keep your documents in its folder. See [commercial apps and services](22-commercial-apps-services.md).
- **Copy to an external drive.** Plug it in and check where it appears in Files. If it mounts at `/run/media/$USER/Backup`, run `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Later runs copy changed files and keep files you've deleted from the laptop. Use an encrypted drive if you're copying sensitive files such as SSH keys.
- **Copy to another machine.** The same `rsync` works over SSH: `rsync -a ~/Work/ nas:Work/`. For a folder you want mirrored continuously as you work, see `rsw` in [shell functions](28-shell-functions.md).

Code is safest pushed to a git remote. For which settings files are yours to keep, see [dotfiles](44-dotfiles.md).

Whichever you pick, a backup that sits in the same bag as the laptop only covers half of what can go wrong.
