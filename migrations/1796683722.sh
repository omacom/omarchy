echo "Keep the ASUS Pro WS W890E-SAGE SE's onboard audio awake so the machine stays off after a power-off"

# See install/hardware/asus/fix-asus-pro-ws-w890e-sage-se-poweroff.sh. Rerunning
# the leaf rewrites the same file, so another user having applied it already is
# harmless.
if [[ ! -r /sys/class/dmi/id/board_name || $(</sys/class/dmi/id/board_name) != "Pro WS W890E-SAGE SE" ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-pro-ws-w890e-sage-se-poweroff.sh"
'
