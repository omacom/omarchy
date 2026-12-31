# Xiaomi Pad 9 Pro Max (yingtian) device setup: 308 PPI grayscale font/QSG AA,
# NT36536E THP touch and Focus Pencil stylus quirks/hwdb, magnetic cover hall
# wake, sensorhub 4-way auto-rotation, ktz8866b backlight restore, and 8-speaker
# ADSP + 2ch PDM0 UCM2 audio profiles.
if omarchy-hw-aarch64-android && omarchy-hw-match-device-tree "xiaomi,xring_o3-q81a-pad"; then
  # Give the gesture helper access to the touchscreen without joining the input group.
  groupadd -rf omarchy-touch || return
  if [[ -n ${OMARCHY_INSTALL_USER:-} ]]; then
    usermod -aG omarchy-touch "$OMARCHY_INSTALL_USER" || return
  else
    mkdir -p /var/lib/omarchy/provisioning || return
    if ! grep -qxF omarchy-touch /var/lib/omarchy/provisioning/groups 2>/dev/null; then
      echo omarchy-touch >>/var/lib/omarchy/provisioning/groups || return
    fi
  fi

  src="$OMARCHY_PATH/default/android/xiaomi-yingtian"
  while IFS= read -r -d '' file; do
    rel=${file#"$src/"}
    mode=$(stat -c '%a' "$file")
    install -D -o 0 -g 0 -m "$mode" "$file" "/$rel"
  done < <(find "$src" -type f -print0 | sort -z)

  systemd-hwdb update || return
  # Reloading rules alone leaves registered devices with their old permissions and calibration.
  if ! systemd-detect-virt --chroot -q; then
    udevadm control --reload-rules 2>/dev/null || true
    timeout 30s udevadm trigger --action=change --subsystem-match=input --sysname-match='event*' --settle ||
      echo "Yingtian input refresh did not complete" >&2
  fi

  yingtian_units=(
    loa-thp.service
    loa-autorotate.service
    loa-backlight-watch.service
    loa-batterysecret.service
  )
  systemctl enable "${yingtian_units[@]}" 2>/dev/null || true

  systemctl --global enable \
    loa-osk.service \
    loa-touch-gestures.service 2>/dev/null || true

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block "${yingtian_units[@]}" || true
  fi
fi
