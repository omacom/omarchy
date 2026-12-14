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

# Wait for intel-lpmd to move Lunar Lake off Mode=0 cgroup confinement before
# dropping the wake-boost workaround (omacom/omarchy-pkgs#5662).
config=/etc/intel_lpmd/intel_lpmd_config_F6_M189.xml
if [[ -f $config ]] && grep -q '<Mode>0</Mode>' "$config"; then
  echo "Waiting for intel-lpmd package with Lunar Lake Mode=-1 before removing wake-boost hook" >&2
  exit 75
fi

sudo systemctl stop omarchy-lpmd-wake-boost-end.timer omarchy-lpmd-wake-boost-end.service >/dev/null 2>&1 || true
sudo rm -f "$dst"
