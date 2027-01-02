#!/usr/bin/env bash
# setup.sh — one-stop Omarchy installer helper.
# Detects OS/arch and does the right thing:
#   Apple Silicon Mac  -> native installer (no USB)
#   Intel Mac / Linux x86_64 -> x86 ISO -> verify SHA-256 -> USB
#   Linux ARM (aarch64/armv7l/arm64) -> aarch64 ISO -> verify -> USB
#   Windows (WSL/Git Bash) -> Rufus guide
# Run on the machine you're installing; use --arch to override (prep machine).
set -euo pipefail

VERSION="4.6.3"
SHA_X86="c96912857727a267c074d984a5a6c86a3aa0665dd790a410ac64c2bc88472272"
SHA_ARM="78031c1ac84db0f68f0b5b9b35c465dba4b65ff9f189263d48ef309edd2f1e2b"

ARCH_OVERRIDE=""
YES=0
LATEST=0

usage() {
  cat <<'EOF'
setup.sh — one-stop Omarchy installer helper.
Detects OS/arch and preps bootable USB media (Intel/Linux) or guides the
native installer (Apple Silicon). Run on the machine you're installing.

Usage:
  setup.sh                  auto-detect; prompt before writing
  setup.sh --yes            skip the prompt (single detected stick)
  setup.sh --arch x86_64    override arch (prep machine): x86_64|aarch64
  setup.sh --latest         fetch latest release ISO + SHA from GitHub
  setup.sh -h|--help        this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -y|--yes)  YES=1 ;;
    --arch)    ARCH_OVERRIDE="${2:?--arch needs a value (x86_64|aarch64)}"; shift ;;
    --latest)  LATEST=1 ;;
    -h|--help) usage; exit 0 ;;
    *)         echo "error: unknown argument '$1'" >&2; usage; exit 1 ;;
  esac
  shift
done

if [[ -n "$ARCH_OVERRIDE" && ! "$ARCH_OVERRIDE" =~ ^(x86_64|aarch64)$ ]]; then
  echo "error: --arch must be x86_64 or aarch64" >&2; exit 1
fi

OS="$(uname -s)"; ARCH="$(uname -m)"
[[ -n "$ARCH_OVERRIDE" ]] && ARCH="$ARCH_OVERRIDE"
WSL=0
if [[ $OS == Linux && -r /proc/version ]] && grep -qi microsoft /proc/version; then WSL=1; fi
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

# --- --latest: fetch version + SHAs (robust: unescape newlines, awk match) ---
if [[ $LATEST -eq 1 ]]; then
  echo "Fetching latest release from GitHub API..."
  REL="$(curl -fsSL https://api.github.com/repos/omacom/omarchy/releases/latest)"
  VERSION="$(printf '%s' "$REL" | grep -om1 '"tag_name": *"v[^"]*"' | sed -E 's/.*"v([^"]+)".*/\1/')"
  BODY="$(printf '%s' "$REL" | sed 's/\\r\\n/\n/g; s/\\n/\n/g')"
  SHA_X86="$(printf '%s' "$BODY" | awk '/x86_64/{f=1} f&&/SHA256/{ if(match($0,/[a-f0-9]{64}/)){print substr($0,RSTART,RLENGTH); exit} }')"
  SHA_ARM="$(printf '%s' "$BODY" | awk '/aarch64/{f=1} f&&/SHA256/{ if(match($0,/[a-f0-9]{64}/)){print substr($0,RSTART,RLENGTH); exit} }')"
  [[ -n "$VERSION" ]] || { echo "error: could not parse latest version" >&2; exit 1; }
  echo "Latest: v$VERSION"
fi

# --- resolve ISO for USB-capable arches (also used by the Windows guide) ---
case "$ARCH" in
  x86_64)                         ISO_URL="https://iso.omarchy.org/omarchy-${VERSION}-x86.iso";      EXPECTED="$SHA_X86" ;;
  aarch64|armv7l|armv8l|arm64)    ISO_URL="https://iso.omarchy.org/omarchy-${VERSION}-aarch64.iso"; EXPECTED="$SHA_ARM" ;;
  *) echo "error: unsupported arch '$ARCH' (use --arch x86_64|aarch64)" >&2; exit 1 ;;
esac

# validate EXPECTED is 64-hex BEFORE the WSL guide (so --latest failure aborts)
[[ "$EXPECTED" =~ ^[a-f0-9]{64}$ ]] || { echo "error: could not resolve SHA-256 for $ARCH" >&2; exit 1; }

# --- Windows (WSL/Git Bash): Rufus guide ---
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
TMP="${TMPDIR:-/tmp}"; TMP="${TMP%/}"
ISO="$TMP/omarchy-${VERSION}-$( [[ $ARCH == x86_64 ]] && echo x86 || echo aarch64 ).iso"
PART="${ISO}.part"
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
# Linux: TRAN=usb — USB sticks + USB SSDs; excludes internal mmc/nvme/sata.
EXT=()
if [[ $OS == Darwin ]]; then
  while IFS= read -r line; do EXT+=("$line"); done < <(diskutil list external 2>/dev/null | awk '$0 ~ /\(external, physical\)/{print $1}')
else
  while IFS= read -r line; do EXT+=("$line"); done < <(lsblk -dn -o NAME,TYPE,TRAN 2>/dev/null | awk '$2=="disk" && $3=="usb"{print "/dev/"$1}')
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

# guard internal drive
case "$DEVICE" in /dev/disk0) echo "error: $DEVICE is the internal drive — refusing." >&2; exit 1;; esac
RAW="$DEVICE"
[[ $OS == Darwin ]] && RAW="/dev/rdisk${DEVICE#/dev/disk}"

if [[ $OS == Darwin ]]; then
  SIZE="$(diskutil info "$DEVICE" 2>/dev/null | awk '/Disk Size:/{print $3, $4; exit}')"
else
  SIZE="$(lsblk -dn -o SIZE "$DEVICE" 2>/dev/null | awk '{print $1; exit}')"
fi

echo
echo "About to WIPE $DEVICE ($SIZE) and write the Omarchy ISO. This destroys everything on it."
if [[ $YES -ne 1 ]]; then
  printf "Proceed? [y/N] "
  read -r ans || true
  case "$ans" in [yY]|[yY][eE][sS]) ;; *) echo "Aborted."; exit 0 ;; esac
fi

# --- write (cross-platform block size; skip sudo when already root) ---
# device-node check: abort if the stick vanished (unplugged) before we write
[[ -e "$DEVICE" ]] || { echo "error: $DEVICE disappeared — stick unplugged?" >&2; exit 1; }
SUDO=""
[[ $EUID -ne 0 ]] && SUDO="sudo"
echo "Writing ISO to $RAW (takes a few minutes; on macOS press Ctrl-T for progress)..."
if [[ $OS == Linux ]]; then
  $SUDO dd if="$ISO" of="$RAW" bs=4194304 status=progress
else
  $SUDO dd if="$ISO" of="$RAW" bs=4194304
fi
sync

# --- eject ---
if [[ $OS == Darwin ]]; then
  diskutil eject "$DEVICE" 2>/dev/null || echo "warning: eject failed — safe to unplug now." >&2
else
  udisksctl power-off -b "$DEVICE" 2>/dev/null || eject "$DEVICE" 2>/dev/null || true
fi

echo
echo "Done. Boot the machine from the stick (hold Option on Mac / F12 on PC),"
echo "pick the EFI Boot device, and follow the installer."