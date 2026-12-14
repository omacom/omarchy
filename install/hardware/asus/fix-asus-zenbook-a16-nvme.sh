# NVMe link speed on the ASUS Zenbook A16 UX3607OA (Snapdragon X2 Elite).
#
# Cap the link at PCIe Gen4, the M.2 slot's specified rate, replacing the
# Gen3 cap this unit previously applied. On 7.3.8 the Gen4 link is clean at
# light load and in combined CPU+disk soaks on both stock drives tested
# (omacom/omarchy#23193); the Gen3 cap's original Gen4 corruption under load
# was on 7.3.0/7.3.6. The companion device-tree patch in linux-omarchy-dtbs
# caps the port at Gen4 in the root port itself with hardware autonomous
# speed change enabled for training-time fallback. Gen5 is never targeted:
# it storms RxErr at idle on this machine.

# The older migration still starts Gen3 by name. Leave its installed unit
# in place until migration 1797277141 removes it and can create the alias.
if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "UX3607OA" &&
  [[ ! -e /etc/systemd/system/omarchy-zenbook-a16-nvme-gen3.service || -L /etc/systemd/system/omarchy-zenbook-a16-nvme-gen3.service ]]; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-zenbook-a16-nvme-gen4.service" \
    /etc/systemd/system/omarchy-zenbook-a16-nvme-gen4.service
  systemctl enable omarchy-zenbook-a16-nvme-gen4.service

  # An image's first boot runs this after the boot's start jobs are queued, so
  # cap the link now rather than waiting for a second boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block omarchy-zenbook-a16-nvme-gen4.service || true
  fi
fi
