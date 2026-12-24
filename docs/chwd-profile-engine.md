# CachyOS `chwd` profile engine port

`install/helpers/chwd_profile_engine/` is a complete port of the profile-driven engine from CachyOS `chwd` to Omarchy. It ports the actual `chwd` schema, the full profile database across all categories, matching/selection semantics, USB and PCI device discovery, installed-profile database persistence, conditional packages, hooks and transaction behavior, the raw pacman option surface, and the chwd-compatible CLI UX. The engine is generic and profile-driven; hardware leaves select and apply ported profiles instead of hand-coding package lists.

This is GPL-3.0-only code and profile data, not clean-room MIT code. See [`../NOTICE.md`](../NOTICE.md) and [`../LICENSE-GPL-3.0`](../LICENSE-GPL-3.0). The port records CachyOS `chwd` revision `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` and every Omarchy adaptation in `NOTICE.md` and in each ported file header.

## Files

| Path | Purpose |
| --- | --- |
| `install/helpers/chwd_profile_engine/profile.py` | Portable profile schema (`class_ids`, `vendor_ids`, `device_ids`, Omarchy's optional `device_id_ranges` and `vendor_device_pairs`, blacklists, patterns, priority, `driver_conflict_group`, `packages`, `conditional_packages`, hooks, CPU/chassis/environment/GC filters, external ID files), TOML parsing with parent/child inheritance, and installed-profile TOML writing/removal. Port of `chwd` `src/profile.rs`. |
| `install/helpers/chwd_profile_engine/device.py` | Device model, cached-sysfs PCI and USB discovery (without libpci/libusb), and hwdata `pci.ids`/`usb.ids` name lookup. Port of `chwd` `src/device.rs` and `src/data.rs` device fields. |
| `install/helpers/chwd_profile_engine/hwd_misc.py` | CPU/hybrid/GC-version/DMI/environment helpers. Port of `chwd` `src/hwd_misc.rs` with Omarchy test seams. |
| `install/helpers/chwd_profile_engine/data.py` | PCI/USB profile tree loading, all matching filters, priority-sorted per-device profile lists, `driver_conflict_group` resolution, autoconfigure selection, state-root persistence helpers and environment checks. Port of `chwd` `src/data.rs` and `src/misc.rs`. |
| `install/helpers/chwd_profile_engine/script.py` | Hook execution order, conditional package concatenation, multilib `lib32-*` filtering for both base and conditional packages, `mesa`/`lib32-mesa` removal exclusion, base-required package protection, per-profile `OMARCHY_PROFILE_NAME` and target-root hook environment, Omarchy package-helper backend and raw `pacman` backend (`-Sy` first install, `-S`, `LC_ALL=C` `-Qi` presence and `-Rdd` removal with matching `--cachedir`/`-r`/`--config`). Port of `chwd` `scripts/chwd`. |
| `install/helpers/chwd_profile_engine/transactions.py` | Install/remove transaction flow, installed-profile skip, `--force` remove-then-install, idempotent Omarchy `apply` mode, chwd status/error messages, and the deferred-pass record journal/rollback used when a queued package flush fails. Port of `chwd` `src/main.rs` transaction logic and `src/misc.rs` statuses. |
| `install/helpers/chwd_profile_engine/console_writer.py`, `device_misc.py` | Listing/detail/text output and message helpers. Port of `chwd` `src/console_writer.rs`, `src/profile_misc.rs`, `src/device_misc.rs`. |
| `install/helpers/chwd_profile_engine/cli.py` | `plan`, `apply`, `remove`, `install`, `check`, `autoconfigure`, `list`, `detail` subcommands plus the chwd-compatible flag interface (`-i/-r/-c/-a/-d/-f/--list/--list-all/--list-installed/--ai_sdk/--pmcachedir/--pmconfig/--pmroot`). |
| `install/helpers/chwd_profile_engine/profiles/pci/graphic_drivers/profiles.toml` | Ported NVIDIA (`nvidia-open-dkms` + `.prime`, `nvidia-dkms-580xx` + `.prime`, `nouveau`), Intel, AMD, fallback, VirtualBox, VMware and QEMU profiles. |
| `install/helpers/chwd_profile_engine/profiles/pci/{ai_sdk,framework,handhelds,network_drivers,power_management,t2-macbook}/profiles.toml` | Ported AI SDK, Framework 12, handhelds (generic, Steam Deck, ROG Ally, MSI Claw), Broadcom/Marvell Wi-Fi, Intel LPMD and T2 MacBook profiles. |
| `install/helpers/chwd_profile_engine/profiles/usb/fprint/profiles.toml` | Ported USB fingerprint-reader profile with explicit `vendor_device_pairs` matching from `fprint-pairs.ids`. |
| `install/helpers/chwd_profile_engine/ids/*.ids` | Ported `intel-vaapi`, `intel-media-sdk`, `fprint` (+ derived `fprint-pairs`), `nouveau`, `nvidia-390`, `nvidia-470` and `nvidia-580` ID lists. |

## Profile categories and adaptations

All `chwd` profiles are in the profile database (`profiles/pci` and `profiles/usb`) and available through the CLI. CachyOS-only package/boot assumptions are adapted to Arch/Omarchy equivalents and documented in the profile headers, `NOTICE.md`, and `DESIGN-PORT.md`:

- `cachyos-drm-awaiter` is omitted; `nouveau-fw` maps to Arch's `linux-firmware-nvidia`; `nvidia-580xx-settings` maps to Arch's `nvidia-settings`; `libva-intel-driver-irql` maps to libva's `libva-intel-driver`; CachyOS/SteamOS-only handheld and chatbox packages are omitted with explicit notes.
- `linux-cachyos*` kernel module conditionals map to Omarchy/Arch kernels: `linux-omarchy`, `linux-omarchy-eevdf` and `linux-omarchy-muqss` map to their per-variant `linux-omarchy-*-nvidia-open` / `linux-omarchy-*-nvidia-580xx` prebuilt module packages; `linux` → `nvidia-open`, `linux-lts` → `nvidia-open-lts`, other open kernels (including `linux-omarchy-bore`/`linux-omarchy-cix`, which have no prebuilt NVIDIA module package) → DKMS fallback. Installed prebuilt module packages (and an installed 580xx DKMS package) are detected with `omarchy-pkg-present` and combined with the mapped packages for every supported kernel, so reruns and multi-kernel systems keep signed prebuilt modules and never queue conflicting DKMS unless no prebuilt module is installed or mapped. For `nvidia-dkms-580xx`, whose prebuilt packages exist only for the Omarchy kernel variants, a system with no module package installed and any installed kernel lacking a matching prebuilt 580xx package (for example `linux-omarchy` + `linux-lts`) selects `nvidia-580xx-dkms` to cover every kernel, matching prior Omarchy behavior; `nvidia-open-dkms` maps both `linux-omarchy` and `linux-lts` to their prebuilt modules.
- `lspci` probes use cached-sysfs helpers `omarchy-hw-pci`, `omarchy-hw-pci-id`, `omarchy-hw-pci-name`, `omarchy-hw-intel-vaapi-driver`, and `omarchy-hw-intel-vulkan-gpu`; never PCI config space. The Intel profile delegates VAAPI driver selection to `omarchy-hw-intel-vaapi-driver` (fixing Braswell `22b0`–`22b3` to i965 and skipping unusable pre-GM45/Poulsbo/Atom E6xx/Ponte Vecchio VAAPI packages), guards `vulkan-intel`/`lib32-vulkan-intel` behind `omarchy-hw-intel-vulkan-gpu` (Gen7+/Ivy Bridge+, with lib32 only when multilib is configured), and deliberately uses `libvpl` + `vpl-gpu-rt` instead of the unmaintained `intel-media-sdk` for iHD devices. `install/hardware/vulkan.sh` shares the new Vulkan helper for its non-x86 fallback.
- The optional `device_id_ranges` schema field matches inclusive hex device-ID ranges alongside chwd's ID lists. `nvidia-dkms-580xx` (and its inherited `.prime` profile) matches `0x1340`–`0x1dff`, matching Omarchy's `omarchy-hw-nvidia-without-gsp` Maxwell/Pascal/Volta span, and `nouveau` matches `0x0020`–`0x133f` and display class `0380`; real GPUs missing from CachyOS's `nvidia-580.ids`/`nouveau.ids` (for example `1ccc` GTX 1050 Ti Mobile, `1676` Quadro M2200 Mobile, `0fc1` GT 640) therefore select the right generation instead of falling through to Turing+ `nvidia-open-dkms`.
- `nvidia-settings`, `nvidia-prime`, `xf86-video-vesa`, `open-vm-tools` and `xf86-input-vmmouse` are emitted only when `omarchy-hw-x86` succeeds, because Arch Linux ARM/Omarchy aarch64 repositories do not package them; the `virtualbox` profile is skipped on non-x86 by `install/hardware/vm-gpu.sh`, and `vmware`'s guest-tools service is gated the same way. Hooks receive `OMARCHY_PROFILE_NAME`, so inherited `.prime` profiles add `nvidia-prime` on x86 without duplicating the parent conditional hook.
- The QEMU profile matches both display classes `0300` and `0380` because `virtio-gpu-pci` exposes `0380`.
- The VirtualBox profile also accepts vendor `15AD` while keeping `environment_types = "oracle"`, so default VMSVGA guests (`15ad:0405`, `systemd-detect-virt --vm` = `oracle`) get `virtualbox-guest-utils`/`vboxservice`; VMware guests still match `vmware` through their environment type.
- The T2 profile marks `t2bce_dma`/`t2bce_core`/`t2bce_vhci` optional with `?` so standard-kernel initramfs builds stay clean alongside `linux-t2`, writes its module-load entry to the profile-owned `/etc/modules-load.d/chwd-t2.conf` instead of overwriting `fix-t2.sh`'s `/etc/modules-load.d/t2.conf`, and writes a profile-owned `/etc/modprobe.d/chwd-t2-brcmfmac.conf` only when no `brcmfmac.conf` already sets `feature_disable=0x82000`; removal deletes only profile-owned files and never deletes `fix-brcmfmac-supplicant.sh`'s Wi-Fi configuration.
- The fprint profile uses the optional `vendor_device_pairs` schema field and `fprint-pairs.ids` so vendor/product combinations must be a real libfprint sensor pair; a Realtek `0bda:0129` card reader no longer cross-matches Synaptics' `0129` fingerprint product.
- `lib32-*` packages are filtered from both base `packages` and `conditional_packages` output when `[multilib]` is not configured, for every profile, so x86 Radeon setup installs `vulkan-radeon` without failing on unavailable `lib32-opencl-mesa`.
- NVIDIA profile removal deletes Omarchy's early-KMS `/etc/mkinitcpio.conf.d/nvidia.conf` (or `omarchy-nvidia.conf`) and `/etc/modprobe.d/nvidia.conf` (or `omarchy-nvidia.conf`) only when their content is still the exact Omarchy-generated text; `install/hardware/nvidia.sh` writes `omarchy-nvidia.conf` instead of overwriting a differing pre-existing `nvidia.conf`, and removal restores nothing because machine config was never overwritten. Removing an NVIDIA profile therefore leaves boot rebuilds working after modules are gone while preserving user config.
- `/var/lib/chwd/ids` in `>...` device ID paths is remapped to the ported IDs directory; hook ID checks use `$OMARCHY_PROFILE_IDS_DIR` and `grep -qw`.
- Profile hooks keep chwd's bash syntax and run under `bash` when available (override with `OMARCHY_PROFILE_SHELL`), matching Arch's `/bin/sh -> bash` while staying portable.
- Raw pacman `-Qi` queries run with `LC_ALL=C` (and parse `Name`/`Nom`) so profile removal works under localized `LANG`, and both transaction backends omit packages still required by installed packages outside the profile removal set, preserving base firmware such as `linux-firmware-amdgpu`.
- Hook file writes carry `${OMARCHY_PROFILE_ROOT:-}` as a test seam, services prefer `OMARCHY_SERVICE_QUEUE_FILE` with a `systemctl` fallback, and initramfs/kernel-cmdline changes use `omarchy-boot-rebuild` / `omarchy-boot-cmdline` (with installer/image deferral and a non-Omarchy fallback) instead of raw `mkinitcpio -P`/GRUB/sdboot-manage edits.
- NVIDIA profiles keep chwd's conflict group and priority ordering; Omarchy's NVIDIA hardware leaf filters `lib32-*` from driver installation (`--omit-lib32`) because 32-bit NVIDIA userspace is installed by the game launcher helper.

## How hardware setup uses the engine

- **Intel**: `install/hardware/intel/video-acceleration.sh` guards on cached-sysfs Intel display presence and runs `apply --profile intel`.
- **NVIDIA**: `install/hardware/nvidia.sh` keeps the N1x special path, asks the engine to select NVIDIA display profiles (`plan --autoconfigure --class 03 --vendor 10de`), applies the selected profile with `--omit-lib32`, adds `nvidia-container-toolkit`, keeps Omarchy's GSP/battery/NVDA0820 `nvidia-powerd` gating, and writes Omarchy's early-KMS modprobe/mkinitcpio drop-ins to `nvidia.conf` when it is absent or already Omarchy-owned, or to `omarchy-nvidia.conf` when a differing machine file exists. Stock Arch kernels map to their prebuilt module packages and other open kernels fall back to DKMS; on multi-kernel systems supported prebuilt modules (including signed `linux-omarchy` modules under Secure Boot) are kept, and 580xx uses DKMS when no module package is installed and any installed kernel lacks a matching 580xx prebuilt module. aarch64 GB10/N1x package sets skip x86-only `nvidia-settings`/`nvidia-prime`; profile removal cleans up the Omarchy drop-ins without touching machine config.
- **AMD**: `install/hardware/amd/gpu.sh` applies the ported `amd` profile on x86 AMD display hardware; `install/hardware/vulkan.sh` leaves AMD Vulkan to it on x86 (non-x86 fallback retained); `install/hardware/amd/rocm.sh` keeps its ROCm GPU tools.
- **VM/fallback**: `install/hardware/vm-gpu.sh` selects via engine autoconfigure in VMs but applies only the virtualbox/vmware/qemu/fallback profiles (virtualbox only on x86), so passed-through NVIDIA/AMD/Intel GPUs stay owned by their own leaves (`nvidia.sh` keeps `--omit-lib32` and the x86-only 580xx check); `install/hardware/gpu-fallback.sh` applies the fallback profile for an unrecognized bare-metal display. On aarch64, `vmware` and `fallback` install only packages that exist there (`vulkan-swrast`/`mesa`) and omit x86-only guest tools/vesa.
- Non-GPU profile categories (AI SDK, framework sensor, handhelds, Wi-Fi drivers, power management, T2 MacBook, USB fprint) remain available through the engine/profile database/CLI. Omarchy's existing hardware leaves for those areas are intentionally kept intact rather than replaced.

The engine needs `python3` with `tomllib` (Python 3.11+), which Omarchy's package set already provides. Hardware setup runs with `OMARCHY_PKG_DEFER=1` so profile packages enter the existing deferred package queue.

## Installed-profile database and state root

Ordered-state subcommands (`install`, `remove`, `install`-flag `-i/-r`, autoconfigure transactions) persist installed profiles under a state root:

- Default: `/var/lib/omarchy/chwd-profile-engine` (`local/pci/<category>/profiles.toml`, `local/usb/<category>/profiles.toml`).
- Target root (`--pmroot /mnt`): defaults to `<pmroot>/var/lib/omarchy/chwd-profile-engine`; profile hook file writes and profile kernel/package queries also root at `<pmroot>` (`OMARCHY_PROFILE_ROOT`, `OMARCHY_KERNEL_MODULES_DIR`, `OMARCHY_PROFILE_PACMAN_ROOT`/`OMARCHY_PROFILE_PACMAN_CONF` honored by `omarchy-pkg-present`). The target root is authoritative for target hooks and state, so host-side `--root`/`--state-root`/`--installed-root` and `OMARCHY_PROFILE_ROOT`/`OMARCHY_PROFILE_STATE_ROOT` values are not used to redirect a target install back onto the host. A later host install therefore never sees a false target installed record.
- Override with `--state-root` or `OMARCHY_PROFILE_STATE_ROOT` (tests use temporary roots). A legacy chwd-style installed tree can be read with `--installed-root` or `OMARCHY_PROFILE_INSTALLED_ROOT`.
- `list --installed`, `detail --installed`, autoconfigure installed-skip and `--force` read this database; `remove` reads and updates it.
- `apply` is Omarchy's idempotent hardware mode: rerunning hardware setup re-applies the profile and updates its record without uninstalling. Strict chwd behavior (already installed fails unless `--force`, and `--force` removes then reinstalls) is used by `install` and the chwd-compatible `-i` flag.
- During `omarchy-apply-hardware`'s deferred pass (`OMARCHY_PROFILE_RECORD_JOURNAL`), installed-profile records are journaled with their pre-write contents. If `flush-packages.sh` fails to install the queued packages, the journals are rolled back (new records removed, previous records restored) so a retry or strict `autoconfigure` is not blocked by a profile whose packages never landed.

## CLI interfaces

Subcommands default to Omarchy's package helpers (`omarchy-pkg-add`, `omarchy-pkg-drop`, `omarchy-pkg-present`); `--backend pacman` selects the raw chwd pacman backend. The chwd-compatible flags default to `pacman`, matching `chwd`:

```bash
# Plan/apply through Omarchy helpers (hardware setup).
python3 install/helpers/chwd_profile_engine/cli.py plan --profile intel --json
python3 install/helpers/chwd_profile_engine/cli.py apply --profile intel

# Autoconfigure selection, including Omarchy's class-prefix/vendor extensions.
python3 install/helpers/chwd_profile_engine/cli.py plan --autoconfigure --class 03 --vendor 10de --json

# chwd-compatible lifecycle and listings.
python3 install/helpers/chwd_profile_engine/cli.py --list
python3 install/helpers/chwd_profile_engine/cli.py --list-all --detail
python3 install/helpers/chwd_profile_engine/cli.py -c intel
python3 install/helpers/chwd_profile_engine/cli.py -i intel --pmcachedir /var/cache/pacman/pkg --pmconfig /etc/pacman.conf --pmroot /
python3 install/helpers/chwd_profile_engine/cli.py -r intel
python3 install/helpers/chwd_profile_engine/cli.py -a 03
python3 install/helpers/chwd_profile_engine/cli.py --ai_sdk --list-all
```

Test seams: `OMARCHY_PCI_DEVICES_PATH`, `OMARCHY_PCI_IDS_PATH`, `OMARCHY_USB_DEVICES_PATH`, `OMARCHY_USB_IDS_PATH`, `OMARCHY_DMI_PATH`, `OMARCHY_PROC_CPUINFO`, `OMARCHY_CPU_ATOM_CPUS`, `OMARCHY_AMDGPU_DRIVERS_PATH`, `OMARCHY_KERNEL_MODULES_DIR`, `OMARCHY_ENVIRONMENT_TYPE`, `OMARCHY_PACMAN_CONF`, `OMARCHY_PROFILE_ROOT`, `OMARCHY_PROFILE_STATE_ROOT`, `OMARCHY_PROFILE_IDS_DIR`, `OMARCHY_PROFILE_RECORD_JOURNAL`, `OMARCHY_PROFILE_PACMAN_ROOT`, `OMARCHY_PROFILE_PACMAN_CONF`, `OMARCHY_PROFILE_PMCACHEDIR`, and `OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT`. Profile hooks also receive `OMARCHY_PROFILE_NAME` (the selected profile name, including a `.prime` child). Install/remove transactions enforce chwd's root check unless `--allow-non-root` or the test env seam is set. Raw pacman `-Qi` presence checks and `-Rdd` removal use the same `--cachedir`/`-r`/`--config` options as install, so `--pmroot`/`--pmconfig` target trees are queried and removed correctly; target hooks/state default to the target root as described above.

## Adding a profile

Drop the ported TOML into `install/helpers/chwd_profile_engine/profiles/pci/<category>/profiles.toml` or `profiles/usb/<category>/profiles.toml`, port referenced `ids/*.ids`, add hardware-installed package names to `install/omarchy-other.packages` (or the relevant platform list), update `NOTICE.md` with the source revision and adaptations, and extend the tests in `test/shell.d/chwd-profile-engine*-test.sh`.
