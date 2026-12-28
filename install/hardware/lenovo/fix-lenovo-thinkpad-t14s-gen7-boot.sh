# Boot display and webcam setup on the Lenovo ThinkPad T14s Gen 7
# (Snapdragon X2 / Mahua).

mkinitcpio_dir=${OMARCHY_THINKPAD_T14S_GEN7_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
udev_rules_dir=${OMARCHY_THINKPAD_T14S_GEN7_UDEV_RULES_DIR:-/etc/udev/rules.d}
limine_config_dir=${OMARCHY_THINKPAD_T14S_GEN7_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree lenovo,thinkpad-t14s-gen7; then
  # Bring up the built-in panel (PWM backlight) and onboard HDMI port (PS185HDM
  # bridge + connector) before disk unlock. The rest is in
  # qualcomm/glymur-display.sh. Keep qcom_q6v5_pas out of the initramfs:
  # starting ADSP/CDSP that early causes hard resets on ~40% of boots, while
  # loading it after root mount boots cleanly.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/thinkpad-t14s-gen7-initramfs.conf" <<'CONF'
MODULES+=(leds_qcom_lpg? pwm_bl? simple_bridge? display_connector?)
CONF

  # Keep the Syntek USB webcam (174f:11c2 on a200000.usb) out of USB L2
  # autosuspend, which drops it off the bus on wake, and use RESET_RESUME so it
  # recovers cleanly across s2idle instead of hitting a port resume PLC timeout.
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-thinkpad-t14s-gen7-webcam.rules" <<'RULES'
ATTR{[dmi/id]sys_vendor}!="LENOVO", GOTO="t14s_gen7_webcam_end"
ATTR{[dmi/id]product_family}!="ThinkPad T14s Gen 7", GOTO="t14s_gen7_webcam_end"
ACTION=="add|bind|change", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="174f", ATTR{idProduct}=="11c2", ATTR{power/control}="on"
ACTION=="add|bind|change", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_interface", DRIVER=="uvcvideo", ATTRS{idVendor}=="174f", ATTRS{idProduct}=="11c2", TEST=="../power/control", ATTR{../power/control}="on"
LABEL="t14s_gen7_webcam_end"
RULES

  if [[ $udev_rules_dir == "/etc/udev/rules.d" && -d /run/udev ]]; then
    udevadm control --reload || true
    udevadm trigger --subsystem-match=usb --action=change || true
  fi

  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set thinkpad-t14s-gen7-webcam usbcore.quirks=174f:11c2:b
fi
