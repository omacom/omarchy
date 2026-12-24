# Third-party notices and GPL port statement

This repository is Omarchy, licensed under the MIT License (see [`LICENSE`](LICENSE)). It now also contains a **port of GPL-licensed code and profile data from CachyOS `chwd`**. This is not a clean-room MIT-only implementation.

The ported files are distributed under the GNU General Public License version 3 only (`GPL-3.0-only`), and the full license text is in [`LICENSE-GPL-3.0`](LICENSE-GPL-3.0). Original Omarchy files that were not derived from `chwd` remain under the MIT License. Because the repository now combines MIT and GPL-3.0-only files, redistributing the combined work requires complying with the GPL-3.0 obligations for the GPL-covered portions; downstream packagers and mirrors should review those obligations before distributing a combined tree or binary package. This notice is provenance and compliance information, not legal advice.

## Source material

| Repository | Recorded revision | License evidence | Use here |
| --- | --- | --- | --- |
| `CachyOS/chwd` | `5ef1c2a6f11b5055dac84dab40a71de91e8c1c86` (2026-12-15, `profiles: Limit intel-lpmd to portable chassis (#303)`) | Repository `LICENSE` is GPL-3.0; `Cargo.toml` declares `GPL-3.0-only`; Rust source headers declare GPL-2.0-or-later; `scripts/chwd` header declares GPL-2.0-or-later. | Ported and adapted the profile schema/parser (`src/profile.rs`), device model (`src/device.rs`), profile database/matching/conflict resolution (`src/data.rs`), hardware metadata helpers (`src/hwd_misc.rs`), transaction/hook helper (`scripts/chwd`), CLI behavior (`src/main.rs`, `src/args.rs`), and the `profiles/pci/graphic_drivers/profiles.toml` Intel profile plus `ids/intel-vaapi.ids` and `ids/intel-media-sdk.ids`. |

The original `chwd` copyright notices are preserved in the ported files. The port also carries `Copyright (C) 2026 Chronara Group` for the Omarchy adaptation.

## GPL-covered files in this branch

- `install/helpers/chwd_profile_engine/` (all Python modules, `profiles/pci/graphic_drivers/profiles.toml`, `ids/intel-vaapi.ids`, `ids/intel-media-sdk.ids`)
- `LICENSE-GPL-3.0` (verbatim copy of the `CachyOS/chwd` `LICENSE`)

Files changed in Omarchy that only invoke the engine (`install/hardware/intel/video-acceleration.sh`, `install/hardware/vulkan.sh`, `install/omarchy-other.packages`, `bin/omarchy-hw-pci-id`, tests and docs) are not copied from `chwd`; they remain Omarchy code under the MIT License. See [`docs/chwd-profile-engine.md`](docs/chwd-profile-engine.md) and `/Volumes/Chronara-Storage/omarchyMaintainer/DESIGN-PORT.md` for the detailed component mapping.

## Why this is a port and not a clean-room copy

The earlier closed PRs #24453 and #24460 used a clean-room Bash helper (`install/helpers/gpu-profiles.sh`) and a separate CachyOS NVIDIA backend. This branch starts fresh from `omacom/omarchy` `quattro` and does not reuse those files or their approach. It ports the actual `chwd` profile engine architecture to a profile-driven Python engine and ports the `chwd` Intel profile and ID files, with the adaptations listed below.

## Adaptations to the ported Intel profile

These are the only changes made to the ported Intel profile behavior; every deviation is explicit here and in the file headers.

