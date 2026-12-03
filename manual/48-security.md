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

UEFI Secure Boot checks bootloader and kernel signatures against the firmware's enrolled keys, which can include Omarchy's Root CA, Microsoft's keys, and your own keys. Easy Anti-Cheat Linux v2 games such as Fortnite require Secure Boot, TPM 2.0, and active kernel integrity checks.

Omarchy's standard `linux-omarchy` kernel ships signed with BPF LSM, BTF, and IOMMU hardening built in. The Fortnite Linux beta uses this standard kernel.

### Enable Secure Boot

Review the [requirements and tradeoffs](#requirements-and-tradeoffs) before enabling Secure Boot on a supported x86_64 machine:

1. Update Omarchy with `omarchy update` and reboot if a kernel update installs. If `omarchy-boot-secure` isn't installed yet on your machine, install it first with `omarchy-pkg-add omarchy-boot-secure`. Then check readiness:

   ```bash
   sudo omarchy-boot-secure --check
   ```

   A silent exit with status `0` means the preflight passed. If the check reports a problem, fix it and repeat the check before clearing any Secure Boot keys. See [Troubleshooting](#troubleshooting) for TPM and IOMMU errors. If you use BitLocker, [suspend it and save your recovery key](#dual-boot-windows-and-bitlocker) before changing firmware settings.

2. If you dual-boot Windows with **BitLocker**, suspend BitLocker and save your 48-digit recovery key before changing firmware settings. See [Dual-boot Windows and BitLocker](#dual-boot-windows-and-bitlocker). Follow [Enter UEFI Setup Mode by vendor](#enter-uefi-setup-mode-by-vendor) to back up and clear the existing Secure Boot keys. Skip clearing keys if you are already in Setup Mode, manage keys with `sbctl` in User Mode, or already have Omarchy's Root CA enrolled.

3. Boot back into Omarchy, enroll Omarchy's Root CA, and reboot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

   Most motherboards enable Secure Boot automatically after enrollment. If yours leaves Secure Boot off, open UEFI settings and enable **Secure Boot** (on ASUS boards, set **OS Type** to **Windows UEFI Mode**). After booting back into Omarchy, verify that all 14 checks pass:

   ```bash
   sudo omarchy-boot-secure status
   ```

   When Secure Boot is active and verified, every check prints `PASS` and the command exits `0`:

   ```text
   PASS  omarchy config         secure_boot=enabled
   PASS  firmware secure boot   SecureBoot=1 SetupMode=0
   PASS  omarchy CA in db       SHA-256 b9b3aef73dd1b803...
   PASS  TPM 2.0                version=2
   PASS  IOMMU                  42/42 DMA groups
   PASS  lockdown               integrity
   PASS  kexec disabled         sysctl=1
   PASS  BPF LSM + BTF          capability,landlock,lockdown,yama,integrity,bpf
   PASS  running kernel         7.3.6-omarchy
   PASS  unsigned modules       tainted=0
   PASS  ESP loader             /boot/EFI/systemd/systemd-bootx64.efi
   PASS  ESP kernel             /boot/omarchy-a1b2c3d4/linux-omarchy-0123456789ab/vmlinuz
   PASS  sbctl tracking         none of Omarchy's Secure Boot binaries are tracked by sbctl
   PASS  mkinitcpio sbctl hook  guarded (/etc/initcpio/post/sbctl skips Omarchy-signed kernels)
   ```

   If your EFI System Partition is mounted at `/efi`, `ESP loader` points to `/efi/EFI/systemd/systemd-bootx64.efi`. Signed out-of-tree drivers can give a nonzero `tainted` value and still pass the unsigned-module check. If you suspended BitLocker in step 2, boot Windows and re-enable it as described in [Dual-boot Windows and BitLocker](#dual-boot-windows-and-bitlocker).

**Warning:** Never run `sbctl sign` on Omarchy's kernel or `systemd-boot`. Both arrive pre-signed by Omarchy, and `omarchy-boot-secure` rejects locally re-signed binaries.

### Play Fortnite

Once `sudo omarchy-boot-secure status` passes all 14 checks, follow the [Fortnite setup guide](26-gaming.md#fortnite) to install the Linux beta.

### Requirements and tradeoffs

Omarchy Secure Boot requires the following hardware and software setup:

- **Supported hardware:** You need x86_64 UEFI firmware with **TPM 2.0** and **hardware IOMMU** (`Intel VT-d` or `AMD-Vi`) enabled. Legacy BIOS, Intel and T2 Macs, Steam Deck, HP ZBook Ultra G3a 16, and ARM (`aarch64`) aren't supported.
- **`systemd-boot` bootloader:** Run `omarchy-boot-backend` and confirm it prints `systemd-boot`. If it prints `limine` and _Update > Secure Bootloader_ is available, use that option (`omarchy-update-secure-bootloader`), complete the two reboots, and confirm `Switch: active` with `omarchy-boot-switch status`. You need an active systemd-boot installation to continue. Switching removes Limine snapshots and can drop non-Omarchy entries from the boot menu.
- **No active DKMS modules:** Under `lockdown=integrity`, unsigned DKMS modules (including `xpadneo-dkms` for Bluetooth Xbox controllers) can't load. Remove any `*-dkms` packages (run `omarchy remove gaming xbox-controllers` for `xpadneo-dkms`) and any leftover directories under `/var/lib/dkms`, or switch to Omarchy's prebuilt signed packages (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode access:** Your firmware must let you clear Secure Boot keys into Setup Mode unless you manage keys with `sbctl` in User Mode. Laptops whose firmware hides Secure Boot key management (such as many Razer Blade models) can't enroll custom CAs until Omarchy ships a Microsoft-signed shim.
- **Tradeoffs:** Kernel lockdown blocks hibernation, and older snapshots pinned to unsigned kernels can't boot while Secure Boot is on.

### Enter UEFI Setup Mode by vendor

Back up any custom Secure Boot keys you rely on before clearing them. If you use BitLocker, [suspend it first](#dual-boot-windows-and-bitlocker). Reboot into UEFI firmware settings with `systemctl reboot --firmware-setup`, clear **all** Secure Boot keys, then save and exit. Avoid **Restore Factory Keys**, Dell's **Reset All Keys**, and **Reset BIOS Defaults**. Menu names vary by model and firmware version. Check your hardware manual for the option that clears all keys.

| Vendor | Where to clear keys into Setup Mode |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Keep **Custom Mode** enabled and avoid **Reset All Keys**. On Dell XPS desktops with discrete GPUs (such as XPS 8950 or 8960), plug the display into the motherboard output if POST goes blank after clearing keys. |
| **Lenovo / ThinkPad** | Open _Security > Secure Boot_ and look for **Clear All Secure Boot Keys** or the equivalent in your firmware. **Reset to Setup Mode** can clear only the platform key on some models. |
| **ASUS** | Open _Boot > Secure Boot > Key Management > Clear Secure Boot Keys_. After enrollment, set **OS Type** to **Windows UEFI Mode** so firmware enforces Secure Boot. |
| **MSI** | Open _Settings > Security > Secure Boot_. Set **Secure Boot Mode** to **Custom**, disable **Provision Factory Default Keys**, then choose _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | Open _Boot > Secure Boot_. Set **Secure Boot Mode** to **Custom**, choose _Key Management > Reset to Setup Mode_ (or **Delete All Secure Boot Variables**), and decline any **Reset without saving** prompt. |
| **ASRock** | Open _Security > Secure Boot_. Set **Secure Boot Mode** to **Custom**, then choose _Key Management > Clear Secure Boot Keys_ (or **Delete All Secure Boot Variables**). |
| **HP / OMEN** | Open _Security > Secure Boot Configuration_. Enable **Clear All Secure Boot Keys**, save, and confirm at the prompt on reboot. |
| **Framework** | Open _Security > Secure Boot > Erase all Secure Boot Settings_, and keep **Enforce Secure Boot** enabled. |

`omarchy-boot-secure` detects ASUS and Gigabyte boards and automatically skips `--firmware-builtin` during key enrollment so duplicate vendor keys don't trigger a Secure Boot Violation.

### Dual-boot Windows and BitLocker

If you dual-boot Windows with **BitLocker**, save your 48-digit BitLocker recovery key before touching firmware keys. In an elevated Windows terminal, suspend BitLocker before entering Setup Mode or running `omarchy-boot-secure enable`:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

After Secure Boot is enabled in Omarchy, boot Windows from your firmware boot menu to verify it starts cleanly. In an elevated PowerShell window, confirm `Confirm-SecureBootUEFI` returns `True`, then re-enable BitLocker so it reseals against the updated Secure Boot database:

```powershell
manage-bde -protectors -enable C:
```

### Turn off Secure Boot

To return to standard boot entries:

1. If you dual-boot Windows with BitLocker, suspend BitLocker in an elevated Windows terminal with `manage-bde -protectors -disable C: -RebootCount 0`.
2. Reboot into UEFI firmware settings and set **Secure Boot** to **Disabled**.
3. Boot back into Omarchy and remove Omarchy's Secure Boot entries:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` refuses to run while firmware still reports Secure Boot enabled so you can't leave your machine unbootable. Once disabled, you can optionally restore factory keys in UEFI settings and boot Windows to re-enable BitLocker with `manage-bde -protectors -enable C:`.

### Troubleshooting

The following table maps common Secure Boot and Fortnite issues to their fixes:

| Symptom | Fix |
|---|---|
| `Active DKMS modules (...) cannot load under lockdown=integrity` | Remove the listed `*-dkms` package (for `xpadneo-dkms`, run `omarchy remove gaming xbox-controllers`) and any leftover directory under `/var/lib/dkms`, or switch to a prebuilt signed package such as `linux-omarchy-nvidia-open` or `linux-omarchy-nvidia-580xx`. Re-run `sudo omarchy-boot-secure --check`. |
| `sbctl enroll-keys failed` with an immutable EFI variable | If you meant to enroll in Setup Mode, check that you [cleared all Secure Boot keys](#enter-uefi-setup-mode-by-vendor). Clearing only the platform key can leave the other variables immutable. Then retry `sudo omarchy-boot-secure enable`. |
| `SecureBoot=0` after reboot | Open UEFI settings and enable **Secure Boot**. On ASUS boards, set **OS Type** to **Windows UEFI Mode**. Save, reboot, and re-run `sudo omarchy-boot-secure status`. |
| Preflight or status reports missing TPM 2.0 or an inactive SHA-256 PCR bank | Enable **TPM 2.0** (`Intel PTT` or `AMD fTPM`) in UEFI settings and enable the **SHA-256 PCR bank** if your firmware exposes bank selection. Save, reboot, and repeat the check that reported the error. |
| Preflight or status reports unavailable IOMMU, or status reports `iommu.passthrough=0 missing or overridden` | If the IOMMU is disabled, enable **Intel VT-d** or **AMD-Vi** in UEFI settings. If status says `iommu.passthrough=0 missing or overridden`, remove any manual `iommu=pt` or `iommu.passthrough=1` parameter from `/etc/kernel/cmdline` or `/etc/cmdline.d/` and run `sudo omarchy-boot-rebuild`. Reboot and repeat the check that reported the error. |
| `Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature` | Untrack the reported path with `sudo sbctl remove-file FILE_PATH`, reinstall `linux-omarchy` or `systemd-boot-omarchy-signed`, run `sudo omarchy-boot-rebuild`, and retry. |
| `Omarchy Secure Boot is enabled` during factory reset or old snapshot restore | Turn **Secure Boot** off in UEFI settings and run `sudo omarchy-boot-secure disable` first. |
| Controller isn't detected in Fortnite (Epic Games Launcher Preview) | A [known Proton-GE issue](https://github.com/GloriousEggroll/proton-ge-custom/issues/1080) can prevent controller detection with some versions of the preview launcher. Use keyboard and mouse if your controller is affected. |

## Signing Keys

The public key for all ISO signatures and Omarchy repo package is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). The `omarchy/omarchy-keyring` package contains this as well and will be used to rollout any potential updates seamlessly.

You can find the signature for any ISO release by adding `.sig` to its URL, like `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` or `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
