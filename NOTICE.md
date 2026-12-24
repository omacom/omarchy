# Third-party notices and GPL port statement

This repository is Omarchy, licensed under the MIT License (see [`LICENSE`](LICENSE)). It also contains a **complete port of GPL-licensed code and profile data from CachyOS `chwd`**. This is not a clean-room MIT-only implementation.

The ported files are distributed under the GNU General Public License version 3 only (`GPL-3.0-only`), and the full license text is in [`LICENSE-GPL-3.0`](LICENSE-GPL-3.0). Original Omarchy files that were not derived from `chwd` remain under the MIT License. Because the repository combines MIT and GPL-3.0-only files, redistributing the combined work requires complying with the GPL-3.0 obligations for the GPL-covered portions: source availability, the license text, preserved notices, no extra restrictions, and the copyleft consequences for derivative works that combine them. Downstream packagers and mirrors should review those obligations before distributing a combined tree or binary package. This notice is provenance and compliance information, not legal advice.

## Source material

| Repository | Recorded revision | License evidence | Use here |
| --- | --- | --- | --- |
| `CachyOS/chwd` | `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` (2026-12-15, `profiles: Limit intel-lpmd to portable chassis (#303)`) | Repository `LICENSE` is GPL-3.0; `Cargo.toml` declares `GPL-3.0-only`; Rust source headers declare GPL-2.0-or-later; `scripts/chwd` header declares GPL-2.0-or-later. | Ported and adapted the profile schema/parser (`src/profile.rs`), device model (`src/device.rs`), profile database/matching/conflict resolution (`src/data.rs`), hardware metadata helpers (`src/hwd_misc.rs`), listing/message helpers (`src/console_writer.rs`, `src/profile_misc.rs`, `src/device_misc.rs`), transaction/hook helper (`scripts/chwd`), CLI behavior (`src/main.rs`, `src/args.rs`), **all** portable profile categories (`profiles/pci/**` and `profiles/usb/**`), and **all** ID files (`ids/*.ids`). |

The original `chwd` copyright notices and CachyOS attribution are preserved in the ported files. The port also carries `Copyright (C) 2026 Chronara Group` for the Omarchy adaptation, and `SPDX-License-Identifier: GPL-3.0-only` headers.

## GPL-covered files in this branch

- `install/helpers/chwd_profile_engine/**/*.py` (every Python module: `profile.py`, `device.py`, `hwd_misc.py`, `data.py`, `script.py`, `transactions.py`, `console_writer.py`, `device_misc.py`, `cli.py`, `__init__.py`)
- `install/helpers/chwd_profile_engine/profiles/pci/graphic_drivers/profiles.toml`
- `install/helpers/chwd_profile_engine/profiles/pci/{ai_sdk,framework,handhelds,network_drivers,power_management,t2-macbook}/profiles.toml`
- `install/helpers/chwd_profile_engine/profiles/usb/fprint/profiles.toml`
- `install/helpers/chwd_profile_engine/ids/{fprint,fprint-pairs,intel-media-sdk,intel-vaapi,nouveau,nvidia-390,nvidia-470,nvidia-580}.ids`
- `LICENSE-GPL-3.0` (verbatim copy of the `CachyOS/chwd` `LICENSE`)

Files changed or added in Omarchy that only invoke the engine and integrate it with Omarchy (`install/hardware/intel/video-acceleration.sh`, `install/hardware/nvidia.sh`, `install/hardware/amd/gpu.sh`, `install/hardware/amd/rocm.sh`, `install/hardware/vm-gpu.sh`, `install/hardware/gpu-fallback.sh`, `install/hardware/vulkan.sh`, `install/hardware/all.sh`, `install/omarchy-other.packages`, `bin/omarchy-hw-pci-id`, `bin/omarchy-hw-pci-name`, tests and docs) are not copied from `chwd`; they remain Omarchy code under the MIT License. See [`docs/chwd-profile-engine.md`](docs/chwd-profile-engine.md) for usage and the external `DESIGN-PORT.md` for the full component mapping.

