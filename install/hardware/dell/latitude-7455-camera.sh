# Front camera relay for the Dell Latitude 7455 (Snapdragon X Elite).
#
# The OV02E10 sensor node comes from linux-omarchy-dtbs. This installs
# dell-latitude-7455-support, which hides the raw OV02E10 libcamera node and
# depends on qualcomm-camera-relay for the loopback device and the DMA-heap
# permission. The webcam relay and image defaults run in userland via
# omarchy-camera-tuning (started at first-run).

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree dell,latitude-7455; then
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    omarchy-pkg-add dell-latitude-7455-support

    # An image's first boot runs this after boot loaded modules and finishes
    # without rebooting, so load v4l2loopback now for omarchy-camera-tuning.
    if omarchy-pkg-present dell-latitude-7455-support; then
      sudo modprobe v4l2loopback || true
      sudo udevadm control --reload-rules || true
      sudo udevadm trigger --subsystem-match=dma_heap || true
    fi
  else
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add dell-latitude-7455-support
  fi
fi
