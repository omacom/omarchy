echo "Allow Framework 16 ISO keyboard modules to receive theme colours"

dest="${OMARCHY_FRAMEWORK16_UDEV_RULES:-/etc/udev/rules.d/50-framework16-qmk-hid.rules}"
shipped="${OMARCHY_PATH:-/usr/share/omarchy}/default/udev/framework16-qmk-hid.rules"
stock='SUBSYSTEM=="hidraw", ATTRS{idVendor}=="32ac", ATTRS{idProduct}=="0012", MODE="0660", TAG+="uaccess"'

[[ -f $dest && -f $shipped ]] || exit 0
grep -qxF "$stock" "$dest" || exit 0

sudo cp -f "$shipped" "$dest"
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw --attr-match=idVendor=32ac || true
