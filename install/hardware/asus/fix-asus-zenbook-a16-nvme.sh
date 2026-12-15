# NVMe tuning on the ASUS Zenbook A16 UX3607OA (Snapdragon X2 Elite).
#
# The link runs at native PCIe Gen5. This unit previously held it at Gen3
# because the link corrupted under load — isolation in #23193 traced the
# AER bursts/hangs to lazy DMA-FQ TLB invalidation and to 512 KiB requests
# under kyber instead: with strict invalidation (see
# install/hardware/qualcomm/kernel-params.sh) and 128 KiB requests under
# scheduler "none", full kernel compiles run AER-clean at Gen5. This unit
# applies the block-layer half of that configuration. The unit name is
# retained from the former Gen3 cap for migration compatibility.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "UX3607OA"; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-zenbook-a16-nvme-gen3.service" \
    /etc/systemd/system/omarchy-zenbook-a16-nvme-gen3.service
  systemctl enable omarchy-zenbook-a16-nvme-gen3.service

  # An image's first boot runs this after the boot's start jobs are queued, so
  # apply the tuning now rather than waiting for a second boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block omarchy-zenbook-a16-nvme-gen3.service || true
  fi
fi
