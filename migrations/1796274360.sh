echo "Include Adreno X2 AQE microcode in the Snapdragon X2 initramfs"

# See install/hardware/qualcomm/glymur-display.sh. The boot image picks the
# firmware up the next time it is rebuilt, which every kernel update does; the
# early-boot -ENOENT error is harmless until then because gen80100_aqe.fw loads
# once rootfs mounts, so this does not rebuild the boot image now.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree qcom,glymur qcom,mahua qcom,kalambo; then
  exit 0
fi

# Another user's run already updated it.
if grep -Fq "qcom/gen80100_aqe.fw" /etc/mkinitcpio.conf.d/qualcomm-glymur-display.conf 2>/dev/null; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/qualcomm/glymur-display.sh"
'