## Why this is a port and not a clean-room copy

The earlier closed PRs #24453 and #24460 used a clean-room Bash helper (`install/helpers/gpu-profiles.sh`) and a separate CachyOS NVIDIA backend. This branch starts fresh from `omacom/omarchy` `quattro` and does not reuse those files or their approach. It ports the actual `chwd` profile engine architecture, the complete `chwd` profile database and ID data, and `chwd`'s raw pacman/installed-profile/CLI behavior, with the adaptations listed below.

## Profile coverage

All `chwd` categories are ported into the engine's profile database:

- `graphic_drivers`: `nvidia-open-dkms` and `.prime`, `nvidia-dkms-580xx` and `.prime`, `nouveau`, `intel`, `amd`, `fallback`, `virtualbox`, `vmware`, `qemu`
- `ai_sdk`: `nvidia-ai-sdk`, `rocm-ai-sdk`
- `framework`: `framework-laptop-12`
- `handhelds`: `handheld`, `handheld.steam-deck`, `handheld.rog-ally`, `handheld.msi-claw`
- `network_drivers`: `broadcom-wl`, `marvell-wifi`
- `power_management`: `intel-lpmd`
- `t2-macbook`: `macbook-t2`
- `usb/fprint`: `fprint`

ID data: `fprint.ids`, `fprint-pairs.ids` (vendor:product pairs derived from `fprint.ids`), `intel-media-sdk.ids`, `intel-vaapi.ids`, `nouveau.ids`, `nvidia-390.ids`, `nvidia-470.ids`, `nvidia-580.ids`. Every profile header records the source revision, GPL-3.0-only license and CachyOS attribution.

## Adaptations

Every deviation from `chwd` source is explicit here and in the profile headers (and in `DESIGN-PORT.md`). Schema fields and hook fields are preserved; changes are platform adaptations, not silent behavior drops.

### Package adaptations

