# Boot display and webcam setup on the Acer Swift Spin 14 AI
# (SFSP14-Q51T, Snapdragon X2 Elite / Mahua).

mkinitcpio_dir=${OMARCHY_ACER_SWIFT_SPIN_14_AI_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
udev_rules_dir=${OMARCHY_ACER_SWIFT_SPIN_14_AI_UDEV_RULES_DIR:-/etc/udev/rules.d}
limine_config_dir=${OMARCHY_ACER_SWIFT_SPIN_14_AI_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree acer,swift-sfsp14-q51t; then
  # Bring up the BOE NE140WUM-N6S panel's PMK8850 PWM backlight before disk
  # unlock. The rest of the display chain is in qualcomm/glymur-display.sh.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/acer-swift-spin-14-ai-initramfs.conf" <<'CONF'
MODULES+=(leds_qcom_lpg? pwm_bl?)
CONF

  # Keep the Quanta USB webcam (0408:4064 on a200000.usb) out of USB L2
  # autosuspend, which drops it off the bus on wake, and use RESET_RESUME so it
  # recovers cleanly across s2idle instead of hitting a port resume PLC timeout.
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-acer-swift-spin-14-ai-webcam.rules" <<'RULES'
ATTR{[dmi/id]sys_vendor}!="Acer", GOTO="acer_sfsp14_webcam_end"
ATTR{[dmi/id]product_family}!="Acer Swift Spin 14 AI", GOTO="acer_sfsp14_webcam_end"
ACTION=="add|bind|change", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="0408", ATTR{idProduct}=="4064", ATTR{power/control}="on"
ACTION=="add|bind|change", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_interface", DRIVER=="uvcvideo", ATTRS{idVendor}=="0408", ATTRS{idProduct}=="4064", TEST=="../power/control", ATTR{../power/control}="on"
LABEL="acer_sfsp14_webcam_end"
RULES

  if [[ $udev_rules_dir == "/etc/udev/rules.d" && -d /run/udev ]]; then
    udevadm control --reload || true
    udevadm trigger --subsystem-match=usb --action=change || true
  fi

  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set acer-swift-spin-14-ai-webcam usbcore.quirks=0408:4064:b
fi
