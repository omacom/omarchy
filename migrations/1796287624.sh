echo "Switch Xbox controller support on linux-omarchy from xpadneo-dkms to the prebuilt, signed module"

# Under Secure Boot the kernel refuses the module xpadneo-dkms signs locally; linux-omarchy-xpadneo carries the
# kernel build's own signature. Machines with any other kernel installed stay on DKMS.
omarchy-pkg-present xpadneo-dkms linux-omarchy || exit 0

# Only x86_64 builds the module prebuilt; ARM's linux-omarchy has none to wait for.
omarchy-hw-x86 || exit 0

# Kernels are the packages owning a modules.builtin; the tree kernel-modules-hook keeps for the running one has no owner.
kernels=$(pacman -Qqo /usr/lib/modules/*/modules.builtin 2>/dev/null | sort -u || true)
if [[ -z $kernels ]]; then
  echo "Waiting for the kernel package to finish installing"
  exit 75
fi
[[ $kernels == "linux-omarchy" ]] || exit 0

installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
current=$(pacman -Si linux-omarchy 2>/dev/null | awk '/^Version/ { print $3; exit }' || true)
offered=$(pacman -Si linux-omarchy-xpadneo 2>/dev/null | grep -o -m1 'linux-omarchy=[^ ]*' || true)

# A kernel held behind the repo's (IgnorePkg) never gets a matching module, so it stays on DKMS rather than hold later migrations.
[[ -z $current || $current == "$installed" ]] || exit 0

if [[ $offered != "linux-omarchy=$installed" ]] || ! pacman -Si xpadneo &>/dev/null; then
  echo "Waiting for linux-omarchy-xpadneo $installed to reach this machine's packages"
  exit 75
fi

# Both packages conflict with xpadneo-dkms, so --ask 4 swaps it out in the same transaction and a driver stays installed.
sudo pacman -S --noconfirm --needed --ask 4 linux-omarchy-xpadneo xpadneo

# Loads the signed module now where Secure Boot refused the DKMS one; after a kernel update it waits for the reboot.
sudo modprobe hid_xpadneo 2>/dev/null || true
