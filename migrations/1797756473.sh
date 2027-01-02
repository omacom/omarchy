echo "Update the Framework 16 keyboard device access rule"

dest=/etc/udev/rules.d/50-framework16-qmk-hid.rules
shipped="$OMARCHY_PATH/default/udev/framework16-qmk-hid.rules"
stock='SUBSYSTEM=="hidraw", ATTRS{idVendor}=="32ac", ATTRS{idProduct}=="0012", MODE="0660", TAG+="uaccess"'

[[ -f $dest ]] || exit 0

if cmp -s "$dest" <(printf '%s\n' "$stock"); then
  staged=$(sudo mktemp "${dest%/*}/.framework16-qmk-hid.XXXXXX")
  trap 'sudo rm -f "$staged"' EXIT
  sudo install -m 0644 "$shipped" "$staged"
  sudo mv -T "$staged" "$dest"
  trap - EXIT
elif ! cmp -s "$dest" "$shipped"; then
  exit 0
fi

# A retry after replacing the rule still needs to refresh the running devices.
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw --settle
