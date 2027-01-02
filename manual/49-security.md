# Security

Omarchy takes security extremely seriously. This is meant to be an operating system that you can use to do _Real Work_ in the _Real World_, where losing a laptop can't lead to a security emergency. Out of the box, with nothing for you to set up:

- **The current Omarchy ISO encrypts your system and files.** It uses LUKS, the standard Linux disk encryption. Your disk password protects your files if your computer is lost or stolen. Older installs may have been set up without encryption.
- **The firewall is on.** All incoming traffic is blocked except the little a home network needs. See [the firewall](#the-firewall).
- **Security fixes arrive quickly.** Arch, the distribution Omarchy is built on, is a rolling distribution, so a fix for any vulnerability is available as soon as it's packaged. Run `omarchy update` and you have it.
- **Your software comes from a short list of sources.** See [where your software comes from](#where-your-software-comes-from).

The rest of this chapter is what you can change: your passwords, when the machine asks for them, how to hand a machine on, and Secure Boot. For fingerprint and FIDO2 login, see [hardware authentication](38-hardware-authentication.md).

## Changing your passwords

An encrypted install has two passwords: one unlocks the drive at boot, the other is for login and `sudo`. Setup makes them the same, and _Update > Password_ in the Omarchy menu (`Super + Space`) changes both together, so they stay the same. It asks for the current drive password, then the new one, changes the drive's, and then sets your login password to match.

- On a machine without drive encryption, it changes just your login password.
- If a change is interrupted, run _Update > Password_ again. It asks for the password that unlocks the drive now, finishes the change, and sets your login password to it.
- To change the password of another encrypted drive, run `omarchy drive password` in a terminal.

## Sharing a computer

_Setup > Users > Add_ gives someone else an account on your computer. Everyone picks a password of their own, and that password is all it takes to say who you are: type yours when the computer starts and it opens your desktop, type theirs and it opens theirs. The login screen works the same way.

To change person, lock the screen and have them type their password. Your desktop stays open behind theirs, and comes back as you left it when you lock theirs and type yours. The people icon at the right end of the top bar shows who is signed in and how much space everyone's files take; picking someone there locks the screen for you. Shutting down or restarting warns you when somebody else is still signed in.

- **Administrators** can change the system and add or delete people. **Standard** users can't.
- Each password must be different from everyone else's. An administrator can set a new one for anybody under _Setup > Users_. Standard users change their own under _Update > Password_, unless the computer is encrypted, where an administrator does it.
- On an encrypted computer every person's password opens the disk, so the disk is only as safe as the weakest of them. Accounts keep people out of each other's files in everyday use, but someone who can open the disk and knows how can read everything on it, so share a computer with people you trust.
- Disk Lock (below) works for one person. Adding a second turns it off, along with its recovery key.
- When you delete someone, their password stops opening the disk. You can keep their files, which then become yours.

## Passwordless sudo

Sometimes you want `sudo` to stop asking, most often when an AI agent is doing a long stretch of system work for you. _Setup > Security > Passwordless Sudo_ turns that on, and it stays on, across reboots too, until you turn it off. A warning icon, red in most themes, sits beside the other indicators in the top bar the whole time. Click it, or run the command again, to turn passwordless sudo off. From a terminal, it's `omarchy security passwordless sudo`.

If the command reports an authorization or cleanup error, resolve it before trying again: an error does not mean passwordless sudo is off.

Be clear-eyed about this one: while it's on, anything running as your user can do anything as root without being asked. That's the whole point, and it's also the whole risk.

## Disk lock

On a computer with a TPM 2.0 security chip, _Setup > Security > Disk Lock_ ties your encrypted disk to this computer. You still type the same disk password at startup, but it only works together with the chip, so someone who takes the disk out, or copies it, can't open it with the password alone. A new install normally turns this on by itself when the computer supports it, but leaves it off on an encrypted disk you prepared yourself.

Turning it on gives you a recovery key, unless the disk already has one. Save it in your password manager: it opens the disk if the chip is ever reset or replaced. Pick Disk Lock again to turn it off, which you should do before moving the disk to another computer or replacing the motherboard. In a terminal, `omarchy security tpm` does the same.

## Passwordless login

Some machines have to start with nobody there to type the disk password: a remote machine, a home server, or one you've handed to an agent. _Setup > Security > Passwordless Login_ puts a key that unlocks the disk into the boot image, so the machine boots straight to your desktop. Waking from sleep or from an idle screen stops asking for your password too, so you're only asked when you locked the screen yourself. It stays on, with a warning icon in the top bar, until you click that icon or run it again to turn it off, which removes the key from the disk.

While it's on, the encryption no longer protects the machine against someone who takes it: the key travels with it. Turn it on only for as long as you need it. (For hands-off installs of such machines, see [unattended installs](06-unattended-installs.md).)

## USB and Thunderbolt protection

By default, Omarchy blocks unfamiliar USB and Thunderbolt/USB4 PCIe devices when an active local administrator locks the screen. Devices already in use keep working. Unlocking automatically allows new devices Omarchy detected while locked; a device left by an attacker can therefore reach its driver after you unlock. Keep an existing keyboard or authentication method available: a newly connected keyboard cannot unlock the screen.

Accounts outside the `wheel` group can lock the screen but cannot turn device protection on or release it. The screen can be locked even when device protection hasn't been confirmed. If you see that warning, don't rely on new devices being blocked. Preparing for sleep can take until the lock timeout, and the computer can still go to sleep.

Switching accounts doesn't release another signed-in user's device lock. If you have more than one local session for the same account, sign out of the other sessions before unlocking devices. In Tiny, the configured approval policy applies after login even though the desktop shell is not running.

_Setup > Security > USB & Thunderbolt_ can also require approval for devices first detected while unlocked. Choose **Always allow** to remember a device across connections and reboots, or **Keep blocked**. For any USB device, **Allow until reboot** lets you use it for this boot without saving permanent approval. Devices already awaiting approval before locking remain blocked after unlocking. Devices admitted automatically on unlock are trusted until reboot, even if disconnected and reconnected.

A USB hub or Thunderbolt dock can hide connected devices until Omarchy allows the hub or dock itself. If Omarchy first sees a USB device after you unlock, it can't tell when you plugged it in. In approval mode, open the notification or _Setup > Security > USB Devices_ and choose **Allow until reboot** to use that USB device without saving permanent approval. Other devices stay blocked until you review them.

Manage saved approvals under _USB Devices_ or _Thunderbolt Devices_ in the same menu. Forgetting a USB approval blocks that device if connected. Forgetting a Thunderbolt approval affects future connections; safely disconnect the device to end current access without interrupting mounted storage. Secure Thunderbolt reconnection requires its saved key; a device without one may need unlocking or explicit approval after reconnection.

Boot input works normally. This is not boot-time protection: firmware can authorize Thunderbolt devices before Linux starts, and a controller in firmware security mode `none` cannot be blocked by this policy. Omarchy reports those limitations. No firmware boot allowlists are changed by enabling this feature.

Disable the protection under _Remove > Security > USB & Thunderbolt_; updates preserve that choice. Existing independently managed policies are preserved. If a Thunderbolt setup or removal fails and automatic restoration cannot finish, run `sudo /usr/bin/omarchy-thunderbolt-lock-admin recover` before trying again.

## SSH keys

Every computer with a TPM, the security chip built into most laptops since 2016, can have an SSH key of its own, bound to that chip. Nothing secret is ever copied between your computers, and losing a laptop means removing one key. Run `omarchy security ssh key` to see this computer's public key. The first time, it creates one.

The key works without a passphrase or a prompt, and its file is useless on any other machine, so it can't be copied off and used elsewhere. A program running as you on this computer can still use it while it runs. TPM keys are ECDSA, not Ed25519, which GitHub and OpenSSH both accept.

A computer without a TPM, such as an Apple Silicon Mac, gets no key from Omarchy. Bring your own, with a passphrase.

To use the key between your computers, sign in with `gh auth login` to show Publish and Revoke in the SSH menu.

1. Pick _Setup > Security > SSH > Publish Key to GitHub_ on each computer, or run `omarchy security ssh publish`. It creates the key if there isn't one yet, copies it, and opens GitHub's page for adding it. Title it with the computer's name, so you can tell them apart. That's also what lets you `git push` over SSH.
2. On a computer you want to log in to, pick _Setup > Security > SSH > Allow Logins_ and choose to grab your keys from GitHub.
3. When you add or retire a computer, pick _Setup > Security > SSH > Sync Keys from GitHub_ (or run `omarchy security ssh sync`) on the ones you log in to. It adds the keys published since and removes the ones you've deleted from GitHub. Keys you added by hand are left alone. Each account is pinned to its GitHub account ID, so if someone else ever takes over your username, sync refuses rather than let their keys in. After renaming your own account, sync the new name.

To retire a computer, or cut off one you've lost, pick _Setup > Security > SSH > Revoke Key on GitHub_ (or run `omarchy security ssh revoke`). It opens GitHub's page of your keys and shows this computer's fingerprint, so you can delete the right one, then sync as in step 3. If you delete the last key on your GitHub account, sync refuses rather than lock you out, so remove its `github:` line from `~/.ssh/authorized_keys` by hand.

If every key on a synced account already has local SSH restrictions, sync records its GitHub account ID in a `# omarchy-ssh-sync` comment in `~/.ssh/authorized_keys`. Remove that comment to stop syncing while keeping your restricted keys.

GitHub removes keys that haven't been used with it for a year. A computer that only ever logs in to your other computers will drop off that way, and the next sync removes its access.

## SSH agent

On a computer with a TPM, Omarchy runs an SSH agent out of the box: the TPM agent, which holds this computer's key. Other keys you add with `ssh-add` go on to OpenSSH's own agent behind it, so one agent serves both, and you type a key's passphrase once per login.

If you set up the older gcr agent before, Omarchy left it alone. Pick _Setup > Security > SSH > Switch to TPM_ to move over, then log out and back in. It creates this computer's key, and if `~/.ssh/config` sends ssh to gcr, it points that line at the TPM agent and keeps the old file as `~/.ssh/config.bak`. Run `ssh-add path/to/private-key` after each login to unlock a key that gcr used to unlock from your keyring.

If you use 1Password for SSH, its `IdentityAgent` line in `~/.ssh/config` sends ssh past this computer's key, and `omarchy security ssh key` says so. Remove that line to use the TPM key, or keep both: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` shows how to let the TPM agent reach 1Password's keys too.

## The firewall

The firewall is on by default and blocks all incoming traffic, with a few exceptions:

| Allowed in | Why |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file sharing |
| Multicast DNS (port 5353) | Lets printers and other devices on your network find each other. It also announces your computer's name there. |
| Ping, DHCP, and UPnP discovery | UFW's standard allowances, including getting an address from your router |
| DNS queries from Docker containers | Accepted only at the Docker bridge address (172.17.0.1), the computer's own resolver, from the private address ranges Docker gives its containers |

Two more things are locked down that you might expect to be open:

- **SSH is off** until you turn it on via _Setup > Security > SSH > Allow Logins_, which authorizes your SSH key, turns off password logins, and only then opens port 22 (rate limited against brute force). _Stop Logins_ in the same menu turns it off again.
- **Docker can't open ports to the world by accident.** Omarchy uses the [ufw-docker](https://github.com/chaifeng/ufw-docker) setup to keep your containers from being exposed.

## Where your software comes from

By default, Omarchy only relies on packages from Arch's own core/extra/multilib repositories (Arch Linux ARM's on ARM machines) and its own Omarchy Package Repository. The built-in browser and editor installers also use these repositories. You can still install software from the AUR using _Install > AUR_.

Omarchy's distribution infrastructure (the ISOs, the Omarchy packages, the Arch mirror) is hosted on Cloudflare's CDN, behind its DDoS protection, which keeps it available. Everything is signed, see [signing keys](#signing-keys).

## Passing on a machine you've already used

If you're handing your machine over to someone else, you don't have to reinstall it. Run _Remove > Factory Reset_ in the Omarchy menu, type `reset` to confirm, enter your drive encryption password if asked, and reboot.

That wipes every user account and everything in `/home`, throws away all the packages and system changes you made since installation, and clears the machine's identity: network connections, host keys, and all. What comes back up is the setup wizard from the first boot, ready for its new owner to enter their own name and a password, which also unlocks the drive if it's encrypted.

Three things to know first:

- It works by restoring the baseline [snapshot](48-system-snapshots.md) the installer takes, so it's only available on machines installed from the Omarchy ISO.
- Factory reset is not a secure erase. On an unencrypted drive it deletes your files, and on an encrypted one it changes the password without re-encrypting what was there. If the data was sensitive, use the drive manufacturer's secure erase procedure before reinstalling and handing the machine over.
- If you turned on Secure Boot, [turn it off](#turn-off-secure-boot) before the reset. A machine that was moved to systemd-boot for Secure Boot goes back to its original bootloader, so its next owner sets Secure Boot up from the start.

## Signing Keys

Every Omarchy ISO and package is signed, so you can check that what you downloaded is what Omarchy published. The public key for all ISO signatures and Omarchy repo packages is `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). The `omarchy/omarchy-keyring` package contains it as well, and is how any future key change reaches your machine.

You can find the signature for any ISO release by adding `.sig` to its URL, like `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, or `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. The China edition's ISOs start with `omarchy-cn` instead, like `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot makes your computer check that the bootloader (the small program that starts Omarchy) and the kernel are signed before it starts them, so nothing tampered with can load at boot. You don't need it for everyday use, but some games do, like [Fortnite](23-gaming.md#fortnite).

It works on most Intel and AMD PCs, and on UEFI ARM64 machines with TPM 2.0, ARM SMMU, and the signed ARM64 kernel (`linux-omarchy-efi-signed`, such as supported Snapdragon laptops). It isn't available on Macs, the Raspberry Pi, the Steam Deck, or ARM machines without TPM 2.0 or UEFI Secure Boot key management.

The easiest way to set it up is _Setup > Security > Secure Boot_ in the Omarchy menu (`Super + Space`), which guides you through setup and reopens after each reboot. If that menu item isn't there, Secure Boot isn't available on this install. The steps below are the same thing done by hand. On MSI boards, also check the firmware preset in step 4 of [Turn on Secure Boot](#turn-on-secure-boot).

Several steps happen in your UEFI settings, the firmware setup screen that used to be called the BIOS. `systemctl reboot --firmware-setup` restarts straight into it.

### Before you start

Know what you give up:

- Hibernation doesn't work while Secure Boot is on.
- Some older snapshots can't be restored.

Then check each of these:

- **Windows with BitLocker?** [Suspend BitLocker](#windows-and-bitlocker) before changing anything in your UEFI settings.
- **Up to date?** Run `omarchy update` and reboot if it asks you to.
- **TPM 2.0 and IOMMU on?** In your UEFI settings, turn on **TPM 2.0**, the security chip in your computer (often called Intel PTT or AMD fTPM), and **IOMMU**, which fences off what devices can reach in memory (Intel VT-d or AMD-Vi).
- **Can you clear the Secure Boot keys?** Your UEFI settings must let you. Some laptops, like many Razer Blades, don't, and can't use Secure Boot yet.
- **Still on Limine with an MBR disk?** Before Omarchy can switch to systemd-boot for Secure Boot, the disk holding your EFI system partition must use GPT. The switch stops before making changes if it finds MBR (`dos`).
- **Which bootloader?** Run `omarchy boot backend`. If it says `limine`, you have to use the menu rather than the steps below, because it first moves your computer to systemd-boot, the bootloader Secure Boot needs. That takes two reboots and can't be undone. The move deletes your older snapshots, and Windows may drop off the boot menu, so make sure your computer's own boot menu can start Windows before you begin.

### Turn on Secure Boot

1. Check whether your computer is ready.

   ```bash
   sudo omarchy boot secure --check
   ```

   If it prints nothing, you're ready. If it reports a problem, fix it (see [Troubleshooting](#troubleshooting)) and run the check again.

2. If you've already set up Omarchy Secure Boot and kept its keys, or you manage your keys with `sbctl`, skip to step 3. If you rely on other custom Secure Boot keys, stop here and check with whoever manages those keys. Changing them can stop another operating system from booting. Otherwise, reboot into your UEFI settings with `systemctl reboot --firmware-setup` and follow the steps for your firmware below to enter Setup Mode. Save your final changes and boot Omarchy.

3. Back in Omarchy, enroll the Secure Boot keys:

   ```bash
   sudo omarchy boot secure enable
   ```

   On the Snapdragon X2 HP OmniBook Ultra 14, reboot straight into UEFI settings with `systemctl reboot --firmware-setup` and set **Secure Boot** to **Enabled** before booting Omarchy. On the first boot immediately after **Clear All Secure Boot Keys**, HP firmware can wipe newly enrolled keys once (even when entering UEFI directly); if UEFI still shows **Platform Key: Not Enrolled**, exit without saving, re-enroll once more, then enable **Secure Boot** in UEFI. On other models, reboot normally.

4. Most computers switch Secure Boot on by themselves after this. If yours doesn't, turn it on in your UEFI settings. On ASUS boards, also set **OS Type** to **Windows UEFI Mode**.

   On MSI boards, if your UEFI settings have a **Secure Boot Preset** option, make sure it's set to **Maximum Security**, even if Secure Boot turned on automatically. Do this before resuming BitLocker if you suspended it. The **Hardware/OS Compatibility** preset can allow boot components that fail signature checks.

5. Check that it's working. Every line should say `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. If you suspended BitLocker, boot into Windows and [turn it back on](#windows-and-bitlocker).

### Clearing Secure Boot keys

Use the steps for your firmware to enter Setup Mode. On other brands, choose the option that clears **all** Secure Boot keys. Choose **Restore Factory Keys** only when those steps call for it. Avoid **Reset All Keys** and **Reset BIOS Defaults**. Menu names vary between models, so check your computer's manual if you can't find the option.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: enable **Custom Mode**, then **Delete All Keys**. Leave Custom Mode on. On models with an InsydeH2O _Security_ menu (such as the XPS 13 DX13260), set **Secure Boot** to **Enabled**, **Select Secure Mode** to **Audit Mode**, then under _Expert Key Management_ enable **Custom Mode** and set **Delete all Keys** to **YES**; accept any confirmation code shown on reboot. See [Troubleshooting](#troubleshooting). If the screen stays black at startup afterwards on a desktop with a graphics card, plug the monitor into the motherboard instead. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. On some models, **Reset to Setup Mode** doesn't clear them all. |
| **ASUS** | _Boot > Secure Boot_: set **Secure Boot Mode** to **Custom**, then _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: set **Secure Boot Mode** to **Custom**, turn off **Provision Factory Default Keys**, then _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: set **Secure Boot Mode** to **Custom**, then _Key Management > Reset to Setup Mode_. Answer no if it offers to **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: set **Secure Boot Mode** to **Custom**, then _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (or _Boot Options_ on OmniBook): **Clear All Secure Boot Keys**, then confirm when you reboot. |
| **Framework** | _Security > Secure Boot > PK Options_: delete only the **Platform Key (PK)**. Leave **Enforce Secure Boot** as it is while deleting the PK. Avoid **Erase all Secure Boot Settings**, which can hide the Secure Boot state from Linux on affected firmware. If you already erased the keys, turn **Enforce Secure Boot** off, choose **Restore Secure Boot to Factory Settings**, then save and boot Omarchy once. Return to firmware to delete the PK and leave **Enforce Secure Boot** off until Omarchy enrolls its keys. After enrolling and rebooting, turn **Enforce Secure Boot** back on in UEFI if Secure Boot stays off. |

### Windows and BitLocker

BitLocker is Windows' disk encryption, and it can demand its recovery key when the boot setup changes. So if you also use Windows with BitLocker, suspend it while you set up Secure Boot. (Suspending is enough here. Installing Omarchy next to Windows is different: for that, BitLocker has to be [turned off completely](04-dual-boot-install.md#bitlocker).)

First, save your 48-digit recovery key somewhere other than this computer. Then, before changing any UEFI settings, open a terminal as administrator in Windows and run:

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
| The check mentions DKMS modules | DKMS modules are drivers your computer built itself, and Secure Boot can't load those. Remove the `-dkms` package it names and its leftover folder in `/var/lib/dkms`, or replace it with Omarchy's signed version, such as `linux-omarchy-nvidia-open` for `nvidia-open-dkms`. For Xbox controllers, run `omarchy install gaming xbox-controllers`. Signed drivers need `linux-omarchy` to be your only kernel, and not held back from updates. |
| TPM 2.0 is missing | Turn on **TPM 2.0** (Intel PTT or AMD fTPM) in your UEFI settings. If there's a PCR bank setting, choose **SHA-256**. |
| IOMMU is unavailable | Turn on **Intel VT-d** or **AMD-Vi** in your UEFI settings. |
| `iommu.passthrough=0 missing or overridden` | Run `sudo omarchy boot rebuild` and reboot. |
| An `immutable` key error during enrollment | An existing firmware key may be blocking enrollment. If you're setting up with new keys, follow the [instructions for your firmware](#clearing-secure-boot-keys) to enter Setup Mode. |
| Setup keeps asking you to clear the keys, or the UEFI offers only **Audit Mode** | On affected Dell firmware, clear all Secure Boot keys and select **Audit Mode** in UEFI. On XPS 13 DX13260 InsydeH2O firmware (_Security_ tab), set **Secure Boot** to **Enabled**, **Select Secure Mode** to **Audit Mode**, then under _Expert Key Management_ set **Custom Mode** to **Enabled** and **Delete all Keys** to **YES**, and accept the confirmation code shown on reboot. Secure Boot enforcement stays off while the firmware is in Audit Mode. Boot Omarchy and open _Setup > Security > Secure Boot_. Choose **Re-enroll Secure Boot keys** if offered, then confirm **Enable Secure Boot now?** and follow the wizard's reboot instructions. |
| `SecureBoot=0` after rebooting | Turn on **Secure Boot** in your UEFI settings. On ASUS boards, also set **OS Type** to **Windows UEFI Mode**. |
| An `extra signature` error | Another tool, such as `sbctl sign`, re-signed Omarchy's boot files. Run `sudo omarchy boot secure status` and use `sudo sbctl remove-file <path>` for each path listed on the `sbctl tracking` line. If the error names the kernel, reinstall it with `sudo pacman -S linux-omarchy`. If it names the loader, run `sudo pacman -S systemd-boot-omarchy-signed`. Then run `sudo omarchy boot rebuild`. Don't use `sbctl sign` on Omarchy's files. |
| Factory reset or snapshot restore refuses to run | [Turn off Secure Boot](#turn-off-secure-boot) first. |
