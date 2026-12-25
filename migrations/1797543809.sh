echo "Drop the ASUS Zenbook A16 (UX3607OA) NVMe Gen3 link cap now that the kernel defers the SMMU invalidation in lazy mode"

# dma_iova_unlink()/dma_iova_destroy() used to call iommu_iotlb_sync()
# synchronously even in DMA-FQ (lazy) mode, which is what the Gen3 cap worked
# around. With linux-omarchy 7.3.8-25 (omarchy-pkgs#6001, backport a0aa8306adbb) the invalidation is
# deferred properly, so the unit installed by the retired
# install/hardware/asus/fix-asus-zenbook-a16-nvme.sh leaf can be removed. The
# cap only applies at boot: removing the unit makes the next boot train the
# link at native speed, and nothing is retrained while a pre-patch kernel may
# still be running.

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3607OA"; then
  exit 0
fi

unit=/etc/systemd/system/omarchy-zenbook-a16-nvme-gen3.service
[[ -e $unit ]] || exit 0

# Leave the cap in place for kernels outside the Omarchy package.
running=$(uname -r)
[[ $running == *-omarchy ]] || exit 0

fixed=7.3.8-25
kernel_pkg=$(pacman -Q linux-omarchy 2>/dev/null) || exit 0
installed=${kernel_pkg#* }
if (( $(vercmp "$installed" "$fixed") < 0 )); then
  echo "Waiting for linux-omarchy $fixed with the dma_iova_destroy lazy fix" >&2
  exit 75
fi
if (( $(vercmp "${running%-omarchy}" "$fixed") < 0 )); then
  echo "Waiting for a boot into linux-omarchy $fixed before lifting the NVMe Gen3 cap" >&2
  exit 75
fi

sudo systemctl disable omarchy-zenbook-a16-nvme-gen3.service 2>/dev/null || true
sudo rm -f "$unit"
sudo systemctl daemon-reload
omarchy-state set reboot-required
