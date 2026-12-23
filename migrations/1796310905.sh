echo "Switch Wi-Fi power save to battery-only management for verified radios"

# Everything this migration changes is machine-wide, so record completion in a
# shared marker so a second account without sudo does not fail trying to re-run
# the privileged step.
done_marker="${OMARCHY_WIFI_POWERSAVE_MARKER:-/var/lib/omarchy/migrations/1796310905-done}"

[[ ! -e $done_marker ]] || exit 0

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" DONE_MARKER="$done_marker" bash -euo pipefail -c '
  removed=0
  for legacy in \
    /etc/NetworkManager/conf.d/zz-intel-ax211-wifi-powersave.conf \
    /etc/NetworkManager/conf.d/zz-zenbook-a16-wifi-powersave.conf \
    /etc/NetworkManager/conf.d/zz-zenbook-14-ux3480qa-wifi-powersave.conf; do
    if [[ -e $legacy ]]; then
      rm -f "$legacy"
      removed=1
    fi
  done

  if (( removed )) && command -v nmcli >/dev/null 2>&1; then
    nmcli general reload conf >/dev/null 2>&1 || true
  fi

  if [[ -d /run/udev ]] && ! systemd-detect-virt --chroot -q 2>/dev/null && command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
  fi

  if [[ -x /usr/bin/omarchy-network-wifi-powersave ]]; then
    /usr/bin/omarchy-network-wifi-powersave auto || true
  elif [[ -x "$OMARCHY_PATH/bin/omarchy-network-wifi-powersave" ]]; then
    "$OMARCHY_PATH/bin/omarchy-network-wifi-powersave" auto || true
  fi

  install -Dm644 /dev/null "$DONE_MARKER"
'
