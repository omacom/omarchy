echo "Clear the eight-second enterprise Wi-Fi auth timeout"

if ! systemctl is-active --quiet NetworkManager.service; then
  # The live 3 -> 4 upgrade can run before NetworkManager first starts.
  if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} == "1" ]] ||
    ! systemctl is-enabled --quiet NetworkManager.service; then
    exit 0
  fi

  echo "NetworkManager is not running. Retry this migration after it starts."
  exit 75
fi

if ! connections=$(nmcli -t -f UUID,TYPE connection show); then
  echo "Could not list NetworkManager connections; leaving migration pending." >&2
  exit 1
fi

while IFS=: read -r uuid type; do
  [[ $type == "802-11-wireless" ]] || continue
  [[ -n $uuid ]] || continue

  key=$(nmcli -g 802-11-wireless-security.key-mgmt connection show uuid "$uuid")
  [[ $key == "wpa-eap" ]] || continue

  # The old panel created PEAP/MSCHAPv2 profiles pinned to eight seconds.
  settings=$(nmcli -g 802-1x.eap,802-1x.phase2-auth,802-1x.auth-timeout connection show uuid "$uuid")
  [[ $settings == $'peap\nmschapv2\n8' ]] || continue

  nmcli connection modify uuid "$uuid" 802-1x.auth-timeout 0 >/dev/null
done <<< "$connections"
