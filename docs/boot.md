# Booting with systemd-boot

New full-disk UEFI x86 installs default to systemd-boot; free-space installs beside Windows boot systemd-boot from Windows' ESP where the installer can do that safely (see Partitions), and keep Limine otherwise; older x86 installs and Intel Macs default to Limine until `omarchy-boot-switch` moves them. Secure Boot on stock hardware needs a Microsoft-signed shim, and shim review's established second stages are GRUB and systemd-boot. This page is the reference for the systemd-boot side. BIOS installs stay on Limine, and Apple Silicon on its own platform package.

## Which loader a machine boots

`omarchy-boot-backend` prints `systemd-boot`, `limine` or `none`: `limine` while Limine is installed, also as the fallback after a switch (see The switch), since it owns snapshots, restore and reset then. `--managed` prints every loader whose boot images must be kept current, which is both of them from the moment a switch is staged until Limine is retired. Code that changes the initramfs or the kernel command line goes through two commands that handle both loaders:

- `omarchy-boot-cmdline set NAME PARAMS...` / `unset NAME` / `get NAME`. On Limine this writes `/etc/limine-entry-tool.d/NAME.conf` as `KERNEL_CMDLINE[default]+=" PARAMS"`. On systemd-boot it writes `/etc/cmdline.d/NAME.conf` with the plain parameters. Before any loader tooling is installed, which is early in an install, it writes the Limine format.
- `omarchy-boot-rebuild [PKGBASE...]` rebuilds the boot images and exits non-zero on any failure. That includes `limine-mkinitcpio` reporting a kernel it couldn't build while still exiting 0.

Call those, never `limine-mkinitcpio`, `limine-update` or `mkinitcpio -P` directly.

## Partitions

systemd-boot starts from an ESP and reads `loader/loader.conf` there. It lists the boot images (UKIs under `EFI/Linux/`) on that ESP and on an Extended Boot Loader partition (XBOOTLDR, GPT type `bc13c2ff-59e6-4262-a352-b275fd6f7172`) on the same disk. Omarchy calls the partition its images go on `$BOOT`, as the Boot Loader Specification does.

- **One ESP.** Every machine that switched from Limine, and most installs: the ESP at `/boot`, or at `/efi` where an unencrypted free-space install put it, holds the loader, `loader.conf` and the images.
- **Beside Windows.** Windows' ESP (100–260 MB) is too small for several 80 MB images, so a free-space install next to Windows boots from Windows' ESP, mounted at `/efi`, and keeps its images on its own vfat XBOOTLDR partition, mounted at `/boot`. Omarchy writes only `EFI/systemd/systemd-boot<arch>.efi` and `loader/loader.conf` on Windows' ESP, never `EFI/Microsoft` and never the firmware's fallback path `EFI/BOOT/BOOT<ARCH>.EFI`. The fallback rule doesn't depend on reading the layout right: neither `omarchy-boot-switch install` nor the signed loader ever writes a fallback loader onto an ESP that has `EFI/Microsoft` on it. Everything else, every image, the space checks, cleanup and the splash colors credential that systemd-stub reads beside the image it starts, is on the XBOOTLDR partition. With Secure Boot's Type 1 entries opted in, the entries (`loader/entries/*.conf`) and the kernels they name go there too, since an entry's paths are relative to the partition it is on; the ESP gets only the signed loader and `loader.conf`.

`omarchy-boot-partitions` decides, printing the ESP and `$BOOT`, from `/etc/fstab` and the live mounts together, which must agree on each of `/efi` and `/boot`:

