if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree samsung,galaxy-book4-edge-16; then
  udev_rules_dir=${OMARCHY_GALAXY_BOOK4_EDGE_16_UDEV_RULES_DIR:-/etc/udev/rules.d}
  mkinitcpio_dir=${OMARCHY_GALAXY_BOOK4_EDGE_16_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}

  # Backport systemd's keyboard match. Libinput also reads the tablet tags
  # from the parent input node, so clear them on both input and event nodes.
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/61-samsung-galaxy-book4-edge-16-keyboard.rules" <<'RULE'
ACTION!="remove", SUBSYSTEM=="input", KERNEL=="input*|event*", ATTRS{name}=="hid-over-i2c 0CF2:9050 Keyboard", ENV{ID_INPUT_TABLET}="", ENV{ID_INPUT_TABLET_PAD}=""
RULE

  # The USB-C DisplayPort chain uses Samsung's controller. Bring it up
  # alongside the common Hamoa modules so MSM can bind before disk unlock.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/samsung-galaxy-book4-edge-16.conf" <<'CONF'
MODULES+=(samsung_emuec? aux_hpd_bridge?)
FILES+=(/etc/udev/rules.d/61-samsung-galaxy-book4-edge-16-keyboard.rules)
CONF

  # Deferred hardware setup runs after udev has already seen the keyboard.
  if [[ $udev_rules_dir == "/etc/udev/rules.d" && -d /run/udev ]] &&
    ! systemd-detect-virt --chroot -q && udevadm control --reload; then
    for input_device in /sys/class/input/input*; do
      [[ -r $input_device/name && $(<"$input_device/name") == "hid-over-i2c 0CF2:9050 Keyboard" ]] || continue
      timeout --verbose 10s udevadm trigger --action=change --settle --subsystem-match=input \
        --sysname-match='input*' --sysname-match='event*' --parent-match="$input_device" || true
    done
  fi

  # Bluetooth address, the sound topology's name and the camera relay's plumbing.
  omarchy-pkg-add samsung-galaxy-book4-edge-16-support

  # An image's first boot runs this after boot loaded modules and finishes
  # without rebooting, so load v4l2loopback now for omarchy-camera-tuning.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]] && omarchy-pkg-present samsung-galaxy-book4-edge-16-support; then
    sudo modprobe v4l2loopback || true
    sudo udevadm control --reload-rules || true
    sudo udevadm trigger --subsystem-match=dma_heap || true
  fi
fi
