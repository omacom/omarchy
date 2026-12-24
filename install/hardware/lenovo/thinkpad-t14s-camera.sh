# Front camera support for the Snapdragon ThinkPad T14s Gen 6 (21N1/21N2).
#
# Installs lenovo-thinkpad-t14s-gen6-support for the system plumbing
# (v4l2loopback module config, dma_heap udev uaccess rule, and WirePlumber
# rules hiding the raw CAMSS and OV02C10 nodes). The webcam relay and image
# tuning run in userland via omarchy-camera-tuning (started at first-run).

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match '^21N[12]'; then
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    omarchy-pkg-add lenovo-thinkpad-t14s-gen6-support

    # An image's first boot runs this after boot loaded modules and finishes
    # without rebooting, so load v4l2loopback now for omarchy-camera-tuning.
    if omarchy-pkg-present lenovo-thinkpad-t14s-gen6-support; then
      sudo modprobe v4l2loopback || true
      sudo udevadm control --reload-rules || true
      sudo udevadm trigger --subsystem-match=dma_heap || true
    fi
  else
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add lenovo-thinkpad-t14s-gen6-support
  fi
fi
