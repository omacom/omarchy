# Secure Boot

Codebase and architecture reference for Omarchy's opt-in UEFI Secure Boot stack (`x86_64` and `aarch64`): trust chain, signing pipeline, `systemd-boot` Type 1 boot layout, kernel lockdown, rollback/snapshot invariants, and posture checks. On machines still using Limine, the switch to systemd-boot requires the EFI system partition to be on a GPT disk before Secure Boot setup can continue.

For end-user setup, BIOS Setup Mode instructions, Windows BitLocker dual-boot steps, disabling, and troubleshooting, see [`manual/49-security.md`](../manual/49-security.md#secure-boot). For the underlying `systemd-boot` store and snapshot pipeline, see [`docs/boot.md`](boot.md).

## Trust chain and signing architecture

Omarchy uses a two-tier PKI owned by the Omacom Foundation:

- **Root CA:** `O=Omacom Foundation, CN=Omarchy Secure Boot CA` (valid 2026-11-24 through 2041-11-24). The public certificate is committed in this repository at `default/boot/omarchy-secure-boot-ca.der` and `default/boot/omarchy-secure-boot-ca.pem`, and installed under `/usr/share/omarchy/default/boot/`. Its DER SHA-256 fingerprint is `b9b3aef73dd1b80336f2ecd768a96d7697decbc1e22e23c6f9311c069c997307`.
- **Signing key:** `O=Omacom Foundation, CN=Omarchy Secure Boot Signing 1`, an RSA-4096 Authenticode signing certificate chained to the Root CA and backed by a hardware security module.

Package builds never hold Secure Boot private keys:

1. `systemd-boot-omarchy-signed` builds reproducible `x86_64` (`systemd-bootx64.efi.signed`) and `aarch64` (`systemd-bootaa64.efi.signed`) `systemd-boot` EFI binaries embedding Omarchy's `.sbat` metadata (`systemd-boot.omarchy,1,Omarchy,systemd-boot-omarchy-signed,...`). On `x86_64`, `linux-omarchy` builds the kernel PE image (`vmlinuz`); on `aarch64`, `linux-omarchy-efi-signed` wraps `vmlinuz.efi` with `systemd-stub-omarchy`, Qualcomm `.dtbauto` device trees, and SMBIOS `.hwids` into `/usr/lib/modules/<kver>/vmlinuz.efi.signed` beside Limine's raw `vmlinuz`. The signed kernel package pins the exact `linux-omarchy` version to keep `/usr/lib/modules/<kver>/` matched to the signed image. Updates to `linux-omarchy-aarch64`, `linux-omarchy-dtbs`, or `systemd-stub-omarchy` trigger a rebuild.
2. Detached DER PKCS#7 Authenticode signatures, keyed by the raw PE binary's SHA-256 digest, are committed in `omarchy-pkgs` under `release/efi-signatures/<sha256>.sig`.
3. At publish time, `bin/efi-sign-pkg` attaches the matching detached signature to the built PE binary inside the package archive and verifies the single-signature image against the Root CA with `sbverify`. If a signature is missing, malformed, or fails verification, publishing stops and no package channel is updated.

On the user's machine, `omarchy-boot-secure` verifies the on-disk Root CA against the compiled-in SHA-256 digest before enrolling it. In Setup Mode, UEFI permits unauthenticated writes to `PK`, `KEK`, and `db`. `omarchy-boot-secure` invokes `sbctl create-keys` (creating local `PK`, `KEK`, and `db` keys for UEFI ownership) if none exist. It then enrolls Omarchy's Root CA with `--custom` alongside `--microsoft` and `--firmware-builtin` where supported (skipping `--firmware-builtin` on ASUS and Gigabyte boards). Finally, it installs a managed `/etc/initcpio/post/sbctl` guard so `sbctl` never signs Omarchy's kernels during initramfs generation. In User Mode with existing `sbctl` keys, `omarchy-boot-secure` appends Omarchy's Root CA to `db` without replacing `PK` or `KEK`, or skips enrollment if the CA is already present in `db`.

## Boot chain and ESP layout

When Secure Boot is off, `omarchy-boot-sync` builds local Unified Kernel Images (UKIs) in `$BOOT/EFI/Linux/`, where `$ESP` is the mounted EFI System Partition (`/efi` or `/boot`), `$BOOT` is the same partition or, beside Windows, the Extended Boot Loader partition at `/boot` (see the Partitions section of [`docs/boot.md`](boot.md)), and `<ns>` is the first eight characters of `/etc/machine-id`. Because a UKI bundles a machine-specific initramfs and kernel command line, a central signing authority cannot sign it in advance.

When `secure_boot=enabled` is set in `/var/lib/omarchy/boot/state`, `omarchy-boot-sync` switches from UKIs to **Boot Loader Specification Type 1** entries:

| Path | Contents | Verification |
|---|---|---|
| `$ESP/EFI/systemd/systemd-boot{x64,aa64}.efi` | Signed `systemd-boot` from `/usr/lib/systemd/boot/efi/systemd-boot{x64,aa64}.efi.signed` | Single-signature `sbverify` against Omarchy Root CA |
| `$ESP/EFI/BOOT/BOOT{X64,AA64}.EFI` | Signed `systemd-boot` fallback copy, written when absent or when the existing file is `systemd-boot` or Limine (third-party fallbacks are preserved), and never beside an XBOOTLDR partition or on an ESP with `EFI/Microsoft` | Single-signature `sbverify` against Omarchy Root CA |
| `$BOOT/omarchy-<ns>/<image>/vmlinuz` | Unmodified signed kernel from the boot store | Single-signature `sbverify` against Omarchy Root CA |
| `$BOOT/omarchy-<ns>/<image>/initramfs.img` | Machine-specific initramfs from the boot store | Non-empty regular file inside the machine namespace |
| `$BOOT/loader/entries/omarchy-<ns>-<image>.conf` | Live Type 1 entry pointing at `vmlinuz` and `initramfs.img` | Generated by `omarchy-boot-sync` |
| `$BOOT/loader/entries/omarchy-<ns>-<image>-previous.conf` | Previous verified signed image (`Omarchy (previous)`) when a distinct retained image exists | Preserved across kernel updates for rollback |
| `$BOOT/loader/entries/omarchy-<ns>-<image>-snapshot-N.conf` | Read-only snapshot entries (`noresume` appended) | Generated from pinned signed images |

The menu lists these entries in the order a UKI's profiles have (see Titles and order in [`docs/boot.md`](boot.md)). `systemd-boot` lists entries by `sort-key`, lowest first, so every entry carries `sort-key omarchy-<n>`, where `<n>` is 9999999 minus the entry's order, as seven digits. The order is the number a UKI profile carries as `IMAGE_VERSION`: the live system (1000000) comes first, then any other installed kernels (just below it), `Omarchy (previous)` (900000; it has no UKI profile), Tiny Omarchy (500000), the snapshots by number, newest first, and last a pending restore's entries and `Before restore` (all 0, so the newest kernel of them first). `version` stays the kernel version. Without a `sort-key` the loader would order the entries by file name, highest first, and an image's name ends in a hash.

Every Type 1 entry generated under `secure_boot=enabled` carries these kernel command-line switches automatically (defined as `SecureBootSwitches` in `cmd/omarchy-boot/boot/cmdline.go`):

- `lockdown=integrity` — enforces Linux kernel integrity lockdown.
- `iommu.passthrough=0` — selects translated DMA as the default IOMMU domain mode instead of passthrough.
- `intel_iommu=on` — added on `x86_64` to enable Intel VT-d DMA remapping on Intel platforms (ignored harmlessly on AMD, where AMD-Vi is enabled by default; omitted on `aarch64`, where ARM SMMU uses `iommu.passthrough=0`).
- `sysctl.kernel.kexec_load_disabled=1` — disables `kexec` from boot so the running kernel cannot be replaced without going through UEFI Secure Boot again.

State transitions run through `omarchy-boot-sync` under its boot store lock. `secure-check` validates prerequisites without mutating the ESP. `secure-enable` syncs the verified signed loader and writes Type 1 entries before setting `secure_boot=enabled` and retiring unsigned UKIs. `secure-disable` returns to UKIs and sets `secure_boot=off`. During `omarchy boot secure enable` in Setup or Audit Mode, the signed loader and Type 1 entries are published **before** `PK` enrollment so a power loss mid-enrollment never leaves an unsigned default boot entry behind.

## Kernel hardening and module signing

`linux-omarchy` ships with Secure Boot hardening built into the standard kernel so you do not switch to a separate kernel flavor:

- **`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT=y` with `CONFIG_LOCK_DOWN_KERNEL_FORCE_NONE=y`:** Firmware Secure Boot automatically activates kernel integrity lockdown at boot. Machines with Secure Boot disabled stay unlocked unless `lockdown=` is passed on the kernel command line.
- **`CONFIG_MODULE_SIG=y`, `CONFIG_MODULE_SIG_ALL=y`, `CONFIG_MODULE_SIG_KEY_TYPE_ECDSA=y`, `CONFIG_MODULE_SIG_SHA512=y`:** Every in-tree module is signed with an ephemeral ECDSA/SHA-512 key generated during the kernel build and discarded when the build ends.
- **Prebuilt out-of-tree modules:** Split packages built alongside the kernel (`nvidia-open`, `nvidia-580xx`, `ipu7`, `v4l2loopback`, `openrazer`, `xpadneo`) are signed with that same ephemeral build key in lockstep with `linux-omarchy`. They load cleanly under `lockdown=integrity` without DKMS or MOK keys.
- **`# CONFIG_INTEGRITY_MACHINE_KEYRING is not set` and `CONFIG_SECONDARY_TRUSTED_KEYRING_SIGNED_BY_BUILTIN=y`:** Restricts which keys can authenticate signed kernel modules under lockdown, preventing third-party Machine Owner Keys from authorizing custom modules.
- **`CONFIG_BPF_LSM=y`, `CONFIG_DEBUG_INFO_BTF=y`, `CONFIG_IOMMU_DEFAULT_DMA_LAZY=y` (`x86_64`):** Provides BPF LSM, BTF type metadata, and active IOMMU DMA translation expected by modern kernel security checks and anti-cheat attestation (on `aarch64`, `iommu.passthrough=0` switches the ARM SMMU from passthrough to translated `DMA-FQ` under Secure Boot).

Under `lockdown=integrity`, the kernel blocks unsigned modules, direct kernel memory modification (`/dev/mem`, `/dev/kmem`, unprivileged PCI BAR writes), and unverified hibernation images. `sysctl.kernel.kexec_load_disabled=1` blocks runtime kernel replacement.

## Snapshots, restore, and factory reset

- **Kernel rollback:** `omarchy-boot-sync` records `last_signed_<pkgbase>` in `/var/lib/omarchy/boot/state` as the last published signed image for the preferred kernel. When a distinct retained image still verifies and its kernel modules are still present under `/usr/lib/modules/<kver>`, `/usr/lib/modules/.omarchy-previous/<kver>`, or `/usr/lib/modules/.old/<kver>`, it publishes `Omarchy (previous)` on the ESP so you can boot the previous kernel, initramfs, and command line against the live root if a kernel update fails (it does not roll back installed packages). If only the copy in `.old` remains, boot sync moves it to `.omarchy-previous` before publishing the entry so the tmpfiles timer cannot delete it before reboot. Same-version initramfs rebuilds keep the previous kernel version instead of overwriting it with an older build of the live kernel. The `linux-modules-cleanup.service` drop-in moves the previous kernel's modules into `/usr/lib/modules/.omarchy-previous/<kver>` so `pacman -U` downgrades from the new kernel have no file conflicts, and the `systemd-remount-fs.service` drop-in moves them back to `/usr/lib/modules/<kver>` when booting `Omarchy (previous)`. Committing a snapshot restore clears `last_signed_*` history.
- **Snapshot restore:** Snapshot eligibility depends on the pinned image and the target root's tools, not only on when Secure Boot was enabled. When `secure_boot=enabled`, `omarchy-boot-sync restore-stage` checks five invariants before arming a one-shot maintenance entry. The target snapshot's `omarchy-boot-sync` must support Secure Boot, the snapshot must include `sbverify`, and its `systemd-boot{x64,aa64}.efi.signed` must verify against the Omarchy Root CA. Both the snapshot's and the live image's `vmlinuz` must also verify against the Omarchy Root CA. Snapshots failing any check are refused until Secure Boot is disabled.
- **Factory reset:** `omarchy-system-factory-reset` refuses while `secure_boot=enabled` in boot state. Turn Secure Boot off in firmware and run `sudo omarchy boot secure disable` before retrying.

## Posture verification (`omarchy boot secure status`)

`sudo omarchy boot secure status` runs 14 local checks from UEFI NVRAM through the running kernel and ESP and XBOOTLDR boot files, exiting non-zero if any check fails. `omarchy-boot-sync verify` additionally enforces byte-for-byte initramfs equality and all `SecureBootSwitches` (including `intel_iommu=on` on `x86_64`) when invoked (such as during `omarchy boot secure enable` and `omarchy-update-boot`).

| # | Check | What it verifies |
|---|---|---|
| 1 | `omarchy config` | `secure_boot=enabled` in `/var/lib/omarchy/boot/state` |
| 2 | `firmware secure boot` | UEFI `SecureBoot=1` and `SetupMode=0` |
| 3 | `omarchy CA in db` | Omarchy Root CA certificate (matching compiled SHA-256) is present in UEFI `db` |
| 4 | `TPM 2.0` | `/dev/tpmrm0` exists, `/sys/class/tpm/tpm0/tpm_version_major` equals `2`, and `/sys/class/tpm/tpm0/pcr-sha256` exists (active SHA-256 PCR bank) |
| 5 | `IOMMU` | `/sys/kernel/iommu_groups/*` has at least one `DMA` or `DMA-FQ` group and only `DMA`, `DMA-FQ`, or `identity` types. `/proc/cmdline` contains at least one recognized passthrough setting, and the last one leaves passthrough off. |
| 6 | `lockdown` | `/sys/kernel/security/lockdown` is `[integrity]` or `[confidentiality]` and matches `/proc/cmdline` |
| 7 | `kexec disabled` | `/proc/sys/kernel/kexec_load_disabled` equals `1` and `/proc/cmdline` carries `sysctl.kernel.kexec_load_disabled=1` |
| 8 | `BPF LSM + BTF` | `bpf` is active in `/sys/kernel/security/lsm` and `/sys/kernel/btf/vmlinux` is non-empty |
| 9 | `running kernel` | `/usr/lib/modules/$(uname -r)/vmlinuz` (or `vmlinuz.efi.signed` on `aarch64`) has a single valid signature from the Omarchy Root CA |
| 10 | `unsigned modules` | `/proc/sys/kernel/tainted` does not have bit 13 (`8192`, `TAINT_UNSIGNED_MODULE`) set |
| 11 | `ESP loader` | The EFI System Partition at `/boot` or `/efi` holds `EFI/systemd/systemd-boot{x64,aa64}.efi` matching the packaged signed loader and passing single-signature `sbverify` |
| 12 | `ESP kernel` | Live Type 1 entry on `$BOOT` (same partition as `$ESP`, or XBOOTLDR `/boot` on split `/efi` + `/boot` layouts) rejects `efi`/`uki`/`uki-url` and `devicetree`/`devicetree-overlay` directives, references a non-empty `initramfs.img`, carries `lockdown=integrity` or `lockdown=confidentiality`, `iommu.passthrough=0`, and `sysctl.kernel.kexec_load_disabled=1`, and verifies `vmlinuz` against the stored image and single-signature `sbverify` |
| 13 | `sbctl tracking` | None of Omarchy's Secure Boot binaries are tracked in `sbctl`'s file database |
| 14 | `mkinitcpio sbctl hook` | When `sbctl`'s packaged post hook exists, `/etc/initcpio/post/sbctl` is an executable regular file carrying the managed Omarchy guard marker |

## Roadmap: Microsoft-signed shim

Opt-in Root CA enrollment establishes the signing, Type 1 boot, and kernel-lockdown stack today without changing how updates or runtime verification work. Adding a Microsoft-signed Omarchy `shim` on top of this stack removes the one-time BIOS Setup Mode step on firmware whose trust policy allows the Microsoft UEFI CA. Those machines — including laptops whose firmware hides Secure Boot key management — will boot directly with factory Secure Boot enabled, chaining from `shim` into the same Omarchy-signed `systemd-boot` and kernel for their architecture.
