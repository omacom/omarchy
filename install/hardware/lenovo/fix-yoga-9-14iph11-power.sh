# Work around the Lenovo Yoga 9 2-in-1 14IPH11 (83SE) ideapad-laptop balanced
# mode EC clamp (8 W PL1 / 10 W PL2 on battery). See bin/omarchy-powerprofiles-yoga9.

systemd_dir=${OMARCHY_YOGA9_SYSTEMD_DIR:-/etc/systemd/system}

if omarchy-hw-intel-ptl && omarchy-hw-match "83SE"; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-powerprofiles-yoga9.service" \
    "$systemd_dir/omarchy-powerprofiles-yoga9.service"
  systemctl enable omarchy-powerprofiles-yoga9.service

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block omarchy-powerprofiles-yoga9.service || true
  fi
fi
