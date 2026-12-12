# Install MIPI camera support for Intel IPU7 hardware

# Match on the sensor being fitted, not merely declared. A DSDT can carry an
# OVTI08F4 node with _STA 0 for a camera the machine was never built with; the
# HP EliteBook X G2i does, next to its real OV05C10.
if omarchy-hw-acpi-present OVTI08F4; then
  source "$OMARCHY_PATH/install/helpers/ipu7-modules.sh"
  read -r ipu7_pkg v4l2_pkg < <(omarchy_ipu7_module_packages)

  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "$ipu7_pkg" "$v4l2_pkg" intel-ipu7-camera

  if [[ -z ${OMARCHY_INSTALL_USER:-} ]]; then
    mkdir -p /var/lib/omarchy/provisioning
    grep -qxF video /var/lib/omarchy/provisioning/groups 2>/dev/null || echo video >>/var/lib/omarchy/provisioning/groups
  fi
fi
