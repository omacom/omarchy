# Boot display and webcam setup on the Lenovo IdeaPad Slim 5 15Q8Y11
# (83RL, Snapdragon X2 Plus / Kalambo).

mkinitcpio_dir=${OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
udev_rules_dir=${OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_UDEV_RULES_DIR:-/etc/udev/rules.d}
limine_config_dir=${OMARCHY_LENOVO_IDEAPAD_SLIM_5_15Q8Y11_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree lenovo,ideapad-slim5x-15q8y11; then
  # Bring up the AUO B153UAX01.H panel's PMK8850 PWM backlight before disk
  # unlock. The rest of the display chain is in qualcomm/glymur-display.sh.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/lenovo-ideapad-slim-5-15q8y11-initramfs.conf" <<'CONF'
MODULES+=(leds_qcom_lpg? pwm_bl?)
CONF

  # Keep the SunplusIT USB webcam (5986:2183 on a200000.usb) out of USB L2
  # autosuspend, which disconnects and re-enumerates it when opened (EBUSY),
  # and use RESET_RESUME so it recovers cleanly across s2idle.
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-lenovo-ideapad-slim-5-15q8y11-webcam.rules" <<'RULES'
ATTR{[dmi/id]sys_vendor}!="LENOVO", GOTO="lenovo_ideapad_slim5_15q8y11_webcam_end"
ATTR{[dmi/id]product_family}!="IdeaPad Slim 5 15Q8Y11", GOTO="lenovo_ideapad_slim5_15q8y11_webcam_end"
ACTION=="add|bind|change", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="5986", ATTR{idProduct}=="2183", ATTR{power/control}="on"
ACTION=="add|bind|change", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_interface", DRIVER=="uvcvideo", ATTRS{idVendor}=="5986", ATTRS{idProduct}=="2183", TEST=="../power/control", ATTR{../power/control}="on"
LABEL="lenovo_ideapad_slim5_15q8y11_webcam_end"
RULES

  if [[ $udev_rules_dir == "/etc/udev/rules.d" && -d /run/udev ]]; then
    udevadm control --reload || true
    udevadm trigger --subsystem-match=usb --action=change || true
  fi

  OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir omarchy-boot-cmdline set lenovo-ideapad-slim-5-15q8y11-webcam usbcore.quirks=5986:2183:b
fi
