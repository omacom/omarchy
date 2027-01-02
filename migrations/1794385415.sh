echo "Install the IPU7 camera stack on laptops with a Sony IMX471 webcam"

# Leave OVTI08F4-only machines alone. Some owners removed the stack to recover their IPU6 camera.
if omarchy-hw-sony471a; then
  OMARCHY_INSTALL_USER="$USER" source "$OMARCHY_PATH/install/hardware/intel/ipu7-camera.sh"
  omarchy-install-camera || echo "Could not enable PipeWire camera capture in all browser flags files. Check your Chrome and Chromium settings." >&2
fi
