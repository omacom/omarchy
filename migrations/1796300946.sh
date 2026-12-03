echo "Make Bluetooth Xbox controllers work out of the box on linux-omarchy"

omarchy-hw-x86 || exit 0
omarchy-pkg-present linux-omarchy || exit 0

# Already set up, through the Xbox installer or the move off xpadneo-dkms just before this.
if omarchy-pkg-present xpadneo || omarchy-pkg-present xpadneo-dkms; then
  exit 0
fi

# Kernels are the packages owning a modules.builtin, which the tree kernel-modules-hook keeps for the running one is not.
kernels=$(pacman -Qqo /usr/lib/modules/*/modules.builtin 2>/dev/null | sort -u || true)
if [[ -z $kernels ]]; then
  echo "Waiting for the kernel package to finish installing"
  exit 75
fi
# Another kernel needs DKMS, which stays a choice in Install > Gaming > Xbox Controllers.
[[ $kernels == "linux-omarchy" ]] || exit 0

# A kernel pinned with IgnorePkg never moves in step with the module package, which would then block updates.
while read -r pattern; do
  case linux-omarchy in $pattern) exit 0 ;; esac
done < <(LC_ALL=C pacman-conf IgnorePkg 2>/dev/null || true)

installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
offered=$(pacman -Si linux-omarchy-xpadneo 2>/dev/null | grep -o -m1 'linux-omarchy=[^ ]*' || true)

if [[ $offered != "linux-omarchy=$installed" ]] || ! pacman -Si xpadneo &>/dev/null; then
  echo "Waiting for linux-omarchy-xpadneo $installed to reach this machine's packages"
  exit 75
fi

omarchy-pkg-add linux-omarchy-xpadneo xpadneo
