---
name: omarchy-secure-boot
description: >
  Guide users through enabling, verifying, troubleshooting, or disabling opt-in UEFI Secure Boot on supported Omarchy UEFI machines and playing Fortnite (x86_64) with Easy Anti-Cheat (EAC) via Epic Games Launcher. Use whenever a user asks about Secure Boot, Fortnite, Easy Anti-Cheat, EAC, Epic Games, omarchy-boot-secure, omarchy-update-secure-bootloader, switching from Limine to systemd-boot, BIOS Setup Mode, TPM 2.0, IOMMU, lockdown=integrity, BitLocker dual-boot with Secure Boot, sbctl signing errors, or DKMS kernel lockdown errors.
---

# Omarchy Secure Boot and Fortnite (Easy Anti-Cheat)

## Ground Truth

Omarchy 4.6+ supports opt-in UEFI Secure Boot on supported UEFI machines via `omarchy-boot-secure` (preinstalled where Secure Boot packages ship; run `omarchy-pkg-add omarchy-boot-secure` if missing) with centrally Omarchy-signed `systemd-boot` and `linux-omarchy`. Check whether signed Secure Boot packages are available for the machine's architecture and release channel, then use `sudo omarchy-boot-secure --check` to check the machine itself.

Fortnite and Easy Anti-Cheat (EAC) Linux v2 are **x86_64 only**: Fortnite runs on Omarchy x86_64 through Epic Games Launcher (`omarchy install gaming epic`) once Secure Boot is active. No separate EAC kernel is needed: stock `linux-omarchy` ships with kernel integrity lockdown, signed modules, BPF LSM, BTF, and IOMMU support built in.

Unsupported hardware today: legacy BIOS boot, Apple Macs (Intel, T2, and Apple Silicon), Steam Deck, machines requiring IOMMU passthrough (for example, HP ZBook Ultra G3a 16), and laptops whose firmware hides Secure Boot key management (such as many Razer Blade models) until Omarchy ships a Microsoft-signed shim. Before enabling, note two trade-offs: hibernation stops working under `lockdown=integrity`, and snapshots without compatible signed boot files cannot be restored while Secure Boot is on.

## Hard Safety Rules

