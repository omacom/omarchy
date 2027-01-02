#!/bin/bash
# setup.sh — one-stop Omarchy installer helper.
# Detects OS/arch and does the right thing:
#   Apple Silicon Mac  -> native installer (no USB)
#   Intel Mac / Linux x86_64 -> x86 ISO -> verify SHA-256 -> USB
#   Linux ARM (aarch64/armv7l/arm64) -> aarch64 ISO -> verify -> USB
#   Linux Snapdragon X (aarch64 + Qualcomm) -> snapdragon ISO -> verify -> USB
#   Windows (WSL / Git Bash / MSYS / Cygwin) -> Rufus guide
# Run on the machine you're installing (auto-detect), or use --choose/--arch to
# prep a USB for a DIFFERENT machine.
set -euo pipefail

VERSION="4.6.3"
SHA_X86="c96912857727a267c074d984a5a6c86a3aa0665dd790a410ac64c2bc88472272"
SHA_ARM="78031c1ac84db0f68f0b5b9b35c465dba4b65ff9f189263d48ef309edd2f1e2b"
SHA_SNAP="14a44e135b9a3e936d03b789643d2d5cbd18ef0ed2ea19b76505564af62a9a2f"

ARCH_OVERRIDE=""
YES=0
LATEST=0
CHOOSE=0

usage() {
  cat <<'EOF'
setup.sh — one-stop Omarchy installer helper.
Detects OS/arch and preps bootable USB media (Intel/Linux) or guides the
native installer (Apple Silicon). Run on the machine you're installing.

Usage:
  setup.sh                  auto-detect; prompt before writing
  setup.sh --yes            skip the prompt (single detected stick)
  setup.sh --arch x86_64    override arch (prep machine): x86_64|aarch64|snapdragon
  setup.sh --choose         interactively pick the target machine (prep a USB
                            for a DIFFERENT machine)
  setup.sh --latest         fetch latest release ISO + SHA from GitHub
  setup.sh -h|--help        this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -y|--yes)  YES=1 ;;
    --arch)    ARCH_OVERRIDE="${2:?--arch needs a value (x86_64|aarch64|snapdragon)}"; shift ;;
    --choose)  CHOOSE=1 ;;
    --latest)  LATEST=1 ;;
    -h|--help) usage; exit 0 ;;
    *)         echo "error: unknown argument '$1'" >&2; usage; exit 1 ;;
  esac
  shift
done

if [[ -n "$ARCH_OVERRIDE" && ! "$ARCH_OVERRIDE" =~ ^(x86_64|aarch64|snapdragon)$ ]]; then
  echo "error: --arch must be x86_64, aarch64 or snapdragon" >&2; exit 1
fi

OS="$(uname -s)"; ARCH="$(uname -m)"
[[ -n "$ARCH_OVERRIDE" ]] && ARCH="$ARCH_OVERRIDE"

# --- Mode 2: prep a USB for a DIFFERENT machine (interactive target selection) ---
if [[ $CHOOSE -eq 1 ]]; then
  echo "Preparing a USB for a different machine. Which one will boot it?"
  echo
  echo "  1) x86_64     — Intel/AMD PCs and Intel Macs"
  echo "  2) aarch64    — generic ARM64 (Raspberry Pi 5, Ampere, etc.)"
  echo "  3) snapdragon — Qualcomm Snapdragon X laptops"
  echo
  echo "  (Apple Silicon Macs install natively — no USB needed. Run setup.sh on the Mac.)"
  echo
  printf 'Pick 1-3: '
  read -r choice || true
  case "$choice" in
    1) ARCH=x86_64 ;;
    2) ARCH=aarch64 ;;
    3) ARCH=snapdragon ;;
    *) echo "error: invalid choice '$choice'" >&2; exit 1 ;;
  esac
  ARCH_OVERRIDE="$ARCH"
fi