| `chwd` source | Omarchy port | Reason |
| --- | --- | --- |
| `cachyos-drm-awaiter` in every graphic_drivers profile | omitted | CachyOS-only package with no Arch/Omarchy repository equivalent (all affected profiles: nvidia-open-dkms, 580xx, nouveau, intel, amd, qemu). |
| `libva-intel-driver-irql` conditional | `libva-intel-driver` | Arch's `libva-intel-driver` is the equivalent; the CachyOS `-irql` variant is not in Arch/Omarchy repositories. |
| `nvidia-580xx-settings` in 580xx profiles | `nvidia-settings` | Arch/Omarchy provide only the generic settings utility; the CachyOS version-matched package does not exist in Arch or the Omarchy repository. |
| `nouveau-fw` in `nouveau` packages | `linux-firmware-nvidia` | Arch's NVIDIA/Nouveau firmware package; the nouveau conditional emits only `vulkan-nouveau` because `linux-firmware-nvidia` is already in the base package list. |
| `chatbox` in `nvidia-ai-sdk` | omitted | CachyOS-only AI client with no Arch/Omarchy package equivalent. |
| `steamos-manager`, `steamos-powerbuttond`, `jupiter-fan-control`, `steamdeck-dsp`, `galileo-mura`, `cachyos-handheld` in handhelds | omitted | CachyOS/SteamOS-only packages with no Arch/Omarchy equivalents. `handheld` keeps `inputplumber`; `handheld.steam-deck` inherits `inputplumber`; `fwupd` stays as the Lenovo conditional. Hooks remain but guard service units and `/usr/share/cachyos-handheld` resource symlinks on their presence. |
| `machine` kernel module conditional (`linux-cachyos*`) | mapped to Omarchy/Arch kernels and installed prebuilt module packages | `nvidia-open-dkms` maps `linux-omarchy` → `linux-omarchy-nvidia-open`, `linux-omarchy-eevdf` → `linux-omarchy-eevdf-nvidia-open`, `linux-omarchy-muqss` → `linux-omarchy-muqss-nvidia-open`, `linux` → `nvidia-open`, `linux-lts` → `nvidia-open-lts`, and any other kernel → `nvidia-open-dkms`; `nvidia-dkms-580xx` maps `linux-omarchy` → `linux-omarchy-nvidia-580xx`, `linux-omarchy-eevdf` → `linux-omarchy-eevdf-nvidia-580xx`, `linux-omarchy-muqss` → `linux-omarchy-muqss-nvidia-580xx`, and any other kernel → `nvidia-580xx-dkms`. Installed prebuilt module packages are detected with `omarchy-pkg-present` and preserved first, so reruns never queue DKMS or another kernel variant that conflicts with the installed module package. `linux-omarchy-bore`/`linux-omarchy-cix` have no prebuilt NVIDIA module packages and keep the DKMS fallback. |
| Intel VAAPI driver (`intel-vaapi.ids`/`intel-media-sdk.ids` + first-device `head -n1`) | `omarchy-hw-intel-vaapi-driver` generation table | Fixes CherryView/Braswell `22b0`–`22b3` to `libva-intel-driver` (i965), skips iHD/i965 packages on pre-GM45/Poulsbo/Atom E6xx/Ponte Vecchio hardware, and unions both VAAPI drivers across multiple Intel GPUs instead of looking only at the first device. |
| Media runtime `intel-media-sdk` for 136 IDs, `vpl-gpu-rt` for others | `libvpl` + `vpl-gpu-rt` for all iHD devices; no media runtime for i965/skipped devices | Deliberate Omarchy compatibility decision: `intel-media-sdk` is unmaintained while current Omarchy installs `intel-media-driver` with `libvpl` + `vpl-gpu-rt`; keeping that stack avoids silently regressing current machines. `intel-media-sdk.ids` remains ported as provenance data but does not select packages. |
| Base `vulkan-intel`/`lib32-vulkan-intel` installed for every Intel device | conditional on `omarchy-hw-intel-vulkan-gpu`, with `lib32-vulkan-intel` only when `[multilib]` is configured | Mesa's `vulkan-intel` supports Gen7+ (Ivy Bridge and newer, including Ponte Vecchio on `xe` and excluding pre-Gen7/gma500 hardware); avoids installing unusable Vulkan and non-multilib lib32 packages. |
| AI SDK package sets | valid Arch packages, omitted from `install/omarchy-other.packages` | AI SDK profiles are opt-in through the CLI (`--ai_sdk`) and are not installed by Omarchy hardware setup or its offline ISO mirror; the large CUDA/ROCm/PyTorch/TensorFlow packages stay out of the installer mirror deliberately. |

### Engine, device and CLI adaptations

