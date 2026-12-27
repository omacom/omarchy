echo "Enable ChromeOS EC battery charge limit support on Framework laptops"

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0
bash -euo pipefail "$OMARCHY_PATH/install/hardware/framework/fix-framework-charge-control.sh"
