echo "Remove stale ACPI RTC alarm drop-in that forced use_acpi_alarm on all systems"

# Commit ecf48a3 (and later PR #19667's systemd-boot cmdline support) wrote
# rtc-alarm.conf drop-ins that unconditionally set rtc_cmos.use_acpi_alarm=1.
# PR #14113 stops writing that parameter (deferring to the kernel's
# use_acpi_alarm_quirks()), but nothing removes drop-ins already written on
# existing installs.
#
# This migration cleans up stock drop-ins for both Limine and systemd-boot
# with exact content hashes so anyone who edited a file keeps their version.
# Removing the drop-in(s) already makes this migration a no-op on later runs.

limine_drop_in="${OMARCHY_BOOT_LIMINE_DROPINS:-/etc/limine-entry-tool.d}/rtc-alarm.conf"
cmdline_drop_in="${OMARCHY_BOOT_CMDLINE_DIR:-/etc/cmdline.d}/rtc-alarm.conf"

limine_stock_line='KERNEL_CMDLINE[default]+=" rtc_cmos.use_acpi_alarm=1"'
limine_legacy_line='KERNEL_CMDLINE[default]+="rtc_cmos.use_acpi_alarm=1"'
cmdline_stock_line='rtc_cmos.use_acpi_alarm=1'

limine_stock_hash="c9469cd9ba4c0f74f8ce6fe4afeac4414741a3536ce8693838047f15487fd1c8"
limine_legacy_hash="c993ec82ac4b1345b488f118f48b6f7dd3710b879fbc7d486260d46dcf206839"
cmdline_stock_hash="56a1329472699d3dd709ed475c7e3cfd2d832ee298fe704a56cf9aa38cc57be3"

removed_limine_line=""
removed_cmdline_line=""

if [[ -f $limine_drop_in && ! -L $limine_drop_in && -r $limine_drop_in ]]; then
  limine_hash=$(sha256sum "$limine_drop_in" | awk '{print $1}')
  if [[ $limine_hash == "$limine_stock_hash" ]]; then
    removed_limine_line=$limine_stock_line
  elif [[ $limine_hash == "$limine_legacy_hash" ]]; then
    removed_limine_line=$limine_legacy_line
  fi
fi

if [[ -f $cmdline_drop_in && ! -L $cmdline_drop_in && -r $cmdline_drop_in ]]; then
  cmdline_hash=$(sha256sum "$cmdline_drop_in" | awk '{print $1}')
  if [[ $cmdline_hash == "$cmdline_stock_hash" ]]; then
    removed_cmdline_line=$cmdline_stock_line
  fi
fi

if [[ -z $removed_limine_line && -z $removed_cmdline_line ]]; then
  exit 0
fi

to_remove=()
if [[ -n $removed_limine_line ]]; then
  echo "Removing stale ACPI RTC alarm drop-in ($limine_drop_in)"
  to_remove+=("$limine_drop_in")
fi
if [[ -n $removed_cmdline_line ]]; then
  echo "Removing stale ACPI RTC alarm drop-in ($cmdline_drop_in)"
  to_remove+=("$cmdline_drop_in")
fi

sudo rm -f -- "${to_remove[@]}"

backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
needs_rebuild=false
if [[ -n $removed_limine_line ]] && grep -qx 'limine' <<<"$backends"; then
  needs_rebuild=true
fi
if [[ -n $removed_cmdline_line ]] && grep -qx 'systemd-boot' <<<"$backends"; then
  needs_rebuild=true
fi

if [[ $needs_rebuild == "true" ]]; then
  if ! sudo omarchy-boot-rebuild; then
    # Put the removed stock drop-in(s) back so a retry rebuilds rather than
    # finding nothing to remove and marking the migration complete.
    if [[ -n $removed_limine_line ]]; then
      printf '%s\n' "$removed_limine_line" | sudo tee "$limine_drop_in" >/dev/null || true
    fi
    if [[ -n $removed_cmdline_line ]]; then
      printf '%s\n' "$removed_cmdline_line" | sudo tee "$cmdline_drop_in" >/dev/null || true
    fi
    echo "Error: Failed to rebuild boot entries after removing stale RTC drop-in" >&2
    exit 1
  fi
  omarchy-state set reboot-required
fi