# Windows-like: WSL (Linux + microsoft /proc/version) or Git Bash / MSYS / Cygwin.
WSL=0
if [[ $OS == Linux && -r /proc/version ]] && grep -qi microsoft /proc/version; then WSL=1; fi
case "$OS" in MINGW*|MSYS*|CYGWIN*) WSL=1 ;; esac

# Git Bash / Cygwin on ARM64 Windows runs x64 under emulation (uname -m = x86_64);
# read the real arch from Windows' PROCESSOR_ARCHITECTURE so Snapdragon is picked.
if [[ $WSL -eq 1 && -z "$ARCH_OVERRIDE" ]] && [[ "${PROCESSOR_ARCHITECTURE:-}${PROCESSOR_ARCHITEW6432:-}${PROCESSOR_IDENTIFIER:-}" == *ARM* ]]; then
  ARCH=aarch64
fi

ROSETTA=0
if [[ $OS == Darwin ]] && [[ "$(sysctl -n sysctl.proc_translated 2>/dev/null || true)" == 1 ]]; then ROSETTA=1; fi

# --- Apple Silicon: native installer, no USB ---
if [[ $OS == Darwin && -z "$ARCH_OVERRIDE" && ( $ARCH == arm64 || $ROSETTA == 1 ) ]]; then
  echo "Apple Silicon Mac detected — Omarchy installs natively, no USB stick needed."
  echo
  echo "Install with Homebrew:"
  echo "  brew install omacom/mac/omarchy"
  echo "Or download the Omarchy Mac Installer .dmg from https://omarchy.org/#install"
  echo
  echo "The installer shrinks macOS and installs Omarchy alongside it; you pick which"
  echo "to boot at startup (hold power button). Requires macOS 15 Sequoia or later."
  exit 0
fi

# --- --latest: fetch version only; the SHA comes from the published .sha256 sidecar ---
if [[ $LATEST -eq 1 ]]; then
  echo "Fetching latest release from GitHub API..."
  REL="$(curl -fsSL https://api.github.com/repos/omacom/omarchy/releases/latest)"
  VERSION="$(printf '%s' "$REL" | sed -nE 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v([0-9][^"]*)".*/\1/p')"
  [[ -n "$VERSION" ]] || { echo "error: could not parse latest version" >&2; exit 1; }
  echo "Latest: v$VERSION"
fi

# --- Snapdragon detection: aarch64 with a Qualcomm CPU (Snapdragon X) ---
# Linux/WSL: /proc/cpuinfo shows Qualcomm (implementer 0x51). Git Bash on ARM64
# Windows exposes PROCESSOR_IDENTIFIER ("Snapdragon..."). Every other ARM machine
# (NVIDIA RTX Spark / DGX Spark, Raspberry Pi, Ampere, ...) takes the aarch64 ISO.
SNAPDRAGON=0
if [[ -z "$ARCH_OVERRIDE" && ( $ARCH == aarch64 || $ARCH == arm64 ) ]]; then
  if [[ -r /proc/cpuinfo ]] && grep -qiE 'qualcomm|snapdragon|CPU implementer[[:space:]]*:[[:space:]]*0x51' /proc/cpuinfo 2>/dev/null; then
    SNAPDRAGON=1
  elif [[ "${PROCESSOR_IDENTIFIER:-}" == *[Qq]ualcomm* ]]; then
    SNAPDRAGON=1
  fi
fi

# --- resolve ISO kind (x86 / aarch64 / snapdragon) ---
case "$ARCH" in
  x86_64)               KIND=x86;        PINNED_SHA="$SHA_X86" ;;
  snapdragon)           KIND=snapdragon; PINNED_SHA="$SHA_SNAP" ;;
  aarch64|armv7l|armv8l|arm64)
    if [[ -z "$ARCH_OVERRIDE" && $SNAPDRAGON -eq 1 ]]; then
      KIND=snapdragon; PINNED_SHA="$SHA_SNAP"   # auto-detected Snapdragon X
    else
      KIND=aarch64;    PINNED_SHA="$SHA_ARM"
    fi ;;
  *) echo "error: unsupported arch '$ARCH' (use --arch x86_64|aarch64|snapdragon)" >&2; exit 1 ;;
