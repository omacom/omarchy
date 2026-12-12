# Enable PCI runtime PM auto-suspend on the onboard Realtek RTL8168h/8111h
# Ethernet controller (r8169, 10ec:8168, subsystem 17aa:39da) on the Lenovo
# LOQ 15IAX9E (83ME).
#
# By default r8169 leaves power/control at "on", which keeps the Intel Alder
# Lake-S/HX package pinned at Package C3 (0% Package C6 residency). Setting
# power/control=auto lets the unplugged NIC enter runtime suspend, unlocking
# Package C6 (~50% idle residency) and cutting settled idle battery draw by
# ~2 W.

dmi_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR:-/sys/class/dmi/id}
udev_rules_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_RUN_UDEV_DIR:-/run/udev}
pci_devices_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_PCI_DEVICES_DIR:-/sys/bus/pci/devices}
sys_vendor=""
[[ -r $dmi_dir/sys_vendor ]] && sys_vendor=$(<"$dmi_dir/sys_vendor")

if omarchy-hw-x86 &&
  omarchy-hw-match "LOQ 15IAX9E" &&
  [[ ${sys_vendor,,} == "lenovo" ]] &&
  [[ -r $dmi_dir/product_name && $(<"$dmi_dir/product_name") == 83ME* ]]; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-lenovo-loq-15iax9e-ethernet-pm.rules" <<'RULES'
# PCI runtime PM for the onboard Realtek RTL8168h/8111h Ethernet controller
# on the Lenovo LOQ 15IAX9E (83ME).

ATTR{[dmi/id]sys_vendor}=="LENOVO", ATTR{[dmi/id]product_family}=="LOQ 15IAX9E", ATTR{[dmi/id]product_name}=="83ME*", GOTO="lenovo_loq_15iax9e_ethernet_pm_start"
GOTO="lenovo_loq_15iax9e_ethernet_pm_end"
LABEL="lenovo_loq_15iax9e_ethernet_pm_start"

ACTION=="add|bind|change", SUBSYSTEM=="pci", ATTR{vendor}=="0x10ec", ATTR{device}=="0x8168", \
  ATTR{subsystem_vendor}=="0x17aa", ATTR{subsystem_device}=="0x39da", ATTR{power/control}="auto"

LABEL="lenovo_loq_15iax9e_ethernet_pm_end"
RULES

  # Apply immediately on a live booted system, skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_LENOVO_LOQ_15IAX9E_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null; then
    udevadm control --reload >/dev/null 2>&1 || true
    for pci_dev in "$pci_devices_dir"/*; do
      [[ -r $pci_dev/vendor && -r $pci_dev/device && -r $pci_dev/subsystem_vendor && -r $pci_dev/subsystem_device ]] || continue
      if [[ $(<"$pci_dev/vendor") == "0x10ec" &&
        $(<"$pci_dev/device") == "0x8168" &&
        $(<"$pci_dev/subsystem_vendor") == "0x17aa" &&
        $(<"$pci_dev/subsystem_device") == "0x39da" ]]; then
        udevadm trigger --action=change --sysname-match="$(basename "$pci_dev")" --subsystem-match=pci >/dev/null 2>&1 || true
      fi
    done
  fi
fi
