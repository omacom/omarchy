echo "Replace the ASUS Zenbook A16 NVMe Gen3 link cap with scheduler/request-size tuning for native Gen5 operation"

# See install/hardware/asus/fix-asus-zenbook-a16-nvme.sh. Rerunning the leaf
# rewrites the same unit, so another user having applied it already is harmless.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3607OA"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-a16-nvme.sh"
'
sudo systemctl start omarchy-zenbook-a16-nvme-gen3.service