esac

ISO_URL="https://iso.omarchy.org/omarchy-${VERSION}-${KIND}.iso"

# Resolve SHA: pinned, or fetch the published .sha256 sidecar (--latest).
# Sidecar is plain "<hash>  <filename>" — robust on every awk/sed, no JSON parsing.
if [[ $LATEST -eq 1 ]]; then
  EXPECTED="$(curl -fsSL "${ISO_URL}.sha256" | awk '{print $1}')"
else
  EXPECTED="$PINNED_SHA"
fi
[[ "$EXPECTED" =~ ^[a-f0-9]{64}$ ]] || { echo "error: could not resolve SHA-256 for $ARCH" >&2; exit 1; }

# --- Windows (WSL / Git Bash / MSYS / Cygwin): Rufus guide ---
if [[ $WSL -eq 1 ]]; then
  echo "Windows detected (WSL/Git Bash) — write the ISO with Rufus."
  echo
  echo "Download: $ISO_URL"
  echo "SHA-256: $EXPECTED"
  echo
  echo "Rufus: https://rufus.ie — select the ISO, write in DD mode (not ISO mode)."
  echo "Boot the PC from the stick (F12/boot menu) and follow the installer."
  exit 0
fi

# --- download (atomic: .part then mv; trap cleans up on interrupt) ---
# /tmp is often RAM-backed (tmpfs) and can't hold the ~6.4 GiB ISO. Choose a
# location: an already-cached ISO wins, else the first dir with enough room.
TMP="${TMPDIR:-/tmp}"; TMP="${TMP%/}"
ISO="$TMP/omarchy-${VERSION}-${KIND}.iso"
if [[ ! -f "$ISO" ]]; then
  NEED_KB=7340032
  free_kb="$(df -Pk "$TMP" 2>/dev/null | awk 'NR==2 {print $4}' || true)"
  if [[ -z "$free_kb" || "$free_kb" -lt "$NEED_KB" ]]; then
    for alt in "${HOME:-}" /var/tmp "$PWD"; do
      [[ -n "$alt" && -d "$alt" && "$alt" != "$TMP" ]] || continue
      if [[ -f "$alt/omarchy-${VERSION}-${KIND}.iso" ]]; then
        TMP="$alt"; ISO="$TMP/omarchy-${VERSION}-${KIND}.iso"; break
      fi
      alt_kb="$(df -Pk "$alt" 2>/dev/null | awk 'NR==2 {print $4}' || true)"
      if [[ -n "$alt_kb" ]] && [[ "$alt_kb" -ge "$NEED_KB" ]]; then
        echo "note: $TMP has only $(( free_kb / 1024 )) MiB free; using $alt instead." >&2
        TMP="$alt"; ISO="$TMP/omarchy-${VERSION}-${KIND}.iso"; break
      fi
    done
  fi
fi
PART="${ISO}.part.$$"
trap 'rm -f "$PART"' EXIT INT
if [[ ! -f "$ISO" ]]; then
  echo "Downloading $ISO_URL ..."
  curl -fL --progress-bar -o "$PART" "$ISO_URL"
  mv "$PART" "$ISO"
fi
trap - EXIT INT

# --- verify SHA-256 (sha256sum on Linux, shasum on macOS) ---
if command -v sha256sum >/dev/null 2>&1; then
  ACTUAL="$(sha256sum "$ISO" | awk '{print $1}')"
else
  ACTUAL="$(shasum -a 256 "$ISO" | awk '{print $1}')"
fi
if [[ "$ACTUAL" != "$EXPECTED" ]]; then
  echo "error: SHA-256 mismatch — corrupt download." >&2
  echo "  expected: $EXPECTED" >&2
  echo "  actual:   $ACTUAL" >&2
  rm -f "$ISO"; exit 1
fi
echo "SHA-256 verified: $ACTUAL"

