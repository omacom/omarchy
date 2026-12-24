# Third-party notices and provenance

This work targets Omarchy `quattro` and was originally developed against Omarchy v4.6.2 (`ce72105dcd52e2708d291c824a55683700d11928`) and ported forward. Omarchy is licensed under the MIT License; the original `LICENSE` and copyright notices are preserved. New code is MIT-licensed Omarchy code unless stated otherwise.

## Clean-room statement

The opt-in CachyOS GPU backend is a clean-room shell implementation written from public facts and documented behavior: package and repository names, signing-key fingerprints and checksums, public mirror URLs, PCI vendor/class/device IDs, CPU feature and family/model facts, and the observed Omarchy and CachyOS public interfaces.

No CachyOS source code, PKGBUILD text, Rust or Lua code, TOML profiles, hook scripts, systemd units, configuration files, or binary packages were copied or adapted into this repository. CachyOS's `chwd`, `cachyos-drm-awaiter`, `cachyos-hooks`, `cachyos-settings`, `cachyos-branding`, CachyOS `pacman`, and other CachyOS integration packages are not invoked, installed, or copied. The clean-room implementation lives in `install/helpers/gpu-backend.sh`, `install/hardware/nvidia/cachyos.sh`, `bin/omarchy-gpu-backend`, and the opt-in integrations in `bin/omarchy-apply-pacman`, `bin/omarchy-refresh-pacman`, and `bin/omarchy-update-keyring`.

`mroboff/omarchy-on-cachyos` (MIT, commit `23e75654b170b609e0aa4a7b0ba6f30fa460cbc3`) was studied as prior art only; no code was copied. If any code from that project is ever reused, its MIT copyright and permission notice must be added here.

## CachyOS repositories inspected (facts and license findings)

These public repositories were inspected read-only to establish facts and licensing. No files were copied into this repository. Findings are recorded for transparency and are not legal advice.

| Repository / artifact | Inspected revision | Observed license evidence | Use here |
| --- | --- | --- | --- |
| `CachyOS/CachyOS-PKGBUILDS` | `a4b99d76fd7de191c4fff078cec393512a6f2775` | No top-level LICENSE file; GitHub API license `null`. Per-package metadata describes built artifacts (`custom`, `GPL-3.0-or-later`, `GPL-1.0-only`, etc.), not repository script rights. | Public package/mirrorlist/keyring facts only; no scripts or PKGBUILDs copied. |
| `CachyOS/chwd` | `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` | Repository LICENSE, README, and PKGBUILD: GPL-3.0(-or-later); source headers say GPL-2.0-or-later. | Public hardware ID list (`nvidia-580.ids`) and the NVIDIA profile split consulted as numeric facts only; no code, TOML, or data files copied. |
| `CachyOS/linux-cachyos` | `22b77e2059d460eaeb9759f32b612a5ba2efc8cd` | Repository LICENSE.md and GitHub API: GPL-3.0; kernel PKGBUILD `license=('GPL-2.0-only')`. `CachyOS/kernel-patches` has no detected license. | Kernel package names and public lockstep facts only; no PKGBUILD, config, or patches copied. |
| `CachyOS/CachyOS-Settings` | `323f895aa3896bc9f073865df855e6cf05affe37` | Repository LICENSE.md and GitHub API: GPL-3.0; PKGBUILD/package metadata: GPL-1.0-only. | Not used, installed, copied, or modified. |
| `CachyOS/cachyos-hooks` | `fd76d46dd01ba7512dc6ccfc3ebfabbbefa9a881` | No LICENSE file in the repository; GitHub API `null`; PKGBUILD claims GPL-3.0-or-later. | Not used, installed, copied, or modified. |
| `mroboff/omarchy-on-cachyos` | `23e75654b170b609e0aa4a7b0ba6f30fa460cbc3` | MIT (Copyright (c) 2025 Mark Roboff). | Prior art study only; no code copied. |

Runtime packages fetched by the user from CachyOS repositories are not redistributed by this project. They remain under their own licenses: CachyOS kernel and modules are GPL-2.0-only (open modules `MIT AND GPL-2.0-only`), the legacy 580xx driver is NVIDIA proprietary (`custom`), NVIDIA userspace packages use `LicenseRef-NVIDIA-Driver-License-Agreement` or `custom`, and CachyOS keyring/mirrorlist packages declare GPL-3.0-or-later in their packaging metadata. CachyOS package names are used nominatively to identify the repositories and backend; no CachyOS branding is applied to Omarchy.

