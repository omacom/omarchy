# Booting with systemd-boot

New full-disk UEFI x86 installs default to systemd-boot. Free-space installs beside Windows can boot systemd-boot from Windows' ESP on installers that support the shared ESP layout (see Partitions). Other installers may keep Limine or use a separate ESP. Older x86 installs stay on Limine until `omarchy-boot-switch` moves them. Opt-in UEFI Secure Boot (`x86_64` and non-Apple `aarch64`) works with Omarchy's Root CA and `omarchy-boot-secure` (see [`docs/secure-boot.md`](secure-boot.md)). A Microsoft-signed shim is required only for stock factory keys or locked-down firmware that hides key management, and shim review's established second stages are GRUB and systemd-boot. This page is the reference for the systemd-boot side. BIOS installs and Intel Macs stay on Limine. The switch also leaves Limine in place on machines with an MBR EFI system partition. Apple Silicon uses its own platform package.

## BIOS/MBR installs (Limine)

A full-disk BIOS/MBR install uses Limine with a FAT `/boot` partition and a Btrfs root. The installer copies `limine-bios.sys` to `/boot/limine/` and runs `limine bios-install` on the whole disk. Omarchy's switch to systemd-boot and Secure Boot require UEFI.

**Check the boot entry.** Use a root shell on the installed system. From the live ISO, unlock the root if encrypted, mount its `@` subvolume at `/mnt` and its boot partition at `/mnt/boot`, then run `arch-chroot /mnt`.

- `omarchy-boot-backend` should print `limine`. Check that `/boot/limine/limine-bios.sys` exists.
- Inspect `default_entry` in `/boot/limine.conf` and find the entry it selects. Its `path:` and `module_path:` lines should reference the kernel and initramfs on `/boot`. Read `cmdline:` in that entry and compare the root device and subvolume with `findmnt -no SOURCE,OPTIONS /` and `/etc/fstab`. On an encrypted install, check that the unlock parameter names the LUKS device and that `root=` points to the mapper it opens. The live root uses `rootflags=subvol=@`.
- `limine-entry-tool --get-cmdline linux-omarchy` shows the command line a rebuild would use for `linux-omarchy`. Substitute the package base of the installed kernel you are checking. `omarchy-boot-cmdline get NAME` reads one named drop-in.

**Before changing the kernel or rebuilding.** Save a known-good copy of `/boot/limine.conf`, the kernel and initramfs it references, and the matching `/usr/lib/modules/<kernel-version>/` directory. Include `/etc/default/limine`, `/etc/limine-entry-tool.d/` and any custom initramfs settings. Keep this backup somewhere private outside both the `@` subvolume and `/boot`.

If the root needs a storage driver that the initramfs lacks, append the required modules in a `.conf` file under `/etc/mkinitcpio.conf.d/`, for example `MODULES+=(sata_nv)` for a controller that uses that driver. Run `omarchy-boot-rebuild` and check that it succeeds. Inspect the regenerated entry and use `lsinitcpio` on its initramfs to check the modules. Once the entry checks out, power off and test a cold boot.

**Keep the source command line.** Boot-critical parameters such as `root=` and the disk unlock settings are pinned in `/etc/default/limine` as `KERNEL_CMDLINE[default]`. A drop-in can suppress the fallback command line, so a rebuild with those parameters missing can generate an entry that cannot mount root. Use `omarchy-boot-cmdline set NAME PARAMS...` for additional parameters, then run `omarchy-boot-rebuild` and recheck the entry.