| `chwd` behavior | Omarchy port behavior | Reason |
| --- | --- | --- |
| PCI discovery via `libpci`; USB via `libusb` | cached sysfs PCI (`/sys/bus/pci/devices`) and USB (`/sys/bus/usb/devices`) discovery; names from hwdata `pci.ids`/`usb.ids` (`OMARCHY_PCI_IDS_PATH`/`OMARCHY_USB_IDS_PATH`) | Omarchy-safe detection: never reads PCI config space or resumes runtime-suspended devices, and avoids libusb. Missing/empty/non-hex sysfs IDs skip the device. USB root hubs (`1d6b`), interface entries and malformed entries are skipped; natural bus/port ordering. |
| `lspci` probes inside profile hooks | cached-sysfs helpers `omarchy-hw-pci`, `omarchy-hw-pci-id`, `omarchy-hw-pci-name`, `omarchy-hw-intel-vaapi-driver`, new `omarchy-hw-intel-vulkan-gpu` | Same no-config-space rule. `omarchy-hw-pci-name` preserves chwd's Turing `^TU` device-name check. The class glob `030x`/`03xx` maps to display class prefix `03`; IDs print in bus order where first-device semantics remain. Intel VAAPI/Vulkan generation selection is shared with `install/hardware/vulkan.sh`'s non-x86 fallback. |
| `/var/lib/chwd/ids/...` in `>...` device IDs and hook greps | `>...` paths remain chwd's text and the engine remaps `/var/lib/chwd/ids/` (or bare names) to the ported IDs directory; hooks use `$OMARCHY_PROFILE_IDS_DIR` and `grep -qw` | The port ships IDs under `install/helpers/chwd_profile_engine/ids`; `-w` stops attribution-header text matching a device ID. |
| `chwd` fixed `/etc` paths and root context | hook file writes use `${OMARCHY_PROFILE_ROOT:-}` (empty in production) and create parent directories as needed | Keeps production paths identical while letting tests use scratch roots; `mkdir -p` makes reruns safe on minimal roots. |
| `chwd` runs hooks through `/bin/sh` (bash on Arch/CachyOS) while profiles use bash syntax | engine runs hooks with `bash` when available (override `OMARCHY_PROFILE_SHELL`), falling back to `/bin/sh` | Preserves chwd behavior on Omarchy while keeping the port usable on systems whose `/bin/sh` is dash (such as the disposable Debian validation container). |
| service enables inside hooks (`systemctl enable ...`) | hooks use Omarchy's `OMARCHY_SERVICE_QUEUE_FILE` when set and fall back to the chwd `systemctl` command otherwise; handheld Steam Deck service calls are guarded on the unit existing | Hardware setup queues package/service installs and flushes them at the end of the pass; guarded Steam Deck calls tolerate the omitted CachyOS package. |
| `mkinitcpio -P`, CachyOS `sdboot-manage.conf` and GRUB edits in hooks | `omarchy-boot-rebuild` / `omarchy-boot-cmdline` when available, requesting the deferred image rebuild during image setup and falling back to `mkinitcpio -P` on non-Omarchy trees; T2 uses `omarchy-boot-cmdline set chwd-t2 ...` / `unset chwd-t2` instead of `sudo tee`/`sdboot-manage`/GRUB | Preserves Omarchy's Limine/systemd-boot boot pipeline and never bypasses it; existing `install/hardware/apple/fix-t2.sh` remains the active Omarchy T2 leaf. |
| T2 `MODULES+=(t2bce_dma t2bce_core t2bce_vhci)` and `/etc/modules-load.d/t2.conf` overwrite | `MODULES+=(t2bce_dma? t2bce_core? t2bce_vhci?)` and profile-owned `/etc/modules-load.d/chwd-t2.conf`; removal deletes only `chwd-t2.conf` | On T2 Macs keeping `linux-omarchy` alongside `linux-t2`, required T2 modules break standard-kernel rebuilds; matching `fix-t2.sh`'s `?` optional syntax keeps every preset bootable. A profile-owned module file preserves `fix-t2.sh`'s existing `t2.conf` (`hci_bcm4377`, etc.) and removal never deletes machine config. |
| fprint profile separate `vendor_ids` and `device_ids` lists | new optional `vendor_device_pairs` schema field + `fprint-pairs.ids` matching explicit vendor:product pairs | chwd's independent lists match every cross combination, so a Realtek `0bda:0129` card reader matched Synaptics' `0129` product and triggered `fprintd`/PAM setup. Pair-aware matching accepts real sensors (e.g. `06cb:0129`, `0bda:5813`) and rejects cross-vendor combinations; profiles without the field keep chwd behavior. |
| chwd NVIDIA `pre_install` writes `10-chwd-kms.conf` removing the `kms` mkinitcpio hook | the drop-in is skipped when `${OMARCHY_PROFILE_ROOT:-}/etc/mkinitcpio.conf.d/omarchy_hooks.conf` exists; the chwd drop-in is still written on non-Omarchy trees | Omarchy's `omarchy_hooks.conf` already swaps `kms` for `omarchy-kms` when `nvidia_drm` is early-loaded; chwd's removal would lose iGPU early KMS. |
| chwd `.prime` hooks enable `nvidia-powerd` and `switcheroo-control` | the Turing NvBoost modprobe drop-in and switcheroo-control handling are kept; `nvidia-powerd` service policy is owned by Omarchy's `install/hardware/nvidia.sh` gating (GSP + battery + NVDA0820 ACPI device) | Avoids enabling nvidia-powerd on unsupported Omarchy laptops while preserving chwd's Turing modprobe behavior. |
| NVIDIA hardware integration | `install/hardware/nvidia.sh` selects profiles through the engine (`plan --autoconfigure --class 03 --vendor 10de --force`), applies the selected profile with `--omit-lib32`, adds `nvidia-container-toolkit`, and writes Omarchy's `nvidia.conf` modprobe/mkinitcpio drop-ins; N1x remains owned by `hardware/n1x.sh` | Adapts packages, Secure Boot prebuilt modules and boot pipeline; 32-bit NVIDIA userspace stays with `omarchy-install-gaming-gpu-lib32` (Omarchy commit 88966e84e), and profile data still carries chwd's lib32 packages for CLI parity. Kernel variants (`linux-omarchy`, `-eevdf`, `-muqss`) map to their prebuilt module packages and installed prebuilt modules are preserved. |
| AMD hardware integration | new `install/hardware/amd/gpu.sh` applies the ported `amd` profile on x86; `install/hardware/vulkan.sh` leaves AMD Vulkan to the profile on x86 (non-x86 fallback kept); `install/hardware/amd/rocm.sh` keeps ROCm tools | Removes duplicate `vulkan-radeon` installation while preserving ROCm behavior. |
| QEMU profile display class | `class_ids = "0300 0380"` | QEMU's `virtio-gpu-pci` (used by the ARM ISO boot launcher) exposes class `0380`; matching both display classes gets QEMU/KVM virtio guests the QEMU packages and Virtio initramfs setup instead of generic fallback. |
| VM/fallback integration | new `install/hardware/vm-gpu.sh` applies only `virtualbox`/`vmware`/`qemu`/`fallback` in VMs by filtering engine autoconfigure results; new `install/hardware/gpu-fallback.sh` applies `fallback` for an unrecognized bare-metal display | Prevents a passed-through NVIDIA (or other vendor) GPU in a KVM guest from being applied twice by the VM leaf without `--omit-lib32` or the x86-only `580xx` check; those profiles stay owned by their vendor leaves. |
| Intel hardware integration | stays as `install/hardware/intel/video-acceleration.sh` using `apply --profile intel`, with the adapted profile packages/hooks above | Keeps one profile leaf while preserving Omarchy's current VAAPI driver/Vulkan/media-runtime behavior. |
| installed database at `/var/lib/chwd/local/pci` and `/var/lib/chwd/local/usb` | state root `/var/lib/omarchy/chwd-profile-engine` (`local/pci` and `local/usb`), configurable with `--state-root`/`OMARCHY_PROFILE_STATE_ROOT`; `--installed-root` alias | Configurable state for tests and a sensible Omarchy path; omitted/changed state does not touch chwd's paths. |
| strict `chwd` install semantics | `install` command and `-i` flag keep chwd's already-installed refusal and `--force` remove-then-install; Omarchy's `apply` mode re-applies idempotently and updates the installed record | Hardware setup is rerunnable/stateless while the chwd-compatible surface preserves exact semantics. `upsert_profile_to_file` replaces an existing record cleanly (without duplicate dotted tables). |
| Deferred hardware pass state | `OMARCHY_PROFILE_RECORD_JOURNAL` records pre-write profile state; failed deferred package flush rolls back records via `flush-packages.sh` | `omarchy-pkg-add` succeeds when queuing under `OMARCHY_PKG_DEFER=1`, before pacman runs. Rolling back records on failed flush means an offline-mirror missing package does not leave profiles marked installed, so retry and strict autoconfigure work. |
| raw `pacman` calls (`-Sy` on first sync, `-S`, `-Rdd`, `-Qi` check, `mesa`/`lib32-mesa` removal exclusion, `--cachedir`/`-r`/`--config`) | ported as `PacmanBackend`, used by default by chwd-compatible flags and by `--backend pacman` on subcommands; `-Qi` presence checks include the same `--cachedir`/`-r`/`--config` options as install/removal | Faithful raw pacman option behavior and target-root removal (`--pmroot /mnt`, `--pmconfig ...`) now query and remove packages under the configured root/config instead of the host; Omarchy hardware subcommands default to `omarchy-pkg-add`/`drop`/`present` so the deferred package queue keeps working. |
| Rust regex matching | Python `re.search`; malformed patterns raise an explained `EngineError` instead of panicking | Current profile patterns behave identically; Python patterns with equivalent semantics are documented. |
| blacklist schema fields (`blacklisted_class_ids`, `blacklisted_vendor_ids`, `blacklisted_device_ids`) | parsed and applied when present | Ports the documented schema fields; current chwd profiles leave them empty, so existing profile behavior is unchanged. |
| class filter `any` or one exact class ID | accepts chwd's `any`/exact ID and Omarchy's comma-separated/prefix forms (`03`, `0300,0302,0380`); optional `--vendor` filter for hardware leaves | Needed for hardware leaves to select display profiles across 0300/0302/0380 and one vendor without duplicating matching logic in shell; exact 4-digit behavior matches chwd. |
| chwd root check for install/remove | enforced unless `--allow-non-root` or test env `OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT=1` | Hardware setup runs as root; tests run non-root in disposable containers. |
| `chwd` UI/i18n (`comfy-table`, Fluent catalog) | plain text tables/details with English headings matching chwd labels; JSON output on subcommands | Omarchy does not carry chwd's Fluent catalog or comfy-table dependency; behavior and information are equivalent. |
| error handling for missing DMI files | missing product/board/chassis files return no match rather than panicking as chwd's `expect` can | Safe on VMs/containers/minimal sysfs. |

