echo "Prevent spurious ACPI PCI hot-unplug of the discrete GPU on the Lenovo LOQ 15IAX9E (83ME)"

# See install/hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh. The kernel
# parameter takes effect once the boot image is rebuilt, so the done marker
# is written after the rebuild succeeds.
done_marker=/var/lib/omarchy/migrations/1797092944-done
dmi_dir=${OMARCHY_LENOVO_LOQ_15IAX9E_DMI_DIR:-/sys/class/dmi/id}
sys_vendor=""
[[ -r $dmi_dir/sys_vendor ]] && sys_vendor=$(<"$dmi_dir/sys_vendor")

if [[ -e $done_marker ]] ||
  ! omarchy-hw-x86 ||
  ! omarchy-hw-match "LOQ 15IAX9E" ||
  [[ ${sys_vendor,,} != "lenovo" ]] ||
  [[ ! -r $dmi_dir/product_name || $(<"$dmi_dir/product_name") != 83ME* ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail "$OMARCHY_PATH/install/hardware/lenovo/fix-lenovo-loq-15iax9e-acpiphp.sh"

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
