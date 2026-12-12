echo "Install T1 Touch Bar support on MacBookPro13,3"

# shellcheck source=../install/hardware/apple/t1-touchbar.sh
source "$OMARCHY_PATH/install/hardware/apple/t1-touchbar.sh"

if t1_touchbar_needed && omarchy-pkg-missing apple-ib-drv-dkms; then
  if ! pacman -Si apple-ib-drv-dkms &>/dev/null; then
    echo "Waiting for apple-ib-drv-dkms to reach the configured repositories"
    exit 75
  fi
  omarchy-pkg-add apple-ib-drv-dkms
  omarchy-state set reboot-required
fi