Inherited `chwd` behavior intentionally preserved (documented rather than silently "fixed"):

- chwd's base-package multilib filter runs before conditional packages, so `lib32-*` conditional packages are not stripped when multilib is off.
- NVIDIA/AMD `fallback` priority remains below vendor profiles; `nouveau` remains outside the `nvidia` conflict group as in chwd.
- Intel's chwd per-ID VAAPI/Media SDK selection and first-device selection are intentionally replaced by Omarchy's documented driver/runtime/Vulkan adaptations above rather than preserved.
- T2, handheld, network and other non-GPU profile hooks preserve chwd's structure with the platform adaptations above (T2's optional modules/profile-owned module file and fprint's vendor/product pairing are explicit fixes); Omarchy's existing dedicated hardware leaves remain in place for those categories so nothing regresses.

## Other notes

- No CachyOS repository, CachyOS-only package, `chwd` binary, or `cachyos-drm-awaiter` package is installed by this port.
- `intel-media-sdk.ids` remains in the ported GPL data set for provenance, but the Intel profile deliberately uses `libvpl` + `vpl-gpu-rt` instead of the unmaintained `intel-media-sdk` package.
- The previous rejected branches `intel-gpu-profile`, `cachyos-gpu-backend`, `profile-engine`, and `cachyos-gpu` were left untouched; this work is on `chwd-profile-engine-intel` continuing PR #24465.
- Any future profile port must keep the same GPL attribution, record its `chwd` source revision, and document its own adaptations here.
