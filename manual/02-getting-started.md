# Installing Omarchy

On an Apple Silicon Mac, you install from macOS instead, with no ISO or USB stick. See [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

On other supported machines, Omarchy installs from a USB stick in as little as a few seconds on the fastest modern machines and no more than 30 seconds even on an older computer. The installation is always fully encrypted, and a full-disk install wipes the selected drive, so be sure to take a backup before using an existing one!

> Convenience: `setup.sh` (in the repository root) detects your machine and does the right thing — preps the USB stick (Intel Mac / Linux / Snapdragon) or guides the native installer (Apple Silicon) — so you can skip hand-picking the ISO and tool. Run it on the machine you're installing; use `--choose` (or `--arch x86_64|aarch64|snapdragon`) to prep a USB for a different machine.

1. [Download the Omarchy ISO](https://omarchy.org/) for your machine (see [which ISO](#which-iso) below).
2. Put it on a USB stick. Use [Rufus](https://rufus.ie/) on Windows, [balenaEtcher](https://etcher.balena.io/) on Mac, or [caligula](https://github.com/ifd3f/caligula) on Linux.
3. Turn off **Secure Boot** in your UEFI settings (the firmware screen older PCs call the BIOS), but leave **TPM 2.0** on. Omarchy supports Secure Boot, but the USB stick itself can't start with it on yet, so you [set it up](49-security.md#secure-boot) once Omarchy is installed.
4. Boot off the stick.
5. Answer the configuration questions, and confirm them like this:

   ![The installer's review table of your answers, with Yes and "No, change it" below](images/install-config.webp)

6. Select a drive for your installation, and sit back and watch the installation show go.

   ![The installer reporting that Omarchy was installed in 2.51 seconds, with a Reboot Now button](images/install-done.webp)

Now you're ready to Omarchy!

Not ready to install? Press `Space` on the installer's welcome screen to try the full Omarchy desktop without touching your disks. Your machine's hardware and drivers are set up for the session, so you can test Wi-Fi, sound, themes, and apps for real.

### Which ISO

There are three ISOs, so pick the one for your machine:

- **x86** for PCs with an Intel or AMD processor.
- **ARM** for the NVIDIA DGX Spark, RTX Spark laptops from ASUS and Dell, and the Raspberry Pi 4.
- **Snapdragon** for laptops with a Qualcomm Snapdragon processor.

In mainland China, download the China edition's ISOs from [omarchy.cn](https://omarchy.cn/) instead.

### Full disk or dual boot

The installer offers two kinds of install:

- A **full-disk install** takes over the entire drive and wipes it.
- A **free-space install** puts Omarchy in the unallocated space on a drive. That's how you dual boot alongside Windows or another OS. You'll need to turn off BitLocker in Windows first. See [dual-boot install](04-dual-boot-install.md).

### Use a wired or 2.4ghz keyboard!

The full-disk encryption won't allow you to enter the password from a Bluetooth keyboard at startup, just like you can't use a Bluetooth keyboard to enter the BIOS on a PC. You'll need a keyboard that either uses a 2.4ghz dongle or a cable (which is much nicer for latency anyway!). I personally love the [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installing for another owner

If you're setting up a machine for someone else (a family member, a new employee, a buyer), you shouldn't be answering the personal questions on their behalf. Hit `Ctrl + C` on the very first screen of the installer (the keyboard selection), and Omarchy will offer to prepare the machine for another owner instead.

The system installs right away, but all the personal setup (keyboard layout, username, password) is deferred until the machine boots for the first time. The drive is still encrypted, and the password the new owner picks on that first boot becomes the encryption password too.

A machine you've already been using can be handed over without a reinstall too. See [resetting the computer](49-security.md).

### Unattended installs

The ISO can also install completely on its own, with no keyboard and no wizard, when it's handed its configuration on a second drive. That's the way to treat Omarchy as a base image for VMs and fleet machines. See [unattended installs](06-unattended-installs.md).

### Encryption

There's no option to install without encryption. It's the safe, responsible choice for any computer that can possibly be lost or stolen. You don't want anyone with access to your hardware to be able to get your data!

For a machine that has to boot with nobody there to type the disk password, like a remote machine or one you've handed to an agent, turn on [Passwordless login](49-security.md#passwordless-login) instead.

### Help if you're stuck

If you get stuck, you can usually find someone willing to help in the _#omarchy-help_ channel on [the community Discord](https://omarchy.org/discord).
