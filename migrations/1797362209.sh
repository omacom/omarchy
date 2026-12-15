echo "Replace the ASUS Zenbook A16 NVMe Gen3 link cap with strict IOMMU invalidation and scheduler/request-size tuning for native Gen5 operation"

# See install/hardware/asus/fix-asus-zenbook-a16-nvme.sh and
# install/hardware/qualcomm/kernel-params.sh. Strict invalidation must be
# in the boot cmdline and rebuilt into the boot images before the cap comes
# off, or the link runs at Gen5 without the safeguard (#23193). Rerunning
# the leaves rewrites the same fragment/unit, so another user having
# applied it already is harmless.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3607OA"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/qualcomm/kernel-params.sh"
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-a16-nvme.sh"
'
sudo omarchy-boot-rebuild
sudo systemctl restart omarchy-zenbook-a16-nvme-gen3.service
