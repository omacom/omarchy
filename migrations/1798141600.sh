echo "Apply HP OmniBook X 14-ks000 (8F22) BIOS F.06 ACPI DSDT override"

done_marker=/var/lib/omarchy/migrations/1798141600-done
override_aml=/etc/initcpio/acpi_override/dsdt_hp_8f22.aml
mkinitcpio_conf=/etc/mkinitcpio.conf.d/zz-omarchy-hp-8f22-acpi.conf
dmi_dir=/sys/class/dmi/id

if ! omarchy-hw-aarch64-n1x ||
  [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "HP" ]] ||
  [[ ! -r $dmi_dir/board_name || $(<"$dmi_dir/board_name") != "8F22" ]] ||
  [[ ! -r $dmi_dir/bios_version ]]; then
  exit 0
fi

bios_version=$(<"$dmi_dir/bios_version")
retry='run bash -euo pipefail "$OMARCHY_PATH/migrations/1798141600.sh" to retry.'
if [[ $bios_version == "F.06" ]]; then
  if [[ -e $done_marker && -f $override_aml && -f $mkinitcpio_conf ]]; then
    exit 0
  fi

  # Lockdown can last indefinitely. Leave other migrations free to run.
  if grep -qE '\[(integrity|confidentiality)\]' /sys/kernel/security/lockdown 2>/dev/null; then
    echo "Kernel lockdown blocks the HP 8F22 ACPI override. This update will not retry it automatically." >&2
    echo "On a later boot without lockdown, $retry" >&2
    exit 0
  fi
elif [[ -z $bios_version || ( ! -f $override_aml && ! -f $override_aml.disabled && ! -f $mkinitcpio_conf ) ]]; then
  exit 0
fi

boot_backend=$(omarchy-boot-backend --managed 2>/dev/null || true)
if [[ -z $boot_backend || $boot_backend == "none" ]]; then
  echo "No managed boot loader detected. Once it is available, $retry" >&2
  exit 0
fi

if [[ -e $done_marker ]]; then
  sudo rm -f "$done_marker"
fi
sudo bash -euo pipefail -c 'source "$1"' bash "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-x14-ks000-acpi.sh"

if [[ $bios_version == "F.06" ]]; then
  if [[ ! -f $override_aml || ! -f $mkinitcpio_conf ]]; then
    echo "No HP 8F22 override staged. The live DSDT may already be patched or may not match." >&2
    echo "On a boot with the stock F.06 table, $retry" >&2
    exit 0
  fi

  # Standalone hardware setup may have staged both files without rebuilding.
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Before rebooting, fix the error above and $retry" >&2
    exit 1
  fi
fi

omarchy-state set reboot-required
if [[ $bios_version == "F.06" ]]; then
  sudo install -Dm644 /dev/null "$done_marker"
fi
