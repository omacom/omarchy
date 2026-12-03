# Security

Omarchy takes security extremely seriously. This is meant to be an operating system that you can use to do _Real Work_ in the _Real World_. Where losing a laptop can't lead to a security emergency. So here's what we do:

1. *Full-disk encryption is always on*: This is the most important step to securing the physical protection of your data. If your computer is lost or stolen, the data is fully encrypted using standard LUKS (Linux Unified Key Setup).
2. *Firewall is enabled by default*: All incoming traffic is blocked by default, with a few exceptions: port 53317 for [LocalSend](https://localsend.org/); DNS queries to the computer's own resolver at the Docker bridge address (172.17.0.1), accepted from the private address ranges Docker gives its containers; and multicast DNS (port 5353), which lets printers and other devices on your network find each other and also announces your computer's name there. On top of those, the firewall keeps UFW's standard allowances for ping, getting an address from your router (DHCP), and UPnP discovery. Even ssh is off until you turn it on via _Setup > Security > SSHD_, which authorizes your SSH key, turns off password logins, and only then opens port 22 (rate limited against brute force). We even lock down Docker access using the [ufw-docker](https://github.com/chaifeng/ufw-docker) setup to prevent your containers from accidentally being exposed to the world.
3. *Arch always has the latest updates*: Arch, the underlying distro that Omarchy is built on, is a rolling distribution. This means that any security vulnerability that's discovered and patched in any package is quickly available for install using `omarchy-update`. You're always running the latest, most secure versions of everything that way.
4. *Omarchy maintains its own packages and mirror*: Omarchy only relies on packages from Arch's own core/extra/multilib repositories (Arch Linux ARM's on ARM machines) and its own Omarchy Package Repository by default. You can install software directly from AUR, but the base install doesn't — only a few optional installs, like the third-party browsers, pull from the AUR.
5. *Cloudflare protects us from DDoS*: Omarchy distribution infrastructure — the ISOs, the Omarchy packages, the Arch mirror — is protected behind Cloudflare's formidable DDoS shield and hosted on their CDN. This provides superb availability.

## Malware scanning

Choose _Setup > Security > Install Malware Scanner_ to install [ClamUI](https://clamui.com/docs/) and ClamAV from the package repositories. Then open _Setup > Security > Malware Scanner_ as your normal user.

1. Update the signatures in _Database_ before your first scan. If ClamUI offers to install its privileged helper, choose _Not now_. If the database update needs administrator access, run `sudo freshclam` from a terminal.
2. In _Scan_, select a file or folder, or use _Quick Scan_ for Downloads. Review the scan result and any files the scanner could not read.
3. If the scanner flags a file, review the detection and choose _Quarantine_ to isolate it. The _Quarantine_ view shows held files and lets you restore a false positive or delete a confirmed threat. _Logs_ shows previous scans.

Omarchy leaves installation and scans up to you. This setup starts no background scanner and the scan itself leaves detections in place for review.

## Changing your passwords

You have two passwords on an encrypted install: the one that unlocks the drive at boot, and the one you log in and `sudo` with. Setup makes them the same. _Update > Password_ in the Omarchy menu changes both at once, so they stay the same: it asks for the current drive password, then the new one, changes the drive's and then sets your login password to match. Without drive encryption it changes just your login password. If a change is interrupted, run _Update > Password_ again: it asks for the password that unlocks the drive now, finishes the change, and sets your login password to it. To change the password of another encrypted drive, run `omarchy-drive-password` in a terminal.

## Passing on a machine you've already used

If you're handing your machine over to someone else, you don't have to reinstall it. Run _Remove > Factory Reset_ in the Omarchy menu, type `reset` to confirm, enter your drive encryption password if asked, and reboot. That wipes every user account and everything in `/home`, throws away all the packages and system changes you made since installation, and clears the machine's identity — network connections, host keys, and all. What comes back up is the setup wizard from the first boot, ready for its new owner to enter their own name and a password, which also unlocks the drive if it's encrypted.

It works by restoring the baseline snapshot the installer takes, so it's only available on machines installed from the Omarchy ISO. And on a drive installed without encryption, as older installers allowed, a reset is deletion rather than a secure erase, so if the data was sensitive, do a fresh install instead.

## Passwordless sudo

Sometimes you want `sudo` to stop asking, most often when an AI agent is doing a long stretch of system work for you. _Setup > Security > Passwordless Sudo_ asks how long to allow access: **15 minutes**, **1 Hour**, **1 Day**, or **Permanently**. A red warning icon appears beside the other menu bar indicators while access is active. Click it or run the command again to turn access off. You can also pass your own number of minutes (from 1 to 1440) with `omarchy-sudo-passwordless 30`, or use `omarchy-sudo-passwordless permanent`.

Timed access expires automatically, including immediately after resuming from a suspend that crossed the deadline. Restarting the computer ends it early. Permanent access survives reboots and stays enabled until you disable it.

Updating or removing Omarchy's settings package ends any temporary grant before its expiry support changes. If the command reports an authorization or cleanup error, resolve it before trying to enable another grant; an error does not mean passwordless access is inactive.

Be clear-eyed about this one: while it's on, anything running as your user can do anything as root without being asked. That's the whole point, and it's also the whole risk.

## Passwordless login

Some machines have to start with nobody there to type the disk password: a remote machine, a home server, or one you've handed to an agent. _Setup > Security > Passwordless Login_ puts a key that unlocks the disk into the boot image, so the machine boots straight to your desktop, for the **Next boot**, the **Next 3 boots**, or **Always**. Waking from sleep stops asking for your password too. Run it again to turn it off, which removes the key from the disk.

While it's on, the encryption no longer protects the machine against someone who takes it: the key travels with it. Turn it on only for as long as you need it.

## Secure Boot

Omarchy offers opt-in UEFI Secure Boot on x86_64 with Omarchy-signed bootloaders and kernels. You do not generate, store, or rotate kernel signing keys on your machine: Omarchy signs the bootloader and kernel centrally, and `omarchy-boot-secure` enrolls Omarchy's public Root CA alongside Microsoft's keys.

Before enabling Secure Boot, confirm your machine meets these requirements:

- **x86_64 UEFI firmware** with **TPM 2.0** and **hardware IOMMU** (Intel VT-d or AMD-Vi) enabled in UEFI settings. BIOS/legacy boot, Intel and T2 Macs, Steam Deck, HP ZBook Ultra G3a 16, and ARM (`aarch64`) are not supported today.
- **`systemd-boot` active:** check with `omarchy-boot-backend`. If your machine uses Limine, switch first with _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), which requires two successful boots to complete, and confirm `Switch: active` with `omarchy-boot-switch status`. Switching removes Limine snapshots and can drop other OS entries from the boot menu.
- **No active DKMS modules:** under kernel lockdown, locally built unsigned DKMS modules cannot load. Remove any `*-dkms` packages and leftover trees under `/var/lib/dkms`, or switch to prebuilt Omarchy driver packages (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (or existing `sbctl` keys):** your firmware must let you clear Secure Boot keys into Setup Mode so `omarchy-boot-secure` can enroll Omarchy's Root CA. Laptops whose firmware hides Secure Boot key management (such as many Razer Blade models) cannot enroll custom CAs until Omarchy ships a Microsoft-signed shim.
- **Hibernation trade-off:** kernel lockdown blocks resuming unverified hibernation images, so hibernation is unavailable while Secure Boot is enabled.

### Enabling Secure Boot

1. Run `omarchy update` and reboot if a new kernel was installed.

2. Install the setup tool and check your machine before touching UEFI settings:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. If you dual-boot Windows with **BitLocker**, suspend BitLocker in an elevated Windows PowerShell **before** changing any Secure Boot keys or settings (including User Mode key updates), and keep your 48-digit BitLocker recovery key handy:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Enter UEFI Setup Mode (one-time BIOS step).** Skip this step if you already manage keys with `sbctl` in User Mode or if Omarchy's Root CA is already enrolled. Back up any custom keys you want to keep, reboot into UEFI settings with `systemctl reboot --firmware-setup`, and clear **all** Secure Boot keys (do not choose _Restore Factory Keys_, Dell's _Reset All Keys_, or _Reset BIOS Defaults_):

   | Firmware / Vendor | Where to enter Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (keep _Enforce Secure Boot_ enabled). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Leave _Custom Mode_ enabled and avoid _Reset All Keys_. On Dell XPS desktops with discrete GPUs (such as XPS 8950/8960), switch the monitor to the integrated display output if POST goes blank after deleting keys. |
   | **ThinkPad / Lenovo** | Use the model-specific option under _Security > Secure Boot_ that clears **all** Secure Boot keys. Clearing only `PK` can leave `KEK` and `db` immutable. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ or _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (or _Delete all Secure Boot variables_). |