| `chwd` behavior | Omarchy port behavior | Reason |
| --- | --- | --- |
| `packages` includes `cachyos-drm-awaiter` | `cachyos-drm-awaiter` omitted from the package list | CachyOS-only package with no Arch or Omarchy repository equivalent. Documented rather than installing an unresolvable package or quietly pretending it was ported. |
| Conditional package `libva-intel-driver-irql` | Conditional package `libva-intel-driver` | Arch's `libva-intel-driver` is the equivalent package; the CachyOS `-irql` variant is not in Arch or Omarchy repositories. |
| `lspci -d "10de:*:030x"` and `lspci -d "8086:*:03xx" -n` inside profile hooks | `omarchy-hw-pci --class 03 10de:*` and `omarchy-hw-pci-id 8086 03` | Omarchy reads cached sysfs PCI ID files instead of `lspci`, which reads PCI config space and can resume runtime-suspended GPUs. The class glob `030x`/`03xx` maps to the display class prefix `03`; device IDs print in bus order so `| head -n1` keeps `chwd`'s first-device selection. |
| `grep -q "$device_id" /var/lib/chwd/ids/intel-*.ids` | `grep -qw "$device_id" "$OMARCHY_PROFILE_IDS_DIR/intel-*.ids"` | The port keeps the ID files under the engine's installed layout and lets the engine export `OMARCHY_PROFILE_IDS_DIR`; `-w` prevents the attribution header text from matching a device ID. |
| Hooks write `/etc/profile.d/opencl.sh` and `/etc/environment.d/30-opencl.conf` | Same paths with a `${OMARCHY_PROFILE_ROOT:-}` prefix | Production behavior is unchanged when `OMARCHY_PROFILE_ROOT` is unset. The prefix is a test seam so hardware-setup tests can exercise hooks without touching the host `/etc`. |
| Device discovery uses `libpci` config-space scanning | Cached sysfs ID files under `$OMARCHY_PCI_DEVICES_PATH` (default `/sys/bus/pci/devices`), names from hwdata `pci.ids` | Omarchy-safe detection. Missing, empty, or non-hex sysfs ID files skip the device instead of guessing. Profile matching semantics (class/vendor/device IDs, blacklists, patterns, priority, conflict groups) are preserved. |
| `chwd` invokes the Lua helper's `pacman` calls (`-Sy` on sync, `-Rdd` on remove) | Install/remove call Omarchy's `omarchy-pkg-add`, `omarchy-pkg-drop`, and `omarchy-pkg-present` helpers; no `-Sy` sync is run | Keeps hardware setup's deferred package queue and Omarchy's package-helper conventions. Hook order, conditional-package concatenation, multilib filtering order, `mesa`/`lib32-mesa` removal exclusion, and the install-failure `pre_remove` hook are ported from `scripts/chwd`. Package database sync and `omarchy-pkg-drop`'s `-Rns` removal are Omarchy's helper behavior rather than `chwd`'s raw pacman arguments. |
| `chwd` multiprofile sources at `/var/lib/chwd/db/pci/` and installed state at `/var/lib/chwd/local/pci/` | Portable database lives under `install/helpers/chwd_profile_engine/profiles/pci/`; an optional `--installed-root` can load a `chwd`-style installed tree but Omarchy's hardware leaf does not persist one | `install/**` is installed into `/usr/share/omarchy/install/` by the existing Omarchy package layout. Omarchy hardware setup is idempotent and stateless. |

Inherited `chwd` behavior that was kept rather than silently changed:

- `chwd`'s Intel ID lists omit pre-GM45 chipset IDs, so those devices follow the profile's `else` branch to `intel-media-driver`/`vpl-gpu-rt`; the port keeps that behavior.
- `chwd`'s Intel conditional hook selects its VAAPI/media branch from the first matching Intel display device (bus order `head -n1`); the port keeps that behavior.
- `chwd` applies its multilib `lib32-*` filter to the profile's base `packages` before appending `conditional_packages`, so a conditional `lib32-*` package is not stripped when multilib is off; the port keeps that ordering for fidelity.

These inherited edge cases are candidates for follow-up profile/engine changes, but they are not hidden or silently rewritten here.

## Other notes

- No CachyOS repository, CachyOS-only package, `chwd` binary, or `cachyos-drm-awaiter` package is installed by this port.
- The previous rejected branches `intel-gpu-profile`, `cachyos-gpu-backend`, `profile-engine`, and `cachyos-gpu` were left untouched; this work is on a fresh branch from `upstream/quattro`.
- Any future NVIDIA or AMD profile port must keep the same GPL attribution, record its `chwd` source revision, and document its own adaptations here.
