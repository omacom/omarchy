echo "Make the optional Radeon watchdog available on MacBookPro13,3"

OMARCHY_INSTALL="$OMARCHY_PATH/install"
# shellcheck source=../install/hardware/apple/fix-mbp133-amdgpu.sh
source "$OMARCHY_INSTALL/hardware/apple/fix-mbp133-amdgpu.sh"