5. Boot back into Omarchy and enable Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reboot. Many boards turn Secure Boot on automatically after enrollment; if yours leaves it off, open UEFI settings and set **Secure Boot** to **Enabled**. After booting back into Omarchy, verify all 14 checks pass:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. If you dual-boot Windows, boot Windows via your firmware boot menu to confirm it starts cleanly. If BitLocker was suspended in step 3, verify `Confirm-SecureBootUEFI` returns `True` in an elevated PowerShell and resume BitLocker so it reseals against the updated Secure Boot database:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Never run `sbctl sign` on Omarchy's kernel or `systemd-boot` — both arrive pre-signed by Omarchy, and `omarchy-boot-secure` rejects locally re-signed copies.

### Disabling Secure Boot

1. If you dual-boot Windows with BitLocker, suspend BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) before changing UEFI Secure Boot settings or restoring factory keys.
2. Reboot into UEFI firmware settings and set **Secure Boot** to **Disabled**.
3. Boot back into Omarchy and run:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` refuses while firmware still reports Secure Boot enabled so you cannot accidentally leave your machine unbootable. Once disabled, you may optionally restore factory keys in BIOS and then boot Windows to resume BitLocker.

### Troubleshooting

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Remove the listed `*-dkms` package and leftover directory under `/var/lib/dkms`, or switch to a prebuilt signed package such as `linux-omarchy-nvidia-open` or `linux-omarchy-nvidia-580xx`, then re-run `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` or `db-...`:** Only `PK` was cleared. Use the firmware option that clears **all** Secure Boot keys, reboot, and retry `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Untrack the reported path with `sudo sbctl remove-file <path>`, reinstall `linux-omarchy` or `systemd-boot-omarchy-signed`, run `sudo omarchy-boot-rebuild`, and retry.
- **`Omarchy Secure Boot is enabled` during factory reset or old snapshot restore:** Turn Secure Boot off in firmware and run `sudo omarchy-boot-secure disable` first.

## Signing Keys

The public key for all ISO signatures and Omarchy repo package is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). The `omarchy/omarchy-keyring` package contains this as well and will be used to rollout any potential updates seamlessly.

You can find the signature for any ISO release by adding `.sig` to its URL, like `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` or `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
