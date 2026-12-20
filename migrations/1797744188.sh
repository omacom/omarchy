echo "Stop intel_lpmd on Intel models that have no platform profile"

# The stock package uses its generic config on these models, leaving Low Power Mode off and logging startup errors.
if ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
if [[ ! $cpu_model =~ ^(151|154|172|183|186|191)$ ]]; then
  exit 0
fi

# Preserve profiles selected by CPU or by an explicit service argument.
if [[ -f /etc/intel_lpmd/intel_lpmd_config_F6_M${cpu_model}.xml ]] ||
  compgen -G "/etc/intel_lpmd/intel_lpmd_config_F6_M${cpu_model}_T*.xml" >/dev/null; then
  exit 0
fi

if systemctl is-enabled --quiet intel_lpmd.service || systemctl is-active --quiet intel_lpmd.service; then
  exec_start=$(systemctl show -p ExecStart --value intel_lpmd.service)
  if [[ $exec_start != *" -c"* && $exec_start != *" --config"* ]]; then
    sudo systemctl disable --now intel_lpmd.service
  fi
fi