## Provenance of public facts used

Snapshot date for the facts below: 2026-12-23.

| Fact / data | Value or source | Provenance |
| --- | --- | --- |
| CachyOS signing key identity | Key ID `F3B607488DB35A47`, primary fingerprint `882DCFE48E2051D48E2562ABF3B607488DB35A47` | Public `cachyos-keyring` facts inspected at `CachyOS/CachyOS-PKGBUILDS@a4b99d76fd7de191c4fff078cec393512a6f2775`. |
| Pinned CachyOS public key bootstrap | `https://raw.githubusercontent.com/CachyOS/CachyOS-PKGBUILDS/a4b99d76fd7de191c4fff078cec393512a6f2775/cachyos-keyring/cachyos.gpg`; SHA-512 `1933bb08294113c95ce05e608b5f1c8643e8f9afffc97e8bf479626440e31d451f54a5e92bbac6a20a991fa874eec47b36b2722b6529d87afb384bd2c32a5f30` | The SHA-512 matches the `sha512sums` entry for `cachyos.gpg` in the inspected `cachyos-keyring/PKGBUILD` at the pinned commit and was re-computed from the fetched public key file. The fingerprint was checked from the public key. The key file is not vendored; it is fetched over HTTPS and verified at opt-in bootstrap. |
| CachyOS global repository servers | `https://cdn77.cachyos.org/repo/$arch/$repo`, `https://download.cachyos.org/repo/$arch/$repo`; tier paths use `$arch_v3` and `$arch_v4` | Public `cachyos-mirrorlist` 27-1 facts in `CachyOS/CachyOS-PKGBUILDS@a4b99d76fd7de191c4fff078cec393512a6f2775`. |
| CachyOS repository names and ordering | `cachyos`, `cachyos-v3`, `cachyos-v4`, `cachyos-znver4`; kernel `linux-cachyos`; modules `linux-cachyos-nvidia-open`, `linux-cachyos-nvidia-580xx`; keyring `cachyos-keyring`; mirrorlists `cachyos-mirrorlist`, `cachyos-v3-mirrorlist`, `cachyos-v4-mirrorlist` | Public CachyOS package metadata and repository snapshots; exact versions are resolved dynamically at runtime, never hardcoded. |
| 580xx NVIDIA PCI device IDs | 162 IDs from `0x1340` to `0x1df6` | Public CachyOS `chwd` hardware ID facts at `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86`; only numeric IDs are embedded in `install/helpers/gpu-backend.sh`. Omarchy's `0x1e00` Turing boundary and existing stock detectors are unchanged. |
| CPU tier rules | x86-64 baseline, x86-64-v3 and x86-64-v4 feature sets; AMD Zen 4/5 family/model ranges | Public x86-64 microarchitecture levels and `/proc/cpuinfo` flag names; AMD family/model ranges cross-checked against public CPUID family/model facts. Live validation on supported hardware remains pending. |
| Omarchy baseline and fallback | Omarchy `quattro` and originally v4.6.2 (`ce72105dcd52e2708d291c824a55683700d11928`); `linux-omarchy`, `linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `nvidia-utils`, `nvidia-580xx-utils` | `omacom/omarchy` and `omacom/omarchy-pkgs` (MIT); baseline package names and behavior are preserved. |
| Omarchy GPU backend documentation | `docs/cachyos-gpu.md` | User and administrator documentation for the opt-in CachyOS GPU backend. |

## Third-party runtime boundary

This repository does not host, mirror, bundle, or redistribute CachyOS packages, NVIDIA drivers, kernel modules, or signing keys. When a user explicitly enables `OMARCHY_GPU_BACKEND=cachyos`, the backend configures CachyOS repositories at the bottom of pacman's repository order and lets pacman fetch signed packages from CachyOS's own infrastructure. The user is responsible for reviewing and complying with the licenses and terms of those packages.

## Changes to this notice

Any new third-party artifact, vendored key, copied code, or changed license finding requires an update to this `NOTICE.md` and legal review before merge. If `CachyOS-PKGBUILDS` licensing is clarified or permission is obtained, record that here before reusing any of its files.
