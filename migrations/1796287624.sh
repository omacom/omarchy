echo "Switch Xbox controller support on linux-omarchy from xpadneo-dkms to the prebuilt, signed module"

# Under Secure Boot the kernel refuses the module xpadneo-dkms signs locally; linux-omarchy-xpadneo carries the
# kernel build's own signature. Machines with any other kernel installed stay on DKMS.
omarchy-pkg-present xpadneo-dkms linux-omarchy || exit 0

# Kernels are the packages owning a modules.builtin; the tree kernel-modules-hook keeps for the running one has no owner.
kernels=$(pacman -Qqo /usr/lib/modules/*/modules.builtin 2>/dev/null | sort -u || true)
if [[ -z $kernels ]]; then
  echo "Waiting for the kernel package to finish installing"
  exit 75
fi
[[ $kernels == "linux-omarchy" ]] || exit 0

# A kernel pinned with IgnorePkg never moves in step with the module package, which would then block updates; it stays on DKMS.
while read -r pattern; do
  case linux-omarchy in $pattern) exit 0 ;; esac
done < <(LC_ALL=C pacman-conf IgnorePkg 2>/dev/null || true)

installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
offered=$(pacman -Si linux-omarchy-xpadneo 2>/dev/null | grep -o -m1 'linux-omarchy=[^ ]*' || true)

if [[ $offered != "linux-omarchy=$installed" ]] || ! pacman -Si xpadneo &>/dev/null; then
  echo "Waiting for linux-omarchy-xpadneo $installed to reach this machine's packages"
  exit 75
fi

# Both packages conflict with xpadneo-dkms, so --ask 4 swaps it out in the same transaction and a driver stays installed.
sudo pacman -S --noconfirm --needed --ask 4 linux-omarchy-xpadneo xpadneo

# kernel-modules-hook restores removed DKMS modules for the running kernel during
# a same-version kernel transaction; DKMS then leaves them in updates/dkms/,
# shadowing extramodules/. Clean unowned leftovers before loading the module.
if ! omarchy-pkg-present xpadneo-dkms && omarchy-pkg-present linux-omarchy-xpadneo; then
  for pkgbase in /usr/lib/modules/*/pkgbase; do
    [[ -f $pkgbase ]] || continue
    dir=${pkgbase%/pkgbase}
    owner_pkg=$(pacman -Qoq -- "$dir/modules.builtin" 2>/dev/null) || continue
    [[ $owner_pkg == "linux-omarchy" ]] || continue
    kver=${dir##*/}
    dkms_out=""
    if command -v dkms >/dev/null 2>&1; then
      dkms_out=$(dkms status -m hid-xpadneo -k "$kver" 2>/dev/null) || dkms_out=active
    fi
    if [[ -z $dkms_out ]]; then
      for file in "$dir/updates/dkms/hid-xpadneo.ko"{,.zst,.xz,.gz}; do
        if [[ -f $file && ! -L $file ]] &&
          ! owner=$(LC_ALL=C pacman -Qoq -- "$file" 2>&1) &&
          [[ $owner == "error: No package owns $file" ]]; then
          sudo rm -f -- "$file"
        fi
      done
    fi
    sudo depmod "$kver"
  done
fi

# Loads the signed module now where Secure Boot refused the DKMS one; after a kernel update it waits for the reboot.
sudo modprobe hid_xpadneo 2>/dev/null || true
