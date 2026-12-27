echo "Enable ChromeOS EC battery charge limit support on Framework laptops"

bash -euo pipefail "$OMARCHY_PATH/install/hardware/framework/fix-framework-charge-control.sh"
