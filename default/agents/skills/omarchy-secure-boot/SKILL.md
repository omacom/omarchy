---
name: omarchy-secure-boot
description: >
  Guide users through enabling, verifying, troubleshooting, or disabling opt-in UEFI Secure Boot on supported Omarchy UEFI machines and playing Fortnite (x86_64) with Easy Anti-Cheat (EAC) via Epic Games Launcher. Use whenever a user asks about Secure Boot, Fortnite, Easy Anti-Cheat, EAC, Epic Games, omarchy-boot-secure, omarchy-update-secure-bootloader, switching from Limine to systemd-boot, BIOS Setup Mode, TPM 2.0, IOMMU, lockdown=integrity, BitLocker dual-boot with Secure Boot, sbctl signing errors, or DKMS kernel lockdown errors.
---

# Omarchy Secure Boot and Fortnite (Easy Anti-Cheat)

## Ground Truth

Omarchy 4.6+ supports opt-in UEFI Secure Boot on supported UEFI machines via `omarchy-boot-secure` (preinstalled where Secure Boot packages ship; run `omarchy-pkg-add omarchy-boot-secure` if missing) with centrally Omarchy-signed `systemd-boot` and `linux-omarchy`. Let package availability and `sudo omarchy boot secure --check` determine whether the machine's architecture has signed Secure Boot packages shipped yet; never tell a user that Secure Boot is unsupported on Omarchy, or that Fortnite is unsupported on Omarchy x86_64.

Fortnite and Easy Anti-Cheat (EAC) Linux v2 are **x86_64 only**: Fortnite runs on Omarchy x86_64 through Epic Games Launcher (`omarchy install gaming epic`) once Secure Boot is active. No separate EAC kernel is needed: stock `linux-omarchy` ships with kernel integrity lockdown, signed modules, BPF LSM, BTF, and IOMMU support built in.

Unsupported hardware today: legacy BIOS boot, Apple Macs (Intel, T2, and Apple Silicon), Steam Deck, machines requiring IOMMU passthrough (for example, HP ZBook Ultra G3a 16), and laptops whose firmware hides Secure Boot key management (such as many Razer Blade models) until Omarchy ships a Microsoft-signed shim. Before enabling, note two trade-offs: hibernation stops working under `lockdown=integrity`, and older pre-Secure-Boot snapshots cannot boot while Secure Boot is on.

## Hard Safety Rules

- NEVER run `sbctl sign`, `sbctl sign-all`, or `bootctl install` on Omarchy's kernel or `systemd-boot`. Both arrive pre-signed by Omarchy, and extra signatures fail verification.
- NEVER hand-edit `/etc/initcpio/post/sbctl`. `omarchy-boot-secure` manages its guard marker there and refuses to overwrite a custom file.
- NEVER run `omarchy boot secure enable`, `omarchy boot secure disable`, `omarchy-update-secure-bootloader`, `omarchy system firmware`, or `systemctl reboot --firmware-setup` without explicit user confirmation.
- `omarchy-update-secure-bootloader`, `sudo omarchy boot secure enable`, and `sudo omarchy boot secure disable` are interactive (they prompt on a TTY and abort or fail without one): have the user run them in a visible terminal, or — only after explicit user confirmation — run `omarchy boot secure enable --yes` / `disable --yes` via `pkexec` per the `omarchy` skill.
- NEVER skip BitLocker suspension (`manage-bde -protectors -disable C: -RebootCount 0`) and recovery-key backup when Windows is present on the machine.
- NEVER tell the user to disable TPM in BIOS.

## Diagnose First (Read-Only)

Run these read-only checks before giving instructions so you match the machine's live state and exact motherboard/laptop firmware:

```bash
omarchy-boot-backend
omarchy-boot-switch status
if command -v omarchy-boot-secure >/dev/null 2>&1; then
  subcmd="--check"
  grep -qx "secure_boot=enabled" /var/lib/omarchy/boot/state 2>/dev/null && subcmd="status"
  if sudo -n true 2>/dev/null; then
    sudo -n omarchy-boot-secure "$subcmd" || true
  else
    omarchy-boot-secure "$subcmd" || true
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
```

