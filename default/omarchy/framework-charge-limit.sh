#!/bin/bash

# A failed read leaves the native limit unknown. Only an unsupported command
# (exit 3) lets UPower take over, since sysfs can cache an unenforced limit.
framework_ec_limit=""
framework_end=""
cros_ec_path=${OMARCHY_CROS_EC_PATH:-/dev/cros_ec}
if [[ -c $cros_ec_path || ( -n ${OMARCHY_CROS_EC_PATH:-} && -e $cros_ec_path ) ]] &&
  grep -qxE '[[:space:]]*Framework[[:space:]]*' "${OMARCHY_DMI_PATH:-/sys/class/dmi/id}/sys_vendor" 2>/dev/null; then
  if framework_ec_limit=$(omarchy-framework-charge-limit get 2>/dev/null); then
    [[ $framework_ec_limit =~ ^(100|[2-9][0-9])$ ]] || framework_ec_limit=unknown
  elif (( $? == 3 )); then
    framework_ec_limit=""
  else
    framework_ec_limit=unknown
  fi
fi

if [[ -n $framework_ec_limit && $framework_ec_limit != "unknown" ]]; then
  # Framework's battery_percentage_control clamps the lower bound to 20%.
  framework_end=$(( framework_ec_limit < 100 ? framework_ec_limit : 80 ))
  framework_start=$(( framework_end - 5 > 20 ? framework_end - 5 : 20 ))
fi
