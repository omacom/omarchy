echo "Install OpenRazer on Razer laptops so the keyboard lighting follows the theme"

omarchy-hw-razer && omarchy-pkg-present linux-omarchy || exit 0

# The modules only install next to the kernel they were built with.
installed=$(pacman -Q linux-omarchy | cut -d' ' -f2)
offered=$(LC_ALL=C pacman -Si linux-omarchy-openrazer 2>/dev/null | awk '/^Version/ { print $3 }' || true)

if [[ $offered != "$installed" ]] || ! pacman -Si openrazer-driver &>/dev/null; then
  echo "Waiting for linux-omarchy-openrazer $installed to reach this machine's packages"
  exit 75
fi

# --ask 4 lets pacman replace a hand-installed openrazer-driver-dkms, which conflicts.
sudo pacman -S --noconfirm --needed --ask 4 linux-omarchy-openrazer openrazer-driver
sudo usermod -aG openrazer "$USER"

# Only lands now if this session already holds the group; otherwise at the first theme change after a reboot.
omarchy-theme-set-keyboard-razer
