echo "Stop intel_lpmd on Intel models that have no platform profile"

# See install/hardware/intel/lpmd.sh. Those models only load the generic
# config, which leaves Low Power Mode off and logs errors on every boot.
if ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
if [[ ! $cpu_model =~ ^(151|154|172|183|186|191)$ ]]; then
  exit 0
fi

if systemctl is-enabled intel_lpmd.service >/dev/null 2>&1 ||
  systemctl is-active intel_lpmd.service >/dev/null 2>&1; then
  sudo systemctl disable --now intel_lpmd.service
fi
