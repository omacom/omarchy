# Allow unprivileged access to the Framework 16 keyboard for RGB control via qmk_hid.

if omarchy-hw-framework16; then
  sudo mkdir -p /etc/udev/rules.d
  dest=/etc/udev/rules.d/50-framework16-qmk-hid.rules
  shipped="$OMARCHY_PATH/default/udev/framework16-qmk-hid.rules"
  stock='SUBSYSTEM=="hidraw", ATTRS{idVendor}=="32ac", ATTRS{idProduct}=="0012", MODE="0660", TAG+="uaccess"'
  if [[ ! -f $dest ]] || cmp -s "$dest" <(printf '%s\n' "$stock"); then
    sudo cp -f "$shipped" "$dest"
  fi
fi
