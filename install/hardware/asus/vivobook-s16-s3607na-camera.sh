# The on-demand relay and its image settings are applied at first login.
if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,vivobook-s16-s3607na; then
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    omarchy-pkg-add asus-vivobook-s16-s3607na-support

    # A prebuilt image completes hardware setup after modules-load has run.
    if omarchy-pkg-present asus-vivobook-s16-s3607na-support; then
      sudo modprobe v4l2loopback || true
      sudo udevadm control --reload-rules || true
      sudo udevadm trigger --subsystem-match=dma_heap || true
    fi
  else
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add asus-vivobook-s16-s3607na-support
  fi
fi
