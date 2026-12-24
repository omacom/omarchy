# Third-party notices and provenance

This work targets Omarchy `quattro` and was originally developed against Omarchy v4.6.2 (`ce72105dcd52e2708d291c824a55683700d11928`) and ported forward. Omarchy is licensed under the MIT License; the original `LICENSE` and copyright notices are preserved. New code is MIT-licensed Omarchy code unless stated otherwise.

## Clean-room statement

The Omarchy-native Intel GPU profile engine is a clean-room shell implementation written from public facts and documented behavior: package names, PCI vendor/class/device IDs, and observed public interfaces.

No CachyOS source code, PKGBUILD text, Rust or Lua code, TOML profiles, hook scripts, systemd units, configuration files, or binary packages were copied or adapted into this repository. CachyOS's `chwd` is not invoked, installed, or copied. The clean-room implementation lives in `install/helpers/gpu-profiles.sh`, `install/hardware/intel/video-acceleration.sh`, `install/hardware/vulkan.sh`, and the `--for-device` extension to `bin/omarchy-hw-intel-vaapi-driver`.

`mroboff/omarchy-on-cachyos` (MIT, commit `23e75654b170b609e0aa4a7b0ba6f30fa460cbc3`) was studied as prior art only; no code was copied. If any code from that project is ever reused, its MIT copyright and permission notice must be added here.

## CachyOS hardware facts inspected

These public sources were inspected read-only to establish facts and licensing. No files were copied into this repository. Findings are recorded for transparency and are not legal advice.

| Repository / artifact | Inspected revision | Observed license evidence | Use here |
| --- | --- | --- | --- |
| `CachyOS/chwd` | `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` | Repository LICENSE, README, and PKGBUILD: GPL-3.0(-or-later); source headers say GPL-2.0-or-later. | Public hardware ID list (`intel-media-sdk.ids`) and the Intel profile behavior consulted as numeric facts only; no code, TOML, or data files copied. Omarchy's Intel VAAPI generation table is its own public-fact implementation in `bin/omarchy-hw-intel-vaapi-driver`, not chwd's `intel-vaapi.ids`. |
| `mroboff/omarchy-on-cachyos` | `23e75654b170b609e0aa4a7b0ba6f30fa460cbc3` | MIT (Copyright (c) 2025 Mark Roboff). | Prior art study only; no code copied. |

## Provenance of public facts used

Snapshot date for the facts below: 2026-12-23.

| Fact / data | Value or source | Provenance |
| --- | --- | --- |
| Intel Media SDK media-runtime PCI device IDs | 150 IDs from `0x0a84` to `0x9bf6` (Broadwell through Ice Lake/Comet Lake-class iHD IDs) | Public CachyOS `chwd` hardware ID facts at `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` (`ids/intel-media-sdk.ids`); only numeric IDs are embedded in `install/helpers/gpu-profiles.sh` and applied only to devices whose VAAPI driver is `intel-media-driver`. No file text is copied. |
| Intel GPU profile packages and behavior | `mesa`, `vulkan-intel`, `gst-plugin-va`, `linux-firmware-intel`, `intel-media-driver`, `libva-intel-driver`, `libvpl`, `vpl-gpu-rt`, `intel-media-sdk`, `opencl-mesa`; VAAPI/media selection by Intel generation/id, Rusticl `RUSTICL_ENABLE=iris` with the NVIDIA/AMD display and iHD guards | Public Arch Linux official package names, dependencies, and package descriptions; public Intel media-driver/Media SDK/oneVPL platform support and Linux i915/i965/iHD/Vulkan support facts; CachyOS `chwd` Intel profile behavior consulted at `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` as facts only. Omarchy deviations: `libva-intel-driver` replaces the CachyOS-only `libva-intel-driver-irql`, `cachyos-drm-awaiter` is omitted, and `lib32-*` drivers stay out of the base hardware profile per Omarchy's x86_64/multilib convention (documented in `docs/intel-gpu.md`). |
| Omarchy baseline | Omarchy `quattro` and originally v4.6.2 (`ce72105dcd52e2708d291c824a55683700d11928`) | `omacom/omarchy` (MIT); baseline package names and behavior are preserved. |
| Intel GPU profile documentation | `docs/intel-gpu.md` | User and administrator documentation for the Intel GPU profile engine. |

## Changes to this notice

Any new third-party artifact, vendored key, copied code, or changed license finding requires an update to this `NOTICE.md` and legal review before merge.
