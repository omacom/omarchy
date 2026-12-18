# Intel VMD hides the NVMe controller's ACPI StorageD3Enable hint on the
# Q540VJ, so the drive stays in D0 and the package drops out of S0ix.
# Until the kernel discovers the hint behind VMD, request simple suspend
# (controller shutdown and D3) for the drives actually behind it.

q540vj_quirks=
if omarchy-hw-match "Q540VJ"; then
  pci_devices_dir=${OMARCHY_Q540VJ_PCI_DEVICES_DIR:-/sys/bus/pci/devices}
  declare -A q540vj_seen=()

  for device in "$pci_devices_dir"/*; do
    [[ -r $device/class && $(<"$device/class") == "0x010802" ]] || continue
    parent=$(realpath -e -- "$device") || continue

    while [[ $parent != "/" ]]; do
      parent=${parent%/*}
      parent=${parent:-/}
      if [[ $parent/driver -ef $pci_devices_dir/../drivers/vmd ]]; then
        vendor=$(<"$device/vendor")
        product=$(<"$device/device")
        id="${vendor#0x}:${product#0x}"
        if [[ ! ${q540vj_seen[$id]+seen} ]]; then
          q540vj_seen[$id]=1
          q540vj_quirks+="${q540vj_quirks:+-}$id:simple_suspend"
        fi
        break
      fi
    done
  done

  if [[ -n $q540vj_quirks ]]; then
    omarchy-boot-cmdline set nvme-simple-suspend "nvme.quirks=$q540vj_quirks"
  fi
fi
