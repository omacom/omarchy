echo "Install msi-ec on MSI laptops so fan mode, Cooler Boost and shift mode can be switched"

omarchy-hw-msi && omarchy-pkg-present linux-omarchy || exit 0

# The modules only install next to the kernel they were built with.
installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
offered=$(pacman -Si linux-omarchy-msi-ec 2>/dev/null | grep -o 'linux-omarchy=[^ ]*' || true)

if [[ $offered != "linux-omarchy=$installed" ]]; then
  echo "Waiting for linux-omarchy-msi-ec $installed to reach this machine's packages"
  exit 75
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" OMARCHY_INSTALL_USER="$USER" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/msi.sh"
'

# Swap the in-tree msi-ec, which rejected this EC or exposes no fan controls,
# for the new one now; the msi-ec group applies from the next login.
sudo modprobe -r msi-ec 2>/dev/null || true
sudo modprobe msi-ec || true
