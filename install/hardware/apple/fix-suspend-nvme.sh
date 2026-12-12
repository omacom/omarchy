# Include the old model list for cleanup. The boot helper checks both the
# affected model and the Apple root controller before permitting a write.
product_file="${OMARCHY_MACBOOK_DMI_PRODUCT:-/sys/class/dmi/id/product_name}"
product_name=$(cat "$product_file" 2>/dev/null || true)

if [[ $product_name =~ ^MacBook(8,1|9,1|10,1)$|^MacBookPro1[34],[123]$ ]]; then
  helper_source="$OMARCHY_INSTALL/hardware/apple/macbook-nvme-suspend"
  helper_target="${OMARCHY_MACBOOK_NVME_HELPER:-/etc/omarchy/hardware/macbook-nvme-suspend}"
  unit_file="${OMARCHY_MACBOOK_NVME_UNIT:-/etc/systemd/system/omarchy-nvme-suspend-fix.service}"
  root_setting=$("$helper_source" --print-target)

  macbook_nvme_unit() {
    printf '%s\n' '[Unit]' 'Description=Omarchy NVMe Suspend Fix for MacBook' '' '[Service]'
    if [[ $1 == "legacy" ]]; then
      echo "ExecStart=/bin/bash -c 'echo 0 > /sys/bus/pci/devices/0000\\:01\\:00.0/d3cold_allowed'"
    else
      printf '%s\n' 'Type=oneshot' "ExecStart=$helper_target"
    fi
    printf '%s\n' '' '[Install]' 'WantedBy=multi-user.target'
  }

  # Leave edited units, links and administrator drop-ins alone, even if they
  # happen to mention the same PCI address.
  if [[ -L $unit_file || -d $unit_file.d ]] ||
    { [[ -e $unit_file ]] && ! cmp -s "$unit_file" <(macbook_nvme_unit legacy) &&
      ! cmp -s "$unit_file" <(macbook_nvme_unit current); }; then
    echo "Keeping customized MacBook NVMe service. Check its PCI target before using suspend."
  elif [[ -z $root_setting ]]; then
    echo "Skipping the NVMe suspend fix on this Mac or root controller"
    if [[ -f $unit_file ]]; then
      sudo systemctl disable --now omarchy-nvme-suspend-fix.service
      sudo mv --backup=numbered "$unit_file" "$unit_file.disabled-mbp-nvme"
      sudo systemctl daemon-reload
    fi
  else
    echo "Disabling D3cold on the Apple NVMe root controller for $product_name"

    sudo install -D -m 0755 "$helper_source" "$helper_target"
    macbook_nvme_unit current | sudo tee "$unit_file" >/dev/null

    sudo systemctl daemon-reload
    sudo systemctl enable --now omarchy-nvme-suspend-fix.service
  fi
fi
