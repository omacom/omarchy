# Patched Windows VM GPU Container Image

This directory builds the x86_64 container image used by `omarchy-windows-vm` when experimental hardware GPU acceleration is enabled (`ghcr.io/omacom/omarchy-windows-vm:<VERSION>`). It overlays a patched Helios QEMU `11.1.1` `qemu-system-x86_64` binary with `vmvga` (`vgpu=11` -> DXVK -> Vulkan) onto the pinned `dockurr/windows:6.06` base image.

## Why a patched QEMU binary is needed today

Stock `dockurr/windows:6.06` already ships DXVK-native and `vmvga` setup in `/run/display.sh`, and its `qemus/qemu-windows` binary embeds upstream `qemus/qemu-vmvga`. However, on Mesa RADV (AMD) and under WDDM 2.0, unpatched `qemu-vmvga` hits three gaps:

- Missing WDDM 2.0 capability/HP-queue negotiation (`VMVGA_CAP2_EXTRA`, `VMVGA_HP_QUEUE`, `VMVGA_GUESTINFO`), capping the guest at WDDM 1.1 / D3D9Ex.
- Six D3D11-mandatory texture formats absent from Mesa RADV (`R8G8_B8G8_UNORM`, `G8R8_G8B8_UNORM`, `R32G32B32_{TYPELESS,FLOAT,UINT,SINT}`), capping Direct3D at Feature Level `9_3` (4096 px max surface, no Shader Model 5.0).
- Command-buffer, query, video, and blitter edge cases under WDDM 2.0 (`DX_CLEAR_RENDERTARGET_VIEW_REGION`, `DX_CLEAR_UA_VIEW_REGION`, empty-box `PredCopyRegion`, timestamp query polling in headless/RDP sessions, configurable `VMVGA_GBMEM_MB`, alpha preservation in `PRESENTBLT` for transparent DWM/Direct2D overlays, and `DX_VIDEO_PROCESSOR_BLT` with planar `NV12` MOB updates for D3D11 video processing / Media Foundation webcams).

The long-term goal is upstreaming these fixes into `qemus/qemu-vmvga` and `dockurr/windows`, after which this container build can be retired and `omarchy-windows-vm` can point directly at stock `dockurr/windows`.

## Pinned upstream sources and patches

All upstream inputs are pinned by commit SHA or image digest in `Dockerfile`:

- Base image: `dockurr/windows:6.06` (`sha256:16fd7c39a3e48bb946d29c59dc6015942e5b900a1fa5d7e5552053bfc48ee2ea`)
- QEMU: `winboat-org/qemu-helios` (`6577af923eac07522b4a6879854f1469c48c5801`, `helios-11.1.1`) + `qemus/qemu-windows` (`21b0444a253624cf087d809e90f1c2caba392cc4`, `v11.2.23`)
- Virglrenderer: `virgl/virglrenderer` (`7fcfce49616974dc7050fdbfb5bb915f4448d270`, matching `qemus/qemu-render` `v1.2.0`)
- SVGA3D device: `qemus/qemu-vmvga` (`d5bb723f0f152440daf4e9dbc8c7568f6d40be4c`)
- Vendored upstream SVGA patches (`patches/svga-vgpu/`): 15 vetted patches (`0001`, `0002`, `0004`–`0007`, `0009`–`0017`) from `BirchWoodGod/svga-vgpu` (`a44d220cb476b6f6bec2d7526a7eb949b91cd88c`, MIT-licensed; see `patches/svga-vgpu/LICENSE-MIT-svga-vgpu`)
- Local WDDM 2.0 / D3D11 / RADV patches (`patches/local/`): `0017b`–`0025`

## Building locally

```bash
version=$(tr -d '[:space:]' < containers/windows-vm/VERSION)
DOCKER_BUILDKIT=1 docker build \
  --build-arg IMAGE_VERSION="$version" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t "ghcr.io/omacom/omarchy-windows-vm:$version" \
  containers/windows-vm
```

To build the matching GPL-2.0-or-later corresponding source archive image:

```bash
DOCKER_BUILDKIT=1 docker build \
  --target source-archive \
  --build-arg IMAGE_VERSION="$version" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t "ghcr.io/omacom/omarchy-windows-vm:${version}-source" \
  containers/windows-vm
```

## Licensing

The Omarchy repository, `Dockerfile`, and build scripts are MIT-licensed. The patches under `patches/` modify QEMU source files licensed under `GPL-2.0-or-later` (see `COPYING`), and the published container image distributes a modified QEMU binary alongside upstream components from `dockurr/windows` (including QEMU, Samba, virglrenderer, and DXVK) under their respective licenses. Every published image tag `<VERSION>` has a companion `<VERSION>-source` image in the same GHCR package carrying `/omarchy-windows-vm-source.tar.xz` with the complete corresponding patched QEMU (all patches already applied, with the individual patch files also included under `patches/` and `qemu-windows-patches/`) and virglrenderer source trees plus build metadata. Once a release tag is published, `GPU_IMAGE` in `bin/omarchy-windows-vm` can be pinned to `<VERSION>@sha256:<digest>` for immutable verification.
