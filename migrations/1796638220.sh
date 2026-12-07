echo "Disable iwd when NetworkManager owns networking"

unit_enabled() {
  local state
  state=$(systemctl is-enabled "$1" 2>/dev/null || true)
  [[ $state == enabled || $state == enabled-runtime ]]
}

unit_active() {
  systemctl is-active --quiet "$1" 2>/dev/null
}

networkmanager_uses_iwd() {
  local conf_root="${OMARCHY_NM_ROOT:-}"
  local file backend="" parsed=""

  for file in \
    "$conf_root/usr/lib/NetworkManager/conf.d"/*.conf \
    "$conf_root/run/NetworkManager/conf.d"/*.conf \
    "$conf_root/etc/NetworkManager/NetworkManager.conf" \
    "$conf_root/etc/NetworkManager/conf.d"/*.conf; do
    [[ -f $file && -r $file ]] || continue
    parsed=$(
      awk '
        /^[[:space:]]*[#;]/ { next }
        /^[[:space:]]*\[/ {
          section = $0
          sub(/^[[:space:]]*\[/, "", section)
          sub(/\].*$/, "", section)
          gsub(/^[[:space:]]+|[[:space:]]+$/, "", section)
          next
        }
        section == "device" && /^[[:space:]]*wifi\.backend[[:space:]]*=/ {
          val = $0
          sub(/^[^=]*=/, "", val)
          sub(/[[:space:]]*[#;].*$/, "", val)
          gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
          backend = val
          seen = 1
        }
        END {
          if (seen) {
            printf "1:%s\n", backend
          }
        }
      ' "$file" 2>/dev/null || true
    )
    if [[ $parsed == 1:* ]]; then
      backend=${parsed#1:}
    fi
  done

  [[ $backend == iwd ]]
}

if ! unit_enabled NetworkManager.service || networkmanager_uses_iwd; then
  exit 0
fi

can_stop_now=0
if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} != 1 ]] && unit_active NetworkManager.service && ! unit_active systemd-networkd.service; then
  can_stop_now=1
fi

if unit_enabled iwd.service; then
  if ((can_stop_now)); then
    sudo systemctl disable --now iwd.service
  else
    sudo systemctl disable iwd.service
  fi

  if unit_enabled iwd.service; then
    echo "Error: iwd.service is still enabled alongside NetworkManager.service" >&2
    exit 1
  fi
elif ((can_stop_now)) && unit_active iwd.service; then
  sudo systemctl stop iwd.service
fi
