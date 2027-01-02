# Samsung Galaxy Book4 Edge 14 (X1E-80-100) board setup.

limine_config_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
udev_rules_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_UDEV_RULES_DIR:-/etc/udev/rules.d}
mkinitcpio_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
sleep_config_dir=${OMARCHY_GALAXY_BOOK4_EDGE_14_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree samsung,galaxy-book4-edge-14; then
  echo "Detected Samsung Galaxy Book4 Edge 14, applying board-specific support..."

  # The laptop doesn't come back from AOSS sleep: a deep suspend loses UFS on
  # resume, and an s2idle one ends in a PMIC power cycle once a full hour of
  # the AOP clock passes. linux-omarchy's qcom_aoss keeps the AOSS awake when
  # this parameter is set. A kernel without the parameter ignores it.
  # usbcore is built into linux-omarchy, so the usb-autosuspend modprobe option
  # never reaches it; hubs then autosuspend after 2 s and the USB-C hub drops
  # off the bus.
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set samsung-galaxy-book4-edge-14 \
    qcom_aoss.prevent_aoss_sleep=1 usbcore.autosuspend=-1

  # The Samsung OLED panel (ATNA40CU07, DPCD 0x0070 = 0x03) supports hardware
  # eDP PSR2, allowing ae01000.display-controller to runtime-suspend on static
  # frames (~0.48 W idle savings at 50% brightness). Keep this in its own group
  # so updates never overwrite customizations in samsung-galaxy-book4-edge-14.
  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set samsung-galaxy-book4-edge-14-psr \
    msm.psr_enabled=1

  # Keep an /etc copy of the keyboard udev rule (matching galaxy-book4-edge-16.sh)
  # so mkinitcpio FILES never breaks if samsung-galaxy-book4-edge-14-support is
  # removed later.
  mkdir -p "$udev_rules_dir"
  tmp_rule=$(mktemp "$udev_rules_dir/.61-samsung-galaxy-book4-edge-14-keyboard.rules.XXXXXX")
  cat >"$tmp_rule" <<'RULE'
ACTION!="remove", SUBSYSTEM=="input", KERNEL=="input*|event*", ATTRS{name}=="hid-over-i2c 0CF2:9050 Keyboard", ENV{ID_INPUT_TABLET}="", ENV{ID_INPUT_TABLET_PAD}=""
RULE
  chmod 0644 "$tmp_rule"
  mv -f "$tmp_rule" "$udev_rules_dir/61-samsung-galaxy-book4-edge-14-keyboard.rules"

  # Deferred hardware setup runs after udev has already seen the keyboard.
  if [[ $udev_rules_dir == "/etc/udev/rules.d" && -d /run/udev ]] &&
    ! systemd-detect-virt --chroot -q && udevadm control --reload; then
    for input_device in /sys/class/input/input*; do
      [[ -r $input_device/name && $(<"$input_device/name") == "hid-over-i2c 0CF2:9050 Keyboard" ]] || continue
      timeout --verbose 10s udevadm trigger --action=change --settle --subsystem-match=input \
        --sysname-match='input*' --sysname-match='event*' --parent-match="$input_device" || true
    done
  fi

  # The USB-C DisplayPort chain uses Samsung's controller. Bring it up
  # alongside the common Hamoa modules so MSM can bind natively before disk
  # unlock instead of falling back to simpledrm. Leave any legacy
  # /etc/initcpio/install/samsung-galaxy-book4-edge-14 file untouched so older
  # migrations for other users do not re-trigger on systemd-boot systems.
  mkdir -p "$mkinitcpio_dir"
  tmp_conf=$(mktemp "$mkinitcpio_dir/.samsung-galaxy-book4-edge-14.conf.XXXXXX")
  cat >"$tmp_conf" <<'CONF'
MODULES+=(samsung_emuec? aux_hpd_bridge?)
FILES+=(/etc/udev/rules.d/61-samsung-galaxy-book4-edge-14-keyboard.rules)
CONF
  chmod 0644 "$tmp_conf"
  mv -f "$tmp_conf" "$mkinitcpio_dir/samsung-galaxy-book4-edge-14.conf"

  # Use s2idle rather than PSCI deep suspend: deep loses UFS on resume on this
  # board, whereas s2idle with qcom_aoss.prevent_aoss_sleep=1 reaches CXSD/DDR
  # collapse cleanly.
  mkdir -p "$sleep_config_dir"
  tmp_sleep=$(mktemp "$sleep_config_dir/.60-samsung-galaxy-book4-edge-14-sleep.conf.XXXXXX")
  cat >"$tmp_sleep" <<'CONF'
[Sleep]
MemorySleepMode=s2idle
CONF
  chmod 0644 "$tmp_sleep"
  mv -f "$tmp_sleep" "$sleep_config_dir/60-samsung-galaxy-book4-edge-14-sleep.conf"

  # Keyboard tags, Bluetooth address, the sound topology's name and the camera
  # relay's plumbing.
  omarchy-pkg-add samsung-galaxy-book4-edge-14-support

  # An image's first boot runs this after boot loaded modules and finishes
  # without rebooting, so load v4l2loopback now for omarchy-camera-tuning.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]] && omarchy-pkg-present samsung-galaxy-book4-edge-14-support; then
    sudo modprobe v4l2loopback || true
    sudo udevadm control --reload-rules || true
    sudo udevadm trigger --subsystem-match=dma_heap || true
  fi
fi
