echo "Remove obsolete intel-lpmd wake-boost sleep hook on Arrow Lake-H, Panther Lake, and Wildcat Lake laptops"

if ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
if [[ ! $cpu_model =~ ^(197|204|213)$ ]]; then
  exit 0
fi

dst=/usr/lib/systemd/system-sleep/omarchy-intel-lpmd-wake-boost
[[ -e $dst ]] || exit 0

src="$OMARCHY_PATH/default/systemd/system-sleep/omarchy-intel-lpmd-wake-boost"
if [[ ! -f $src ]]; then
  echo "Missing shipped wake-boost hook template at $src" >&2
  exit 1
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

# Perform privileged hook comparison, config inspection, version gating,
# reload, and removal in one elevated call so authentication or read failures
# leave the migration pending, while custom hooks or overrides are preserved.
sudo bash -euo pipefail -s -- "$src" "$dst" "$cpu_model" "$pkg_installed" "$pkg_ver" <<'ROOT'
src=$1
dst=$2
cpu_model=$3
pkg_installed=$4
pkg_ver=$5
config_dir=/etc/intel_lpmd
config="$config_dir/intel_lpmd_config_F6_M${cpu_model}.xml"
restart_marker=/run/omarchy/lpmd-mode-restart-pending

[[ -e $dst ]] || exit 0

cmp_status=0
cmp -s "$src" "$dst" || cmp_status=$?
if (( cmp_status == 1 )); then
  exit 0
elif (( cmp_status > 1 )); then
  exit "$cmp_status"
fi

if [[ -d $config_dir ]] && compgen -G "$config_dir/intel_lpmd_config_F6_M${cpu_model}_T*.xml" >/dev/null; then
  exit 0
fi

if (( pkg_installed )); then
  if (( $(vercmp "$pkg_ver" 0.1.1.r0.gb35a559-2) < 0 )); then
    echo "Waiting for intel-lpmd 0.1.1.r0.gb35a559-2 (Mode=-1) before removing wake-boost hook" >&2
    exit 75
  fi

  [[ -f $config ]] || exit 0
  lpmd_mode=$(xmllint --xpath 'normalize-space(/Configuration/Mode)' "$config")
  [[ $lpmd_mode == "-1" ]] || exit 0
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
