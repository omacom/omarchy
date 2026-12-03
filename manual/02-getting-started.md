# Getting Started

Omarchy is installed using an ISO. You can choose between a full-disk install, which takes over the entire drive, or a free-space install, which puts Omarchy in the unallocated space on a drive — that's how you dual boot alongside Windows or another OS (see [dual-boot install](50-dual-boot-install.md) — note that you'll need to turn off BitLocker in Windows first). Either way, the installation defaults to full encryption, and the full-disk option will wipe the selected drive, so be sure to take a backup before using an existing one!

On an Apple Silicon Mac, you install from macOS instead, with no ISO or USB stick. See [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Download the Omarchy ISO](https://omarchy.org/) first, put it on a USB stick (use [Rufus](https://rufus.ie/) on Windows, [balenaEtcher](https://etcher.balena.io/) on Mac, or [caligula](https://github.com/ifd3f/caligula) on Linux), and boot off the stick.

Turn off **Secure Boot** in your UEFI settings before booting the USB stick, but leave **TPM 2.0** on. You can [set up Secure Boot](48-security.md#secure-boot) once Omarchy is installed.

Then answer the configuration questions, and confirm them like this:

 ![install-config](images/install-config.webp)

Then select a drive for your installation, and sit back and watch the installation show go. It can be done in under a minute on the fastest modern machines, but it shouldn't take more than 5 minutes even on an older computer.

 ![install-done](images/install-done.webp)

Now you're ready to Omarchy!

### Use a wired or 2.4ghz keyboard!

The full-disk encryption won't allow you to enter the password from a Bluetooth keyboard at startup. Just like you can't use a Bluetooth keyboard to enter the BIOS on a PC. You'll need a keyboard that either uses a 2.4ghz dongle or a cable (which is much nicer for latency anyway!). I personally love the [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installing for another owner

If you're setting up a machine for someone else — a family member, a new employee, a buyer — you shouldn't be answering the personal questions on their behalf. Hit `Ctrl + C` on the very first screen of the installer (the keyboard selection), and Omarchy will offer to prepare the machine for another owner instead. The system installs right away, but all the personal setup — keyboard layout, username, password — is deferred until the machine boots for the first time. The drive is still encrypted, and the password the new owner picks on that first boot becomes the encryption password too. (A machine you've already been using can be handed over without a reinstall too — see [resetting the computer](48-security.md).)

### Unattended installs

The ISO can also install completely on its own — no keyboard, no wizard — when it's handed its configuration on a second drive. That's the way to treat Omarchy as a base image for VMs and fleet machines. See [unattended installs](51-unattended-installs.md).

### Encryption

Omarchy is always installed with encryption. It's the safe, responsible choice for any computer that can possibly be lost or stolen. You don't want anyone with access to your hardware to be able to get your data!

For a machine that has to boot with nobody there to type the disk password, like a remote machine or one you've handed to an agent, turn on [Passwordless login](48-security.md#passwordless-login) instead.

### Run Omarchy without starting the desktop

After finishing first-run setup, you can boot an Omarchy machine to a text console and use it over SSH. Enable SSH from _Setup > Security > SSHD_ and verify you can log in from another machine before changing the boot target. See [Security](48-security.md) for how Omarchy configures SSH.

Set the boot target and reboot when ready.

```sh
sudo systemctl set-default multi-user.target
```

On the next boot, system services such as SSH can start without the graphical login. The encrypted disk still needs to unlock before those services can run. See [Passwordless login](48-security.md#passwordless-login) if the machine needs to restart unattended.

If a user service needs to start before you log in, enable lingering for that account with `sudo loginctl enable-linger "$USER"` while signed in as that user. Enable the service separately with `systemctl --user enable <service>`. Use this for services that can run without a graphical session. Services tied to `graphical-session.target` still need a desktop session.

To restore the graphical login on the next boot, run the following command and reboot when ready.

```sh
sudo systemctl set-default graphical.target
```

### Language

Omarchy speaks 50 languages — the same set as omarchy.org — and English is the default. To switch, open the Omarchy menu and go to _Setup > Region > Language_, or run `omarchy language <code>` in a terminal (`omarchy language list` shows the codes). The menu, desktop, and Omarchy's own notifications change language immediately, and every application you open afterwards follows too. Apps that were already open switch once you restart them.

To keep the language but write dates, times, numbers, money, units and paper sizes the way another region does (English with European dates and a 24-hour clock, say), pick a region under _Setup > Region > Formats_, where each choice shows a sample, or run `omarchy region formats <code>` (`omarchy region formats list` shows the codes). _Same as language_ goes back to the language's own formats. Like a language switch, it reaches the apps you open afterwards.

Omarchy comes in two editions. The China edition has Omarchy's China mirrors, and apps that work in mainland China in place of blocked ones, with their hotkeys; the global edition is everything else. The installer picks the China edition from a mainland China timezone. To switch, pick _China_ or _Global_ under _Setup > Region > Edition_, or run `omarchy region set cn` or `omarchy region set global`. It adds the edition's apps and hotkeys and updates the system from its mirrors straight away; developer tools such as npm, pip and Go follow after your next restart.

### Help if you're stuck

If you get stuck, you can usually find someone willing to help in the _#omarchy-help_ channel on [the community Discord](https://omarchy.org/discord).
