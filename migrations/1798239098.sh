echo "Install Intel IPU3 camera support on Microsoft Surfaces"

if omarchy-hw-surface && omarchy-hw-intel-ipu3; then
  source "$OMARCHY_PATH/install/hardware/intel/ipu3-camera.sh"
fi
