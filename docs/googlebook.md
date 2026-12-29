# Googlebooks

`aarch64-googlebook` is the Dell XPS Googlebook DX13267 (`google,mica`), a Snapdragon laptop with Google's firmware: coreboot and Depthcharge, no UEFI. Only `google,mica` is recognised. Other Qualcomm Chromebooks and Googlebooks stay plain `aarch64`, and a Mica that boots through UEFI is `aarch64-qualcomm`.

## Boot

Depthcharge loads Android boot images from fixed partitions, so there is no EFI partition, Limine, systemd-boot or UKI, and `omarchy-boot-backend` prints `none`. `omarchy-googlebook-boot` (omacom/omarchy-pkgs) builds the images and writes `boot_a`, `vendor_boot_a`, `init_boot_a` and `dtbo_a`.

- `omarchy-boot-rebuild` calls `omarchy-googlebook-boot rebuild` and then checks the partitions with `omarchy-googlebook-boot verify`. Use it instead of `mkinitcpio -P`.
- Installing or upgrading the boot package, the kernel or the device trees also writes the partitions, through pacman hooks. So does an `omarchy-settings` update that changes the initramfs configuration (`omarchy-boot-sync-initcpio`).
- The four partitions are not written as one step. A write that is interrupted can leave a laptop that doesn't boot, and a Btrfs snapshot doesn't bring them back. Repairing it takes a USB system that boots on this laptop and copies of the working images.
- An update without the boot package, whose verification fails, or whose tracked initramfs inputs have no successful current rebuild ends with an error and no reboot prompt. The Mica rebuild records the input digest captured before building, refuses edits made during the build, and leaves a pending marker after a failed or interrupted build until a verified retry succeeds.
- Hardware setup that was deferred stays queued until the rebuild and its verification succeed.
- Factory reset is not supported. `omarchy-system-factory-reset` refuses before anything changes.
- Secure Boot doesn't apply, so `omarchy-boot-secure` is left out.
- The initramfs has to fit a 32 MiB partition, so Googlebooks keep Plymouth. Measure the image before moving them to `omarchy-splash`.

## Channel

Googlebooks default to edge, the only channel that has `omarchy-googlebook-boot`, and `omarchy-channel-set` refuses stable and rc. `omarchy-reinstall-pkgs` refuses to run on a Googlebook that has the stable or rc Omarchy packages, before it changes anything, and otherwise verifies the boot images before the reboot prompt. When the package reaches stable, change `omarchy_pacman_default_channel` in `install/helpers/pacman.sh` and remove the checks in those two commands.

## Firmware

`install/hardware/googlebook/firmware.sh` runs `qcom-firmware-extract --install --no-rebuild`, which copies the board-signed DSP firmware from the laptop's own `modem_a` partition. An installer must never erase that partition. Extraction alone is not proof of completeness: the leaf checks `--list-missing` afterwards and remains queued for retry if firmware is missing or cannot be checked. The firmware packages of the Windows Snapdragon laptops are signed for other boards, so the generic OEM firmware step stays off here.

## Sound and fingerprint

Speakers and microphones need nothing from this repo: `alsa-ucm-conf` carries the `google,mica` profile and the kernel limits the speaker gain for this board.

No fingerprint setup is included, and the `enable-fingerprint` and `disable-fingerprint` operations do nothing.

## Hardware setup shared with Snapdragon laptops

Camera, Chromium video decoding, the initramfs fixes, the reboot watchdog and the power profile floor run on both platforms. Name both in `omarchy_leaf_platform` (`install/helpers/logging.sh`) to share another one.

ARM Google Chrome uses VA-API instead of Chromium's V4L2 path, so Googlebooks also install `qcom-va-driver`. Flags and package availability are prerequisites, not verification that an application actually uses the hardware decoder.
