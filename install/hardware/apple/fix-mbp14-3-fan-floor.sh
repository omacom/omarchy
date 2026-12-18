# The 2017 15-inch MacBook Pro (MacBookPro14,3) leaves the fans near their stock
# minimum until the CPU is already hot. Raise the fan minimum with CPU
# temperature while leaving the SMC in automatic mode, and restore the stock
# minimums when the daemon stops.
#
# See bin/omarchy-macbook-fand and default/macbook-fand.conf.

systemd_dir=${OMARCHY_MACBOOK_FAND_SYSTEMD_DIR:-/etc/systemd/system}
conf=${OMARCHY_MACBOOK_FAND_CONF:-/etc/macbook-fand.conf}

if omarchy-hw-match "MacBookPro14,3"; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/macbook-fand.service" \
    "$systemd_dir/macbook-fand.service"

  # Keep an existing config across upgrades and reinstall runs.
  if [[ ! -e $conf ]]; then
    install -Dm644 "$OMARCHY_PATH/default/macbook-fand.conf" "$conf"
  fi

  systemctl enable macbook-fand.service

  # An image's first boot runs this after boot's start jobs are queued, so start
  # the daemon now rather than at the next boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl daemon-reload
    systemctl start --no-block macbook-fand.service || true
  fi
fi
