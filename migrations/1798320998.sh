echo "Install Intel IPU6 camera support"

if omarchy-hw-intel-ipu6; then
  source "$OMARCHY_PATH/install/hardware/intel/ipu6-camera.sh"

  # Removing intel-ipu7-camera strips WebRtcPipeWireCamera from the browser
  # flags, and Chromium needs it to see the libcamera camera.
  omarchy-install-camera
fi
