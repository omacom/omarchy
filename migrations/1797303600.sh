echo "Raise the MacBookPro14,3 fan floor as the CPU heats up"

# See install/hardware/apple/fix-mbp14-3-fan-floor.sh. Fresh installs get this
# from the hardware leaf; existing installs pick it up on omarchy update.
if ! omarchy-hw-match "MacBookPro14,3"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/apple/fix-mbp14-3-fan-floor.sh"
'
sudo systemctl daemon-reload
sudo systemctl start macbook-fand.service
