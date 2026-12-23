echo "Unload Broadcom Wi-Fi before hibernating on MacBook9,1"

omarchy-hw-match '^MacBook9,1$' || exit 0

source "$OMARCHY_PATH/install/hardware/apple/fix-brcmfmac-hibernate.sh"
