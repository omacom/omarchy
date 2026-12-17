echo "Drop the ASUS Zenbook A16 (UX3607OA) NVMe Gen3 link cap now that the kernel defers the SMMU invalidation in lazy mode"

# dma_iova_unlink()/dma_iova_destroy() used to call iommu_iotlb_sync()
# synchronously even in DMA-FQ (lazy) mode, which is what the Gen3 cap worked
# around. With linux-omarchy 7.3.8-22 (omarchy-pkgs#5984) the invalidation is
# deferred properly, so remove the unit installed by the retired
# install/hardware/asus/fix-asus-zenbook-a16-nvme.sh leaf and retrain the
# link to its native speed.

kernel_pkg=$(pacman -Q linux-omarchy 2>/dev/null || true)
if [[ -z $kernel_pkg ]] || (( $(vercmp "${kernel_pkg#* }" "7.3.8-22") < 0 )); then
  echo "Waiting for linux-omarchy 7.3.8-22 with the dma_iova_destroy lazy fix" >&2
  exit 75
fi

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3607OA"; then
  exit 0
fi

unit=/etc/systemd/system/omarchy-zenbook-a16-nvme-gen3.service
if [[ -e $unit ]]; then
  sudo systemctl disable omarchy-zenbook-a16-nvme-gen3.service 2>/dev/null || true
  sudo rm -f "$unit"
  sudo systemctl daemon-reload
  # Let the root port retrain at its native speed now rather than at the next boot.
  sudo setpci -s 0005:00:00.0 CAP_EXP+0x30.w=0005:000f
  sudo setpci -s 0005:00:00.0 CAP_EXP+0x10.w=0020:0020
  omarchy-state set reboot-required
fi
