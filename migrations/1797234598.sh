echo "Remove obsolete intel-lpmd wake-boost sleep hook on Lunar Lake laptops"

if ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
if [[ $cpu_model != "189" ]]; then
  exit 0
fi

dst=/usr/lib/systemd/system-sleep/omarchy-intel-lpmd-wake-boost
[[ -e $dst ]] || exit 0

# Only remove the Omarchy-shipped hook; leave any custom administrator hook alone.
src="$OMARCHY_PATH/default/systemd/system-sleep/omarchy-intel-lpmd-wake-boost"
if [[ ! -f $src ]] || ! cmp -s "$src" "$dst"; then
  exit 0
fi

# If an administrator overrode intel_lpmd.service with a custom config file or
# added a TDP-specific Lunar Lake override XML, conservatively leave the hook
# in place without blocking later migrations.
exec_start=$(systemctl show -p ExecStart --value intel_lpmd.service 2>/dev/null || true)
if [[ $exec_start == *" -c"* || $exec_start == *" --config-file"* ]]; then
  exit 0
fi

config_dir=/etc/intel_lpmd
config="$config_dir/intel_lpmd_config_F6_M189.xml"
if [[ -d $config_dir ]]; then
  if [[ -r $config_dir && -x $config_dir ]]; then
    compgen -G "$config_dir/intel_lpmd_config_F6_M189_T*.xml" >/dev/null && exit 0
  else
    sudo bash -c 'compgen -G "/etc/intel_lpmd/intel_lpmd_config_F6_M189_T*.xml" >/dev/null' && exit 0
  fi
fi

# Defer until the updated intel-lpmd package (Lunar Lake Mode=-1,
# omacom/omarchy-pkgs#5662) is installed. Once upgraded, remove the hook only
# when /Configuration/Mode is explicitly -1; otherwise conservatively keep it
# without blocking later migrations.
if omarchy-pkg-present intel-lpmd; then
  pkg_ver=$(pacman -Q intel-lpmd | awk '{print $2}')
  if (( $(vercmp "$pkg_ver" 0.1.1.r0.gb35a559-1) < 0 )); then
    echo "Waiting for intel-lpmd 0.1.1.r0.gb35a559-1 (Lunar Lake Mode=-1) before removing wake-boost hook" >&2
    exit 75
  fi

  if [[ -r $config ]]; then
    lnl_mode=$(xmllint --xpath 'normalize-space(/Configuration/Mode)' "$config" 2>/dev/null || true)
  elif sudo test -f "$config"; then
    lnl_mode=$(sudo xmllint --xpath 'normalize-space(/Configuration/Mode)' "$config" 2>/dev/null || true)
  else
    exit 0
  fi
  if [[ $lnl_mode != "-1" ]]; then
    exit 0
  fi
fi

# Ensure any running (or failed from a prior restart attempt) intel_lpmd has
# reloaded the Mode=-1 config before removing the wake-boost hook. If a
# post-wake restore timer is armed, restore intel_lpmd first so it is not left OFF.
if systemctl is-active --quiet omarchy-lpmd-wake-boost-end.timer 2>/dev/null; then
  sudo "$dst" restore >/dev/null 2>&1 || true
fi
sudo systemctl stop omarchy-lpmd-wake-boost-end.timer omarchy-lpmd-wake-boost-end.service >/dev/null 2>&1 || true
if systemctl is-active --quiet intel_lpmd.service 2>/dev/null ||
  systemctl is-failed --quiet intel_lpmd.service 2>/dev/null; then
  sudo systemctl restart intel_lpmd.service
fi
sudo rm -f "$dst"