- NEVER run `sbctl sign`, `sbctl sign-all`, or `bootctl install` on Omarchy's kernel or `systemd-boot`. Both arrive pre-signed by Omarchy, and extra signatures fail verification.
- NEVER hand-edit `/etc/initcpio/post/sbctl`. `omarchy-boot-secure` manages its guard marker there and refuses to overwrite a custom file.
- NEVER run `omarchy-boot-secure enable`, `omarchy-boot-secure disable`, `omarchy-update-secure-bootloader`, `omarchy system firmware`, or `systemctl reboot --firmware-setup` without explicit user confirmation.
- Have the user run `omarchy-update-secure-bootloader`, `sudo omarchy-boot-secure enable`, and `sudo omarchy-boot-secure disable` in a visible terminal so they can read and answer the prompts.
- Follow the [BitLocker check](#before-changing-secure-boot-keys-or-firmware-settings) before making bootloader or UEFI changes.
- NEVER tell the user to disable TPM in BIOS.

## Diagnose First (Read-Only)

Run these read-only checks before giving instructions so you can identify the architecture, boot state, and firmware:

```bash
if omarchy-hw-x86; then echo "Architecture: x86_64"; elif omarchy-hw-aarch64; then echo "Architecture: aarch64"; fi
if [[ -d /sys/firmware/efi ]]; then echo "Boot mode: UEFI"; else echo "Boot mode: BIOS"; fi
omarchy-boot-backend
omarchy-boot-switch status
if command -v omarchy-boot-secure >/dev/null 2>&1; then
  subcmd="--check"
  grep -qx "secure_boot=enabled" /var/lib/omarchy/boot/state 2>/dev/null && subcmd="status"
  if sudo -n true 2>/dev/null; then
    sudo -n omarchy-boot-secure "$subcmd" || true
  else
    printf "Ask the user to run sudo omarchy-boot-secure %s in a terminal.\n" "$subcmd"
  fi
else
  echo "omarchy-boot-secure: not installed"
  cat /sys/class/tpm/tpm0/tpm_version_major 2>/dev/null; ls -d /sys/class/tpm/tpm0/pcr-sha256 2>/dev/null || true
  grep -h . /sys/kernel/iommu_groups/*/type 2>/dev/null | sort | uniq -c || true
  pacman -Qq | grep -E -- "-dkms$" || true; ls /var/lib/dkms 2>/dev/null || true
fi
cat /sys/class/dmi/id/sys_vendor /sys/class/dmi/id/board_vendor /sys/class/dmi/id/product_name 2>/dev/null
bootctl status 2>/dev/null | grep -E "Secure Boot:|Setup Mode:|Firmware:" || true
grep -H . /etc/cmdline.d/*.conf 2>/dev/null || true
efibootmgr 2>/dev/null | grep -i windows || true
sudo -n ls -d /efi/EFI/Microsoft /boot/EFI/Microsoft 2>/dev/null || true
if sudo -n test -d /var/lib/sbctl/keys; then echo "Existing sbctl keys directory"; fi
```

If `omarchy-boot-secure` is missing and Branch 0 does not apply, check whether it is published for this architecture (`pacman -Si omarchy-boot-secure`); if available, install it with `omarchy-pkg-add omarchy-boot-secure` and re-run `sudo omarchy-boot-secure --check`, otherwise stop and tell the user signed Secure Boot packages are not published for this architecture yet. If `sudo -n` was unavailable, wait for the user's privileged check output before deciding which branch applies.

## Before changing Secure Boot keys or firmware settings

If Windows appeared in `efibootmgr` or on the ESP, check whether it uses BitLocker. If detection was empty or unreadable, ask whether the user dual-boots Windows on any drive. Before continuing on a machine with BitLocker, have the user save their 48-digit recovery key somewhere they can reach without this computer. If firmware settings have already been changed, Windows may ask for the recovery key at boot. Have the user boot Windows and suspend protection in an elevated PowerShell before making further changes:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

## Decision Tree

Follow the first branch that matches the diagnostic output.

### 0. Secure Boot is unavailable on this install

Stop before changing the bootloader or UEFI settings if the system booted in BIOS mode or matches the unsupported hardware above. On aarch64, proceed only when the installed Omarchy release explicitly supports Secure Boot on that platform and provides the signed aarch64 bootloader and kernel. Package availability on its own does not establish support in the installed boot code.

### 1. Secure Boot is already enabled (`secure_boot=enabled`)

- If all 14 checks in `sudo omarchy-boot-secure status` report `PASS`, Secure Boot is ready — do not re-run `enable`. For Fortnite (x86_64 only):
  1. Install Epic Games Launcher: `omarchy install gaming epic`.
  2. Sign in, install Fortnite, and launch it.
  3. On first launch, follow the Easy Anti-Cheat prompts.
- If firmware still reports Secure Boot off after enrollment on aarch64, reopen the wizard in **ARM setup** below. For other failed checks, use **Troubleshooting**.

### ARM setup

On aarch64, complete the BitLocker check and have the user open **Setup > Security > Secure Boot** in the Omarchy menu for first-time setup or to resume firmware activation. Use the wizard for the steps in Branches 2, 4 and 5. Use Branch 3 and **Troubleshooting** to resolve any blockers the wizard reports. If the menu entry is still missing with `omarchy-boot-secure` installed, stop and check whether the installed release supports the machine.

### 2. Bootloader is Limine or switch is not `active`

If `omarchy-boot-backend` is not `systemd-boot` or `omarchy-boot-switch status` does not show `Switch: active`:

- Complete the BitLocker check, then ask for confirmation and have the user run `omarchy-update-secure-bootloader` in a terminal (menu: _Update > Secure Bootloader_).
- Switching is one-way, requires two boots to finish (`trial` -> `promoted` -> `active`), deletes pre-switch Limine snapshots, and can drop other OS entries from the boot menu (confirm the firmware boot menu can start other OSes first).
- If already at `promoted`, reboot once more so `omarchy-boot-confirm` finishes the switch, then re-check `omarchy-boot-switch status` until it reports `Switch: active`.

### 3. `sudo omarchy-boot-secure --check` fails

Fix every reported blocker before enrolling keys. Complete the BitLocker check before making any changes in UEFI:

- **Active DKMS modules:** Run `omarchy update` first so eligible driver migrations can install the signed replacements. If a driver still needs to be replaced, confirm a compatible signed package is available for the installed kernel. Install the signed replacement before removing the DKMS package. If the packages conflict, let `pacman` replace the old package as part of the install. If no replacement exists, explain which device would stop working and get explicit confirmation before removing its package or cleaning up its specific DKMS directory. Keep display and network drivers installed until a replacement is available.
- **Missing TPM 2.0, SHA-256 PCR bank, or IOMMU:** enable TPM 2.0 (fTPM / PTT, SHA-256 PCR bank) and hardware IOMMU (Intel VT-d, AMD-Vi, or ARM SMMU) in UEFI settings.
- **Missing packages:** install what `--check` prints (`omarchy-pkg-add ...` / `sudo pacman -S ...`).
- **Pending snapshot restore:** finish or cancel the restore before enabling Secure Boot.
- On aarch64, return to the setup wizard after addressing its reported blockers. On x86_64, re-run `sudo omarchy-boot-secure --check` until it exits 0.

### 4. Firmware is in User Mode (Setup Mode off) and Secure Boot is not yet enabled

If `bootctl status` shows Setup Mode is off and the diagnostics found an `sbctl` keys directory, or could not check for one, confirm whether the user has `sbctl` keys enrolled. The directory may remain after restoring factory keys. Continue with Branch 5 if the keys are still enrolled. Complete the BitLocker check above before entering Setup Mode. If the machine relies on other custom Secure Boot keys, check with their administrator before clearing any keys. With user confirmation, reboot to UEFI (`systemctl reboot --firmware-setup` or `omarchy system firmware`) and enter Setup Mode. Give **only** the steps matching the DMI vendor read earlier, and warn against _Restore Factory Keys_, Dell's _Reset All Keys_, or _Reset BIOS Defaults_:

| Vendor | Setup Mode path (clear **all** Secure Boot keys) |
|---|---|
| **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_ (keep _Custom Mode_ on; on XPS desktops with a discrete GPU, switch the monitor to integrated graphics if POST is blank). |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ -> _Clear All Secure Boot Keys_. On some models, _Reset to Setup Mode_ clears only `PK`. |
| **ASUS** | _Boot > Secure Boot > Key Management > Clear Secure Boot Keys_ (after enabling, if Secure Boot stays off, set _OS Type_ to _Windows UEFI Mode_). |
| **MSI** | _Settings > Security > Secure Boot > Secure Boot Mode: Custom > Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte** | _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Reset to Setup Mode_ (or _Delete All Secure Boot Variables_). |
| **ASRock** | _Security > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_. |
| **HP** | _Security > Secure Boot Configuration > Clear Secure Boot Keys_. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_ (keep _Enforce Secure Boot_ enabled). |

After entering Setup Mode, repeat the diagnostics and continue with Branch 5.

### 5. Firmware is in Setup Mode (or User Mode with enrolled `sbctl` keys) and Secure Boot is not yet enabled

1. Complete the BitLocker check above. In User Mode with enrolled `sbctl` keys, enrollment appends Omarchy's Root CA to `db` and preserves `PK` and `KEK`. Confirm with the user, then have them run `sudo omarchy-boot-secure enable` in a terminal.
2. Reboot. Many boards enable Secure Boot automatically after enrollment; if not, enter UEFI and set **Secure Boot** to **Enabled** (on ASUS, set **OS Type** to **Windows UEFI Mode**).
3. Boot Omarchy and verify all 14 checks report `PASS`:
   ```bash
   sudo omarchy-boot-secure status
   ```
4. If dual-booting Windows with BitLocker, boot Windows directly from the firmware boot menu, confirm `Confirm-SecureBootUEFI` returns `True` in an elevated PowerShell, and re-enable BitLocker:
   ```powershell
   manage-bde -protectors -enable C:
   ```
5. Once all 14 checks pass, continue with **Branch 1** to install Epic Games Launcher and Fortnite.

## Troubleshooting

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Follow the driver replacement and confirmation steps in Branch 3, then run `sudo omarchy-boot-secure --check` again.
- **`File is immutable: .../KEK-...` or `db-...`:** Only `PK` was cleared. Re-enter UEFI, clear **all** Secure Boot keys, and reboot. On aarch64 reopen the setup wizard. On x86_64 retry `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Untrack with `sudo sbctl remove-file <path>`, reinstall `linux-omarchy` or `systemd-boot-omarchy-signed`, run `sudo omarchy-boot-rebuild`, and retry.
- **`firmware secure boot` FAIL after `enable` + reboot:** Firmware left Secure Boot off after enrollment. Open UEFI and set **Secure Boot** to **Enabled** (ASUS: **OS Type** = **Windows UEFI Mode**).
- **`IOMMU` FAIL (`iommu.passthrough=0 missing or overridden` or 0 DMA groups):** Enable hardware IOMMU (Intel VT-d, AMD-Vi, or ARM SMMU) in UEFI and check `/etc/cmdline.d/*.conf` for `iommu=pt`. With user confirmation, read the affected group with `sudo omarchy-boot-cmdline get <name>` and use `sudo omarchy-boot-cmdline set <name> <remaining parameters>` to keep its other parameters. Use `sudo omarchy-boot-cmdline unset <name>` if none remain. Run `sudo omarchy-boot-rebuild` and reboot.
- **`TPM 2.0` FAIL (`SHA-256 PCR bank inactive` or `version=none`):** Enable TPM 2.0 (fTPM / PTT) and activate its SHA-256 PCR bank in UEFI.
- **`Omarchy Secure Boot is enabled` during factory reset or snapshot restore:** Follow **Rollback** below before restoring or resetting.

## Rollback (`omarchy-boot-secure disable`)

1. Complete the BitLocker check above before changing the firmware setting.
2. Reboot into UEFI firmware settings and set **Secure Boot** to **Disabled** (`omarchy-boot-secure disable` refuses while firmware still reports Secure Boot enabled).
3. Boot Omarchy, confirm with the user, and have them run `sudo omarchy-boot-secure disable` in a terminal. Restore factory keys in BIOS if needed, leaving Secure Boot disabled so Omarchy can boot its unsigned images. If BitLocker was suspended, boot Windows and re-enable protection (`manage-bde -protectors -enable C:`).
