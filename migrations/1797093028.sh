echo "Enable Ethernet PCI runtime PM on the Lenovo LOQ 15IAX9E (83ME)"

# See install/hardware/lenovo/fix-lenovo-loq-15iax9e-ethernet-pm.sh.
dmi_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR:-/sys/class/dmi/id}
sys_vendor=""
[[ -r $dmi_dir/sys_vendor ]] && sys_vendor=$(<"$dmi_dir/sys_vendor")

if ! omarchy-hw-x86 ||
  ! omarchy-hw-match "LOQ 15IAX9E" ||
  [[ ${sys_vendor,,} != "lenovo" ]] ||
  [[ ! -r $dmi_dir/product_name || $(<"$dmi_dir/product_name") != 83ME* ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/lenovo/fix-lenovo-loq-15iax9e-ethernet-pm.sh"
