echo "Clear stuck low-battery RAPL PL4 power cap on Microsoft Surface Laptop Studio"

if ! omarchy-hw-x86 ||
  [[ ! -r /sys/class/dmi/id/sys_vendor || $(</sys/class/dmi/id/sys_vendor) != "Microsoft Corporation" ]] ||
  [[ ! -r /sys/class/dmi/id/product_name || $(</sys/class/dmi/id/product_name) != "Surface Laptop Studio" ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/microsoft/fix-surface-laptop-studio-power.sh"
'
