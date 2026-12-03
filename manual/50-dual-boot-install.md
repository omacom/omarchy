# Dual Boot Install

You're able to install Omarchy to a single partition alongside Windows or other installations.

This installation method still comes with LUKS encryption for the partition by default so it's effectively no different than full drive and simply requires free space to be available on the disk.

## Making Space on Windows

To install alongside Windows, type `disk management` in the start menu and select the option for **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

If the Windows volume is encrypted, follow the [BitLocker instructions](#bitlocker) first. Then right-click the partition and choose **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Input the amount you'd like to shrink the volume by. Note that this will be the size of your future Omarchy install inclusive of the boot partition.

 ![dual-boot-3](images/dual-boot-3.webp)

When you're finished, you should see something like this where the 50GB section is where we'll install Omarchy in this example.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installing Omarchy

The install process for Omarchy is effectively the same as normal. After you select your disk, you'll be given the option of **Free space install**. Select that option to prevent wiping the full disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirm that everything looks good and wait for the install to finish like normal.
 ![dual-boot-6](images/dual-boot-6.webp)

## Choosing your OS at boot

Run `omarchy-boot-backend` to see which bootloader your install uses:

- **`systemd-boot`:** Detects Windows automatically when sharing Windows' EFI System Partition. Hold `Space` during boot if the menu doesn't appear, then select Windows or Omarchy with the arrow keys and press Enter. If Windows is on a separate EFI System Partition and does not appear, choose Windows Boot Manager from your firmware's boot menu.
- **`limine`:** Used on BIOS installs and on free-space installs where the installer keeps Limine. Run `limine-scan` and follow the prompts to add Windows or other operating systems to the Limine menu. Press any key as soon as Limine starts to open the boot menu.

If the command prints `none`, Omarchy hasn't detected either loader. Use the firmware's boot menu to choose your operating system.

## BitLocker

The free-space installer stops if any volume on the selected disk still uses BitLocker. In Windows, turn off BitLocker for each encrypted volume on that disk in **Control Panel > BitLocker Drive Encryption**, or turn off **Settings > Privacy & security > Device encryption** if you use Device Encryption. Wait for decryption to finish before shrinking the Windows volume or running the installer. Suspending BitLocker leaves the volumes encrypted.

 ![dual-boot-7](images/dual-boot-7.webp)

If you re-enable BitLocker later and plan to enable Secure Boot in Omarchy, follow the BitLocker suspension and resealing steps in the [Secure Boot](48-security.md#secure-boot) guide before changing firmware keys.

## Reinstalling Windows

If this computer shipped with Windows, its product key is stored in the firmware. Run `omarchy windows key` to print it, so you can activate Windows again if you ever reinstall it on this machine.