- vfat at `/boot` alone, or at `/efi` alone, is one ESP; `/boot` mounted from the ESP at `/efi` is that ESP too. Not where that would hide a split layout: a lone `/boot` that is an XBOOTLDR partition, or an `/efi` whose disk has an XBOOTLDR partition that nothing mounts at `/boot` (a snapshot's fstab without that row), is refused;
- vfat at both is the split layout only where `/efi` reads as an ESP and `/boot` as the one XBOOTLDR partition on the same disk, which is where systemd-boot looks for it;
- anything else is refused, with the reason on stderr: an XBOOTLDR partition on another disk, or two on the ESP's, a second ESP at `/boot`, a partition type or device that can't be read, an fstab source that names no partition or, as a FAT serial number, more than one, a volume mounted from another partition or as another filesystem than fstab says, and either volume not mounted (an automount that hasn't mounted counts as not mounted). A layout that can't be told never collapses into one ESP, which would put the images on Windows' ESP.

`omarchy-boot-sync`, `omarchy-boot-switch`, `omarchy snapshot boot` and the splash colors all ask it, and none of them writes where it refuses: the sync runs only `cmdline` and `preferred`, the switch reports it from `--check` and refuses `install`, `confirm`, `revert` and the switch itself, and the splash colors skip the credential. `--fstab FILE --devices` reads another root's fstab alone, as a factory reset does. `OMARCHY_BOOT_ESP` names the ESP instead, and `OMARCHY_BOOT_XBOOTLDR` the XBOOTLDR partition beside it; with only the first set, the ESP holds the images too. Named that way, the writers still check both are mounted vfat and are two filesystems before writing, and that `omarchy-boot-partitions --expect ESP BOOT` agrees: the installer and a factory reset name the layout, but it is checked against fstab, the mounts and the partition types all the same. An ESP named at a mountpoint other than `/efi` or `/boot` keeps only the first check.

**Windows in the menu.** systemd-boot lists Windows by itself when `EFI/Microsoft/Boot/bootmgfw.efi` is on the ESP it starts from, whichever layout. `omarchy-boot-sync windows` runs at every boot once the switch is `promoted` (from `omarchy-boot-confirm.service`, and once at the end of an install):

- while Windows is there, a lone `timeout 0` (Omarchy's own) becomes `timeout 5`, so the menu shows; a `loader.conf` with any other timeout, or more than one, is left alone;
- `reboot-for-bitlocker` is never set: what an earlier version set, after its own comment, goes at the next boot, and a `reboot-for-bitlocker` line the user wrote is left alone;
- the line it sets follows a comment line of its own saying so, so the change and its record are one write. Undoing it, once Windows has gone, turns back exactly that line, and only while it is still what was set: a line the user changed since is theirs, and a timeout they added later is never touched. A last line without its newline gets one first, so nothing is appended onto it.

**BitLocker.** Chainloaded by systemd-boot, Windows on a BitLocker drive that seals its key to the TPM asks for its recovery key, because the TPM measured a different boot path. `reboot-for-bitlocker yes` in `loader.conf` avoids that: systemd-boot 262 then looks for a TPM and any drive with `-FVE-FS-` at byte 3, sets `BootNext` to the first `Boot####` in `BootOrder` whose description is exactly "Windows Boot Manager" (looked up as `Boot%04x`, so only all-digit numbers are found) and resets, so Windows starts from the firmware as it expects. Omarchy doesn't set it, because the conditions that matter are the firmware's, which Linux can't see, and with the option set systemd-boot has no way back to chainloading when one fails: Windows then can't start from systemd-boot's menu at all. Add it yourself when Windows asks for its BitLocker recovery key every time it is started from systemd-boot's menu, and check it works by starting Windows from that menu once. It needs all of these:

- the firmware exposes a TPM to boot loaders (one Linux sees at `/sys/class/tpm/tpm0` may still be firmware-hidden);
- the firmware presents the BitLocker drive as an EFI Block I/O device with a block size from 512 to 4096 bytes and a readable first block;
- the first "Windows Boot Manager" in `BootOrder`, under an all-digit `Boot####`, is the Windows on the ESP systemd-boot runs from (`efibootmgr -v` shows its `HD()` partition and `\EFI\Microsoft\Boot\bootmgfw.efi`), not another disk's;
- the firmware honours `BootNext` and keeps that entry.

If Windows stops starting from systemd-boot's menu, start it from the firmware's own boot menu and remove the line, or write `reboot-for-bitlocker no`.

## Boot images

On systemd-boot, every kernel build is a boot image.

- **What an image is.** The kernel, the initramfs and the command line in effect, kept in the boot store `/var/lib/omarchy/boot`. Each image has a `manifest` with `PKGBASE`, `KVER`, `CMDLINE` and `CREATED`.
- **The boot store.** A top-level btrfs subvolume, `@omarchy-boot`, mounted from `/etc/fstab`. A snapshot restore never rolls it back, and it sits on the encrypted root. Every writer checks it is really mounted there first.
- **The command line.** `/etc/kernel/cmdline`, then Omarchy's defaults (`default/boot/cmdline-defaults.conf`, unless `/etc/cmdline.d/omarchy-defaults.conf` replaces them), then `/etc/cmdline.d/*.conf` in name order. `omarchy-boot-sync cmdline` prints the result.

When Secure Boot is off, `omarchy-boot-sync` builds one UKI per image with `ukify` and publishes it as `$BOOT/EFI/Linux/omarchy-<machine-id[0:8]>-<pkgbase>-<hash>.efi` (see Partitions). With opt-in Secure Boot enabled, `omarchy-boot-sync` publishes Type 1 entries that reference signed kernels instead, on `$BOOT` too (see [`docs/secure-boot.md`](secure-boot.md)); the UKI profile and entry-ID layout below applies when Secure Boot is off:

- **Profiles.** The live system and every snapshot pinned to that image are profiles inside it. systemd-boot lists each profile as its own entry. A snapshot profile's command line points `rootflags=subvol=` at `@/.snapshots/N/snapshot` and adds `noresume`.
- **Entry IDs.** Profile 0 is named after the file. The others are `<file>@<profile ID>`.
- **Titles and order.** Each profile's `.osrel` carries the menu title (`PRETTY_NAME="Snapshot 12"`, `TITLE=<description> · <date>`) and its order (`IMAGE_VERSION`: the live system on top, then snapshots newest first).
- **Tiny Omarchy.** The preferred kernel's live image carries one more profile, "Tiny Omarchy": the same command line with `omarchy.tiny` and, as a snapshot's, `noresume`, which makes that boot Tiny (`omarchy-system-reboot-tiny`), a way back in when the desktop won't start. It comes after the kernels and before the snapshots (`IMAGE_VERSION` 500000).
- **Published state.** `$STORE/entries` maps profile IDs to entry IDs. The sync sets `loader.conf`'s `default`, on the ESP, to the preferred kernel's live entry (`omarchy-boot-sync prefer PKGBASE`, used by `omarchy-kernel set`).
- **Writing and cleanup.** Images are written beside the old file and renamed over it, after checking the space on `$BOOT`. The sync deletes only its own namespace's files, and never the image a pending one-shot boot points at.

A snapshot is pinned to the image that was current when it was taken (`/.snapshots/N/omarchy-boot-image`), not just to a kernel version. Rolling back from a broken kernel, initramfs or command-line change therefore boots the old ones. Images stay while a pin, the current pointer, the backup or a pending restore needs them.

The pipeline:

- **Pacman.** `omarchy-boot-systemd` owns `/etc/pacman.d/hooks/90-mkinitcpio-install.hook` and `60-mkinitcpio-remove.hook`. They override mkinitcpio's with the same triggers and run `omarchy-boot-rebuild --pacman-install`/`--pacman-remove`. Both run after the transaction: a kernel upgrade removes the old version's `vmlinuz` too, and its image stays published until the new one is built. The sync drops the current image of a kernel that is no longer installed.
- **Omarchy initcpio hooks.** `omarchy-settings` installs `omarchy-snapshot-overlay` and `omarchy-restore` under `/etc/initcpio/{hooks,install}/` (which `mkinitcpio` searches ahead of `/usr/lib/initcpio/`) so routine settings upgrades do not fire `90-mkinitcpio-install.hook` when those hooks have not changed. Instead, `91-omarchy-initcpio-rebuild.hook` runs `omarchy-boot-sync-initcpio --pacman-hook`, which hashes `/etc/initcpio/{hooks,install}/omarchy-*` and `/etc/mkinitcpio.conf.d/*.conf` against `/var/lib/omarchy/initcpio.sha256` and runs `omarchy-boot-rebuild` only when the content actually changed.
- **Snapper.** The plugin `/usr/lib/snapper/plugins/20-omarchy-boot` pins each new root snapshot and starts `omarchy-boot-sync.service`. Snapper plugins must stay fast and not call snapper.
- **`omarchy snapshot create`.** Waits for the sync, so an update only goes ahead once its rollback point has a boot entry.
- **kernel-install.** Its `50-mkinitcpio` and `90-uki-copy` plugins are masked in `/etc/kernel/install.d/`, so nothing else publishes UKIs.

## The switch

Update > Secure Bootloader (`omarchy-update-secure-bootloader`) is how a person starts it: what will happen, then `--check`, one confirmation, `--yes` and a reboot. The row shows only where `omarchy-boot-switch --available` passes, which asks without root what the machine is: its platform, UEFI, not an Intel Mac, not already switched, Limine through `limine-entry-tool`, a btrfs root. Everything that can be put right first is left to `--check`, so the row never vanishes over something with a remedy and the terminal says what it is.

The switch adds systemd-boot beside Limine and takes nothing of Limine's away. Limine stays installed as the fallback, with its packages, its NVRAM entry, its files on the ESP and its snapshots, and its own pacman hook keeps building its images. That is what keeps the way back cheap.

**What it refuses.** `--check` stops on what the switch doesn't handle rather than guessing at it:

- another system on the ESP: a systemd-boot or `loader.conf` there before the switch, anything in `loader/entries`, an image in `EFI/Linux` that isn't this machine's (`omarchy_*`, `<machine-id>_*`, `omarchy-<machine-id[0:8]>-*`), or a top-level entry in Limine's menu other than this machine's Omarchy, the fallback, Windows on this ESP, or the `Systemd-boot` entry Limine's `FIND_BOOTLOADERS` adds. systemd-boot would list the other system's images beside Omarchy's, or replace its systemd-boot;
- an XBOOTLDR partition at `/boot`: a switched machine boots from one ESP, as Limine does (installs beside Windows use the split layout from the start, see Partitions);
- Secure Boot on in the firmware: systemd-boot's images aren't signed until Omarchy's Secure Boot is set up;
- Limine booting the kernel without a unified image (`ENABLE_UKI=no`, as on the DGX Spark);
- an ESP without room for systemd-boot's images beside Limine's, which stay: one per installed kernel (less what an earlier attempt already staged), then room for three more writes (each loader's next image beside its old one, and Limine's next snapshot copy) or, if that is more, for Limine's next snapshot copy under `LIMIT_USAGE_PERCENT` in `/etc/limine-snapper-sync.conf` (85% unless set), past which Limine adds no more snapshots; and less than 2 GB free on the root for the stored images;
- Limine's loader missing from `EFI/limine`, so it can't have a firmware entry of its own;
- a boot into a snapshot, a root that isn't `@`, snapper not set up, owner setup pending, a package transaction running, this version's initramfs hooks not installed yet, or a Limine command line the switch can't carry over exactly. The command line is read as `limine-entry-tool` reads it, its drop-ins first and `/etc/default/limine` last, `+=` adding and `=` starting over (as installers up to v3.4.2 wrote `/etc/default/limine`), and checked against `limine-entry-tool --get-cmdline`. An ESP behind an autofs mount is read where it is actually mounted.

`omarchy-boot-switch` records its phase in `$STORE/state`.

- **`staged`.**
  - The store is created.
  - The command line is copied out of Limine's config: `/etc/default/limine` becomes `/etc/kernel/cmdline`, and each drop-in still in effect becomes `/etc/cmdline.d/<same name>.conf`; where an `=` dropped Omarchy's defaults from Limine's command line, an `/etc/cmdline.d/omarchy-defaults.conf` of comments leaves them off systemd-boot's too. Limine's own files stay as they are. Every file the switch writes outside the ESP and the store (these, the kernel-install masks, the trial hook, the guard below) is listed in `$STORE/written`, which the store starts with, before it is written, and one that was there already is kept in `$STORE/backup/files`; the command line files are written through a fresh file renamed over the old, so a symlink there is replaced, never written through.
  - The result is checked against `limine-entry-tool --get-cmdline`: the same parameters, with repeated ones in the same order.
  - systemd-boot is copied to `EFI/systemd/` next to Limine, `loader.conf` to `loader/`, and its images are built; staging stops unless they verify and the default `loader.conf` names is published. From here on `95-omarchy-boot-trial.hook` keeps them current next to Limine's own hook.
- **`trial`.** Limine's route back is resolved by what it starts, not by `BootCurrent`: an active NVRAM entry whose device path is Limine's loader in `EFI/limine` on this ESP. Where there is none (Limine booting only through the fallback path, which Windows may own), the switch creates one, "Limine", and revert deletes it. An NVRAM entry, "Omarchy Boot", is created and set as `BootNext`, and the boot that armed it is recorded by its boot ID. Limine's entry goes first in `BootOrder`, even ahead of Windows on a Windows-first machine, so a trial that hangs comes back to Limine after a reset. Omarchy Boot goes last rather than nowhere: some firmware ignores `BootNext` for an entry that isn't in `BootOrder` (#21261). Every boot order and `BootNext` the switch writes, here and later, is read back, and one the firmware didn't keep stops it.
- **`promoted`.** `omarchy-boot-confirm.service` proved the trial from inside: a boot other than the one that armed it, `LoaderInfo` from systemd-boot, started from Omarchy Boot (`BootCurrent`) or, where the firmware leaves `BootCurrent` stale (a Dell XPS 16 reports 0000), from its loader on this ESP (`LoaderDevicePartUUID`, `LoaderImageIdentifier`), `LoaderEntrySelected` naming the default image `loader.conf` names and the switch published, rather than another kernel's, Limine's or Limine at the fallback path, systemd-stub's `StubImageIdentifier` agreeing where it is set, the live root, and images that verify. Omarchy Boot then takes Limine's place (the entry that started the boot staging ran in) in the boot order the machine had before the switch, with Limine's own entry right behind it, so whatever came before Limine (Windows on a Windows-first machine) is first again. The next login says Omarchy boots with systemd-boot. This is the end of the switch.
- **`trial-failed`.** Limine came back during the trial. The boot order goes back to the machine's own and the next login says why: `BootNext` still set means the firmware skipped it; otherwise the journal's boot after the arming one is the attempt, named with the first unit that failed in it, and no such boot means the attempt never reached the system (a hang in the initramfs keeps no journal). Its Report action opens `omarchy-debug --boot <attempt>`, which adds that boot's journal and the boot loader's state to the log. Running the switch again retries.

**Promoted, with Limine as the fallback.** systemd-boot starts the machine and `omarchy-boot-backend --managed` names both loaders, so a kernel update builds both loaders' images through their two pacman hooks, `omarchy-boot-cmdline` writes both formats and `omarchy-boot-rebuild` rebuilds both. `omarchy-boot-backend` alone still says `limine`, because snapshots stay Limine's: `limine-snapper-sync` lists them in Limine's menu, and nothing pins them to systemd-boot's images. `omarchy snapshot restore` refuses until the switch is reverted: systemd-boot would go on starting its images, built for the root as it is now, on the restored one, which may not have their kernel or know the switch at all. Booting a snapshot from Limine's menu works as before. A restore done anyway, from any root (Limine's own restore notification, or an older root's tools), is caught at the next boot: systemd-boot's images carry `omarchy-boot-guard` (`omarchy-boot-rebuild` adds it with `mkinitcpio -A` while the switch installs it in `/etc/initcpio`, and only to systemd-boot's images), which looks at the root it mounted. One without the boot store in its fstab (from before the switch) or without modules for this kernel gets Limine's entry moved to the front of the boot order (every other entry kept), written in efivarfs and read back, and a restart, so that boot and every later one start Limine, consistent with the root it restored. It tries once: a boot that reaches it with Limine's entry already first came past a Limine that no longer starts, and goes on as it is, as does one whose write didn't hold. Without Limine's entry, as once it is retired, the guard does nothing. systemd-boot's menu, behind Space, lists what it finds on the ESP: Omarchy's own entries, Windows when it is there, Limine's own image of the same system (as "Omarchy" with its kernel version, booting through that image), and Limine itself at the fallback path as "EFI Default Loader", which is the way into Limine's menu and its snapshots. The two Limine entries stay visible on purpose: systemd-boot can't hide or rename single entries (`auto-entries no` would hide Windows too), and Limine writes its images to `EFI/Linux` by a fixed name. Limine's menu may gain a "Systemd-boot" entry from `FIND_BOOTLOADERS`, which is harmless and goes on revert.

If the firmware starts Limine's own entry instead of Omarchy Boot (after a firmware update or an NVRAM reset, say), the next login says so once, with revert and Report offered, and nothing changes. Limine picked from systemd-boot's menu, or a snapshot booted from Limine's, is somebody's choice and says nothing.

**Revert.** `omarchy-boot-switch revert` works from every phase before `active`, and asks first in a terminal unless given `--yes`. It runs only from the live root. It drops the trial's pending `BootNext` (from efivarfs: efibootmgr 18 can't delete it where `Boot0001` doesn't exist) and puts back the boot order the machine had before the switch, each read back, and stops before removing anything if the firmware didn't keep either. Then it deletes the entries the switch created (Omarchy Boot, and Limine's if it made one; one already gone counts, so an interrupted revert resumes), removes `EFI/systemd`, `loader.conf` and this machine's `omarchy-<machine-id[0:8]>-*` images, takes away each file `$STORE/written` lists and puts back the copy of any that was there before, and removes the store. Nothing of Limine's needs restoring, because nothing was removed.

**Retiring Limine.** `omarchy-boot-switch retire-limine` is the one step that removes Limine, and only when asked, from a boot of the switch's own image. While Limine is still there to go back to, it checks that every installed kernel's image is published and verifies, and the default too; failing either leaves the switch as it was. Then `omarchy-boot-systemd` replaces `omarchy-boot` and the Limine packages, a snapshot is taken, pinned and published, so systemd-boot's menu has a rollback point that has the snapshot plugin installed, Limine's files, its per-snapshot copies and its NVRAM entry go, and `EFI/BOOT/BOOTX64.EFI` becomes systemd-boot where it was Limine. The package swap records itself in `final_step` before it starts, and retire-limine refuses while pacman's lock exists rather than taking it. A swap that fails with Limine's packages still whole clears the step, and revert works again; one interrupted after they went is finished by running retire-limine again, which takes over files an interrupted unpack left without an owner, only those omarchy-boot-systemd's own package lists; revert refuses from then on. The phase is then `active`. Snapshots are never deleted: those taken while Limine owned them stay, without a systemd-boot entry, for snapper to age out. Omarchy's Secure Boot needs Limine gone, so `omarchy-boot-sync secure-check`, which `omarchy-boot-secure` runs, refuses on a promoted machine and names this step.

## Installed with systemd-boot

`omarchy-boot-switch install [--no-efi-register] [--no-fallback] [--prefer PKGBASE] [--initramfs PKGBASE=FILE]` sets up a machine that never had Limine, straight to `active`. The ISO runs it in the new root once every boot drop-in is written, after swapping the image's `omarchy-boot` for `omarchy-boot-systemd` and registering the "Omarchy Boot" entry itself. It:

- creates the store and its fstab line;
- takes `/etc/kernel/cmdline` (or `/etc/default/limine`'s command line, if that's all there is) and moves any drop-ins written in Limine's format to `/etc/cmdline.d/`;
- writes nothing until the ESP, and an XBOOTLDR partition beside it, are mounted vfat and apart;
- keeps any systemd-boot and `loader.conf` already on the ESP in `$STORE/backup/esp` before replacing them, once per store: the store is this installation's, so what it finds there, even another Omarchy's, isn't;
- copies systemd-boot and `loader.conf` to the ESP, builds and verifies the images on `$BOOT`, and takes the fallback path unless told not to, another system's loader is there, or the ESP is Windows' beside an XBOOTLDR partition;
- with `--initramfs PKGBASE=FILE`, stores FILE as that kernel's initramfs instead of running mkinitcpio for it (`omarchy-boot-rebuild --initramfs`). The ISO passes the generic initramfs its root image carries, built without autodetect or early KMS, when nothing on the machine changed what the initramfs is built from. A missing file or a kernel that isn't installed builds as usual. An import touches `$STORE/prebuilt-initramfs`, and `omarchy-boot-confirm.service` schedules a background `omarchy-boot-rebuild --prebuilt` 30 seconds after the first live boot so subsequent boots get an autodetected early-KMS initramfs without waiting for a kernel update; if a package transaction overlaps or the rebuild fails, the marker stays for the next boot;
- registers and puts first the NVRAM entry, for the loader on the ESP, unless the caller does;
- shows the menu if Windows is on the ESP (`omarchy-boot-sync windows`).

An install beside Windows mounts Windows' ESP at `/efi` and the XBOOTLDR partition, on the same disk, at `/boot`, with both in the new root's `/etc/fstab`, before running it; `omarchy-boot-partitions` finds the layout from there, and `OMARCHY_BOOT_ESP=/efi OMARCHY_BOOT_XBOOTLDR=/boot` names it outright.

`omarchy-boot-backend` recognises such a machine by `omarchy-boot-systemd`'s snapper plugin, even where the store isn't mounted (a factory clone). A factory reset of it runs the same install in the clone, into a fresh `@omarchy-boot-next` store that replaces the old owner's `@omarchy-boot` once the clone is at `@`; the old owner's images leave `$BOOT` then too. The reset reads the clone's partitions with `omarchy-boot-partitions --fstab`, and stops before mounting anything it refuses. Beside Windows it mounts both, and names them to the install; of Windows' ESP it backs up and, if the reset fails, puts back only `EFI/systemd` and `loader`. The clone's default is staged as `loader/loader.conf.omarchy-reset` and read back before the clone is activated, so a missing default or a full ESP fails the reset while this system still boots. Renaming it to `loader.conf` and syncing that is part of activating the clone: if it fails, the old root goes back to `@` and the cleanup puts its boot files, `loader.conf` included, back, before the old boot store is retired or anything reports success. Only after it do the pending default and the old owner's images go. BIOS installs keep Limine: systemd-boot can't start on BIOS firmware. `OMARCHY_ISO_BOOT_LOADER=limine` keeps a UEFI install on Limine.

Update > Secure Bootloader offers the switch to anyone who looks for it; no update prompts for it. Once the Microsoft-signed shim ships, an update will offer it as "Upgrade to Secure Boot", together with the shim and Omarchy-signed kernels. `omarchy-boot-notify`, a user service at login, shows what the root side recorded (`notice_*` in the state).

## Restore

`omarchy snapshot restore N` (or `backup`) works from the live system or from a booted snapshot.

**Staging:** `omarchy-boot-sync restore-stage` writes a journal (`$STORE/restore/journal`), then:

1. snapshots the source to a writable `@restore-<tx>` at the btrfs top level;
2. records both roots by subvolume UUID, and the nested subvolumes directly under `@`;
3. publishes a maintenance profile carrying `omarchy.restore=<tx>`;
4. arms it as the one-shot entry.

It refuses while the swapfile holds a hibernation image, and blocks hibernation until the restore is done. When the swapfile's offset moved since the snapshot's image was built, it derives an image with the current `resume_offset` and fixes the staged root's own command line too.

**In the maintenance boot**, the `omarchy-restore` initramfs hook (a late hook, so after `resume`) unmounts the root it was about to boot and applies the journal with nothing running:

1. `@` becomes `@backup-<tx>`;
2. `@restore-<tx>` becomes `@`;
3. each nested subvolume moves onto its empty placeholder.

Every step checks what's already done, so power loss resumes, and a failure rolls back. With the same image as the running system (`SAME_IMAGE=1`) the hook mounts the new root and the boot continues. Otherwise it arms a one-shot of the restored root's own entry and reboots.

**On the first boot of the restored root,** `omarchy-boot-switch confirm` commits it:

- the restored image becomes current;
- the replaced root is recorded as the backup ("Before restore" in the menu);
- the backup before it is deleted.

`omarchy snapshot restore --cancel` drops a restore that's still pending.

The `omarchy-snapshot-overlay` hook boots read-only snapshots with a tmpfs overlay on top. It replaces `btrfs-overlayfs` on every install, Limine included.

## Not yet

- **Out-of-the-box Secure Boot via Microsoft-signed shim.** Opt-in x86_64 Secure Boot with Omarchy's hardware-backed Root CA, signed `systemd-boot`, signed `linux-omarchy`, kernel lockdown, and Type 1 BLS entries is documented in [`docs/secure-boot.md`](secure-boot.md). Factory Secure Boot without entering Setup Mode awaits the Microsoft-signed Omarchy shim.
- **ARM hardware tests.** aarch64 machines (generic UEFI, Snapdragon, N1x, GB10) take the same path with the aa64 loader, Snapdragon's device trees from `/etc/kernel/uki.conf` in every image, and N1x's console parameters in `/etc/cmdline.d`. None has been booted on real hardware yet. The DGX Spark's Limine workaround (no UKI) isn't applied on systemd-boot, which doesn't claim the memory Limine frees.
- **Factory reset** on a machine that switched returns it to Limine, which the factory root was installed with. The reset runs `limine-install --no-efi-register` in the factory root and gives Limine a boot entry behind systemd-boot. Once the factory root is at `@`, it puts Limine first, makes Limine the fallback loader again if systemd-boot had taken it, and removes systemd-boot's entry and files, the old system's boot images, the boot store and any `@backup-*`/`@restore-*` roots. A reset that fails earlier leaves systemd-boot booting. The reset refuses while a switch keeps Limine, in any phase before `active` (revert returns the machine to Limine, as the reset would), while a snapshot restore waits for its reboot, and while Secure Boot is enabled in boot state (`secure_boot=enabled`).