If `omarchy-boot-secure` is not installed yet, check whether it is published for this architecture (`pacman -Si omarchy-boot-secure`); if available, install it with `omarchy-pkg-add omarchy-boot-secure` and re-run `sudo omarchy boot secure --check`, otherwise stop and tell the user signed Secure Boot packages are not published for this architecture yet. If `status` reports permission denied on the two ESP checks because `sudo -n` was unavailable, have the user run `sudo omarchy boot secure status` in a terminal to confirm all 14 checks.

## Decision Tree

Follow the first branch that matches the diagnostic output:

### 1. Secure Boot is already enabled (`secure_boot=enabled`)

- If all 14 checks in `sudo omarchy boot secure status` report `PASS`, Secure Boot is ready — do not re-run `enable`. For Fortnite (x86_64 only):
  1. Install Epic Games Launcher: `omarchy install gaming epic`.
  2. Sign in, install Fortnite, and launch it.
  3. On first launch, accept the system password prompt so Epic installs and starts the Easy Anti-Cheat Linux v2 systemd service.
- If any check reports `FAIL`, fix it using **Troubleshooting** below instead of re-enrolling.

### 2. Bootloader is Limine or switch is not `active`

If `omarchy-boot-backend` is not `systemd-boot` or `omarchy-boot-switch status` does not show `Switch: active`:

- Ask for confirmation, then have the user run `omarchy-update-secure-bootloader` in a terminal (menu: _Update > Secure Bootloader_).
- Switching is one-way, requires two boots to finish (`trial` -> `promoted` -> `active`), deletes pre-switch Limine snapshots, and can drop other OS entries from the boot menu (confirm the firmware boot menu can start other OSes first).
- If already at `promoted`, reboot once more so `omarchy-boot-confirm` finishes the switch, then re-check `omarchy-boot-switch status` until it reports `Switch: active`.

### 3. `sudo omarchy boot secure --check` fails

Fix every reported blocker before touching BIOS settings:

- **Active DKMS modules:**
  - NVIDIA, camera, Razer, or Xbox controller DKMS -> replace with Omarchy's prebuilt signed packages (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`, `linux-omarchy-xpadneo`; `omarchy update` migrates `xpadneo-dkms` automatically).
  - Other `*-dkms` -> remove the package (`omarchy pkg drop <pkg>`) and any leftover directory under `/var/lib/dkms`.
- **Missing TPM 2.0, SHA-256 PCR bank, or IOMMU:** enable TPM 2.0 (fTPM / PTT, SHA-256 PCR bank) and hardware IOMMU (Intel VT-d, AMD-Vi, or ARM SMMU) in UEFI settings.
- **Missing packages:** install what `--check` prints (`omarchy-pkg-add ...` / `sudo pacman -S ...`).
- **Pending snapshot restore:** finish or cancel the restore before enabling Secure Boot.
- Re-run `sudo omarchy boot secure --check` until it exits 0.

### 4. Firmware is in User Mode (Setup Mode off) and Secure Boot is not yet enabled

If `bootctl status` shows Setup Mode is off and the user does not already manage keys in `/var/lib/sbctl/keys`:

1. **Windows / BitLocker check:** If Windows appeared in `efibootmgr` or on the ESP — or if detection was empty/unreadable, ask the user whether they dual-boot Windows on any drive — stop and have them save their 48-digit BitLocker recovery key and suspend BitLocker in an elevated Windows PowerShell before changing any keys:
   ```powershell
   manage-bde -protectors -disable C: -RebootCount 0
   ```
2. **Enter BIOS Setup Mode:** With user confirmation, reboot to UEFI (`systemctl reboot --firmware-setup` or `omarchy system firmware`). Give **only** the steps matching the DMI vendor read earlier, and warn against _Restore Factory Keys_, Dell's _Reset All Keys_, or _Reset BIOS Defaults_:

