# The driver defaults to leaving Framework charge limits to the BIOS.
# Probing lets UPower manage thresholds and assumes a 100% BIOS limit.
modprobe_dir="${OMARCHY_MODPROBE_DIR:-/etc/modprobe.d}"
conf_path="$modprobe_dir/10-cros-charge-control.conf"

if grep -qsxE '[[:space:]]*Framework[[:space:]]*' "${OMARCHY_DMI_PATH:-/sys/class/dmi/id}/sys_vendor" &&
  [[ ! -e $conf_path && ! -L $conf_path ]]; then
  run_priv=()
  defer=false
  if (( EUID != 0 )) && [[ ${modprobe_dir%/} == "/etc/modprobe.d" ]]; then
    if sudo -n true 2>/dev/null; then
      run_priv=(sudo -n)
    else
      defer=true
    fi
  fi

  # Let kmod join continued lines and normalize the module name.
  configured=$("${run_priv[@]}" modprobe -c ${OMARCHY_MODPROBE_DIR:+-C "$modprobe_dir"} | awk '
    $2 == "cros_charge_control" {
      gsub(/-/, "_")
      if ($1 == "blacklist" || ($1 == "options" && /[[:space:]]probe_with_fwk_charge_control=/)) print
    }')

  if [[ -z $configured ]]; then
    # A readable opt-out needs no sudo. Check root-only files before writing.
    if [[ $defer == "true" ]]; then
      # The update already authenticated. A policy requiring a password per command will never cache it.
      if [[ ${OMARCHY_UPDATE_LOGGED:-} == "1" ]]; then
        printf 'Automatic Framework charge setup needs cached sudo. With a 100%% BIOS limit, enable it manually with sudo bash -euo pipefail %q\n' "${BASH_SOURCE[0]}"
        exit 0
      fi

      echo "Waiting for sudo authorization to configure Framework charge limits. Run omarchy update as a wheel user."
      exit 75
    fi

    "${run_priv[@]}" install -Dm644 /dev/stdin "$conf_path" <<'CONF'
# Framework charge thresholds assume a BIOS limit of 100%.
# To keep BIOS control, change Y to N here or set N in 99-local.conf and reboot.
options cros_charge_control probe_with_fwk_charge_control=Y
CONF

    # Apply immediately on a booted system, outside the installer chroot.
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
