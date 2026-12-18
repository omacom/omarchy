# Disable ACPI PCI hotplug on the Lenovo LOQ 15IAX9E (83ME).
#
# On BIOS Q8CN22WW, the ACPI node for the soldered RTX 3050 discrete GPU
# (\_SB_.PC00.PEG1.PEGP, PCI 0000:01:00.0 10de:25ac and HDMI audio 0000:01:00.1
# 10de:2291 behind root port 0000:00:01.0 8086:460d) exposes an _EJ0 eject
# method. During D3cold runtime PM and S3 suspend/resume transitions, acpiphp
# silently hot-removes the GPU functions (even with pciehp unbound on the root
# port), causing nvidia to fail removal with "Attempting to remove device
# 0000:01:00.0 with non-zero usage count!", stranding the GPU in D0 (~+10 W
# battery drain), dropping /dev/dri/card1, and hanging reboot.
#
# Booting with acpiphp.disable=1 keeps both PCI functions intact across wake,
# D3cold transitions, deep suspend/resume, and reboot. Drop this once an
# upstream Linux kernel DMI quirk or Lenovo BIOS update resolves it.

dmi_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR:-/sys/class/dmi/id}
sys_vendor=""
[[ -r $dmi_dir/sys_vendor ]] && sys_vendor=$(<"$dmi_dir/sys_vendor")

if omarchy-hw-x86 &&
  omarchy-hw-match "LOQ 15IAX9E" &&
  [[ ${sys_vendor,,} == "lenovo" ]] &&
  [[ -r $dmi_dir/product_name && $(<"$dmi_dir/product_name") == 83ME* ]]; then
  omarchy-boot-cmdline set lenovo-loq-15iax9e-acpiphp acpiphp.disable=1
fi
