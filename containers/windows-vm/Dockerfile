# syntax=docker/dockerfile:1

ARG DOCKUR_BASE="dockurr/windows:6.06@sha256:16fd7c39a3e48bb946d29c59dc6015942e5b900a1fa5d7e5552053bfc48ee2ea"
ARG QEMU_BUILDER_BASE="registry.gitlab.com/qemu-project/qemu/qemu/debian:latest@sha256:d43dc085020eef4b836b7b5824e458f88851148f4b70fa838c4852d807f9c2f8"

FROM ${QEMU_BUILDER_BASE} AS base-deps

ARG DEBIAN_FRONTEND="noninteractive"
# Pinned upstream commit SHAs (no movable branches or tags).
ARG VIRGL_REF="7fcfce49616974dc7050fdbfb5bb915f4448d270"
ARG QEMU_HELIOS_REF="6577af923eac07522b4a6879854f1469c48c5801"

RUN <<'EOF_BUILD_DEPS'
  set -eu
  apt-get update
  apt-get install --no-install-recommends -y \
    ccache \
    dpkg-dev \
    libvulkan-dev \
    python3-mako \
    python3-yaml \
    xz-utils
  rm -rf /var/lib/apt/lists/*
EOF_BUILD_DEPS

WORKDIR /src

RUN <<'EOF_VIRGL'
  set -eu
  git init /src/virglrenderer
  git -C /src/virglrenderer remote add origin https://gitlab.freedesktop.org/virgl/virglrenderer.git
  git -C /src/virglrenderer fetch --depth=1 origin "${VIRGL_REF}"
  git -C /src/virglrenderer checkout --detach FETCH_HEAD

  multiarch="$(dpkg-architecture -qDEB_HOST_MULTIARCH)"
  meson setup /build-virgl /src/virglrenderer \
    --buildtype=release \
    --prefix=/usr/local \
    --libdir="lib/${multiarch}" \
    -Dplatforms=egl \
    -Dvenus=true \
    -Drender-server-worker=thread \
    -Dunstable-apis=true \
    -Dtests=false \
    -Dvideo=false
  meson compile -C /build-virgl
  meson install -C /build-virgl
  ldconfig
EOF_VIRGL

RUN <<'EOF_QEMU_SRC'
  set -eu
  git init /src/qemu
  git -C /src/qemu remote add origin https://github.com/winboat-org/qemu-helios.git
  git -C /src/qemu fetch --depth=1 origin "${QEMU_HELIOS_REF}"
  git -C /src/qemu checkout --detach FETCH_HEAD
  if git -C /src/qemu config --file .gitmodules --get submodule.third_party/Vulkan-Headers.path >/dev/null 2>&1; then
    git -C /src/qemu submodule update --init --depth=1 third_party/Vulkan-Headers \
      || git -C /src/qemu submodule update --init third_party/Vulkan-Headers
  fi
  meson subprojects download --sourcedir /src/qemu \
    keycodemapdb \
    berkeley-softfloat-3 \
    berkeley-testfloat-3
EOF_QEMU_SRC

FROM base-deps AS builder

# Pinned upstream commits verified with this patch stack.
ARG QEMU_WINDOWS_REF="21b0444a253624cf087d809e90f1c2caba392cc4"
ARG QEMU_VMVGA_REF="d5bb723f0f152440daf4e9dbc8c7568f6d40be4c"

COPY Dockerfile VERSION COPYING README.md /tmp/build-meta/
COPY patches /tmp/patches

RUN <<'EOF_FETCH_UPSTREAM'
  set -eu
  fetch_pinned() {
    local dest="$1" url="$2" ref="$3"
    git init "$dest"
    git -C "$dest" remote add origin "$url"
    git -C "$dest" fetch --depth=1 origin "$ref"
    git -C "$dest" checkout --detach FETCH_HEAD
  }
  fetch_pinned /src/qemu-windows https://github.com/qemus/qemu-windows.git "${QEMU_WINDOWS_REF}"
  fetch_pinned /src/qemu-vmvga   https://github.com/qemus/qemu-vmvga.git   "${QEMU_VMVGA_REF}"
EOF_FETCH_UPSTREAM

RUN <<'EOF_PATCH'
  set -eu
  export LC_ALL=C

  # Apply vetted BirchWoodGod/svga-vgpu patches (vendored from commit a44d220c).
  # 0003 and 0008 are intentionally excluded (non-applicable / superseded).
  for patch in \
    /tmp/patches/svga-vgpu/0001-ati1-ati2-compressed-textures.patch \
    /tmp/patches/svga-vgpu/0002-ati1-ati2-lock-pitch.patch \
    /tmp/patches/svga-vgpu/0004-instanced-stream-order.patch \
    /tmp/patches/svga-vgpu/0005-compressed-volume-dma-slice-pitch.patch \
    /tmp/patches/svga-vgpu/0006-full-overwrite-dma-skips-readback.patch \
    /tmp/patches/svga-vgpu/0007-srgb-write-enable.patch \
    /tmp/patches/svga-vgpu/0009-shader-memory-budget.patch \
    /tmp/patches/svga-vgpu/0010-fast-shadow-clears.patch \
    /tmp/patches/svga-vgpu/0011-console-surface-use-after-free.patch \
    /tmp/patches/svga-vgpu/0012-vmport-host-guestinfo.patch \
    /tmp/patches/svga-vgpu/0013-experimental-cap2-extra.patch \
    /tmp/patches/svga-vgpu/0014-devcap-override.patch \
    /tmp/patches/svga-vgpu/0015-devcap-override-usage-warning.patch \
    /tmp/patches/svga-vgpu/0016-clear-float-render-targets.patch \
    /tmp/patches/svga-vgpu/0017-hp-command-queue.patch; do
    echo "Applying svga-vgpu $(basename "$patch")..."
    git -C /src/qemu-vmvga apply --recount "$patch"
  done

  # Apply local WDDM 2.0 / D3D11 FL 11_0 / truthful RADV format emulation patches.
  for patch in \
    /tmp/patches/local/0017b-fix-clear-loop-vars.patch \
    /tmp/patches/local/0018-gbmem-mb-env.patch \
    /tmp/patches/local/0019-cb-error-video-log.patch \
    /tmp/patches/local/0020-fix-timestamp-query-poll.patch \
    /tmp/patches/local/0021-dx-clear-view-region.patch \
    /tmp/patches/local/0021b-fix-pred-copy-empty-box.patch \
    /tmp/patches/local/0022-emulate-radv-formats.patch \
    /tmp/patches/local/0023-presentblt-preserve-alpha.patch \
    /tmp/patches/local/0024-dx-video-processor-blt.patch \
    /tmp/patches/local/0025-rate-limit-stream-freq-log.patch; do
    echo "Applying local $(basename "$patch")..."
    git -C /src/qemu-vmvga apply --recount "$patch"
  done

  # Overlay patched qemu-vmvga hw/ onto Helios QEMU 11.1.1.
  cp -a /src/qemu-vmvga/hw/. /src/qemu/hw/

  # Apply upstream qemu-windows patches.
  for patch in /src/qemu-windows/patches/*.patch; do
    echo "Applying qemu-windows $(basename "$patch")..."
    git -C /src/qemu apply --recount --check "$patch"
    git -C /src/qemu apply --recount "$patch"
  done

  git -C /src/qemu diff --check
EOF_PATCH

RUN <<'EOF_SOURCE_ARCHIVE'
  set -eu
  mkdir -p /source-stage/omarchy-windows-vm-source
  cp -a /tmp/build-meta/. /source-stage/omarchy-windows-vm-source/
  cp -a /tmp/patches /source-stage/omarchy-windows-vm-source/patches
  cp -a /src/qemu-windows/patches /source-stage/omarchy-windows-vm-source/qemu-windows-patches
  tar -C /src --exclude='.git' -cf - qemu virglrenderer \
    | tar -C /source-stage/omarchy-windows-vm-source -xf -
  tar -C /source-stage --sort=name --owner=0 --group=0 --numeric-owner \
    -cJf /omarchy-windows-vm-source.tar.xz omarchy-windows-vm-source
  rm -rf /source-stage
EOF_SOURCE_ARCHIVE

RUN --mount=type=cache,target=/ccache <<'EOF_BUILD'
  set -eu
  mkdir -p /build /out
  cd /build

  export CC="ccache gcc"
  export CXX="ccache g++"
  export CCACHE_DIR="/ccache"
  export CCACHE_MAXSIZE="4G"

  multiarch="$(dpkg-architecture -qDEB_HOST_MULTIARCH)"
  export PKG_CONFIG_PATH="/usr/local/lib/${multiarch}/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
  export LD_LIBRARY_PATH="/usr/local/lib/${multiarch}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  export DEB_CFLAGS_MAINT_APPEND="-ffile-prefix-map=/src/qemu=."

  extra_cflags="$(dpkg-buildflags --get CFLAGS) $(dpkg-buildflags --get CPPFLAGS)"
  extra_ldflags="$(dpkg-buildflags --get LDFLAGS)"

  /src/qemu/configure \
    --with-pkgversion="qemu-windows 11.2.23+vmvga-d3d11" \
    --target-list=x86_64-softmmu \
    --prefix=/usr \
    --libdir="/usr/lib/${multiarch}" \
    --libexecdir=/usr/lib/qemu \
    --sysconfdir=/etc \
    --localstatedir=/var \
    --mandir=/usr/share/man \
    --firmwarepath=/usr/share/qemu:/usr/share/seabios \
    --extra-cflags="$extra_cflags" \
    --extra-ldflags="$extra_ldflags" \
    --audio-drv-list=alsa,oss \
    --disable-af-xdp \
    --disable-blkio \
    --disable-brlapi \
    --disable-bzip2 \
    --disable-cocoa \
    --disable-containers \
    --disable-curl \
    --disable-docs \
    --disable-download \
    --disable-gtk \
    --disable-hvf \
    --disable-install-blobs \
    --disable-jack \
    --disable-libcbor \
    --disable-libiscsi \
    --disable-libnfs \
    --disable-libssh \
    --disable-linux-user \
    --disable-lzo \
    --disable-modules \
    --disable-pa \
    --disable-pipewire \
    --disable-rbd \
    --disable-rdma \
    --disable-relocatable \
    --disable-sdl \
    --disable-snappy \
    --disable-sndio \
    --disable-strip \
    --disable-tools \
    --disable-user \
    --disable-vde \
    --disable-vte \
    --disable-xen \
    --disable-xkbcommon \
    --enable-attr \
    --enable-bpf \
    --enable-cap-ng \
    --enable-capstone \
    --enable-curses \
    --enable-fdt \
    --enable-fuse \
    --enable-gnutls \
    --enable-kvm \
    --enable-libpmem \
    --enable-libusb \
    --enable-libudev \
    --enable-linux-aio \
    --enable-linux-io-uring \
    --enable-nettle \
    --enable-numa \
    --enable-opengl \
    --enable-pixman \
    --enable-png \
    --enable-seccomp \
    --enable-slirp \
    --enable-smartcard \
    --enable-spice \
    --enable-system \
    --enable-tcg \
    --enable-usb-redir \
    --enable-vhost-net \
    --enable-vhost-user \
    --enable-vhost-vdpa \
    --enable-virglrenderer \
    --enable-virtfs \
    --enable-vnc \
    --enable-vnc-jpeg \
    --enable-vnc-sasl \
    --enable-zstd

  ninja -j"$(nproc)" qemu-system-x86_64
  ccache -s

  install -Dm755 /build/qemu-system-x86_64 /out/qemu-system-x86_64
  strip --strip-unneeded /out/qemu-system-x86_64

  readelf -Ws /out/qemu-system-x86_64 \
    | grep -Fq 'virgl_renderer_resource_get_info_ext' || {
      echo "FAIL: virglrenderer extended resource metadata missing."
      exit 1
    }
EOF_BUILD

# Complete corresponding source archive for GPL-2.0-or-later distribution.
FROM scratch AS source-archive
ARG IMAGE_VERSION="dev"
ARG IMAGE_REVISION="unknown"
LABEL org.opencontainers.image.source="https://github.com/omacom/omarchy" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.version="${IMAGE_VERSION}-source" \
      org.opencontainers.image.licenses="GPL-2.0-or-later"
COPY --from=builder /omarchy-windows-vm-source.tar.xz /omarchy-windows-vm-source.tar.xz

# Default target: drop-in patched image for dockurr/windows:6.06 (x86_64).
FROM ${DOCKUR_BASE} AS dockur
ARG IMAGE_VERSION="dev"
ARG IMAGE_REVISION="unknown"
LABEL org.opencontainers.image.source="https://github.com/omacom/omarchy" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.version="${IMAGE_VERSION}" \
      org.opencontainers.image.licenses="GPL-2.0-or-later"

COPY --from=builder /out/qemu-system-x86_64 /usr/bin/qemu-system-x86_64
COPY COPYING README.md /usr/share/doc/omarchy-windows-vm/

RUN <<'EOF_VERIFY'
  set -eu
  binary=/usr/bin/qemu-system-x86_64
  ldd "$binary" | tee /tmp/ldd.out
  if grep -q 'not found' /tmp/ldd.out; then
    echo "FAIL: missing shared library dependency"
    exit 1
  fi
  rm -f /tmp/ldd.out
  LD_BIND_NOW=1 "$binary" --version | grep -F "QEMU emulator version 11.1.1"
  QEMU_MODULE_DIR=/nonexistent LD_BIND_NOW=1 "$binary" -device vmvga,help >/dev/null
  QEMU_MODULE_DIR=/nonexistent LD_BIND_NOW=1 "$binary" -device virtio-vga-gl,help | grep -F "host3d_blob_limit"
  grep -aFq "VMVGA_DEVCAP_OVERRIDE" "$binary"
  grep -aFq "VMVGA_CAP2_EXTRA" "$binary"
  grep -aFq "VMVGA_HP_QUEUE" "$binary"
  grep -aFq "VMVGA_GBMEM_MB" "$binary"
  echo "Verified patched qemu-system-x86_64 inside dockurr/windows!"
EOF_VERIFY