| Vendor | Setup Mode path (clear **all** Secure Boot keys) |
|---|---|
| **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_ (keep _Custom Mode_ on; on XPS desktops with a discrete GPU, switch the monitor to integrated graphics if POST is blank). |
| **Lenovo / ThinkPad** | _Security > Secure Boot_ -> use the model's option to clear **all** keys / _Reset to Setup Mode_ (do not clear only `PK`). |
| **ASUS** | _Boot > Secure Boot > Key Management > Clear Secure Boot Keys_ (after enabling, if Secure Boot stays off, set _OS Type_ to _Windows UEFI Mode_). |
| **MSI** | _Settings > Security > Secure Boot > Secure Boot Mode: Custom > Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte** | _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Reset to Setup Mode_ (or _Delete All Secure Boot Variables_). |
| **ASRock** | _Security > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_. |
| **HP** | _Security > Secure Boot Configuration > Clear Secure Boot Keys_. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_ (keep _Enforce Secure Boot_ enabled). |

*(If the user already manages keys with `sbctl` in User Mode, still complete the Windows BitLocker check above before enrolling, then skip Setup Mode: `omarchy boot secure enable` appends Omarchy's Root CA to `db` without replacing `PK`/`KEK`.)*

### 5. Firmware is in Setup Mode (or User Mode with existing `sbctl` keys) and Secure Boot is not yet enabled

1. Confirm with the user, then have them run `sudo omarchy boot secure enable` in a terminal.
2. Reboot. Many boards enable Secure Boot automatically after enrollment; if not, enter UEFI and set **Secure Boot** to **Enabled** (on ASUS, set **OS Type** to **Windows UEFI Mode**).
3. Boot Omarchy and verify all 14 checks report `PASS`:
   ```bash
   sudo omarchy boot secure status
   ```
4. If dual-booting Windows with BitLocker, boot Windows directly from the firmware boot menu, confirm `Confirm-SecureBootUEFI` returns `True` in an elevated PowerShell, and re-enable BitLocker:
   ```powershell
   manage-bde -protectors -enable C:
   ```
5. Once all 14 checks pass, continue with **Branch 1** to install Epic Games Launcher and Fortnite.

## Troubleshooting

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Switch supported drivers to `linux-omarchy-*` prebuilt packages (`omarchy update` migrates `xpadneo-dkms` to `linux-omarchy-xpadneo` automatically), or drop remaining `*-dkms` packages and `/var/lib/dkms` leftovers, then re-run `sudo omarchy boot secure --check`.
- **`File is immutable: .../KEK-...` or `db-...`:** Only `PK` was cleared. Re-enter UEFI, clear **all** Secure Boot keys, reboot, and retry `sudo omarchy boot secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Untrack with `sudo sbctl remove-file <path>`, reinstall `linux-omarchy` or `systemd-boot-omarchy-signed`, run `sudo omarchy-boot-rebuild`, and retry.
- **`firmware secure boot` FAIL after `enable` + reboot:** Firmware left Secure Boot off after enrollment. Open UEFI and set **Secure Boot** to **Enabled** (ASUS: **OS Type** = **Windows UEFI Mode**).
- **`IOMMU` FAIL (`iommu.passthrough=0 missing or overridden` or 0 DMA groups):** Enable hardware IOMMU (Intel VT-d, AMD-Vi, or ARM SMMU) in UEFI and inspect `/etc/cmdline.d/*.conf` for `iommu=pt` or `iommu.passthrough=1` overrides (remove via `sudo omarchy-boot-cmdline unset <name>` and `sudo omarchy-boot-rebuild`).
- **`TPM 2.0` FAIL (`SHA-256 PCR bank inactive` or `version=none`):** Enable TPM 2.0 (fTPM / PTT) and activate its SHA-256 PCR bank in UEFI.
- **`Omarchy Secure Boot is enabled` during factory reset or old snapshot restore:** Disable Secure Boot in firmware first, then run `sudo omarchy boot secure disable` before restoring or resetting.

## Rollback (`omarchy boot secure disable`)

1. If dual-booting Windows with BitLocker, suspend BitLocker first (`manage-bde -protectors -disable C: -RebootCount 0`).
2. Reboot into UEFI firmware settings and set **Secure Boot** to **Disabled** (`omarchy boot secure disable` refuses while firmware still reports Secure Boot enabled).
3. Boot Omarchy, confirm with the user, and have them run `sudo omarchy boot secure disable` in a terminal. Afterward, they may optionally restore factory keys in BIOS and boot Windows to re-enable BitLocker (`manage-bde -protectors -enable C:`).
