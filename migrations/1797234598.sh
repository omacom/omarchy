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

pkg_installed=0
pkg_ver=""
if omarchy-pkg-present intel-lpmd; then
  pkg_installed=1
  pkg_ver=$(pacman -Q intel-lpmd | awk '{print $2}')
  exec_start=$(systemctl show -p ExecStart --value intel_lpmd.service)
  if [[ $exec_start == *" -c"* || $exec_start == *" --config"* ]]; then
    exit 0
  fi
fi

# Perform privileged config inspection, version gating, reload, and removal in
# one elevated call so authentication or inspection failures leave the
# migration pending, while custom TDP overrides preserve the hook without
# blocking later migrations.
sudo bash -euo pipefail -s -- "$dst" "$pkg_installed" "$pkg_ver" <<'ROOT'
dst=$1
pkg_installed=$2
pkg_ver=$3
config_dir=/etc/intel_lpmd
config="$config_dir/intel_lpmd_config_F6_M189.xml"
restart_marker=/run/omarchy/lpmd-lnl-restart-pending

if [[ -d $config_dir ]] && compgen -G "$config_dir/intel_lpmd_config_F6_M189_T*.xml" >/dev/null; then
  exit 0
fi

if (( pkg_installed )); then
  if (( $(vercmp "$pkg_ver" 0.1.1.r0.gb35a559-1) < 0 )); then
    echo "Waiting for intel-lpmd 0.1.1.r0.gb35a559-1 (Lunar Lake Mode=-1) before removing wake-boost hook" >&2
    exit 75
  fi

  [[ -f $config ]] || exit 0
  lnl_mode=$(xmllint --xpath 'normalize-space(/Configuration/Mode)' "$config")
  [[ $lnl_mode == "-1" ]] || exit 0
fi

if systemctl is-active --quiet omarchy-lpmd-wake-boost-end.timer 2>/dev/null; then
  "$dst" restore >/dev/null 2>&1 || true
fi
systemctl stop omarchy-lpmd-wake-boost-end.timer omarchy-lpmd-wake-boost-end.service >/dev/null 2>&1 || true

if (( pkg_installed )); then
  active_state=$(systemctl show -p ActiveState --value intel_lpmd.service)
  if [[ $active_state == "active" || $active_state == "activating" || $active_state == "reloading" ]] ||
    [[ -e $restart_marker ]]; then
    mkdir -p /run/omarchy
    : >"$restart_marker"
    systemctl restart intel_lpmd.service
    rm -f "$restart_marker"
  fi
else
  rm -f "$restart_marker"
fi

rm -f "$dst"
ROOT
