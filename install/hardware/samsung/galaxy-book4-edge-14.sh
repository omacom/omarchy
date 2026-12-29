# Samsung Galaxy Book4 Edge 14 (X1E-80-100) board setup.

limine_config_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
mkinitcpio_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
initcpio_install_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_INITCPIO_INSTALL_DIR:-/etc/initcpio/install}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree samsung,galaxy-book4-edge-14; then
  echo "Detected Samsung Galaxy Book4 Edge 14, applying board-specific support..."

  # The laptop doesn't come back from AOSS sleep: a deep suspend loses UFS on
  # resume, and an s2idle one ends in a PMIC power cycle once a full hour of
  # the AOP clock passes. linux-omarchy's qcom_aoss keeps the AOSS awake when
  # this parameter is set. A kernel without the parameter ignores it.
  # usbcore is built into linux-omarchy, so the usb-autosuspend modprobe option
  # never reaches it; hubs then autosuspend after 2 s and the USB-C hub drops
  # off the bus.
  # Keep the AOSS out of sleep, which this laptop doesn't resume from, and
  # USB hubs from autosuspending (usbcore is built in, so modprobe.d can't).
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set samsung-galaxy-book4-edge-14 \
    qcom_aoss.prevent_aoss_sleep=1 usbcore.autosuspend=-1

  # Keyboard tags, Bluetooth address, the sound topology's name and the camera
  # relay's plumbing.
  omarchy-pkg-add samsung-galaxy-book4-edge-14-support

  # The USB-C DisplayPort chain uses Samsung's controller. Bring it up
  # alongside the common Hamoa modules so MSM can bind natively before disk
  # unlock instead of falling back to simpledrm, and drop any legacy hook that
  # blacklisted msm in the initramfs.
  rm -f "$initcpio_install_dir/samsung-galaxy-book4-edge-14"
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/samsung-galaxy-book4-edge-14.conf" <<'CONF'
MODULES+=(samsung_emuec? aux_hpd_bridge?)
FILES+=(/usr/lib/udev/rules.d/61-samsung-galaxy-book4-edge-14-keyboard.rules)
CONF

  # An image's first boot runs this after boot loaded modules and finishes
  # without rebooting, so load v4l2loopback now for omarchy-camera-tuning.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]] && omarchy-pkg-present samsung-galaxy-book4-edge-14-support; then
    sudo modprobe v4l2loopback || true
    sudo udevadm control --reload-rules || true
    sudo udevadm trigger --subsystem-match=dma_heap || true
  fi
fi
