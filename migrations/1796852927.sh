echo "Guard the MediaTek MT7925 Bluetooth shutdown hook"

service=omarchy-mt7925-bluetooth-shutdown.service
source_unit="$OMARCHY_PATH/default/systemd/system/$service"
unit="/etc/systemd/system/$service"
helper=/usr/bin/omarchy-hw-mt7925-bluetooth-shutdown

[[ -f $unit && ! -L $unit ]] || exit 0

# Replace only the original stock unit.
stock_sha=f7047e90fed0e85a10e14095bb82e1205d8b912dd28ea9e42cfec34095c963f0
if [[ $(sha256sum <"$unit") == "$stock_sha  -" ]]; then
  # The helper and the unit template ship in separate packages.
  if [[ ! -x $helper || ! -f $source_unit || $(sha256sum <"$source_unit") == "$stock_sha  -" ]]; then
    echo "Waiting for the updated $service template and shutdown helper"
    exit 75
  fi

  staged_unit=$(sudo mktemp "$unit.XXXXXX")
  trap 'sudo rm -f -- "$staged_unit"' EXIT
  sudo install -m644 "$source_unit" "$staged_unit"
  sudo mv -T -- "$staged_unit" "$unit"
  trap - EXIT
elif ! cmp -s "$source_unit" "$unit"; then
  exit 0
fi

# Reload the unit without running the old stop command.
reload_needed=$(systemctl show "$service" --property=NeedDaemonReload --value)
if [[ $reload_needed == "yes" ]]; then
  sudo systemctl daemon-reload
fi
