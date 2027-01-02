echo "Apply HP OmniBook Ultra 16 (8E6A) BIOS F.06 ACPI DSDT override"

# See install/hardware/hp/fix-hp-omnibook-ultra-16-acpi.sh.
done_marker=/var/lib/omarchy/migrations/1796918404-done
rebuild_pending=/var/lib/omarchy/migrations/1796918404-rebuild-pending
override_aml=/etc/initcpio/acpi_override/dsdt_hp_8e6a.aml
mkinitcpio_conf=/etc/mkinitcpio.conf.d/zz-omarchy-hp-8e6a-acpi.conf
dmi_dir=/sys/class/dmi/id

if [[ -e $done_marker ]] ||
  ! omarchy-hw-aarch64-n1x ||
  [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "HP" ]] ||
  [[ ! -r $dmi_dir/board_name || $(<"$dmi_dir/board_name") != "8E6A" ]] ||
  [[ ! -r $dmi_dir/bios_version || $(<"$dmi_dir/bios_version") != "F.06" ]]; then
  exit 0
fi

boot_backend=$(omarchy-boot-backend --managed 2>/dev/null || true)
if [[ -z $boot_backend || $boot_backend == "none" ]]; then
  exit 0
fi

# linux-omarchy-aarch64 enables early kernel lockdown under Secure Boot, which
# rejects initramfs ACPI table overrides before ACPI loads. Do not rebuild the
# boot image, request a reboot, or mark the repair complete when lockdown blocks it.
if grep -qE '\[(integrity|confidentiality)\]' /sys/kernel/security/lockdown 2>/dev/null; then
  echo "Skipping HP OmniBook Ultra 16 (8E6A) F.06 ACPI DSDT override: kernel lockdown is active (Secure Boot blocks initramfs ACPI table overrides)." >&2
  exit 0
fi

# Skip without sudo if both override files are already present and no rebuild is pending.
if [[ -f $override_aml && -f $mkinitcpio_conf && ! -e $rebuild_pending ]]; then
  exit 0
fi

sudo install -Dm644 /dev/null "$rebuild_pending"

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  bash -euo pipefail -c 'source "$OMARCHY_PATH/install/hardware/hp/fix-hp-omnibook-ultra-16-acpi.sh"'

if [[ -f $override_aml && -f $mkinitcpio_conf ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi
  omarchy-state set reboot-required
fi

sudo rm -f "$rebuild_pending"
sudo install -Dm644 /dev/null "$done_marker"
