# Front camera support for the Dell XPS 13 9345 (Snapdragon X Elite / Hamoa).
#
# Installs qualcomm-camera-relay for the shared v4l2loopback, dma_heap uaccess,
# and WirePlumber CAMSS plumbing, and hides the raw OV02C10 libcamera sensor so
# camera pickers show only the relayed "Front Camera" webcam. The webcam relay
# and image tunings run in userland via omarchy-camera-tuning (started at
# first-run).

wireplumber_dir=${OMARCHY_DELL_XPS13_9345_WIREPLUMBER_DIR:-/etc/wireplumber/wireplumber.conf.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree dell,xps13-9345; then
  mkdir -p "$wireplumber_dir"
  tmp_conf=$(mktemp "$wireplumber_dir/.50-dell-xps13-9345-camera.conf.XXXXXX")
  cat >"$tmp_conf" <<'CONF'
# Dell XPS 13 9345: hide the raw OV02C10 libcamera sensor so camera pickers
# show only the relayed "Front Camera" loopback webcam.
monitor.libcamera.rules = [
  {
    matches = [
      { api.libcamera.path = "/base/soc@0/cci@ac16000/i2c-bus@1/camera@36" }
    ]
    actions = {
      update-props = { device.disabled = true }
    }
  }
]
CONF
  chmod 0644 "$tmp_conf"
  mv -f "$tmp_conf" "$wireplumber_dir/50-dell-xps13-9345-camera.conf"

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    omarchy-pkg-add qualcomm-camera-relay

    # An image's first boot runs this after boot loaded modules and finishes
    # without rebooting, so load v4l2loopback now for omarchy-camera-tuning.
    if omarchy-pkg-present qualcomm-camera-relay; then
      sudo modprobe v4l2loopback || true
      sudo udevadm control --reload-rules || true
      sudo udevadm trigger --subsystem-match=dma_heap || true
    fi
  else
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add qualcomm-camera-relay
  fi
fi
