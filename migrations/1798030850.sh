echo "Unload Broadcom Wi-Fi before hibernating on MacBook8,1 and MacBook9,1"

omarchy-hw-match '^MacBook[89],1$' || exit 0

source "$OMARCHY_PATH/install/hardware/apple/fix-brcmfmac-hibernate.sh"
