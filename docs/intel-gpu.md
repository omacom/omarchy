# Intel GPU hardware profile

Omarchy's stock Intel GPU hardware setup now runs through a clean-room, Omarchy-native profile engine in `install/helpers/gpu-profiles.sh`, applied by the existing hardware leaf `install/hardware/intel/video-acceleration.sh`. It ports the Intel profile behavior from CachyOS `chwd` as public facts without copying CachyOS code, TOML, or package data. It uses only Arch official packages, is independent of any GPU backend switch, and does nothing on machines without an Intel display device. AMD can join the same engine later by adding an `amd` vendor branch without changing the Intel profile or the hardware pipeline.

See [`NOTICE.md`](../NOTICE.md) for provenance and license findings.

## Detection

Display devices are detected from the cached sysfs PCI files (`vendor`, `class`, `device`) under `${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}`. The profile matches Intel display controllers (`vendor` `0x8086`, class `0x03*`), never invokes `lspci`, and never touches PCI config space, so runtime-suspended GPUs stay suspended. Missing, empty, or non-hex device files are skipped. The `OMARCHY_PCI_DEVICES_PATH` override is the test seam.

NVIDIA (`vendor` `0x10de`, class `0x03*`) and AMD (`vendor` `0x1002`, class `0x03*`) display devices are only used for the Intel OpenCL/Rusticl guard described below. The leaf never changes NVIDIA or AMD packages or configuration.

The VAAPI generation table stays in `bin/omarchy-hw-intel-vaapi-driver`; the profile engine extends that command with `--for-device <pci-device-id>` and calls it per detected device, so the table has one owner. Multi-GPU machines unions the selections: a Haswell iGPU plus an Arc GPU installs both VAAPI drivers, while an Arrow Lake iGPU plus an Arc GPU installs iHD once.

## Package plan

Every package comes from Arch's official repositories. No CachyOS repository, CachyOS-only package, `libva-intel-driver-irql`, or `cachyos-drm-awaiter` is added or installed. Packages are queued through `omarchy-pkg-add`, the same path every hardware leaf uses.

| Intel display device | VAAPI driver | Media runtime | Vulkan |
| --- | --- | --- | --- |
| Pre-GM45 chipset graphics (945, 965, Pineview, Poulsbo, Atom E6xx) | none | none | none |
| GM45–Haswell, CherryView/Braswell | `libva-intel-driver` (i965) | none | `vulkan-intel` for Gen7+ (Ivy Bridge/Haswell); pre-Gen7 skips it |
| Broadwell through the Media SDK ID set (Broadwell, Skylake, Apollo/Broxton, Kaby/Coffee/Comet/Ice Lake-class IDs) | `intel-media-driver` (iHD) | `intel-media-sdk` | `vulkan-intel` |
| Newer iHD IDs outside the Media SDK set (Tiger Lake, Alder/Raptor Lake, Meteor/Arrow/Lunar Lake, Panther/Wildcat Lake, Arc/Battlemage) | `intel-media-driver` (iHD) | `libvpl` + `vpl-gpu-rt` | `vulkan-intel` |

The full Intel profile also ensures `mesa`, `gst-plugin-va` (when a VAAPI driver is selected), and `linux-firmware-intel`. Pre-GM45 graphics still get `mesa` and `linux-firmware-intel` but skip VAAPI, media runtime, `gst-plugin-va`, and Vulkan because no Intel driver package supports them. The Media SDK ID set is applied only to devices whose selected VAAPI driver is iHD, so CherryView/Braswell (i965 only) never pulls an iHD-only media runtime.

For example, a machine with an Arc A380 and no NVIDIA display device plans:

```text
mesa vulkan-intel gst-plugin-va linux-firmware-intel intel-media-driver libvpl vpl-gpu-rt opencl-mesa
```