# --- detect external USB disks ---
# macOS: only "(external, physical)" — skip synthesized APFS containers.
# Linux: TRAN=usb — USB sticks + USB SSDs; excludes internal mmc/nvme/sata AND the disk backing /.
ROOTDISK=""
BOOTDISK=""
if [[ $OS == Linux ]] && command -v findmnt >/dev/null 2>&1; then
  # Protect the disk(s) the running session lives on: / (partition, whole disk,
  # btrfs subvolume, LUKS/mapper, LVM, or overlay) and, for live sessions,
  # /run/archiso/bootmnt. Walk up to the whole backing disk.
  for mp in / /run/archiso/bootmnt; do
    src="$(findmnt -n -o SOURCE "$mp" 2>/dev/null | head -1 || true)"
    src="${src%%\[*}"            # strip btrfs subvolume suffix (e.g. /dev/sda2[/@])
    [[ "$src" == /dev/* ]] || continue   # skip overlay/tmpfs/non-block sources
    disk="$src"
    while [[ -n "$disk" ]]; do
      parent="$(lsblk -no PKNAME "$disk" 2>/dev/null | head -1 || true)"
      [[ -n "$parent" ]] && disk="/dev/$parent" || break
    done
    if [[ $mp == / ]]; then ROOTDISK="$disk"; else BOOTDISK="$disk"; fi
  done
fi
EXT=()
if [[ $OS == Darwin ]]; then
  while IFS= read -r line; do EXT+=("$line"); done < <(diskutil list external 2>/dev/null | awk '$0 ~ /\(external, physical\)/{print $1}')
else
  while IFS= read -r line; do EXT+=("$line"); done < <(lsblk -dn -o NAME,TYPE,TRAN 2>/dev/null | awk -v root="$ROOTDISK" -v boot="$BOOTDISK" '$2=="disk" && $3=="usb" && "/dev/"$1 != root && "/dev/"$1 != boot {print "/dev/"$1}')
fi
if [[ ${#EXT[@]} -eq 0 ]]; then
  echo "error: no external USB disk detected." >&2
  echo "  Plug the stick in directly (avoid a hub that may be stalling it) and re-run." >&2
  exit 1
fi

# --- pick the target device ---
DEVICE=""
if [[ ${#EXT[@]} -eq 1 ]]; then
  DEVICE="${EXT[0]}"
else
  if [[ $YES -eq 1 ]]; then
    echo "error: --yes requires exactly one external disk; found ${#EXT[@]}. Run interactively or unplug extras." >&2
    exit 1
  fi
  echo "Multiple external disks found:" >&2
  for i in "${!EXT[@]}"; do
    if [[ $OS == Darwin ]]; then
      size="$(diskutil info "${EXT[$i]}" 2>/dev/null | awk '/Disk Size:/{print $3, $4; exit}')"
    else
      size="$(lsblk -dn -o SIZE "${EXT[$i]}" 2>/dev/null | awk '{print $1; exit}')"
    fi
    echo "  [$i] ${EXT[$i]}  $size" >&2
  done
  printf 'Pick a disk index (0-%d): ' "$(( ${#EXT[@]} - 1 ))" >&2
  read -r idx || true
  [[ "$idx" =~ ^[0-9]{1,3}$ ]] || { echo "error: invalid selection" >&2; exit 1; }
  idx=$((10#$idx))
  (( idx < ${#EXT[@]} )) || { echo "error: invalid selection" >&2; exit 1; }
  DEVICE="${EXT[$idx]}"
fi

# guard internal drive: macOS /dev/disk0, Linux the disk backing /
case "$DEVICE" in /dev/disk0) echo "error: $DEVICE is the internal drive — refusing." >&2; exit 1;; esac
[[ -n "$ROOTDISK" && "$DEVICE" == "$ROOTDISK" ]] && { echo "error: $DEVICE backs / — refusing to wipe the running system." >&2; exit 1; }
[[ -n "$BOOTDISK" && "$DEVICE" == "$BOOTDISK" ]] && { echo "error: $DEVICE is the live boot device — refusing to wipe the running session." >&2; exit 1; }
RAW="$DEVICE"
[[ $OS == Darwin ]] && RAW="/dev/rdisk${DEVICE#/dev/disk}"

if [[ $OS == Darwin ]]; then
  SIZE="$(diskutil info "$DEVICE" 2>/dev/null | awk '/Disk Size:/{print $3, $4; exit}')"
else
  SIZE="$(lsblk -dn -o SIZE "$DEVICE" 2>/dev/null | awk '{print $1; exit}')"
fi

# Refuse to write an ISO larger than the stick (it would fail after overwriting data).
iso_bytes="$(stat -f%z "$ISO" 2>/dev/null || stat -c%s "$ISO" 2>/dev/null || true)"
if [[ $OS == Darwin ]]; then
  DINFO="$(diskutil info "$DEVICE" 2>/dev/null)"
  dev_bytes="$(printf '%s' "$DINFO" | sed -nE 's/.*\(([0-9]+) Bytes\).*/\1/p' | head -1)"
else
  dev_bytes="$(lsblk -b -dn -o SIZE "$DEVICE" 2>/dev/null | awk '{print $1; exit}')"
fi
if [[ -n "$iso_bytes" && -n "$dev_bytes" ]] && [[ "$dev_bytes" -lt "$iso_bytes" ]]; then
  echo "error: $DEVICE is too small for the ISO (${dev_bytes} bytes < ${iso_bytes} bytes)." >&2
  exit 1
fi

echo
echo "About to WIPE $DEVICE ($SIZE) and write the Omarchy ISO. This destroys everything on it."
if [[ $YES -ne 1 ]]; then
  printf "Proceed? [y/N] "
  read -r ans || true
  case "$ans" in [yY]|[yY][eE][sS]) ;; *) echo "Aborted."; exit 0 ;; esac
