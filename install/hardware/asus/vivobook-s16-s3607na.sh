# ASUS Vivobook S16 S3607NA (Snapdragon X2 Elite).
if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,vivobook-s16-s3607na; then
  # The card uses the UX3407NA topology name. Its two-stream firmware lacks
  # the playback and capture streams for the WCD9378 jack.
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add asus-zenbook-a14-ux3407na-audio asus-vivobook-s16-s3607na-firmware

  # The display routes through the USB4 mux. Both routers need their own
  # firmware on first probe, before the root filesystem is available.
  mkinitcpio_dir=${OMARCHY_VIVOBOOK_S3607NA_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/vivobook-s16-s3607na-initramfs.conf" <<'CONF'
MODULES+=(thunderbolt_qcom? qcom_q6v5_pas? ucsi_glink? phy_qcom_qmp_combo? gpucc_glymur? gxclkctl_kaanapali?
  dispcc_glymur? phy_qcom_edp? panel_edp? phy_qcom_eusb2_repeater? phy_qcom_m31_eusb2? qrtr_smd? qcom_glink_smem? msm?)

# The driver declares Surface firmware. Use the paths from the ASUS tree.
# Starting qcom_q6v5_pas here also brings the audio and compute DSPs up early.
for firmware in usb4-router-legacy.bin usb4-router-v2.bin adsp_dtbs.elf cdsp_dtbs.elf \
  qcadsp8480.mbn qccdsp8480.mbn adspr.jsn adsps.jsn adspua.jsn; do
  for suffix in '' .zst .xz; do
    for directory in "${OMARCHY_VIVOBOOK_S3607NA_FIRMWARE_ROOT:-/usr/lib/firmware}/updates" \
      "${OMARCHY_VIVOBOOK_S3607NA_FIRMWARE_ROOT:-/usr/lib/firmware}"; do
      path="$directory/qcom/glymur/ASUSTeK/S3607NA/$firmware$suffix"
      if [[ -f $path ]]; then
        FILES+=("$path")
        break 2
      fi
    done
  done
done
unset firmware suffix directory path
CONF

  # BIOS 313 advertises deep sleep but rejects it with EOPNOTSUPP.
  # Select suspend-to-idle directly, without changing hibernation policy.
  sleep_config_dir=${OMARCHY_VIVOBOOK_S3607NA_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}
  mkdir -p "$sleep_config_dir"
  cat >"$sleep_config_dir/60-vivobook-s3607na.conf" <<'CONF'
[Sleep]
SuspendState=freeze
CONF
fi
