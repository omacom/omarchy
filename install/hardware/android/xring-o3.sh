# Xiaomi XRING O3 SoC setup: non-MMAP PipeWire/WirePlumber audio safety,
# Mali-G2-Ultra Venus/Zink environment and daemon, MT6653 Wi-Fi 7/BT helpers,
# PMIC wakeup guard, dynamic memlat/L3/DDR power profile service, and s2idle
# sleep hooks.
if omarchy-hw-aarch64-android && omarchy-hw-match-device-tree "xiaomi,xring_o3-q81a-pad" "xring,o3"; then
  src="$OMARCHY_PATH/default/android/xring-o3"
  while IFS= read -r -d '' file; do
    rel=${file#"$src/"}
    mode=$(stat -c '%a' "$file")
    install -D -o 0 -g 0 -m "$mode" "$file" "/$rel"
  done < <(find "$src" -type f -print0 | sort -z)

  # Ensure MT6653 uses NetworkManager + wpa_supplicant rather than iwd.
  systemctl disable iwd.service 2>/dev/null || true

  xring_units=(
    loa-vendor-import.service
    loa-modules.service
    loa-venus.service
    loa-power.service
    loa-power-sleep.service
    loa-bt-bridge.service
  )
  systemctl enable "${xring_units[@]}" 2>/dev/null || true

  if [[ -n ${OMARCHY_INSTALL_USER:-} ]]; then
    usermod -aG video "$OMARCHY_INSTALL_USER"
  else
    mkdir -p /var/lib/omarchy/provisioning
    grep -qxF video /var/lib/omarchy/provisioning/groups 2>/dev/null || echo video >>/var/lib/omarchy/provisioning/groups
  fi

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block "${xring_units[@]}" || true
  fi
fi
