# Restore the internal speakers on pre-T2 MacBooks with the Cirrus CS8409 bridge.
#
# The in-tree snd_hda_codec_cs8409 driver binds the codec but never switches on
# the MAX98706 speaker amp, so the card comes up with speaker_outs=0: PipeWire
# lists an unmuted analog sink and nothing comes out. fix-t2.sh does not cover
# these machines, it gates on the T2 PCI ID (106b:180[12]) they predate.
#
# davidjo/snd_hda_macbookpro supplies the missing amp initialisation and is
# packaged as snd-hda-macbookpro-dkms-git, an AUR package. The packaged revision
# predates the linked-list HDA jack table in Linux 7.3, where its DKMS build
# fails, so the patch beside this script carries the upstream fix until it is
# released. Exits non-zero when the driver is still missing, so the migration
# that calls this is retried instead of being recorded as done.

product_name="${OMARCHY_DMI_PRODUCT_NAME:-$(cat /sys/class/dmi/id/product_name 2>/dev/null)}"
[[ $product_name =~ ^MacBookPro1[34],[1-3]$ ]] || exit 0

# Read the PCI list once instead of piping lspci into grep -q: these models
# match on the first line, grep exits, lspci takes SIGPIPE and pipefail then
# reports that there is no T2 hardware.
pci="${OMARCHY_LSPCI_NN:-$(lspci -nn)}"
[[ $pci == *"106b:1801"* || $pci == *"106b:1802"* ]] && exit 0

if ! omarchy-pkg-aur-add snd-hda-macbookpro-dkms-git; then
  echo "snd-hda-macbookpro-dkms-git could not be installed; the speakers stay silent until it can be" >&2
  exit 1
fi

src=${OMARCHY_CS8409_SRC_DIR:-/usr/src/snd-hda-macbookpro-0.1}
patch_file="$(dirname -- "${BASH_SOURCE[0]}")/cs8409-jacktbl-7.3.patch"

# HDA_JACKTBL_LIST is what the patch adds, so a rerun and a package revision
# that already carries the fix both leave the source alone.
if [[ -d $src ]] && ! grep -q HDA_JACKTBL_LIST "$src/makefiles/Makefile_cirrus" 2>/dev/null; then
  if ! patch -p1 -d "$src" --forward --batch <"$patch_file" >/dev/null; then
    echo "Could not apply the 7.3 HDA jack-table patch to $src" >&2
    exit 1
  fi
fi

# The package's own DKMS run already failed on a 7.3 kernel, and it will not run
# again for a kernel that is already installed, so build every installed kernel
# here now that the source is patched. On a fresh install that is the target
# kernel inside the chroot, not the image's running one.
version=$(dkms status | sed -n 's|^snd-hda-macbookpro/\([^,]*\),.*|\1|p' | head -1)
modules_dir=${OMARCHY_CS8409_MODULES_DIR:-/lib/modules}
built=0
for build_dir in "$modules_dir"/*/build; do
  [[ -d $build_dir && -n $version ]] || continue

  kernel=${build_dir%/build}
  kernel=${kernel##*/}
  dkms install --force -m snd-hda-macbookpro -v "$version" -k "$kernel" >/dev/null 2>&1

  if modinfo -n -k "$kernel" snd_hda_codec_cs8409 2>/dev/null | grep -q 'updates/dkms'; then
    built=1
  else
    echo "snd-hda-macbookpro is not built for $kernel; the speakers stay silent until it is" >&2
  fi
done

(( built )) || exit 1

echo "Cirrus CS8409 speaker driver in place; reboot to load the patched codec"