**Rollback.** If Limine still starts, press a key to open its menu and [boot and restore a snapshot](../manual/48-system-snapshots.md#with-limine) or select a known-good kernel if one is still installed. If the entry needs repair, use the live ISO and chroot as above. Restore the known-good command line and initramfs settings, then run `omarchy-boot-rebuild` for the installed kernel. To roll back the kernel instead, restore the saved boot files and matching modules together. A root snapshot alone omits the separate `/boot` partition. Rebuilding the entry cannot repair overwritten MBR boot code.

## Which loader a machine boots

`omarchy-boot-backend` prints `systemd-boot`, `limine` or `none`. `--managed` prints every loader whose boot images must be kept current, which is both of them while a switch is on trial. An Apple Silicon Mac has Limine's tools from its boot package but counts as `limine` only once it carries the Limine gate marker (`/var/lib/omarchy/limine.enabled`); before that it is `none`, and its own boot package builds its boot images, since the gate refuses a Limine build there (status 100). Code that changes the initramfs or the kernel command line goes through two commands that handle both loaders:

- `omarchy-boot-cmdline set NAME PARAMS...` / `unset NAME` / `get NAME`. On Limine this writes `/etc/limine-entry-tool.d/NAME.conf` as `KERNEL_CMDLINE[default]+=" PARAMS"`. On systemd-boot it writes `/etc/cmdline.d/NAME.conf` with the plain parameters. Before any loader tooling is installed, which is early in an install, it writes the Limine format.
- `omarchy-boot-rebuild [PKGBASE...]` rebuilds the boot images and exits non-zero on any failure. That includes `limine-mkinitcpio` reporting a kernel it couldn't build while still exiting 0.

Call those, never `limine-mkinitcpio`, `limine-update` or `mkinitcpio -P` directly.

## Partitions

systemd-boot starts from an ESP and reads `loader/loader.conf` there. It lists the boot images (UKIs under `EFI/Linux/`) on that ESP and on an Extended Boot Loader partition (XBOOTLDR, GPT type `bc13c2ff-59e6-4262-a352-b275fd6f7172`) on the same disk. Omarchy calls the partition its images go on `$BOOT`, as the Boot Loader Specification does. Omarchy requires a GPT disk for new switches because upstream `bootctl` does not support installing to an ESP on an MBR (`dos`) disk.

- **One ESP.** Every machine that switched from Limine, and most installs: the ESP at `/boot`, or at `/efi` where an unencrypted free-space install put it, holds the loader, `loader.conf` and the images.
- **Shared Windows ESP.** Windows' ESP (100–260 MB) is too small for several 80 MB images. When an install shares that ESP at `/efi`, it keeps its images on its own vfat XBOOTLDR partition at `/boot`. Omarchy writes only `EFI/systemd/systemd-boot<arch>.efi` and `loader/loader.conf` on Windows' ESP, never `EFI/Microsoft` and never the firmware's fallback path `EFI/BOOT/BOOT<ARCH>.EFI`. The fallback rule doesn't depend on reading the layout right: neither `omarchy-boot-switch install` nor the signed loader ever writes a fallback loader onto an ESP that has `EFI/Microsoft` on it. Everything else, every image, the space checks, cleanup and the splash colors credential that systemd-stub reads beside the image it starts, is on the XBOOTLDR partition. With Secure Boot's Type 1 entries opted in, the entries (`loader/entries/*.conf`) and the kernels they name go there too, since an entry's paths are relative to the partition it is on; the ESP gets only the signed loader and `loader.conf`.

`omarchy-boot-partitions` decides, printing the ESP and `$BOOT`, from `/etc/fstab` and the live mounts together, which must agree on each of `/efi` and `/boot`:

- vfat at `/boot` alone, or at `/efi` alone, is one ESP; `/boot` mounted from the ESP at `/efi` is that ESP too. Not where that would hide a split layout: a lone `/boot` that is an XBOOTLDR partition, or an `/efi` whose disk has an XBOOTLDR partition that nothing mounts at `/boot` (a snapshot's fstab without that row), is refused;
- vfat at both is the split layout only where `/efi` reads as an ESP and `/boot` as the one XBOOTLDR partition on the same disk, which is where systemd-boot looks for it;
- anything else is refused, with the reason on stderr: an XBOOTLDR partition on another disk, or two on the ESP's, a second ESP at `/boot`, a partition type or device that can't be read, an fstab source that names no partition or, as a FAT serial number, more than one, a volume mounted from another partition or as another filesystem than fstab says, and either volume not mounted (an automount that hasn't mounted counts as not mounted). A layout that can't be told never collapses into one ESP, which would put the images on Windows' ESP.

`omarchy-boot-sync`, `omarchy-boot-switch`, `omarchy snapshot boot` and the splash colors all ask it, and none of them writes where it refuses: the sync runs only `cmdline` and `preferred`, the switch reports it from `--check` and refuses `install`, `confirm`, `revert` and the switch itself, and the splash colors skip the credential. `--fstab FILE --devices` reads another root's fstab alone, as a factory reset does. `OMARCHY_BOOT_ESP` names the ESP instead, and `OMARCHY_BOOT_XBOOTLDR` the XBOOTLDR partition beside it; with only the first set, the ESP holds the images too. Named that way, the writers still check both are mounted vfat and are two filesystems before writing, and that `omarchy-boot-partitions --expect ESP BOOT` agrees: the installer and a factory reset name the layout, but it is checked against fstab, the mounts and the partition types all the same. An ESP named at a mountpoint other than `/efi` or `/boot` keeps only the first check.

**Windows in the menu.** systemd-boot lists Windows by itself when `EFI/Microsoft/Boot/bootmgfw.efi` is on the ESP it starts from, whichever layout. `omarchy-boot-sync windows` runs at every boot after the switch is `active` (from `omarchy-boot-confirm.service`, and once at the end of an install):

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
- **Tiny Omarchy.** The preferred kernel's live image carries one more profile, "Tiny Omarchy": the same command line with `omarchy.tiny` and, as a snapshot's, `noresume`, which makes that boot Tiny (`omarchy-system-tiny`), a way back in when the desktop won't start. It comes after the kernels and before the snapshots (`IMAGE_VERSION` 500000).
- **Published state.** `$STORE/entries` maps profile IDs to entry IDs. The sync sets `loader.conf`'s `default`, on the ESP, to the preferred kernel's live entry (`omarchy-boot-sync prefer PKGBASE`, used by `omarchy-kernel set`). Verification also checks whether a persistent EFI selection points at a different published Omarchy entry. A one-shot selection for a snapshot or restore leaves the persistent default alone.
- **Writing and cleanup.** Images are written beside the old file and renamed over it, after checking the space on `$BOOT`. The sync deletes only its own namespace's files, and never the image a pending one-shot boot points at.

A snapshot is pinned to the image that was current when it was taken (`/.snapshots/N/omarchy-boot-image`), not just to a kernel version. Rolling back from a broken kernel, initramfs or command-line change therefore boots the old ones. Images stay while a pin, the current pointer, the backup or a pending restore needs them.

The pipeline:

- **Pacman.** `omarchy-boot-systemd` owns `/etc/pacman.d/hooks/90-mkinitcpio-install.hook` and `60-mkinitcpio-remove.hook`. They override mkinitcpio's with the same triggers and run `omarchy-boot-rebuild --pacman-install`/`--pacman-remove`. Both run after the transaction: a kernel upgrade removes the old version's `vmlinuz` too, and its image stays published until the new one is built. The sync drops the current image of a kernel that is no longer installed.
- **Omarchy initcpio hooks.** `omarchy-settings` installs `omarchy-snapshot-overlay` and `omarchy-restore` under `/etc/initcpio/{hooks,install}/` (which `mkinitcpio` searches ahead of `/usr/lib/initcpio/`) so routine settings upgrades do not fire `90-mkinitcpio-install.hook` when those hooks have not changed. Instead, `91-omarchy-initcpio-rebuild.hook` runs `omarchy-boot-sync-initcpio --pacman-hook`, which hashes `/etc/initcpio/{hooks,install}/omarchy-*` and `/etc/mkinitcpio.conf.d/*.conf` against `/var/lib/omarchy/initcpio.sha256` and runs `omarchy-boot-rebuild` only when the content actually changed.
- **Snapper.** The plugin `/usr/lib/snapper/plugins/20-omarchy-boot` pins each new root snapshot and starts `omarchy-boot-sync.service`. Snapper plugins must stay fast and not call snapper.
- **`omarchy snapshot create`.** Waits for the sync, so an update only goes ahead once its rollback point has a boot entry.
- **kernel-install.** Its `50-mkinitcpio` and `90-uki-copy` plugins are masked in `/etc/kernel/install.d/`, so nothing else publishes UKIs.

## The switch

Setup > Security > Secure Boot (`omarchy-security-secure-boot`) checks hardware and DKMS eligibility on a Limine machine with `omarchy-boot-secure --check-hardware`. After preflight passes, setup shows the one-way warning, runs `omarchy-boot-switch --check`, and asks for confirmation before running `omarchy-boot-switch --yes`. Setup reopens after each reboot until the switch is done. On a Limine machine the row shows only where `omarchy-boot-switch --available` passes, which asks without root what the machine is: its platform, UEFI, not an Intel Mac, not already switched, Limine through `limine-entry-tool`, a btrfs root. The switch moves machines that boot from one ESP, as Limine does. Everything that can be put right first (booted into a snapshot, a GPT-partitioned ESP, snapper, owner setup, a running transaction, this version's initramfs hooks, free space) is left to `--check`, so the row never vanishes over something with a remedy and the terminal says what it is.

`omarchy-boot-switch` records its phase in `$STORE/state`.

- **`staged`.**
  - The store is created.
  - The command line moves out of Limine's config: `/etc/default/limine` becomes `/etc/kernel/cmdline`, and each drop-in becomes `/etc/cmdline.d/<same name>.conf`.
  - The result is checked against `limine-entry-tool --get-cmdline`. Once the parameters and the order of repeated values match, the switch removes inline copies of known single-value options already supplied with the same value by Omarchy's defaults or a drop-in.
  - systemd-boot is copied to `EFI/systemd/` next to Limine, and the images are built.
- **`trial`.** An NVRAM entry, "Omarchy Boot", is created and set as `BootNext`. Limine stays first in `BootOrder`, so a trial that fails falls back to Limine. `95-omarchy-boot-trial.hook` keeps the systemd-boot images current next to Limine's own hook.
- **`promoted`.** `omarchy-boot-confirm.service` saw systemd-boot start the live root, so the entry moves to the front of `BootOrder`.
- **`active`.** The next boot came through `BootOrder` itself. Then:
  - `omarchy-boot-systemd` replaces `omarchy-boot` and the Limine packages;
  - a recovery snapshot is taken and its entry verified;
  - the snapshots taken on Limine are deleted: they have no boot image, so systemd-boot can't start them and they can't be restored;
  - Limine's files, its per-snapshot copies and its NVRAM entry go;
  - `EFI/BOOT/BOOTX64.EFI` becomes systemd-boot if it was Limine's.

  Each step records itself in `final_step`, so an interrupted finish resumes.
- **`trial-failed`.** The trial or promotion didn't hold. Limine keeps booting. Running the switch again retries if preflight passes. If an earlier trial started on an MBR disk, use `omarchy-boot-switch revert` to clean it up.

`omarchy-boot-switch revert` undoes everything before `active`. Snapshots taken before the switch have no systemd-boot entry and can't be restored, since their roots expect Limine, so the finish deletes them. Factory reset is unaffected: it clones `@factory`, a top-level subvolume that is not a snapper snapshot.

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

Setup > Security > Secure Boot offers the switch to anyone who turns Secure Boot on; no update prompts for it. Once the Microsoft-signed shim ships, an update will offer it as "Upgrade to Secure Boot", together with the shim and Omarchy-signed kernels. The switch reports in the terminal: `omarchy-security-secure-boot` reopens at the login after each reboot the switch asks for (`omarchy-boot-switch` queues it with `omarchy-provision-next-boot` for the user who ran it), waits for `omarchy-boot-confirm.service` to finish, since a reboot during the finish would cut its package transaction short, then says what the root side recorded (`phase` and `notice_*` in the state). A finish that failed is retried from there, without another reboot; a notice counts as the reason only in the boot that wrote it (`notice_boot`). `omarchy-boot-confirm.service` stops on `SIGCONT` with a ten minute timeout, so a reboot during the finish waits for it; a lock that a power loss still leaves behind is the user's to remove, and the terminal says so. `omarchy-boot-notify`, a user service at login, shows only a snapshot restore's notice.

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

- **Out-of-the-box Secure Boot via Microsoft-signed shim.** Opt-in UEFI Secure Boot for `x86_64` and eligible non-Apple `aarch64` machines uses Omarchy's Root CA, signed `systemd-boot`, kernel lockdown, and Type 1 BLS entries. The signed kernel comes from `linux-omarchy` on `x86_64` and `linux-omarchy-efi-signed` on `aarch64`. See [`docs/secure-boot.md`](secure-boot.md). Factory Secure Boot without entering Setup Mode awaits the Microsoft-signed Omarchy shim.
- **Remaining ARM hardware tests.** Snapdragon (`aarch64-qualcomm`) has been verified on Hamoa and Glymur hardware with `systemd-boot` and enforcing Secure Boot. The `aarch64`, `aarch64-n1x`, and `aarch64-gb10` platforms still await real-hardware tests of this boot path. ARM uses the `aa64` loader. Snapdragon UKIs use the device trees configured in `/etc/kernel/uki.conf`, including board-specific pins. Type 1 Secure Boot entries select only from the device trees embedded in the signed kernel. N1x's console parameters come from `/etc/cmdline.d`. On the DGX Spark, Limine's no-UKI workaround avoids the delay while firmware clears the memory Limine frees before launching a UKI.
- **Factory reset** on a machine that switched returns it to Limine, which the factory root was installed with. The reset runs `limine-install --no-efi-register` in the factory root and gives Limine a boot entry behind systemd-boot. Once the factory root is at `@`, it puts Limine first, makes Limine the fallback loader again if systemd-boot had taken it, and removes systemd-boot's entry and files, the old system's boot images, the boot store and any `@backup-*`/`@restore-*` roots. A reset that fails earlier leaves systemd-boot booting. The reset refuses while a switch is staged or on trial, while a snapshot restore waits for its reboot, and while Secure Boot is enabled in boot state (`secure_boot=enabled`).
