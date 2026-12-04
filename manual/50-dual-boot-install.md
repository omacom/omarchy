# Dual Boot Install

You're able to install Omarchy to a single partition alongside Windows or other installations.

This installation method still encrypts the partition with LUKS, so it's effectively no different than a full-drive install and simply requires free space to be available on the disk.

## Making Space on Windows

To install alongside Windows, type `disk management` in the start menu and select the option for **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

If Windows uses BitLocker, [turn it off](#bitlocker) first. Then right-click the partition and choose **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Input the amount you'd like to shrink the volume by. Note that this will be the size of your future Omarchy install inclusive of the boot partition.

 ![dual-boot-3](images/dual-boot-3.webp)

When you're finished, you should see something like this where the 50GB section is where we'll install Omarchy in this example.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installing Omarchy

The install process for Omarchy is effectively the same as normal. After you select your disk, you'll be given the option of **Free space install**. Select that option to prevent wiping the full disk.

> **Warning:** **Free space install** only uses space that is already unallocated; it never shrinks an existing partition. If it finds too little room, it offers to open the cfdisk partition tool. Do not use its **Resize** to shrink an existing partition: cfdisk changes only the partition, not the filesystem inside it, so shrinking it this way can corrupt that filesystem and cause data loss. Shrink it from the system that owns it instead, as shown for Windows above, or with a tool that resizes the filesystem too, and have a verified backup first.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirm that everything looks good and wait for the install to finish like normal.
 ![dual-boot-6](images/dual-boot-6.webp)

## Choosing your OS at boot

Run `omarchy-boot-backend` to see which boot menu you have:

- **`systemd-boot`:** Windows shows up in the menu by itself. If the menu doesn't appear, hold `Space` while the computer starts. If Windows isn't listed, pick Windows Boot Manager from your computer's own boot menu instead.
- **`limine`:** Run `limine-scan` to add Windows to the menu. Press any key as soon as Limine starts to open the menu.

## BitLocker

The installer stops if the disk still uses BitLocker. In Windows, turn off BitLocker for every drive on that disk in **Control Panel > BitLocker Drive Encryption**, or turn off **Settings > Privacy & security > Device encryption**. Wait until it's done decrypting before you shrink the volume. Suspending BitLocker isn't enough.

 ![dual-boot-7](images/dual-boot-7.webp)

If you turn BitLocker back on later, start Windows from your computer's own boot menu rather than Omarchy's. Started from Omarchy's menu, Windows asks for its BitLocker recovery key. And [suspend BitLocker](48-security.md#windows-and-bitlocker) before setting up Secure Boot.

## Reinstalling Windows

If this computer shipped with Windows, its product key is stored in the firmware. Run `omarchy windows key` to print it, so you can activate Windows again if you ever reinstall it on this machine.
