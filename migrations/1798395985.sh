echo "Configure thermald 75 C passive limit and RAPL boot ordering on Surface Laptop SE"

dmi_dir=/sys/class/dmi/id
if ! omarchy-hw-x86 ||
  [[ ! -r $dmi_dir/sys_vendor || $(<"$dmi_dir/sys_vendor") != "Microsoft Corporation" ]] ||
  [[ ! -r $dmi_dir/product_name || $(<"$dmi_dir/product_name") != "Surface Laptop SE" ]]; then
  exit 0
fi

thermald_state=$(systemctl is-enabled thermald.service 2>/dev/null || true)
if [[ -e /etc/thermald/thermal-conf.xml || -L /etc/thermald/thermal-conf.xml ]] &&
  [[ -f /etc/modules-load.d/surface-laptop-se-rapl.conf &&
    -f /etc/systemd/system/thermald.service.d/20-surface-laptop-se-rapl.conf ]] &&
  omarchy-pkg-present thermald &&
  { [[ $thermald_state == masked* ]] ||
    { [[ $thermald_state == "enabled" ]] && systemctl is-active --quiet thermald.service 2>/dev/null; }; }; then
  exit 0
fi

omarchy-pkg-add thermald

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/microsoft/fix-surface-laptop-se-thermal.sh"
  state=$(systemctl is-enabled thermald.service 2>/dev/null || true)
  if [[ $state != masked* ]]; then
    systemctl enable --now thermald.service
  fi
'
