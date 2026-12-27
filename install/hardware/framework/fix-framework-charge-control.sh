# Enable ChromeOS EC charge control on Framework laptops so UPower and
# omarchy-battery-limit can manage hardware charge thresholds.
#
# The mainline cros_charge_control driver refuses to probe Framework laptops by
# default because its thresholds override the BIOS charge limit; it assumes the
# BIOS charge limit is left at the default 100%. Administrators who prefer a
# BIOS-managed limit can opt out by setting probe_with_fwk_charge_control=N in
# /etc/modprobe.d/ (any existing probe_with_fwk_charge_control= setting is kept).

dmi_vendor_file="${OMARCHY_DMI_PATH:-/sys/class/dmi/id}/sys_vendor"
sys_vendor=""
if [[ -r $dmi_vendor_file ]]; then
  sys_vendor=$(<"$dmi_vendor_file")
  sys_vendor=${sys_vendor#"${sys_vendor%%[![:space:]]*}"}
  sys_vendor=${sys_vendor%"${sys_vendor##*[![:space:]]}"}
fi

if [[ $sys_vendor == "Framework" ]]; then
  modprobe_dir="${OMARCHY_MODPROBE_DIR:-/etc/modprobe.d}"
  charge_control_option='^[[:space:]]*options[[:space:]]+cros[_-]charge[_-]control[[:space:]]([^#]*[[:space:]])?probe_with_fwk_charge_control='
  conf_exists=0

  if [[ -d $modprobe_dir ]]; then
    for conf_file in "$modprobe_dir"/*.conf; do
      [[ -f $conf_file ]] || continue
      if grep -qE "$charge_control_option" "$conf_file" 2>/dev/null; then
        conf_exists=1
        break
      fi
    done
  fi

  if (( conf_exists == 0 )); then
    run_priv=()
    if (( EUID != 0 )) && [[ -z ${OMARCHY_MODPROBE_DIR:-} || ${modprobe_dir%/} == "/etc/modprobe.d" ]]; then
      run_priv=(sudo)
    fi

    # Use a 10- prefix so higher-numbered or unnumbered admin drop-ins (such as
    # 99-local.conf or local.conf) sort later under modprobe.d(5) and win.
    conf_path="$modprobe_dir/10-cros-charge-control.conf"
    "${run_priv[@]}" mkdir -p "$modprobe_dir"
    "${run_priv[@]}" tee "$conf_path" >/dev/null <<'CONF'
# Enable ChromeOS EC charge thresholds on Framework laptops (assumes BIOS
# charge limit is left at the default 100%).
options cros_charge_control probe_with_fwk_charge_control=Y
CONF
    "${run_priv[@]}" chmod 0644 "$conf_path"

    # Apply immediately on a booted system so omarchy-battery-limit works
    # without a reboot; skip in chroots/tests and ignore errors if the module
    # or UPower is unavailable.
    if [[ -z ${OMARCHY_MODPROBE_DIR:-} && -d /run/systemd/system ]] &&
      ! systemd-detect-virt --chroot --quiet 2>/dev/null; then
      if modprobe -qn cros_charge_control 2>/dev/null; then
        "${run_priv[@]}" modprobe -r cros_charge_control 2>/dev/null || true
        "${run_priv[@]}" modprobe cros_charge_control 2>/dev/null || true
      fi
      if systemctl is-active --quiet upower.service 2>/dev/null; then
        "${run_priv[@]}" systemctl restart upower.service 2>/dev/null || true
      fi
    fi
  fi
fi
