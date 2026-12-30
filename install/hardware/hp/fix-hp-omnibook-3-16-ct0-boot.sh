# Disk unlock on the HP OmniBook 3 16-ct0 (Snapdragon 7c-class C1, sc7280).

mkinitcpio_dir=${OMARCHY_OMNIBOOK_3_16_CT0_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-3-16-ct0; then
  # The panel's backlight is a pwm-backlight driven by the PMIC's LPG, and the
  # display driver doesn't bind until both are up. mkinitcpio's kms hook picks
  # display drivers but not these, so only the installer's generic first image
  # carries them; after the first kernel or firmware update rebuilds the image,
  # the unlock prompt stays black. The ? skips a module a kernel does not have.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/omnibook-3-16-ct0-initramfs.conf" <<'CONF'
MODULES+=(pwm_bl? leds_qcom_lpg? qcom_pbs?)

# The Adreno 660's microcode, requested once when the display driver loads
# early. The board-signed zap shader is included by qcom-firmware-extract.
for firmware in qcom/a660_sqe.fw qcom/a660_gmu.bin; do
  for suffix in '' .zst .xz; do
    for directory in /usr/lib/firmware/updates /usr/lib/firmware; do
      if [[ -f $directory/$firmware$suffix ]]; then
        FILES+=("$directory/$firmware$suffix")
        break 2
      fi
    done
  done
done
unset firmware directory suffix
CONF
fi