Vulkan edge cases match the previous `install/hardware/vulkan.sh` detector: `vulkan-intel` starts at Gen7 (hasvk/anv), pre-Gen7 IDs are skipped, and gma500-bound Cedarview is excluded while Ponte Vecchio (`0x0be1`, bound to `xe`) still gets `vulkan-intel`. On x86 `install/hardware/vulkan.sh` leaves Intel Vulkan to this profile so the Intel package plan is not duplicated across two leaves. `hardware/intel/*` leaves are skipped on non-x86 platforms (`install/helpers/logging.sh`), so on aarch64 `vulkan.sh` keeps the same Intel Vulkan detection and installs `vulkan-intel` for a discrete Intel display device.

## OpenCL and Rusticl

When an Intel display device is present and no NVIDIA display device is present, the profile adds `opencl-mesa` to the package plan. It writes the Omarchy-managed environment file `/etc/environment.d/30-omarchy-intel-opencl.conf` only when at least one selected Intel device uses the iHD driver (`intel-media-driver`) and no AMD display device is present:

```ini
# Managed by Omarchy Intel GPU profile. Do not edit.
# RUSTICL_ENABLE forces Mesa Rusticl to use the Iris OpenCL driver.
RUSTICL_ENABLE=iris
```

The write is idempotent: an existing managed file with identical content is left untouched, an edited or drifted file is replaced with the canonical content, and the file is created mode `0644`. On Intel+AMD hybrid machines the profile still plans `opencl-mesa`, but does not write `RUSTICL_ENABLE=iris`, because forcing Iris would override Mesa's global Rusticl driver selection without enabling `radeonsi`; removing any stale managed file lets Mesa choose both drivers. Pre-Broadwell Intel hardware (i965 and pre-GM45, where Mesa uses crocus/i915 rather than Iris) also does not get the forced Iris environment file, though it still plans `opencl-mesa`. When an NVIDIA display device is present, the profile skips `opencl-mesa` and removes the managed file if it exists, matching CachyOS's NVIDIA guard and leaving NVIDIA's OpenCL path in charge. When no Intel GPU is present, the profile also removes any stale managed file and queues no packages.

Ownership and removal are deliberately narrow: the profile owns only `/etc/environment.d/30-omarchy-intel-opencl.conf` and never touches CachyOS's `/etc/environment.d/30-opencl.conf` or `/etc/profile.d/opencl.sh`. Removing the managed file disables the forced Rusticl setting; packages such as `opencl-mesa` are normal packages and are not removed automatically when hardware changes (`omarchy-pkg-drop opencl-mesa` removes it if no longer wanted).

## 32-bit deviation from chwd

The CachyOS Intel profile installs `lib32-mesa`, `lib32-vulkan-intel`, and `lib32-opencl-mesa` when multilib is available. Omarchy deliberately keeps 32-bit GPU drivers out of the base and hardware install: multilib is x86_64-only, the ISO offline mirror should not carry unused 32-bit graphics stacks, and 32-bit drivers are installed on demand by `omarchy-install-gaming-gpu-lib32` (which already adds `lib32-vulkan-intel` for Intel). The Intel profile therefore installs no `lib32-*` packages. Users who need 32-bit OpenCL can install `lib32-opencl-mesa` explicitly; the base OpenCL plan stays `opencl-mesa` only.

## Integration and rollback

- `install/helpers/gpu-profiles.sh`: vendor-generic profile engine; `omarchy_gpu_profile_plan <vendor>` prints the detection/package/config plan and `omarchy_gpu_profile_apply <vendor>` installs it.
- `install/hardware/intel/video-acceleration.sh`: applies the `intel` profile and is still the leaf wired into `install/hardware/all.sh`.
- `bin/omarchy-hw-intel-vaapi-driver`: keeps the no-argument VAAPI package output and adds `--for-device <id>`.
- `install/hardware/vulkan.sh`: leaves Intel Vulkan to the profile on x86 and keeps the Intel fallback on non-x86, where `hardware/intel/*` leaves are skipped.
- `install/omarchy-other.packages`: carries the profile's optional packages for the ISO offline mirror.

There is no marker, state directory, initramfs change, module option, or bootloader change. Rollback consists of removing packages with `omarchy-pkg-drop` if desired and removing the managed environment file; rerunning the hardware leaf is idempotent and safe. Automated tests cover detection and the package plan, including the Media SDK device-ID set from fixtures; live booted-Omarchy validation remains pending.
