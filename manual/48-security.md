# Security

Omarchy takes security extremely seriously. This is meant to be an operating system that you can use to do _Real Work_ in the _Real World_. Where losing a laptop can't lead to a security emergency. So here's what we do:

1. *Full-disk encryption is always on*: This is the most important step to securing the physical protection of your data. If your computer is lost or stolen, the data is fully encrypted using standard LUKS (Linux Unified Key Setup).
2. *Firewall is enabled by default*: All incoming traffic is blocked by default, with a few exceptions: port 53317 for [LocalSend](https://localsend.org/); DNS queries to the computer's own resolver at the Docker bridge address (172.17.0.1), accepted from the private address ranges Docker gives its containers; and multicast DNS (port 5353), which lets printers and other devices on your network find each other and also announces your computer's name there. On top of those, the firewall keeps UFW's standard allowances for ping, getting an address from your router (DHCP), and UPnP discovery. Even ssh is off until you turn it on via _Setup > Security > SSHD_, which authorizes your SSH key, turns off password logins, and only then opens port 22 (rate limited against brute force). We even lock down Docker access using the [ufw-docker](https://github.com/chaifeng/ufw-docker) setup to prevent your containers from accidentally being exposed to the world.
3. *Arch always has the latest updates*: Arch, the underlying distro that Omarchy is built on, is a rolling distribution. This means that any security vulnerability that's discovered and patched in any package is quickly available for install using `omarchy-update`. You're always running the latest, most secure versions of everything that way.
4. *Omarchy maintains its own packages and mirror*: Omarchy only relies on packages from Arch's own core/extra/multilib repositories (Arch Linux ARM's on ARM machines) and its own Omarchy Package Repository by default. You can install software directly from AUR, but the base install doesn't — only a few optional installs, like the third-party browsers, pull from the AUR.
5. *Cloudflare protects us from DDoS*: Omarchy distribution infrastructure — the ISOs, the Omarchy packages, the Arch mirror — is protected behind Cloudflare's formidable DDoS shield and hosted on their CDN. This provides superb availability.

## Changing your passwords

You have two passwords on an encrypted install: the one that unlocks the drive at boot, and the one you log in and `sudo` with. Setup makes them the same. _Update > Password_ in the Omarchy menu changes both at once, so they stay the same: it asks for the current drive password, then the new one, changes the drive's and then sets your login password to match. Without drive encryption it changes just your login password. If a change is interrupted, run _Update > Password_ again: it asks for the password that unlocks the drive now, finishes the change, and sets your login password to it. To change the password of another encrypted drive, run `omarchy-drive-password` in a terminal.

## Passing on a machine you've already used

If you're handing your machine over to someone else, you don't have to reinstall it. Run _Remove > Factory Reset_ in the Omarchy menu, type `reset` to confirm, enter your drive encryption password if asked, and reboot. That wipes every user account and everything in `/home`, throws away all the packages and system changes you made since installation, and clears the machine's identity — network connections, host keys, and all. What comes back up is the setup wizard from the first boot, ready for its new owner to enter their own name and a password, which also unlocks the drive if it's encrypted.

It works by restoring the baseline snapshot the installer takes, so it's only available on machines installed from the Omarchy ISO. And on a drive installed without encryption, as older installers allowed, a reset is deletion rather than a secure erase, so if the data was sensitive, do a fresh install instead. If you turned on Secure Boot, [turn it off](#turn-off-secure-boot) before the reset. A machine that was moved to systemd-boot for Secure Boot goes back to its original boot loader, so its next owner sets Secure Boot up from the start.

## Passwordless sudo

Sometimes you want `sudo` to stop asking, most often when an AI agent is doing a long stretch of system work for you. _Setup > Security > Passwordless Sudo_ asks how long to allow access: **15 minutes**, **1 Hour**, **1 Day**, or **Permanently**. A red warning icon appears beside the other menu bar indicators while access is active. Click it or run the command again to turn access off. You can also pass your own number of minutes (from 1 to 1440) with `omarchy-sudo-passwordless 30`, or use `omarchy-sudo-passwordless permanent`.

