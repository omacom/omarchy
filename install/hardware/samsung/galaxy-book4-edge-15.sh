if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree samsung,galaxy-book4-edge-15; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-galaxy-book4-edge-15-bluetooth@.service" \
    /etc/systemd/system/omarchy-galaxy-book4-edge-15-bluetooth@.service
  install -Dm644 "$OMARCHY_PATH/default/udev/galaxy-book4-edge-15-bluetooth.rules" \
    /etc/udev/rules.d/63-omarchy-galaxy-book4-edge-15-bluetooth.rules

  # Try and first-boot setup can run after the controller's add event.
  # Reload before looking for it so a later add is handled by the rule.
  if [[ -d /run/systemd/system ]] && ! systemd-detect-virt --chroot -q; then
    systemctl daemon-reload
    udevadm control --reload
    for controller in /sys/class/bluetooth/hci*; do
      if [[ $(readlink "$controller/device/driver") == */hci_uart_qca ]]; then
        systemctl start --no-block "omarchy-galaxy-book4-edge-15-bluetooth@${controller##*/}.service"
      fi
    done
  fi
fi