fi

# --- write ---
# device-node check: abort if the stick vanished (unplugged) before we write
[[ -e "$DEVICE" ]] || { echo "error: $DEVICE disappeared — stick unplugged?" >&2; exit 1; }
SUDO=""
[[ $EUID -ne 0 ]] && SUDO="sudo"
# Unmount any mounted volumes/partitions of the target first, so dd isn't blocked
# ("Resource busy") and no stale filesystem writes flush over the new image.
if [[ $OS == Darwin ]]; then
  diskutil unmountDisk "$DEVICE" 2>/dev/null || true
else
  # unmount every mounted filesystem on the target (partitions, mapper/LVM children)
  while IFS= read -r mp; do
    [[ -n "$mp" ]] && $SUDO umount "$mp" 2>/dev/null || true
  done < <(lsblk -ln -o MOUNTPOINT "$DEVICE" 2>/dev/null | grep -v '^$')
  # abort if anything is still mounted (a busy filesystem would be corrupted)
  if lsblk -ln -o MOUNTPOINT "$DEVICE" 2>/dev/null | grep -q .; then
    echo "error: filesystems on $DEVICE are still mounted — close programs using them and re-run." >&2
    exit 1
  fi
fi
echo "Writing ISO to $RAW (takes a few minutes; on macOS press Ctrl-T for progress)..."
if [[ $OS == Linux ]]; then
  $SUDO dd if="$ISO" of="$RAW" bs=4194304 status=progress
else
  $SUDO dd if="$ISO" of="$RAW" bs=4194304
fi
sync

# --- eject ---
eject_ok=1
if [[ $OS == Darwin ]]; then
  diskutil eject "$DEVICE" 2>/dev/null || { eject_ok=0; echo "warning: eject failed — safe to unplug now." >&2; }
else
  udisksctl power-off -b "$DEVICE" 2>/dev/null || eject "$DEVICE" 2>/dev/null || { eject_ok=0; echo "warning: eject failed — safe to unplug now." >&2; }
fi

echo
if [[ $eject_ok -eq 1 ]]; then
  echo "Done. Boot the machine from the stick (hold Option on Mac / F12 on PC),"
  echo "pick the EFI Boot device, and follow the installer."
else
  echo "Image written. Eject/power-off failed — unplug and replug before booting."
fi