Timed access expires automatically, including immediately after resuming from a suspend that crossed the deadline. Restarting the computer ends it early. Permanent access survives reboots and stays enabled until you disable it.

Updating or removing Omarchy's settings package ends any temporary grant before its expiry support changes. If the command reports an authorization or cleanup error, resolve it before trying to enable another grant; an error does not mean passwordless access is inactive.

Be clear-eyed about this one: while it's on, anything running as your user can do anything as root without being asked. That's the whole point, and it's also the whole risk.

## Passwordless login

Some machines have to start with nobody there to type the disk password: a remote machine, a home server, or one you've handed to an agent. _Setup > Security > Passwordless Login_ puts a key that unlocks the disk into the boot image, so the machine boots straight to your desktop, for the **Next boot**, the **Next 3 boots**, or **Always**. Waking from sleep stops asking for your password too. Run it again to turn it off, which removes the key from the disk.

While it's on, the encryption no longer protects the machine against someone who takes it: the key travels with it. Turn it on only for as long as you need it.

## Secure Boot

Secure Boot makes your computer check that the bootloader and kernel are signed before it starts them. Some games need it, like [Fortnite](26-gaming.md#fortnite). It works on most Intel and AMD PCs, and on UEFI ARM64 machines with TPM 2.0, ARM SMMU, and the signed ARM64 kernel (`linux-omarchy-efi-signed`, such as supported Snapdragon laptops). It isn't available on Macs, the Raspberry Pi, the Steam Deck, the HP ZBook Ultra G3a 16, or ARM machines without TPM 2.0 or UEFI Secure Boot key management. The ZBook needs a sleep workaround that conflicts with Secure Boot.

### Before you start

- If you also use Windows with BitLocker, [suspend BitLocker](#windows-and-bitlocker) before changing anything in your UEFI settings.
- Run `omarchy update` and reboot if it asks you to.
- In your UEFI settings, turn on **TPM 2.0** (often called Intel PTT or AMD fTPM) and **IOMMU** (Intel VT-d or AMD-Vi).
- Your UEFI settings must let you clear the Secure Boot keys. Some laptops, like many Razer Blades, don't, and can't use Secure Boot yet.
- The easiest way is _Setup > Security > Secure Boot_ in the Omarchy menu (`Super + Space`), which walks you through everything below and reopens after each reboot. If that menu item isn't there, Secure Boot isn't available on this install.
- Run `omarchy-boot-backend` first. If it says `limine`, you have to use the menu, because it first moves your computer to systemd-boot, the boot loader Secure Boot needs. That takes two reboots and can't be undone. The move deletes your older snapshots, and Windows may drop off the boot menu, so make sure your computer's own boot menu can start Windows before you begin.
- Hibernation doesn't work while Secure Boot is on, and some older snapshots can't be restored.

### Turn on Secure Boot

1. Check whether your computer is ready.

   ```bash
   sudo omarchy boot secure --check
   ```

   If it prints nothing, you're ready. If it reports a problem, fix it (see [Troubleshooting](#troubleshooting)) and run the check again.

2. If you've already set up Omarchy Secure Boot and kept its keys, or you manage your keys with `sbctl`, skip to step 3. If you rely on other custom Secure Boot keys, stop here and check with whoever manages those keys. Clearing them can stop another operating system from booting. Otherwise, reboot into your UEFI settings with `systemctl reboot --firmware-setup`, clear all Secure Boot keys as shown in the table below, then save and exit.

3. Back in Omarchy, enroll the Secure Boot keys:

   ```bash
   sudo omarchy boot secure enable
   ```

   On the Snapdragon X2 HP OmniBook Ultra 14, reboot straight into UEFI settings with `systemctl reboot --firmware-setup` and set **Secure Boot** to **Enabled** before booting Omarchy. On the first boot immediately after **Clear All Secure Boot Keys**, HP firmware can wipe newly enrolled keys once (even when entering UEFI directly); if UEFI still shows **Platform Key: Not Enrolled**, exit without saving, re-enroll once more, then enable **Secure Boot** in UEFI. On other models, reboot normally.

4. Most computers switch Secure Boot on by themselves after this. If yours doesn't, turn it on in your UEFI settings. On ASUS boards, also set **OS Type** to **Windows UEFI Mode**.

5. Check that it's working. Every line should say `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. If you suspended BitLocker, boot into Windows and [turn it back on](#windows-and-bitlocker).

### Clearing Secure Boot keys

Choose the option that clears **all** keys. Don't choose **Restore Factory Keys**, **Reset All Keys**, or **Reset BIOS Defaults**. Menu names vary between models, so check your computer's manual if you can't find it.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: enable **Custom Mode**, then **Delete All Keys**. Leave Custom Mode on. If the screen stays black at startup afterwards on a desktop with a graphics card, plug the monitor into the motherboard instead. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. On some models, **Reset to Setup Mode** doesn't clear them all. |
| **ASUS** | _Boot > Secure Boot_: set **Secure Boot Mode** to **Custom**, then _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: set **Secure Boot Mode** to **Custom**, turn off **Provision Factory Default Keys**, then _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: set **Secure Boot Mode** to **Custom**, then _Key Management > Reset to Setup Mode_. Answer no if it offers to **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: set **Secure Boot Mode** to **Custom**, then _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (or _Boot Options_ on OmniBook): **Clear All Secure Boot Keys**, then confirm when you reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Leave **Enforce Secure Boot** on. |

### Windows and BitLocker

If you also use Windows with BitLocker, save your 48-digit recovery key somewhere other than this computer. Before changing any UEFI settings, open a terminal as administrator in Windows and run:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

When you're ready to turn BitLocker back on, start Windows from your computer's own boot menu and run this in an administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### Turn off Secure Boot

1. If you use Windows with BitLocker, [suspend it](#windows-and-bitlocker) first.
2. Reboot into your UEFI settings with `systemctl reboot --firmware-setup` and set **Secure Boot** to **Disabled**.
3. Back in Omarchy, run:

   ```bash
   sudo omarchy boot secure disable
   ```

4. If you suspended BitLocker, boot into Windows and [turn it back on](#windows-and-bitlocker).

### Troubleshooting

| Problem | Fix |
|---|---|
| The check mentions DKMS modules | Secure Boot can't load drivers your computer built itself. Remove the `-dkms` package it names and its leftover folder in `/var/lib/dkms`, or replace it with Omarchy's signed version, such as `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox controllers, run `omarchy install gaming xbox-controllers`. Signed drivers need `linux-omarchy` to be your only kernel, and not held back from updates. |
| TPM 2.0 is missing | Turn on **TPM 2.0** (Intel PTT or AMD fTPM) in your UEFI settings. If there's a PCR bank setting, choose **SHA-256**. |
| IOMMU is unavailable | Turn on **Intel VT-d** or **AMD-Vi** in your UEFI settings. |
| `iommu.passthrough=0 missing or overridden` | Run `sudo omarchy-boot-rebuild` and reboot. |
| An `immutable` key error during enrollment | Your firmware may have cleared only one key. If you're setting up with new keys, use the option that clears **all** Secure Boot keys. |
| `SecureBoot=0` after rebooting | Turn on **Secure Boot** in your UEFI settings. On ASUS boards, also set **OS Type** to **Windows UEFI Mode**. |
| An `extra signature` error | Another tool, such as `sbctl sign`, re-signed Omarchy's boot files. Run `sudo omarchy boot secure status` and use `sudo sbctl remove-file <path>` for each path listed on the `sbctl tracking` line. If the error names the kernel, reinstall it with `sudo pacman -S linux-omarchy`. If it names the loader, run `sudo pacman -S systemd-boot-omarchy-signed`. Then run `sudo omarchy-boot-rebuild`. Don't use `sbctl sign` on Omarchy's files. |
| Factory reset or snapshot restore refuses to run | [Turn off Secure Boot](#turn-off-secure-boot) first. |

## Signing Keys

The public key for all ISO signatures and Omarchy repo package is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). The `omarchy/omarchy-keyring` package contains this as well and will be used to rollout any potential updates seamlessly.

You can find the signature for any ISO release by adding `.sig` to its URL, like `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, or `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. The China edition's ISOs start with `omarchy-cn` instead, like `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
