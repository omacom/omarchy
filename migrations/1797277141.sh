echo "Raise ASUS Zenbook A16 NVMe link cap from PCIe Gen3 to Gen4"

# See install/hardware/asus/fix-asus-zenbook-a16-nvme.sh. The Gen4 unit
# replaces the Gen3 unit installed by migration 1796591343; remove the old
# unit first so its setpci ExecStart cannot override the new cap.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3607OA"; then
  exit 0
fi

sudo systemctl disable --now omarchy-zenbook-a16-nvme-gen3.service || true
sudo rm -f /etc/systemd/system/omarchy-zenbook-a16-nvme-gen3.service
sudo systemctl daemon-reload

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-a16-nvme.sh"
'
sudo systemctl start omarchy-zenbook-a16-nvme-gen4.service || true
