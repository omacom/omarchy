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
fi
